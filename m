Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D7E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:59:05 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 08586409FA;
	Thu, 24 Dec 2026 03:55:49 +0100 (CET)
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
 by mails.dpdk.org (Postfix) with ESMTPS id E8ACD406B0
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:45 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080940t8a704ac2
X-QQ-Originating-IP: LCygNJuThect4vyDF8Qx8dcP+dERc2I2c9G1hNd2Jxk=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2214136763771881993
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 27/29] net/nse: add RSS configuration support
Date: Thu, 24 Dec 2026 10:54:30 +0800
Message-Id: <20261224025432.17972-28-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MAsgvL23hJDI3R6YzgMeop1Q+niozNyHQKqm6pGNZiEF8VRkuOEOUCFB
 9TUYbqKZjXBh6ziXsP75lPOzkoIepHCQ+hm4udCmj+1B4jyFeUEkIViVCOXKbIc3SChpkjJ
 yODh5J6t4o1L7bHfV26T2RukgTKRefro0pJv6IwZXxJP0bYtgr7jV6Q3Cjhcyt1fIOb8Xsx
 QnBpfRxjLe+UzILO3wQC1Ku3OTk5oHV6yD0eq+Dx60XJHxkGCmmvdxILKzdqiNd6QfUZd4T
 sTOVzwZRbSS8OadQ1a4d6TyPnpiJ9ZLResIJ04vYR7xv7l5Cv2rb2PVbRpeMDw8M7NY/ciB
 SdzfcVHNx4A+oCdubD9ruroiFmGUgYk7pNMkIom+/gHYc19fEn+0qZ6hyr4qUOIAhUwzT2O
 Bds+gpbAaHNulcz7+0+k4NQ8uddGWNtRR3izUwefytfgbyinbCp45UjIc3zWiWpf6Po5G7Q
 Av1gVU6lVRznzOxXqT9KDzZivOSJnMHJg1dl5dJCMAtr0ZXsExs+PInKzpDs/o1mHR00kA8
 LF+t8ZSUPFMWtULB2qX/eLmXe5lYd4kh9k0BcSEUDD401hUUJiDQVVR5lfIMoNVqxqHE0Xw
 f+ZmGIvuIfhnr4m0l/PVXETBm/LJOLobw1sRMHu1jV/XzAH0C4JfOhyqgeJAlJfcP/SwPfN
 IcWx0Msn5Js/Rn2k1QG64zE+SOPH4qHV+A3GoBWMYjfc4Qdeq9bwHaoScDdSbhwIQkXJvun
 mSLu0HKNEjxbgJ1ETP6Pbm9Fc78j/UHLUIZhSquqIJEo6ScWbUP7eoWTvjMtH0JpNT2Cvva
 jrzOZ+4+Z0PXxvvaAEnYElRYkaYEHc/AtW0CsvsjwtCUPIjh7yybfdiLJn/PytK3RIKXo4p
 WLzitHQ+ZBzqY5pOVZPVb6ofc2JwqCyo8/4zFEgdB5MfeVAGjHvAQNHJ72asQ25j9NFecJX
 VHF+p8DLS80UN/GnwRrdHsXn6BcPvLPKl8NykTKwaUaZnqCU7NAwfJS9grhOW7s0qWW7bSg
 RMYegpzFuy4h/zAvtztPP60rL30i5Z6FmvUbp7938i0YJX3s5dm+i0BjARI00=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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

Implement the reta_update, reta_query, rss_hash_update and
rss_hash_conf_get ethdev callbacks for the main VSI.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   3 +
 doc/guides/nics/nse.rst          |   1 +
 drivers/net/nse/nse_ethdev.c     | 131 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_lib.c        | 114 ++++++++++++++++++++++++++-
 drivers/net/nse/nse_lib.h        |   5 ++
 5 files changed, 251 insertions(+), 3 deletions(-)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index 1ce96611fd..8ef9c50e3f 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -18,6 +18,9 @@ Promiscuous mode     = Y
 Allmulticast mode    = Y
 Unicast MAC filter   = Y
 Multicast MAC filter = Y
