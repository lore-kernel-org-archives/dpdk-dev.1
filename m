Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9578606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecpcPxk7
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CB65A4023A;
	Thu, 31 Dec 2026 10:47:04 +0100 (CET)
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by mails.dpdk.org (Postfix) with ESMTPS id 643C24024B
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:47:02 +0100 (CET)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6d30bdc64cdso9271324a12.2
 for <dev@dpdk.org>; Thu, 31 Dec 2026 01:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798710422; x=1799315222; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4vuX0hzDb5BfUND2y72DMhmQ7ekjkApzI+GMNIQaEhY=;
 b=ecpcPxk7cTnFxVLgruwbeLbVGJIXbblzEuLjRIenSg0QyilH+MEQUhz3qUz/4jDmfe
 76mn6VyVZjzv+r0232S11Xnz2eqFdPNpv0fZM8v0e38rXKN4FhD5Xq0Ueshku6/vis0U
 HA3dzcMqPe8OAUE5GGjp/AglbQh21YS9QzQZBr+A9YX78V3EX8jgx6l4A5fPqXps8hVJ
 J+Sd2gqDNITUnZspyrS3I72hwETijY4tQk8NqnvQmja+6mRe0aYgdHhc/SLo1tOqRPUz
 X349zxSG5vBAuvhZvUpamiKjLzpS7jv16iOVWHUuHrdZ3hdxU3r4WE1pyqe8J+iQfck2
 pqYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798710422; x=1799315222;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4vuX0hzDb5BfUND2y72DMhmQ7ekjkApzI+GMNIQaEhY=;
 b=Ta70g8TRWkAzgsR+mWhJLSK7zW2P93xR/nhgqbQPgccxe3X+ibYg8r1PocrEAafs2F
 DkUcSafzGZZR9w/1D+NlrYLGRbbXSd0YglIX7pPtE0II7EqZFYMOI94nnQg4vvVN52GY
 iHC5ryXyYs7oblE5LEK3VInzgKZBlorc4jZcPnONZ6IN0hG7vpC3QH6rvz1pNn1Wf6g9
 betGLQK8Bg/QfuIfs5Oyf5syGXvOnGbgp34qb+iOzwEbqlN49Jnzys6P/3GroejFYDnY
 KjrcG/T0/5L3yihxyZpSA1MBY9Y2K+W049fNFVm8u+ZVDYoWuY7Zx0OPdx415CQvp8q/
 Bovw==
X-Gm-Message-State: AB4q+uG7ak8v71JdDzPRFyG3sWuV77QKXRdUBlQGx4wWeih5jqs+OF50
 9NtG4NRmVsZKG3Dia3wbRtPbYAWoUCntKLfDlA10CJc7bqiFXg4bh7Oo
X-Gm-Gg: AZFdTZdCPuopAM7FVXOBFtk5uRXxAFEF4sC5EwCgsZkbHwpGqC4frdJrWosWzYlZaEb
 9+yfhEUiUujMa5K25UTDooowPHoF7oF7e0kVoWDjzwnDTwQLyWG960r8aA0c4XwNDQruCUkrpUg
 oTqbP4PzfKPVSMdI3KV0Dm18fe51m1+cwOl5ZuWq0qjqcAqXLrF39HZp7wzyX9y9ntE2b4+Dmk9
 /NR24dmu34XJ/rAGR/i1umQLCghKGyNxZxF/TN9alFawkEei+6LW5v7vG8CUSMDbN/4NxGBPRzm
 ftddtQAVvGuE/mJ/rBlCKVWIe06QATBJcRCoXnHsu38yjP09FilHItL1OduPQ0qv4spsLTAFmfJ
 qcPG89qP3VOb6eraLxS/lWHGbrnEDnNFtJ/W87D8AflkKoWnR6Op2cO9AIo/ISyYKZFDN8oNUUN
 AQwSmFc/WaxejPCCDSjWc1cZ418qgiYU4SkFb9n12GoSxhS0kciXc0B0gR/RD0g3vuujH3uSkRt
 2gwDU/Ybl7vFdMUiwudVkieX9QHw4triNr+B0lRgo4U1mq8VmI3/97qkp9ge8n+LtlNUdhNT1+m
 ihS97VLVhVz+TSCJPudqmWjzMf0aTlyP/0IONqRCJorYjvlk1JzX3ZR9EJxyD3HQDM/fh3PWSB2
 HVgfmXbYkKQdyMECyM7rctpQn91z/yLzpNjHUbWb+SMJf4O+37pgkyHd8yPtFZSPwJNELzuy1AL
 NhWB9YK+3j5oi8c0Zu
