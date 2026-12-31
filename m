Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7710F606A689
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 04:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k568T6F1
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 54BE240234;
	Thu, 31 Dec 2026 05:26:54 +0100 (CET)
Received: from mail-dl1-x122a.google.com (mail-dl1-x122a.google.com
 [IPv6:2607:f8b0:4864:20::122a])
 by mails.dpdk.org (Postfix) with ESMTPS id 5298840214
 for <dev@dpdk.org>; Thu, 31 Dec 2026 05:26:53 +0100 (CET)
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1b546061d58so3023632c88.1
 for <dev@dpdk.org>; Wed, 30 Dec 2026 20:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798691212; x=1799296012; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XkPnCixHSO0kVJiK+m2W2gUUEDS7HaHPiITpXVUE4ys=;
 b=k568T6F1C6IYNttoA6BDS436MqztApTwQflh9hy8m5VOMhdg3VhkQTCs0JcKXLpzHW
 a5nduDmaOpKI9HvL3EVBB0IupffRpgNLhQJYd9EZt3quUR4/FvOypCqTOCE7e3IW8wzN
 gi4PjysKaSNDxUrsXb6FzXr7G6QbvGWiYWjv5E49KBIrHjdPk66uhCS7oixHDxrLFDMy
 AOSCZ47IjB6NYL8iP4XsXpQSBeXoJrdKuUhZfoQqxMRBaKrpkOaCxkbTbxjuj0V+k+lJ
 GENYsoOskkItuZ/6WQD1i0lxuyQW4kNTeZaTwIeZzH5R5/8LZRo+pNWCsJF0XIMnMyZM
 0LRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798691212; x=1799296012;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XkPnCixHSO0kVJiK+m2W2gUUEDS7HaHPiITpXVUE4ys=;
 b=nhIyHyElpWoVHIGhAQBOz199rzZN9mBhNVGkXV+X0YZB8rQib+kL6D4qN6CbLvisZR
 MKSFoUpacl3vUITRbKWawECp2544UzAQ+5QYS7Fhc6ICHMJeqS6sEa6zMMXUv3HUWoGB
 mltSW6PC5rlgESydQYr25/LifLwur0ZAgnNW+d73qy0nxVJTwMKCXEQ+S3/3B87f8GxK
 lmLFotnp3a0qGB4nxIYcQPzXKgA+UxiqxSUximn7LUgwyzqJDx9UwPlAwLGOO36mOtye
 5WWVCm+DM6zxGQh7jNt352QW7OEFPWf8QJwQWsvloDpots/Gry1lB3gBtOr7gjaP2fl0
 J0Kg==
X-Gm-Message-State: AB4q+uEbhCpsnL705DmwLKXWJRMYlsqXF8TAZgMe2FsMM+YArbXRuNvi
 qeLRiJBPwQ4Fq/7PNxYn3xosp9GwrNiLRqACaQWGFU30Lr2UPu5phhd9
X-Gm-Gg: AZFdTZdIde/CnQq8z6OtWmfmPmRvXMNOXR1InvXgK1x53fevDWDTUcb4EGPJLWAtTOU
 19yAa1LAvypZoz8t4JYQ/Vgh0weAn/4g/dUAbs3mYxcEQUoWb1sp/XQxL0X7dio2Tqpg6JFbx4W
 xw0hZ1mZBEosDTcgwp5TI1khZ8hlmHMOmvKgvwxHCAsU59TKFcLMLgD03AEVt7P01MQdF0sbjgY
 QTsNOKrwyGlvf8Y+jrS8jx8P0yVOg7OZlLQW3lxTNEs3ga1rw+JC3rEKtHou1u/S/14xSawBGOC
 vS4fpFi26VeHp/4mNaZgC37Bri0lo9WM22PIDU8rqSxFcd5RkUlSy66s3ALm38Ysly35a3wLfHh
 0iq8wmfbJiSAH0OoJRdr+v2ZKFxAVatKP2JEoG9d1nItF3YJXzOWTAiPOUZTLgzh6TrHwmf57mF
 C46wZXSfcLYw8GwN6OsEYfeOlJlKLHQe5i/lN4/ypDVdhOTJixLnVnzWxaCz20oGvMmozkGBKqu
 VROAqkUQlcmObsiCfaSTf5N6ROtmKfRXMP7X/5zISbdOJfypNUquBqN6ioJtHVhVE5Xg1wYioHf
 XY/F7/xNofmVHmRPK0fdgD3kRGaKHsytFIHuUQZ+5CQQN3F18w==
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id
 5a478bee46e88-38c6400f907mr27346152eec.6.1798691211492; 
 Wed, 30 Dec 2026 20:26:51 -0800 (PST)
