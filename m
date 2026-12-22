Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE562606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 14:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=hZ539OQ8
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B7AA5401CC;
	Tue, 22 Dec 2026 15:37:09 +0100 (CET)
Received: from forward105d.mail.yandex.net (forward105d.mail.yandex.net
 [51.250.60.165])
 by mails.dpdk.org (Postfix) with ESMTPS id 0DF40401C2;
 Tue, 22 Dec 2026 15:37:08 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-61
 (mail-nwsmtp-smtp-production-main-61.yp-c.yandex.net)
 by forward105d.mail.yandex.net (postfix) with ESMTPS id 328641005CD;
 Tue, 22 Dec 2026 17:37:07 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-61 with ESMTPSA id
 4bgV433ea8c0-JXiAxrs5; Tue, 22 Dec 2026 17:37:06 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797950226; bh=PWcHh/kY9gKCU6YPNvIoVp+i/FhX+aOG+XvCNY6cKgw=;
 h=Message-ID:Date:Cc:Subject:To:From;
 b=hZ539OQ8bUCCowpH6DJhM8QnEmW2H076JN7B0fnXXUeaUHN2l4go5DxHqmxYwmTSq
 +03EU1zWN6LKW85Sk4foJLt2toInKjAyYj13LYnxNf60FTuxXaT0unOzBFiQmaG5ff
 TyUjiFUZt1M+BKumbD4zVBmSCeDBADMWQ3GgjI8s=
Authentication-Results: mail-nwsmtp-smtp-production-main-61;
 dkim=pass header.i=@yandex.ru
From: Roman Khromenok <roma55592@yandex.ru>
To: dev@dpdk.org
Cc: stephen@networkplumber.org,
	skori@marvell.com,
	stable@dpdk.org
Subject: [PATCH] net/tap: set dummy fast-path ops in secondary process
Date: Tue, 22 Dec 2026 16:37:04 +0200
Message-ID: <20261222143704.973282-1-roma55592@yandex.ru>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a secondary process, rte_eth_dev_attach_secondary() does not call
eth_dev_set_dummy_fops(). The per-process rte_eth_dev fast-path
function pointers therefore stay NULL.

TAP secondary probe sets only rx_pkt_burst and tx_pkt_burst. TUN
secondary probe sets none of the fast-path pointers.
rte_eth_dev_probing_finish() then copies those pointers into
rte_eth_fp_ops. After ethdev stopped checking callbacks for NULL,
rte_eth_tx_prepare() and the queue/descriptor helpers crash in the
secondary process. TUN secondary also crashes on the first Rx/Tx
burst.

Set the TAP/TUN burst functions and the ethdev dummy callbacks for
the remaining fast-path ops in both secondary probe paths.

Fixes: 066f3d9cc21c ("ethdev: remove callback checks from fast path")
Cc: stable@dpdk.org

Signed-off-by: Roman Khromenok <roma55592@yandex.ru>
---
diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.c
index ba3b904d4b..90c0826b76 100644
--- a/drivers/net/tap/rte_eth_tap.c
+++ b/drivers/net/tap/rte_eth_tap.c
@@ -2502,6 +2502,21 @@ set_mac_type(const char *key __rte_unused,
 	return -1;
 }
 
+static void
+tap_set_secondary_fp_ops(struct rte_eth_dev *eth_dev)
+{
+	eth_dev->rx_pkt_burst = pmd_rx_burst;
+	eth_dev->tx_pkt_burst = pmd_tx_burst;
+	eth_dev->tx_pkt_prepare = rte_eth_tx_pkt_prepare_dummy;
+	eth_dev->rx_queue_count = rte_eth_queue_count_dummy;
+	eth_dev->tx_queue_count = rte_eth_queue_count_dummy;
+	eth_dev->rx_descriptor_status = rte_eth_descriptor_status_dummy;
+	eth_dev->tx_descriptor_status = rte_eth_descriptor_status_dummy;
+	eth_dev->recycle_tx_mbufs_reuse = rte_eth_recycle_tx_mbufs_reuse_dummy;
+	eth_dev->recycle_rx_descriptors_refill =
+		rte_eth_recycle_rx_descriptors_refill_dummy;
+}
+
 /*
  * Open a TUN interface device. TUN PMD
  * 1) sets tap_type as false
@@ -2530,6 +2545,7 @@ rte_pmd_tun_probe(struct rte_vdev_device *dev)
 		}
 		eth_dev->dev_ops = &ops;
 		eth_dev->device = &dev->device;
+		tap_set_secondary_fp_ops(eth_dev);
 		rte_eth_dev_probing_finish(eth_dev);
 		return 0;
 	}
@@ -2693,8 +2709,7 @@ rte_pmd_tap_probe(struct rte_vdev_device *dev)
 		}
 		eth_dev->dev_ops = &ops;
 		eth_dev->device = &dev->device;
-		eth_dev->rx_pkt_burst = pmd_rx_burst;
-		eth_dev->tx_pkt_burst = pmd_tx_burst;
+		tap_set_secondary_fp_ops(eth_dev);
 		if (!rte_eal_primary_proc_alive(NULL)) {
 			TAP_LOG(ERR, "Primary process is missing");
 			goto secondary_fail;
-- 
2.47.3
