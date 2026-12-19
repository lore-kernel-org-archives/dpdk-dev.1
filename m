Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F3A606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQRwjjer
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A8C80401CD;
	Mon, 21 Dec 2026 13:06:58 +0100 (CET)
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by mails.dpdk.org (Postfix) with ESMTPS id F1F8440024
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:32:38 +0100 (CET)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b587538a37so3264120a12.2
 for <dev@dpdk.org>; Sat, 19 Dec 2026 02:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797676358; x=1798281158; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GwLuBu/knSnAe3nufG4hATswtRaTx32ZmiRaeG/G/Ys=;
 b=hQRwjjerujyoAbaRLsDqEZgEu/OZHhHIV5u34itiM4YOCsZxuKUIpA8M1OZBjdgjUS
 Pu744GNMJ5w9U6AH1ia6lghmfRPnuDknYZfYmUfWeqJ3IRFW309GcIUC2AKlpq4fs8DH
 tyP7iFhGN84+XLpmbZGgD+vrz8x9DHILzLMgxSEaP2NyQErGbk2dwGQ/8WxebdQ0ZA5X
 F6qoSZawsr6cwalucnGiqTbZC6aqG8756D4JwIb2fe/5ow06Yhc95uFG7TUckcOFEXwe
 Ze90ZAxZgoT+xdMeQouaQViIsL80rmSyZtOZ5eAsU8GmL+AB0lCEPtX7kC2roN9Dc2DK
 M/LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797676358; x=1798281158;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GwLuBu/knSnAe3nufG4hATswtRaTx32ZmiRaeG/G/Ys=;
 b=ku5rtx7XI4o7dHs6iWYyhX3fMcHs/uy6P1+bl3WUnaFMgNl9rUQldFS0TEbtzTijAt
 j3wmjX9BnUaJ+7G/iqDCbIgd+sMLBe4KfbAcKM/sdRSbH0Etud9hVS7NnEa/B3U8Rzex
 OvVnU88K6Nu7p+DFt8moqihsm+eVZYu6VUNNSh9ZgxXlHJ3uytu8fo4E4j097e/GWXdz
 pGkXu7KNMyXg8pOpxdZsemDZW6CD/dCQZH2AltRF6wChber1a6FJG3kQjbBzbFxNEGv+
 1XG3R7mLmwnxgMTRqUuTk2r8dE9Y6gNWdXe9wQTSAxDGsPIUklt4FsXKMx1/TLdXZRS3
 4s8w==
X-Gm-Message-State: AB4q+uG8qDzE2QlLl+vk9daNbzcSXkWU4LnQ2o09n7/mTUoAC74j08mg
 Q1tBVGY7SC+miDszyA3tvSz5uS/l2cAHt6H6wIDze05a0CmE3I7VEjUq
X-Gm-Gg: AZFdTZf/ZUArAsz1PgVC/AxdjfECm1ACC0kPlpGM+DzrMqUBnlkHnh3EQhumlAHLwSV
 LgpfaNmRou2H9sfLe7jGuUwGp+V4VBwyLgETMyISodzpdaigO70oNcoNDb0h+DhPHYj7GZkKxmd
 FJax1UFFrQ0xuAhZojH1rp6whHQurT7cQWLrUjvwti8Kaj7j1MFXmokOF/X5AzgQzp4MY2IQXvd
 BOpQcE0fnZDlf54cWv3uazr9/Dhl1IYF5Y/cQlWvY/TYL31Va8WExypERhS6eeBTZ5WWRR0P2J0
 Si7wszDN3zzdI9OmHhh4eu66S6/j4y82/tSJieN+rLgYWXl6XUw/B3u7vgihdcUvwv2glZJ0f2A
 v+Z9smjm5p6AVYyoeDssPLvGZ4dNioevFc9S6gXB/j0U7pmzK2WV1nBECihzpJY6cvpMqTv6Ug3
 yzs0kKI6AvCyTF1dHq9oaaRZ0M4rHE/asLqLa8MN0560Rut/Y374kyiowmgMy+kJSHsVEjUoag1
 r/d5Rs1M65Qfqb8j7enJTJzqQ1aZy34kmrMR9Zi6VALoBtQ4ddKpV7vKGkZ6x5tTYgqYCEao9Hp
 d/c+Uuhbiwe66y/xA+9BniZbwcQDc1/mIDP4WMtCw7wCsoMrcdhLEHhU4t6bNvQt7bwU0oVhVJP
 LIbrBmeGqiKXnQIL0mbeien4Urjdi+NtYTLev2CJTS2v4ykgBpOoWpQobYqlUWnizNmZuJg4=
