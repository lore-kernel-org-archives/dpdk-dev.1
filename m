Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83899606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=H17g8jSC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2561040EDC;
	Mon,  7 Dec 2026 11:56:57 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id 922ED402DA
 for <dev@dpdk.org>; Mon,  7 Dec 2026 11:56:53 +0100 (CET)
Received: from pps.filterd (m0409410.ppops.net [127.0.0.1])
 by m0409410.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6B71wj2g4194157; Mon, 7 Dec 2026 10:56:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=apr2026.eng; bh=tYaSkPwpO
 cu0lMKG8lNtMZ0V3E0EtAZHhKNp6sBoeg8=; b=H17g8jSCJLcbjDJGh6eT+KDqy
 4Cb6b1PadC7xtMFLRjF8dmaJoebtRoRMAkUNHIgFM5zk4CpftulFw3He1VFOfNur
 9Q+pq2Ug22H/tiI1Nxb6Xzex5Xp4srGIgUdjay/prwtpJxrYhzsduMN9nthIR7qv
 n2eTHmO249TZ/ygHC7I7N4/C86F5UI4bxpKFXUq2Vo20XilzKICr6jEW1y/CbrZ5
 e8jSlApbqWNZnzLQtfudrIWGnGSgWJk6H6J7CnBqUBZm+yxEgCy9s0dXxrCeOaWd
 ydWEAwUWUBs34NBLwcWAqZLzKDzPkiwBZ9hrS152nZIE4bDqkWQylITgqsa9Q==
Received: from prod-mail-ppoint4
 (a72-247-45-32.deploy.static.akamaitechnologies.com [72.247.45.32] (may be
 forged))
 by m0409410.ppops.net-00190b01. (PPS) with ESMTPS id 4jcxd91egx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 10:56:50 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint4.akamai.com [127.0.0.1])
 by prod-mail-ppoint4.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6B7AhGIv016795; Mon, 7 Dec 2026 05:56:49 -0500
Received: from prod-mail-relay03.akamai.com ([172.27.164.88])
 by prod-mail-ppoint4.akamai.com (PPS) with ESMTP id 4jcetxun3b-1;
 Mon, 07 Dec 2026 05:56:49 -0500 (EST)
Received: from ubuntu-26-04 (prod-aoa-dallas2clt14.dfw02.corp.akamai.com
 [172.27.166.123])
 by prod-mail-relay03.akamai.com (Postfix) with ESMTP id 58CFD219;
 Mon,  7 Dec 2026 10:56:48 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Marat Khalili <qm2k21@gmail.com>
Subject: [PATCH v2 3/3] bpf/arm64: select LSE atomics at runtime
Date: Thu,  3 Dec 2026 06:54:12 +0000
Message-ID: <20261203065412.26062-4-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203065412.26062-1-nhudson@akamai.com>
References: <20261203065412.26062-1-nhudson@akamai.com>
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
X-Proofpoint-GUID: zCJJL3pHGmftP0rPTVe327_nlUctOH2p
X-Proofpoint-ORIG-GUID: zCJJL3pHGmftP0rPTVe327_nlUctOH2p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX0H0bSN0ZzBwb
 grtLN10fOcstuuKMAaucS+c3xGO+v5kTCPhIA8Bx24tiTdMJK3rbb28Qyejp4+nBVJ/HQOc6jBO
 vohsEwKnaWyEEOk2FWtoTCxu9F2YorqMVKNN6czDSd0zhYDeLMZ7p5zTYsiGVMXIeyHFYkk4c6G
 JxCaoVLA8YfeCKYqw1JlTjBVEnRihlgdzidqYeb9lTxNwxII4Y1MOSFYzsY0QDc+NV2os7Q/duu
 Ev9yXlgAbrEboY505MQqb1WtOOzp73pdFlwnyJJkaXbZgzbQfJQdvCHbUaGQiqusZxgkUv2imGN
 mwd0sSV0Hm6sTQXfW2DmhzAvlMcn7neAilGMfmVwQaYSoraSiIvh0wAcHSCY0ZEWlxaeZsO8Ihv
 /oQsqs6AoGnmp8EuikhEeVpITrdNIKrVbFOp5+8v/jCaD5esCId4sxjEJy8oQj+CzqFpiuQuVJL
 YsjMeSA6/DhE8HN5jHw==
X-Authority-Analysis: v=2.4 cv=FZiiV5+6 c=1 sm=1 tr=0 ts=6b1690f2 cx=c_pps
 a=NaJOksh5yBwW9//Q5C/Ubg==:117 a=NaJOksh5yBwW9//Q5C/Ubg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=KDzEjHMMTas96-nIEKpj:22 a=X7Ea-ya5AAAA:8 a=Vr8a0P_S2LBUWXvOSy4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX3damxT3PhmmP
 oLnaWKtfwX/4eiv7XdwPL9iHc23xtTZC2cXtiy4KhpqGiH00A/EskdrwqecyVx+GrYairnI/Vj3
 65YOMigBfYUkTXh2Pv5GCGBbmP7P5rk=
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 impostorscore=0 adultscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 phishscore=0 suspectscore=0 priorityscore=1501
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_96_XX,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use runtime ATOMICS detection when the build does not guarantee LSE.
This lets generic armv8-a builds emit LSE instructions on capable CPUs
while retaining the existing LL/SC sequences on CPUs without LSE.

Generic builds already use compiler outlined atomics to select LSE or
LL/SC at runtime for compiler-generated operations. The BPF JIT emits
its atomic sequences directly, bypassing that mechanism. This change
brings JIT-generated atomics in line with compiler-generated atomics
and can improve performance under contention on LSE-capable CPUs.

Signed-off-by: Nick Hudson <nhudson@akamai.com>
---
 lib/bpf/bpf_jit_arm64.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/lib/bpf/bpf_jit_arm64.c b/lib/bpf/bpf_jit_arm64.c
index 4b897dccb8..ab799c471b 100644
--- a/lib/bpf/bpf_jit_arm64.c
+++ b/lib/bpf/bpf_jit_arm64.c
@@ -8,6 +8,7 @@
 
 #include <rte_common.h>
 #include <rte_byteorder.h>
+#include <rte_cpuflags.h>
 #include <rte_debug.h>
 
 #include "bpf_impl.h"
@@ -1031,15 +1032,18 @@ emit_stxr(struct a64_jit_ctx *ctx, bool is64, uint8_t rs, uint8_t rt,
 	emit_insn(ctx, insn, check_reg(rs) || check_reg(rt) || check_reg(rn));
 }
 
-static int
+static bool
 has_atomics(void)
 {
-	int rc = 0;
-
+	/*
+	 * Use LSE when guaranteed by the build or detected at runtime, as with
+	 * compiler-generated outlined atomics.
+	 */
 #if defined(__ARM_FEATURE_ATOMICS) || defined(RTE_ARM_FEATURE_ATOMICS)
-	rc = 1;
+	return true;
+#else
+	return rte_cpu_get_flag_enabled(RTE_CPUFLAG_ATOMICS) == 1;
 #endif
-	return rc;
 }
 
 static void
-- 
2.54.0 (Apple Git-157)

