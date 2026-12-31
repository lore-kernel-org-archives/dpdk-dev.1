Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0282A606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/mw1o/T
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1913540244;
	Thu, 31 Dec 2026 10:47:01 +0100 (CET)
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by mails.dpdk.org (Postfix) with ESMTPS id 1EE4C401F3
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:47:00 +0100 (CET)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6de3e5774a8so3648861a12.0
 for <dev@dpdk.org>; Thu, 31 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798710419; x=1799315219; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aCNUGZAW4a/u9DnY9NqAGLJtQEuzypepHrOSVz6Y4iY=;
 b=v/mw1o/ThBDJlYCbtulbUvVzuGNrP9NrwD8C/UqaFPJkAiuU6c5Zc0Ipp4NVC30pq9
 PCxiAvnXIQ7/gZds1rgIK9kyo/7OgUCJfdNvC5Qe9KrvW+UecZiC1OMOa4j6UwwrwpG/
 HJhOVili6BP+xo1D1A9QXNBW6d3NuZ+eEpfheKKE+5ZD9e+vk5MITRMpWhIm9KirEvGm
 2yvRcocPljOyqhziFAvZyrHZQlGgAh0uMf34QpXj4g44Y1u5iApVcf3b06m8FPp9PIrf
 j+Tv32NMa9sGRBDTiNwG2Ig38PhNxi+1Rh8aSrELHC8UANNHByv45eiwm8h7pfHS81B2
 HXBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798710419; x=1799315219;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aCNUGZAW4a/u9DnY9NqAGLJtQEuzypepHrOSVz6Y4iY=;
 b=q4lha3421La5yy7Fdq7DQtQWiCESuHr+Jcb9v5DU4xgPU/VwEqPA7/DKqUpgk5CcBP
 s8x2nt6imK06NHvMyTftQDNxqLYgDSx6JQt8MH7hfse5xxoNJg9JTJjYj3vMMVn+UDMq
 xWQq5VXAtsLGKdBM1xpypP8LT7or0VV2Dj/gsZG10zSVK04e8mMZO0C+vw4zcyRotbNz
 nZsJ9TM4C3DVHbiq9bPTC2pskZej0f1Z1+Iwv83c9JBg3jP/4iWqygxXFdmFtU/ogzZ3
 lpgvW7CIGaG9xGbwTdbRiOSanW03Qa+hmf9VD9MOR3QYeTqPOEXhzo92LSTkNOufkrhe
 qNOw==
X-Gm-Message-State: AB4q+uHxWVBpdzKdpQdF3it2dT9jowYQvmryW9hjMEY27xuGvS/YhOPP
 q1Gu+nO9LLSHUh+psC9oShHQVVcdU7lRccVcKHldgDQ/bPs9LuqHDPJF
X-Gm-Gg: AZFdTZcXBpUWhmiOLGVHb8n+cAo1oIPVHLfmBq5cy7EtgsFKl+rqVUjn7kISTOP7Qst
 TfLtA5WJhMJvcjHotRgD7TALVv1mQRMcB4JGAG487yRkYvqH+ByPvjmTvWLlkokLD4YzBawhAgR
 zPLZbKgVC6LEbzXkje59VEcee5HGxsmdgB8TRkCP2Mt5SE7jeS0qr8Nr+1nciaTrTsxvhg1Kqlj
 h+wDgFsJH9HtUqNCoagaR/mYRznLPgjjtisgO/69JS2rl5ff7TpTUtcg1wIS1AQusm3NVgdoymq
 J9fsce1E7o665+77ZqCuZh4MFJaJMaHERoJae/K+wG5ajHxxXCCt+8J4npbrjXSk5g87Z5gSv+c
 HayUsmbgYMs1WiXsaFzFYytyyjXIusgLPnWr6Yaw/0UxQ1froVVne1dXRoAT1ydcUyAYSxeXIth
 BoibJzmx/eWSDTnFhOJtVwyHPHh6Xubw/Y5xWaVUjfEiAb+seS7BbDI6h3VmUn1YO2Fava6Lit6
 FJeAK0AfiFFr5tSMb4zvYzg11bukY4T4gOlrqoFQyi+nmpv5jL2QnIZEsWhQaN9/UmJ93Ba2O4f
 +0X9QLXX0aUS+LW0nN9NYLVgHfFU+GIJrGOBNAzVX8HNhYWUaHwWOFhB9dBG4bjKUy//GGIkxhl
 j6lyhlXaQgmC5LVQrK8LqKrNfLx6xt9qBP2bRxjlqz0CfYSFts/ifykEqunQ5q7BzXABvbRQ=
