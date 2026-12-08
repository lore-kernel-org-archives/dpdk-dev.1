Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD898606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3J+FSGd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioiMqOMw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 25BE140A75;
	Wed,  9 Dec 2026 12:05:59 +0100 (CET)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by mails.dpdk.org (Postfix) with ESMTPS id 84AC840EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:33:10 +0100 (CET)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88G5mp226238 for <dev@dpdk.org>; Tue, 8 Dec 2026 08:33:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=FN8iQy+SgAc
 INLBZIkfSJmO4fZiOz14Of/8h9BUtE8w=; b=m3J+FSGd+0jA3EgJXXEsyrJqXlu
 j3e2vCM/tfx6dM6udxK5RewW+ftrQOKVG8linvWAunmKtlASzmwwd+kLb4OiC8Rc
 szw3umMbMtS4n/Oae0WVWtm9KUdfNZUY093SwgHJjvB3V/reFiLXqXLNIfFvOi3v
 vbmZbJ2koGq+JtSNjgHr2zUw1IIycaMyj3Qz94jzjtg2BuPa8Bx1cO9ZikxOk+6T
 XEFElWDCyo1e7p4As25ry8VbkkL2sMgBkSk+MJv/gfGfxRPRm4zxn3iVY7YG6UCQ
 iI/Bfq9CILGYn42Vo32TgV6OHkqySzXHz1geWIP5MrDAnVQzvQi1Rlh97pw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yg2be-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 08:33:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38355b03cb8so3273861eec.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796718788; x=1797323588; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FN8iQy+SgAcINLBZIkfSJmO4fZiOz14Of/8h9BUtE8w=;
 b=ioiMqOMwqVi6bk9sY8fCpxDAi9DuPRpFf45AdB7cVOaeyivql/AOm82lJvsY9X1bmR
 FoLrK2Lf92grWnOqwxctdxtB1vVEIjFUla5bYhk/d0rosAsbUQhVVxf3odO9JFf1SM0c
 DX4YPkaSooAN6q3jQwSDbX7Vg7Z6YMrW/oKtlYMzYH+wQFhKKN3ykdtBoXkSr6mEH4QZ
 lOldypbHlGaR97ZKOmjRsAdoa4dHs3JGjR5j7gNz6qx2s3soP4I/cbpAqLSfq5Gk5ES0
 HQaQzNslJo4gnXdVqBCijHbvTTmK/CCoRFa8xtc8u52r/ixDzijuFpQ/SYGP22dHyuKl
 uyOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718788; x=1797323588;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FN8iQy+SgAcINLBZIkfSJmO4fZiOz14Of/8h9BUtE8w=;
 b=W3rGF+ulLZXiRnq4f1OalpoGGMN2UZoC4Oe3cFZy4BK5dDPk4P+T28oQzeTloYnB6+
 c4RpudqTf6+QxQ/FuW34qzu4FlukQoefrtO4pdMsgnVbi95efchMb0TJgPgUWhsH+hGx
 Ou6g8Cyxae94ouFDo+Xo043cWWrcbj5mO3LaRS98q0uVIiTgzcCSzh+lRGtZ4zh+CkCZ
 8ip/7byeSr7xc8B7rMYEN/VF524DmB4+sOVuoBwTWV2X84BQe9fTIXx9FPKwuq/5XHzT
 +emKgMte2xNqNEkUTIBv2EyOZRo2VM/+r/pkTQDAChnc+kDfxfvLNMHg/MtUQSJxaQYE
 fmiw==
X-Gm-Message-State: AB4q+uFWRjMxB8VxrPTuPEA1r4QdOkB7E+/PdNMJDS4dtD92+Dc9vRkl
 lx0KfMXzFkfsxTblc8uAGsKZ6EUDMWcHBwvYauI21wM9B/jqb5sspGyeE1uRheOQkgJ5NT46eTP
 vbkQGJ9e2DPhhvdz1hm9yz0ionBvX7ZrQg4brZyY9J8f783h+I/U/mw==
X-Gm-Gg: AZFdTZcKjodhb5BckWV8Yp9gkIm32LP8kEV9VOa7dHfH80zw6BaLGdH9Ol4prCZarGq
 Z5H+ArItH5YxDyZ54B7znotk7kJN8SXmW+MQ0wy5kB3xlaWp56IZ9ZTKZJERZ6PliEuBIh07mW7
 m4tMCTD2oHny9ZBt1knGzrwLFuE6LLlYit+L3UsWZ54AY3XHCnglR0YcHvBdyBagyyHk6YVWlnL
 R3X8qg+MDrODumrUPNM3aRdui2SC7yh8NVYF/re2O5G6S5doeEmQJLCiT7YlKXjYm+1M7gRDri8
 klWLoRuzBaj+72Ev5nVf6ENxd8AjVsaQT6+nMSjStMG54uLw6QNgzT3dITsALFbPDi2q78QJ7nZ
 wX/jxy3x8c7yMPuTtfAL/Ylul4h2+EOMnGzOZd9vAigMNAZ6m1Pas91XPhz/9Wj7FkD6NWCc=
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id
 5a478bee46e88-387521e7a98mr14194124eec.33.1796718787011; 
 Tue, 08 Dec 2026 00:33:07 -0800 (PST)
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id
 5a478bee46e88-387521e7a98mr14194079eec.33.1796718785884; 
 Tue, 08 Dec 2026 00:33:05 -0800 (PST)
Received: from hu-pkiran-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd32sm48045702eec.9.2026.12.08.00.33.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:33:05 -0800 (PST)
From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
X-Google-Original-From: Kiran Patchala <pkiran@qti.qualcomm.com>
To: dev@dpdk.org
Cc: Kiran Patchala <kiran.patchala@oss.qualcomm.com>,
 Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Subject: [PATCH v2 3/5] net/qcom_ethqos: add Rx and Tx queues and data path
Date: Tue,  8 Dec 2026 14:02:36 +0530
Message-Id: <20261208083238.1127320-4-pkiran@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX3kpJR6hwN1Gp
 OE93T5Bi47RtoNU6l//la69r67S0afPpqRTzhDsdH4OOj4FFpjpidh/1gLyvrEkSA20bQrXdSWa
 7FNBHy8yr0+rqAiHwVr9qrFW+Lug0eLInaN3ZIxPKlSfqBNFWUY3VuVWo/LmZ3oTWpGZoe/NpCF
 wQBtO8a7x2GcgQXRlHvqNv1QtbTpTWoHP67PEJDKcXypBvk2ng6tO5ydT+erfiVlwjFMZJ2HBOw
 dldnMBY+0jDc5y7wT49sYfkVaYwLmST19yWzH3dtRWZKDrT9zJnDi5xTCRiEF+050CNeEZJlS/M
 N2Xv6hD+FlnkqqT8IGlZDlxGeBHY53VCsR+akd4eJB0mQLNMDInYwGLQfdXVzr2ZByXL2rtCjug
 7QMjms2T8xhVRo32J5BfcBKS17D7ocSHE5+ohDhA2tU3y2kL4supL2zIdYVLLmwkRTVRq1Ent/A
 9TldmkcSLALNANjUdiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX0uGkyAd9HRQn
 c9a6Vm+KAMrVKklPF+zHHZBAlTKC079PSEOPagFsvu5vmy74Z3hXg0EBgfHtCQOjI2eZ0LXGhU/
 BisvwsnmE/pbRd0kHsFpxvsg7MqSMOg=
X-Proofpoint-GUID: DRR8RGKRKvKN34rDCeD67bZDHiUffJRY
X-Proofpoint-ORIG-GUID: DRR8RGKRKvKN34rDCeD67bZDHiUffJRY
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17c0c4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=cJZhpnaef1lTFDB3umgA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:05:56 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>

Add Rx and Tx queue setup and release, device start and stop, and the
burst functions.

The descriptor rings are allocated from DMA memzones, one descriptor
per cache line because the device DMA is not cache-coherent. Only
queue 0 is supported. Rx supports IPv4 header and L4 payload checksum
validation reported through the RDES1 bits, and Tx supports IPv4, TCP
and UDP checksum offload. Queues are released on close, which also
stops a running device. Ring addresses that cross a 4 GiB boundary are
rejected, as only the low 32 bits of the tail pointer are written.

Co-developed-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
---
 drivers/net/qcom_ethqos/ethqos.h        |  22 +-
 drivers/net/qcom_ethqos/ethqos_ethdev.c | 741 +++++++++++++++++++++++-
 drivers/net/qcom_ethqos/ethqos_regs.h   |  44 +-
 drivers/net/qcom_ethqos/ethqos_rxtx.c   | 316 ++++++++++
 4 files changed, 1061 insertions(+), 62 deletions(-)

diff --git a/drivers/net/qcom_ethqos/ethqos.h b/drivers/net/qcom_ethqos/ethqos.h
index 99a2b21a43..5feb77fc0b 100644
--- a/drivers/net/qcom_ethqos/ethqos.h
+++ b/drivers/net/qcom_ethqos/ethqos.h
@@ -5,10 +5,12 @@
 #ifndef _ETHQOS_H_
 #define _ETHQOS_H_
 
+#include <assert.h>
 #include <stdint.h>
 
 #include <rte_ether.h>
 #include <rte_ethdev.h>
+#include <ethdev_driver.h>
 #include <rte_mempool.h>
 #include <rte_mbuf.h>
 
