Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D0C606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:57:10 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 745BE40620;
	Thu, 24 Dec 2026 03:55:25 +0100 (CET)
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 94EE1402D3
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:22 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080913t7da21fb0
X-QQ-Originating-IP: fmRCf0mN6WzkH7PIa0NHLqH9cMI781HrcaOlnZ83P5I=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2546766713183681641
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 14/29] net/nse: add device lifecycle operations
Date: Thu, 24 Dec 2026 10:54:17 +0800
Message-Id: <20261224025432.17972-15-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MgIODCNUQIvcAjHCC9l+bc+l9ZEZdzZcX/yfDGlrj/PVbaBe44f4yfrT
 DyICGlA0ryfSH7K2g+QvA3JgQiobydFU4mYaY6+aXAyybCHouua6F58ZQXyrZNZR5Gz44b5
 zvABDH/Iw+CDoPRX15rlEUfKdVfCUFRJ3BJUjSbEjgPmgVvf2G/9N1SUA87y//6TdEvUEbL
 WlBXobSHjKVe2IJ1mP1Bzk1L3PJcOX7tXniDJS9Eru5reQO6JJj681LHB2Ob4mdvYVF+rYF
 KYREu5jF+FvEe9YJ6PDP8uFgPikBXYMG9j6wSz9fGm3FfvqCIaLoKb5bpmK6MMBWq7LONFi
 6Rv3V10tcJkF0/FLOU8DHvEv5RwIf+CwjuHzRQIQFMXp+Bx2ZCxFAmh8UmXMI9fHba6F7Ph
 EKB4o6KQQxAhxFO0vks/U1JQkk4yvwtBHdRUMnJEmqoOKLQxCEFpr6MKjM+46Rd/jDkoDlC
 THlVZWaE+GZXJOlRDhqEc0CQBmxGb/GH1y0hzEUmAPZVx5E1xU0kxYxbX4PIXcpo9V6Do3J
 6brBBZek4PzlimKDA/lKWoDg6563G/HFGxGjrAbxMYercb/Dy3O1z2j03JQ4ojeloUyJX5y
 ktVNeG9zZ/q6FhvjJkFrNOfyk+vh7zqB3vvmnSNKErewe8VB7F4HWlaF0LLXairQAQzuzBY
 tDHVzwGItb2ec4sJTrwVSQUhGBmTAOenTTpN9R2kvQ62rIyDjUzwYfmeWMFj+1hiTIDDwdH
 edahd7vpGtvoy+b54J0G7nc0LJRUssym80vn9Aut9IBGX833qNDXH07X+Dxn9xCmYMlynF0
 wAIQglEOD+23I8rUwsbvUfE9xc5YzsvCrSkZ5fnkJipypJl8iMkGm+XUj/0OYqUFQ7Vu/8V
 hHt1tey5HeyJ/P2YsulNTHwTf4JBhUhiSuyWqDyzfImNxXexeZRWn114t/yxHirc7/OqnAx
 OG3RK3/C0adi28m3OHQ0vB5DAmxyJueijbBBhDikdhV9nEi6avmWUBmKElM9BcZ8ez4jyT+
 Bpisdl05jCI1s/eCowjEdi1V71uCw8SFfNIa6364dmMFCgDPDBDU7EMUkmCbz3sZlM4aLva
 g==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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

Add device configure, start, stop and close callbacks and track adapter
state. Configure main VSI RSS hash types, key and lookup table, update
queue vector mappings, and program the maximum receive frame size.

Report device capabilities, queue and descriptor limits, default queue
settings, supported link speeds and firmware version.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   2 +
 doc/guides/nics/nse.rst          |   6 +
 drivers/net/nse/nse_ethdev.c     | 298 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_ethdev.h     |  43 +++++
 drivers/net/nse/nse_lib.c        | 103 ++++++++++-
 drivers/net/nse/nse_lib.h        |   3 +
 drivers/net/nse/nse_type.h       |   3 +
 7 files changed, 457 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index 61f41c945e..07f4d4a380 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -4,5 +4,7 @@
 ; Refer to default.ini for the full list of available PMD features.
 ;
 [Features]
