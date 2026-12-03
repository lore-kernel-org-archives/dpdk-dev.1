Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D97606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=SRkm5FT9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DA7BE40E78;
	Mon,  7 Dec 2026 11:56:53 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id ADC8F40E6E
 for <dev@dpdk.org>; Mon,  7 Dec 2026 11:56:52 +0100 (CET)
Received: from pps.filterd (m0050096.ppops.net [127.0.0.1])
 by m0050096.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6B79wDV7875325; Mon, 7 Dec 2026 10:56:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=apr2026.eng; bh=sWJ9yvhwy
 2eNxb0Umxo0doJCilq4Cn4tEUXJ2mE9J5g=; b=SRkm5FT9S6nJMrH0a2GKgJ1zr
 roitQr+0xAW0Mw46QsNrJ8VbFwCE8yaR+QTcrog3O9+hfuM+DUUYKds+gI7olRyh
 AvATtOyDIBTvDefJzUctNRTQCh5aVOJw4r4raZVnvteBoWM9ucYldf4LBFEI/V1j
 utoQNe8Ux0yx5wrqoteKjEguqWyXeD/0mZ6kT3BJOE2+ymfWB/dJZbHrOxYqBhfs
 mlsh2Q5ZXR1P9ipn6xALAeZMhuGwLR9mPeVxLHPUh4eoWr+Fz3SupfZmnoDFnjtE
 qPDJCEAXhc3hJL7N8OqkROfwHJnC9m/9xblvaeDtDrfpul3HsY/kmjY8bxcmw==
Received: from prod-mail-ppoint8
 (a72-247-45-34.deploy.static.akamaitechnologies.com [72.247.45.34] (may be
 forged))
 by m0050096.ppops.net-00190b01. (PPS) with ESMTPS id 4jcbw8d17g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 10:56:48 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint8.akamai.com [127.0.0.1])
 by prod-mail-ppoint8.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6B7ADCtS013928; Mon, 7 Dec 2026 05:56:48 -0500
Received: from prod-mail-relay03.akamai.com ([172.27.164.88])
 by prod-mail-ppoint8.akamai.com (PPS) with ESMTP id 4jcetxuvsw-1;
 Mon, 07 Dec 2026 05:56:47 -0500 (EST)
Received: from ubuntu-26-04 (prod-aoa-dallas2clt14.dfw02.corp.akamai.com
 [172.27.166.123])
 by prod-mail-relay03.akamai.com (Postfix) with ESMTP id 46CF921D;
 Mon,  7 Dec 2026 10:56:47 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>
Subject: [PATCH v2 2/3] eal: select 128-bit CAS by LSE support
Date: Thu,  3 Dec 2026 06:54:11 +0000
Message-ID: <20261203065412.26062-3-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203065412.26062-1-nhudson@akamai.com>
References: <20261203065412.26062-1-nhudson@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2612030000
 definitions=main-2612070030
X-Proofpoint-ORIG-GUID: bQQyonUX2S4hPJEGNYx3EDit43PZ-fma
X-Proofpoint-GUID: bQQyonUX2S4hPJEGNYx3EDit43PZ-fma
X-Authority-Analysis: v=2.4 cv=KP/Pn1Fo c=1 sm=1 tr=0 ts=6b1690f0 cx=c_pps
 a=YfDTZII5gR69fLX6qI1EXA==:117 a=YfDTZII5gR69fLX6qI1EXA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=8P__5Em-pwOPtXrf4HJ0:22 a=X7Ea-ya5AAAA:8 a=bO-PCIEnsT1hgcv8KS0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX4boW1z70LIuq
 lIJtmTKvtSTWC0Vco8lnzQZSg1dGK4rA7SWYSLZO7Dib0Jr/HkAjdTNaCZTqWLvMzUumkZOGk5N
 5NLUTICJUe/1vutLuBlUucOkrGb64bYJv5hmwWgNnaWlp/ALkLOy5aqzxiXCbScvthg6s7RL3Tt
 eLYeJJB1UWeUpf0ViEy969+7BdElYFhACHSCWkWQfR3wl7/P131YaOz/31wPzKLzE5Pm044xAbp
 /BX4QDM/9yMSB5qxXcHtiKSHmjaiGp3W8wOd2GDV8u/WyN0ruq/itXoVfLFBRyLwNJzIEqqTEdR
 hbJOfcyHeSf+oVsZyVA6ab/ZPa4SA+Rk03qLdQf4JZ2vLDAM9hFn+3Umn88LkqnBVeTCSFVoUea
 7oYVJO26mCeILRiOBiQWKNjrOlYDGNE/HvRFyqNhkio9wxkL8rHB3X4c5aVRRxAntW/yWp/tEtQ
 QqFx7cUsP1LtcVEDI+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX/4WQPa8fLdRx
 CiDl7XQY+gxjvb5NxMrd0CecU4znvHsC7w8C8AVxHt3ALa9KUfW84EVYPInO9BGXyB5Jq+A8GIM
 TkWakKzCOn1FH4v27OVjtRuzfbGeKF4=
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 adultscore=0 malwarescore=0
 bulkscore=0 clxscore=1015 phishscore=0 impostorscore=0 suspectscore=0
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

Use inline CASP instructions when __ARM_FEATURE_ATOMICS or
RTE_ARM_FEATURE_ATOMICS is defined. Otherwise, use AArch64 outlined
CAS helpers, which select LSE or LL/SC based on runtime HWCAP when
supported by the compiler. Retain the LL/SC fallback for older
toolchains without outlined helpers.

Signed-off-by: Nick Hudson <nhudson@akamai.com>
---
 lib/eal/arm/include/rte_atomic_64.h | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/lib/eal/arm/include/rte_atomic_64.h b/lib/eal/arm/include/rte_atomic_64.h
index 604e777bcd..3cafc31bc4 100644
--- a/lib/eal/arm/include/rte_atomic_64.h
+++ b/lib/eal/arm/include/rte_atomic_64.h
@@ -34,6 +34,19 @@ rte_atomic_thread_fence(rte_memory_order memorder)
 
 /*------------------------ 128 bit atomic operations -------------------------*/
 
+#if (defined(RTE_CC_CLANG) && __clang_major__ >= 12) || \
+		(defined(RTE_CC_GCC) && GCC_VERSION >= 100100)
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
@@ -115,6 +128,21 @@ rte_atomic128_cmp_exchange(rte_int128_t *dst, rte_int128_t *exp,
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
@@ -188,6 +216,8 @@ rte_atomic128_cmp_exchange(rte_int128_t *dst, rte_int128_t *exp,
 	return (old.int128 == expected.int128);
 }
 
+#undef __RTE_ARM64_HAS_OUTLINE_ATOMICS
+
 #ifdef __cplusplus
 }
 #endif
-- 
2.54.0 (Apple Git-157)