@@ -22,10 +24,16 @@
 /*
  * Descriptor overlay: raw 32-bit words, interpreted through the bit macros
  * in ethqos_regs.h, as the kernel driver does for the GMAC4 normal descriptor.
+ * The hardware descriptor is 16 bytes. It is padded to a full cache line, and
+ * the DMA is told to skip the padding with DSL, so that cache maintenance on
+ * one descriptor never touches another.
  */
 struct ethqos_desc {
 	uint32_t des[4];
-};
+} __rte_aligned(ETHQOS_CACHE_LINE);
+
+static_assert(sizeof(struct ethqos_desc) == ETHQOS_CACHE_LINE,
+	      "one descriptor per cache line");
 
 struct ethqos_tx_queue {
 	struct ethqos_desc	*tx_ring;
@@ -34,14 +42,12 @@ struct ethqos_tx_queue {
 	uint16_t		nb_desc;
 	uint16_t		tx_tail;	/* next slot to fill */
 	uint16_t		tx_free;	/* next slot to reclaim */
-	uint16_t		queue_id;
 	uint16_t		port_id;
 	void			*chan_base;	/* mac_base + DMA chan(0) offset */
 	const struct rte_memzone *mz;
 	uint64_t		tx_packets;
 	uint64_t		tx_bytes;
 	uint64_t		tx_errors;	/* TDES3 ES seen on reclaim */
-	uint64_t		tx_ring_full;	/* burst stopped: no free slot */
 };
 
 struct ethqos_rx_queue {
@@ -51,15 +57,14 @@ struct ethqos_rx_queue {
 	uint16_t		nb_desc;
 	uint16_t		rx_tail;	/* next slot to check */
 	uint16_t		rx_refill;	/* next slot to refill */
-	uint16_t		queue_id;
 	uint16_t		port_id;
+	struct rte_eth_dev_data	*data;		/* rx_mbuf_alloc_failed */
 	struct rte_mempool	*mb_pool;
 	void			*chan_base;	/* mac_base + DMA chan(0) offset */
 	const struct rte_memzone *mz;
 	uint64_t		rx_packets;
 	uint64_t		rx_bytes;
 	uint64_t		rx_errors;
-	uint64_t		rx_nombuf;
 };
 
 struct ethqos_priv {
@@ -74,11 +79,14 @@ struct ethqos_priv {
 
 	int			link_up;
 	uint32_t		link_speed;
-
-	struct rte_eth_stats	stats;
 };
 
 /* ethqos_rxtx.c */
+uint16_t ethqos_rx_pkt_burst_nc(void *rxq, struct rte_mbuf **rx_pkts,
+				uint16_t nb_pkts);
+uint16_t ethqos_tx_pkt_burst_nc(void *txq, struct rte_mbuf **tx_pkts,
+				uint16_t nb_pkts);
+
 uint16_t ethqos_mdio_read(void *mac_base, uint16_t mdio_addr,
 			  uint16_t phyreg);
 void ethqos_mdio_write(void *mac_base, uint16_t mdio_addr,
diff --git a/drivers/net/qcom_ethqos/ethqos_ethdev.c b/drivers/net/qcom_ethqos/ethqos_ethdev.c
index bbf744eee8..4f2b495bc4 100644
--- a/drivers/net/qcom_ethqos/ethqos_ethdev.c
+++ b/drivers/net/qcom_ethqos/ethqos_ethdev.c
@@ -81,13 +81,427 @@ RTE_LOG_REGISTER_DEFAULT(ethqos_logtype_pmd, NOTICE);
 #define DP83867_RGMII_TX_CLK_DELAY_EN	RTE_BIT32(1)
 #define DP83867_RGMII_RX_CLK_DELAY_EN	RTE_BIT32(0)
 #define DP83867_RGMIIDCTL_2_00_NS	0x7
-#define DP83867_PHYCTRL			0x10
 #define DP83867_PHY_ID			0x2000a231
 
-static uint64_t dev_rx_offloads_sup = RTE_ETH_RX_OFFLOAD_IPV4_CKSUM;
-static uint64_t dev_tx_offloads_sup = RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
-				      RTE_ETH_TX_OFFLOAD_TCP_CKSUM |
-				      RTE_ETH_TX_OFFLOAD_UDP_CKSUM;
+static const uint64_t dev_rx_offloads_sup = RTE_ETH_RX_OFFLOAD_IPV4_CKSUM |
+					    RTE_ETH_RX_OFFLOAD_TCP_CKSUM |
+					    RTE_ETH_RX_OFFLOAD_UDP_CKSUM;
+static const uint64_t dev_tx_offloads_sup = RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+					    RTE_ETH_TX_OFFLOAD_TCP_CKSUM |
+					    RTE_ETH_TX_OFFLOAD_UDP_CKSUM;
+
+/*
+ * Keep the RGMII IO macro clock enabled. Without FUNC_CLK_EN the DMA reset
+ * can time out because the PHY clock is missing.
+ */
+static void
+ethqos_rgmii_func_clk_en(struct ethqos_priv *priv)
+{
+	void *reg;
+
+	if (priv->rgmii_base == NULL) {
+		ETHQOS_PMD_WARN("RGMII region not mapped, FUNC_CLK_EN not set");
+		return;
+	}
+	reg = (uint8_t *)priv->rgmii_base + RGMII_IO_MACRO_CONFIG;
+	rte_write32(rte_read32(reg) | RGMII_CONFIG_FUNC_CLK_EN, reg);
+}
+
+static void
+ethqos_rgmii_rmw(struct ethqos_priv *priv, uint32_t off, uint32_t clr, uint32_t set)
+{
+	void *reg = (uint8_t *)priv->rgmii_base + off;
+
+	rte_write32((rte_read32(reg) & ~clr) | set, reg);
+}
+
+/*
+ * RGMII IO macro setup for rgmii-id at 1 Gb/s, as the kernel does at link-up.
+ * The PHY adds the RGMII delays, so the MAC-side DLL is powered down and the
+ * DDR path is bypassed. TX-to-RX loopback is disabled so RX data comes from
+ * the PHY.
+ */
+static void
+ethqos_rgmii_id_1g_init(struct ethqos_priv *priv)
+{
+	if (priv->rgmii_base == NULL)
+		return;
+
+	ethqos_rgmii_rmw(priv, SDCC_HC_REG_DLL_CONFIG, 0, SDCC_DLL_CONFIG_PDN);
+	ethqos_rgmii_rmw(priv, SDCC_USR_CTL, 0, SDCC_USR_CTL_DDR_BYPASS);
+
+	ethqos_rgmii_rmw(priv, RGMII_IO_MACRO_CONFIG2, RGMII_CFG2_TX_TO_RX_LOOPBACK, 0);
+	ethqos_rgmii_rmw(priv, RGMII_IO_MACRO_CONFIG,
+			 RGMII_CFG_POS_NEG_DATA_SEL | RGMII_CFG_PROG_SWAP |
+			 RGMII_CFG_LOOPBACK_EN,
+			 RGMII_CFG_DDR_MODE | RGMII_CFG_BYPASS_TX_ID_EN);
+	ethqos_rgmii_rmw(priv, RGMII_IO_MACRO_CONFIG2,
+			 RGMII_CFG2_DATA_DIV_CLK_SEL | RGMII_CFG2_TX_PHASE_SHIFT_EN |
+			 RGMII_CFG2_RSVD_CONFIG15,
+			 RGMII_CFG2_RX_PROG_SWAP);
+}
+
+static uint16_t
+ethqos_phy_mmd_read(struct ethqos_priv *priv, uint16_t reg)
+{
+	ethqos_mdio_write(priv->mac_base, ETHQOS_MDIO_ADDR, MII_REGCR, MII_REGCR_ADDR);
+	ethqos_mdio_write(priv->mac_base, ETHQOS_MDIO_ADDR, MII_ADDAR, reg);
+	ethqos_mdio_write(priv->mac_base, ETHQOS_MDIO_ADDR, MII_REGCR, MII_REGCR_DATA);
+	return ethqos_mdio_read(priv->mac_base, ETHQOS_MDIO_ADDR, MII_ADDAR);
+}
+
+static void
+ethqos_phy_mmd_write(struct ethqos_priv *priv, uint16_t reg, uint16_t val)
+{
+	ethqos_mdio_write(priv->mac_base, ETHQOS_MDIO_ADDR, MII_REGCR, MII_REGCR_ADDR);
+	ethqos_mdio_write(priv->mac_base, ETHQOS_MDIO_ADDR, MII_ADDAR, reg);
+	ethqos_mdio_write(priv->mac_base, ETHQOS_MDIO_ADDR, MII_REGCR, MII_REGCR_DATA);
+	ethqos_mdio_write(priv->mac_base, ETHQOS_MDIO_ADDR, MII_ADDAR, val);
+}
+
+/*
+ * Set the DP83867 RGMII internal delays to 2.00 ns on both TX and RX. The
+ * kernel does the same for phy-mode "rgmii-id". The MAC does not add these
+ * delays, so without them RX frames are sampled off the data eye.
+ */
+static void
+ethqos_phy_rgmii_id_init(struct ethqos_priv *priv)
+{
+	uint16_t id1, id2, ctl;
+
+	id1 = ethqos_mdio_read(priv->mac_base, ETHQOS_MDIO_ADDR, MII_PHYSID1);
+	id2 = ethqos_mdio_read(priv->mac_base, ETHQOS_MDIO_ADDR, MII_PHYSID2);
+	if (id1 == 0xffff || id2 == 0xffff) {
+		ETHQOS_PMD_WARN("PHY not responding on MDIO, RGMII delays not set");
+		return;
+	}
+	if (((uint32_t)id1 << 16 | id2) != DP83867_PHY_ID)
+		ETHQOS_PMD_WARN("unexpected PHY ID 0x%04x%04x", id1, id2);
+
+	ctl = ethqos_phy_mmd_read(priv, DP83867_RGMIICTL);
+	ethqos_phy_mmd_write(priv, DP83867_RGMIICTL,
+			     ctl | DP83867_RGMII_TX_CLK_DELAY_EN |
+			     DP83867_RGMII_RX_CLK_DELAY_EN);
+	ethqos_phy_mmd_write(priv, DP83867_RGMIIDCTL,
+			     DP83867_RGMIIDCTL_2_00_NS |
+			     (DP83867_RGMIIDCTL_2_00_NS << 4));
+}
+
+/*
+ * DMA soft reset, as dwmac4_dma_reset(): poll the SWR bit for up to 1 s.
+ */
+static int
+ethqos_dma_reset(void *mac_base)
+{
+	void *reg = (uint8_t *)mac_base + DMA_BUS_MODE;
+	unsigned int i;
+
+	rte_write32(rte_read32(reg) | DMA_BUS_MODE_SFT_RESET, reg);
+
+	for (i = 0; i < ETHQOS_DMA_RESET_POLLS; i++) {
+		if (!(rte_read32(reg) & DMA_BUS_MODE_SFT_RESET))
+			return 0;
+		rte_delay_us(ETHQOS_DMA_RESET_POLL_US);
+	}
+
+	ETHQOS_PMD_ERR("DMA soft reset timed out");
+	return -ETIMEDOUT;
+}
+
+/*
+ * DMA system and AXI bus configuration. Fixed burst, mixed burst and AAL are
+ * enabled, with BLEN16 and the maximum outstanding requests. EAME is set
+ * because the rings and mbufs are above 4 GiB.
+ */
+static void
+ethqos_dma_sysbus_init(void *mac_base)
+{
+	void *sysbus_reg = (uint8_t *)mac_base + DMA_SYS_BUS_MODE;
+	void *axi_reg = (uint8_t *)mac_base + DMA_AXI_BUS_MODE;
+	uint32_t value;
+
+	value = rte_read32(sysbus_reg);
+	value |= DMA_SYS_BUS_FB | DMA_SYS_BUS_MB | DMA_SYS_BUS_AAL;
+	value |= DMA_SYS_BUS_EAME;
+	rte_write32(value, sysbus_reg);
+
+	value = rte_read32(axi_reg);
+	value &= ~(DMA_AXI_WR_OSR_LMT | DMA_AXI_RD_OSR_LMT);
+	value |= (DMA_AXI_OSR_MAX << DMA_AXI_WR_OSR_LMT_SHIFT) & DMA_AXI_WR_OSR_LMT;
+	value |= (DMA_AXI_OSR_MAX << DMA_AXI_RD_OSR_LMT_SHIFT) & DMA_AXI_RD_OSR_LMT;
+	value |= DMA_AXI_BLEN16;
+	rte_write32(value, axi_reg);
+}
+
+/*
+ * Per-channel DMA burst settings: PBL 32, PBLx8 on, and OSP on TX. The DMA is
+ * too slow to keep up with the wire if these stay at the reset values. DSL
+ * spaces the descriptors one cache line apart.
+ */
+static void
+ethqos_dma_chan_cfg(void *chan_base)
+{
+	void *ch_ctrl = (uint8_t *)chan_base + DMA_CHAN_OFF_CONTROL;
+	void *tx_ctrl = (uint8_t *)chan_base + DMA_CHAN_OFF_TX_CONTROL;
+	void *rx_ctrl = (uint8_t *)chan_base + DMA_CHAN_OFF_RX_CONTROL;
+	uint32_t v;
+
+	v = rte_read32(ch_ctrl);
+	v &= ~DMA_CONTROL_DSL_MASK;
+	v |= DMA_CONTROL_PBLX8 | ((uint32_t)ETHQOS_DMA_DSL << DMA_CONTROL_DSL_SHIFT);
+	rte_write32(v, ch_ctrl);
+
+	v = rte_read32(tx_ctrl);
+	v &= ~ETHQOS_DMA_PBL_MASK;
+	v |= ((uint32_t)ETHQOS_DMA_PBL << ETHQOS_DMA_PBL_SHIFT) | DMA_CHAN_TX_CONTROL_OSP;
+	rte_write32(v, tx_ctrl);
+
+	v = rte_read32(rx_ctrl);
+	v &= ~ETHQOS_DMA_PBL_MASK;
+	v |= (uint32_t)ETHQOS_DMA_PBL << ETHQOS_DMA_PBL_SHIFT;
+	rte_write32(v, rx_ctrl);
+}
+
+/* free every mbuf still owned by the rings; the DMA must be stopped */
+static void
+ethqos_tx_ring_free_mbufs(struct ethqos_tx_queue *txq)
+{
+	unsigned int i;
+
+	for (i = 0; i < txq->nb_desc; i++) {
+		rte_pktmbuf_free(txq->sw_ring[i]);
+		txq->sw_ring[i] = NULL;
+	}
+}
+
+static void
+ethqos_rx_ring_free_mbufs(struct ethqos_rx_queue *rxq)
+{
+	unsigned int i;
+
+	for (i = 0; i < rxq->nb_desc; i++) {
+		rte_pktmbuf_free(rxq->sw_ring[i]);
+		rxq->sw_ring[i] = NULL;
+	}
+}
+
+static int
+ethqos_tx_ring_setup(struct ethqos_tx_queue *txq)
+{
+	uint8_t *chan = txq->chan_base;
+	unsigned int i;
+
+	/* the DMA soft reset restarts the hardware at slot 0 */
+	txq->tx_tail = 0;
+	txq->tx_free = 0;
+
+	for (i = 0; i < txq->nb_desc; i++)
+		memset(&txq->tx_ring[i], 0, sizeof(struct ethqos_desc));
+	/* the non-coherent DMA must see the zeroed ring */
+	ethqos_dcache_clean(txq->tx_ring, (size_t)txq->nb_desc * sizeof(struct ethqos_desc));
+
+	rte_write32((uint32_t)(txq->tx_ring_iova >> 32), chan + DMA_CHAN_OFF_TX_BASE_ADDR_HI);
+	rte_write32((uint32_t)txq->tx_ring_iova, chan + DMA_CHAN_OFF_TX_BASE_ADDR);
+	/* the ring length register holds nb_desc - 1 */
+	rte_write32(txq->nb_desc - 1, chan + DMA_CHAN_OFF_TX_RING_LEN);
+	rte_write32((uint32_t)txq->tx_ring_iova, chan + DMA_CHAN_OFF_TX_END_ADDR);
+
+	return 0;
+}
+
+static int
+ethqos_rx_ring_setup(struct ethqos_rx_queue *rxq)
+{
+	uint8_t *chan = rxq->chan_base;
+	unsigned int i;
+	uint64_t tail;
+	uint32_t bufsz, v;
+
+	rxq->rx_tail = 0;
+	rxq->rx_refill = 0;
+
+	for (i = 0; i < rxq->nb_desc; i++) {
+		struct rte_mbuf *mb = rte_pktmbuf_alloc(rxq->mb_pool);
+		uint64_t iova;
+
+		if (mb == NULL) {
+			ETHQOS_PMD_ERR("failed to allocate RX mbuf %u", i);
+			ethqos_rx_ring_free_mbufs(rxq);
+			return -ENOMEM;
+		}
+
+		iova = rte_pktmbuf_iova(mb);
+		rxq->sw_ring[i] = mb;
+		/* drop any dirty lines over the buffer before the DMA writes it */
+		ethqos_dcache_flush(rte_pktmbuf_mtod(mb, void *),
+				    rte_pktmbuf_data_room_size(rxq->mb_pool) -
+				    RTE_PKTMBUF_HEADROOM);
+		rxq->rx_ring[i].des[0] = (uint32_t)iova;
+		rxq->rx_ring[i].des[1] = (uint32_t)(iova >> 32);
+		rxq->rx_ring[i].des[2] = 0;
+		rxq->rx_ring[i].des[3] = RDES3_OWN | RDES3_BUFFER1_VALID_ADDR |
+					 RDES3_INT_ON_COMPLETION_EN;
+	}
+	/* the non-coherent DMA must see every OWN=1 descriptor before RXTAIL is set */
+	ethqos_dcache_clean(rxq->rx_ring, (size_t)rxq->nb_desc * sizeof(struct ethqos_desc));
+
+	/* RX buffer size, which must be non-zero and a multiple of 4 */
+	bufsz = (rte_pktmbuf_data_room_size(rxq->mb_pool) - RTE_PKTMBUF_HEADROOM) & ~3u;
+	v = rte_read32(chan + DMA_CHAN_OFF_RX_CONTROL);
+	v = (v & ~DMA_CONTROL_RBSZ_MASK) | ((bufsz << DMA_CONTROL_RBSZ_SHIFT) &
+					    DMA_CONTROL_RBSZ_MASK);
+	rte_write32(v, chan + DMA_CHAN_OFF_RX_CONTROL);
+
+	rte_write32((uint32_t)(rxq->rx_ring_iova >> 32), chan + DMA_CHAN_OFF_RX_BASE_ADDR_HI);
+	rte_write32((uint32_t)rxq->rx_ring_iova, chan + DMA_CHAN_OFF_RX_BASE_ADDR);
+	/* the ring length register holds nb_desc - 1 */
+	rte_write32(rxq->nb_desc - 1, chan + DMA_CHAN_OFF_RX_RING_LEN);
+	tail = rxq->rx_ring_iova + (uint64_t)rxq->nb_desc * sizeof(struct ethqos_desc);
+	rte_write32((uint32_t)tail, chan + DMA_CHAN_OFF_RX_END_ADDR);
+
+	return 0;
+}
+
+/*
+ * MTL operating mode for the single active queue. Store-and-forward is
+ * enabled, and the queue FIFO sizes (RQS/TQS) are programmed from
+ * HW_FEATURE1. The reset value of 256 bytes is too small for store-and-forward.
+ * Queue 0 owns the whole FIFO and maps to DMA channel 0. Flow control is not
+ * enabled.
+ */
+static void
+ethqos_mtl_init(void *mac_base, const struct ethqos_chan_addrs *addrs)
+{
+	void *tx_op = (uint8_t *)mac_base + MTL_CHAN_TX_OP_MODE(addrs, 0);
+	void *rx_op = (uint8_t *)mac_base + MTL_CHAN_RX_OP_MODE(addrs, 0);
+	void *rxq_map = (uint8_t *)mac_base + MTL_RXQ_DMA_MAP0;
+	uint32_t hwf1 = rte_read32((uint8_t *)mac_base + GMAC_HW_FEATURE1);
+	uint32_t rx_fifo = 128u << (hwf1 & GMAC_HWF1_RXFIFOSIZE_MASK);
+	uint32_t tx_fifo = 128u << ((hwf1 >> GMAC_HWF1_TXFIFOSIZE_SHIFT) &
+				    GMAC_HWF1_TXFIFOSIZE_MASK);
+	uint32_t rqs = rx_fifo / ETHQOS_ACTIVE_QUEUES >= 256 ?
+		       rx_fifo / ETHQOS_ACTIVE_QUEUES / 256 - 1 : 0;
+	uint32_t tqs = tx_fifo / ETHQOS_ACTIVE_QUEUES >= 256 ?
+		       tx_fifo / ETHQOS_ACTIVE_QUEUES / 256 - 1 : 0;
+	uint32_t value;
+
+	if (rqs > (MTL_OP_MODE_RQS_MASK >> MTL_OP_MODE_RQS_SHIFT))
+		rqs = MTL_OP_MODE_RQS_MASK >> MTL_OP_MODE_RQS_SHIFT;
+	if (tqs > (MTL_OP_MODE_TQS_MASK >> MTL_OP_MODE_TQS_SHIFT))
+		tqs = MTL_OP_MODE_TQS_MASK >> MTL_OP_MODE_TQS_SHIFT;
+
+	value = rte_read32(tx_op);
+	value &= ~MTL_OP_MODE_TQS_MASK;
+	value |= MTL_OP_MODE_TSF | MTL_OP_MODE_TXQEN | (tqs << MTL_OP_MODE_TQS_SHIFT);
+	rte_write32(value, tx_op);
+
+	value = rte_read32(rx_op);
+	value &= ~MTL_OP_MODE_RQS_MASK;
+	value |= MTL_OP_MODE_RSF | (rqs << MTL_OP_MODE_RQS_SHIFT);
+	rte_write32(value, rx_op);
+
+	/* RX queue 0 maps to DMA channel 0 */
+	value = rte_read32(rxq_map);
+	value &= ~0xfu;
+	rte_write32(value, rxq_map);
+}
+
+/*
+ * Program the MAC speed and duplex from the PHY. The DMA soft reset clears
+ * GMAC_CONFIG, so this is done at start and again on every link change.
+ * Only the MAC is configured here. The RGMII IO macro and the RGMII clock
+ * rate are set up for 1 Gb/s only, so 10/100 Mb/s links are not supported.
+ */
+static void
+ethqos_mac_set_speed_duplex(struct ethqos_priv *priv, uint16_t physts)
+{
+	void *config_reg = (uint8_t *)priv->mac_base + GMAC_CONFIG;
+	uint32_t speed = RTE_ETH_SPEED_NUM_1G;
+	bool full = true;
+	uint32_t value;
+
+	/* PHY not responding or link down: 1 Gb/s full duplex until link-up */
+	if (physts != 0xffff && (physts & DP83867_PHYSTS_LINK_BIT)) {
+		uint16_t spd = physts & DP83867_PHYSTS_SPEED_MASK;
+
+		if (spd == DP83867_PHYSTS_SPEED_100M)
+			speed = RTE_ETH_SPEED_NUM_100M;
+		else if (spd != DP83867_PHYSTS_SPEED_1G)
+			speed = RTE_ETH_SPEED_NUM_10M;
+		full = !!(physts & DP83867_PHYSTS_DUPLEX_BIT);
+	}
+
+	value = rte_read32(config_reg);
+	value &= ~(GMAC_CONFIG_PS | GMAC_CONFIG_FES | GMAC_CONFIG_DM);
+	if (speed == RTE_ETH_SPEED_NUM_100M)
+		value |= GMAC_CONFIG_PS | GMAC_CONFIG_FES;
+	else if (speed == RTE_ETH_SPEED_NUM_10M)
+		value |= GMAC_CONFIG_PS;
+	if (full)
+		value |= GMAC_CONFIG_DM;
+	rte_write32(value, config_reg);
+
+	if (speed != RTE_ETH_SPEED_NUM_1G && speed != priv->link_speed)
+		ETHQOS_PMD_WARN("link speed %u Mb/s: only 1 Gb/s is supported, "
+				"the RGMII IO macro is not set up for it", speed);
+	priv->link_speed = speed;
+}
+
+static void
+ethqos_mac_init(void *mac_base, struct rte_ether_addr *mac_addr)
+{
+	void *config_reg = (uint8_t *)mac_base + GMAC_CONFIG;
+	uint32_t value;
+	uint32_t addr_lo, addr_hi;
+
+	addr_lo = mac_addr->addr_bytes[0] | (mac_addr->addr_bytes[1] << 8) |
+		  (mac_addr->addr_bytes[2] << 16) | (mac_addr->addr_bytes[3] << 24);
+	addr_hi = mac_addr->addr_bytes[4] | (mac_addr->addr_bytes[5] << 8);
+
+	rte_write32(addr_lo, (uint8_t *)mac_base + GMAC_ADDR_LOW(0));
+	rte_write32(addr_hi, (uint8_t *)mac_base + GMAC_ADDR_HIGH(0));
+
+	value = rte_read32(config_reg);
+	value |= GMAC_CONFIG_IPC | GMAC_CONFIG_ACS;
+	value |= GMAC_CONFIG_TE | GMAC_CONFIG_RE;
+	rte_write32(value, config_reg);
+}
+
+static void
+ethqos_dma_start(struct ethqos_priv *priv)
+{
+	uint8_t *chan = (uint8_t *)priv->mac_base + ethqos_dma_chan_base(&priv->chan_addrs, 0);
+	void *tx_ctrl = chan + DMA_CHAN_OFF_TX_CONTROL;
+	void *rx_ctrl = chan + DMA_CHAN_OFF_RX_CONTROL;
+	uint32_t value;
+
+	value = rte_read32(tx_ctrl);
+	value |= DMA_CONTROL_ST;
+	rte_write32(value, tx_ctrl);
+
+	value = rte_read32(rx_ctrl);
+	value &= ~DMA_CONTROL_RPF;
+	value |= DMA_CONTROL_SR;
+	rte_write32(value, rx_ctrl);
+}
+
+static void
+ethqos_dma_stop(struct ethqos_priv *priv)
+{
+	uint8_t *chan = (uint8_t *)priv->mac_base + ethqos_dma_chan_base(&priv->chan_addrs, 0);
+	void *tx_ctrl = chan + DMA_CHAN_OFF_TX_CONTROL;
+	void *rx_ctrl = chan + DMA_CHAN_OFF_RX_CONTROL;
+	uint32_t value;
+
+	value = rte_read32(tx_ctrl);
+	value &= ~DMA_CONTROL_ST;
+	rte_write32(value, tx_ctrl);
+
+	value = rte_read32(rx_ctrl);
+	value |= DMA_CONTROL_RPF;
+	value &= ~DMA_CONTROL_SR;
+	rte_write32(value, rx_ctrl);
+}
 
 static int
 ethqos_eth_configure(struct rte_eth_dev *dev)
@@ -96,10 +510,122 @@ ethqos_eth_configure(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+ethqos_eth_start(struct rte_eth_dev *dev)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	int ret;
+
+	if (priv->rxq[0] == NULL || priv->txq[0] == NULL) {
+		ETHQOS_PMD_ERR("queues not set up");
+		return -EINVAL;
+	}
+
+	/* the RGMII clock must run before the DMA reset */
+	ethqos_rgmii_func_clk_en(priv);
+	ethqos_rgmii_id_1g_init(priv);
+	ethqos_phy_rgmii_id_init(priv);
+
+	ret = ethqos_dma_reset(priv->mac_base);
+	if (ret != 0)
+		return ret;
+
+	ethqos_dma_sysbus_init(priv->mac_base);
+	ethqos_dma_chan_cfg((uint8_t *)priv->mac_base +
+			    ethqos_dma_chan_base(&priv->chan_addrs, 0));
+
+	ret = ethqos_tx_ring_setup(priv->txq[0]);
+	if (ret != 0)
+		return ret;
+
+	ret = ethqos_rx_ring_setup(priv->rxq[0]);
+	if (ret != 0)
+		return ret;
+
+	ethqos_mac_set_speed_duplex(priv, ethqos_mdio_read(priv->mac_base,
+				    ETHQOS_MDIO_ADDR, DP83867_PHYSTS));
+	ethqos_mac_init(priv->mac_base, &priv->mac_addr);
+
+	/* enable RX queue 0 in generic (non-DCB) mode */
+	{
+		void *rxq_ctrl = (uint8_t *)priv->mac_base + GMAC_RXQ_CTRL0;
+		uint32_t v = rte_read32(rxq_ctrl);
+
+		rte_write32((v & ~GMAC_RXQ_CTRL0_RXQ0EN_MASK) |
+			    GMAC_RXQ_CTRL0_RXQ0EN_GENERIC, rxq_ctrl);
+	}
+
+	ethqos_mtl_init(priv->mac_base, &priv->chan_addrs);
+	ethqos_dma_start(priv);
+
+	dev->rx_pkt_burst = ethqos_rx_pkt_burst_nc;
+	dev->tx_pkt_burst = ethqos_tx_pkt_burst_nc;
+
+	dev->data->rx_queue_state[0] = RTE_ETH_QUEUE_STATE_STARTED;
+	dev->data->tx_queue_state[0] = RTE_ETH_QUEUE_STATE_STARTED;
+
+	return 0;
+}
+
+static int
+ethqos_eth_stop(struct rte_eth_dev *dev)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+
+	ethqos_dma_stop(priv);
+	/* the DMA no longer touches the rings, so the buffers can be released */
+	if (priv->txq[0] != NULL)
+		ethqos_tx_ring_free_mbufs(priv->txq[0]);
+	if (priv->rxq[0] != NULL)
+		ethqos_rx_ring_free_mbufs(priv->rxq[0]);
+	dev->data->rx_queue_state[0] = RTE_ETH_QUEUE_STATE_STOPPED;
+	dev->data->tx_queue_state[0] = RTE_ETH_QUEUE_STATE_STOPPED;
+	return 0;
+}
+
+static void
+ethqos_rx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	struct ethqos_rx_queue *rxq = dev->data->rx_queues[qid];
+
+	if (rxq == NULL)
+		return;
+
+	ethqos_rx_ring_free_mbufs(rxq);
+	rte_free(rxq->sw_ring);
+	rte_eth_dma_zone_free(dev, "rx_ring", qid);
+	rte_free(rxq);
+	priv->rxq[qid] = NULL;
+	dev->data->rx_queues[qid] = NULL;
+}
+
+static void
+ethqos_tx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	struct ethqos_tx_queue *txq = dev->data->tx_queues[qid];
+
+	if (txq == NULL)
+		return;
+
+	ethqos_tx_ring_free_mbufs(txq);
+	rte_free(txq->sw_ring);
+	rte_eth_dma_zone_free(dev, "tx_ring", qid);
+	rte_free(txq);
+	priv->txq[qid] = NULL;
+	dev->data->tx_queues[qid] = NULL;
+}
+
 static int
 ethqos_eth_close(struct rte_eth_dev *dev)
 {
-	RTE_SET_USED(dev);
+	/* the DMA must not run while the rings are freed */
+	if (dev->data->dev_started)
+		ethqos_eth_stop(dev);
+
+	ethqos_tx_queue_release(dev, 0);
+	ethqos_rx_queue_release(dev, 0);
 
 	return 0;
 }
@@ -143,9 +669,17 @@ ethqos_eth_link_update(struct rte_eth_dev *dev, int wait_to_complete)
 
 		link.link_duplex = (physts & DP83867_PHYSTS_DUPLEX_BIT) ?
 			RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
-	} else {
+
+		/* keep the MAC speed and duplex in step with the PHY */
+		if (dev->data->dev_started)
+			ethqos_mac_set_speed_duplex(priv, physts);
+	} else if (priv->link_up) {
+		/* link is up but PHYSTS does not respond: assume the 1 Gb/s default */
 		link.link_speed = RTE_ETH_SPEED_NUM_1G;
 		link.link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
+	} else {
+		link.link_speed = RTE_ETH_SPEED_NUM_NONE;
+		link.link_duplex = RTE_ETH_LINK_HALF_DUPLEX;
 	}
 
 	link.link_autoneg = RTE_ETH_LINK_AUTONEG;
