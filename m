Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F3F606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFYT62db
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2BC3D40203;
	Thu, 31 Dec 2026 10:47:00 +0100 (CET)
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by mails.dpdk.org (Postfix) with ESMTPS id 9AB67401F3
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:46:58 +0100 (CET)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6b87a92c17eso8574787a12.3
 for <dev@dpdk.org>; Thu, 31 Dec 2026 01:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798710418; x=1799315218; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y7StqnUC0WYuI93K0Dp8xZ/t+dBXfXaxVVoj62yu13s=;
 b=iFYT62dbf1EpKlMv9Ajk1XKW8NIYtiRVO9VjfnzwK2RNfhAFP5izGHmb4/QUtHtI6r
 oKIcHiXgwjIxjeMKyVe4ccHB83uRpeu+MpfWVwFQR3fgRt+RmCO36ZTQY6KCRIGNWFHT
 QUlL1J5MU/+hjui6CMsbaUeW6aSpMSYpOzcfFgIllK9Yl6P4o6PNdiVy9+niEvvQqZbr
 CtNaWrIukrIf9y99D17AcSjJeqR545nV43L3XSAJwKNPiNxYS4gGetWICgJwufUeKZtP
 ZLxP52L2QdIdgs50Rxcydysewu65TeN6fvpIBIJwAXDxJMR+7/hx3Nj9q5qBPm7QNRl6
 rDeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798710418; x=1799315218;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y7StqnUC0WYuI93K0Dp8xZ/t+dBXfXaxVVoj62yu13s=;
 b=j5vsNwI+7am/sIN/JXwNF9BImA+AZd8nXFU+EbSBeWcEsYImxopSfqHeolzZu3vrJ1
 Eec9+TqCcXTnzm6fOG2p5fohdmufH5+TR7Tm4W6PDpZ4bV2C8GecOkStqf7CmOXF2wSJ
 CIV30Z1skqJxrPP6ZAG1yhfmwVnBKkXo2rAN3L8wIXij+pfP8oPf4rNWMbHaOfHSqRNf
 NJvkU8ReR8foZBkQftxASfKo6zvy87WhBBvcQo5EQu8zdzZsuvqnrFCXdYq575x5juar
 e33HBblWUmmM0jyeHWiPB+Vctpm9Dgxn6DWnGCASAMDGeZT+zJ7AeN1eomP+1yoQZdk6
 t91g==
X-Gm-Message-State: AB4q+uGlEcjTEOvSkQQzRC2l1taUMmYnxqtuxfy8n2KgWeB6sSnlGEFN
 jzqgtLF6NFcU5/Fxl8x14n2zNw+G5d02BD6BZ9ecL9j1CeP4Isg+TBuZ
X-Gm-Gg: AZFdTZeRbtUTnlPJkh6qhJ52cUlN3korQgqJys+dygucLmDknBrfQq7h5EbnLGeVFmb
 BTW39llW6DVa1Q9tpwzVdBxHckKQ+NW1qSfyT+Ahysshfu1sxojk1k7LixsTWLwyf5qMAVJGSFN
 hzRaTRQ/F3rRDrniK+kU/GfTXUU8pxuvonMg6HmX+8h8/Ulp0KG+LSUKxI74iDTgVxJRdqoFUjK
 npPGdZzwlrYxAt2BuPiDYGtReTTXugT6kbaLbQuDuu6oh3/TYG9lI3SOwshwwppkwzp38yq75fC
 hJxyyN3/IDUHtDFUVmBbFy5Om+ZbmqiB2/TVTLKx7wfT+svIP5lBNXoYBHyb2z3rtStSqAoVn8f
 4BIRyIHgnK/UStCmx6A4LSgewLtOj48WpXXRqKBrTRmmgPpmJbpsA/MMZT/mpEzbduKNBqhY6i+
 y6gBQY8/Fq85lk2yMGraKA9mhsi9KH/iWcRRmGxinCJbTtJp+SrldOVVZNFqX9nSFghMGmKsH1i
 FaggnIgZH5Qh1yoK28gzxeXfkJUvM+QCrnjBjYeC8ODuEeP9JIB1JFpvbYEzhvt/d/831Ga9KCy
 8iRl4VfYQB6rRYkmw7g+epx1GAPZlma9OnIaKVJkejRpuje2HQm8I4loygvZgPak2pf0vMUl9A8
 zFK2u1UOkT90w6eNgX2k0B+eDECpmFIxeFZ8NwlkNpuXW21j6PkLnRkvQpxYgOyHiI6yWC57Mn3
 c9vBa77+JFm41mHEfS
X-Received: by 2002:a05:6402:1f13:b0:6d3:806d:cd83 with SMTP id
 4fb4d7f45d1cf-6d3806dcf08mr13761264a12.16.1798710417870; 
 Thu, 31 Dec 2026 01:46:57 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf01f800ddsm9925998a12.37.2026.12.31.01.46.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:46:57 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Jack Bond-Preston <jack.bond-preston@foss.arm.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH v2 0/6] crypto/openssl: fix memory management and input
 validation
Date: Thu, 31 Dec 2026 10:46:49 +0100
Message-ID: <20261231094655.12928-1-aleks.oladko@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219103234.8309-1-aleks.oladko@gmail.com>
References: <20261219103234.8309-1-aleks.oladko@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series fixes several issues in the OpenSSL PMD related to memory
management and input parameter validation.

The changes include:

Check the return values of OpenSSL context allocation functions and free
allocated contexts on initialization failures.
Free cipher resources if auth parameter initialization fails.
Initialize session objects allocated from the mempool to avoid stale pointers
and potential double frees.
Reject unsupported auth and cipher transform combinations that may cause
context pointers to be overwritten.
Validate cipher key length to prevent buffer overflows.
These fixes prevent memory leaks, NULL pointer dereferences, double frees
and buffer overflows in the OpenSSL PMD.

v2:
- Reduce error-handling duplication with a goto label and set *ctx to
  NULL on error.
- Check EVP_CIPHER_CTX_copy() return value and free *lctx on failure.
- Add patch checking get_local_cipher_ctx() callers for NULL.

Aleksei Oladko (6):
  crypto/openssl: fix memory leaks and NULL pointer dereferences
  crypto/openssl: check for NULL in get_local_cipher_ctx callers
  crypto/openssl: fix memory leak on auth parameter init failure
  crypto/openssl: fix double free in session reset
  crypto/openssl: reject unsupported auth and cipher combinations
  crypto/openssl: check cipher key length to prevent buffer overflow

 drivers/crypto/openssl/rte_openssl_pmd.c | 137 ++++++++++++++++++-----
 1 file changed, 109 insertions(+), 28 deletions(-)

-- 
2.47.3