X-Received: by 2002:a05:6402:13d3:b0:6d9:e076:e873 with SMTP id
 4fb4d7f45d1cf-6d9e076eab5mr8649291a12.19.1798710421620; 
 Thu, 31 Dec 2026 01:47:01 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf01f800ddsm9925998a12.37.2026.12.31.01.47.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:47:01 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Jack Bond-Preston <jack.bond-preston@foss.arm.com>,
 Kai Ji <kai.ji@intel.com>,
 Michal Kobylinski <michalx.kobylinski@intel.com>,
 Slawomir Mrozowicz <slawomirx.mrozowicz@intel.com>,
 Tomasz Kulasek <tomaszx.kulasek@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>,
 Daniel Mrzyglod <danielx.t.mrzyglod@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH v2 3/6] crypto/openssl: fix memory leak on auth parameter init
 failure
Date: Thu, 31 Dec 2026 10:46:52 +0100
Message-ID: <20261231094655.12928-4-aleks.oladko@gmail.com>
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

When processing a chained cipher and auth transform, cipher parameters are
initialized before auth parameters. If openssl_set_session_auth_parameters()
fails, the memory allocated for cipher parameters is not freed.

Free the cipher resources when auth parameter initialization fails to prevent
a memory leak.

Fixes: d61f70b4c918 ("crypto/libcrypto: add driver for OpenSSL library")

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index c30ccdd312..e4a8e77ab6 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -843,6 +843,16 @@ openssl_set_session_aead_parameters(struct openssl_session *sess,
 				&sess->cipher.ctx);
 }
 
+/** Free private session cipher parameters */
+static void
+openssl_session_cipher_parameters_free(struct openssl_session *sess)
+{
+	EVP_CIPHER_CTX_free(sess->cipher.ctx);
+
+	if (sess->chain_order == OPENSSL_CHAIN_CIPHER_BPI)
+		EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
+}
+
 /** Parse crypto xform chain and set private session parameters */
 int
 openssl_set_session_parameters(struct openssl_session *sess,
@@ -894,6 +904,8 @@ openssl_set_session_parameters(struct openssl_session *sess,
 	if (auth_xform) {
 		ret = openssl_set_session_auth_parameters(sess, auth_xform);
 		if (ret != 0) {
+			if (cipher_xform)
+				openssl_session_cipher_parameters_free(sess);
 			OPENSSL_LOG(ERR,
 				"Invalid/unsupported auth parameters");
 			return ret;
@@ -945,8 +957,6 @@ openssl_reset_session(struct openssl_session *sess)
 		}
 	}
 
-	EVP_CIPHER_CTX_free(sess->cipher.ctx);
-
 	switch (sess->auth.mode) {
 	case OPENSSL_AUTH_AS_AUTH:
 		EVP_MD_CTX_destroy(sess->auth.auth.ctx);
@@ -959,8 +969,7 @@ openssl_reset_session(struct openssl_session *sess)
 		break;
 	}
 
-	if (sess->chain_order == OPENSSL_CHAIN_CIPHER_BPI)
-		EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
+	openssl_session_cipher_parameters_free(sess);
 }
 
 /** Provide session for operation */
-- 
2.47.3

