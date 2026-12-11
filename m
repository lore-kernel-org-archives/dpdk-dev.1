Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D68C606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gJjTAIYS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E1B6042E60;
	Fri, 11 Dec 2026 20:30:25 +0100 (CET)
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by mails.dpdk.org (Postfix) with ESMTPS id 0DF7F42E5F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:24 +0100 (CET)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-4b597558c4cso1299846b6e.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017423; x=1797622223; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1Kxo9GaEwEVRk/6SReCT0QmYrjqDCr9WkQfEzryCXI0=;
 b=gJjTAIYSf1b6MMZZwfBw09ONky5T26AC6N7l/pKbREXWA5GHptQyi/zlM1k2Zk0lpg
 MzCCS5rK9oKQeIzHCc+fXF+PzQb6DzwRtMhEbJQLoZwX+VxcUM/HlllrG7tIbFAwjq96
 CTtqKkTTmxBL/t/qwoOHxfeDCGnnVkZLemiyg91+S+bqkL53oBjvOpcGXQPuP+8htkRe
 D/1R1mGggdl3TWr7ROZgJ7CgrG6kPej+8211XPUuCZ4I2WVPZ+YgXAHJ4b5RZUbSLhn/
 DmEaioxvZ6aiVgbBbgDvbNqv7G7Q2CNKChepdKjRBeoz0QpV3HddryWTN2I56U4edv18
 9i2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017423; x=1797622223;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1Kxo9GaEwEVRk/6SReCT0QmYrjqDCr9WkQfEzryCXI0=;
 b=xBhNmMFuieseBvd6Zhztm0djHtAD/vbAKoNPYrDYonwu7Pli+3IQhgBPA+SQlUV5bl
 dH3ND2JXR3RxGFPd8WOng/5luNxm0YowA3UAvyQYBBqWaZ1xAGiKBy53dFAnstepr/GF
 TWyB1dzrvsGEeHF0aFJaBUMm13n/3SHyzjwSpnyQDOejLPYCZOZlud+HzorgXENr4BBE
 HmwUmlpqBkZByt1x7UYPv40bQ4PkSGc2cmlnd2hfGAhbXkjgRkYZDz4WnjmIVGdtdJE8
 4ois6E6D6w9SvpofdddR/PhYhku9T8Jw8eNmskcvt5U2+djBhSupWQvt71Sz617gK9ig
 PN4Q==
X-Gm-Message-State: APuU4Z9dEpFhIVlETU1hMPK1m24mpu2kajtnPW6Pp/ZJwvy2x8jIo2ee
 JY3e083sjpfphr9t4RJf5a8G9E0dWjH848Enl/LNrZU5A82Eh3el/hDa9r/rqT8UPASD4oIlGeo
 ZVzNLYl7jHtejIQ==
X-Received: from iovb10.prod.google.com ([2002:a05:6602:248a:b0:9c7:7259:cd7e])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3208:b0:540:5827:6d8c with SMTP id
 5614622812f47-57fc62d322amr4024831b6e.57.1797017422660; 
 Fri, 11 Dec 2026 11:30:22 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:58 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-7-joshwash@google.com>
Subject: [PATCH v2 06/12] net/gve: disable unsupported TCP LRO offload
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
 Xiaoyun Li <xiaoyun.li@intel.com>
Cc: dev@dpdk.org, blasko@google.com, jtranoleary@google.com, stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jasper Tran O'Leary <jtranoleary@google.com>

Currently, the driver advertises TCP large receive offload (LRO) on DQO
devices and enables hardware receive side coalescing (RSC) when
requested, even though the receive datapath does not yet handle
coalesced packets.

Stop advertising TCP LRO and leave hardware RSC disabled until full LRO
support is implemented.

Fixes: 71dea04cdf9a ("net/gve: support device info and configure")
Cc: stable@dpdk.org

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/base/gve_adminq.c | 1 -
 drivers/net/gve/gve_ethdev.c      | 6 +-----
 drivers/net/gve/gve_ethdev.h      | 1 -
 3 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/gve/base/gve_adminq.c b/drivers/net/gve/base/gve_adminq.c
index 65e865939f..893763f3a3 100644
--- a/drivers/net/gve/base/gve_adminq.c
+++ b/drivers/net/gve/base/gve_adminq.c
@@ -799,7 +799,6 @@ static int gve_adminq_create_rx_queue(struct gve_priv *priv, u32 queue_index)
 			cpu_to_be16(rxq->rx_buf_len);
 		cmd.create_rx_queue.rx_buff_ring_size =
 			cpu_to_be16(rxq->nb_rx_desc);
-		cmd.create_rx_queue.enable_rsc = !!(priv->enable_rsc);
 	}
 
 	return gve_adminq_issue_cmd(priv, &cmd);
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index e71f97646f..39921c14c8 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -255,9 +255,6 @@ gve_dev_configure(struct rte_eth_dev *dev)
 		priv->rss_config.alg = GVE_RSS_HASH_TOEPLITZ;
 	}
 
-	if (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_TCP_LRO)
-		priv->enable_rsc = 1;
-
 	if (dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP) {
 		err = rte_mbuf_dyn_rx_timestamp_register(&priv->mbuf_timestamp_offset,
 							 &priv->mbuf_timestamp_mask);
@@ -968,8 +965,7 @@ gve_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 		dev_info->rx_offload_capa |=
 				RTE_ETH_RX_OFFLOAD_IPV4_CKSUM   |
 				RTE_ETH_RX_OFFLOAD_UDP_CKSUM	|
-				RTE_ETH_RX_OFFLOAD_TCP_CKSUM	|
-				RTE_ETH_RX_OFFLOAD_TCP_LRO;
+				RTE_ETH_RX_OFFLOAD_TCP_CKSUM;
 	}
 
 	dev_info->default_rxconf = (struct rte_eth_rxconf) {
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index 0370dc1479..f13ce31223 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -350,7 +350,6 @@ struct gve_priv {
 	uint16_t default_tx_num_queues; /* default num tx queues to set up */
 	uint16_t default_rx_num_queues; /* default num rx queues to set up */
 	enum gve_queue_format queue_format; /* see enum gve_queue_format */
-	uint8_t enable_rsc;
 
 	uint16_t max_nb_txq;
 	uint16_t max_nb_rxq;
-- 
2.56.1.987.g2ec0ab4260-goog

