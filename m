Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D64606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 12:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lu0xi0FO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 77F8440431;
	Tue,  8 Dec 2026 13:29:35 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id D99D8402ED
 for <dev@dpdk.org>; Tue,  8 Dec 2026 13:29:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796732975; x=1828268975;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Ew/3Rlh7zkkTPmtpG7wl2z3RLYT070blQ3V78oI/0Q0=;
 b=Lu0xi0FO2Xv+CoOu8b1ocYGXsmUoikLdGrcdCEaDvRU+LH7IKomexcg5
 lI02m7mD9nGlR3lJ8wURzL8D7dZZ5bNwvOO5STZPjfJh5V96lBeKtm7Oq
 D+rY0D3N2FfCmAMYI5K7VJSagtRqogSCs6ivkZY+VwV+YVJOyrcHJMlTQ
 47TH8AwqMD0nOMsXpYfzrC99AgPwNkvQ/tg2uWeAxKt2o+ynVqDuiJRm1
 QWNC+E/Gz9QhEYvG1WCaJTZUfvtSGl9sRoRYkqGJD11rq+p7oSrWHsdu2
 AGgJjedD6ZUAKzZ5qsfRwgf/2h7nAOVQclyVneCyf6LxFkCMLFRTrzJQv w==;
X-CSE-ConnectionGUID: L6rG27GnQHiQejaPWlUaVQ==
X-CSE-MsgGUID: BznCqH4ET1i54yT0MfdOJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5529133"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5529133"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:29:33 -0800
X-CSE-ConnectionGUID: rTXH9HWiRYiYoROdXq0D+w==
X-CSE-MsgGUID: TdHM6CxvQGeQ4x9cJDNaWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15563049"
Received: from silpixa00401749.ir.intel.com ([10.20.224.233])
 by fmviesa010.fm.intel.com with ESMTP; 08 Dec 2026 04:29:31 -0800
From: Radu Nicolau <radu.nicolau@intel.com>
To: dev@dpdk.org
Cc: Radu Nicolau <radu.nicolau@intel.com>,
	Kai Ji <kai.ji@intel.com>
Subject: [PATCH] crypto/ipsec_mb: small performance improvement
Date: Tue,  8 Dec 2026 12:29:23 +0000
Message-ID: <20261208122927.140035-1-radu.nicolau@intel.com>
X-Mailer: git-send-email 2.52.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Merge if statement into the switch statement below,
gaining ~10 cycles per packet.

Using __rte_always_inline gained ~5 cycles on each case.

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 drivers/crypto/ipsec_mb/pmd_aesni_mb.c | 49 ++++++++++----------------
 1 file changed, 18 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
index ab917b3fe4..a084bde36c 100644
--- a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
+++ b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
@@ -1819,7 +1819,7 @@ aesni_mb_digest_appended_in_src(struct rte_crypto_op *op, IMB_JOB *job,
  * - -1 if invalid session or errors allocating SGL linear buffer,
  *   IMB_JOB will not be filled
  */
-static inline int
+static __rte_always_inline int
 set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 		struct rte_crypto_op *op, uint8_t *digest_idx,
 		IMB_MGR *mb_mgr, pid_t pid)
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
@@ -2236,7 +2223,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
  * IMB_JOB job structure for submission to the multi buffer library for
  * processing.
  */
-static inline int
+static __rte_always_inline int
 set_sec_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 			struct rte_crypto_op *op, uint8_t *digest_idx)
 {
@@ -2381,7 +2368,7 @@ post_process_sgl_linear(struct rte_crypto_op *op, IMB_JOB *job,
  * - Returns processed crypto operation.
  * - Returns NULL on invalid job
  */
-static inline struct rte_crypto_op *
+static __rte_always_inline struct rte_crypto_op *
 post_process_mb_job(struct ipsec_mb_qp *qp, IMB_JOB *job)
 {
 	struct rte_crypto_op *op = (struct rte_crypto_op *)job->user_data;
-- 
2.52.0

