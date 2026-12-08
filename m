Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8F6606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j848C1hM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S2jawTRd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 51AB9406B7;
	Wed,  9 Dec 2026 12:05:58 +0100 (CET)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by mails.dpdk.org (Postfix) with ESMTPS id 1A87640EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:33:01 +0100 (CET)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B87ODND1432276 for <dev@dpdk.org>; Tue, 8 Dec 2026 08:33:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=NUG5kWgig/5
 vCtOtxW+G4fO3KnkbBu8kK3dlx1Nxh8M=; b=j848C1hMIHcenDv+YK5g0MXqAuE
 SMVB00t32+Kce2ULQEIznyBUI4tuqri8a8VmFVCDWwxehehgJKz7wRQYgtw1QFRU
 Z8aLuQcPFH5EC2YAoVitIqBtgR9MqKym1WzupKMSwFTdy3HYRIi0wkBo5mMc0BD5
 yiuMo62YjM+gwnEKxrQ319liOG2fUH8Q6h1YWdAXnt4rV7vNAwv0PT+8PuakVT8u
 hgR6quq1fCEyXiYgytTvfw7fQPGz1gMRnpDvI3PoqNg5OtqP43YTWRo2hWFHREgP
 8ZLex2JTQvh8x/0TQt86PVwbejaYn2+N47wT2Lhfr8kDe11Z7WET97w16Kw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp88mw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 08:33:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso5310179eec.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796718780; x=1797323580; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NUG5kWgig/5vCtOtxW+G4fO3KnkbBu8kK3dlx1Nxh8M=;
 b=S2jawTRdy0pX4SC+vizzHUm80DjvcLk6L8/kquy/5Y9jYsnAuRNGtZQbZpDKItqiLZ
 vgmENzE4CQuYIO0fZvqYjlBpHprWu/xWYXDnHMTjwSlL5gTjci5emsDap0hj0sjx0jNi
 AjhEz+F03nG83AtF8KFKfvv6V1zpRM+BBuyHcq6k95/kpLN/Bg+Kr1Whkq+CrHpyMVRh
 uwpdvWEUNU1mR2Q7DQY17QkrtQ64z51kAkk3xRRyqVdsA/iS0PFkcQnXikpEc4Yk9lOk
 1WVtnLuBpassPhvyMvijq/QL+S3iu8Jv7gMliYqcdN5y2tGJBMtE+iZDV59Z1WqKmxVJ
 w31w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718780; x=1797323580;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NUG5kWgig/5vCtOtxW+G4fO3KnkbBu8kK3dlx1Nxh8M=;
 b=srCpMK/7KQ4y6G9KF5aeZGi3T3g+b6E8YHXmgtPMncjX+9F1q8bCGABLnpZjEVMKsH
 w7yVqkR5eHiGwD25gnQhFFkM2J+jZRLW9mjkBssVAIBjNLQXydd+RDw2MiSbj1CVfWTZ
 wPJDZuc7QeOZ6z0oVuHmhQlqH1oxhWRPOjFCbtowtlJa1RCLSKfR1SEtHVEewk3+vwAJ
 J2eYVVlj2S9R/trdKyDcClhRsUo8kahXLBAQvAf3kak3dPFmScWYSuKI6iGAFypVvP59
 FuapLztA17Z+4HTiX+1sJgaQ6puKy7nYzljLby+63Bbo7O3LAuH6htUYXdGPzxpbbd7k
 yHMQ==
X-Gm-Message-State: AB4q+uGlvVxMyF9yobppy2lRJV8s3sl4dhTZYlwGY24LCR5k/tO4qYP1
 00sProgeFHlE7583JmZAQoZPRYKHOsL1f3WWpuurngvVP1iW7wOz9DnF13jHe3h6yuLkjXsXafa
 Gh2w8FVV5a+ooGtnu2YOFngz2ihPETM+um/X+V3fE0mFYqj8dBdUO4Q==
