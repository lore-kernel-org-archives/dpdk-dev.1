Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD1D606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:58:59 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 23333406BB;
	Thu, 24 Dec 2026 03:55:48 +0100 (CET)
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
 by mails.dpdk.org (Postfix) with ESMTPS id 385C0406B7
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:46 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080941t3b1effea
X-QQ-Originating-IP: xjfNfOGT8trxkMrjvZT1Ank9cbUFDIhd0v2S71Zx8J0=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13755993776813560743
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 28/29] net/nse: add UDP tunnel port offload support
Date: Thu, 24 Dec 2026 10:54:31 +0800
Message-Id: <20261224025432.17972-29-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MaHg5zel0g/Xa4tBA6LI2sRXdb46rvhE6JHerwYap/2hxJEn8qt9DqTF
 gDuMk32Tv5dfskpnp7HkaGmHIH90iyFGsyffnlVU3+peFyhf5YhzhGQEaMEVkwEtrCuq+Ar
 D7jknAFbicKtu61Hda+E3bmJnlR12rj8+0kjesauUrU7ck049PhFzTO57tBnp38+svRe3qC
 q1PLmpe7xb2XxZCJqZbD9ah4udtyZzPVsqwOPF3f72Uno3ReeXo2bJnVCrx+mHQ6L7r0Ph9
 /eoT//OBTlmyZM9K2E35Ox2hb0wggYVQ7+6ViAqGrjOo9NPKRFIOKIY9Hse4LZapOWPdk6b
 y1dLFb1XYN2EWvqiAZ3LLCbIqxY6c1emrpOlWa7UwZhADVD/OQCev24d79iu+WWgmqLSLB/
 IbZJmMx8pB73tx8ClO+2X5wNN6cnot06gBTNd3+7MZtMTEoeF4oEDECr9MVkCO4/sY+4j1r
 oogwoYH9dXiv7EGsmGW9Uy9ye2nLNOJLYiRO+nGCc/1KB3fMuasNBrI7eQmAOKh///+TaWo
 ATgmmI0jcYRA+v3ha/f9wLa60LX07+pGOZ3cshpPpjmgnQZSe6NmlO6zUbfuJcrHMtlwiW9
 NphF954v7Sk+h9LHsleuCdJXG33NOv4oL1G4xgBs2bbhuesdjxGxPBoP4U1u5DYwJd9LDJt
 tajwS4q9Bzy1QYol/dIORteHh21/EwyY2Xgwx6b565TF3JhodnN1mON1yNQG8NDoNfRmk4r
 5ZQsdBL0lPLSzrE/3/Q3bLCNOt8yp3Og+AZq9HmPr3LcIsJd2wgUBOghpGtHjDkYjgNAJ77
 iCEVc6JOykYr7n28dpQTFOYDfKrmjttPO+oMzgf6LMb0k6JZEBxb+kKYW9iw+u24i7KyE10
 doBXef5N2JeKjAy0rwXiehlo8JmYcudcRRR7AdrTMzwrt7j5GJfafG5DPggoEyExrQa0f9r
 jTe/+4U1V70nfl5LtvjmFX2gX5dvrcw8EaYa+UIjWCZXcQvucIC60T2jhLWztWir4fB3FOl
 A/2AxNyuHuTAnz4BmAYwSe5YUBHhwcmBOkoWBe331YdYr+p+Wl
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the udp_tunnel_port_add and udp_tunnel_port_del ethdev
callbacks.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/nse.rst      |   1 +
 drivers/net/nse/nse_common.c |   2 +-
 drivers/net/nse/nse_common.h |   2 +
 drivers/net/nse/nse_ethdev.c | 132 +++++++++++++++++++++++++++++++++++
 4 files changed, 136 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 3bb96de009..4c76ac55f8 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -28,6 +28,7 @@ Features
 - Extended statistics
 - VLAN/QinQ stripping and inserting
 - Receiver Side Scaling (RSS)
+- UDP tunnel port offload
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 5df38d5cc8..25c3d84bc5 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -1007,7 +1007,7 @@ static void nse_lan_init_tso_hsb(struct nse_pf *pf)
 	nse_lan_deinit_tso_hsb(pf);
 }
 