+Speed capabilities   = Y
+FW version           = Y
 Linux                = Y
 x86-64               = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 64c7858bd0..1283db716e 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -7,6 +7,12 @@ NSE Poll Mode Driver
 The NSE PMD (**librte_net_nse**) provides poll mode driver support
 for Wangxun 200G/100G/25G/10G Ethernet NICs.
 
+Features
+--------
+
+- Link speed capabilities
+- Firmware version
+
 Configuration
 -------------
 
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index f5837e7cb7..5259e8f785 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -15,6 +15,7 @@
 #include "nse_common.h"
 #include "nse_ethdev.h"
 #include "nse_lib.h"
+#include "nse_rxtx.h"
 
 #define NSE_HW_DEBUG_MASK_ARG		"hw_debug_mask"
 #define NSE_TIMEOUT_SCALE_ARG		"timeout_scale"
@@ -224,6 +225,9 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	ad->eth_dev = dev;
+	ad->pci_dev = pci_dev;
+
 	hw->hw_addr = (uint8_t *)pci_dev->mem_resource[0].addr;
 	hw->vendor_id = pci_dev->id.vendor_id;
 	hw->device_id = pci_dev->id.device_id;
@@ -256,6 +260,9 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		     hw->fw_ver.build_ver);
 
 	pf->adapter = ad;
+	pf->dev_data = dev->data;
+	pf->adapter_stopped = true;
+
 	ret = nse_init_pf(pf);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "FAIL: init_pf(), ret=%d", ret);
@@ -352,12 +359,90 @@ nse_pci_probe_first(struct rte_pci_device *pci_dev)
 				  nse_dev_init, &ad_init_param);
 }
 