X-Received: by 2002:a05:6402:42ca:b0:6c8:7d56:a0dd with SMTP id
 4fb4d7f45d1cf-6ce64a80a21mr530832a12.19.1797676358117; 
 Sat, 19 Dec 2026 02:32:38 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44443c77sm329306a12.18.2026.12.19.02.32.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 02:32:37 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Kai Ji <kai.ji@intel.com>, Ashwin Sekhar T K <asekhar@marvell.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Jack Bond-Preston <jack.bond-preston@foss.arm.com>,
 Akhil Goyal <gakhil@marvell.com>, Fan Zhang <fanzhang.oss@gmail.com>,
 Michal Kobylinski <michalx.kobylinski@intel.com>,
 Slawomir Mrozowicz <slawomirx.mrozowicz@intel.com>,
 Daniel Mrzyglod <danielx.t.mrzyglod@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>,
 Tomasz Kulasek <tomaszx.kulasek@intel.com>,
 Deepak Kumar Jain <deepak.k.jain@intel.com>,
 Radu Nicolau <radu.nicolau@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH 1/5] crypto/openssl: fix memory leaks and NULL pointer
 dereferences
Date: Sat, 19 Dec 2026 11:32:30 +0100
Message-ID: <20261219103234.8309-2-aleks.oladko@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219103234.8309-1-aleks.oladko@gmail.com>
References: <20261219103234.8309-1-aleks.oladko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check the return values of EVP_CIPHER_CTX_new(), EVP_MD_CTX_create() and
EVP_MAC_CTX_new() to prevent NULL pointer dereferences when memory allocation
fails.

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
 drivers/crypto/openssl/rte_openssl_pmd.c | 104 +++++++++++++++++++----
 1 file changed, 88 insertions(+), 16 deletions(-)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index 8791186fec..813bc299c5 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -385,29 +385,39 @@ openssl_set_sess_aead_enc_param(struct openssl_session *sess,
 
 	sess->cipher.mode = OPENSSL_CIPHER_LIB;
 	*ctx = EVP_CIPHER_CTX_new();
+	if (!*ctx)
+		return -ENOMEM;
 
 	if (get_aead_algo(algo, sess->cipher.key.length,
-			&sess->cipher.evp_algo) != 0)
+			&sess->cipher.evp_algo) != 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	get_cipher_key(key, sess->cipher.key.length, sess->cipher.key.data);
 
 	sess->chain_order = OPENSSL_CHAIN_COMBINED;
 
 	if (EVP_EncryptInit_ex(*ctx, sess->cipher.evp_algo,
-			NULL, NULL, NULL) <= 0)
+			NULL, NULL, NULL) <= 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	if (EVP_CIPHER_CTX_ctrl(*ctx, iv_type, sess->iv.length,
-			NULL) <= 0)
+			NULL) <= 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	if (do_ccm)
 		EVP_CIPHER_CTX_ctrl(*ctx, EVP_CTRL_CCM_SET_TAG,
 				tag_len, NULL);
 
-	if (EVP_EncryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0)
+	if (EVP_EncryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	return 0;
 }
@@ -445,29 +455,39 @@ openssl_set_sess_aead_dec_param(struct openssl_session *sess,
 
 	sess->cipher.mode = OPENSSL_CIPHER_LIB;
 	*ctx = EVP_CIPHER_CTX_new();
+	if (!*ctx)
+		return -ENOMEM;
 
 	if (get_aead_algo(algo, sess->cipher.key.length,
-			&sess->cipher.evp_algo) != 0)
+			&sess->cipher.evp_algo) != 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	get_cipher_key(key, sess->cipher.key.length, sess->cipher.key.data);
 
 	sess->chain_order = OPENSSL_CHAIN_COMBINED;
 
 	if (EVP_DecryptInit_ex(*ctx, sess->cipher.evp_algo,
-			NULL, NULL, NULL) <= 0)
+			NULL, NULL, NULL) <= 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	if (EVP_CIPHER_CTX_ctrl(*ctx, iv_type,
-			sess->iv.length, NULL) <= 0)
+			sess->iv.length, NULL) <= 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	if (do_ccm)
 		EVP_CIPHER_CTX_ctrl(*ctx, EVP_CTRL_CCM_SET_TAG,
 				tag_len, NULL);
 
-	if (EVP_DecryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0)
+	if (EVP_DecryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0) {
+		EVP_CIPHER_CTX_free(*ctx);
 		return -EINVAL;
+	}
 
 	return 0;
 }
@@ -517,10 +537,14 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 		sess->cipher.mode = OPENSSL_CIPHER_LIB;
 		sess->cipher.algo = xform->cipher.algo;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 
 		if (get_cipher_algo(sess->cipher.algo, sess->cipher.key.length,
-				&sess->cipher.evp_algo) != 0)
+				&sess->cipher.evp_algo) != 0) {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
 			return -EINVAL;
+		}
 
 		get_cipher_key(xform->cipher.key.data, sess->cipher.key.length,
 			sess->cipher.key.data);