@@ -204,31 +738,193 @@ ethqos_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->tx_offload_capa = dev_tx_offloads_sup;
 
 	/*
-	 * Ring sizes follow the Linux limits (64..1024). Sizes must be a
-	 * multiple of 4, one descriptor cache line. One segment per packet.
+	 * Ring sizes follow the Linux limits (64..1024). One segment per
+	 * packet.
 	 */
 	dev_info->rx_desc_lim = (struct rte_eth_desc_lim) {
 		.nb_max = ETHQOS_MAX_RING_SIZE,
 		.nb_min = 64,
-		.nb_align = 4,
+		.nb_align = 1,
 		.nb_seg_max = 1,
 		.nb_mtu_seg_max = 1,
 	};
 	dev_info->tx_desc_lim = dev_info->rx_desc_lim;
-	dev_info->default_rxportconf.ring_size = ETHQOS_MAX_RING_SIZE;
-	dev_info->default_txportconf.ring_size = ETHQOS_MAX_RING_SIZE;
+	dev_info->default_rxportconf.ring_size = ETHQOS_DEFAULT_RING_SIZE;
+	dev_info->default_txportconf.ring_size = ETHQOS_DEFAULT_RING_SIZE;
+
+	return 0;
+}
+
+/*
+ * The tail pointer registers hold the low 32 bits only, the upper bits come
+ * from the ring base address, so a ring must not cross a 4 GiB boundary.
+ */
+static bool
+ethqos_ring_crosses_4g(const struct rte_memzone *mz)
+{
+	return (mz->iova >> 32) != ((mz->iova + mz->len - 1) >> 32);
+}
+
+static int
+ethqos_rx_queue_setup(struct rte_eth_dev *dev, uint16_t rx_queue_id,
+		      uint16_t nb_rx_desc, unsigned int socket_id,
+		      const struct rte_eth_rxconf *rx_conf,
+		      struct rte_mempool *mb_pool)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	struct ethqos_rx_queue *rxq;
+	const struct rte_memzone *mz;
+	size_t ring_size;
+
+	RTE_SET_USED(rx_conf);
+
+	if (rx_queue_id >= ETHQOS_MAX_Q) {
+		ETHQOS_PMD_ERR("invalid rx queue id %u, max %u",
+			       rx_queue_id, ETHQOS_MAX_Q);
+		return -EINVAL;
+	}
+
+	rxq = rte_zmalloc_socket("ethqos_rxq", sizeof(*rxq),
+				 RTE_CACHE_LINE_SIZE, socket_id);
+	if (rxq == NULL)
+		return -ENOMEM;
+
+	ring_size = nb_rx_desc * sizeof(struct ethqos_desc);
+	mz = rte_eth_dma_zone_reserve(dev, "rx_ring", rx_queue_id, ring_size,
+				      RTE_CACHE_LINE_SIZE, socket_id);
+	if (mz == NULL) {
+		rte_free(rxq);
+		return -ENOMEM;
+	}
+	if (ethqos_ring_crosses_4g(mz)) {
+		ETHQOS_PMD_ERR("rx ring crosses a 4 GiB boundary");
+		rte_eth_dma_zone_free(dev, "rx_ring", rx_queue_id);
+		rte_free(rxq);
+		return -ENOMEM;
+	}
+
+	rxq->sw_ring = rte_zmalloc_socket("ethqos_rx_sw_ring",
+			nb_rx_desc * sizeof(struct rte_mbuf *),
+			RTE_CACHE_LINE_SIZE, socket_id);
+	if (rxq->sw_ring == NULL) {
+		rte_eth_dma_zone_free(dev, "rx_ring", rx_queue_id);
+		rte_free(rxq);
+		return -ENOMEM;
+	}
+
+	rxq->rx_ring = mz->addr;
+	rxq->rx_ring_iova = mz->iova;
+	rxq->nb_desc = nb_rx_desc;
+	rxq->rx_tail = 0;
+	rxq->rx_refill = 0;
+	rxq->port_id = dev->data->port_id;
+	rxq->data = dev->data;
+	rxq->mb_pool = mb_pool;
+	rxq->chan_base = (uint8_t *)priv->mac_base +
+		ethqos_dma_chan_base(&priv->chan_addrs, 0);
+	rxq->mz = mz;
+
+	priv->rxq[rx_queue_id] = rxq;
+	dev->data->rx_queues[rx_queue_id] = rxq;
+	return 0;
+}
+
+static int
+ethqos_tx_queue_setup(struct rte_eth_dev *dev, uint16_t tx_queue_id,
+		      uint16_t nb_tx_desc, unsigned int socket_id,
+		      const struct rte_eth_txconf *tx_conf)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	struct ethqos_tx_queue *txq;
+	const struct rte_memzone *mz;
+	size_t ring_size;
+
+	RTE_SET_USED(tx_conf);
+
+	if (tx_queue_id >= ETHQOS_MAX_Q) {
+		ETHQOS_PMD_ERR("invalid tx queue id %u, max %u",
+			       tx_queue_id, ETHQOS_MAX_Q);
+		return -EINVAL;
+	}
+
+	txq = rte_zmalloc_socket("ethqos_txq", sizeof(*txq),
+				 RTE_CACHE_LINE_SIZE, socket_id);
+	if (txq == NULL)
+		return -ENOMEM;
+
+	ring_size = nb_tx_desc * sizeof(struct ethqos_desc);
+	mz = rte_eth_dma_zone_reserve(dev, "tx_ring", tx_queue_id, ring_size,
+				      RTE_CACHE_LINE_SIZE, socket_id);
+	if (mz == NULL) {
+		rte_free(txq);
+		return -ENOMEM;
+	}
+	if (ethqos_ring_crosses_4g(mz)) {
+		ETHQOS_PMD_ERR("tx ring crosses a 4 GiB boundary");
+		rte_eth_dma_zone_free(dev, "tx_ring", tx_queue_id);
+		rte_free(txq);
+		return -ENOMEM;
+	}
+
+	txq->sw_ring = rte_zmalloc_socket("ethqos_tx_sw_ring",
+			nb_tx_desc * sizeof(struct rte_mbuf *),
+			RTE_CACHE_LINE_SIZE, socket_id);
+	if (txq->sw_ring == NULL) {
+		rte_eth_dma_zone_free(dev, "tx_ring", tx_queue_id);
+		rte_free(txq);
+		return -ENOMEM;
+	}
 
