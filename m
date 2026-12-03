Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65644606A334
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtql1Lsr
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C238C410DD;
	Thu,  3 Dec 2026 17:43:37 +0100 (CET)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by mails.dpdk.org (Postfix) with ESMTPS id EE88F4069F
 for <dev@dpdk.org>; Thu,  3 Dec 2026 17:43:34 +0100 (CET)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38747f42472so1173944eec.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 08:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796316213; x=1796921013; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LMAPeTAT8NB7HtFTrGB8jj+RSQlBVKQ6AuNAfBRb60E=;
 b=mtql1LsrN2/qIPPXkVtfrnrAl6ymlEsaZHVQOTP2AeotPdHJCfcx6p3QmJfIUBZW5J
 OX4Hp2lPy+/7N5e9Xi3mEzBSfuUoxxEq4POqqz1wtQQbtJbnxFkmH4I/qUbd5eZOZ/yT
 +j6mDUTEiFfnah0Tw8FkSSrpM0vE25lgQsqq+YjKQ8Lcg3quB9r6dqXlEsc9SqB+qqyK
 TuskZp3YFAZYp00i9MLPzyrEktKWP3kNsreFXZQ0JeO9uc5zoFs0VkSGiWKKUGz2laec
 E7PfKO0fN+vYZmmiZwR5xWu9IsFbvtEC1b44eGNQ2IluJcwFEV7Cl/fb20Qc0211bk87
 LqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796316213; x=1796921013;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LMAPeTAT8NB7HtFTrGB8jj+RSQlBVKQ6AuNAfBRb60E=;
 b=znLMc+uFlm1VKD0fj4UEdE+QI5TzFwcAS7VybohQiTLAmLV7121n0AI9h6UZv+pdf6
 Q20so5VRmdq8I3mHq0Ca9jCfHJH+tMtWOKY601nCYyE54TZlfOTtje8OtncXYb+qpC5a
 lZBb5+ds2vdx8k4j84I/koKLYLKNMyIqBTYtDH8T8C7jslD2R9XLvdFIzZQr4tbsmqAI
 gRPPqcYzrCV9GBseFI3x26Wuf2kJrj+hiJxeQteCERchJXJfuaA+IVZEOg9RKlOui0i2
 0UHPwFHnDT+uf9uXZlAnnq/4wGVANv2A25lDEX8R1FWb+OlN2eR0C7ckVHIqssqCEBmi
 Pwow==
X-Gm-Message-State: APuU4Z9x7vPm5ucTHmlC0A19Rv2J4tFyul/mzR+5LtM0PnO7UiS7qXuk
 V96IPAYGgytvb66L5UtuWMM3v8+FWOLW9FbHt9xpcS/a0DHJx/8oNDZKv+b8kg==
X-Gm-Gg: AZFdTZdzLT2zPV+7Lb7KHxpGFfl4lop5pTriIqlLfLIybI8BUQCn+/x2hJCuE2f+2ck
 m17ykY/oJ16lMeWdCCWuHKK8hIbMd+i7d+2nA8jmd5S+yf4nVZPVbYy5cG5zOsRHB1W88ayMaZO
 dPhB0j3iXuLYCIAASmPVMbTVjcFeJT994ycS5EHBNlWv5HNHVei8DOUgvK+4r2/Sv40Nmht/o4n
 AsfquJAFqagCWXYQc3gjlVvVJcRt48OENWe5KuNw20mUXmWk2ZIWSV6ImD0mbgFMVyGyaBoJorJ
 16Ue949ewRVtfDbMaa2c8Ip/4PRObC7ZTkUVAeLc42eJ325uT6N/RIUGQvqh/p9WfkU+i2RrOfQ
 HtrBpNafcPNMviNCZj3oDjImgT8Ek2nsEB+1106wKmqifJ4fjAHeCMFtLhAiNcSAa/vzz3MR0gx
 zluaJ3IOqeOUKm8vymj/PfMXUxE49nAN4s7wB8OPUHjb7TV1f00HF2l8zBe/DZqdDJClJ9O7v1D
 lK7tNrQT6i6FHlpd9u8/N1P6PZiYQx+/1ksbASmbK5zzyHyHqBr4Vz9k8eAdopnpcPwsurUuaLc
 xZduH2PEDLx20wAjWg+Jv+YVJDDl1EfY3Lc5uLAQ9BuD3NR8V3IFEIn1JSFTXbzjVorhsfHDk9B
 tco8KDzodcH6skuY9D0tLo36M+cbXpWL38wwnrmOqx9Tfkj9sHOXsgkUEdok=
