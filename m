Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E870606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pODg+3X1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BA30940ED2;
	Sun, 29 Nov 2026 21:51:03 +0100 (CET)
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com
 [209.85.215.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 3047540A6B
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:00 +0100 (CET)
Received: by mail-pg1-f182.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso3944782a12.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985458;
 x=1796590258; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9YDr1nBf4Pcu4VE0jpWuS7WP7n4q2x682FUy4CsHuaQ=;
 b=pODg+3X1V+VwP1LiDTeMerEC+30WyOom/bU2HuE/IjTaHvJmR0Sqd/WoZQP8OopYAi
 fE594PjDyPTADs4zftCz+kjR0gts8r1JT8dt3AfJyniQCLVc73vPZeLGdGuk2TwdL9+1
 7ukEs5cJ1tzCemOyU0KcghRNy28P6gWqEWbdOEAY9QTu+l9DKeoOhQoaz9aIFsAla32F
 HgY2iNECvxGx6t8IHKkypxQeKllSPozbohOxRNbnPrT3Q611FEfoYunSiQsWy/aChAZe
 6JHH5/trI0ayCsQJYdb6Z4wfYSI+DN8XqaXLhys4LUFy6P3iAHN1OUmAtSWr/vMgbBbx
 NxkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985458; x=1796590258;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9YDr1nBf4Pcu4VE0jpWuS7WP7n4q2x682FUy4CsHuaQ=;
 b=Wgwgh1lAMtnFvBSwggK4/NGOv6afK46AMC0QJgrmx3URviWNnB+C2XATFsQl2dN60i
 8yUyyKxdRcJTgyInLgxL3zxd4M/SNac+oitUBQ7kEoU7iqDsXZ+tK6iUXXc31gvWuLY9
 yw3b12gpXRzywHIejZuwVO79XoZWGOBCKAFDuBq/YNVJQxkfBVNRL3X6m0fAFy3FDdgD
 E8NmTRTIBxNpG1KHvTB0liCJu5Woh4GkhyqRcKUcJaaNCVINqlK6rJVBQBNZcC0oqa9f
 oCpfnHcPLLwqIoS+t1dDrt05LOPOiVJI/7jXFSxBiPDoh7vZEC/odNW070RiQxF4SN5e
 hhlQ==
X-Gm-Message-State: APuU4Z9+abc5nr09UTRwfhKvAHL2TwlueU1MOm7yWHx2SHs+wpaoHr2F
 DGBwfgXsE4SD2Kd90aalciKbjdKhKXjpLZvCHlNk5xFDEDQqM6+2RcBS5rKZKj8Y+KeBN7PwJAZ
 0y+SykMo=
X-Gm-Gg: AZFdTZc8Izztl/eOVyjnhKVL6Why6J9nFxOSEcCGxk/yCf7Corp8KUBFWwXGqWWtyLl
 OJJlR3sPDOKqqIbIqUZPjQMwROT0ra432pRhAJimW7y1UOhZbHqRORq2Pf0fZ0czuq2TBggwDC+
 esVwJnwVnyHSiNv/BVXR5usEulOQTsNKK+sIqcpqTy/dpVApetyxsCS1Bj5BnlZAJdLKi5xCfo6
 rvBcl24shCdSMzDeMLQX4589fUHH9atSVlNHhioux9qh/LOooSjEtKFrrf0tNzS9/2Oas0ViTPe
 YG9AJLiZbhVTk5xwWT8+XI9ZIPfFX1MZRCz6qyiZJ+YbdvwWPzx//xP/RIg8u0Cj9mia/1wRzty
 Ca0o04V9ogUWIgoMuqxPzfW/DWiTs2dePIKzC86wYQWI/WYaCkM72VSNeVlXj6XKWMdjGqnE2oW
 ZDEJJ1r+kJjKCrokO0tdDaUnBqSsw6iNjOq5NFtXsAsWKQ3l9hXmufPQ704tPteqkSqaRbfL7xz
 LA19FAPG3wTapyaF8q6t5K3jXEhrh5Yr2PDVRMBozb/jgCLnJE/IrcbzUknLE5HmnbIkxjgnGb7
 AiLVDrfbkVdTK5p2KDm6AbqUm0p582lPl+X8EIGk8CXo3hlHaWekcr5vt4lpHSu2ijsy
X-Received: by 2002:a17:90b:3e81:b0:3b4:7ef:e265 with SMTP id
 98e67ed59e1d1-3b41c979c74mr27277176a91.57.1795985458566; 
 Sun, 29 Nov 2026 12:50:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Akhil Goyal <gakhil@marvell.com>, Fan Zhang <fanzhang.oss@gmail.com>
Subject: [PATCH 33/45] cryptodev: remove unused device name helper
Date: Sun, 29 Nov 2026 12:49:18 -0800
Message-ID: <20261129205006.1440292-34-stephen@networkplumber.org>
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
their device names directly.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/cryptodev/cryptodev_pmd.h |  2 --
 lib/cryptodev/rte_cryptodev.c | 24 ------------------------
 2 files changed, 26 deletions(-)

diff --git a/lib/cryptodev/cryptodev_pmd.h b/lib/cryptodev/cryptodev_pmd.h
index f1512f36c9..daecf66b3a 100644
--- a/lib/cryptodev/cryptodev_pmd.h
+++ b/lib/cryptodev/cryptodev_pmd.h
@@ -634,8 +634,6 @@ void rte_cryptodev_pmd_callback_process(struct rte_cryptodev *dev,
  * @internal
  * Create unique device name
  */
-int
-rte_cryptodev_pmd_create_dev_name(char *name, const char *dev_name_prefix);
 
 /**
  * @internal
diff --git a/lib/cryptodev/rte_cryptodev.c b/lib/cryptodev/rte_cryptodev.c
index 97121eaf37..4c8367d946 100644
--- a/lib/cryptodev/rte_cryptodev.c
+++ b/lib/cryptodev/rte_cryptodev.c
@@ -2886,30 +2886,6 @@ rte_crypto_op_pool_create(const char *name, enum rte_crypto_op_type type,
 	return mp;
 }
 
-int
-rte_cryptodev_pmd_create_dev_name(char *name, const char *dev_name_prefix)
-{
-	struct rte_cryptodev *dev = NULL;
-	uint32_t i = 0;
-
-	if (name == NULL)
-		return -EINVAL;
-
-	for (i = 0; i < RTE_CRYPTO_MAX_DEVS; i++) {
-		int ret = snprintf(name, RTE_CRYPTODEV_NAME_MAX_LEN,
-				"%s_%u", dev_name_prefix, i);
-
-		if (ret < 0)
-			return ret;
-
-		dev = rte_cryptodev_pmd_get_named_dev(name);
-		if (!dev)
-			return 0;
-	}
-
-	return -1;
-}
-
 TAILQ_HEAD(cryptodev_driver_list, cryptodev_driver);
 
 static struct cryptodev_driver_list cryptodev_driver_list =
-- 
2.53.0