+static int
+nse_dev_configure(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct rte_eth_dev_data *data = dev->data;
+	struct nse_pf *pf = &ad->pf;
+	struct nse_vsi *vsi;
+	int ret = 0;
+
+	vsi = pf->main_vsi;
+	if (!vsi)
+		return -ENODEV;
+
+	if (data->dev_conf.rxmode.mq_mode & RTE_ETH_MQ_RX_RSS_FLAG)
+		data->dev_conf.rxmode.offloads |= RTE_ETH_RX_OFFLOAD_RSS_HASH;
+
+	if (data->nb_rx_queues) {
+		ret = nse_init_rss_for_main_vsi(pf);
+		if (ret) {
+			PMD_DRV_LOG(ERR, "FAIL: init_rss_for_main_vsi()");
+			return -EINVAL;
+		}
+	}
+
+	vsi->num_rxq = data->nb_rx_queues;
+	vsi->num_txq = data->nb_tx_queues;
+
+	nse_vsi_map_rings_to_vectors_default(vsi);
+	return 0;
+}
+
+static int
+nse_dev_stop(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct rte_eth_dev_data *data = dev->data;
+	struct nse_pf *pf = &ad->pf;
+
+	pf->adapter_stopped = true;
+	data->dev_started = 0;
+	return 0;
+}
+
+static int
+nse_dev_start(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct rte_eth_dev_data *data = dev->data;
+	struct nse_vsi *vsi = ad->pf.main_vsi;
+	struct nse_pf *pf = &ad->pf;
+	u32 max_frame_size;
+	int ret;
+
+	if (!vsi)
+		return -ENODEV;
+	if (!pf->adapter_stopped)
+		return 0;
+
+	max_frame_size = data->mtu + NSE_ETH_OVERHEAD;
+	if (max_frame_size > NSE_FRAME_SIZE_MAX)
+		return -EINVAL;
+
+	ret = nse_vsi_cfg_rx_max(vsi, max_frame_size);
+	if (ret)
+		return -EIO;
+
+	pf->adapter_stopped = false;
+	return 0;
+}
+
 static int
 __nse_dev_close(struct rte_eth_dev *dev)
 {
 	struct nse_adapter *ad = dev->data->dev_private;
 	struct nse_hw *hw = &ad->hw;
 	struct nse_pf *pf = &ad->pf;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return 0;
+
+	ret = nse_dev_stop(dev);
+	if (ret)
+		return ret;
 
 	nse_vsi_release_all(pf);
 	nse_clear_interrupt_scheme(pf);
@@ -371,6 +456,213 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+nse_dev_close(struct rte_eth_dev *dev)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+
+	hw->probe_remove_state = NSE_PROBE_REMOVE_STATE_IN_REMOVE;
+	return __nse_dev_close(dev);
+}
+
+static u32
+nse_dev_get_speed_capa(struct nse_hw *hw)
+{
+	struct nse_lmac_phy_info *lpinfo = &hw->port_info->lmac_phy_info;
+	u32 ret = 0;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_10MB)
+		ret |= RTE_ETH_LINK_SPEED_10M;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_100MB)
+		ret |= RTE_ETH_LINK_SPEED_100M;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_1000MB)
+		ret |= RTE_ETH_LINK_SPEED_1G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_2500MB)
+		ret |= RTE_ETH_LINK_SPEED_2_5G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_5GB)
+		ret |= RTE_ETH_LINK_SPEED_5G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_10GB)
+		ret |= RTE_ETH_LINK_SPEED_10G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_20GB)
+		ret |= RTE_ETH_LINK_SPEED_20G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_25GB)
+		ret |= RTE_ETH_LINK_SPEED_25G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_40GB)
+		ret |= RTE_ETH_LINK_SPEED_40G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_50GB)
+		ret |= RTE_ETH_LINK_SPEED_50G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_100GB)
+		ret |= RTE_ETH_LINK_SPEED_100G;
+
+	if (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_200GB)
+		ret |= RTE_ETH_LINK_SPEED_200G;
+
+	if ((lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_400GB) ||
+	    (lpinfo->supported_link_speeds & NSE_ETH_LINK_SPEED_800GB))
+		ret |= RTE_ETH_LINK_SPEED_400G;
+
+	return ret;
+}
+
+static int
+nse_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	struct nse_adapter *ad = nse_dev_adapter(dev);
+	struct nse_vsi *vsi = ad->pf.main_vsi;
+	struct nse_hw *hw = &ad->hw;
+	struct nse_pf *pf = &ad->pf;
+
+	if (!vsi)
+		return -ENODEV;
+
+	dev_info->min_rx_bufsize = NSE_BUF_SIZE_MIN;
+	dev_info->max_rx_pktlen = NSE_FRAME_SIZE_MAX;
+	dev_info->max_rx_queues = vsi->alloc_rxq;
+	dev_info->max_tx_queues = vsi->alloc_txq;
+	dev_info->max_mac_addrs = NSE_MAIN_VSI_NUM_MACADDR_MAX;
+	dev_info->max_vfs = pci_dev->max_vfs;
+	dev_info->max_mtu = dev_info->max_rx_pktlen - NSE_ETH_OVERHEAD;
+	dev_info->min_mtu = RTE_ETHER_MIN_MTU;
+
+	dev_info->rx_offload_capa = RTE_ETH_RX_OFFLOAD_VLAN_STRIP |
+				    RTE_ETH_RX_OFFLOAD_VLAN_EXTEND |
+				    RTE_ETH_RX_OFFLOAD_SCATTER |
+				    RTE_ETH_RX_OFFLOAD_VLAN_FILTER |
+				    RTE_ETH_RX_OFFLOAD_IPV4_CKSUM |
+				    RTE_ETH_RX_OFFLOAD_UDP_CKSUM |
+				    RTE_ETH_RX_OFFLOAD_TCP_CKSUM |
+				    RTE_ETH_RX_OFFLOAD_RSS_HASH;
+
+	dev_info->tx_offload_capa = RTE_ETH_TX_OFFLOAD_VLAN_INSERT |
+				    RTE_ETH_TX_OFFLOAD_MULTI_SEGS |
+				    RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE |
+				    RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+				    RTE_ETH_TX_OFFLOAD_UDP_CKSUM |
+				    RTE_ETH_TX_OFFLOAD_TCP_CKSUM;
+
+#ifndef RTE_LIBRTE_NSE_16BYTE_RX_DESC
+	dev_info->rx_offload_capa |= RTE_ETH_RX_OFFLOAD_QINQ_STRIP;
+	dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_QINQ_INSERT;
+#endif
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_MISC_SUPPORT_SCTP_CRC))
+		dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_SCTP_CKSUM;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_CSUM)) {
+		dev_info->rx_offload_capa |= RTE_ETH_RX_OFFLOAD_OUTER_IPV4_CKSUM;
+
+		dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_OUTER_IPV4_CKSUM |
+					     RTE_ETH_TX_OFFLOAD_OUTER_UDP_CKSUM;
+	}
+
+	if (pf->tso_hsb_usable) {
+		dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_TCP_TSO |
+					     RTE_ETH_TX_OFFLOAD_UDP_TSO;
+
+		if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_TSO)) {
+			dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_VXLAN_TNL_TSO |
+						     RTE_ETH_TX_OFFLOAD_GRE_TNL_TSO |
+						     RTE_ETH_TX_OFFLOAD_IPIP_TNL_TSO |
+						     RTE_ETH_TX_OFFLOAD_GENEVE_TNL_TSO;
+		}
+	}
+
+	dev_info->flow_type_rss_offloads |= NSE_RSS_OFFLOAD_ALL;
+	dev_info->reta_size = vsi->rss_lut_size_aligned;
+	dev_info->hash_key_size = NSE_RSS_KEY_SIZE;
+
+	dev_info->default_rxconf = (struct rte_eth_rxconf) {
+		.rx_thresh = {
+			.pthresh = NSE_DEFAULT_RX_PTHRESH,
+			.hthresh = NSE_DEFAULT_RX_HTHRESH,
+			.wthresh = NSE_DEFAULT_RX_WTHRESH,
+		},
+		.rx_free_thresh = NSE_DEFAULT_RX_FREE_THRESH,
+		.rx_drop_en = 0,
+		.offloads = 0,
+	};
+
+	dev_info->default_txconf = (struct rte_eth_txconf) {
+		.tx_thresh = {
+			.pthresh = NSE_DEFAULT_TX_PTHRESH,
+			.hthresh = NSE_DEFAULT_TX_HTHRESH,
+			.wthresh = NSE_DEFAULT_TX_WTHRESH,
+		},
+		.tx_free_thresh = NSE_DEFAULT_TX_FREE_THRESH,
+		.tx_rs_thresh = NSE_DEFAULT_TX_RSBIT_THRESH,
+		.offloads = 0,
+	};
+
+	dev_info->rx_desc_lim = (struct rte_eth_desc_lim) {
+		.nb_max = NSE_MAX_RING_DESC,
+		.nb_min = NSE_MIN_RING_DESC,
+		.nb_align = NSE_ALIGN_RING_DESC,
+	};
+
+	dev_info->tx_desc_lim = (struct rte_eth_desc_lim) {
+		.nb_max = NSE_MAX_RING_DESC,
+		.nb_min = NSE_MIN_RING_DESC,
+		.nb_align = NSE_ALIGN_RING_DESC,
+		.nb_mtu_seg_max = NSE_TX_MAX_MTU_SEG,
+		.nb_seg_max = NSE_MAX_RING_DESC,
+	};
+
+	dev_info->speed_capa = nse_dev_get_speed_capa(hw);
+
+	dev_info->default_rxportconf.burst_size = NSE_RX_MAX_BURST;
+	dev_info->default_txportconf.burst_size = NSE_TX_MAX_BURST;
+	dev_info->default_rxportconf.nb_queues = 1;
+	dev_info->default_txportconf.nb_queues = 1;
+	dev_info->default_rxportconf.ring_size = NSE_BUF_SIZE_MIN;
+	dev_info->default_txportconf.ring_size = NSE_BUF_SIZE_MIN;
+
+	dev_info->rx_seg_capa.max_nseg = NSE_RX_MAX_NSEG;
+	dev_info->rx_seg_capa.multi_pools = 1;
+	dev_info->rx_seg_capa.offset_allowed = 0;
+	dev_info->rx_seg_capa.offset_align_log2 = 0;
+
+	dev_info->err_handle_mode = RTE_ETH_ERROR_HANDLE_MODE_PASSIVE;
+
+	return 0;
+}
+
+static int
+nse_fw_version_get(struct rte_eth_dev *dev, char *fw_version, size_t fw_size)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+	int ret;
+
+	ret = snprintf(fw_version, fw_size,
+		       "%x.%x.%x.%x-%x.%x.%x.%x",
+		       hw->fw_ver.major_ver,
+		       hw->fw_ver.minor_ver,
+		       hw->fw_ver.mini_ver,
+		       hw->fw_ver.build_ver,
+		       hw->fw_ver.private_major_ver,
+		       hw->fw_ver.private_minor_ver,
+		       hw->fw_ver.private_mini_ver,
+		       hw->fw_ver.private_build_ver);
+	if (ret < 0)
+		return -EINVAL;
+
+	/* add the size of '\0' */
+	ret += 1;
+	if (fw_size < (size_t)ret)
+		return ret;
+	return 0;
+}
+
 static int
 nse_dev_uninit(struct rte_eth_dev *dev)
 {
@@ -429,6 +721,12 @@ static struct rte_pci_driver rte_nse_pmd = {
 };
 
 static const struct eth_dev_ops nse_eth_dev_ops = {
+	.dev_configure = nse_dev_configure,
+	.dev_start = nse_dev_start,
+	.dev_stop = nse_dev_stop,
+	.dev_close = nse_dev_close,
+	.dev_infos_get = nse_dev_info_get,
+	.fw_version_get = nse_fw_version_get,
 };
 
 RTE_PMD_REGISTER_PCI(net_nse, rte_nse_pmd);
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index 71e509ad29..2decdcc7df 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -4,6 +4,47 @@
 #ifndef _NSE_ETHDEV_H_
 #define _NSE_ETHDEV_H_
 
+#define NSE_BUF_SIZE_MIN		1024
+
+#define NSE_DEFAULT_RX_FREE_THRESH	32
+#define NSE_DEFAULT_RX_PTHRESH		8
+#define NSE_DEFAULT_RX_HTHRESH		8
+#define NSE_DEFAULT_RX_WTHRESH		0
+
+#define NSE_DEFAULT_TX_FREE_THRESH	32
+#define NSE_DEFAULT_TX_PTHRESH		32
+#define NSE_DEFAULT_TX_HTHRESH		0
+#define NSE_DEFAULT_TX_WTHRESH		0
+#define NSE_DEFAULT_TX_RSBIT_THRESH	32
+
+#define NSE_RSS_OFFLOAD_ALL ( \
+	RTE_ETH_RSS_IPV4 | \
+	RTE_ETH_RSS_FRAG_IPV4 | \
+	RTE_ETH_RSS_NONFRAG_IPV4_TCP | \
+	RTE_ETH_RSS_NONFRAG_IPV4_UDP | \
+	RTE_ETH_RSS_NONFRAG_IPV4_SCTP | \
+	RTE_ETH_RSS_NONFRAG_IPV4_OTHER | \
+	RTE_ETH_RSS_IPV6 | \
+	RTE_ETH_RSS_FRAG_IPV6 | \
+	RTE_ETH_RSS_NONFRAG_IPV6_TCP | \
+	RTE_ETH_RSS_NONFRAG_IPV6_UDP | \
+	RTE_ETH_RSS_NONFRAG_IPV6_SCTP | \
+	RTE_ETH_RSS_NONFRAG_IPV6_OTHER)
+
+#define NSE_ETH_RSS_IPV4 ( \
+	RTE_ETH_RSS_IPV4 | \
+	RTE_ETH_RSS_FRAG_IPV4 | \
+	RTE_ETH_RSS_NONFRAG_IPV4_OTHER)
+
+#define NSE_ETH_RSS_IPV6 ( \
+	RTE_ETH_RSS_IPV6 | \
+	RTE_ETH_RSS_FRAG_IPV6 | \
+	RTE_ETH_RSS_NONFRAG_IPV6_OTHER)
+
+/* Maximum L2 overhead supported by the device, including two VLAN tags. */
+#define NSE_ETH_OVERHEAD \
+	(RTE_ETHER_HDR_LEN + RTE_ETHER_CRC_LEN + RTE_VLAN_HLEN * 2)
+
 struct nse_adapter_init_param {
 	bool in_probe_first;
 };