Received: from zizu.. ([2601:646:8985:9d0e:4bc0:f54d:1e61:4d6c])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3c3397f5sm52778722eec.6.2026.12.30.20.26.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:26:51 -0800 (PST)
From: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>
To: Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Akhil Goyal <gakhil@marvell.com>
Cc: dev@dpdk.org,
	stable@dpdk.org
Subject: [PATCH 1/2] test/ipsec: fix crash on security session creation
Date: Thu, 31 Dec 2026 04:25:47 +0000
Message-ID: <9ad7bbadfc2d0af8b806a8656f6bdd18fde40715.1798690858.git.s.thilakraj@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798690858.git.s.thilakraj@gmail.com>
References: <cover.1798690858.git.s.thilakraj@gmail.com>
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

Since the private mempool of security sessions was removed,
rte_security_session_create() calls the session_get_size callback of
the security context unconditionally. The dummy context of the IPsec
unit tests has none, so ipsec_autotest crashes in its first test with
an inline session, and the tests after it never run:

  $ DPDK_TEST=ipsec_autotest dpdk-test --no-huge --vdev crypto_null
  RTE>>ipsec_autotest
  Segmentation fault (core dumped)

  #0  0x0000000000000000 in ?? ()
  #1  rte_security_session_create ()
  #2  create_sa ()
  #3  test_ipsec_inline_crypto_inb_burst_null_null_wrapper ()

Add a session_get_size callback that returns 0: the dummy sessions
have no private data.

Fixes: 3f3fc3308bd0 ("security: remove private mempool usage")
Cc: stable@dpdk.org

Signed-off-by: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>
---
 .mailmap              | 1 +
 app/test/test_ipsec.c | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/.mailmap b/.mailmap
index a0096fb97a..224d4546ac 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1719,6 +1719,7 @@ Thiago Martins <thiagocmartinsc@gmail.com>
 Thibaut Collet <thibaut.collet@6wind.com>
 Thierry Herbelot <thierry.herbelot@6wind.com>
 Thierry Martin <thierry.martin.public@gmail.com>
+Thilak Raj Surendra Babu <s.thilakraj@gmail.com>
 Thinh Tran <thinhtr@linux.vnet.ibm.com>
 Thiyagarajan P <thiyagarajan.p@amd.com>
 Thomas F Herbert <therbert@redhat.com>
diff --git a/app/test/test_ipsec.c b/app/test/test_ipsec.c
index b5a430996d..b02602f517 100644
--- a/app/test/test_ipsec.c
+++ b/app/test/test_ipsec.c
@@ -178,8 +178,16 @@ dummy_sec_destroy(void *device, struct rte_security_session *sess)
 	return 0;
 }
 
+static unsigned int
+dummy_sec_get_size(void *device)
+{
+	RTE_SET_USED(device);
+	return 0;
+}
+
 static const struct rte_security_ops dummy_sec_ops = {
 	.session_create = dummy_sec_create,
+	.session_get_size = dummy_sec_get_size,
 	.session_destroy = dummy_sec_destroy,
 };
 
-- 
2.43.0