+	txq->tx_ring = mz->addr;
+	txq->tx_ring_iova = mz->iova;
+	txq->nb_desc = nb_tx_desc;
+	txq->tx_tail = 0;
+	txq->tx_free = 0;
+	txq->port_id = dev->data->port_id;
+	txq->chan_base = (uint8_t *)priv->mac_base +
+		ethqos_dma_chan_base(&priv->chan_addrs, 0);
+	txq->mz = mz;
+
+	priv->txq[tx_queue_id] = txq;
+	dev->data->tx_queues[tx_queue_id] = txq;
 	return 0;
 }
 
+static void
+ethqos_rxq_info_get(struct rte_eth_dev *dev, uint16_t qid,
+		    struct rte_eth_rxq_info *qinfo)
+{
+	struct ethqos_rx_queue *rxq = dev->data->rx_queues[qid];
+
+	qinfo->mp = rxq->mb_pool;
+	qinfo->nb_desc = rxq->nb_desc;
+}
+
+static void
+ethqos_txq_info_get(struct rte_eth_dev *dev, uint16_t qid,
+		    struct rte_eth_txq_info *qinfo)
+{
+	struct ethqos_tx_queue *txq = dev->data->tx_queues[qid];
+
+	qinfo->nb_desc = txq->nb_desc;
+}
+
 static const struct eth_dev_ops ethqos_eth_ops = {
 	.dev_configure		= ethqos_eth_configure,
+	.dev_start		= ethqos_eth_start,
+	.dev_stop		= ethqos_eth_stop,
 	.dev_close		= ethqos_eth_close,
 	.link_update		= ethqos_eth_link_update,
 	.promiscuous_enable	= ethqos_promiscuous_enable,
 	.promiscuous_disable	= ethqos_promiscuous_disable,
 	.mac_addr_set		= ethqos_mac_addr_set,
 	.dev_infos_get		= ethqos_dev_infos_get,
+	.rx_queue_setup		= ethqos_rx_queue_setup,
+	.rx_queue_release	= ethqos_rx_queue_release,
+	.tx_queue_setup		= ethqos_tx_queue_setup,
+	.tx_queue_release	= ethqos_tx_queue_release,
+	.rxq_info_get		= ethqos_rxq_info_get,
+	.txq_info_get		= ethqos_txq_info_get,
 };
 
 /*
@@ -276,23 +972,6 @@ ethqos_mac_addr_init(void *mac_base, struct rte_ether_addr *addr)
 	}
 }
 
-/*
- * Keep the RGMII IO macro clock enabled. Without FUNC_CLK_EN the DMA reset
- * can time out because the PHY clock is missing.
- */
-static void
-ethqos_rgmii_func_clk_en(struct ethqos_priv *priv)
-{
-	void *reg;
-
-	if (priv->rgmii_base == NULL) {
-		ETHQOS_PMD_WARN("RGMII region not mapped, FUNC_CLK_EN not set");
-		return;
-	}
-	reg = (uint8_t *)priv->rgmii_base + RGMII_IO_MACRO_CONFIG;
-	rte_write32(rte_read32(reg) | RGMII_CONFIG_FUNC_CLK_EN, reg);
-}
-
 static int
 ethqos_platform_probe(struct rte_platform_device *pdev)
 {
@@ -356,7 +1035,7 @@ ethqos_platform_probe(struct rte_platform_device *pdev)
 	if (dev->data->mac_addrs == NULL) {
 		ETHQOS_PMD_ERR("probe failed: unable to allocate mac_addrs for %s",
 			       pdev->device.name);
-		rte_free(priv);
+		/* rte_eth_dev_release_port() frees dev_private */
 		rte_eth_dev_release_port(dev);
 		return -ENOMEM;
 	}
@@ -380,7 +1059,7 @@ ethqos_platform_remove(struct rte_platform_device *pdev)
 		return 0;
 
 	ethqos_eth_close(dev);
-	rte_free(dev->data->dev_private);
+	/* frees dev_private and mac_addrs */
 	rte_eth_dev_release_port(dev);
 
 	return 0;
diff --git a/drivers/net/qcom_ethqos/ethqos_regs.h b/drivers/net/qcom_ethqos/ethqos_regs.h
index a1882acd3a..0ac074d858 100644
--- a/drivers/net/qcom_ethqos/ethqos_regs.h
+++ b/drivers/net/qcom_ethqos/ethqos_regs.h
@@ -44,9 +44,16 @@ struct ethqos_chan_addrs {
 /* GMAC_CONFIG bits */
 #define GMAC_CONFIG_IPC			RTE_BIT32(27)
 #define GMAC_CONFIG_ACS			RTE_BIT32(20)
+#define GMAC_CONFIG_PS			RTE_BIT32(15)	/* 1: MII (10/100), 0: GMII (1G) */
+#define GMAC_CONFIG_FES			RTE_BIT32(14)	/* with PS: 1 = 100 Mb/s */
+#define GMAC_CONFIG_DM			RTE_BIT32(13)	/* full duplex */
 #define GMAC_CONFIG_TE			RTE_BIT32(1)
 #define GMAC_CONFIG_RE			RTE_BIT32(0)
 
+/* GMAC_RXQ_CTRL0: queue 0 enable field */
+#define GMAC_RXQ_CTRL0_RXQ0EN_MASK	(0x3u << 0)
+#define GMAC_RXQ_CTRL0_RXQ0EN_GENERIC	(0x2u << 0)	/* DCB/generic */
+
 /* GMAC_PACKET_FILTER bits */
 #define GMAC_PACKET_FILTER_PR		RTE_BIT32(0)
 
@@ -61,16 +68,12 @@ struct ethqos_chan_addrs {
 /* MTL registers                                                     */
 /* ---------------------------------------------------------------- */
 
-#define MTL_CHAN_BASE_ADDR		0x00000d00
-#define MTL_CHAN_BASE_OFFSET		0x40
 #define MTL_RXQ_DMA_MAP0		0x00000c30
 
 static inline uint32_t
 ethqos_mtl_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
 {
-	if (addrs != NULL)
-		return addrs->mtl_chan_base + x * addrs->mtl_chan_stride;
-	return MTL_CHAN_BASE_ADDR + x * MTL_CHAN_BASE_OFFSET;
+	return addrs->mtl_chan_base + x * addrs->mtl_chan_stride;
 }
 
 #define MTL_CHAN_TX_OP_MODE(addrs, x) \
@@ -80,7 +83,6 @@ ethqos_mtl_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
 
 #define MTL_OP_MODE_TSF			RTE_BIT32(1)
 #define MTL_OP_MODE_TXQEN		RTE_BIT32(3)
-#define MTL_OP_MODE_TXQEN_MASK		(0x3u << 2)
 #define MTL_OP_MODE_RSF			RTE_BIT32(5)
 #define MTL_OP_MODE_TQS_MASK		(0x1ffu << 16)
 #define MTL_OP_MODE_TQS_SHIFT		16
@@ -112,15 +114,11 @@ ethqos_mtl_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
 #define DMA_AXI_OSR_MAX			0xf
 
 /* Per-channel DMA registers */
-#define DMA_CHAN_BASE_ADDR		0x00001100
-#define DMA_CHAN_BASE_OFFSET		0x80
 
 static inline uint32_t
 ethqos_dma_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
 {
-	if (addrs != NULL)
-		return addrs->dma_chan_base + x * addrs->dma_chan_stride;
-	return DMA_CHAN_BASE_ADDR + x * DMA_CHAN_BASE_OFFSET;
+	return addrs->dma_chan_base + x * addrs->dma_chan_stride;
 }
 
 /*
@@ -134,7 +132,6 @@ ethqos_dma_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
 #define DMA_CHAN_OFF_TX_BASE_ADDR	0x14
 #define DMA_CHAN_OFF_RX_BASE_ADDR_HI	0x18
 #define DMA_CHAN_OFF_RX_BASE_ADDR	0x1c
-#define DMA_CHAN_OFF_RX_END_ADDR_HI	0x24
 #define DMA_CHAN_OFF_TX_END_ADDR	0x20
 #define DMA_CHAN_OFF_RX_END_ADDR	0x28
 #define DMA_CHAN_OFF_TX_RING_LEN	0x2c
@@ -146,27 +143,30 @@ ethqos_dma_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
 
 /* DMA_CHAN_CONTROL / TX / RX control bits */
 #define DMA_CONTROL_PBLX8		RTE_BIT32(16)
+#define DMA_CONTROL_DSL_SHIFT		18
+#define DMA_CONTROL_DSL_MASK		(0x7u << DMA_CONTROL_DSL_SHIFT)
 #define DMA_CONTROL_ST			RTE_BIT32(0)
 #define DMA_CONTROL_RPF			RTE_BIT32(31)
 #define DMA_CONTROL_SR			RTE_BIT32(0)
-#define DMA_CONTROL_PBL_SHIFT		16
-#define DMA_CONTROL_PBL_MASK		(0x3fu << DMA_CONTROL_PBL_SHIFT)
 #define DMA_CONTROL_RBSZ_SHIFT		1
 #define DMA_CONTROL_RBSZ_MASK		(0x3fffu << DMA_CONTROL_RBSZ_SHIFT)
 
 /* DMA_CHAN_STATUS bits */
-#define DMA_CHAN_STATUS_TI		RTE_BIT32(0)
-#define DMA_CHAN_STATUS_RI		RTE_BIT32(6)
 #define DMA_CHAN_STATUS_RBU		RTE_BIT32(7)
 
 /*
  * The Shikra EMAC is not DMA-coherent: CPU writes to descriptors must be
  * cleaned to the point of coherency before the DMA reads them, and lines must
- * be invalidated before the CPU reads DMA write-back.
+ * be invalidated before the CPU reads DMA write-back. Ownership is per
+ * descriptor but cache maintenance is per line, so each descriptor sits in its
+ * own cache line: a clean or invalidate then never touches a neighbouring
+ * descriptor the DMA owns. The 16-byte descriptors are spaced 64 bytes apart
+ * by the descriptor skip length (DSL) field of DMA_CHAN_CONTROL, which counts
+ * bus-width words skipped after each descriptor: 6 words of 8 bytes on the
+ * 64-bit bus. The ring base is 64-byte aligned.
  */
 #define ETHQOS_CACHE_LINE		64
-/* 16-byte descriptors, four per cache line; the ring base is 64-byte aligned */
-#define ETHQOS_DESCS_PER_LINE		(ETHQOS_CACHE_LINE / 16)
+#define ETHQOS_DMA_DSL			6
 
 /*
  * Cache maintenance for a non-coherent DMA (arm64 only, see meson.build).
@@ -200,7 +200,7 @@ static inline void
 ethqos_dcache_inval_line(const void *addr)
 {
 	asm volatile("dc civac, %0" : : "r"(addr) : "memory");
-	rte_io_rmb();
+	asm volatile("dsb sy" : : : "memory");
 }
 
 /* ---------------------------------------------------------------- */
@@ -209,7 +209,6 @@ ethqos_dcache_inval_line(const void *addr)
 
 /* TDES2 (read format) */
 #define TDES2_BUFFER1_SIZE_MASK		0x3fffu
-#define TDES2_INTERRUPT_ON_COMPLETION	RTE_BIT32(31)
 
 /* TDES3 (read format) */
 #define TDES3_PACKET_SIZE_MASK		0x7fffu
@@ -223,7 +222,6 @@ ethqos_dcache_inval_line(const void *addr)
 #define TDES3_ERROR_SUMMARY		RTE_BIT32(15)
 #define TDES3_LAST_DESCRIPTOR		RTE_BIT32(28)
 #define TDES3_FIRST_DESCRIPTOR		RTE_BIT32(29)
-#define TDES3_CONTEXT_TYPE		RTE_BIT32(30)
 #define TDES3_OWN			RTE_BIT32(31)
 
 /* ---------------------------------------------------------------- */
@@ -240,8 +238,6 @@ ethqos_dcache_inval_line(const void *addr)
 /* RDES3 (write-back format) */
 #define RDES3_PACKET_SIZE_MASK		0x7fffu
 #define RDES3_ERROR_SUMMARY		RTE_BIT32(15)
-#define RDES3_OVERFLOW_ERROR		RTE_BIT32(21)
-#define RDES3_CRC_ERROR			RTE_BIT32(24)
 #define RDES3_LAST_DESCRIPTOR		RTE_BIT32(28)
 #define RDES3_FIRST_DESCRIPTOR		RTE_BIT32(29)
 #define RDES3_CONTEXT_DESCRIPTOR	RTE_BIT32(30)
diff --git a/drivers/net/qcom_ethqos/ethqos_rxtx.c b/drivers/net/qcom_ethqos/ethqos_rxtx.c
index fd3d339985..22f5c29952 100644
--- a/drivers/net/qcom_ethqos/ethqos_rxtx.c
+++ b/drivers/net/qcom_ethqos/ethqos_rxtx.c
@@ -18,6 +18,16 @@
 /* MDIO busy-poll bound, matching ethqos_mdio.c (10000 x 1 us) */
 #define ETHQOS_MDIO_TIMEOUT_US		10000
 
+/* Index of the TX descriptor the DMA is working on: everything before it is sent. */
+static inline uint16_t
+ethqos_tx_dma_slot(struct ethqos_tx_queue *txq)
+{
+	uint32_t cur = rte_read32((uint8_t *)txq->chan_base + DMA_CHAN_OFF_CURTXD);
+
+	return (uint16_t)(((cur - (uint32_t)txq->tx_ring_iova) /
+			   sizeof(struct ethqos_desc)) % txq->nb_desc);
+}
+
 /*
  * MDIO clause-22 read. Uses the GMAC4 opcode and the address/register field
  * layout from dwmac4_core.c. The CSR clock divider is left at zero.
@@ -92,3 +102,309 @@ ethqos_mdio_write(void *mac_base, uint16_t mdio_addr, uint16_t phyreg,
 	if (timeout == 0)
 		ETHQOS_PMD_ERR("MDIO busy timeout after write");
 }
+
+/*
+ * Clean 'cnt' descriptors from slot 'first', wrapping at the end of the ring.
+ * Every descriptor owns its cache line, so this touches no other descriptor.
+ */
+static void
+ethqos_clean_desc_range(struct ethqos_desc *ring, uint16_t nb_desc,
+			uint16_t first, uint16_t cnt)
+{
+	while (cnt) {
+		uint16_t run = RTE_MIN((uint16_t)(nb_desc - first), cnt);
+
+		ethqos_dcache_clean(&ring[first], run * sizeof(struct ethqos_desc));
+		first = (first + run) % nb_desc;
+		cnt -= run;
+	}
+}
+
+/*
+ * Refill 'cleaned_cnt' RX descriptors starting at rx_refill. Mbufs are
+ * allocated in bulk, descriptors are written, and the refilled descriptors
+ * are cleaned together. Each descriptor has its own cache line, so the clean
+ * cannot overwrite a descriptor the DMA owns. The DMA doorbell moves to the
+ * last descriptor handed back. Returns the number refilled; a short count means the mbuf pool
+ * ran out, and the remaining slots are retried on the next burst.
+ */
+static uint16_t
+ethqos_refill_rx_ring(struct ethqos_rx_queue *rxq, uint16_t cleaned_cnt)
+{
+	struct rte_mbuf *m[ETHQOS_RX_BUNDLE];
+	uint16_t first = rxq->rx_refill;
+	uint16_t i = first;
+	uint16_t j;
+	uint16_t k = ETHQOS_RX_BUNDLE;
+
+	for (j = 0; j < cleaned_cnt; j++) {
+		struct ethqos_desc *desc = &rxq->rx_ring[i];
+		struct rte_mbuf *mb;
+		uint64_t iova;
+
+		/* bulk allocation, sized to the descriptors still to refill */
+		if (k == ETHQOS_RX_BUNDLE) {
+			uint16_t m_cnt = RTE_MIN(cleaned_cnt - j, ETHQOS_RX_BUNDLE);
+
+			if (rte_pktmbuf_alloc_bulk(rxq->mb_pool, m, m_cnt)) {
+				rxq->data->rx_mbuf_alloc_failed += m_cnt;
+				break;
+			}
+			k = 0;
+		}
+		mb = m[k++];
+
+		rxq->sw_ring[i] = mb;
+		/* drop stale CPU lines over the buffer the DMA is about to write */
+		ethqos_dcache_flush(rte_pktmbuf_mtod(mb, void *),
+				    rte_pktmbuf_data_room_size(rxq->mb_pool) -
+				    RTE_PKTMBUF_HEADROOM);
+
+		/* full 36-bit buffer address: the mbufs live above 4 GiB */
+		iova = rte_pktmbuf_iova(mb);
+		desc->des[0] = (uint32_t)iova;
+		desc->des[1] = (uint32_t)(iova >> 32);
+		desc->des[2] = 0;
+		rte_io_wmb();
+		desc->des[3] = RDES3_OWN | RDES3_BUFFER1_VALID_ADDR |
+			       RDES3_INT_ON_COMPLETION_EN;
+
+		i = (i + 1) % rxq->nb_desc;
+	}
+
+	/* the DMA must see the refilled descriptors before the doorbell moves */
+	ethqos_clean_desc_range(rxq->rx_ring, rxq->nb_desc, first, j);
+
+	rxq->rx_refill = i;
+
+	if (j > 0) {
+		uint16_t last = (i + rxq->nb_desc - 1) % rxq->nb_desc;
+		uint64_t tail_iova = rxq->rx_ring_iova +
+			(uint64_t)last * sizeof(struct ethqos_desc);
+
+		/*
+		 * Clear RBU if the DMA suspended on an unavailable descriptor. This
+		 * is a write, not a status read: a register read stalls the core.
+		 * The DMA only suspends after it has used every slot refilled so
+		 * far, so the burst that refills again is where RBU is cleared.
+		 */
+		rte_write32(DMA_CHAN_STATUS_RBU,
+			    (uint8_t *)rxq->chan_base + DMA_CHAN_OFF_STATUS);
+
+		/*
+		 * The doorbell is the last descriptor handed back. Writing the
+		 * refill index instead would make RXTAIL equal CURRXD, which the
+		 * DMA treats as an empty ring. Only the low 32 bits are written: the
+		 * upper bits come from the ring base, so the ring must not cross a
+		 * 4 GiB boundary (checked in queue setup).
+		 */
+		rte_write32((uint32_t)tail_iova,
+			    (uint8_t *)rxq->chan_base + DMA_CHAN_OFF_RX_END_ADDR);
+	}
+
+	return j;
+}
+
+uint16_t
+ethqos_rx_pkt_burst_nc(void *rx_queue, struct rte_mbuf **rx_pkts,
+		       uint16_t nb_pkts)
+{
+	struct ethqos_rx_queue *rxq = rx_queue;
+	uint16_t nb_rx = 0;
+	uint16_t tail = rxq->rx_tail;
+	uint16_t pending;
+
+	while (nb_rx < nb_pkts) {
+		struct ethqos_desc *desc = &rxq->rx_ring[tail];
+		struct rte_mbuf *rxm;
+		uint32_t des1, des3;
+		uint32_t pkt_len;
+
+		/* slot is waiting for a refill (mbuf allocation failed) */
+		if (rxq->sw_ring[tail] == NULL)
+			break;
+
+		/*
+		 * Shikra is not DMA-coherent: drop the CPU copy of the descriptor
+		 * line before reading the DMA write-back.
+		 */
+		ethqos_dcache_inval_line(desc);
+		des3 = rte_read32_relaxed(&desc->des[3]);
+
+		if (des3 & RDES3_OWN)
+			break;
+
+		/* do not read des[1] ahead of the OWN check on des[3] */
+		rte_io_rmb();
+		des1 = rte_read32_relaxed(&desc->des[1]);
+
+		if (des3 & (RDES3_CONTEXT_DESCRIPTOR | RDES3_ERROR_SUMMARY)) {
+			/* not a frame to deliver: free its buffer, refill allocates a new one */
+			if (des3 & RDES3_ERROR_SUMMARY)
+				rxq->rx_errors++;
+			rte_pktmbuf_free(rxq->sw_ring[tail]);
+			rxq->sw_ring[tail] = NULL;
+			tail = (tail + 1) % rxq->nb_desc;
+			continue;
+		}
+
+		rxm = rxq->sw_ring[tail];
+		rxq->sw_ring[tail] = NULL;
+		pkt_len = des3 & RDES3_PACKET_SIZE_MASK;
+
+		/* drop stale CPU lines over the received payload */
+		ethqos_dcache_flush((uint8_t *)rxm->buf_addr + RTE_PKTMBUF_HEADROOM,
+				    pkt_len);
+
+		rxm->data_off = RTE_PKTMBUF_HEADROOM;
+		rxm->pkt_len = pkt_len;
+		rxm->data_len = pkt_len;
+		rxm->port = rxq->port_id;
+		rxm->nb_segs = 1;
+		rxm->next = NULL;
+		rxm->ol_flags = 0;
+
+		if (des1 & RDES1_IPV4_HEADER)
+			rxm->ol_flags |= (des1 & RDES1_IP_HDR_ERROR) ?
+				RTE_MBUF_F_RX_IP_CKSUM_BAD :
+				RTE_MBUF_F_RX_IP_CKSUM_GOOD;
+		if ((des1 & (RDES1_IPV4_HEADER | RDES1_IPV6_HEADER)) &&
+		    !(des1 & RDES1_IP_CSUM_BYPASSED))
+			rxm->ol_flags |= (des1 & RDES1_IP_CSUM_ERROR) ?
+				RTE_MBUF_F_RX_L4_CKSUM_BAD :
+				RTE_MBUF_F_RX_L4_CKSUM_GOOD;
+
+		rx_pkts[nb_rx++] = rxm;
+		rxq->rx_packets++;
+		rxq->rx_bytes += pkt_len;
+
+		tail = (tail + 1) % rxq->nb_desc;
+	}
+
+	rxq->rx_tail = tail;
+
+	/* refill what was consumed, plus any slots a failed allocation left pending */
+	pending = (tail + rxq->nb_desc - rxq->rx_refill) % rxq->nb_desc;
+	if (pending)
+		ethqos_refill_rx_ring(rxq, pending);
+
+	return nb_rx;
+}
+
+/*
+ * Reclaim sent TX frames in bulk, up to the descriptor the DMA is working on.
+ * Everything before that slot has been transmitted.
+ */
+static uint16_t
+ethqos_clean_tx_ring(struct ethqos_tx_queue *txq)
+{
+	struct rte_mbuf *m[ETHQOS_TX_BUNDLE];
+	uint16_t hwci = ethqos_tx_dma_slot(txq);
+	uint16_t i = txq->tx_free;
+	uint16_t n = 0;
+	uint16_t total = 0;
+
+	while (i != hwci && txq->sw_ring[i] != NULL) {
+		ethqos_dcache_inval_line(&txq->tx_ring[i]);
+		if (rte_read32_relaxed(&txq->tx_ring[i].des[3]) & TDES3_ERROR_SUMMARY)
+			txq->tx_errors++;
+
+		m[n++] = txq->sw_ring[i];
+		txq->sw_ring[i] = NULL;
+		if (n == ETHQOS_TX_BUNDLE) {
+			rte_pktmbuf_free_bulk(m, n);
+			total += n;
+			n = 0;
+		}
+		i = (i + 1) % txq->nb_desc;
+	}
+
+	if (n) {
+		rte_pktmbuf_free_bulk(m, n);
+		total += n;
+	}
+	txq->tx_free = i;
+	return total;
+}
+
+uint16_t
+ethqos_tx_pkt_burst_nc(void *tx_queue, struct rte_mbuf **tx_pkts,
+		       uint16_t nb_pkts)
+{
+	struct ethqos_tx_queue *txq = tx_queue;
+	uint16_t nb_tx = 0;	/* frames posted to the ring */
+	uint16_t i = 0;		/* mbufs consumed from tx_pkts */
+	uint16_t first = txq->tx_tail;
+	uint16_t tail = first;
+
+	ethqos_clean_tx_ring(txq);
+
+	/*
+	 * Keep one slot free: if tail caught up with tx_free the doorbell would
+	 * equal the DMA's current descriptor, which it treats as an empty ring,
+	 * and nothing would ever be reclaimed.
+	 */
+	nb_pkts = RTE_MIN(nb_pkts, (uint16_t)((txq->tx_free + txq->nb_desc -
+					       txq->tx_tail - 1) % txq->nb_desc));
+
+	while (i < nb_pkts) {
+		struct ethqos_desc *desc;
+		struct rte_mbuf *txm = tx_pkts[i];
+		uint32_t tdes3;
+		uint64_t iova;
+
+		/* a short return means "ring full", so drop the frame instead */
+		if (unlikely(txm->nb_segs != 1)) {
+			ETHQOS_PMD_ERR("multi-segment mbuf not supported, dropping");
+			rte_pktmbuf_free(txm);
+			txq->tx_errors++;
+			i++;
+			continue;
+		}
+
+		/* ring full: this slot still holds a frame the DMA has not finished */
+		if (txq->sw_ring[tail] != NULL)
+			break;
+
+		desc = &txq->tx_ring[tail];
+
+		/* the CPU-written payload must reach memory before the DMA reads it */
+		ethqos_dcache_clean(rte_pktmbuf_mtod(txm, void *),
+				    rte_pktmbuf_data_len(txm));
+
+		iova = rte_pktmbuf_iova(txm);
+		desc->des[0] = (uint32_t)iova;
+		desc->des[1] = (uint32_t)(iova >> 32);
+		desc->des[2] = rte_pktmbuf_data_len(txm) & TDES2_BUFFER1_SIZE_MASK;
+
+		tdes3 = rte_pktmbuf_pkt_len(txm) & TDES3_PACKET_SIZE_MASK;
+		tdes3 |= TDES3_FIRST_DESCRIPTOR | TDES3_LAST_DESCRIPTOR;
+		if (txm->ol_flags & (RTE_MBUF_F_TX_IP_CKSUM | RTE_MBUF_F_TX_L4_MASK))
+			tdes3 |= (TX_CIC_FULL << TDES3_CHECKSUM_INSERTION_SHIFT);
+
+		txq->sw_ring[tail] = txm;
+
+		rte_io_wmb();
+		desc->des[3] = tdes3 | TDES3_OWN;
+
+		txq->tx_packets++;
+		txq->tx_bytes += rte_pktmbuf_pkt_len(txm);
+
+		tail = (tail + 1) % txq->nb_desc;
+		nb_tx++;
+		i++;
+	}
+
+	if (nb_tx > 0) {
+		uint64_t tail_iova = txq->tx_ring_iova +
+			(uint64_t)tail * sizeof(struct ethqos_desc);
+
+		/* the written descriptors are cleaned together, then the doorbell moves */
+		ethqos_clean_desc_range(txq->tx_ring, txq->nb_desc, first, nb_tx);
+		txq->tx_tail = tail;
+		rte_write32((uint32_t)tail_iova,
+			    (uint8_t *)txq->chan_base + DMA_CHAN_OFF_TX_END_ADDR);
+	}
+
+	return i;
+}
-- 
2.43.0