@@ -15,6 +56,8 @@ struct nse_adapter {
 	/* Common for both PF and VF */
 	struct nse_hw hw;
 	struct nse_pf pf;
+	struct rte_eth_dev *eth_dev;
+	struct rte_pci_device *pci_dev;
 };
 
 static inline struct nse_adapter *
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index 4c09473b13..3c4f17b82b 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -1148,6 +1148,39 @@ static int nse_rss_set_ctl(struct nse_vsi *vsi)
 	return 0;
 }
 
+static int nse_rss_set_hf(struct nse_vsi *vsi, u64 rss_hf)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	/* RSS hash configuration */
+	vsi->rss_ctl_user_req_alg = 0;
+	if (rss_hf & NSE_ETH_RSS_IPV4)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV4;
+	if (rss_hf & NSE_ETH_RSS_IPV6)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV6;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV4_TCP)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV4_TCP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV6_TCP)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV6_TCP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV4_UDP)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV4_UDP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV6_UDP)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV6_UDP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV4_SCTP)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV4_SCTP;
+	if (rss_hf & RTE_ETH_RSS_NONFRAG_IPV6_SCTP)
+		vsi->rss_ctl_user_req_alg |= NSE_VSI_RSS_CTL_ALG_IPV6_SCTP;
+
+	status = nse_rss_set_ctl(vsi);
+	if (status)
+		nse_err(hw, "[%s] FAIL: rss_set_ctl()", __func__);
+
+	vsi->rss_hf = rss_hf & NSE_RSS_OFFLOAD_ALL;
+
+	return status;
+}
+
 static int nse_rss_set_key(struct nse_vsi *vsi, u8 *seed)
 {
 	struct nse_hw *hw = vsi->hw;
@@ -1244,6 +1277,53 @@ static int nse_vsi_rss_cfg_dflt(struct nse_vsi *vsi, bool init)
 	return 0;
 }
 
