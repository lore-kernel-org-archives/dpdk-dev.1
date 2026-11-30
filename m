Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34C5606A332
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mchz9e98
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B301340E16;
	Mon, 30 Nov 2026 22:52:40 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 6418340655
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:24 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso5736268b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075543;
 x=1796680343; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U81RaDZ2mmIYJtK6Q35IioGAoBWtnxxZDIkxRJl7JS4=;
 b=mchz9e98XEEc3Vn/YxF6xijgvEib4zB1obRcqLJg1rO5KSerycphLNrR0V2Vfwkcbp
 guKFqsPjNMUepznbQqj6DcBQwm8TygoBEGyQ9dA5PHACdWkyPGvPlBhpFvtt5sLezToP
 Ymdli8PnDOGhWg8+AdnaeiqNkJ1c+HjySocRg2RZiom2ibwzWQgxoLhWJDvfFtygetdQ
 CBQzWPn1cNRUCD6kLgpTc/1k4hK7+q7K22DkwbCLJ1m0M1iUncJJsBxKEYZFfu5O8SO0
 2b7xuEZJskbqpx/btluj2gO46DVaWv4X2oQa2yy/nZvPAPsjF261c8SmS65eOA6jUhAw
 DYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075543; x=1796680343;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U81RaDZ2mmIYJtK6Q35IioGAoBWtnxxZDIkxRJl7JS4=;
 b=lsfvjnxgrgI7oABOPcrWG6UV2lPCJ+B8DgdfIX3Zn0aYRTLBr/egVFK6IQ1KsKQFfk
 JgmQclPKnkGhfMrRutolz2AEEGra9/1AIfLhChtiMoqeQWDkTQ4hM19m23Ff+7m+jlll
 odMLbx7LQzkOInvb3pop0nj3Q//yGyPTVzo/bAvCB0JyY0GWcc+4T9/WR8YwJBs5J2VM
 D9G5Go2BANKPKj6VIQjvAlUvXaW3Nux9gmuQmUPGWhNnADsodkZVQng+fAuPZWX6NGpN
 RBJT7LSsJbt0sJK6Wf+3i3yiNQlW60vZpl6K7WuEoy5REK+WpzF4Vn5CHNlDtVH2aE2r
 5Owg==
X-Gm-Message-State: APuU4Z/aXSOxbJRL2CjH8lnAyRElud0ILY6HLYtYZKqiJx6dvI+fYloj
 3qpkIiMmWfVQXngv6qJ3MW/SBrYwsgDECYoeAVzwh9+YO4a6sU7w4/VIrFc7RV/qOwjH/yxh5Y0
 APdtqSM8=
X-Gm-Gg: AZFdTZcfpZXxmYaPrVB4Ir8fT/RYqTqgRJmf/8G6wsGCl3Q2Ryin6yMAIHDUAbYi9xG
 10BKFszCfKjGrRW+IQ7lBqs9czh+djCKUu60XfQmGigKF9YVA1XFK7em5huIXAwmT9zY3qxHHF0
 SsAWza2k8FqYu8ZvJgpoDmBGXLUHoEGkQSIWHmRIT3Q1ld2bGBL83HnRW6w0iQcM6YVWHVkidtn
 k56d09Pt3xLbDBQ6tkowaSfWJLQV8B710bXELq7+Ltegzv3llPFNvzKAoSU/6AX+CWcT0aE5aVu
 r4xJAHZ2kI4HEE2qLtwktH1HMGR1Zn/kty2TztsaeKCZtkHT4HQNEooW1aXgymV8XjYaAhYqXft
 MNPm8EF3+VAENrmwqOh6tQEz4+9BAgjQ+gKmokXL9im2npYwQT2rKbgNl6mUZYOqzm4cZRWFXIy
 04wLQKD/RuBP8FkLKlM9HkcO6+c7t9igpeFYgONM+m5QXXTcn0IcAxRP8m+rkfwtaHgovD52oYj
 kss+YkF0oBlKJpi1ZfSROitFtgrWsasuR+gENf9HyiLWGbbWL3FLLNvSoUkrptianOyFhG50QGg
 zD6T68woTH7wtm5ur1kuMHqGx9bInRdjKX7j3165xwzJWwILppjjoNMHujQro5q3putJPJmgOIX
 nRmJ3Xn84w8md3w==
X-Received: by 2002:a05:6a20:1605:b0:3de:71c4:a22b with SMTP id
 adf61e73a8af0-4014a07121fmr25715436637.1.1796075542841; 
 Mon, 30 Nov 2026 13:52:22 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 26/38] net/dpaa2: check port state before changing TM
 hierarchy
Date: Mon, 30 Nov 2026 13:49:32 -0800
Message-ID: <20261130215203.886245-27-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

dpaa2_node_add() and dpaa2_node_delete() had the "port is already
started" check stubbed out as "if (0)", one of them with an
"XXX: update it" comment. The error message and the
RTE_TM_ERROR_TYPE_UNSPECIFIED argument were already in place, so
only the condition was missing.

Use dev->data->dev_started, which is what other drivers test in
their traffic manager callbacks. The hierarchy is pushed to the
hardware by dpaa2_hierarchy_commit(), so building or removing
nodes while the port is running was never going to take effect.

Also removes the last two "if (0)" blocks outside base code, which
clang reports as unreachable code with
-Wunreachable-code-aggressive.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/dpaa2/dpaa2_tm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_tm.c b/drivers/net/dpaa2/dpaa2_tm.c
index 3057f4d031..70c5ee66f0 100644
--- a/drivers/net/dpaa2/dpaa2_tm.c
+++ b/drivers/net/dpaa2/dpaa2_tm.c
@@ -445,7 +445,7 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 	struct dpaa2_tm_node *node, *parent = NULL;
 	int ret;
 
-	if (0/* If device is started*/)
+	if (dev->data->dev_started)
 		return -rte_tm_error_set(error, EPERM,
 					 RTE_TM_ERROR_TYPE_UNSPECIFIED,
 					 NULL, "Port is already started\n");
@@ -537,12 +537,10 @@ dpaa2_node_delete(struct rte_eth_dev *dev, uint32_t node_id,
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct dpaa2_tm_node *node;
 
-	/* XXX: update it */
-	if (0) {
+	if (dev->data->dev_started)
 		return -rte_tm_error_set(error, EPERM,
 					 RTE_TM_ERROR_TYPE_UNSPECIFIED,
 					 NULL, "Port is already started\n");
-	}
 
 	node = dpaa2_node_from_id(priv, node_id);
 	if (!node)
-- 
2.53.0

