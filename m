Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E29606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVWDNKAO
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 26B9040251;
	Wed, 16 Dec 2026 12:16:17 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 0127F40251
 for <dev@dpdk.org>; Wed, 16 Dec 2026 12:16:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797419777; x=1828955777;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vJwqm/PKaWmuQUKFWqlo70+xyyOkJrBSAPu7Xyy2eAA=;
 b=fVWDNKAOkZvttw1HK0qpiOIyb6hPcypr6FRv+a9SNQraySguEK5bF4og
 509gZJkmQUB1XWV+Uor4lhWglLql9Fkwp/EivrEk8LzX48qU0KZzfLw0R
 9vs+QHB0QS9INT3YuCFqP9MGrwv8hQUE6KWTGCwlfFn/vYC2AYqcTkK/p
 a3Pww647k98cb68RAWLt8nkZQ8VYa0ZJlEWMgGZGcYKx2PCRwHbefsSeA
 Xu6mGPtFLAfUGfpo4e8I7QxBNre2c3y8r0NtvNiLUPlQ9QCYQeLuOHtO4
 xvcavucvSKsyGHhdn5BqIGL2y0IQ9jX7OQbnFCckKbrcexVpZJQc3KNlw g==;
X-CSE-ConnectionGUID: 8Uxtg0HWRwKewvA0ScWQZw==
X-CSE-MsgGUID: imSIacCbTsSMV8sYG1h7Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6523369"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6523369"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:16:15 -0800
X-CSE-ConnectionGUID: ItfWAkEVReSOgi/hgEvK4A==
X-CSE-MsgGUID: IYzAC6THRgCL18ATWS+VIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19041774"
Received: from silpixa00401749.ir.intel.com ([10.20.224.233])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 03:16:14 -0800
From: Radu Nicolau <radu.nicolau@intel.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, Radu Nicolau <radu.nicolau@intel.com>,
 Kai Ji <kai.ji@intel.com>
Subject: [PATCH v2 1/2] crypto/ipsec_mb: rework if statement
Date: Wed, 16 Dec 2026 11:15:51 +0000
Message-ID: <20261216111611.492617-1-radu.nicolau@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208122927.140035-1-radu.nicolau@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Merge if statement into the switch statement below.
Small performance improvement noted especially for bursts of small pachets.

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
Acked-by: Kai Ji <kai.ji@intel.com>
---
 drivers/crypto/ipsec_mb/pmd_aesni_mb.c | 43 +++++++++-----------------
 1 file changed, 15 insertions(+), 28 deletions(-)

diff --git a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
index ab917b3fe4..f8fac82c6d 100644
--- a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
+++ b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
@@ -1827,7 +1827,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 	struct rte_mbuf *m_src = op->sym->m_src, *m_dst;
 	struct aesni_mb_qp_data *qp_data = ipsec_mb_get_qp_private_data(qp);
 	struct aesni_mb_session *session;
-	uint32_t m_offset;
+	uint32_t m_offset, s_offset = 0;
 	int oop;
 	uint32_t auth_off_in_bytes;
 	uint32_t ciph_off_in_bytes;
@@ -1947,23 +1947,6 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 	else
 		m_offset = op->sym->cipher.data.offset;
 
-#if IMB_VERSION(3, 0, 0) > IMB_VERSION_NUM
-	if (cipher_mode == IMB_CIPHER_ZUC_EEA3)
-		m_offset >>= 3;
-	else if (cipher_mode == IMB_CIPHER_SNOW3G_UEA2)
-		m_offset = 0;
-	else if (cipher_mode == IMB_CIPHER_KASUMI_UEA1)
-		m_offset = 0;
-#else
-	if (cipher_mode == IMB_CIPHER_ZUC_EEA3 ||
-		cipher_mode == IMB_CIPHER_SNOW3G_UEA2 ||
-		cipher_mode == IMB_CIPHER_KASUMI_UEA1 ||
-		cipher_mode == IMB_CIPHER_SNOW5G_NEA4 ||
-		cipher_mode == IMB_CIPHER_AES_NEA5 ||
-		cipher_mode == IMB_CIPHER_ZUC_NEA6)
-		m_offset >>= 3;
-#endif
-
 	/* Set digest output location */
 	if (job->hash_alg != IMB_AUTH_NULL &&
 			session->auth.operation == RTE_CRYPTO_AUTH_OP_VERIFY) {
@@ -1990,15 +1973,6 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 	 * digest length as specified in the relevant IPsec RFCs
 	 */
 
-	/* Data Parameters */
-	if (sgl) {
-		job->src = NULL;
-		job->dst = NULL;
-	} else {
-		job->src = rte_pktmbuf_mtod(m_src, uint8_t *);
-		job->dst = rte_pktmbuf_mtod_offset(m_dst, uint8_t *, m_offset);
-	}
-
 	switch (job->hash_alg) {
 	case IMB_AUTH_AES_CCM:
 		job->hash_start_src_offset_in_bytes = op->sym->aead.data.offset;
@@ -2091,7 +2065,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 		 * Adding offset as a bug exists in the IPsec MB library which is
 		 * fixed after v2.0 release.
 		 */
-		job->src += op->sym->aead.data.offset;
+		s_offset = op->sym->aead.data.offset;
 		job->msg_len_to_hash_in_bytes =
 					op->sym->aead.data.length;
 		job->iv = rte_crypto_op_ctod_offset(op, uint8_t *,
@@ -2138,6 +2112,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 	switch (job->cipher_mode) {
 	/* ZUC requires length and offset in bytes */
 	case IMB_CIPHER_ZUC_EEA3:
+		m_offset >>= 3;
 		job->cipher_start_src_offset_in_bytes =
 					op->sym->cipher.data.offset >> 3;
 		job->msg_len_to_cipher_in_bytes =
@@ -2147,11 +2122,13 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 	case IMB_CIPHER_SNOW3G_UEA2:
 	case IMB_CIPHER_KASUMI_UEA1:
 #if IMB_VERSION(3, 0, 0) > IMB_VERSION_NUM
+		m_offset = 0;
 		job->cipher_start_src_offset_in_bits =
 					op->sym->cipher.data.offset;
 		job->msg_len_to_cipher_in_bits =
 					op->sym->cipher.data.length;
 #else
+		m_offset >>= 3;
 		job->cipher_start_src_offset_in_bytes =
 					op->sym->cipher.data.offset >> 3;
 		job->msg_len_to_cipher_in_bytes =
@@ -2183,6 +2160,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 	case IMB_CIPHER_SNOW5G_NEA4:
 	case IMB_CIPHER_AES_NEA5:
 	case IMB_CIPHER_ZUC_NEA6:
+		m_offset >>= 3;
 		job->cipher_start_src_offset_in_bytes =
 					op->sym->cipher.data.offset >> 3;
 		job->msg_len_to_cipher_in_bytes =
@@ -2204,6 +2182,15 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 		job->msg_len_to_cipher_in_bytes = op->sym->cipher.data.length;
 	}
 
+	/* Data Parameters */
+	if (sgl) {
+		job->src = NULL;
+		job->dst = NULL;
+	} else {
+		job->src = rte_pktmbuf_mtod_offset(m_src, uint8_t *, s_offset);
+		job->dst = rte_pktmbuf_mtod_offset(m_dst, uint8_t *, m_offset);
+	}
+
 	/* NULL cipher OOP SGL case handled by the linear buffer SGL code */
 	if (cipher_mode == IMB_CIPHER_NULL && oop && !sgl) {
 		memcpy(job->dst + job->cipher_start_src_offset_in_bytes,
-- 
2.52.0

