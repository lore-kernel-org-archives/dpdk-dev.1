Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34558606A327
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=q8P/oY1a
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A2C5B40279;
	Mon, 30 Nov 2026 17:33:38 +0100 (CET)
Received: from mx0a-00190b01.pphosted.com (mx0a-00190b01.pphosted.com
 [67.231.149.131])
 by mails.dpdk.org (Postfix) with ESMTPS id A32034026E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 17:33:36 +0100 (CET)
Received: from pps.filterd (m0409408.ppops.net [127.0.0.1])
 by m0409408.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6AUBlfH72574696 for <dev@dpdk.org>; Mon, 30 Nov 2026 16:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=apr2026.eng; bh=X2pK3dkfu2AHeA9zQd1T1u8bG/cOwG393
 HnvnDzAEbA=; b=q8P/oY1aR2eyzDT7VJ/9WxK+/l4smNsDBxEg/gPXI8qCeNoob
 PXhCxevcOTgP2nPAKCk2uD3idWSbqKj7j7tnH686t18wpqehOODQ75nt+R+E/gvp
 VfdUb1FVIvXrWnYlhEBndsZKKFI2ZCbMj//IIQvED7QgLqRniuPl9WSu+IwgnNJR
 /fG1HDsYbSMfYkx6Gvgbg/9qh6u0+JN6WbjLkTYxRq43H/SIHCEjajjPAVWImZg6
 01nou8DzgMm4G0DaCcZ49L+qvVMDvgp5WR80jK8WnWvxdBH3HoPq3SIg2e9WhpSK
 YW2JMcTlmVzGJ54jMQNTS23faW0ModhMt5lVg==
Received: from prod-mail-ppoint5 (prod-mail-ppoint5.akamai.com [184.51.33.60])
 by m0409408.ppops.net-00190b01. (PPS) with ESMTPS id 4j8arc6988-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <dev@dpdk.org>; Mon, 30 Nov 2026 16:33:34 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint5.akamai.com [127.0.0.1])
 by prod-mail-ppoint5.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6AUGOAL0024664 for <dev@dpdk.org>; Mon, 30 Nov 2026 08:33:33 -0800
Received: from prod-mail-relay01.akamai.com ([172.27.118.31])
 by prod-mail-ppoint5.akamai.com (PPS) with ESMTP id 4j7wtbg7br-1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 08:33:33 -0800 (PST)
Received: from ubuntu-26-04 (prod-aoa-csiteclt14.bos01.corp.akamai.com
 [172.27.97.51])
 by prod-mail-relay01.akamai.com (Postfix) with ESMTP id A896FE;
 Mon, 30 Nov 2026 16:33:32 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>
Subject: [PATCH 0/3] arm64: use LSE atomics when available
Date: Mon, 30 Nov 2026 16:33:03 +0000
Message-ID: <20261130163306.11116-1-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11982
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2611040000
 definitions=main-2611300065
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfXxjOv7RJmybww
 LAJZ5jNTeuRzn8MHUjAzFd/zEh9atZy1/KM0xB/BKR10oey0zUtvsnWxkx4Rh75vnD1HsGoT5lY
 b9btRfkI9WXN7jBLGT0QUuyUwICvaIjzpCbcoB5JXlZ20OrMl1dDWunmAzAIskDGNZkoatbGwqx
 MeXpBfcja82Uo7ylgpG2mDGkZYJR2Ziu6eDzolEADcZjblhz1WCWj0OdtZ/wf03U4CZxDACU5Ph
 pj0qzce6bBIYnLovnZ1c0Bdq7kUFBUaaovk9BUMSAihzgoCiP3TZI3DKB540rKLy4AkAg5UGYaj
 jSWImiSAZshon0Sx0IfCa+YDHoaiXBVtKXGRgHZW+QM4U37cwoHRe/YfvZNf1bKMoBPh3Cn97PL
 y5xxuHVQJqZzGzlUbRD01hnKpBbyuus6rQrMSrJRhc7Tzzk5gv6I8bXt2W0vE62T6CiiEmGFND5
 Lgaa6oWgZPq8OFsvckA==
X-Proofpoint-GUID: OEHTRFwxiQgHEW0-KR7mGOtytqUB1YSA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX/k2xda5oMIVb
 NX9gWhbyhwprttBDO0VmU2vhF22kzepxUazBY1vZH+xBgSlz5427eP2wXTpCZUR5wGuYo7KWgsk
 Y7+0A905d0nlN+bXoJZTmNT8kVNdNTo=
X-Proofpoint-ORIG-GUID: OEHTRFwxiQgHEW0-KR7mGOtytqUB1YSA
X-Authority-Analysis: v=2.4 cv=AcQkjHXG c=1 sm=1 tr=0 ts=6b0da55e cx=c_pps
 a=NpDlK6FjLPvvy7XAFEyJFw==:117 a=NpDlK6FjLPvvy7XAFEyJFw==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=BYUV7c42er6_Rx9bq0XK:22 a=ub-Rxk1Dtym1Zaq_9-UA:9
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11982
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1011
 adultscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611200000 definitions=main-2611300065
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two improvements for AArch64 atomics:

Patch 2 reworks the 128-bit compare-exchange in EAL. When the build
does not guarantee LSE (__ARM_FEATURE_ATOMICS / RTE_ARM_FEATURE_ATOMICS
not defined), use the compiler's AArch64 outlined atomic helpers
(__aarch64_cas16_*) so LSE vs LL/SC is selected at runtime from HWCAP,
instead of always falling back to the LL/SC loop. Builds that guarantee
LSE keep the inline CASP implementation; older toolchains without
outlined helpers keep the LL/SC fallback.

Patch 3 makes the BPF arm64 JIT query the ATOMICS CPU flag at runtime
when the build does not guarantee LSE, so JIT-generated code can use
stadd/swpal on capable hardware instead of being limited by build-time
flags.

Tested on an LSE-capable aarch64 VM (Ubuntu 26.04, GCC 15.2) with both
a -Dplatform=generic build (outlined helper path, verified calls to
__aarch64_cas16_* in disassembly) and a -Dplatform=n1sdp build (inline
casp/caspa/caspl/caspal). atomic_autotest, bpf_autotest and
bpf_atomic_imms_autotest pass on both.

Nick Hudson (3):
  mailmap: add new contributor
  eal: select 128-bit CAS by LSE support
  bpf/arm64: detect atomics at build time or runtime

 .mailmap                            |  1 +
 lib/bpf/bpf_jit_arm64.c             | 10 +++++-----
 lib/eal/arm/include/rte_atomic_64.h | 29 +++++++++++++++++++++++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

-- 
2.54.0 (Apple Git-157)