+RSS hash             = Y
+RSS key update       = Y
+RSS reta update      = Y
 VLAN filter          = Y
 VLAN offload         = Y
 QinQ offload         = Y
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 74a72eb6a5..3bb96de009 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -27,6 +27,7 @@ Features
 - Port hardware statistics
 - Extended statistics
 - VLAN/QinQ stripping and inserting
+- Receiver Side Scaling (RSS)
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 13791483b8..97852bffd1 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -1346,6 +1346,133 @@ nse_vlan_pvid_set(struct rte_eth_dev *dev, uint16_t pvid, int on)
 	return ret;
 }
 
+static int
+nse_rss_reta_update(struct rte_eth_dev *dev,
+		    struct rte_eth_rss_reta_entry64 *reta_conf,
+		    u16 reta_size)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	u16 idx, shift, i;
+	int ret;
+
+	if (reta_size != vsi->rss_lut_size_aligned) {
+		PMD_DRV_LOG(ERR,
+			    "The size of hash lookup table configured (%u) doesn't "
+			    "match the number the device can support (%u)",
+			    reta_size, vsi->rss_lut_size_aligned);
+		return -EINVAL;
+	}
+
+	for (i = 0; i < reta_size; i++) {
+		idx = i / RTE_ETH_RETA_GROUP_SIZE;
+		shift = i % RTE_ETH_RETA_GROUP_SIZE;
+		if ((reta_conf[idx].mask & (1ULL << shift)) &&
+		    (reta_conf[idx].reta[shift] < vsi->num_rxq))
+			vsi->rss_lut[i] = reta_conf[idx].reta[shift];
+	}
+
+	ret = nse_rss_set_lut(vsi, vsi->rss_lut, vsi->rss_lut_size_aligned);
+
+	return ret;
+}
+
+static int
+nse_rss_reta_query(struct rte_eth_dev *dev,
+		   struct rte_eth_rss_reta_entry64 *reta_conf,
+		   u16 reta_size)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	u16 i, lut_size = vsi->rss_lut_size_aligned;
+	u16 idx, shift;
+	u16 *lut;
+	int ret;
+
+	if (reta_size != lut_size) {
+		PMD_DRV_LOG(ERR,
+			    "The size of hash lookup table configured (%u) doesn't "
+			    "match the number hardware can support (%u)",
+			    reta_size, lut_size);
+		return -EINVAL;
+	}
+
+	lut = rte_zmalloc(NULL, sizeof(u16) * reta_size, 0);
+	if (!lut) {
+		PMD_DRV_LOG(ERR, "No memory can be allocated");
+		return -ENOMEM;
+	}
+
+	ret = nse_rss_get_lut(vsi, lut, reta_size);
+	if (ret)
+		goto out;
+
+	for (i = 0; i < reta_size; i++) {
+		idx = i / RTE_ETH_RETA_GROUP_SIZE;
+		shift = i % RTE_ETH_RETA_GROUP_SIZE;
+		if (reta_conf[idx].mask & (1ULL << shift))
+			reta_conf[idx].reta[shift] = lut[i];
+	}
+
+out:
+	rte_free(lut);
+
+	return ret;
+}
+
+static int
+nse_rss_hash_update(struct rte_eth_dev *dev,
+		    struct rte_eth_rss_conf *rss_conf)
+{
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_hw *hw = nse_dev_hw(dev);
+	struct nse_vsi *vsi = pf->main_vsi;
+	int ret;
+
+	nse_debug(hw, NSE_DBG_RCF,
+		  "[%s] rss_conf -> key_len=%d, rss_hf=0x%" PRIx64,
+		  __func__, rss_conf->rss_key_len, rss_conf->rss_hf);
+
+	/* set hash key */
+	if (rss_conf->rss_key_len != 0) {
+		if (rss_conf->rss_key_len != NSE_RSS_KEY_SIZE) {
+			PMD_DRV_LOG(ERR, "Invalid key length %u",
+				    rss_conf->rss_key_len);
+			return -EINVAL;
+		}
+
+		ret = nse_rss_set_key(vsi, rss_conf->rss_key);
+		if (ret) {
+			PMD_DRV_LOG(ERR, "FAIL: rss_set_key(), ret=%d", ret);
+			return ret;
+		}
+
+		memcpy(vsi->rss_key, rss_conf->rss_key, vsi->rss_key_size);
+	}
+
+	/* RSS hash configuration */
+	ret = nse_rss_set_hf(vsi, rss_conf->rss_hf);
+	if (ret)
+		PMD_DRV_LOG(ERR, "FAIL: rss_set_hf(), ret=%d", ret);
+
+	return ret;
+}
+
+static int
+nse_rss_hash_conf_get(struct rte_eth_dev *dev,
+		      struct rte_eth_rss_conf *rss_conf)
+{
+	struct nse_vsi *vsi = nse_dev_pf(dev)->main_vsi;
+	int ret;
+
+	ret = nse_rss_get_key(vsi, rss_conf->rss_key);
+	if (ret)
+		return ret;
+
+	rss_conf->rss_key_len = NSE_RSS_KEY_SIZE;
+	rss_conf->rss_hf = vsi->rss_hf;
+
+	return 0;
+}
+
 void
 nse_set_no_poll(struct nse_hw *hw, bool link_change)
 {
@@ -2856,6 +2983,10 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.vlan_filter_set = nse_vlan_filter_set,
 	.vlan_offload_set = nse_vlan_offload_set,
 	.vlan_pvid_set = nse_vlan_pvid_set,
+	.reta_update = nse_rss_reta_update,
+	.reta_query = nse_rss_reta_query,
+	.rss_hash_update = nse_rss_hash_update,
+	.rss_hash_conf_get = nse_rss_hash_conf_get,
 	.promiscuous_enable = nse_promisc_enable,
 	.promiscuous_disable = nse_promisc_disable,
 	.allmulticast_enable = nse_allmulti_enable,
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
index f26e39e29a..b56a1c4e8f 100644
--- a/drivers/net/nse/nse_lib.c
+++ b/drivers/net/nse/nse_lib.c
@@ -1092,6 +1092,61 @@ static int nse_aq_rss_set_key(struct nse_vsi *vsi, u8 *key)
 	return nse_aq_send_cmd(hw, &desc, &cmd_buf, sizeof(cmd_buf));
 }
 
