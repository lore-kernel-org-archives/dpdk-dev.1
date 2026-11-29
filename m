Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E2E606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KJi9XKOV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C87C640E20;
	Sun, 29 Nov 2026 21:50:49 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 4674C40DDC
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:46 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so1612747a91.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985445;
 x=1796590245; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bcfJasf5q6KhjspH2uM2RYhtJRRXLxrebvR9f7q6nNc=;
 b=KJi9XKOV3zkBD+uDqqksI09ysx39ocEb60UWC6380ovDaOIsAYMLWH4VJp6gO2GMyw
 hdjRQeHokG4Qq4pJKiQ8CPKd33szFBaC+Haab3g2waBvO+XSdk0Tpvl3pC7EzucxU8zG
 uUU/rQj5FraCII1Lo9pM8+oX8KN4rEKQIXaeW51tfOu3eBORvWD6qu31YiESb+iKdjPQ
 uF3pBUX6Oa8nNT4M+K4qtDsdSnLkNi2RVMlwDHUHVWY8/jBR5aRa6U1jAi5245SNaeRQ
 skhbJKBPqGml6Fq32bq2r8HgBvk3DgrbUbuLJT/RispKgvrqB+dqkAmA6kMYg/JaGiEN
 M+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985445; x=1796590245;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bcfJasf5q6KhjspH2uM2RYhtJRRXLxrebvR9f7q6nNc=;
 b=VMB0GKwNRfnTcZH9h4glsJX0lsxQ7C3h7kNIoL1yOiTy/f8dux94hWC18HLUbFEKSo
 M82HqEUWM1iJOrQlqVrymD/e4s/VXv9bMkqHA8xGJ5E90+B38uOySG0bD0V5Uxf/Bhj2
 o8c780CD4i8vIKyPx3fCFbDhQGKw/Zl4gViuOKXY7GSzwRxhQpbdwzglVWBkvjywWGYB
 fzLEMsOHPt3rkiAxuxItc/DiZA+RKewIyqLVtRSRCjvAL1aH9si6hMb3+qW+rdEss+5j
 kglGGMiBp0TNMcQn9nA6CAA6oQfSPGmqS/+EOgj7RgbEyyQr8BhYUufqmx5cfZFVUvmP
 1hYg==
X-Gm-Message-State: APuU4Z9Da4C1HgBWhZOyV/uiXo2LkvTkViYoQXBpu2u3uUGSpAvh9ON5
 9AapCF8kLdTO2WqyGTEP7HoHyFH/EqYLOMTWnpoRhAQdQpEAlyTSEaZAitqxBRl4US4c2a9Ed8y
 Yb3Tc
X-Gm-Gg: AZFdTZcHAf7Ki6AFN5yX4JvSHQKWIid9xoAnvxfbhx69X1MBvv4bB5mecUqlz4HpdS3
 KkUqb8LE1py8mQiB4cR93d+qs0G6jhua5CuGNompVuAx675eNPxETF+PoEO8cbqk+IwcBY5q8lh
 vdpq9HyrW5z+MeXnwcvScIVZL7Rm2nqpxUoEtxsabyKVHDprSZXTruQCG3g79rrwCOG4gLAbbxM
 0cHymcHhTxpXlxa0Ev89V3fzt/93Rb3kfppPIPLotEbYa3JH/qaE8CnOKWH+RAD95Yt884Ch9Ro
 GPFUvmMiGHNH8u1ohlZyqzYSwG/u8jzLwYKVo6o6g8UHgUy2zW8TqVFxgJO6BPXzJTxtc9t+Cdj
 U6itwqI0nb6ldduTCFJja2N1tBON8rB6I8K1gxO7uARHorRLqnJj+w9DDEflob5jyLxI9kVMZDv
 rbxmNNmRyRo0PBH+QwYt2VwEZ+7dhXpQLiFSjtzSkyTMfkQNaBtt4vf0ePtKY2WIBKsrE9+T8B4
 bCiJCi4Ujnb4zEu2ynROE/38CiU+sbDH0tRCpiQ9VrSlwun1y/tnRZlzfCct4PAMp2hERZltABp
 02f6WWoOcx80Gyuc1qE5xK7H/f6vyQl3qWUpZma86WWIF3/rAyclf8wyd0PgXmPxbblM
X-Received: by 2002:a17:90b:3e81:b0:3ad:6090:a190 with SMTP id
 98e67ed59e1d1-3b41c9559f5mr29073231a91.41.1795985444712; 
 Sun, 29 Nov 2026 12:50:44 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:43 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ankur Dwivedi <adwivedi@marvell.com>, Anoob Joseph <anoobj@marvell.com>,
 Tejasree Kondoj <ktejasree@marvell.com>
Subject: [PATCH 23/45] crypto/cnxk: do not export internal Rx inject helpers
Date: Sun, 29 Nov 2026 12:49:08 -0800
Message-ID: <20261129205006.1440292-24-stephen@networkplumber.org>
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

The cn10k and cn20k Rx inject functions are installed through the
security capability ops inside the crypto driver. The cnxk net
driver drives Rx inject through the roc layer, not through these,
so they do not need to be exported.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/crypto/cnxk/cn10k_cryptodev_ops.c | 3 ---
 drivers/crypto/cnxk/cn10k_cryptodev_ops.h | 2 --
 drivers/crypto/cnxk/cn20k_cryptodev_ops.c | 3 ---
 drivers/crypto/cnxk/cn20k_cryptodev_ops.h | 2 --
 4 files changed, 10 deletions(-)

