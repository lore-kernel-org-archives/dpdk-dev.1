Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9741F606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HyBFY2w5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5BF344069F;
	Wed,  9 Dec 2026 00:03:58 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 14C33410FC
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:03:56 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso3005245ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771034;
 x=1797375834; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BWS05Ams2dqJFRORyDYJUKc8Lb1cPKK5w0a2FAfsTTk=;
 b=HyBFY2w51Y4qV8dJRcVIyzJ8R6hiHYoTaRgS1YfTLLx1oXTWBYnszFuofP0FUrY9Br
 ZxMPle2Pz0XFetHifCVKosEBr1fSqBzewNmuUoMJqnXDE0cQyHGv/l2jAePUFkWB0vdv
 AvE9ZrGZ9XqzG/j9a2CwJvxHvztz2JrsBgw44yBJdzL2MV7qCA8dus17bIkiYKZ4+TMq
 bVnvsldIzmBv6tP9dgcOkkbhD8xWTu0XhDI7z+aXa3OYlvTt7n4IYEcdo6N5+k9LhEtp
 QZ/UAgg92Haq0xtcBgfsEHYJIwk9kVKA1LmacaQoD7IJDxv6gC1y6+l1L3Hg8Z3aSPG9
 WrCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771034; x=1797375834;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BWS05Ams2dqJFRORyDYJUKc8Lb1cPKK5w0a2FAfsTTk=;
 b=tfMv8eRp9t1GIJHu0FnRhl7+LwGU5xNuRoBYbhHzuJhTcc4Q7HolXHtZhBxI+QHFqJ
 Jckhy1RI4kR0Usa+Ph40ZxMVet3mtFBl110B9bW43c4cZvbavLJnxSu61/bDdlkPaVzp
 6OIjBLqOauTZTEH2kFO5mwm+Xx5CfZMJ2zze52P++GCX800Ti03BF7/RP1cGPGd01gQO
 e/aW4zkSroYlKcCcdUn+CQq0yde5MP1YBmrMjjVQ+pg80TPxq1FduOygQ0wAiYCeFU9I
 j861TJSsnBjpmROssfSfkF2Gn9P0C8z7txqeY2T2yx4jLiplg/xWeSLtEqW6tagDuclJ
 XiLw==
X-Gm-Message-State: AB4q+uETJYX2oEawa4e6JI0ots9wWzV89C7DECqWAc+FJzl0VP8RB8l2
 Pl6YavsfiVU3zo2ihzDkzk2EhOcVw8sfDbHpbuZ5tgJR32qD47g0xcgKf63t4BLZ4+bpXiQnbJo
 DBp3wg5Y=
X-Gm-Gg: AZFdTZfWZAXpnPEhAQ5oziifnmWp1LRUGeQXN9G881n4Hq2qOzn7dDaeQf8mzY4i2Kr
 FeIRIdofyr3LLqtGPOBVNYPVwgsywK1C9jI/6YQdFyeLUQ34Wnh+F7O94GJMv58AzxIs36amMGw
 hrtMY1Yg6zAyfTLIT58CMYt0JWKyg8lh1MvWxc0kDg+1AqAlrox1KYkdkMhVIFkBBCHMoJie4B/
 0qnGmgLW2n7TvaZyALozLEAicJBXOOv2hpP3srppyXRc56ckgtKPRgnv52KpiTOybVHyG3ZeeHH
 KGorRCEFgyjsctxEE22YcDvcM8S0sB/esyngPonhc4H2qIjHH0KIvcsn2SzqD98+5P6pUqXEyIL
 nQ4CpG2rC5W8NxFwN6N1Ba7quqrRDbbdHexFtimEDKqYXPbS/eQR3LpcFOj/RJzWzDR71zmusqI
 8h7S6seL51azPknvxp/8z8UtEtfhVRlMhLTZqDhTfTyYUfKrOpF26iBrflX1lNVxwLI+y64VfGk
 nuddtO7y1qu63gqysT5KZAPbxbPIuzKYGB0fhj8GoeR3xqs09gQRl7LwWUbU7REWjtIzwN3gg3F
 Vlm8QrzVvFoRt22StXGfKqLRyWIlqMfcQbssFRiiEtcx5LLhPJOm7kz6Sj+JOTAqbj1SWQ/Lmk1
 tJRud0x71ZMRi5Q==
X-Received: by 2002:a17:903:988:b0:2e9:3dd0:c8d with SMTP id
 d9443c01a7336-2f42c3f99bemr8219785ad.14.1796771034538; 
 Tue, 08 Dec 2026 15:03:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:03:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>, Yuanhan Liu <yliu@fridaylinux.org>
Subject: [PATCH v6 03/68] net/vhost: fix devargs parsing into wrong width
Date: Tue,  8 Dec 2026 15:01:47 -0800
Message-ID: <20261208230338.1352062-4-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

open_int() stores through a uint16_t pointer, but seven of its eight
callers pass the address of an int. Only two bytes of a four byte
object are written. It happens to work on little endian because each
caller initializes its variable to zero first, but it is still a store
of the wrong width, and on big endian it would set the high half.

Give those seven locals the uint16_t width that the handler actually
writes. They are only ever tested against 0 and 1.

Fixes: 39cac2adcad0 ("net/vhost: add client option")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/vhost/rte_eth_vhost.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/vhost/rte_eth_vhost.c b/drivers/net/vhost/rte_eth_vhost.c
index 41b77d8533..e4e90e7a5c 100644
--- a/drivers/net/vhost/rte_eth_vhost.c
+++ b/drivers/net/vhost/rte_eth_vhost.c
@@ -1668,13 +1668,13 @@ rte_pmd_vhost_probe(struct rte_vdev_device *dev)
 	uint16_t queues;
 	uint64_t flags = RTE_VHOST_USER_NET_STATS_ENABLE;
 	uint64_t disable_flags = 0;
-	int client_mode = 0;
-	int iommu_support = 0;
-	int postcopy_support = 0;
-	int tso = 0;
-	int linear_buf = 0;
-	int ext_buf = 0;
-	int legacy_ol_flags = 0;
+	uint16_t client_mode = 0;
+	uint16_t iommu_support = 0;
+	uint16_t postcopy_support = 0;
+	uint16_t tso = 0;
+	uint16_t linear_buf = 0;
+	uint16_t ext_buf = 0;
+	uint16_t legacy_ol_flags = 0;
 	struct rte_eth_dev *eth_dev;
 	const char *name = rte_vdev_device_name(dev);
 
-- 
2.53.0

