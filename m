Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3B1606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/KZAgt4
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 170B540203;
	Tue, 15 Dec 2026 12:00:30 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id 7C80340190
 for <dev@dpdk.org>; Tue, 15 Dec 2026 12:00:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797332427; x=1828868427;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BCdevXg+VJsESh8ui3BR9gc4LfrUBNPCWqDaJwenHlo=;
 b=M/KZAgt4ZAkg0KmFOzlvtYrcA87lf8OvDad2Zl7BrwVGfQ0TP7MhDk5i
 6iv7ZlnJplvfE3WVwKH39RaPJAIasVP/pxRyIAY99wt/sblEZ+z/Nn6+7
 RNVJeGGXzJT8Z3+FQXIfKGPcM1uatH8Gkf23eYzOc91j0D2kQ+4fhBSn0
 ApaNf8FZzitLe1D4zvMjtmmXcoGB3D/xgX+lkXL2el+15CVnYQBVW3/qX
 ufog78BiD58IrDAjzWGciuNqliOqDCZJztShtRE9ReZod8zFelaMwc2RO
 Qq9iCRa16oeFMN4AureGKYO7u7dWV+IsDBkiU/JlCyTNw1LzjIe07+GGg Q==;
X-CSE-ConnectionGUID: SuqG2AwkQES+11HmwFZcbg==
X-CSE-MsgGUID: pdG+iXGoTFGJ9JRabJDRoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="647416"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="647416"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:00:25 -0800
X-CSE-ConnectionGUID: lWXTxmpaRbqIhmzBraM4tA==
X-CSE-MsgGUID: Vi/C3Wm4SFSO2DT5k5sBmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16750469"
Received: from silpixa00401749.ir.intel.com ([10.20.224.233])
 by orviesa004.jf.intel.com with ESMTP; 15 Dec 2026 03:00:25 -0800
From: Radu Nicolau <radu.nicolau@intel.com>
To: dev@dpdk.org
Cc: Radu Nicolau <radu.nicolau@intel.com>,
	Kai Ji <kai.ji@intel.com>
Subject: [PATCH 3/3] crypto/qat: add SHA3 support for QAT Gen6
Date: Tue, 15 Dec 2026 11:00:15 +0000
Message-ID: <20261215110020.359299-3-radu.nicolau@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261215110020.359299-1-radu.nicolau@intel.com>
References: <20261215110020.359299-1-radu.nicolau@intel.com>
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

Add support for SHA3 authentication algorithms for QAT Gen6

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 doc/guides/cryptodevs/features/qat.ini       |  12 +-
 doc/guides/cryptodevs/qat.rst                |   4 +
 drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c | 120 ++++++++++---------
 drivers/crypto/qat/qat_sym_session.c         |  22 +++-
 drivers/crypto/qat/qat_sym_session.h         |   6 +
 5 files changed, 104 insertions(+), 60 deletions(-)

diff --git a/doc/guides/cryptodevs/features/qat.ini b/doc/guides/cryptodevs/features/qat.ini
index f41d29158f..e7b2c16b53 100644
--- a/doc/guides/cryptodevs/features/qat.ini
+++ b/doc/guides/cryptodevs/features/qat.ini
@@ -59,10 +59,14 @@ SHA384       = Y
 SHA384 HMAC  = Y
 SHA512       = Y
 SHA512 HMAC  = Y
-SHA3_224     = Y
-SHA3_256     = Y
-SHA3_384     = Y
-SHA3_512     = Y
+SHA3_224        = Y
+SHA3_224 HMAC   = Y
+SHA3_256        = Y
+SHA3_256 HMAC   = Y
+SHA3_384        = Y
+SHA3_384 HMAC   = Y
+SHA3_512        = Y
+SHA3_512 HMAC   = Y
 AES GMAC     = Y
 SNOW3G UIA2  = Y
 KASUMI F9    = Y
diff --git a/doc/guides/cryptodevs/qat.rst b/doc/guides/cryptodevs/qat.rst
index 27713913ae..54f5c4c144 100644
--- a/doc/guides/cryptodevs/qat.rst
+++ b/doc/guides/cryptodevs/qat.rst
@@ -72,6 +72,10 @@ Hash algorithms:
 * ``RTE_CRYPTO_AUTH_SHA3_256``
 * ``RTE_CRYPTO_AUTH_SHA3_384``
 * ``RTE_CRYPTO_AUTH_SHA3_512``
+* ``RTE_CRYPTO_AUTH_SHA3_224_HMAC``
+* ``RTE_CRYPTO_AUTH_SHA3_256_HMAC``
+* ``RTE_CRYPTO_AUTH_SHA3_384_HMAC``
+* ``RTE_CRYPTO_AUTH_SHA3_512_HMAC``
 * ``RTE_CRYPTO_AUTH_AES_XCBC_MAC``
 * ``RTE_CRYPTO_AUTH_SNOW3G_UIA2``
 * ``RTE_CRYPTO_AUTH_MD5_HMAC``
