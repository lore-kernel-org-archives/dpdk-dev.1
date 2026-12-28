Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5C0606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dZGZH8dE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id AD13F401DC;
	Tue, 29 Dec 2026 00:17:41 +0100 (CET)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by mails.dpdk.org (Postfix) with ESMTPS id 2A9C24014C
 for <dev@dpdk.org>; Tue, 29 Dec 2026 00:17:39 +0100 (CET)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f7c08fa3bdso15974215ad.0
 for <dev@dpdk.org>; Mon, 28 Dec 2026 15:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798499857;
 x=1799104657; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vvUbAUXWUiw6bbD5vr9X6ayFGlqRuNymbIu//Nl9BxA=;
 b=dZGZH8dEGDOi8OaoR96ozDNOOPpy6jT3Lw58wZREsGMoNMMyCcL/TJrWIuaAjC8ba6
 t2Nu7WL7KVcIBorjBDa3okai8ZnFl/jp0TBDey4AuzQDM6JLO6CPmdQz0pQdZm/3A06W
 AmmTVhaoGlmXfjhSfiRFH25/KJjOegRaJ6vcw10x6uJH4cnze/eb7De08zaRFDGFnQNL
 aJpwnd24N5APqsR7858YincpY8I4eEJ8rhk0IPywBfxy7u9PlZE8fMjZcYgv1007iPSw
 kxfL9QHuDL/+yptg+jagVhTH4s+bcMg6hkky0KOTdTnQ5dPKM0OZeFUfnhlrwpPv9Kl4
 xbGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798499857; x=1799104657;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vvUbAUXWUiw6bbD5vr9X6ayFGlqRuNymbIu//Nl9BxA=;
 b=a/unCKFrmG3ggrzYvTWhCRWfmyXb/K0C3YRFlEqPUZ9tbhqBib0Vcwpj0CyopX6qad
 ylWotqgzNFcy3iifE0U59se8lpX+7B+30aDdGKP+p0ocP7ofFIBJ92VpttSJu2EjRz+o
 lwo74NMPJVZIpakb8d+MqYIn8gPcIYK6Q6K1K/IM+ivtvBeozcVp5N3p5gl1KBiuV8u4
 dNNTUh0fbQgrY/dsr/l1jk2ScoLWUmbuN+8LQbBw5KMdIgDpgCa1N0uXEl8zUR5mAmkv
 lLq7vrw28NqRfV9ijTiE1320ANV97AP2+MUWeJXHXF6+Jmf8c49QSnn4sICvskW/kFuA
 2Z3A==
X-Gm-Message-State: AB4q+uGXiFrVSmvXOLoklqIQPmsFUlXHrElGHRVuQFRFPo6gDF+70mqD
 DMdq2ER0sXZuTBsSEi4Qu3S/CZsLndw96wUr1Cf2GwLW1rSLjLzybVxq4B9OvOm13yvaGkYY38K
 ouQ6oJms=
X-Gm-Gg: AZFdTZdQyV8JZMYnwPoq5I2i0ZEftpgTEkZfsKf9xRf3QUqc26VqYjzP2ouVeHCw9Wz
 EP8JOhw2yxP9SuUd6jf7N+mZvsUkb6nyICFXNbkuOlday/lHBBsu0Mu3lRljpAkkE6cG7JjJEgX
 9+yFMfncSziHFmEH+OqRZyq3hxLwuO0myd+M02Cba/2vvb1zHr4U1OAh3egl3VL/qxmpMeJZhEP
 7RfAk9nUfS4+vFAJjDv2h+gd3QH/b/GDILB7I2RYzE+RApY5Od1f9P4wiQyoguIynTPvr6iWBku
 ZaA7Mi+lWxAaIQ9S34S5hGrqKAGfDTsmIEO/2RejQaqa2gla43fpIt+RMI9qBugLxNhoPdmDKbC
 OBvIwF/W9LqXIGzN1jO9VsUuDqgZNQLbNvniX2Ow1qEyCLFtlXX5DzIhdonnJs1tbsyNPKEysxf
 OXGNoeMEnyVkAkboBgBwVbCBNFGdg4xNJC+hOK+2nEr4JZ7OUL/O3KGCyPUbD6rtGYd7PLWTQft
 SQhqRVjlnKLsx61cCyM0eQ9DPfbcX+zJeZnAMudcCnrmi3Po+nyGX2iO5eRD9PJovvKp225hrqZ
 Lz4eNfFUU+kN51MTX4+/WKNtuBhVaLiIcOgD9hyRb8tN8DMptZ8h0598DvpqYMmj3G5/Hsj4qmf
 C1J5N3KuSiAO27Qo=
X-Received: by 2002:a17:903:2285:b0:2f5:3a4b:e051 with SMTP id
 d9443c01a7336-2f7722e88dcmr187113095ad.11.1798499857551; 
 Mon, 28 Dec 2026 15:17:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f83ecbd24fsm13590635ad.26.2026.12.28.15.17.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:17:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@corigine.com>,
 Chaoyong He <chaoyong.he@corigine.com>
Subject: [PATCH 1/2] net/nfp: fix out of range port id in flow item
Date: Mon, 28 Dec 2026 15:16:18 -0800
Message-ID: <20261228231733.1506248-2-stephen@networkplumber.org>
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

The id of a PORT_ID flow item is 32 bit wide while a DPDK port id is
16 bit. nfp_flow_item_check_port() passes it to
rte_eth_dev_is_valid_port(), which takes a uint16_t, so an id of
0x10000 is narrowed to 0 and accepted as port 0.

The item is then compiled by nfp_flow_item_calculate_port(), which uses
the id unnarrowed to index rte_eth_devices[] and reads dev_private from
whatever that lands on.

Check the range before narrowing.

Fixes: 8ad9ffa2ce7c ("net/nfp: support basic flow items")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfp/flower/nfp_flower_flow.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/nfp/flower/nfp_flower_flow.c b/drivers/net/nfp/flower/nfp_flower_flow.c
index ad0fe9a8ef..fa353b9eb0 100644
--- a/drivers/net/nfp/flower/nfp_flower_flow.c
+++ b/drivers/net/nfp/flower/nfp_flower_flow.c
@@ -977,13 +977,20 @@ struct nfp_item_calculate_param {
 typedef int (*nfp_flow_key_check_item_fn)(struct nfp_item_calculate_param *param);
 typedef void (*nfp_flow_key_calculate_item_fn)(struct nfp_item_calculate_param *param);
 
+/*
+ * The port id is 32 bit wide while a DPDK port id is not, so the range has
+ * to be checked before it is narrowed. Otherwise an id such as 0x10000 is
+ * taken for port 0 here and used unnarrowed to index rte_eth_devices[]
+ * when the key is calculated.
+ */
 static int
 nfp_flow_item_check_port(struct nfp_item_calculate_param *param)
 {
 	const struct rte_flow_item_port_id *port_id;
 
 	port_id = param->item->spec;
-	if (port_id == NULL || rte_eth_dev_is_valid_port(port_id->id) == 0)
+	if (port_id == NULL || port_id->id >= RTE_MAX_ETHPORTS ||
+			rte_eth_dev_is_valid_port(port_id->id) == 0)
 		return -ERANGE;
 
 	return 0;
-- 
2.53.0