X-Gm-Gg: AZFdTZc7+3kH0sepDzlv2Y10/QzCtYCeKW2HUqvfNE0qCSMhfdYRBQvyT8ZX4drx7fh
 uoIZo04lgM4x+MLJYl6s7+jVNerzqmnyFj9F6W3A+lkVgoq2OPDukybnWM9KWld4Xf7gxtVkyvQ
 EbwqalmSigIh76luuPNw0cCkRP6axutEU1pE2h7fMmdk2g4Wt6eF0PjBhs/57IMXR3QmgFmEsTq
 ydsX32LETzQiHnrq3/AXQTkOq1rwpic2/QD8swaGNQgleUgKIJgMfxAfNER3MBozyk7ut8GELAC
 meh/G8vWShKZjFYwovLbSVvfaDuU6VcgDTTrqZzXNNYCBdYygKwsC4X4QvVp71lxZXYVnKcBwod
 i/b3FlAAbxhHlN92khwmRfY05hsU+0SIUJS73QMVIkVc4wStNL6esqjmy3S3mQgurR4Ka3Cg=
X-Received: by 2002:a05:7301:53c3:b0:387:7179:2219 with SMTP id
 5a478bee46e88-387717922fbmr8790410eec.33.1796718779265; 
 Tue, 08 Dec 2026 00:32:59 -0800 (PST)
X-Received: by 2002:a05:7301:53c3:b0:387:7179:2219 with SMTP id
 5a478bee46e88-387717922fbmr8790384eec.33.1796718778618; 
 Tue, 08 Dec 2026 00:32:58 -0800 (PST)
Received: from hu-pkiran-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd32sm48045702eec.9.2026.12.08.00.32.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:32:58 -0800 (PST)
From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
X-Google-Original-From: Kiran Patchala <pkiran@qti.qualcomm.com>
To: dev@dpdk.org
Cc: Kiran Patchala <kiran.patchala@oss.qualcomm.com>,
 Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Subject: [PATCH v2 2/5] net/qcom_ethqos: add link,
 promiscuous and MAC address ops
Date: Tue,  8 Dec 2026 14:02:35 +0530
Message-Id: <20261208083238.1127320-3-pkiran@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX1+GIjFaemgDg
 mohCGvrenEBo6WQKdUP3s44K6kvkN8q4KR9B0O3qK1OkOa9yG8ZsZBi0/ILUnzQnzYbF8J3HS5Q
 SWyoX/ZcivsAovmneL/RU76FmCMKj5s=
X-Proofpoint-GUID: qVEXp5wfC8DBGNCT9zuay9iQd1zMmxtF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX2DJTBz8t9Nib
 k/oNwWlThirzpvDg1cP6+rEBTBandE7xeAiMXswSFB5D9ep6cZfm459Why5mz4/ONYKGiBDYQ+u
 X1UWmjt/HfczZvooM2x/RF6kLuw3+AtMVzYjzfpilK8Sru1UVGh2qw/6HGFh71XYL9gIuq7aDzZ
 i0fLDGV6o/l0hMcaY3PMPPS+no7QcdK/3Ud/SkRwiZdg+uetUXiJorbrQcOxX+b7oV2PdJ1B3bs
 2vHxRUHU5x3M1W6prQ7ehpnHuzBktykPwpYVizpbdTdUIgrK0CA4vH80lQKmeiRby8shcAODSPR
 ErHpjIMNN5Ij+RSIwlSpVBQk4mw3Yk/dmZx1Lx/xXv1nlNmr12TV01/QECbTeYgPtaiKEJECVEs
 DLwdUCSb9/pJQzoIOBJTdnHQnSGregBv8t8+xkKbp0w46YCmFJJBL3efpGV1qb45xGKCvGK5yQO
 9pQeAEb6ikH78V2pC+A==
X-Proofpoint-ORIG-GUID: qVEXp5wfC8DBGNCT9zuay9iQd1zMmxtF
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17c0bc cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=y1GTDuwWvaSD_jk9NsAA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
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

Add clause-22 MDIO read and write helpers using the GMAC4 opcode and
address layout, and use them to implement link_update. The link state
and the speed and duplex are read from the DP83867 PHY status register,
falling back to BMSR if PHYSTS does not respond.

Also add promiscuous_enable, promiscuous_disable and mac_addr_set.

Co-developed-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
---
 drivers/net/qcom_ethqos/ethqos.h        |   6 ++
 drivers/net/qcom_ethqos/ethqos_ethdev.c | 119 +++++++++++++++++++++++-
 drivers/net/qcom_ethqos/ethqos_rxtx.c   |  94 +++++++++++++++++++
 drivers/net/qcom_ethqos/meson.build     |   1 +
 4 files changed, 217 insertions(+), 3 deletions(-)
 create mode 100644 drivers/net/qcom_ethqos/ethqos_rxtx.c

