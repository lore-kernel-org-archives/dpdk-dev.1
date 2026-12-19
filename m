Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4837606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfT3TY62
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9BFFA401D1;
	Mon, 21 Dec 2026 13:06:59 +0100 (CET)
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [IPv6:2a00:1450:4864:20::52c])
 by mails.dpdk.org (Postfix) with ESMTPS id F3AC84002B
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:32:39 +0100 (CET)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1cbso2310322a12.1
 for <dev@dpdk.org>; Sat, 19 Dec 2026 02:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797676359; x=1798281159; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wHcU3+KP0jLKsACDjZOowL52QkzFE7Ja8yVlmuPQCwY=;
 b=MfT3TY62iqVq6yPFLi9/eDPtnLx+TxadIDP280lyRWffub+lJ3VnryfJRI5NMst5AD
 Cxb5aQxcWCNq/1o28sqKWRpFeoolrWelP0PeO9bt87oPTscLxzR/wWxVUzOpJWjVyGHM
 OOuFiwHnHaN70VKL+Pcf/YE0sKEauLS4pa047ZtmZq3PXuPIvxt8rF21Dx6Gvjeb2bwS
 s378+bKzfS0J5JTNAYQYcMCUI5FFCFTQj662x0O9lCfp1qjP2lky/rD/iYWRYKPW5duk
 Tp3AIuo1tgJcHlEsg15sMvPCGeaRfYVpNfdss0dtZYdAtQ7v6eJsyjsO7L4wakMPLQia
 XcYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797676359; x=1798281159;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wHcU3+KP0jLKsACDjZOowL52QkzFE7Ja8yVlmuPQCwY=;
 b=BGnQCr7J21CUIoaDB2/TlCfVpw+d4AHphZgbcThv88RlHRFVsFDxwKRS/HDx2IOqhi
 eutXB59CcupuLtMQBK3QJjjRN+QHOfy+6l3clbIOdkdjEEkqOKa/q6Wli2WqFyuLzBmo
 +OE1OBjgUi2rFXvcKsX3lHMuSRz9faj+xqgmhTx0LM5vSohMT7oFLQ6KMSUKwyMkt4J9
 T5V+I7pvRR0ba/PuadoHdwFb36ekIi85RVetMcDZoBurJwmUX5aXTCRnZRpbv3c4Zx7Q
 DGYTa/4MeqCxrBFH37c5X921XFbg1unq92SVs81IW0Fi+pdY23Ch8lII23v7tu0uVjXe
 +LFg==
X-Gm-Message-State: AB4q+uH8tSkQX0C6ol5+6nk5STDWyCqI94+NbtwLs0a2pFT6LSHtkwlI
 uaxJgR5tdleYqUk3YssHBXddkJ20i5ZajM55rGMxEv7z1GZjLCVeK1fj
X-Gm-Gg: AZFdTZe8GVUbVj5aQq9aJHeZDwYdSl25vFcKbuYcl0YZBlDQ9dAuZV4FNf6YbTKKiSd
 mVQTPt9qOyU5ENPCqpSFZ4m5e6PVm6fVOQOncbS/XMLR8UuzB89yEjnRRKVQ/ay3jnIzdWLVgsF
 sqILU7lbtknqB3nHqOiWdxp5e4Kd+VesYG2sJJ7z7pPYkFs8OQLFztP9FxhVj/uLBlU/dClaW4d
 jc1I3jMlwd5mDzIrY5bLI2kmTH9HEqRg+VolaQVT6WqetIzR7tQsHSDfxzhGhk9oHaeABfzS9VK
 8dckv0XVJIOVOS4hi95f6lt6dv7PuHQch5xQAKiQ0NeHbTCdcx+4Ppn41GMhq/Xme4TpyKUVs92
 3T9/N6RMgmgOYN5pnAsBh59jpHLXYOErIMeTi1d1KzcyFlwlaC3ZyC0/uSnvOMc/Y5/W4040IQn
 DfWAy4vJIPD1x9Rai8dn7FpHYw6NIw278Jbd0vCBNaEb4IIME/H9v/bdrNAsqPg4BJyh5NECDXQ
 ZAmE1+jE7vXZHSGOdP32Ur4aByXwftFZNFBOtjiAU3fVn6sJ3LuAG7JPSWJmg0cOQ2JarRgU3Jp
 1s1253kBI14Qoo6yDCX08bm2jLbacRAJBQEGib5VOL0cPzi2B1w8pEKINryjCGHgZS+WwrG4QrF
 XVCBySHYcjrKAhozoga29EHWWvfhfdJDLLMhdeA2ZhtcGyhuIXWEbNM4WvPC2w4TWtiidNHXhBh
 iKp30ppub7gFM/Z9qE
X-Received: by 2002:a05:6402:2421:b0:6c9:fa9d:5688 with SMTP id
 4fb4d7f45d1cf-6ce640b8ce2mr520032a12.11.1797676359361; 
 Sat, 19 Dec 2026 02:32:39 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44443c77sm329306a12.18.2026.12.19.02.32.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 02:32:39 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Kai Ji <kai.ji@intel.com>, Daniel Mrzyglod <danielx.t.mrzyglod@intel.com>,
 Slawomir Mrozowicz <slawomirx.mrozowicz@intel.com>,
 Michal Kobylinski <michalx.kobylinski@intel.com>,
 Tomasz Kulasek <tomaszx.kulasek@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH 2/5] crypto/openssl: fix memory leak on auth parameter init
 failure
Date: Sat, 19 Dec 2026 11:32:31 +0100
Message-ID: <20261219103234.8309-3-aleks.oladko@gmail.com>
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
index 813bc299c5..156b1226be 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -865,6 +865,16 @@ openssl_set_session_aead_parameters(struct openssl_session *sess,
 				&sess->cipher.ctx);
 }
 
+/** Free private sessiona cipher parameters */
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
@@ -916,6 +926,8 @@ openssl_set_session_parameters(struct openssl_session *sess,
 	if (auth_xform) {
 		ret = openssl_set_session_auth_parameters(sess, auth_xform);
 		if (ret != 0) {
+			if (cipher_xform)
+				openssl_session_cipher_parameters_free(sess);
 			OPENSSL_LOG(ERR,
 				"Invalid/unsupported auth parameters");
 			return ret;
@@ -967,8 +979,6 @@ openssl_reset_session(struct openssl_session *sess)
 		}
 	}
 
-	EVP_CIPHER_CTX_free(sess->cipher.ctx);
-
 	switch (sess->auth.mode) {
 	case OPENSSL_AUTH_AS_AUTH:
 		EVP_MD_CTX_destroy(sess->auth.auth.ctx);
@@ -981,8 +991,7 @@ openssl_reset_session(struct openssl_session *sess)
 		break;
 	}
 
-	if (sess->chain_order == OPENSSL_CHAIN_CIPHER_BPI)
-		EVP_CIPHER_CTX_free(sess->cipher.bpi_ctx);
+	openssl_session_cipher_parameters_free(sess);
 }
 
 /** Provide session for operation */
-- 
2.30.2

