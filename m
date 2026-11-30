Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705A1606A32A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=py5OIZjn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3661A402E3;
	Mon, 30 Nov 2026 17:33:42 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id 69669402E3
 for <dev@dpdk.org>; Mon, 30 Nov 2026 17:33:41 +0100 (CET)
Received: from pps.filterd (m0050102.ppops.net [127.0.0.1])
 by m0050102.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6AUBkYYg3776969; Mon, 30 Nov 2026 16:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=apr2026.eng; bh=kxz0uSigI
 cHU47Km+bsetQ0CYvxn8c75hAzq60JYl2M=; b=py5OIZjnH1xh4sTNqoncBbULv
 FKymIcUwUXoYvbUGJO8KXS74JaDHZZQcqOH7/vbn9sDzWk0YqXHHY3BK56ip7bRc
 MzRf/EcKiNab5J1Kfg4laa9UP64L/0czyrWqmxbPZGlxegQ9Xh/db0Vo/QAPMOUk
 jptSmprq0uTxwTM22upq/dl72LurDro1jGesygtj5iGvLo6t2vc9/eDMYEQ45Gez
 mTTUlKD9zwQB+Nuepjx6uIAeGLC4KCN3vFhBjmFjxgV3AzISimtif/p/P+aHcKAo
 3jMhJNS7Wo1V8ez0KGTTN0KRlQeN6PyquCAeBlH6ZhzVy2Url3XRs+UOKOw0A==
Received: from prod-mail-ppoint5 (prod-mail-ppoint5.akamai.com [184.51.33.60])
 by m0050102.ppops.net-00190b01. (PPS) with ESMTPS id 4j7mwg2e43-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 16:33:36 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint5.akamai.com [127.0.0.1])
 by prod-mail-ppoint5.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6AUGMTAN023026; Mon, 30 Nov 2026 08:33:35 -0800
Received: from prod-mail-relay01.akamai.com ([172.27.118.31])
 by prod-mail-ppoint5.akamai.com (PPS) with ESMTP id 4j7wtbg7bu-1;
 Mon, 30 Nov 2026 08:33:35 -0800 (PST)
Received: from ubuntu-26-04 (prod-aoa-csiteclt14.bos01.corp.akamai.com
 [172.27.97.51])
 by prod-mail-relay01.akamai.com (Postfix) with ESMTP id 988AFE;
 Mon, 30 Nov 2026 16:33:34 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>
Subject: [PATCH 2/3] eal: select 128-bit CAS by LSE support
Date: Mon, 30 Nov 2026 16:33:05 +0000
Message-ID: <20261130163306.11116-3-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130163306.11116-1-nhudson@akamai.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX7TvfQqFNj0lK
 idWkh+vkZBFlZxobKaFOI5c7794JmluX8QhnRWxCZZD1U/eI0H0NM5W8DSUFWQeS7gVgWIhAypF
 ODFYwAfy0vv1nVF/QINVq6umfi+e6lVwbjxOzVbjpH5HtrqnBBjr4tF15hjS/SHH71aGLlvk8RP
 8ydgsAmxeLexDFNTlZU+pCyFxsDKWOwzfPGg1vaRCTwAKoGMtJqGUdqvuFdGDJkxxoKMOrKOcTJ
 /ACq67ERjohKmEb1/RFR98VL6KZToskWv/HBJmRzDZqyW5Q2MBOFK4Kw2+0KftsQSBpZw1gnPoO
 wl9w9tQ1F/w2Zv3C02IMCbswhWCfXgMIXgSZW1In81OBYi9UXAG8RZ49h1yW50AWqH+3ASHyf2w
 lDiSC5NbJNNh3kZ93CpQmEFxAjWmaWC2WnURVz77wz98GnvOLov9ZgjsXMlytEnqwsxTHNOyU1V
 91IpYXKvt0D427fPerA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX6T0Ex+3Cugdb
 plC29VZteqAnpEkz0DbcJxpkFFsN4LzI2iCtddCEQPwGwaRGP2v4AjAW00tjxwdnFYcshlctKdw
 oqXZraRVH0WCft8bxwPU/LKsQ8dGAtU=