diff --git a/drivers/net/qcom_ethqos/ethqos.h b/drivers/net/qcom_ethqos/ethqos.h
index 58fb6a53fb..99a2b21a43 100644
--- a/drivers/net/qcom_ethqos/ethqos.h
+++ b/drivers/net/qcom_ethqos/ethqos.h
@@ -78,4 +78,10 @@ struct ethqos_priv {
 	struct rte_eth_stats	stats;
 };
 
+/* ethqos_rxtx.c */
+uint16_t ethqos_mdio_read(void *mac_base, uint16_t mdio_addr,
+			  uint16_t phyreg);
+void ethqos_mdio_write(void *mac_base, uint16_t mdio_addr,
+		       uint16_t phyreg, uint16_t phydata);
+
 #endif /* _ETHQOS_H_ */
diff --git a/drivers/net/qcom_ethqos/ethqos_ethdev.c b/drivers/net/qcom_ethqos/ethqos_ethdev.c
index 73d07f324f..bbf744eee8 100644
--- a/drivers/net/qcom_ethqos/ethqos_ethdev.c
+++ b/drivers/net/qcom_ethqos/ethqos_ethdev.c
@@ -104,6 +104,93 @@ ethqos_eth_close(struct rte_eth_dev *dev)
 	return 0;
 }
 
+/*
+ * Link state. The DP83867 BMSR link bit is latched low, so BMSR is read twice
+ * to clear the latch. The live link state and the speed and duplex come from
+ * PHYSTS, which is not latched. BMSR is used only if PHYSTS does not respond.
+ */
+static int
+ethqos_eth_link_update(struct rte_eth_dev *dev, int wait_to_complete)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	struct rte_eth_link link;
+	uint16_t bmsr, physts;
+
+	RTE_SET_USED(wait_to_complete);
+
+	memset(&link, 0, sizeof(link));
+
+	/* the first read clears the latched link bit */
+	(void)ethqos_mdio_read(priv->mac_base, ETHQOS_MDIO_ADDR, ETHQOS_MII_BMSR);
+	bmsr = ethqos_mdio_read(priv->mac_base, ETHQOS_MDIO_ADDR, ETHQOS_MII_BMSR);
+	physts = ethqos_mdio_read(priv->mac_base, ETHQOS_MDIO_ADDR, DP83867_PHYSTS);
+
+	if (physts != 0xffff)
+		priv->link_up = !!(physts & DP83867_PHYSTS_LINK_BIT);
+	else
+		priv->link_up = !!(bmsr & ETHQOS_MII_BMSR_LSTATUS);
+	link.link_status = priv->link_up;
+
+	if (physts != 0xffff && priv->link_up) {
+		uint16_t spd = physts & DP83867_PHYSTS_SPEED_MASK;
+
+		if (spd == DP83867_PHYSTS_SPEED_1G)
+			link.link_speed = RTE_ETH_SPEED_NUM_1G;
+		else if (spd == DP83867_PHYSTS_SPEED_100M)
+			link.link_speed = RTE_ETH_SPEED_NUM_100M;
+		else
+			link.link_speed = RTE_ETH_SPEED_NUM_10M;
+
+		link.link_duplex = (physts & DP83867_PHYSTS_DUPLEX_BIT) ?
+			RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
+	} else {
+		link.link_speed = RTE_ETH_SPEED_NUM_1G;
+		link.link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
+	}
+
+	link.link_autoneg = RTE_ETH_LINK_AUTONEG;
+
+	return rte_eth_linkstatus_set(dev, &link);
+}
+
+static int
+ethqos_promiscuous_enable(struct rte_eth_dev *dev)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	void *filter_reg = (uint8_t *)priv->mac_base + GMAC_PACKET_FILTER;
+
+	rte_write32(rte_read32(filter_reg) | GMAC_PACKET_FILTER_PR, filter_reg);
+
+	return 0;
+}
+
+static int
+ethqos_promiscuous_disable(struct rte_eth_dev *dev)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+	void *filter_reg = (uint8_t *)priv->mac_base + GMAC_PACKET_FILTER;
+
+	rte_write32(rte_read32(filter_reg) & ~GMAC_PACKET_FILTER_PR, filter_reg);
+
+	return 0;
+}
+
+static int
+ethqos_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *addr)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+
+	rte_ether_addr_copy(addr, &priv->mac_addr);
+
+	rte_write32(addr->addr_bytes[0] | (addr->addr_bytes[1] << 8) |
+		    (addr->addr_bytes[2] << 16) | (addr->addr_bytes[3] << 24),
+		    (uint8_t *)priv->mac_base + GMAC_ADDR_LOW(0));
+	rte_write32(addr->addr_bytes[4] | (addr->addr_bytes[5] << 8),
+		    (uint8_t *)priv->mac_base + GMAC_ADDR_HIGH(0));
+
+	return 0;
+}
+
 static int
 ethqos_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 {
@@ -137,6 +224,10 @@ ethqos_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 static const struct eth_dev_ops ethqos_eth_ops = {
 	.dev_configure		= ethqos_eth_configure,
 	.dev_close		= ethqos_eth_close,
+	.link_update		= ethqos_eth_link_update,
+	.promiscuous_enable	= ethqos_promiscuous_enable,
+	.promiscuous_disable	= ethqos_promiscuous_disable,
+	.mac_addr_set		= ethqos_mac_addr_set,
 	.dev_infos_get		= ethqos_dev_infos_get,
 };
 
@@ -161,6 +252,30 @@ ethqos_dma_addr_bits(void *mac_base)
 	}
 }
 