X-Received: by 2002:a05:6402:5114:b0:6d2:95aa:b8d with SMTP id
 4fb4d7f45d1cf-6d2ff9c7777mr12939384a12.27.1798710419553; 
 Thu, 31 Dec 2026 01:46:59 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf01f800ddsm9925998a12.37.2026.12.31.01.46.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:46:59 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Jack Bond-Preston <jack.bond-preston@foss.arm.com>,
 Kai Ji <kai.ji@intel.com>, Ashwin Sekhar T K <asekhar@marvell.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Akhil Goyal <gakhil@marvell.com>, Fan Zhang <fanzhang.oss@gmail.com>,
 Tomasz Kulasek <tomaszx.kulasek@intel.com>,
 Michal Kobylinski <michalx.kobylinski@intel.com>,
 Daniel Mrzyglod <danielx.t.mrzyglod@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>,
 Slawomir Mrozowicz <slawomirx.mrozowicz@intel.com>,
 Deepak Kumar Jain <deepak.k.jain@intel.com>,
 Radu Nicolau <radu.nicolau@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH v2 1/6] crypto/openssl: fix memory leaks and NULL pointer
 dereferences
Date: Thu, 31 Dec 2026 10:46:50 +0100
Message-ID: <20261231094655.12928-2-aleks.oladko@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231094655.12928-1-aleks.oladko@gmail.com>
References: <20261219103234.8309-1-aleks.oladko@gmail.com>
 <20261231094655.12928-1-aleks.oladko@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check the return values of EVP_CIPHER_CTX_new(), EVP_MD_CTX_create() and
EVP_MAC_CTX_new() to prevent NULL pointer dereferences when memory
allocation fails.

Also, free the allocated context objects if parameter initialization
fails to avoid memory leaks.

