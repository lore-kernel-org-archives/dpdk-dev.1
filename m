Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0859E606A330
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=lo2sAmcj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0924B40615;
	Mon, 30 Nov 2026 17:33:45 +0100 (CET)
Received: from mx0a-00190b01.pphosted.com (mx0a-00190b01.pphosted.com
 [67.231.149.131])
 by mails.dpdk.org (Postfix) with ESMTPS id 0285440615
 for <dev@dpdk.org>; Mon, 30 Nov 2026 17:33:42 +0100 (CET)
Received: from pps.filterd (m0409408.ppops.net [127.0.0.1])
 by m0409408.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6AUBlJgt2573959; Mon, 30 Nov 2026 16:33:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=apr2026.eng; bh=cICQPyOMY
 vApeIH9gNFg01kNkjg6e6pR0Hp3uYK5fvA=; b=lo2sAmcj1AItEwT6Amvtgb0bz
 JcNfnz8ovaTc/ImtBAFBlhnT7TmhIAKc+1XIyLf4YiHdEq3+rI2A8a3EvciZg1+h
 Hur8ErsC92GjufKJFp6o16+1x9tHBSvf8Yd4p6400g/BB+npjc86U5giZtVEed6s
 2SuaH4Ge31P6VoKMODD4bzTF58xy89sI6FEq4McUgXbUT7qy4zlc1bUt/OS+czr8
 /oUngJODxb1pFGZHY5Qn6zI6tZ3PyUBoBhAyH3Bkj58F+vFHbJa8hgSEE6BJ56WZ
 mZKo7Cvv1dV4Jn2OPG0BKNOdSOGA8pZiWy+VbSRCYRAQZ/93oEHcyVnmkP/Dw==
Received: from prod-mail-ppoint2 (prod-mail-ppoint2.akamai.com [184.51.33.19])
 by m0409408.ppops.net-00190b01. (PPS) with ESMTPS id 4j8arc698m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 16:33:38 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint2.akamai.com [127.0.0.1])
 by prod-mail-ppoint2.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6AUGMXvk012788; Mon, 30 Nov 2026 11:33:36 -0500
Received: from prod-mail-relay01.akamai.com ([172.27.118.31])
 by prod-mail-ppoint2.akamai.com (PPS) with ESMTP id 4j7u5yrk5x-1;
 Mon, 30 Nov 2026 11:33:36 -0500 (EST)
Received: from ubuntu-26-04 (prod-aoa-csiteclt14.bos01.corp.akamai.com
 [172.27.97.51])
 by prod-mail-relay01.akamai.com (Postfix) with ESMTP id 965C280;
 Mon, 30 Nov 2026 16:33:35 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Marat Khalili <qm2k21@gmail.com>
Subject: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
Date: Mon, 30 Nov 2026 16:33:06 +0000
Message-ID: <20261130163306.11116-4-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130163306.11116-1-nhudson@akamai.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11982
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2611040000
 definitions=main-2611300065
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX7i3U6eWHpyxn
 IhB3lvZ6t2WOJbwuE90e9g9qTtzPm7IyadwzdaZlBGghYMtRUGqoxHc/XIXBrhunOIXA1uS5Vq+
 5jQrUpvzk86BSUOVSHhsPzK1Dwr9gUO+msg+FIS+Afhdkeert6XhpCJzB1pFwjbumRMzyYGw5ex
 qIyn/hUUXR2fLC67ckKM42BusyIpOW1T4xxcBItUaq8ehQHz9sjd/qiyRblUHiLhpz3Rh7c/F8o
 TwQfiUdDXS9iXiRd5/AP233asqTOMSjnQfa8Ig32dsS115aNLSAl9VioKcLFpRLtXUbfN/bZkeM
 VxryXBEOEmq3YYf6G2oby2oqqhCtniTDztwhGn0jR6qSW2GAwz4bV+bZBsvLHj9/kLPZDg5Zpet
 TGEB/+oLduz6l0AsgmoFUmrUWWXwn9Us1IH4EHN9/hCYPFzVEBMrY1I9BNRv05k1j/Gn7tHpAEG
 uD9V9zaS1nzADTpiC6A==
X-Proofpoint-GUID: UdBPtkM0gBTZDTikqQs6nUBt_qhDUy8i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfXzFVK98yz+gci
 BlpwkGqSgE4rJmRcsZAX9KVxIh0jESQf0yL/Bf5e0PKlps4BpZ1aBxI0cxju8cjYLSgafBRbX9O
 K5C3Ajq+7DalbOEzlsAtCY2At/4qt7o=
X-Proofpoint-ORIG-GUID: UdBPtkM0gBTZDTikqQs6nUBt_qhDUy8i
X-Authority-Analysis: v=2.4 cv=AcQkjHXG c=1 sm=1 tr=0 ts=6b0da562 cx=c_pps
 a=BpD+HMUBsFIkYY1OQe22Yw==:117 a=BpD+HMUBsFIkYY1OQe22Yw==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=BYUV7c42er6_Rx9bq0XK:22 a=X7Ea-ya5AAAA:8 a=rgRdGghZJmvHvaLgEQcA:9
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use LSE instructions when __ARM_FEATURE_ATOMICS or
RTE_ARM_FEATURE_ATOMICS is defined. Otherwise, check runtime CPU flags
before selecting LSE instructions for JIT-generated code.

Signed-off-by: Nick Hudson <nhudson@akamai.com>
---
 lib/bpf/bpf_jit_arm64.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/bpf/bpf_jit_arm64.c b/lib/bpf/bpf_jit_arm64.c
index 4b897dccb8..8e17c21e8f 100644
--- a/lib/bpf/bpf_jit_arm64.c
+++ b/lib/bpf/bpf_jit_arm64.c
@@ -8,6 +8,7 @@
 
 #include <rte_common.h>
 #include <rte_byteorder.h>
+#include <rte_cpuflags.h>
 #include <rte_debug.h>
 
 #include "bpf_impl.h"
@@ -1031,15 +1032,14 @@ emit_stxr(struct a64_jit_ctx *ctx, bool is64, uint8_t rs, uint8_t rt,
 	emit_insn(ctx, insn, check_reg(rs) || check_reg(rt) || check_reg(rn));
 }
 
-static int
+static bool
 has_atomics(void)
 {
-	int rc = 0;
-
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

