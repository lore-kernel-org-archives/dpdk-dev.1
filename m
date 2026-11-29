Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B905606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZD9px0/o
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8EC9E410F6;
	Sun, 29 Nov 2026 21:51:16 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 2162D410E6
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:13 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b413997581so6811118a91.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985471;
 x=1796590271; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7foiWXxKmGQ+H4GGLI0x4ZGhiw2hPISRxKywW96zWMc=;
 b=ZD9px0/ofss+tN5WoLaZDuw9MOhLlI+IPC1YrKk2vvret8qs4KSmC74kfqHaoD17aY
 MxQX/qi1h4MOKfdxjvWU1zL0blDqRduE8EljiwbB5hx618WZ74SCBZEkHYshtiaLXS9c
 FtSltF7BoTd4IFpO4zO9V5eOnik3UUNwUZEESPh8cxjxyTZ/wRoV2zv6Xw6jU0BpUUth
 cZBF3Kt7AR/riLlaomnT3xltSCZLCQLQSK8SnRUJWrtTgrdwdfWG6SeVCekZgDbPQ32p
 qhaKSy6LHt96K/ZOabVbsry7EYCP2dkNWhTre7pTbd2jR8A/rP3eh6XGfvAJGJ6IbX+G
 mbJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985471; x=1796590271;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7foiWXxKmGQ+H4GGLI0x4ZGhiw2hPISRxKywW96zWMc=;
 b=PxWjiZrRNpjO8BzZ50WhBvwOf5Lm3ZtOHlNEbiDG2pHTclQ+NBPA3mse1Vc5yhLOL7
 mtGvU3GPPWqAgF6pFXBqgsV0f/Tzej2L/dfZdOIA1GXKCQKBD5nzecPFT92jFC/RYgMh
 vySyFrVi1egdYjjaCCi8tZ/xakoba7sdQaPvhA5sHO77aSuvWy+tqdh7jyjboGRs2Szh
 Zj/NZg/dVj0nDeLftrIkck/yWONaCng9WILHZK85LT8Yfh0jR5dYOHNMWffjDaQs+WxZ
 hUtuDQqxs6g5VmLZW+bNGXuJxWirwvdPGRF6JRGx5M3GhIfEkQ/83fS2EvqVk+SZpQxZ
 NICQ==
X-Gm-Message-State: APuU4Z9k7LK04OkRel8dFd4ym3Xw9vERGm526YCsjb369rLKTUmRdKX5
 aHokLbGUgJ05vEQ7fLV01HYGM9qCGe4pQDu45HXwUGrCpF9rLoUKsSFLuIWyZONREmIZnD9DXxw
 3ilxP
X-Gm-Gg: AZFdTZcuzx7EcyRBJydvNW+++uQMyzmg3ieaS+lk2sEdhRaEHTa9kox/7mwF7cQU1EZ
 ga9+0+jwhRIy0FvcBciXRHtdhlvRxakzRDgJlAlkh+EQU6Aehn7uB56u0brA1wRT3KZDDDvvv8L
 MrUxjYzcWqDTanNphjbaiUhvuCqJ5a48voApYnSZLvkm4oshzXLbRo5DSMiY5cLsVobW+gWxhwo
 pdH08wWLQ9n9H6ZuArVOA19x4W385SQnBUhDEE1oq7symMZbFkMom6RrXy6bHLWjXb+m9DJPDGP
 lVSCu6FbwHPtA/YR+ERyEDPcXjGbt9yMNMjFSF7RJbajm5In6GSOVagjq8W2cfF//yIdkbantFl
 VAfYMXfGihyKzi3N3i3Q4JYUnRvBpYBNfSF4vSP4YN6ZMo95912MolpvuyKMj+8jypwsnuqGhUZ
 J+ei4fMljNtMdmkA/4uvNEadKG8znJ8iSnStmEehkT3Wc3wyxsDKGw8PtQrwHX+SyBFx/yNCeMp
 3VFVR0gWWRwinz0aYmQje80vWzhLCNE1vxLeSONnBJKMivssbVp3wPTPEgG2aSZTXq+Prsll8vJ
 NMgaH7VDSIIg0lG0CVMqXyB7kRLOc3eu4CbV0Dsfr1exBrW7ug85O+fr8sb+o71wpG6D
X-Received: by 2002:a17:90b:2e4b:b0:3b4:e3e:647 with SMTP id
 98e67ed59e1d1-3b41c55f771mr31553347a91.0.1795985471554; 
 Sun, 29 Nov 2026 12:51:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.51.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:51:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jie Liu <liujie5@linkdatatechnology.com>
Subject: [PATCH 43/45] common/sxe2: make memory event callback static
Date: Sun, 29 Nov 2026 12:49:28 -0800
Message-ID: <20261129205006.1440292-44-stephen@networkplumber.org>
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

sxe2_common_mem_event_cb() is only registered and used inside
sxe2_common.c.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/sxe2/sxe2_common.c | 2 +-
 drivers/common/sxe2/sxe2_common.h | 4 ----
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/common/sxe2/sxe2_common.c b/drivers/common/sxe2/sxe2_common.c
index 6670f3d814..3ad26c026c 100644
--- a/drivers/common/sxe2/sxe2_common.c
+++ b/drivers/common/sxe2/sxe2_common.c
@@ -246,7 +246,7 @@ static int32_t sxe2_dma_mem_map(struct sxe2_common_device *cdev,
 	return ret;
 }
 
-void
+static void
 sxe2_common_mem_event_cb(enum rte_mem_event type,
 		const void *addr, size_t size, void *arg __rte_unused)
 {
diff --git a/drivers/common/sxe2/sxe2_common.h b/drivers/common/sxe2/sxe2_common.h
index 3d97470e7d..135b386ed4 100644
--- a/drivers/common/sxe2/sxe2_common.h
+++ b/drivers/common/sxe2/sxe2_common.h
@@ -68,10 +68,6 @@ struct sxe2_class_driver {
 	uint32_t intr_rmv;
 };
 
-void
-sxe2_common_mem_event_cb(enum rte_mem_event type,
-		const void *addr, size_t size, void *arg __rte_unused);
-
 __rte_internal
 void
 sxe2_class_driver_register(struct sxe2_class_driver *driver);
-- 
2.53.0

