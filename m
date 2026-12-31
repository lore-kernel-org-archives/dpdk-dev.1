Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD28606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhpM1FA3
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 080D540237;
	Thu, 31 Dec 2026 10:47:04 +0100 (CET)
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by mails.dpdk.org (Postfix) with ESMTPS id 49B0B40247
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:47:01 +0100 (CET)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6de557d8be2so3937797a12.3
 for <dev@dpdk.org>; Thu, 31 Dec 2026 01:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798710421; x=1799315221; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wHdDRw6uPP+V5L+RxCX7tKhRzZlut+NlGKL3lntt7cE=;
 b=dhpM1FA3BH/1Uh4PE16swRxzNS076mnYG75jVdhfus8Ua4QAZ9m3s39KXhT+w/Y1ei
 d006Z+BnYkNch/4ZHHfoGMDfhJ2DZD+dvIOkM5rcAlauVlmm9Al0VD3O8zUqDKIRUBtV
 6Vv2s745JRep3/SQF15fHr83lOsxJwfsICp8rQu07P6cMEoLXLkSkaEgLYlQwJQYLOYg
 eUdvNOKvl4HkWSyAAzQaXo8pRI9OfhygL5SqsgJOTZxQKtj7EWbrSe0+DBru6AkT9ndy
 ijtymjV88uiFzMuM/TsVi6epwBzVLhckZ3nm1SkJzfcazTjTSm6oTN8/nYFMuirdH5DU
 qWPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798710421; x=1799315221;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wHdDRw6uPP+V5L+RxCX7tKhRzZlut+NlGKL3lntt7cE=;
 b=XfbiEzRIq1Z9Ij+ASTbOA2PcLLEXqrj6u+5CLqrOd8d8mCWWB+KJxckNG16sFiQyJp
 a10F16qPzL4512NQSe3oNLgD5qx9BUpqim3u1ixx0jlpr8KHWkVBPalhVNJUs6bUAhS9
 djQx/oPomewHE2+bIc/gqeDhQdLBRAT10IhIO0KFsH1pef2p3iYXDwrzGtQXFcsRTa2G
 slTbmA6r5+4p7sCavM8T0L/Jx/8wvER0yFe4cQ8I2JZclLbv2601bT4bCzngxaiUAT2c
 OZ8RBhKMwX8qQkAH+Rv4zgPMJFBC6LOGS76DW25U8w2iZ5uyot9wi9BievaTgO4DfFCI
 0mFw==
X-Gm-Message-State: AB4q+uEDevjxyippNevf6xcVGQrOQHYnG08L8JTpQNicnQx20Eup6QGo
 0RBS3IewRiK4qGBiz3SzEMktUWt3QrDpm94rxWgxTzlBLpM0VO/lBjUn
X-Gm-Gg: AZFdTZerkSJ5VyT85a+YnOQ98iL1OZu0solOuTbySp5UvTCg9GyQvSzYhZCce+EM+kW
 IMkNFByjnNziaT3rl1Bgk2ER0ANFuvGDDJdC7f13bixNRpjijTAaV8jS4Y4UC9kwlwREzAyNy+u
 TB3y+eSkg/z9YtGxmFVHvcs0470kuamgeZ51epBUxChOI/qsMoREeh+Snb019OUiEy4pwfKQ5VL
 B3pf4U8I25YaJEJh9YiSUsJgZ5M4DxEnT9DQ03l+s9LqrvSn+2mHm/byLGJM3YP4BeE2aguiSju
 TqXkRLPdccHyVrytD1Nof9MbjuJ1q9Pe6ITU1m6gbaHpBmsiZvkjgWn33v8oekem2jAmTEubdQ/
 okOz0Cycl2SQefnBaLNXw5MpKIqKnOsIUaImKCpQ+/P1m13HPf3PjMJGx7mLzood2TpDGcU+Yxq
 eYls8QvwwbCBsS79PrOmvAMFJhixCK6jWW7YUL+S20qihXZgMl2HKtZFTJSpzC+9PMNdwslBdRr
 DDlQprOvNHpqcXDsgy9irweIleSfcmyX6GmfRWobSxoPfya9BJzWFoC22G9BQhB5/D5L6XMla4c
 OrPMDYIMrrPIs70mX5HJWdGlkCsv0beuEQBFxibg3us/HLGKEnMsEWxgrBjdU+Fo6zMThpduXS9
 3QH7nl6zB0FeooDEk+jaHIU4yreiVpmXF9mRuBoGFaS8c3RskYbJw9wV+3EKAz04o3mFP5kw=
X-Received: by 2002:a17:906:c14a:b0:c59:b28a:6240 with SMTP id
 a640c23a62f3a-c59ea81628emr1692185066b.24.1798710420558; 
 Thu, 31 Dec 2026 01:47:00 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf01f800ddsm9925998a12.37.2026.12.31.01.47.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:47:00 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Jack Bond-Preston <jack.bond-preston@foss.arm.com>,
 Kai Ji <kai.ji@intel.com>, Wathsala Vithanage <wathsala.vithanage@arm.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH v2 2/6] crypto/openssl: check for NULL in get_local_cipher_ctx
 callers
Date: Thu, 31 Dec 2026 10:46:51 +0100
Message-ID: <20261231094655.12928-3-aleks.oladko@gmail.com>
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

get_local_cipher_ctx() can return NULL, but callers did not validate
the returned EVP_CIPHER_CTX pointer before dereferencing it, which
could lead to a NULL pointer dereference.

Add NULL checks at the call sites and handle the error path.

Fixes: b1d711260235 ("crypto/openssl: make per-QP cipher context clones")

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index 327fa42416..c30ccdd312 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -1670,6 +1670,10 @@ process_openssl_combined_op(struct openssl_qp *qp, struct rte_crypto_op *op,
 	}
 
 	EVP_CIPHER_CTX *ctx = get_local_cipher_ctx(sess, qp);
+	if (ctx == NULL) {
+		op->status = RTE_CRYPTO_OP_STATUS_ERROR;
+		return;
+	}
 
 	iv = rte_crypto_op_ctod_offset(op, uint8_t *,
 			sess->iv.offset);
@@ -1764,6 +1768,10 @@ process_openssl_cipher_op(struct openssl_qp *qp, struct rte_crypto_op *op,
 			sess->iv.offset);
 
 	EVP_CIPHER_CTX *ctx = get_local_cipher_ctx(sess, qp);
+	if (ctx == NULL) {
+		op->status = RTE_CRYPTO_OP_STATUS_ERROR;
+		return;
+	}
 
 	if (sess->cipher.mode == OPENSSL_CIPHER_LIB)
 		if (sess->cipher.direction == RTE_CRYPTO_CIPHER_OP_ENCRYPT)
-- 
2.47.3

