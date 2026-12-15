Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEAA606A322
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEt3JS3x
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7CDB2401CD;
	Tue, 15 Dec 2026 12:00:26 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id E6DEC40169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 12:00:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797332425; x=1828868425;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=OWXhUZECkz7umYkV2E8/MgFQLvFisJW9lO2DKdAT+Pc=;
 b=EEt3JS3xlBposY43NVj1crd7HOBpM72VC8nlmRHeC9vTjDOLIAhH7WBe
 k2dF0q4s2+2bGZzdpgo0Gyw8ZU5Qzq2s3jNKv0y4Lon2N6VdNkMEKQB2Z
 vKBquOcIyjA2USZ1Oh0NBxMgCF4T9oyVwtkHKxk9+UqCf9q6pZfw5Xeg9
 iJzmd3SkIDUU4Ery3I+D/NYaxEQVCoJqzEyb8HepVDWUKpwYnB3zcTOHj
 OxFO65+yy9ugllalOtmGsRp20AmiRZVmcPv8++ULdm9xHmitAKpEzg3oZ
 k2gs3GXDApOu/yry2YVY78259gQozK6l8gYDjtJ7bMgATarZZdPd3vp/N w==;
X-CSE-ConnectionGUID: HZMdu+YrSFKMtcMLI+Xoxg==
X-CSE-MsgGUID: ZWS0JyyJSRSQJ8T9ZVBSNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="647410"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="647410"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:00:23 -0800
X-CSE-ConnectionGUID: 9kgsLnHfQ8OhoMVhpHorVQ==
X-CSE-MsgGUID: 3xihB13HQ4W/w5ebnKSAHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16750463"
Received: from silpixa00401749.ir.intel.com ([10.20.224.233])
 by orviesa004.jf.intel.com with ESMTP; 15 Dec 2026 03:00:23 -0800
From: Radu Nicolau <radu.nicolau@intel.com>
To: dev@dpdk.org
Cc: Radu Nicolau <radu.nicolau@intel.com>,
	Kai Ji <kai.ji@intel.com>
Subject: [PATCH 1/3] crypto/qat: add AES_XTS support for Gen6
Date: Tue, 15 Dec 2026 11:00:13 +0000
Message-ID: <20261215110020.359299-1-radu.nicolau@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable AES_XTS 128 and 256 on QAT Gen 6 devices.

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c |  6 ++++
 drivers/crypto/qat/dev/qat_sym_pmd_gen1.c    | 38 ++++++++++++++++++++
 drivers/crypto/qat/qat_sym_session.c         | 31 ++++++++++++++--
 drivers/crypto/qat/qat_sym_session.h         |  8 +++++
 4 files changed, 80 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c b/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
index 7f810cfcc1..cf8d7cb93e 100644
--- a/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
+++ b/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
@@ -60,6 +60,12 @@ static struct rte_cryptodev_capabilities qat_sym_crypto_caps_gen6[] = {
 		CAP_SET(block_size, 16),
 		CAP_RNG(key_size, 16, 32, 16), CAP_RNG(digest_size, 8, 16, 4),
 		CAP_RNG(aad_size, 0, 240, 1), CAP_RNG(iv_size, 12, 12, 12)),