diff --git a/drivers/crypto/cnxk/cn10k_cryptodev_ops.c b/drivers/crypto/cnxk/cn10k_cryptodev_ops.c
index 365e3a8535..3ae784af95 100644
--- a/drivers/crypto/cnxk/cn10k_cryptodev_ops.c
+++ b/drivers/crypto/cnxk/cn10k_cryptodev_ops.c
@@ -1340,7 +1340,6 @@ cn10k_cpt_dequeue_burst(void *qptr, struct rte_crypto_op **ops, uint16_t nb_ops)
 }
 
 #if defined(RTE_ARCH_ARM64)
-RTE_EXPORT_INTERNAL_SYMBOL(cn10k_cryptodev_sec_inb_rx_inject)
 uint16_t __rte_hot
 cn10k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 				  struct rte_security_session **sess, uint16_t nb_pkts)
@@ -1484,7 +1483,6 @@ cn10k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 	return count + i;
 }
 #else
-RTE_EXPORT_INTERNAL_SYMBOL(cn10k_cryptodev_sec_inb_rx_inject)
 uint16_t __rte_hot
 cn10k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 				  struct rte_security_session **sess, uint16_t nb_pkts)
@@ -1981,7 +1979,6 @@ cn10k_sym_configure_raw_dp_ctx(struct rte_cryptodev *dev, uint16_t qp_id,
 	return 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(cn10k_cryptodev_sec_rx_inject_configure)
 int
 cn10k_cryptodev_sec_rx_inject_configure(void *device, uint16_t port_id, bool enable)
 {
diff --git a/drivers/crypto/cnxk/cn10k_cryptodev_ops.h b/drivers/crypto/cnxk/cn10k_cryptodev_ops.h
index be76c49a65..8fd5d2d7f5 100644
--- a/drivers/crypto/cnxk/cn10k_cryptodev_ops.h
+++ b/drivers/crypto/cnxk/cn10k_cryptodev_ops.h
@@ -25,12 +25,10 @@ extern struct rte_cryptodev_ops cn10k_cpt_ops;
 
 void cn10k_cpt_set_enqdeq_fns(struct rte_cryptodev *dev, struct cnxk_cpt_vf *vf);
 
-__rte_internal
 uint16_t __rte_hot cn10k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 						     struct rte_security_session **sess,
 						     uint16_t nb_pkts);
 
-__rte_internal
 int cn10k_cryptodev_sec_rx_inject_configure(void *device, uint16_t port_id, bool enable);
 
 __rte_internal
diff --git a/drivers/crypto/cnxk/cn20k_cryptodev_ops.c b/drivers/crypto/cnxk/cn20k_cryptodev_ops.c
index c654dbf88d..f99ffaff54 100644
--- a/drivers/crypto/cnxk/cn20k_cryptodev_ops.c
+++ b/drivers/crypto/cnxk/cn20k_cryptodev_ops.c
@@ -1509,7 +1509,6 @@ cn20k_sym_configure_raw_dp_ctx(struct rte_cryptodev *dev, uint16_t qp_id,
 }
 
 #if defined(RTE_ARCH_ARM64)
-RTE_EXPORT_INTERNAL_SYMBOL(cn20k_cryptodev_sec_inb_rx_inject)
 uint16_t __rte_hot
 cn20k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 				  struct rte_security_session **sess, uint16_t nb_pkts)
@@ -1653,7 +1652,6 @@ cn20k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 	return count + i;
 }
 #else
-RTE_EXPORT_INTERNAL_SYMBOL(cn20k_cryptodev_sec_inb_rx_inject)
 uint16_t __rte_hot
 cn20k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 				  struct rte_security_session **sess, uint16_t nb_pkts)
@@ -1666,7 +1664,6 @@ cn20k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 }
 #endif
 
-RTE_EXPORT_INTERNAL_SYMBOL(cn20k_cryptodev_sec_rx_inject_configure)
 int
 cn20k_cryptodev_sec_rx_inject_configure(void *device, uint16_t port_id, bool enable)
 {
diff --git a/drivers/crypto/cnxk/cn20k_cryptodev_ops.h b/drivers/crypto/cnxk/cn20k_cryptodev_ops.h
index ffcdb5a96b..028a47db69 100644
--- a/drivers/crypto/cnxk/cn20k_cryptodev_ops.h
+++ b/drivers/crypto/cnxk/cn20k_cryptodev_ops.h
@@ -26,12 +26,10 @@ extern struct rte_cryptodev_ops cn20k_cpt_ops;
 
 void cn20k_cpt_set_enqdeq_fns(struct rte_cryptodev *dev);
 
-__rte_internal
 uint16_t __rte_hot cn20k_cryptodev_sec_inb_rx_inject(void *dev, struct rte_mbuf **pkts,
 						     struct rte_security_session **sess,
 						     uint16_t nb_pkts);
 
-__rte_internal
 int cn20k_cryptodev_sec_rx_inject_configure(void *device, uint16_t port_id, bool enable);
 
 __rte_internal
-- 
2.53.0