+static int nse_aq_rss_get_key(struct nse_vsi *vsi, u8 *key)
+{
+	struct nse_aqc_rss_get_set_key *cmd_buf;
+	struct nse_hw *hw = vsi->hw;
+	struct nse_aq_desc desc;
+	int status;
+
+	cmd_buf = rte_zmalloc(NULL, sizeof(*cmd_buf), 0);
+	if (!cmd_buf)
+		return NSE_ERR_NOMEM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_RCF,
+			      NSE_AQ_OPC_RSS_GET_KEY);
+	nse_fill_dflt_aq_common_hdr(hw, &cmd_buf->hdr, vsi->vsi_abs_num);
+
+	status = nse_aq_send_cmd(hw, &desc, cmd_buf, sizeof(*cmd_buf));
+	if (!status)
+		memcpy(key, cmd_buf->key, NSE_RSS_KEY_SIZE);
+
+	rte_free(cmd_buf);
+	return status;
+}
+
+static int nse_aq_rss_get_lut(struct nse_vsi *vsi, u16 lut_start,
+			      u16 lut_size, u16 *lut_data)
+{
+	struct nse_aqc_rss_get_set_lut *buf;
+	struct nse_hw *hw = vsi->hw;
+	struct nse_aq_desc desc;
+	size_t buf_size;
+	int status;
+	u16 i;
+
+	buf_size = sizeof(*buf) + (size_t)lut_size * sizeof(u16);
+	buf = rte_zmalloc(NULL, buf_size, 0);
+	if (!buf)
+		return NSE_ERR_NOMEM;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_RCF,
+			      NSE_AQ_OPC_RSS_GET_LUT);
+	nse_fill_dflt_aq_common_hdr(hw, &buf->hdr, vsi->vsi_abs_num);
+
+	buf->lut_start = cpu_to_le16(lut_start);
+	buf->lut_size = cpu_to_le16(lut_size);
+
+	status = nse_aq_send_cmd(hw, &desc, buf, buf_size);
+	if (!status) {
+		for (i = 0; i < lut_size; i++)
+			lut_data[i] = le16_to_cpu(buf->lut_data[i]);
+	}
+
+	rte_free(buf);
+	return status;
+}
+
 static int nse_aq_rss_set_lut(struct nse_vsi *vsi, u16 lut_start,
 			      u16 lut_size, u16 *lut_data)
 {
@@ -1153,7 +1208,7 @@ static int nse_rss_set_ctl(struct nse_vsi *vsi)
 	return 0;
 }
 