+#ifdef RTE_QAT_IPSECMB
+/*IPSec MB required to pre-compute the AES-XTS tweak */
+	QAT_SYM_CIPHER_CAP(AES_XTS,
+		CAP_SET(block_size, 16),
+		CAP_RNG(key_size, 32, 64, 32), CAP_RNG(iv_size, 16, 16, 0)),
+#endif
 	QAT_SYM_AEAD_CAP(CHACHA20_POLY1305,
 		CAP_SET(block_size, 64),
 		CAP_RNG(key_size, 32, 32, 0),
diff --git a/drivers/crypto/qat/dev/qat_sym_pmd_gen1.c b/drivers/crypto/qat/dev/qat_sym_pmd_gen1.c
index 6da0f6c645..aa2a1518e9 100644
--- a/drivers/crypto/qat/dev/qat_sym_pmd_gen1.c
+++ b/drivers/crypto/qat/dev/qat_sym_pmd_gen1.c
@@ -248,6 +248,18 @@ qat_sym_build_op_cipher_gen1(void *in_op, struct qat_sym_session *ctx,
 		return -EINVAL;
 	}
 
+#ifdef RTE_QAT_IPSECMB
+	/* Replace the IV with the pre-computed AES-XTS tweak */
+	if (ctx->is_ucs && ctx->qat_mode == ICP_QAT_HW_CIPHER_XTS_MODE)	{
+		struct icp_qat_fw_cipher_cd_ctrl_hdr *cc = (void *)&req->cd_ctrl;
+		uint8_t key_size = cc->cipher_key_sz << 3;
+		uint8_t *key = &((uint8_t *)&ctx->cd)[16 + key_size];
+		if (qat_sym_aes_ipsecmb_job(cipher_iv.va, cipher_iv.va,
+				ctx->qat_mb_mgr, key, key_size))
+			return -EFAULT;
+	}
+#endif
+
 	enqueue_one_cipher_job_gen1(ctx, req, &cipher_iv, ofs, total_len, op_cookie);
 
 	qat_sym_debug_log_dump(req, ctx, in_sgl.vec, in_sgl.num, &cipher_iv,
@@ -516,6 +528,18 @@ qat_sym_dp_enqueue_single_cipher_gen1(void *qp_data, uint8_t *drv_ctx,
 	if (unlikely(data_len < 0))
 		return -1;
 
+#ifdef RTE_QAT_IPSECMB
+	/* Replace the IV with the pre-computed AES-XTS tweak */
+	if (ctx->is_ucs && ctx->qat_mode == ICP_QAT_HW_CIPHER_XTS_MODE)	{
+		struct icp_qat_fw_cipher_cd_ctrl_hdr *cc = (void *)&req->cd_ctrl;
+		uint8_t key_size = cc->cipher_key_sz << 3;
+		uint8_t *key = &((uint8_t *)&ctx->cd)[16 + key_size];
+		if (qat_sym_aes_ipsecmb_job(iv->va, iv->va, ctx->qat_mb_mgr,
+				key, key_size))
+			return -EFAULT;
+	}
+#endif
+
 	enqueue_one_cipher_job_gen1(ctx, req, iv, ofs, (uint32_t)data_len, cookie);
 
 	qat_sym_debug_log_dump(req, ctx, data, n_data_vecs, iv,
@@ -577,6 +601,20 @@ qat_sym_dp_enqueue_cipher_jobs_gen1(void *qp_data, uint8_t *drv_ctx,
 		if (unlikely(data_len < 0 || error))
 			break;
 
+#ifdef RTE_QAT_IPSECMB
+		/* Replace the IV with the pre-computed AES-XTS tweak */
+		if (ctx->is_ucs && ctx->qat_mode == ICP_QAT_HW_CIPHER_XTS_MODE)	{
+			struct icp_qat_fw_cipher_cd_ctrl_hdr *cc = (void *)&req->cd_ctrl;
+			uint8_t key_size = cc->cipher_key_sz << 3;
+			uint8_t *key = &((uint8_t *)&ctx->cd)[16 + key_size];
+			if (qat_sym_aes_ipsecmb_job(vec->iv[i].va, vec->iv[i].va, ctx->qat_mb_mgr,
+					key, key_size)) {
+				*status = -EFAULT;
+				return 0;
+			}
+		}
+#endif
+
 		enqueue_one_cipher_job_gen1(ctx, req, &vec->iv[i], ofs,
 			(uint32_t)data_len, cookie);
 		tail = (tail + tx_queue->msg_size) & tx_queue->modulo_mask;
diff --git a/drivers/crypto/qat/qat_sym_session.c b/drivers/crypto/qat/qat_sym_session.c
index e6d158f777..37b3f6f757 100644
--- a/drivers/crypto/qat/qat_sym_session.c
+++ b/drivers/crypto/qat/qat_sym_session.c
@@ -304,6 +304,10 @@ qat_sym_session_clear(struct rte_cryptodev *dev __rte_unused,
 	if (s->mb_mgr)
 		free_mb_mgr(s->mb_mgr);
 #endif
+#ifdef RTE_QAT_IPSECMB
+	if (s->qat_mb_mgr)
+		free_mb_mgr(s->qat_mb_mgr);
+#endif
 }
 
 static int
@@ -574,6 +578,15 @@ qat_sym_session_configure_cipher(struct rte_cryptodev *dev,
 			goto error_out;
 		}
 		session->qat_mode = ICP_QAT_HW_CIPHER_XTS_MODE;
+		session->is_ucs = qat_check_ucs(qat_dev_gen);
+#ifdef RTE_QAT_IPSECMB
+		if (session->is_ucs) {
+			session->qat_mb_mgr = alloc_mb_mgr(0);
+			if (session->qat_mb_mgr == NULL)
+				return -ENOMEM;
+			init_mb_mgr_auto(session->qat_mb_mgr, NULL);
+		}
+#endif
 		break;
 	case RTE_CRYPTO_CIPHER_SM4_ECB:
 		session->qat_cipher_alg = ICP_QAT_HW_CIPHER_ALGO_SM4;
@@ -639,6 +652,12 @@ qat_sym_session_configure_cipher(struct rte_cryptodev *dev,
 		session->mb_mgr = NULL;
 	}
 
+#endif
+#ifdef RTE_QAT_IPSECMB
+	if (session->qat_mb_mgr) {
+		free_mb_mgr(session->qat_mb_mgr);
+		session->qat_mb_mgr = NULL;
+	}
 #endif
 	return ret;
 }
@@ -1425,7 +1444,7 @@ static int qat_hash_get_block_size(enum icp_qat_hw_auth_algo qat_hash_alg)
  * OpenSSL is only used for DOCSIS BPI cipher fallback (via EVP API)
  */
 
-static int aes_ipsecmb_job(uint8_t *in, uint8_t *out, IMB_MGR *m,
+int qat_sym_aes_ipsecmb_job(uint8_t *in, uint8_t *out, IMB_MGR *m,
 		const uint8_t *key, uint16_t auth_keylen)
 {
 	int err;
@@ -1587,7 +1606,7 @@ static int qat_sym_do_precomputes_ipsec_mb(enum icp_qat_hw_auth_algo hash_alg,
 		rte_memcpy(input, qat_aes_xcbc_key_seed,
 				ICP_QAT_HW_AES_XCBC_MAC_STATE2_SZ);
 		for (i = 0; i < HASH_XCBC_PRECOMP_KEY_NUM; i++) {
-			if (aes_ipsecmb_job(input, out, m, auth_key, auth_keylen)) {
+			if (qat_sym_aes_ipsecmb_job(input, out, m, auth_key, auth_keylen)) {
 				memset(input -
 				   (i * ICP_QAT_HW_AES_XCBC_MAC_KEY_SZ),
 				  0, ICP_QAT_HW_AES_XCBC_MAC_STATE2_SZ);
@@ -1608,7 +1627,7 @@ static int qat_sym_do_precomputes_ipsec_mb(enum icp_qat_hw_auth_algo hash_alg,
 		memset(p_state_buf, 0, ICP_QAT_HW_GALOIS_H_SZ +
 				ICP_QAT_HW_GALOIS_LEN_A_SZ +
 				ICP_QAT_HW_GALOIS_E_CTR0_SZ);
-		if (aes_ipsecmb_job(in, out, m, auth_key, auth_keylen)) {
+		if (qat_sym_aes_ipsecmb_job(in, out, m, auth_key, auth_keylen)) {
 			ret = -EFAULT;
 			goto out;
 		}
@@ -1994,6 +2013,12 @@ int qat_sym_cd_cipher_set(struct qat_sym_session *cdesc,
 			req_ucs->spc_aad_sz = cdesc->aad_len;
 			req_ucs->spc_aad_offset = 0;
 		}
+		if (cdesc->qat_mode == ICP_QAT_HW_CIPHER_XTS_MODE) {
+			/* Half the total key size for XTS mode. It was still copied
+			 * in full earlier because the second half is needed later
+			 */
+			total_key_size = total_key_size / 2;
+		}
 	} else if (cdesc->is_single_pass) {
 		req_cipher->spc_aad_sz = cdesc->aad_len;
 		req_cipher->spc_auth_res_sz = cdesc->digest_length;
diff --git a/drivers/crypto/qat/qat_sym_session.h b/drivers/crypto/qat/qat_sym_session.h
index e4fb5cacc6..7eb8562dc7 100644
--- a/drivers/crypto/qat/qat_sym_session.h
+++ b/drivers/crypto/qat/qat_sym_session.h
@@ -158,8 +158,12 @@ struct qat_sym_session {
 	alignas(16) uint32_t dust[4 * 15];
 	uint8_t docsis_key_len;
 #endif
+#ifdef RTE_QAT_IPSECMB
+	IMB_MGR *qat_mb_mgr;
+#endif
 };
 
+
 int
 qat_sym_session_configure(struct rte_cryptodev *dev,
 		struct rte_crypto_sym_xform *xform,
@@ -238,4 +242,8 @@ qat_security_session_destroy(void *dev, struct rte_security_session *sess);
 unsigned int
 qat_security_session_get_size(void *dev __rte_unused);
 
+int
+qat_sym_aes_ipsecmb_job(uint8_t *in, uint8_t *out, IMB_MGR *m,
+		const uint8_t *key, uint16_t auth_keylen);
+
 #endif /* _QAT_SYM_SESSION_H_ */
-- 
2.52.0