diff --git a/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c b/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
index 6fd192b63d..e6303af3a9 100644
--- a/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
+++ b/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
@@ -27,6 +27,13 @@ static struct rte_cryptodev_capabilities qat_sym_crypto_legacy_caps_gen6[] = {
 		CAP_SET(block_size, 64),
 		CAP_RNG(key_size, 1, 64, 1), CAP_RNG(digest_size, 1, 28, 1),
 		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
+	QAT_SYM_PLAIN_AUTH_CAP(SHA3_224,
+		CAP_SET(block_size, 144),
+		CAP_RNG(digest_size, 28, 28, 0)),
+	QAT_SYM_AUTH_CAP(SHA3_224_HMAC,
+		CAP_SET(block_size, 144),
+		CAP_RNG(key_size, 1, 144, 1), CAP_RNG(digest_size, 1, 28, 1),
+		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
 };
 
 static struct rte_cryptodev_capabilities qat_sym_crypto_caps_gen6[] = {
@@ -61,6 +68,27 @@ static struct rte_cryptodev_capabilities qat_sym_crypto_caps_gen6[] = {
 		CAP_SET(block_size, 128),
 		CAP_RNG_ZERO(key_size), CAP_RNG(digest_size, 1, 64, 1),
 		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
+	QAT_SYM_PLAIN_AUTH_CAP(SHA3_256,
+		CAP_SET(block_size, 136),
+		CAP_RNG(digest_size, 32, 32, 0)),
+	QAT_SYM_PLAIN_AUTH_CAP(SHA3_384,
+		CAP_SET(block_size, 104),
+		CAP_RNG(digest_size, 48, 48, 0)),
+	QAT_SYM_PLAIN_AUTH_CAP(SHA3_512,
+		CAP_SET(block_size, 72),
+		CAP_RNG(digest_size, 64, 64, 0)),
+	QAT_SYM_AUTH_CAP(SHA3_256_HMAC,
+		CAP_SET(block_size, 136),
+		CAP_RNG(key_size, 1, 136, 1), CAP_RNG(digest_size, 1, 32, 1),
+		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
+	QAT_SYM_AUTH_CAP(SHA3_384_HMAC,
+		CAP_SET(block_size, 104),
+		CAP_RNG(key_size, 1, 104, 1), CAP_RNG(digest_size, 1, 48, 1),
+		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
+	QAT_SYM_AUTH_CAP(SHA3_512_HMAC,
+		CAP_SET(block_size, 72),
+		CAP_RNG(key_size, 1, 72, 1), CAP_RNG(digest_size, 1, 64, 1),
+		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
 	QAT_SYM_CIPHER_CAP(AES_CTR,
 		CAP_SET(block_size, 16),
 		CAP_RNG(key_size, 16, 32, 16), CAP_RNG(iv_size, 16, 16, 0)),
@@ -118,21 +146,6 @@ qat_sym_crypto_cap_get_gen6(struct qat_cryptodev_private *internals,
 	return 0;
 }
 
-static int get_block_size(enum icp_qat_hw_auth_algo qat_hash_alg)
-{
-	switch (qat_hash_alg) {
-	case ICP_QAT_HW_AUTH_ALGO_SHA1:
-	case ICP_QAT_HW_AUTH_ALGO_SHA224:
-	case ICP_QAT_HW_AUTH_ALGO_SHA256:
-		return QAT_SHA_CBLOCK;
-	case ICP_QAT_HW_AUTH_ALGO_SHA384:
-	case ICP_QAT_HW_AUTH_ALGO_SHA512:
-		return QAT_SHA512_CBLOCK;
-	default:
-		return -EFAULT;
-	};
-	return -EFAULT;
-}
 
 int
 qat_sym_cd_auth_set_gen6(struct qat_sym_session *cdesc,
@@ -189,7 +202,7 @@ qat_sym_cd_auth_set_gen6(struct qat_sym_session *cdesc,
 	if (cdesc->auth_mode == ICP_QAT_HW_AUTH_MODE0) {
 		hash->auth_counter.counter = 0;
 	} else {
-		int block_size = get_block_size(cdesc->qat_hash_alg);
+		int block_size = qat_hash_get_block_size(cdesc->qat_hash_alg);
 		if (block_size < 0)
 			return block_size;
 		hash->auth_counter.counter = rte_bswap32(block_size);
@@ -200,63 +213,47 @@ qat_sym_cd_auth_set_gen6(struct qat_sym_session *cdesc,
 	switch (cdesc->qat_hash_alg) {
 	case ICP_QAT_HW_AUTH_ALGO_SHA1:
 	case ICP_QAT_HW_AUTH_ALGO_SHA224:
-		/* HMAC */
+	case ICP_QAT_HW_AUTH_ALGO_SHA256:
 		if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
 			struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
 				(void *)&req_tmpl->serv_specif_rqpars;
-			rte_memcpy(cdesc->cd_cur_ptr, authkey, authkeylen);
-			state2_size = 0;
-			state1_size = authkeylen;
-			ICP_QAT_FW_HASH_FLAG_MODE2_SET(
-				hash_cd_ctrl->hash_flags, QAT_FW_LA_MODE2);
-			cipher_param_20->spc_aad_addr = cdesc->cd_paddr +
-				(cdesc->cd_cur_ptr - (uint8_t *)&cdesc->cd);
-			cipher_param_20->hmac_sz = ICP_QAT_HW_SHA224_STATE2_SZ * 2;
+			cipher_param_20->hmac_sz = 64;
 		}
 		break;
-	case ICP_QAT_HW_AUTH_ALGO_SHA256:
-		/* HMAC */
+	case ICP_QAT_HW_AUTH_ALGO_SHA384:
+	case ICP_QAT_HW_AUTH_ALGO_SHA512:
 		if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
 			struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
 				(void *)&req_tmpl->serv_specif_rqpars;
-			rte_memcpy(cdesc->cd_cur_ptr, authkey, authkeylen);
-			state2_size = 0;
-			state1_size = authkeylen;
-			ICP_QAT_FW_HASH_FLAG_MODE2_SET(
-				hash_cd_ctrl->hash_flags, QAT_FW_LA_MODE2);
-			cipher_param_20->spc_aad_addr = cdesc->cd_paddr +
-				(cdesc->cd_cur_ptr - (uint8_t *)&cdesc->cd);
-			cipher_param_20->hmac_sz = ICP_QAT_HW_SHA256_STATE2_SZ * 2;
+			cipher_param_20->hmac_sz = 128;
 		}
 		break;
-	case ICP_QAT_HW_AUTH_ALGO_SHA384:
-		/* HMAC */
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_224:
 		if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
 			struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
 				(void *)&req_tmpl->serv_specif_rqpars;
-			rte_memcpy(cdesc->cd_cur_ptr, authkey, authkeylen);
-			state2_size = 0;
-			state1_size = authkeylen;
-			ICP_QAT_FW_HASH_FLAG_MODE2_SET(
-				hash_cd_ctrl->hash_flags, QAT_FW_LA_MODE2);
-			cipher_param_20->spc_aad_addr = cdesc->cd_paddr +
-				(cdesc->cd_cur_ptr - (uint8_t *)&cdesc->cd);
-			cipher_param_20->hmac_sz = ICP_QAT_HW_SHA384_STATE2_SZ * 2;
+			cipher_param_20->hmac_sz = 144;
 		}
 		break;
-	case ICP_QAT_HW_AUTH_ALGO_SHA512:
-		/* HMAC */
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_256:
+		if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
+			struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
+				(void *)&req_tmpl->serv_specif_rqpars;
+			cipher_param_20->hmac_sz = 136;
+		}
+		break;
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_384:
 		if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
 			struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
 				(void *)&req_tmpl->serv_specif_rqpars;
-			rte_memcpy(cdesc->cd_cur_ptr, authkey, authkeylen);
-			state2_size = 0;
-			state1_size = authkeylen;
-			ICP_QAT_FW_HASH_FLAG_MODE2_SET(
-				hash_cd_ctrl->hash_flags, QAT_FW_LA_MODE2);
-			cipher_param_20->spc_aad_addr = cdesc->cd_paddr +
-				(cdesc->cd_cur_ptr - (uint8_t *)&cdesc->cd);
-			cipher_param_20->hmac_sz = ICP_QAT_HW_SHA512_STATE2_SZ * 2;
+			cipher_param_20->hmac_sz = 104;
+		}
+		break;
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_512:
+		if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
+			struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
+				(void *)&req_tmpl->serv_specif_rqpars;
+			cipher_param_20->hmac_sz = 72;
 		}
 		break;
 	case ICP_QAT_HW_AUTH_ALGO_NULL:
@@ -266,6 +263,19 @@ qat_sym_cd_auth_set_gen6(struct qat_sym_session *cdesc,
 		return -EFAULT;
 	}
 
+	/* HMAC */
+	if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
+		struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
+			(void *)&req_tmpl->serv_specif_rqpars;
+		rte_memcpy(cdesc->cd_cur_ptr, authkey, authkeylen);
+		state2_size = 0;
+		state1_size = authkeylen;
+		ICP_QAT_FW_HASH_FLAG_MODE2_SET(
+			hash_cd_ctrl->hash_flags, QAT_FW_LA_MODE2);
+		cipher_param_20->spc_aad_addr = cdesc->cd_paddr +
+			(cdesc->cd_cur_ptr - (uint8_t *)&cdesc->cd);
+	}
+
 	/* Auth CD config setup */
 	hash_cd_ctrl->hash_flags |= ICP_QAT_FW_AUTH_HDR_FLAG_NO_NESTED;
 	hash_cd_ctrl->inner_state1_sz = state1_size;
diff --git a/drivers/crypto/qat/qat_sym_session.c b/drivers/crypto/qat/qat_sym_session.c
index 37b3f6f757..6242de79b4 100644
--- a/drivers/crypto/qat/qat_sym_session.c
+++ b/drivers/crypto/qat/qat_sym_session.c
@@ -962,6 +962,18 @@ qat_sym_session_configure_auth(struct rte_cryptodev *dev,
 	case RTE_CRYPTO_AUTH_SHA512_HMAC:
 		session->qat_hash_alg = ICP_QAT_HW_AUTH_ALGO_SHA512;
 		break;
+	case RTE_CRYPTO_AUTH_SHA3_224_HMAC:
+		session->qat_hash_alg = ICP_QAT_HW_AUTH_ALGO_SHA3_224;
+		break;
+	case RTE_CRYPTO_AUTH_SHA3_256_HMAC:
+		session->qat_hash_alg = ICP_QAT_HW_AUTH_ALGO_SHA3_256;
+		break;
+	case RTE_CRYPTO_AUTH_SHA3_384_HMAC:
+		session->qat_hash_alg = ICP_QAT_HW_AUTH_ALGO_SHA3_384;
+		break;
+	case RTE_CRYPTO_AUTH_SHA3_512_HMAC:
+		session->qat_hash_alg = ICP_QAT_HW_AUTH_ALGO_SHA3_512;
+		break;
 	case RTE_CRYPTO_AUTH_AES_XCBC_MAC:
 		session->qat_hash_alg = ICP_QAT_HW_AUTH_ALGO_AES_XCBC_MAC;
 		break;
@@ -1404,7 +1416,7 @@ static int qat_hash_get_digest_size(enum icp_qat_hw_auth_algo qat_hash_alg)
 }
 
 /* returns block size in byes per hash algo */
-static int qat_hash_get_block_size(enum icp_qat_hw_auth_algo qat_hash_alg)
+int qat_hash_get_block_size(enum icp_qat_hw_auth_algo qat_hash_alg)
 {
 	switch (qat_hash_alg) {
 	case ICP_QAT_HW_AUTH_ALGO_SHA1:
@@ -1414,6 +1426,14 @@ static int qat_hash_get_block_size(enum icp_qat_hw_auth_algo qat_hash_alg)
 	case ICP_QAT_HW_AUTH_ALGO_SHA384:
 	case ICP_QAT_HW_AUTH_ALGO_SHA512:
 		return QAT_SHA512_CBLOCK;
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_224:
+		return QAT_SHA3_224_CBLOCK;
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_256:
+		return QAT_SHA3_256_CBLOCK;
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_384:
+		return QAT_SHA3_384_CBLOCK;
+	case ICP_QAT_HW_AUTH_ALGO_SHA3_512:
+		return QAT_SHA3_512_CBLOCK;
 	case ICP_QAT_HW_AUTH_ALGO_GALOIS_128:
 		return 16;
 	case ICP_QAT_HW_AUTH_ALGO_AES_XCBC_MAC:
diff --git a/drivers/crypto/qat/qat_sym_session.h b/drivers/crypto/qat/qat_sym_session.h
index 7eb8562dc7..79b7ab65d4 100644
--- a/drivers/crypto/qat/qat_sym_session.h
+++ b/drivers/crypto/qat/qat_sym_session.h
@@ -72,6 +72,10 @@
 #define QAT_SM3_BLOCK_SIZE	64
 #define QAT_SHA_CBLOCK 64
 #define QAT_SHA512_CBLOCK 128
+#define QAT_SHA3_224_CBLOCK 144
+#define QAT_SHA3_256_CBLOCK 136
+#define QAT_SHA3_384_CBLOCK 104
+#define QAT_SHA3_512_CBLOCK 72
 #define QAT_MD5_CBLOCK 64
 
 enum qat_sym_proto_flag {
@@ -241,6 +245,8 @@ int
 qat_security_session_destroy(void *dev, struct rte_security_session *sess);
 unsigned int
 qat_security_session_get_size(void *dev __rte_unused);
+int
+qat_hash_get_block_size(enum icp_qat_hw_auth_algo qat_hash_alg);
 
 int
 qat_sym_aes_ipsecmb_job(uint8_t *in, uint8_t *out, IMB_MGR *m,
-- 
2.52.0