-static int
+int
 nse_aq_psr_set_ctrl(struct nse_hw *hw, struct nse_aqc_psr_set_ctrl *cmd_buf)
 {
 	struct nse_aq_desc desc;
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index d09d46380d..650695438c 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -26,6 +26,8 @@ int nse_clean_rq_elem(struct nse_hw *hw, struct nse_rq_event_info *e,
 		      u16 *pending);
 int nse_aq_manage_mac_write(struct nse_hw *hw, const u8 *addr,
 			    u16 wflags, u8 wol_mpe);
+int nse_aq_psr_set_ctrl(struct nse_hw *hw,
+			struct nse_aqc_psr_set_ctrl *cmd_buf);
 int nse_init_hw(struct nse_hw *hw);
 void nse_deinit_hw(struct nse_hw *hw);
 
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 97852bffd1..9ff49ecb1c 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -1473,6 +1473,136 @@ nse_rss_hash_conf_get(struct rte_eth_dev *dev,
 	return 0;
 }
 
+static int
+nse_dev_udp_tunnel_port_add(struct rte_eth_dev *dev,
+			    struct rte_eth_udp_tunnel *udp_tunnel)
+{
+	struct nse_aqc_psr_set_ctrl psr_cmd_buf;
+	struct nse_hw *hw = nse_dev_hw(dev);
+	struct nse_pf *pf = nse_dev_pf(dev);
+	u16 port;
+	int ret = 0;
+
+	if (udp_tunnel == NULL)
+		return -EINVAL;
+
+	port = udp_tunnel->udp_port;
+
+	memset(&psr_cmd_buf, 0, sizeof(psr_cmd_buf));
+
+	psr_cmd_buf.flags = cpu_to_le32(NSE_AQC_PSR_SET_CTRL_FLAG_RPSR |
+					NSE_AQC_PSR_SET_CTRL_FLAG_TPSR);
+	psr_cmd_buf.dis_or_en = 0; /* dis = 0 */
+	psr_cmd_buf.port_or_etype = cpu_to_le16(port);
+
+	switch (udp_tunnel->prot_type) {
+	case RTE_ETH_TUNNEL_TYPE_VXLAN:
+		if (pf->vxlan_port == port)
+			return ret;
+
+		if (pf->vxlan_port) {
+			PMD_DRV_LOG(ERR,
+				    "VXLAN port %d set, not adding port %d",
+				    pf->vxlan_port, port);
+			return -EBUSY;
+		}
+
+		psr_cmd_buf.ctrl_type = NSE_AQC_PSR_CTRL_TYPE_VXLAN_UDP;
+
+		if (nse_aq_psr_set_ctrl(hw, &psr_cmd_buf)) {
+			PMD_DRV_LOG(ERR, "VXLAN port %d fails to set", port);
+			return -EIO;
+		}
+
+		pf->vxlan_port = port;
+		break;
+	case RTE_ETH_TUNNEL_TYPE_GENEVE:
+		if (pf->geneve_port == port)
+			return ret;
+
+		if (pf->geneve_port) {
+			PMD_DRV_LOG(ERR,
+				    "GENEVE port %d set, not adding port %d",
+				    pf->geneve_port, port);
+			return -EBUSY;
+		}
+
+		psr_cmd_buf.ctrl_type = NSE_AQC_PSR_CTRL_TYPE_GENEVE_UDP;
+
+		if (nse_aq_psr_set_ctrl(hw, &psr_cmd_buf)) {
+			PMD_DRV_LOG(ERR, "GENEVE port %d fails to set", port);
+			return -EIO;
+		}
+
+		pf->geneve_port = port;
+		break;
+	default:
+		PMD_DRV_LOG(ERR, "Invalid tunnel type");
+		ret = -EINVAL;
+		break;
+	}
+
+	return ret;
+}
+
+static int
+nse_dev_udp_tunnel_port_del(struct rte_eth_dev *dev,
+			    struct rte_eth_udp_tunnel *udp_tunnel)
+{
+	struct nse_aqc_psr_set_ctrl psr_cmd_buf;
+	struct nse_hw *hw = nse_dev_hw(dev);
+	struct nse_pf *pf = nse_dev_pf(dev);
+	u16 port;
+	int ret = 0;
+
+	if (udp_tunnel == NULL)
+		return -EINVAL;
+
+	port = udp_tunnel->udp_port;
+
+	memset(&psr_cmd_buf, 0, sizeof(psr_cmd_buf));
+
+	psr_cmd_buf.flags = cpu_to_le32(NSE_AQC_PSR_SET_CTRL_FLAG_RPSR |
+					NSE_AQC_PSR_SET_CTRL_FLAG_TPSR);
+	psr_cmd_buf.dis_or_en = 1; /* dis = 1 */
+	psr_cmd_buf.port_or_etype = cpu_to_le16(port);
+
+	switch (udp_tunnel->prot_type) {
+	case RTE_ETH_TUNNEL_TYPE_VXLAN:
+		if (pf->vxlan_port != port) {
+			PMD_DRV_LOG(ERR, "VXLAN port %d not found", port);
+			return -EINVAL;
+		}
+
+		psr_cmd_buf.ctrl_type = NSE_AQC_PSR_CTRL_TYPE_VXLAN_UDP;
+
+		if (nse_aq_psr_set_ctrl(hw, &psr_cmd_buf))
+			PMD_DRV_LOG(ERR, "VXLAN port %d fails to unset", port);
+
+		pf->vxlan_port = 0; /* even fails, clear to 0 */
+		break;
+	case RTE_ETH_TUNNEL_TYPE_GENEVE:
+		if (pf->geneve_port != port) {
+			PMD_DRV_LOG(ERR, "GENEVE port %d not found", port);
+			return -EINVAL;
+		}
+
+		psr_cmd_buf.ctrl_type = NSE_AQC_PSR_CTRL_TYPE_GENEVE_UDP;
+
+		if (nse_aq_psr_set_ctrl(hw, &psr_cmd_buf))
+			PMD_DRV_LOG(ERR, "GENEVE port %d fails to unset", port);
+
+		pf->geneve_port = 0; /* even fails, clear to 0 */
+		break;
+	default:
+		PMD_DRV_LOG(ERR, "Invalid tunnel type");
+		ret = -EINVAL;
+		break;
+	}
+
+	return ret;
+}
+
 void
 nse_set_no_poll(struct nse_hw *hw, bool link_change)
 {
@@ -2991,6 +3121,8 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.promiscuous_disable = nse_promisc_disable,
 	.allmulticast_enable = nse_allmulti_enable,
 	.allmulticast_disable = nse_allmulti_disable,
+	.udp_tunnel_port_add = nse_dev_udp_tunnel_port_add,
+	.udp_tunnel_port_del = nse_dev_udp_tunnel_port_del,
 	.dev_supported_ptypes_get = nse_dev_supported_ptypes_get,
 	.rx_queue_start = nse_rx_queue_start,
 	.rx_queue_stop = nse_rx_queue_stop,
-- 
2.51.0

