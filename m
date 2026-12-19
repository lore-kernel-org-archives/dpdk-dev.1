Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1F5606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSFL8IT9
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CE7E5401E0;
	Mon, 21 Dec 2026 13:07:03 +0100 (CET)
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by mails.dpdk.org (Postfix) with ESMTPS id 19DC34006C
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:32:42 +0100 (CET)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso3525045a12.1
 for <dev@dpdk.org>; Sat, 19 Dec 2026 02:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797676361; x=1798281161; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=53Q10fsw/Cb25CjoROeWFKaVGbdjuGhN58UBammXzIU=;
 b=OSFL8IT9aSfZC7jOSGsofu9s7eEKN+J1J4B7J+fqElM/F5XjdkWreSyIne0wv4p9kD
 1YtiPyv3hFrWZD6vxAtIbDsrDRLby7GB+bvApRGKJyNze0sbjuR2zypCHSIL6e6ovg1+
 tzvFOyJg4OzRyxBzrnOrGaKLSH1WWfxSGyjohAR2NoieQZC0a2shzvPfdwmpes65JaI8
 ryQV7yux4EdMLhKxJNa/oDNmfwW+LDOhnNf4nsNKPeimK5l40UdOsrADWU5iavPQjo4N
 h8WaSi3j3dxXTVrPN5OZJhVkGchwvlB5rTV77xCmHi5w8JiD6VrwCINqw6nJoiSn+ap9
 XlGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797676361; x=1798281161;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=53Q10fsw/Cb25CjoROeWFKaVGbdjuGhN58UBammXzIU=;
 b=GOYg2oYDlvrEgA4ijV9Y4p8gg+Y/aoalmY5BM3cxI0dCYfJznFj/+2+GNz7qajy/DJ
 Osd9ZViJngVWHqtTdnCnGGZi3fx9wh59CZ0nne3P65LYZXt1XOf4K09e+uS/FiVstm6F
 jQRPn00k/D/3iJCClFJ3Ox8ToX3W2u4GZ+JHvYAUihGoZPb3UJ0uD2dlFbr5u2SpBACF
 bn2lzSLkXby6eJuV3sh7onlBVIJHqK5hF3Ey0qBWMJG7H0PjrVJvFJJ4jiS+xUGhDMyS
 urHrHR+N+XJB+760bABBrWLKeO/xFpwPtOj6rrVn9Gv8ADPqwFLJZGgcKkbUdk8e/j1S
 WFyg==
X-Gm-Message-State: AB4q+uF0SxheaqH1T2ekLp+pS9LqBtgMl4IqDaV7zP7MIHDeGfUp/SNa
 Tc5aw3k7VB/pWxdHPmNfUeKGROy/z+tSEfXd+Wt/tO9v8jfet6YNjR5O
X-Gm-Gg: AZFdTZed1p5crhY6TvuyG6GbXfhb/WlpfsPwXZrLdTyYggFl8Ddo276HKUCUr8OPxJ1
 XiNASf2CwyTKoR5CFAf5pKV40UsXSGP5zcMig/8B4B4nxTB5fjrjC+0QwtaFkM7WIi5D7Kq1jnj
 q4sm2lbXLpqbUE3aTqkBhM49HUA+NtHk+KR84cegvsuBl4jbeXTv+L+4MHKcudjoEgyG+HoOJa3
 invLPtlEmUQun7VtpuDxWW0j3/u82OZ1B1ByMetfLeJvER71r7uUX1JWiNuT3YB5OOUmmjrjBhd
 yeZgNpJI8Hoh3ONOF6mVEqKgb2nZArL9L6JNh/SM7O9TBYjGpsI1/+F3VC49xHzgOo0HTwdpNOA
 gGoKErBtNDMpwEeUg5IzaDVOfG8rBKoMuc/JbsLk707zYl9Siwr/AcMqpvltqk4tnhuAXKm011Z
 hYFVaxjTvbtxs9QT/hLacR9hD09ripGbSP/gzQ1NTb+jKvqEGioLRnDjxBbfZTtQgZbC76nEu8W
 JgKZvT8+DcbAFRgzxal8QPqnqDpGdUwGAFn+E2BO2E7DGxm3p6XHjvTS2ACmw5OYkwHdsP/D/ZL
 VFUMk2cvIz/Mb1mOJIJ7KjZn0bEYA++IOeepJQzmGTVOy5XJEPwjPgfqWXftbFA0czmBWagStxa
 DHOKFRhGdHU38qUchMtIfWZWARqXNK09pJC2ZxtjnQ+DwLK0vZRTXJjv5xBqfbEbvImA7F80=
X-Received: by 2002:a05:6402:c6d1:20b0:6cb:3a76:4ab6 with SMTP id
 4fb4d7f45d1cf-6ce613e4fbdmr358634a12.6.1797676361452; 
 Sat, 19 Dec 2026 02:32:41 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44443c77sm329306a12.18.2026.12.19.02.32.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 02:32:41 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Kai Ji <kai.ji@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH 4/5] crypto/openssl: reject unsupported auth and cipher
 combinations
Date: Sat, 19 Dec 2026 11:32:33 +0100
Message-ID: <20261219103234.8309-5-aleks.oladko@gmail.com>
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

When processing a chained auth and cipher transform, the AES-GMAC auth
algorithm and any cipher algorithm both use sess->cipher.ctx
to store their context. As a result, initializing the auth transform
overwrites the context created for the cipher transform, causing
a memory leak.

Add a sanity check to reject such configurations with -ENOTSUP to
prevent the memory leak.

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index b2f7760ab4..139a0b86c3 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -897,10 +897,14 @@ openssl_set_session_parameters(struct openssl_session *sess,
 	case OPENSSL_CHAIN_CIPHER_AUTH:
 		cipher_xform = xform;
 		auth_xform = xform->next;
+		if (auth_xform->auth.algo == RTE_CRYPTO_AUTH_AES_GMAC)
+			return -ENOTSUP;
 		break;
 	case OPENSSL_CHAIN_AUTH_CIPHER:
 		auth_xform = xform;
 		cipher_xform = xform->next;
+		if (auth_xform->auth.algo == RTE_CRYPTO_AUTH_AES_GMAC)
+			return -ENOTSUP;
 		break;
 	case OPENSSL_CHAIN_COMBINED:
 		aead_xform = xform;
-- 
2.30.2