+int nse_init_rss_for_main_vsi(struct nse_pf *pf)
+{
+	struct rte_eth_dev_data *dev_data = pf->dev_data;
+	struct nse_vsi *vsi = pf->main_vsi;
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct rte_eth_rss_conf *rss_conf;
+	u16 nb_q, i;
+	int ret = 0;
+
+	rss_conf = &dev_data->dev_conf.rx_adv_conf.rss_conf;
+	nb_q = dev_data->nb_rx_queues;
+
+	/* RSS hash configuration */
+	ret = nse_rss_set_hf(vsi, rss_conf->rss_hf);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: rss_hash_set_hf()", __func__);
+		return ret;
+	}
+
+	/* configure RSS key */
+	if (!rss_conf->rss_key) {
+		for (i = 0; i < vsi->rss_key_size; i++)
+			vsi->rss_key[i] = (u8)rte_rand();
+	} else {
+		rte_memcpy(vsi->rss_key, rss_conf->rss_key,
+			   min(rss_conf->rss_key_len, vsi->rss_key_size));
+	}
+
+	ret = nse_rss_set_key(vsi, vsi->rss_key);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: set_rss_key()", __func__);
+		return ret;
+	}
+
+	/* init RSS LUT table */
+	for (i = 0; i < vsi->rss_lut_size_aligned; i++)
+		vsi->rss_lut[i] = i % nb_q;
+
+	ret = nse_rss_set_lut(vsi, vsi->rss_lut, vsi->rss_lut_size_aligned);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: rss_set_lut()", __func__);
+		return ret;
+	}
+
+	return ret;
+}
+
 static void nse_vsi_set_tc_cfg(struct nse_vsi *vsi)
 {
 	vsi->tc_cfg.ena_tc = NSE_DFLT_TRAFFIC_CLASS;
@@ -1685,6 +1765,27 @@ nse_update_vsi(struct nse_hw *hw, u16 vsi_handle, struct nse_vsi_ctx *vsi_ctx)
 	return nse_aq_update_vsi(hw, vsi_ctx);
 }
 