-static int nse_rss_set_hf(struct nse_vsi *vsi, u64 rss_hf)
+int nse_rss_set_hf(struct nse_vsi *vsi, u64 rss_hf)
 {
 	struct nse_hw *hw = vsi->hw;
 	int status;
@@ -1186,7 +1241,24 @@ static int nse_rss_set_hf(struct nse_vsi *vsi, u64 rss_hf)
 	return status;
 }
 
-static int nse_rss_set_key(struct nse_vsi *vsi, u8 *seed)
+int nse_rss_get_key(struct nse_vsi *vsi, u8 *seed)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status;
+
+	if (!seed)
+		return -EINVAL;
+
+	status = nse_aq_rss_get_key(vsi, seed);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: aq_rss_get_key()");
+		return -EIO;
+	}
+
+	return 0;
+}
+
+int nse_rss_set_key(struct nse_vsi *vsi, u8 *seed)
 {
 	struct nse_hw *hw = vsi->hw;
 	int status;
@@ -1203,7 +1275,43 @@ static int nse_rss_set_key(struct nse_vsi *vsi, u8 *seed)
 	return 0;
 }
 
-static int nse_rss_set_lut(struct nse_vsi *vsi, u16 *lut, u16 lut_size)
+int nse_rss_get_lut(struct nse_vsi *vsi, u16 *lut, u16 lut_size)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_pf *pf = vsi->pf;
+	u16 i, rel_id;
+	int status;
+
+	if (!lut || !lut_size)
+		return -EINVAL;
+
+	/* not allow to get beyond my part */
+	if (lut_size > vsi->rss_lut_size_aligned)
+		return -EINVAL;
+
+	status = nse_aq_rss_get_lut(vsi, vsi->rss_lut_start + pf->rss_lut_start,
+				    lut_size, lut);
+	if (status) {
+		nse_err_s(hw, status, "FAIL: aq_rss_get_lut()");
+		return -EIO;
+	}
+
+	for (i = 0; i < lut_size; i++) {
+		rel_id = lut[i] - (pf->lan_rxq_space_start +
+				   vsi->vsi_rxq_space_start);
+
+		if (rel_id >= vsi->alloc_rxq) {
+			nse_err(hw, "RSS lut out of range, lut[%d]=%d", i, lut[i]);
+			return -ERANGE;
+		}
+
+		lut[i] = rel_id;
+	}
+
+	return 0;
+}
+
+int nse_rss_set_lut(struct nse_vsi *vsi, u16 *lut, u16 lut_size)
 {
 	struct nse_pf *pf = vsi->pf;
 	struct nse_hw *hw = vsi->hw;
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
index bd6e23b839..8fa76a3d3f 100644
--- a/drivers/net/nse/nse_lib.h
+++ b/drivers/net/nse/nse_lib.h
@@ -77,6 +77,11 @@ int nse_init_rss_scheme(struct nse_pf *pf);
 void nse_clear_rss_scheme(struct nse_pf *pf);
 int nse_init_interrupt_scheme(struct nse_pf *pf);
 void nse_clear_interrupt_scheme(struct nse_pf *pf);
+int nse_rss_set_hf(struct nse_vsi *vsi, u64 rss_hf);
+int nse_rss_get_key(struct nse_vsi *vsi, u8 *seed);
+int nse_rss_set_key(struct nse_vsi *vsi, u8 *seed);
+int nse_rss_get_lut(struct nse_vsi *vsi, u16 *lut, u16 lut_size);
+int nse_rss_set_lut(struct nse_vsi *vsi, u16 *lut, u16 lut_size);
 int nse_rss_update_lut_with_enabled_rx_rings(struct nse_vsi *vsi);
 int nse_init_rss_for_main_vsi(struct nse_pf *pf);
 bool nse_is_vsi_valid(struct nse_hw *hw, u16 vsi_handle);
-- 
2.51.0