X-Authority-Analysis: v=2.4 cv=DaaCOftW c=1 sm=1 tr=0 ts=6b0da560 cx=c_pps
 a=NpDlK6FjLPvvy7XAFEyJFw==:117 a=NpDlK6FjLPvvy7XAFEyJFw==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=Pq72nHwyFlvh3xMh7ENp:22 a=X7Ea-ya5AAAA:8 a=bO-PCIEnsT1hgcv8KS0A:9
X-Proofpoint-GUID: lLAOwTm3LHuFIWF_lODuF_SPGP-xLoKq
X-Proofpoint-ORIG-GUID: lLAOwTm3LHuFIWF_lODuF_SPGP-xLoKq
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11982
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1011
 impostorscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0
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

Use inline CASP instructions when __ARM_FEATURE_ATOMICS or
RTE_ARM_FEATURE_ATOMICS is defined. Otherwise, use AArch64 outlined
CAS helpers, which select LSE or LL/SC based on runtime HWCAP when
supported by the compiler. Retain the LL/SC fallback for older
toolchains without outlined helpers.

Signed-off-by: Nick Hudson <nhudson@akamai.com>
---
 lib/eal/arm/include/rte_atomic_64.h | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/lib/eal/arm/include/rte_atomic_64.h b/lib/eal/arm/include/rte_atomic_64.h
index 604e777bcd..b976d8c23b 100644
--- a/lib/eal/arm/include/rte_atomic_64.h
+++ b/lib/eal/arm/include/rte_atomic_64.h
@@ -34,6 +34,18 @@ rte_atomic_thread_fence(rte_memory_order memorder)
 
 /*------------------------ 128 bit atomic operations -------------------------*/
 
+#if defined(RTE_CC_CLANG) || (defined(RTE_CC_GCC) && GCC_VERSION >= 100100)
+#define __RTE_ARM64_HAS_OUTLINE_ATOMICS
+__extension__ extern __int128 __aarch64_cas16_relax(__int128, __int128,
+		__int128 *);
+__extension__ extern __int128 __aarch64_cas16_acq(__int128, __int128,
+		__int128 *);
+__extension__ extern __int128 __aarch64_cas16_rel(__int128, __int128,
+		__int128 *);
+__extension__ extern __int128 __aarch64_cas16_acq_rel(__int128, __int128,
+		__int128 *);
+#endif
+
 #if defined(__ARM_FEATURE_ATOMICS) || defined(RTE_ARM_FEATURE_ATOMICS)
 
 #if defined(RTE_CC_CLANG)
@@ -115,6 +127,21 @@ rte_atomic128_cmp_exchange(rte_int128_t *dst, rte_int128_t *exp,
 	else
 		__cas_128_acq_rel(dst, exp, desired);
 	old = *exp;
+#elif defined(__RTE_ARM64_HAS_OUTLINE_ATOMICS)
+	if (success == rte_memory_order_relaxed)
+		old.int128 = __aarch64_cas16_relax(expected.int128, desired.int128,
+				&dst->int128);
+	else if (success == rte_memory_order_acquire)
+		old.int128 = __aarch64_cas16_acq(expected.int128, desired.int128,
+				&dst->int128);
+	else if (success == rte_memory_order_release)
+		old.int128 = __aarch64_cas16_rel(expected.int128, desired.int128,
+				&dst->int128);
+	else
+		old.int128 = __aarch64_cas16_acq_rel(expected.int128, desired.int128,
+				&dst->int128);
+
+	*exp = old;
 #else
 #define __HAS_ACQ(mo) ((mo) != rte_memory_order_relaxed && (mo) != rte_memory_order_release)
 #define __HAS_RLS(mo) ((mo) == rte_memory_order_release || (mo) == rte_memory_order_acq_rel || \
@@ -188,6 +215,8 @@ rte_atomic128_cmp_exchange(rte_int128_t *dst, rte_int128_t *exp,
 	return (old.int128 == expected.int128);
 }
 
+#undef __RTE_ARM64_HAS_OUTLINE_ATOMICS
+
 #ifdef __cplusplus
 }
 #endif
-- 
2.54.0 (Apple Git-157)