X-Received: by 2002:a05:693c:65cb:b0:386:b12f:c693 with SMTP id
 5a478bee46e88-386b12fcaabmr30170456eec.39.1796316213293; 
 Thu, 03 Dec 2026 08:43:33 -0800 (PST)
Received: from mr55p01nt-relayp03.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385677c0c1dsm146280665eec.21.2026.12.03.08.43.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 08:43:32 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v9 3/8] net/af_packet: fix maximum Rx packet length
Date: Thu,  3 Dec 2026 08:42:06 -0800
Message-ID: <20261203164211.48531-4-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164211.48531-1-scott.k.mitch1@gmail.com>
References: <20261202171804.50287-1-scott.k.mitch1@gmail.com>
 <20261203164211.48531-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel writes a received packet at tp_mac, which tpacket_rcv()
places past the frame header and aligns: 66 bytes into the frame for
Ethernet. The driver used the Tx offset of 32 bytes, so it advertised
a maximum Rx packet length and MTU 34 bytes too large, and the kernel
silently truncated packets between the two sizes.

Use the Rx offset for the maximum Rx packet length, the MTU and the Rx
scatter check.

Fixes: 364e08f2bbc0 ("af_packet: add PMD for AF_PACKET-based virtual devices")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 2c7175adc5..d0d19dc34b 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -55,6 +55,10 @@
 #define DFLT_FRAME_SIZE		(1 << 11)
 #define DFLT_FRAME_COUNT	(1 << 9)
 
+/* RX data starts at tp_mac, past the header aligned as in the kernel's tpacket_rcv() */
+#define ETH_AF_PACKET_RX_FRAME_OVERHEAD \
+	(TPACKET_ALIGN(TPACKET2_HDRLEN + 16) - RTE_ETHER_HDR_LEN)
+
 static uint64_t timestamp_dynflag;
 static int timestamp_dynfield_offset = -1;
 
@@ -506,7 +510,7 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->if_index = internals->if_index;
 	dev_info->max_mac_addrs = 1;
 	dev_info->max_rx_pktlen = internals->req.tp_frame_size -
-		TPACKET2_HDRLEN + sizeof(struct sockaddr_ll);
+		ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 	dev_info->max_mtu = dev_info->max_rx_pktlen -
 		RTE_ETHER_HDR_LEN - RTE_ETHER_CRC_LEN;
 	dev_info->max_rx_queues = (uint16_t)internals->nb_queues;
@@ -692,8 +696,7 @@ eth_rx_queue_setup(struct rte_eth_dev *dev,
 
 	buf_size = rte_pktmbuf_data_room_size(pkt_q->mb_pool) -
 		RTE_PKTMBUF_HEADROOM;
-	data_size = internals->req.tp_frame_size;
-	data_size -= TPACKET2_HDRLEN - sizeof(struct sockaddr_ll);
+	data_size = internals->req.tp_frame_size - ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	scatter_enabled = !!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER);
 
@@ -735,7 +738,7 @@ eth_dev_mtu_set(struct rte_eth_dev *dev, uint16_t mtu)
 	int ret;
 	int s;
 	unsigned int data_size = internals->req.tp_frame_size -
-				 TPACKET2_HDRLEN + sizeof(struct sockaddr_ll);
+				 ETH_AF_PACKET_RX_FRAME_OVERHEAD;
 
 	/* ethdev layer validates mtu <= max_mtu before calling this */
 	RTE_ASSERT(mtu <= data_size);
-- 
2.54.0 (Apple Git-157)