+int nse_vsi_cfg_rx_max(struct nse_vsi *vsi, u32 rxmax)
+{
+	struct nse_vsi_ctx ctxt = { 0 };
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	ctxt.vsi_abs_num = vsi->vsi_abs_num;
+	ctxt.info = vsi->info;
+	ctxt.info.rxmax = cpu_to_le32(rxmax);
+	ctxt.info.valid_sections = cpu_to_le16(NSE_AQ_VSI_PROP_SECTION_RXMAX_VALID);
+
+	status = nse_update_vsi(hw, vsi->idx, &ctxt);
+	if (status) {
+		nse_err_s(hw, status, "Failed to update VSI maximum frame size");
+		return status;
+	}
+
+	vsi->info.rxmax = ctxt.info.rxmax;
+	return 0;
+}
+
 static int nse_vsi_init(struct nse_vsi *vsi, bool init_vsi)
 {
 	struct nse_vsi_ctx ctxt = { 0 };
@@ -1841,7 +1942,7 @@ static int nse_vsi_alloc_rings(struct nse_vsi *vsi)
 	return -ENOMEM;
 }
 
-static void nse_vsi_map_rings_to_vectors_default(struct nse_vsi *vsi)
+void nse_vsi_map_rings_to_vectors_default(struct nse_vsi *vsi)
 {
 	u16 i;
 
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index 611c403c17..a7916d0f26 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -77,9 +77,12 @@ int nse_init_rss_scheme(struct nse_pf *pf);
 void nse_clear_rss_scheme(struct nse_pf *pf);
 int nse_init_interrupt_scheme(struct nse_pf *pf);
 void nse_clear_interrupt_scheme(struct nse_pf *pf);
+int nse_init_rss_for_main_vsi(struct nse_pf *pf);
 bool nse_is_vsi_valid(struct nse_hw *hw, u16 vsi_handle);
 u16 nse_get_hw_vsi_num(struct nse_hw *hw, u16 vsi_handle);
 struct nse_vsi_ctx *nse_get_vsi_ctx(struct nse_hw *hw, u16 vsi_handle);
+int nse_vsi_cfg_rx_max(struct nse_vsi *vsi, u32 rxmax);
+void nse_vsi_map_rings_to_vectors_default(struct nse_vsi *vsi);
 void nse_vsi_release_all(struct nse_pf *pf);
 int nse_setup_pf_sw(struct nse_pf *pf);
 
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 2b3c9b9910..730282ea0b 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -69,6 +69,8 @@ struct nse_sw {
 
 struct nse_pf {
 	struct nse_adapter *adapter;
+	struct rte_eth_dev_data *dev_data;
+	bool adapter_stopped;
 	nse_declare_bitmap(flags, NSE_PF_FLAGS_NBITS);
 
 	struct nse_pf_sw_conf sw_conf;
@@ -270,6 +272,7 @@ struct nse_vsi {
 	u32 rss_ctl_user_req_alg;
 	u16 *rss_lut;
 	u8 *rss_key;
+	u64 rss_hf;
 };
 
 struct nse_ring {
-- 
2.51.0