Fixes: 2b9c693f6ef5 ("crypto/openssl: support AES-CMAC operations")
Fixes: 78d7765f0acb ("crypto/openssl: fix GCM and CCM thread unsafe contexts")
Fixes: 75adf1eae44f ("crypto/openssl: update HMAC routine with 3.0 EVP API")
Fixes: d61f70b4c918 ("crypto/libcrypto: add driver for OpenSSL library")
Fixes: 1dee7bc7f208 ("crypto/openssl: support DES DOCSIS BPI")
Fixes: b1d711260235 ("crypto/openssl: make per-QP cipher context clones")
Fixes: c1734807fcf9 ("crypto/openssl: support DES-CBC")

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 100 +++++++++++++++++------
 1 file changed, 77 insertions(+), 23 deletions(-)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index 8791186fec..327fa42416 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -385,10 +385,12 @@ openssl_set_sess_aead_enc_param(struct openssl_session *sess,
 
 	sess->cipher.mode = OPENSSL_CIPHER_LIB;
 	*ctx = EVP_CIPHER_CTX_new();
+	if (!*ctx)
+		return -ENOMEM;
 
 	if (get_aead_algo(algo, sess->cipher.key.length,
 			&sess->cipher.evp_algo) != 0)
-		return -EINVAL;
+		goto err_aead;
 
 	get_cipher_key(key, sess->cipher.key.length, sess->cipher.key.data);
 
@@ -396,20 +398,24 @@ openssl_set_sess_aead_enc_param(struct openssl_session *sess,
 
 	if (EVP_EncryptInit_ex(*ctx, sess->cipher.evp_algo,
 			NULL, NULL, NULL) <= 0)
-		return -EINVAL;
+		goto err_aead;
 
 	if (EVP_CIPHER_CTX_ctrl(*ctx, iv_type, sess->iv.length,
 			NULL) <= 0)
-		return -EINVAL;
+		goto err_aead;
 
 	if (do_ccm)
 		EVP_CIPHER_CTX_ctrl(*ctx, EVP_CTRL_CCM_SET_TAG,
 				tag_len, NULL);
 
 	if (EVP_EncryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0)
-		return -EINVAL;
+		goto err_aead;
 
 	return 0;
+err_aead:
+	EVP_CIPHER_CTX_free(*ctx);
+	*ctx = NULL;
+	return -EINVAL;
 }
 
 /* Set session AEAD decryption parameters */
@@ -445,10 +451,12 @@ openssl_set_sess_aead_dec_param(struct openssl_session *sess,
 
 	sess->cipher.mode = OPENSSL_CIPHER_LIB;
 	*ctx = EVP_CIPHER_CTX_new();
+	if (!*ctx)
+		return -ENOMEM;
 
 	if (get_aead_algo(algo, sess->cipher.key.length,
 			&sess->cipher.evp_algo) != 0)
-		return -EINVAL;
+		goto err_aead_dec;
 
 	get_cipher_key(key, sess->cipher.key.length, sess->cipher.key.data);
 
@@ -456,20 +464,24 @@ openssl_set_sess_aead_dec_param(struct openssl_session *sess,
 
 	if (EVP_DecryptInit_ex(*ctx, sess->cipher.evp_algo,
 			NULL, NULL, NULL) <= 0)
-		return -EINVAL;
+		goto err_aead_dec;
 
 	if (EVP_CIPHER_CTX_ctrl(*ctx, iv_type,
 			sess->iv.length, NULL) <= 0)
-		return -EINVAL;
+		goto err_aead_dec;
 
 	if (do_ccm)
 		EVP_CIPHER_CTX_ctrl(*ctx, EVP_CTRL_CCM_SET_TAG,
 				tag_len, NULL);
 
 	if (EVP_DecryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0)
-		return -EINVAL;
+		goto err_aead_dec;
 
 	return 0;
+err_aead_dec:
+	EVP_CIPHER_CTX_free(*ctx);
+	*ctx = NULL;
+	return -EINVAL;
 }
 
 #if (OPENSSL_VERSION_NUMBER >= 0x30000000L && OPENSSL_VERSION_NUMBER < 0x30200000L)
@@ -499,6 +511,8 @@ static int
 openssl_set_session_cipher_parameters(struct openssl_session *sess,
 		const struct rte_crypto_sym_xform *xform)
 {
+	int ret = -EINVAL;
+
 	/* Select cipher direction */
 	sess->cipher.direction = xform->cipher.op;
 	/* Select cipher key */
@@ -517,10 +531,12 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 		sess->cipher.mode = OPENSSL_CIPHER_LIB;
 		sess->cipher.algo = xform->cipher.algo;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 
 		if (get_cipher_algo(sess->cipher.algo, sess->cipher.key.length,
 				&sess->cipher.evp_algo) != 0)
-			return -EINVAL;
+			goto err_free_ctx;
 
 		get_cipher_key(xform->cipher.key.data, sess->cipher.key.length,
 			sess->cipher.key.data);
@@ -529,7 +545,7 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
-				return -EINVAL;
+				goto err_free_ctx;
 			}
 		} else if (sess->cipher.direction ==
 				RTE_CRYPTO_CIPHER_OP_DECRYPT) {
@@ -537,8 +553,10 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
-				return -EINVAL;
+				goto err_free_ctx;
 			}
+		} else {
+			goto err_free_ctx;
 		}
 
 		break;
@@ -546,25 +564,28 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 	case RTE_CRYPTO_CIPHER_3DES_CTR:
 		sess->cipher.mode = OPENSSL_CIPHER_DES3CTR;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 
 		if (get_cipher_key_ede(xform->cipher.key.data,
 				sess->cipher.key.length,
 				sess->cipher.key.data) != 0)
-			return -EINVAL;
-
+			goto err_free_ctx;
 
 		/* We use 3DES encryption also for decryption.
 		 * IV is not important for 3DES ECB.
 		 */
 		if (EVP_EncryptInit_ex(sess->cipher.ctx, EVP_des_ede3_ecb(),
 				NULL, sess->cipher.key.data,  NULL) != 1)
-			return -EINVAL;
+			goto err_free_ctx;
 
 		break;
 
 	case RTE_CRYPTO_CIPHER_DES_CBC:
 		sess->cipher.algo = xform->cipher.algo;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 		sess->cipher.evp_algo = EVP_des_cbc();
 
 		get_cipher_key(xform->cipher.key.data, sess->cipher.key.length,
@@ -574,7 +595,7 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
-				return -EINVAL;
+				goto err_free_ctx;
 			}
 		} else if (sess->cipher.direction ==
 				RTE_CRYPTO_CIPHER_OP_DECRYPT) {
@@ -582,8 +603,10 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
-				return -EINVAL;
+				goto err_free_ctx;
 			}
+		} else {
+			goto err_free_ctx;
 		}
 
 		break;
