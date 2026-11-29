Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5363F606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o10DLJH2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BA60A40678;
	Sun, 29 Nov 2026 21:50:20 +0100 (CET)
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com
 [209.85.215.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 629314068E
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:17 +0100 (CET)
Received: by mail-pg1-f182.google.com with SMTP id
 41be03b00d2f7-cdb2893531bso5126733a12.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985416;
 x=1796590216; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t8Kbx8nZDuy0TGQdsMJeZrWiSbId/c01b9DMWLNw8NM=;
 b=o10DLJH2aFZHVnuyTJEAGxQuaEadlYW6p+yo0zWpBZEfUXUwhJhUU75r41YZTo+E8x
 wo9/E9EQz45A/T8VtBLS4Cepzwh44SSogeZcS72Lhfqd6HRaxW353q8AEoiSfHZiseIv
 4AtSfBQM0XYB1XNI0wh/LHBkFxb9NktOjHARraF0uaQ/X2WJz3UO9NvjNgDi8QhlAA1Z
 xMwCUuFvZCm6h37o3tt4eOtXStGvM0iZ2UmXQqMqx5ohQcqMLRMI7ylOGjpvkbefBIkd
 bGz6pVcGSc/BIcvaUgXgujnSHvgnRSrmjMunelZncCK4QKttNH2rZubG8nv/P2syGJ2L
 yHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985416; x=1796590216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t8Kbx8nZDuy0TGQdsMJeZrWiSbId/c01b9DMWLNw8NM=;
 b=vfeWTlcx6RlX+eU+iLB9jorKIM3IIyMcvO1m7EXA7YXs8TCMUgbq/dvfBCkNDCueB+
 M/9LCo+nomnS7nrWxR40Vt/QvxU7LIzC7QEEeYK3Vx7va11whLByQDlGamRW5rNTiRIb
 9m9KLiW35PhzJgj1m6pLWcJ3pnYKQQA4JzDEK7fLsrqnMAko0FGLivX9MzekV7MCWTap
 Pos+wuVh0SNTTfn5avhg/mKFtq4Rxqx7P4bX2CL8PqWA35IrPIEPAXClZjvyoepm6+W2
 kK/CSrXzVJ5m4B+ZFblIHZFowzZk8OYI2b8J4azFkU6zCJ/Bj8vUR8gMwvB1WEeOO1IR
 5QNA==
X-Gm-Message-State: APuU4Z9bQpvzwIB8YMzVGs/+oN+LgbJZGqBMTo1fgIZoeCzbLgk7Yn9v
 X/fOTeS+k/uvSI4mifUyxwWH70Ou6kOyLmIzH0LyRWwe/JaA8DMT9xf+Jmbfr86HzbbA9J4JArZ
 94I4VXj4=
X-Gm-Gg: AZFdTZecmBAISheOxVKr4cxCHqAk9k8AdSNmNQMfJR2A8s4h1ZVwm4/T2DS4j6oxAhu
 CHRCelylFYw3Lziauu+Qr/v7Xi9pCC/wpqkx6xguZVtLyWx7iBzT8PybJvljKgG2GQ6sNVCkGTW
 vZJW9hgaxu4X0m9JSGUejDVrFuCrIVUxoIRa39cvCMX9jKFzFo/RQ9d9+tyhZNZSDjUrAldXNaS
 kbtpFba5RmNCRzUnBq3M3l9/NEtyCKBirNmSrzIUiCC7wri17NiL6VrwaQ723gLfOOxcRzLN6yo
 7ytSny/+5TgP30YYl11L7zt9mamtUK3Jmf/DgnzAWjDBQyyHBTmpHjHQJcZFQ7InbbHFwlZ442x
 v3o7sTqEV9VnhsfkQLlrAMOQ2vKnzL0CV0hGou6jHL0SAQFJxcmmgs2ZKB0lXSB4QQQHI6QM27s
 da78ClZAHGbVqtPV03X/7B0Ndy1FbtUvOBLXANukjGrdZCyBsHfiERovgFztfgMEDE25mq6NdJ9
 n9kCZVsSlvhSZuMDqogcFK32JgpZY/NTNK49tvBpMzHFvxWDorNqt2s8roM+9pnDlPzNs9+Fuvy
 pr8TeWMR2Jpq2u2ay548Jjg/Qr02O2NYXZVlWEl5uB9jjG/LfSlWq9+iWSg8Osi8S9rr
X-Received: by 2002:a17:90b:2c87:b0:3ab:f2a9:cacd with SMTP id
 98e67ed59e1d1-3b41c94df73mr32637308a91.49.1795985415816; 
 Sun, 29 Nov 2026 12:50:15 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:15 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Akhil Goyal <gakhil@marvell.com>, Fan Zhang <fanzhang.oss@gmail.com>
Subject: [PATCH 05/45] cryptodev: do not export internal device name helper
Date: Sun, 29 Nov 2026 12:48:50 -0800
Message-ID: <20261129205006.1440292-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_cryptodev_pmd_create_dev_name() has no caller. Drivers build
their device names directly, so the helper does not need to be
exported as internal.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/cryptodev/cryptodev_pmd.h | 1 -
 lib/cryptodev/rte_cryptodev.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/lib/cryptodev/cryptodev_pmd.h b/lib/cryptodev/cryptodev_pmd.h
index 929c6defe9..f1512f36c9 100644
--- a/lib/cryptodev/cryptodev_pmd.h
+++ b/lib/cryptodev/cryptodev_pmd.h
@@ -634,7 +634,6 @@ void rte_cryptodev_pmd_callback_process(struct rte_cryptodev *dev,
  * @internal
  * Create unique device name
  */
-__rte_internal
 int
 rte_cryptodev_pmd_create_dev_name(char *name, const char *dev_name_prefix);
 
diff --git a/lib/cryptodev/rte_cryptodev.c b/lib/cryptodev/rte_cryptodev.c
index 829a5d0846..97121eaf37 100644
--- a/lib/cryptodev/rte_cryptodev.c
+++ b/lib/cryptodev/rte_cryptodev.c
@@ -2886,7 +2886,6 @@ rte_crypto_op_pool_create(const char *name, enum rte_crypto_op_type type,
 	return mp;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_cryptodev_pmd_create_dev_name)
 int
 rte_cryptodev_pmd_create_dev_name(char *name, const char *dev_name_prefix)
 {
-- 
2.53.0

