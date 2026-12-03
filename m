Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F511606A326
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=mLOmzJXJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 57162402DB;
	Mon,  7 Dec 2026 11:56:49 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id E7BB2402D6
 for <dev@dpdk.org>; Mon,  7 Dec 2026 11:56:47 +0100 (CET)
Received: from pps.filterd (m0409411.ppops.net [127.0.0.1])
 by m0409411.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6B71uO3Q157383 for <dev@dpdk.org>; Mon, 7 Dec 2026 10:56:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=apr2026.eng; bh=/CJWzQEbE/8Pr7mavYaRGCCFgZOcP9Wat
 r8KKo8JJno=; b=mLOmzJXJz14A0eKPdjzirKDuPAkIncOM9mo9s1HvHxpQfv3KA
 SZmOO4y1+IN03ALX8vAxvPoRjW9E0JFtjnZ31dA+Om/EMj7dfu2dLTvGD5P4nEXv
 ql6eaMxacOvn/c7VTbmlEwjiJ9g7jWCH8bt2PEWT9nxZk+1ExhljoN0BlagQNeS9
 uvQhFu0y2Xla4pL+eXEEFXLb98pAhRIxXbj17SQQTA6NNkhoe8vgtG6eN+Yg7vLO
 zb9SuPlyMQNa4PNNgjG5ULYpjIILa72h0UzG3QcbEEVD8WnuQL48TqQhvNsFr8Vk
 acVjDEm+OP6Uw9vHbjC1XULpnFdKW65fdc/iw==
Received: from prod-mail-ppoint4
 (a72-247-45-32.deploy.static.akamaitechnologies.com [72.247.45.32] (may be
 forged))
 by m0409411.ppops.net-00190b01. (PPS) with ESMTPS id 4jcvu4t9f8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <dev@dpdk.org>; Mon, 07 Dec 2026 10:56:46 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint4.akamai.com [127.0.0.1])
 by prod-mail-ppoint4.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6B7AhGJ4016794 for <dev@dpdk.org>; Mon, 7 Dec 2026 05:56:45 -0500
Received: from prod-mail-relay03.akamai.com ([172.27.164.88])
 by prod-mail-ppoint4.akamai.com (PPS) with ESMTP id 4jcetxun2t-1
 for <dev@dpdk.org>; Mon, 07 Dec 2026 05:56:45 -0500 (EST)
Received: from ubuntu-26-04 (prod-aoa-dallas2clt14.dfw02.corp.akamai.com
 [172.27.166.123])
 by prod-mail-relay03.akamai.com (Postfix) with ESMTP id 456C4204;
 Mon,  7 Dec 2026 10:56:45 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>
Subject: [PATCH v2 0/3] arm64: select LSE atomics at runtime
Date: Thu,  3 Dec 2026 06:54:09 +0000
Message-ID: <20261203065412.26062-1-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2612030000
 definitions=main-2612070032
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX16TymxMjVxjr
 xZVTRcPLQl39UBQtnbWvr2d9ruENObxbTi1mtdq3N1dWLBhF9Culis68VvEYFBcgS14EDqJPI3q
 ULvGFv2K/xYDvUixTxqT6eH+o2Yig1iDOiwxfqf7ct4wnO1Ht8fyMcEbVaneB3YEQ2jjMTrFkpv
 voV0erKktZVTbk2N2l2q5prQZxky78sS4Xp1kPDWbIj07I9gM2I/oKuMg4A17QES64DGfu0ewtD
 Yjs+oR9+V3IUJbhprt90/pXhxVdzictcAmEK9NkInd9zqHozUZf9NAVHNDKADnFPTwD13OFkIlH
 lc/jOz2qRVMkEi2ziUJcpZxWsKD10S1NZV6pceDNyBoQyBq/q129/7j2F9L3gCujvE5s2++qmyu
 9BUHSqMANfi4DUnMhv6+4z5rfWG4AsdkhhFE7ojI685P3NAGZoka6aDMLfkDOtsnmZoscmxTypB
 8K+WQbTlsc9ydJI8uiA==
X-Proofpoint-ORIG-GUID: UkDE7-gcUwNF7rr1SGeMOLbjuaoVMsQz
X-Authority-Analysis: v=2.4 cv=KZlHIgYD c=1 sm=1 tr=0 ts=6b1690ee cx=c_pps
 a=NaJOksh5yBwW9//Q5C/Ubg==:117 a=NaJOksh5yBwW9//Q5C/Ubg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=XKgOefoLEnF0tNwW78TB:22 a=2oUzZfE9JdisOrFo0EoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX06GiOrcPBy2C
 ZsLfLvqJm5ykqSuTsF300oI0DH76GhpqkEZfgaR56i2P283HsUEHmuh8XKrTE7COvJbUezJ0u6v
 CjFAC9f5lfMvaqk4D8OBgkVWkHFLtPQ=
X-Proofpoint-GUID: UkDE7-gcUwNF7rr1SGeMOLbjuaoVMsQz
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 spamscore=0 bulkscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_96_XX,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series lets generic AArch64 builds select LSE atomic instructions at
runtime without raising the minimum CPU requirement.

Patch 2 updates 128-bit compare-exchange. When LSE is not guaranteed by
the build, compiler-provided outlined helpers select LSE or LL/SC at
runtime using HWCAP. Builds that guarantee LSE retain the inline CASP
implementation, while older toolchains without outlined helpers retain
the LL/SC fallback. Generic builds already use outlined atomics for
compiler-generated operations narrower than 128 bits; this extends that
runtime selection to 128-bit CAS.

Patch 3 makes the arm64 BPF JIT query the runtime ATOMICS feature when
LSE is not guaranteed by the build. BPF atomic operations were already
supported; this change selects LSE instruction sequences on capable CPUs
and retains the existing LL/SC fallback otherwise. It extends runtime
selection to JIT-generated code that emits its atomic sequences directly.

Keeping an armv8-a baseline supports CPUs without LSE, such as Cortex-A72,
while allowing the same generic build to use LSE on capable CPUs. LSE
atomics can be more efficient than LL/SC loops, particularly under
contention.

Tested on an LSE-capable aarch64 VM (Ubuntu 26.04, GCC 15.2) with both
`-Dplatform=generic` (outlined helper path; calls to `__aarch64_cas16_*`
verified in disassembly) and `-Dplatform=n1sdp` (inline CASP path).
`atomic_autotest`, `bpf_autotest` and `bpf_atomic_imms_autotest` pass on
both builds.

v2:
- Require Clang >= 12 for outlined atomic helpers, available in compiler-rt
  since LLVM 12.
- Clarify generic-build runtime selection for the BPF JIT and add a comment
  explaining the runtime check.

Nick Hudson (3):
  mailmap: add new contributor
  eal: select 128-bit CAS by LSE support
  bpf/arm64: select LSE atomics at runtime

 .mailmap                            |  1 +
 lib/bpf/bpf_jit_arm64.c             | 14 +++++++++-----
 lib/eal/arm/include/rte_atomic_64.h | 30 +++++++++++++++++++++++++++++
 3 files changed, 40 insertions(+), 5 deletions(-)

-- 
2.54.0 (Apple Git-157)