@@ -529,6 +553,7 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
+				EVP_CIPHER_CTX_free(sess->cipher.ctx);
 				return -EINVAL;
 			}
 		} else if (sess->cipher.direction ==
@@ -537,8 +562,12 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
+				EVP_CIPHER_CTX_free(sess->cipher.ctx);
 				return -EINVAL;
 			}
+		} else {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
+			return -EINVAL;
 		}
 
 		break;
@@ -546,25 +575,33 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 	case RTE_CRYPTO_CIPHER_3DES_CTR:
 		sess->cipher.mode = OPENSSL_CIPHER_DES3CTR;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 
 		if (get_cipher_key_ede(xform->cipher.key.data,
 				sess->cipher.key.length,
-				sess->cipher.key.data) != 0)
+				sess->cipher.key.data) != 0) {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
 			return -EINVAL;
+		}
 
 
 		/* We use 3DES encryption also for decryption.
 		 * IV is not important for 3DES ECB.
 		 */
 		if (EVP_EncryptInit_ex(sess->cipher.ctx, EVP_des_ede3_ecb(),
-				NULL, sess->cipher.key.data,  NULL) != 1)
+				NULL, sess->cipher.key.data,  NULL) != 1) {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
 			return -EINVAL;
+		}
 
 		break;
 
 	case RTE_CRYPTO_CIPHER_DES_CBC:
 		sess->cipher.algo = xform->cipher.algo;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 		sess->cipher.evp_algo = EVP_des_cbc();
 
 		get_cipher_key(xform->cipher.key.data, sess->cipher.key.length,
@@ -574,6 +611,7 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
+				EVP_CIPHER_CTX_free(sess->cipher.ctx);
 				return -EINVAL;
 			}
 		} else if (sess->cipher.direction ==
@@ -582,8 +620,12 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
+				EVP_CIPHER_CTX_free(sess->cipher.ctx);
 				return -EINVAL;
 			}
+		} else {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
+			return -EINVAL;
 		}
 
 		break;
@@ -592,13 +634,22 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 		sess->cipher.algo = xform->cipher.algo;
 		sess->chain_order = OPENSSL_CHAIN_CIPHER_BPI;
 		sess->cipher.ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.ctx)
+			return -ENOMEM;
 		sess->cipher.evp_algo = EVP_des_cbc();
 
 		sess->cipher.bpi_ctx = EVP_CIPHER_CTX_new();
+		if (!sess->cipher.bpi_ctx) {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
+			return -ENOMEM;
+		}
 		/* IV will be ECB encrypted whether direction is encrypt or decrypt */
 		if (EVP_EncryptInit_ex(sess->cipher.bpi_ctx, EVP_des_ecb(),
-				NULL, xform->cipher.key.data, 0) != 1)
+				NULL, xform->cipher.key.data, 0) != 1) {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
+			EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
 			return -EINVAL;
+		}
 
 		get_cipher_key(xform->cipher.key.data, sess->cipher.key.length,
 			sess->cipher.key.data);
@@ -607,6 +658,8 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
+				EVP_CIPHER_CTX_free(sess->cipher.ctx);
+				EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
 				return -EINVAL;
 			}
 		} else if (sess->cipher.direction ==
@@ -615,8 +668,14 @@ openssl_set_session_cipher_parameters(struct openssl_session *sess,
 					sess->cipher.evp_algo,
 					NULL, xform->cipher.key.data,
 					NULL) != 1) {
+				EVP_CIPHER_CTX_free(sess->cipher.ctx);
+				EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
 				return -EINVAL;
 			}
+		} else {
+			EVP_CIPHER_CTX_free(sess->cipher.ctx);
+			EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
+			return -EINVAL;
 		}
 
 		break;
@@ -689,6 +748,8 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
 				&sess->auth.auth.evp_algo) != 0)
 			return -EINVAL;
 		sess->auth.auth.ctx = EVP_MD_CTX_create();
+		if (!sess->auth.auth.ctx)
+			return -ENOMEM;
 		break;
 
 	case RTE_CRYPTO_AUTH_AES_CMAC:
@@ -710,12 +771,16 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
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
@@ -738,9 +803,13 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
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
@@ -748,8 +817,10 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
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
@@ -1511,7 +1582,8 @@ get_local_cipher_ctx(struct openssl_session *sess, struct openssl_qp *qp)
 		}
 
 		*lctx = EVP_CIPHER_CTX_new();
-		EVP_CIPHER_CTX_copy(*lctx, sess->cipher.ctx);
+		if (*lctx)
+			EVP_CIPHER_CTX_copy(*lctx, sess->cipher.ctx);
 #endif
 	}
 
-- 
2.30.2

