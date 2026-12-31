Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD62D606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLu76s9W
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EAD3240264;
	Thu, 31 Dec 2026 10:47:07 +0100 (CET)
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [IPv6:2a00:1450:4864:20::52c])
 by mails.dpdk.org (Postfix) with ESMTPS id 103C140253
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:47:04 +0100 (CET)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6d9f4089debso6813025a12.3
 for <dev@dpdk.org>; Thu, 31 Dec 2026 01:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798710424; x=1799315224; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bmSBHWkKzvXtfNIduERkE/K8h3hC77P1WrJR0VOQYKo=;
 b=WLu76s9WNReiOSqySGjmFhUIWW8+aB+dzXdcQF8CwzCpUFBnvzd3dPZ0U+OFfCrrtP
 fDJGQoR3dAvcmoKvpW8kQkW4p6RgIZV0bwHQqbhMcsE6Qn0g4VbB85rb7DrSv9lo54Q4
 K9q2XUHz3thovAJKckjXVCTiWcPqYcR17XugM37ih4veF3CaVEb9Mooz0Na6Is1NtiaQ
 ISb9yORRBHkayLuemz5uEBL5CvCL53ercsXNe0PGYYLBfNEoRdNKi20b4PSjOIW+z2I3
 N6caBwWElC9Cta+OpMLVTMLmkTBZIxVsTUfSUdzY+O/OhtJN7N5muALvf81btv7riNya
 /Rww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798710424; x=1799315224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bmSBHWkKzvXtfNIduERkE/K8h3hC77P1WrJR0VOQYKo=;
 b=LhxS+1e+jsDv77reZLO0n95OOkyrLwqQv7QM8jabGQCA6bm5em+tco3XJ13WQCWJUi
 X3LRBlE+hYUurODx32SifG0V7pLtag5emOxNo+jzRd9/fierjmp8rswSi7KjEU/8PiS4
 OHTVbidU3IfM+lAOw6FrI3ACsgbtsXuKrTTAosmg7CrotW+QXW0qoZHKYglCfhZktVnV
 mfc2IJFkCAaZDoZ8wkYJGXZlcOcKdKmBAlckMyzPRdg7NvN3im8FO67QgPGtRJ6t5MyG
 p2mUpX/pZMYWh7saEf5G5ufqWZXwSkE6C9/+twvvsy8gZkpTXynTLooyqrrhwPFJh0RI
 xP/A==
X-Gm-Message-State: AB4q+uENNJJHUFi7FRrG9u45cwJ+6BnAPtBmbOC6u/1uyg7jedNTh62W
 f7KHp/LSswp8X+Pgw1x+PqH42k4/m6pH48SArHfY4uihFCJCCqMggRQ0EhbCQ9Vs
X-Gm-Gg: AZFdTZdaYS+jua5BDM46ltaVle2vmCisQJv/15HHZ7BENjDe7KN2Vf48g/sA8xrYDdV
 Dbz7x7XOcvIVeZc6a938HhTHgbsNjkeQkAu+Zyo+8zomLj0UnHQFAWSapWRpuXxOY5MgYBQWrz5
 PXIeN5/EA0SCq41RMJNhlksj9tH4qX9lwW+lprKe7FTi5mS0gykdvdFxTgQK+LB4uHp09l3ACPS
 P7qT9qyaVM6+p8Vs1LkdXJyRJjAaXjqpl6aUSyLXD9B7+8hQb6U411xM24s3giSGxlLmn9wIF0I
 OBp8OBXQhTp1v5yUKhcZgVZA8pFDogqcGekmJqzpQ4NHiqJBYSToHjFMN+glvuKH+Eu/8z8qjTZ
 klOzJVU3hq4xfSimwLT6nrJON22oB6ioCOBecmHewAzdM1VLiMIZrEc9XHMIgvVlKZUhneBC16Y
 WEF7iKjy7HP1yAhRMnXSrQ/BUJ4YU4DUj0VkNE8KFqCUI5FwvhAMfZ3889IR/wFTElUPAdEONJw
 3T1aKS2hr1clS6Ztn9W6oG4uk2uCaahU+0NeUS9NShKXiOZs1dQ6VAdhjm3pDQ30f5gXGptMAWo
 X2/ZdQcoxzkTm6FQS1KGC/xdY8c9CI4pTQWNINMbtVCGcGP4pBGyzWArY4HfuZRFJ7HI9nCVip1
 PyjCwEhh/DVaWoq/TTCF/a9rX+wp0ij3nIKr9qZiXamZbOMoaJSYZWDalVPHpyOH61nZDWHc=
X-Received: by 2002:a05:6402:1944:b0:6d6:e284:106c with SMTP id
 4fb4d7f45d1cf-6d6e2841416mr9345141a12.45.1798710423588; 
 Thu, 31 Dec 2026 01:47:03 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf01f800ddsm9925998a12.37.2026.12.31.01.47.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:47:03 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Jack Bond-Preston <jack.bond-preston@foss.arm.com>,
 Kai Ji <kai.ji@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH v2 5/6] crypto/openssl: reject unsupported auth and cipher
 combinations
Date: Thu, 31 Dec 2026 10:46:54 +0100
Message-ID: <20261231094655.12928-6-aleks.oladko@gmail.com>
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
index 8806f57e1c..f515f9c62c 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -875,10 +875,14 @@ openssl_set_session_parameters(struct openssl_session *sess,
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
2.47.3