+/*
+ * Use the address firmware left in GMAC_ADDR_HIGH/LOW(0). If it is not a
+ * valid unicast address, fall back to a random locally administered one so
+ * that ports do not share an address.
+ */
+static void
+ethqos_mac_addr_init(void *mac_base, struct rte_ether_addr *addr)
+{
+	uint32_t lo = rte_read32((uint8_t *)mac_base + GMAC_ADDR_LOW(0));
+	uint32_t hi = rte_read32((uint8_t *)mac_base + GMAC_ADDR_HIGH(0));
+
+	addr->addr_bytes[0] = lo & 0xff;
+	addr->addr_bytes[1] = (lo >> 8) & 0xff;
+	addr->addr_bytes[2] = (lo >> 16) & 0xff;
+	addr->addr_bytes[3] = (lo >> 24) & 0xff;
+	addr->addr_bytes[4] = hi & 0xff;
+	addr->addr_bytes[5] = (hi >> 8) & 0xff;
+
+	if (!rte_is_valid_assigned_ether_addr(addr)) {
+		rte_eth_random_addr(addr->addr_bytes);
+		ETHQOS_PMD_WARN("no valid MAC address set by firmware, using a random one");
+	}
+}
+
 /*
  * Keep the RGMII IO macro clock enabled. Without FUNC_CLK_EN the DMA reset
  * can time out because the PHY clock is missing.
@@ -184,7 +299,6 @@ ethqos_platform_probe(struct rte_platform_device *pdev)
 	struct rte_eth_dev *dev;
 	struct ethqos_priv *priv;
 	unsigned int dma_bits;
-	unsigned int i;
 
 	if (pdev->num_resource < 1 || pdev->resource[0].mem.addr == NULL) {
 		ETHQOS_PMD_ERR("probe failed: no MMIO resource[0] (MAC/DMA/MTL block)");
@@ -246,8 +360,7 @@ ethqos_platform_probe(struct rte_platform_device *pdev)
 		rte_eth_dev_release_port(dev);
 		return -ENOMEM;
 	}
-	for (i = 0; i < RTE_ETHER_ADDR_LEN; i++)
-		dev->data->mac_addrs[0].addr_bytes[i] = 0x02;
+	ethqos_mac_addr_init(priv->mac_base, &dev->data->mac_addrs[0]);
 	rte_ether_addr_copy(&dev->data->mac_addrs[0], &priv->mac_addr);
 
 	dev->dev_ops = &ethqos_eth_ops;
diff --git a/drivers/net/qcom_ethqos/ethqos_rxtx.c b/drivers/net/qcom_ethqos/ethqos_rxtx.c
new file mode 100644
index 0000000000..fd3d339985
--- /dev/null
+++ b/drivers/net/qcom_ethqos/ethqos_rxtx.c
@@ -0,0 +1,94 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 Qualcomm Technologies, Inc.
+ */
+
+#include <rte_branch_prediction.h>
+#include <rte_common.h>
+#include <rte_cycles.h>
+#include <rte_io.h>
+#include <rte_mbuf.h>
+
+#include "ethqos.h"
+#include "ethqos_regs.h"
+#include "ethqos_logs.h"
+
+#define ETHQOS_RX_BUNDLE	32
+#define ETHQOS_TX_BUNDLE	32
+
+/* MDIO busy-poll bound, matching ethqos_mdio.c (10000 x 1 us) */
+#define ETHQOS_MDIO_TIMEOUT_US		10000
+
+/*
+ * MDIO clause-22 read. Uses the GMAC4 opcode and the address/register field
+ * layout from dwmac4_core.c. The CSR clock divider is left at zero.
+ */
+uint16_t
+ethqos_mdio_read(void *mac_base, uint16_t mdio_addr, uint16_t phyreg)
+{
+	void *addr_reg = (uint8_t *)mac_base + GMAC_MDIO_ADDR;
+	void *data_reg = (uint8_t *)mac_base + GMAC_MDIO_DATA;
+	uint32_t value;
+	unsigned int timeout = ETHQOS_MDIO_TIMEOUT_US;
+
+	while ((rte_read32(addr_reg) & MII_BUSY) && timeout > 0) {
+		rte_delay_us(1);
+		timeout--;
+	}
+	if (timeout == 0) {
+		ETHQOS_PMD_ERR("MDIO busy timeout before read");
+		return 0xffff;
+	}
+
+	value = MII_GMAC4_READ | MII_BUSY;
+	value |= ((uint32_t)mdio_addr << MII_ADDR_SHIFT) & MII_ADDR_MASK;
+	value |= ((uint32_t)phyreg << MII_REG_SHIFT) & MII_REG_MASK;
+
+	rte_write32(value, addr_reg);
+
+	timeout = ETHQOS_MDIO_TIMEOUT_US;
+	while ((rte_read32(addr_reg) & MII_BUSY) && timeout > 0) {
+		rte_delay_us(1);
+		timeout--;
+	}
+	if (timeout == 0) {
+		ETHQOS_PMD_ERR("MDIO busy timeout after read");
+		return 0xffff;
+	}
+
+	return (uint16_t)(rte_read32(data_reg) & MII_DATA_MASK);
+}
+
+void
+ethqos_mdio_write(void *mac_base, uint16_t mdio_addr, uint16_t phyreg,
+		  uint16_t phydata)
+{
+	void *addr_reg = (uint8_t *)mac_base + GMAC_MDIO_ADDR;
+	void *data_reg = (uint8_t *)mac_base + GMAC_MDIO_DATA;
+	uint32_t value;
+	unsigned int timeout = ETHQOS_MDIO_TIMEOUT_US;
+
+	while ((rte_read32(addr_reg) & MII_BUSY) && timeout > 0) {
+		rte_delay_us(1);
+		timeout--;
+	}
+	if (timeout == 0) {
+		ETHQOS_PMD_ERR("MDIO busy timeout before write");
+		return;
+	}
+
+	rte_write32(phydata, data_reg);
+
+	value = MII_GMAC4_WRITE | MII_BUSY;
+	value |= ((uint32_t)mdio_addr << MII_ADDR_SHIFT) & MII_ADDR_MASK;
+	value |= ((uint32_t)phyreg << MII_REG_SHIFT) & MII_REG_MASK;
+
+	rte_write32(value, addr_reg);
+
+	timeout = ETHQOS_MDIO_TIMEOUT_US;
+	while ((rte_read32(addr_reg) & MII_BUSY) && timeout > 0) {
+		rte_delay_us(1);
+		timeout--;
+	}
+	if (timeout == 0)
+		ETHQOS_PMD_ERR("MDIO busy timeout after write");
+}
diff --git a/drivers/net/qcom_ethqos/meson.build b/drivers/net/qcom_ethqos/meson.build
index 8c1f03129d..5ab29cead3 100644
--- a/drivers/net/qcom_ethqos/meson.build
+++ b/drivers/net/qcom_ethqos/meson.build
@@ -11,4 +11,5 @@ deps += ['bus_platform']
 
 sources = files(
         'ethqos_ethdev.c',
+        'ethqos_rxtx.c',
 )
-- 
2.43.0