@@ -592,13 +615,20 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 		sess->cipher.algo = xform->cipher.algo;
 		sess->chain_order = OPENSSL_CHAIN_CIPHER_BPI;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 		sess->cipher.evp_algo = EVP_des_cbc();
 
 		sess->cipher.bpi_ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.bpi_ctx) {
+			ret = -ENOMEM;
+			goto err_free_ctx;
+		}
+
 		/* IV will be ECB encrypted whether direction is encrypt or decrypt */
 		if (EVP_EncryptInit_ex(sess->cipher.bpi_ctx, EVP_des_ecb(),
 				NULL, xform->cipher.key.data, 0) != 1)
-			return -EINVAL;
+			goto err_free_bpi_ctx;
 
 		get_cipher_key(xform->cipher.key.data, sess->cipher.key.length,
 			sess->cipher.key.data);
@@ -607,7 +637,7 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
-				return -EINVAL;
+				goto err_free_bpi_ctx;
 			}
 		} else if (sess->cipher.direction ==
 				RTE_CRYPTO_CIPHER_OP_DECRYPT) {
@@ -615,8 +645,10 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
-				return -EINVAL;
+				goto err_free_bpi_ctx;
 			}
+		} else {
+			goto err_free_bpi_ctx;
 		}
 
 		break;
@@ -628,6 +660,11 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 	EVP_CIPHER_CTX_set_padding(sess->cipher.ctx, 0);
 
 	return 0;
+err_free_bpi_ctx:
+	EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
+err_free_ctx:
+	EVP_CIPHER_CTX_free(sess->cipher.ctx);
+	return ret;
 }
 
 /* Set session auth parameters */
@@ -689,6 +726,8 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
 				&sess->auth.auth.evp_algo) != 0)
 			return -EINVAL;
 		sess->auth.auth.ctx = EVP_MD_CTX_create();
+		if (!sess->auth.auth.ctx)
+			return -ENOMEM;
 		break;
 
 	case RTE_CRYPTO_AUTH_AES_CMAC:
@@ -710,12 +749,16 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
 		mac = EVP_MAC_fetch(NULL, OSSL_MAC_NAME_CMAC, NULL);
 		sess->auth.cmac.ctx = EVP_MAC_CTX_new(mac);
 		EVP_MAC_free(mac);
+		if (!sess->auth.cmac.ctx)
+			return -ENOMEM;
 
 		if (EVP_MAC_init(sess->auth.cmac.ctx,
 				xform->auth.key.data,
 				xform->auth.key.length,
-				params) != 1)
+				params) != 1) {
+			free_cmac_ctx(sess->auth.cmac.ctx);
 			return -EINVAL;
+		}
 		break;
 
 	case RTE_CRYPTO_AUTH_MD5_HMAC:
@@ -738,9 +781,13 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
 		mac = EVP_MAC_fetch(NULL, "HMAC", NULL);
 		sess->auth.hmac.ctx = EVP_MAC_CTX_new(mac);
 		EVP_MAC_free(mac);
+		if (!sess->auth.hmac.ctx)
+			return -ENOMEM;
 		if (get_auth_algo(xform->auth.algo,
-				&sess->auth.hmac.evp_algo) != 0)
+				&sess->auth.hmac.evp_algo) != 0) {
+			free_hmac_ctx(sess->auth.hmac.ctx);
 			return -EINVAL;
+		}
 
 		params[0] = OSSL_PARAM_construct_utf8_string("digest",
 					algo_name, 0);
@@ -748,8 +795,10 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
 		if (EVP_MAC_init(sess->auth.hmac.ctx,
 				xform->auth.key.data,
 				xform->auth.key.length,
-				params) != 1)
+				params) != 1) {
+			free_hmac_ctx(sess->auth.hmac.ctx);
 			return -EINVAL;
+		}
 		break;
 	default:
 		return -ENOTSUP;
@@ -1511,7 +1560,12 @@ get_local_cipher_ctx(struct openssl_session *sess, struct openssl_qp *qp)
 		}
 
 		*lctx = EVP_CIPHER_CTX_new();
-		EVP_CIPHER_CTX_copy(*lctx, sess->cipher.ctx);
+		if (*lctx) {
+			if (EVP_CIPHER_CTX_copy(*lctx, sess->cipher.ctx) != 1) {
+				EVP_CIPHER_CTX_free(*lctx);
+				*lctx = NULL;
+			}
+		}
 #endif
 	}
 
-- 
2.47.3

