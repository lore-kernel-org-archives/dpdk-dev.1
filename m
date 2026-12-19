Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFCC606A33F
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKVvmXFr
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 96B86401E5;
	Mon, 21 Dec 2026 13:07:04 +0100 (CET)
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com
 [IPv6:2a00:1450:4864:20::535])
 by mails.dpdk.org (Postfix) with ESMTPS id 0D4E040024
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:32:43 +0100 (CET)
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6b86fcbd647so2146378a12.1
 for <dev@dpdk.org>; Sat, 19 Dec 2026 02:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797676362; x=1798281162; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=10zClg6QXlRZLTdvEpahg+XwXqvz7xyr3/ZZAkq8pig=;
 b=GKVvmXFrs1GOoFFeP6X2As23EjurnEnUxxzsQzrrc0Ma6MOJlGmJLeG8yNeN1NvBiL
 3AWtnc6+Pp29VnCsi+bZhS9DhxCdjLT8KI3qx2x508T2HbgfhMvYDHgQrotWeEMmRYPQ
 fASphh8pHheiYhgSeCFK6IYn98WuQ727rfbC9j9YwLlmgHSOeKIFXq7zSBM3726vbS4h
 tbzMOL9nJUp5gjZlEh+4kIhnj89WXK9x2bsyFriENA/QgFI3BeRnCsK2iOYFtL3n0k+s
 qBmyb/XdIKB50whUq48swlt904w8HL8d0jClPjnCCfh0nufpzFZlsxCcBFfhd09cIfyD
 Puog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797676362; x=1798281162;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=10zClg6QXlRZLTdvEpahg+XwXqvz7xyr3/ZZAkq8pig=;
 b=Wbo96P9bIO+nMIb6y27Ter0RdqkLwM6gicnCD2beVbOn8R+VpKcH7okXPPtZYVQlHu
 PjlIo7muX5g2oaHOoazYWLposdF3FJs5oI98JGlWg485DIfAdxdVcDaV1SDzAH3Gz1uX
 IyUIP6ixHMkvTisid+quvh/gH2SV9Z3IaDfI2HDyffn4UzlUfvXQuyQLoxy+KaLmfJip
 UkCLIymHj/fVZ6xcueUZb9NHW8J50SqgyrB4LjQff7XufGjA5GC4RMVRcTEzFZFDbzKw
 jQUNA0OEU0nagNWCkwXg4VcDIluUCm+GuYMuCvpaVnExOfxl5E71w4vFv7sUbEP4mo66
 bFvA==
X-Gm-Message-State: AB4q+uG8UBNb236nnDYpVyJUPtL3UzQieM5NvSyQPCR31kqQ0pExW2MU
 kxMBbnGQMCCGQ9Fhr2rfvcGTTr32ZM2KSaX7oQMAl5GORgjzcrG0TD1w
X-Gm-Gg: AZFdTZdf7lbfEscjy7nvTkZFjeth/XU+10IF67z4DJwySLLN55zQUxUp7iBVdm5zbXf
 wrqaF+h4A4QdyJcMzwb3f4aN3V4bF60Kusyo6+oaBMkyMNDnGfED4fMl1ubHg+jcLyvET159IO2
 NtvQztKXVYpUKZmnfiaJjH7HB+fuRJwBBOQZ3JoYWNmhli9NKgntMX264600B0zk0FpcACqMyn0
 OHTytRMJ4vTqvb4oyzkU88my2LgsNNtJFoIl1JxJxPreq7W6vS8uaKq8C7bpxX6WHNSVfq9HkS7
 sDk+c6sUvsW1htJBmw9/0X6OGBti2Bi9m/txOxLOpptUOLjVSmI5HbXayfZHZLfkfrgXf5etW8q
 QVjhU+Bk4vky7BTEynmTQY+/7ojD21uT9OKOFwrvfwNcRAJGJeW1hz5Bc5neI/2piJCkuvslcGK
 aC8jevK9In3Yx3kUXbAHmqQ8EZA3JfzCaM9tZDdfDpcJm+JYhXDMGQB0XmSwr+QntSPhaEgHNOI
 KlNAv8r+sFCPo4FmwSfGcOsOK7fCYxnzB+1QQ7lXuahBbXEkMChQwZSn7XQ8UZPBoI4rMRCIKXO
 1ScJx9hg8J7hz2DijGsYuhUGbobPNQ47b40HU7ZdQgRr11ltCXUywmAytWOB//lOqBSsnjY9O4x
 OoHF4LJkcBH40BYouTINbdrhBzUCCAuReW7mU9cfjbaLx1lVfFFJyWByFiARXiMe4PBpVRiLQ
X-Received: by 2002:a05:6402:c70f:20b0:6bd:8508:1ce8 with SMTP id
 4fb4d7f45d1cf-6ce641af424mr328804a12.14.1797676362410; 
 Sat, 19 Dec 2026 02:32:42 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44443c77sm329306a12.18.2026.12.19.02.32.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 02:32:42 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Kai Ji <kai.ji@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH 5/5] crypto/openssl: check cipher key length to prevent buffer
 overflow
Date: Sat, 19 Dec 2026 11:32:34 +0100
Message-ID: <20261219103234.8309-6-aleks.oladko@gmail.com>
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

Check the cipher key length in openssl_set_session_parameters() to ensure
it does not exceed the size of sess->cipher.key.data. Without this check,
copying an oversized key may cause a buffer overflow.

Return -EINVAL if the key length exceeds the available buffer size to
prevent the buffer overflow.

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index 139a0b86c3..db47bf2844 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -886,6 +886,10 @@ openssl_set_session_parameters(struct openssl_session *sess,
 	const struct rte_crypto_sym_xform *aead_xform = NULL;
 	int ret;
 
+	if (xform->cipher.key.length > sizeof(sess->cipher.key.data) ||
+	   (xform->next && xform->next->cipher.key.length > sizeof(sess->cipher.key.data)))
+		return -EINVAL;
+
 	sess->chain_order = openssl_get_chain_order(xform);
 	switch (sess->chain_order) {
 	case OPENSSL_CHAIN_ONLY_CIPHER:
-- 
2.30.2

