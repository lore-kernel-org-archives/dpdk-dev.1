Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1998C606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sV3h2MXW
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D6E29401E7;
	Tue, 29 Dec 2026 00:17:42 +0100 (CET)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by mails.dpdk.org (Postfix) with ESMTPS id E84C4401D7
 for <dev@dpdk.org>; Tue, 29 Dec 2026 00:17:39 +0100 (CET)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f7c08fa3bdso15974265ad.0
 for <dev@dpdk.org>; Mon, 28 Dec 2026 15:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798499858;
 x=1799104658; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iGvbl5nLEyB3HGfkMRZfZMeuHnbon8inLC0luesL82g=;
 b=sV3h2MXWUqySMxfuZOd5Awi1viFEPSOxjlX+2dspGlr9LbDeCGJC9jYpkqFc8Zv4xi
 JG6l5fEuQm4bwVX4JUAQk3mqb6ZLDLLpQ+RnqwsxA5S8jGbgfMUTj9lmWassp0bYQG3q
 4PmX1vtSPcWc/xlz/g6wbUAN3oXSiaprgjJVpDQssBrxSzVZeSYQJXqoVeu7tey8GWcm
 mFlf2DVFJPMvNb7p4Jv31ho9PeOIHhpixQDGS/FXF6A/SgLNVbmL9zMBu6Xp6JjkGeEk
 5fhmRoc5iqZSfAmhCphuer5zQENo/MctFn1uEVN4lrp9kXXe2oQ4QxpXN3LM9mkCl+ml
 W3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798499858; x=1799104658;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iGvbl5nLEyB3HGfkMRZfZMeuHnbon8inLC0luesL82g=;
 b=TMxvGAoeYs5ZAWxXzwtD2CF5Y8SntslfXMM5SAKH2oMSz0mT1W5/kcJgEgyN3tJOuU
 BFHUENzMFRogA5ZkiRkd2IzRqKMvVmjiNVFowjpMcZYWaUhK1kR0lVyJCyU5HnH/nC5u
 pEOqSDacBn/PI9LysyLiZ2N2D8cpNb2hSeW/5LZgXeXKnyeNUfjO2byn5QQyVulYjaVr
 Oud0e54jjHhIJ64rKRtfcS/8z1xutTRB0xgtsG/oQuUtdhOlkw8UWUMD06Cmht/M2ZDq
 X+58wXGTGatVrkszeHyky/9gocK2XE5NAcsY1UmT6nVwExjKO2TSK/jlJyDyQO57V6K1
 0ANg==
X-Gm-Message-State: AB4q+uHrWqvWP8rn1gO5g8FgBp38N0Z/PaqHRusNkL1h2bNjhHJEVMTz
 z70R7O/VQ/HoYlcLUWzJuBeIgE2QSDYA74zrAdGyR6L/9EGV1KTehqX1JxeIzcBsOJ5Ci/KO6Ym
 r0ZZMHu0=
X-Gm-Gg: AZFdTZeM78m7S3m5NSd2K4T/TELNroYaH6IBbD2+cQzBaavww2MO8Rakdqf+jv5bfNV
 qwacP0+9qbczZwwlxOIX/VJW0W2U94G9R2V/Tb6wwKZXnvnVSi0RXnZ7KSmbGyLt4XmfRYbepQV
 hoR+hf+9Dk8IsW9Tv1OwV+OHFOEm0ROOYOLNzYnAS5ewIqm0TrHOxiZ60S1JLiAMGpXVf30Kt2y
 r9qwNgvVKGWIqZsWTZk8mxv2/ESAVxoFclRQC0t6TvwBMLmCpJdb4By7KRwgS2rCYQ42WjhWZt0
 rMfArUJMFcYI+wfjRVuMlbH9nc0fwjOg2qc0V2arXZL8KbneZF29SZaVVRxPwK/sbY26rQVsd6L
 XslmPfFg8Byk3BXM9HO04JLVss5vS/LhoijCGEPY22Yu/LNfKrz6uQStVPmu1wTKEfUylvqQgGw
 VbXWuyEoMYpyJzxwn2RX186bL868b2uEX0yE+YHFLJ+eyWf2exeJ7hNuINvQ3gQUQcSKko9vkgI
 DuP1EtSWxpi8NKJMfyT2+TO7HuLAu9GBX2/Xbeik8vJGTxIneFvyJSS2BtKVp51oV10GuxSn4J+
 RbWGNlLZfMdKZzL69wLzoYGq+i81OvbE+MJEFpFjCO2/PRzC9GYPIhoU/1Xe90vZ4zkLM3JD8qT
 VBqpQNd+jfpFo+g==
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id
 d9443c01a7336-2f772372536mr213489995ad.53.1798499858386; 
 Mon, 28 Dec 2026 15:17:38 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f83ecbd24fsm13590635ad.26.2026.12.28.15.17.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:17:38 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Chaoyong He <chaoyong.he@corigine.com>,
 =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@corigine.com>
Subject: [PATCH 2/2] net/nfp: fix out of range port id in flow action
Date: Mon, 28 Dec 2026 15:16:19 -0800
Message-ID: <20261228231733.1506248-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228231733.1506248-1-stephen@networkplumber.org>
References: <20261228231733.1506248-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The id of a PORT_ID flow action is 32 bit wide while a DPDK port id is
16 bit. nfp_flow_action_check_port() passes it to
rte_eth_dev_is_valid_port(), which takes a uint16_t, so an id of
0x10000 is narrowed to 0 and accepted as port 0.

The action is then compiled by nfp_flow_action_output(), which uses the
id unnarrowed to index rte_eth_devices[] and reads dev_private from
whatever that lands on.

Check the range before narrowing. REPRESENTED_PORT carries a uint16_t
and is unaffected.

Fixes: 4d946034bf9c ("net/nfp: support basic flow actions")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfp/flower/nfp_flower_flow.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/nfp/flower/nfp_flower_flow.c b/drivers/net/nfp/flower/nfp_flower_flow.c
index fa353b9eb0..ad9ad3c7a7 100644
--- a/drivers/net/nfp/flower/nfp_flower_flow.c
+++ b/drivers/net/nfp/flower/nfp_flower_flow.c
@@ -1304,6 +1304,14 @@ struct nfp_action_calculate_param {
 typedef int (*nfp_flow_key_check_action_fn)(struct nfp_action_calculate_param *param);
 typedef void (*nfp_flow_key_calculate_action_fn)(struct nfp_action_calculate_param *param);
 
+/*
+ * The id of a PORT_ID action is 32 bit wide while a DPDK port id is not,
+ * so the range has to be checked before it is narrowed. Otherwise an id
+ * such as 0x10000 is taken for port 0 here and used unnarrowed to index
+ * rte_eth_devices[] in nfp_flow_action_output().
+ *
+ * REPRESENTED_PORT carries a uint16_t and needs no range check.
+ */
 static int
 nfp_flow_action_check_port(struct nfp_action_calculate_param *param)
 {
@@ -1324,7 +1332,8 @@ nfp_flow_action_check_port(struct nfp_action_calculate_param *param)
 		port_id = action_port_id->id;
 	}
 
-	if (rte_eth_dev_is_valid_port(port_id) == 0)
+	if (port_id >= RTE_MAX_ETHPORTS ||
+			rte_eth_dev_is_valid_port(port_id) == 0)
 		return -ERANGE;
 
 	return 0;
-- 
2.53.0

