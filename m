Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5673F606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:58:33 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 01A72406A4;
	Thu, 24 Dec 2026 03:55:41 +0100 (CET)
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
 by mails.dpdk.org (Postfix) with ESMTPS id 6BEFB40664
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:39 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080932t09eb732a
X-QQ-Originating-IP: JObNKTlp6CVYehX0PFf5KoNdEAaZ4NiqWQ1294KYEeQ=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4422049949369776733
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 23/29] net/nse: add MAC address configuration
Date: Thu, 24 Dec 2026 10:54:26 +0800
Message-Id: <20261224025432.17972-24-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M6krYJmOiHLvWqU0/YCX/2eCBtj8Nch7f59S+3wqFVxG0dAYcze/sEp/
 La864rSweBGHbdcTtYKRkCi09elfN5DBT2mEauqzysXGH8xpLFPwBdjNN1U/0SGOyBvW5Ml
 LLKkrze96d8RR6se8ajkuGFRkbdX/S6ylht5PnFaGMxZiDzmoLQCQznqZ3O6Tqu/9YlHPO6
 Z6+oAYg3P3VoUrzM+GemlXWn97Jt6vncB9tRgpWxb5F2En6YwrDSJOJ2xTTz2yfgS0kMChW
 xD7Y4wmajmm8rd/HDurB8DdceU5FlhEtUSuXnOpweiznJH3oSwqgNpoqP9Nhos88WkQRsSM
 OTPUdGtmgMTMy0jOHSzLQe2SVo/oTl5wjNr5tkutsskM1dWcr8sqvk9jfmbofkdGNFU2jYA
 tFZqP3Ev3MxR7HaM9JunrDYpz3U/HZowbvRrR/GEQfbOTKjFW9aPeCZqQ0E5cbUyeYF316w
 RXrXciaKTBbEnJwqzVuCliUdRJ9F3niFu0mRYfcBtPYGiQvNvQZgV4J/y9pWlvj5dD2lETg
 LjAaldKqEKeNciSiVAZ678880+bEqnaAs7ncxYh9yACg+UiDnR5JgPIUb/iOWib7HwbCVqQ
 tg0aLpL5BeCN6I8M8lVL2stQlxjL3EUMlRSIS04W2veroG4aMGVjjQjbEeAc7OBkyn40M1A
 xvt3vw4UMFmYB+mL4VlFR7/1/jBpGMTPbnX6ZsvnPVFhYg86KGvgz4AFCnVq+O3hfoGJf4l
 fLjzhBPcRr319+EmXeQJYQ6/ryTP8JjS19ub+9TbY9fKi49N1xk0xDORT+SkzlS8/04iJlp
 g3ISUqemdRJFLCOgIsNe5Ig8u/AOH61qXlQMp1lrxgyKcOV2tjt86ms+fes8+TMfZO0fd2l
 veWIKiX2vircgXDWOccpTmxmANc6gKDSR5H8D0KvACJVRbCAoEpkrGnULP/N/BAYuGYcF3Y
 jc2y9mhekEiKbzQFcI9mlxM41Y9MieGsBmVedA0KmJVH5B0+kLRMGOk/Iik0sVcHyru4BrG
 36Wf71kKJb9W+pHPPo6v8gCgqQTWT3Qz3mrbcXM01g+a/tIiiBQ6uDm0i5dyuBYYwe+Lwc9
 g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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

Implement the mac_addr_set, mac_addr_add, mac_addr_remove and
set_mc_addr_list ethdev callbacks for the main VSI.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/features/nse.ini |   2 +
 doc/guides/nics/nse.rst          |   1 +
 drivers/net/nse/nse_common.c     |   2 +-
 drivers/net/nse/nse_common.h     |   2 +
 drivers/net/nse/nse_ethdev.c     | 266 +++++++++++++++++++++++++++++++
 drivers/net/nse/nse_fltr.c       | 101 +++++++++++-
 drivers/net/nse/nse_fltr.h       |   6 +
 drivers/net/nse/nse_osdep.h      |   2 +
 drivers/net/nse/nse_type.h       |   1 +
 9 files changed, 379 insertions(+), 4 deletions(-)

diff --git a/doc/guides/nics/features/nse.ini b/doc/guides/nics/features/nse.ini
index ffbc987197..0c46374960 100644
--- a/doc/guides/nics/features/nse.ini
+++ b/doc/guides/nics/features/nse.ini
@@ -14,6 +14,8 @@ Burst mode info      = Y
 Buffer split on Rx   = P
 Scattered Rx         = Y
 TSO                  = Y
+Unicast MAC filter   = Y
+Multicast MAC filter = Y
 L3 checksum offload  = Y
 L4 checksum offload  = Y
 Inner L3 checksum    = P
diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index f056e3734b..f0dba45418 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -21,6 +21,7 @@ Features
 - Interrupt mode for RX
 - Link state information
 - Link status change events
+- MAC filtering
 
 Configuration
 -------------
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 43f540384c..4b030b934a 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -646,7 +646,7 @@ nse_manage_mac_read(struct nse_hw *hw, u8 *factory_addr)
 	return status;
 }
 
-static int
+int
 nse_aq_manage_mac_write(struct nse_hw *hw, const u8 *addr, u16 wflags, u8 wol_mpe)
 {
 	struct nse_aqc_manage_mac *buf = NULL;
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 0401a15d65..f597c5dfb3 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -24,6 +24,8 @@ int nse_init_adminq(struct nse_hw *hw);
 void nse_shutdown_adminq(struct nse_hw *hw, bool drv_unloading);
 int nse_clean_rq_elem(struct nse_hw *hw, struct nse_rq_event_info *e,
 		      u16 *pending);
+int nse_aq_manage_mac_write(struct nse_hw *hw, const u8 *addr,
+			    u16 wflags, u8 wol_mpe);
 int nse_init_hw(struct nse_hw *hw);
 void nse_deinit_hw(struct nse_hw *hw);
 
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index a3024e7805..06bb5890a0 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -8,6 +8,7 @@
 #include <rte_interrupts.h>
 #include <rte_kvargs.h>
 #include <rte_log.h>
+#include <rte_tailq.h>
 
 #include "nse_osdep.h"
 #include "nse_devids.h"
@@ -16,6 +17,8 @@
 #include "nse_logs.h"
 #include "nse_common.h"
 #include "nse_ethdev.h"
+#include "nse_switch.h"
+#include "nse_fltr.h"
 #include "nse_lib.h"
 #include "nse_rxtx.h"
 
@@ -220,6 +223,265 @@ nse_init_mac_address(struct rte_eth_dev *dev)
 	return 0;
 }
 
+/* Find out specific MAC filter */
+static struct nse_mac_filter *
+nse_find_mac_filter(struct nse_vsi *vsi, struct rte_ether_addr *macaddr)
+{
+	struct nse_mac_filter *f;
+
+	TAILQ_FOREACH(f, &vsi->main_vsi_mac_list, next) {
+		if (ether_addr_equal(macaddr, &f->mac_info.mac_addr))
+			return f;
+	}
+
+	return NULL;
+}
+
+static int
+nse_add_mac_filter(struct nse_vsi *vsi, struct rte_ether_addr *mac_addr)
+{
+	char mac_addr_str[RTE_ETHER_ADDR_FMT_SIZE];
+	struct nse_mac_filter *f = NULL;
+	struct nse_hw *hw = vsi->hw;
+	int ret = 0, status;
+
+	if (vsi->type != NSE_VSI_PF) {
+		nse_err(hw, "[%s] this func only for PF-main-VSI, not vsi_type=%d, idx=%d",
+			__func__, (int)vsi->type, vsi->idx);
+		return -EINVAL;
+	}
+
+	rte_ether_format_addr(mac_addr_str, RTE_ETHER_ADDR_FMT_SIZE, mac_addr);
+
+	/* If it's added and configured, return */
+	f = nse_find_mac_filter(vsi, mac_addr);
+	if (f) {
+		PMD_DRV_LOG(INFO, "This MAC filter for %s already exists.", mac_addr_str);
+		return 0;
+	}
+
+	f = rte_zmalloc(NULL, sizeof(*f), 0);
+	if (!f) {
+		PMD_DRV_LOG(ERR, "failed to allocate memory");
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	/* Add the mac */
+	status = nse_fltr_add_mac(vsi, mac_addr->addr_bytes, NSE_FWD_TO_VSI);
+	if (status == NSE_ERR_ALREADY_EXISTS) {
+		nse_debug(hw, NSE_DBG_SW, "[%s] filter for MAC %s already exists",
+			  __func__, mac_addr_str);
+	} else if (status) {
+		PMD_DRV_LOG(ERR, "Failed to add MAC filter");
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ether_addr_copy(&f->mac_info.mac_addr, mac_addr);
+	TAILQ_INSERT_TAIL(&vsi->main_vsi_mac_list, f, next);
+	vsi->main_vsi_mac_num++;
+
+	ret = 0;
+
+out:
+	if (ret && f)
+		rte_free(f);
+
+	return ret;
+}
+
+static int
+nse_remove_mac_filter(struct nse_vsi *vsi, struct rte_ether_addr *mac_addr)
+{
+	struct nse_hw *hw = vsi->hw;
+	struct nse_mac_filter *f;
+	int status;
+
+	if (vsi->type != NSE_VSI_PF) {
+		nse_err(hw, "[%s] this func only for PF-main-VSI, not vsi_type=%d, idx=%d",
+			__func__, (int)vsi->type, vsi->idx);
+		return -EINVAL;
+	}
+
+	/* Can't find it, return an error */
+	f = nse_find_mac_filter(vsi, mac_addr);
+	if (!f)
+		return 0;
+
+	/* remove the mac filter */
+	status = nse_fltr_remove_mac(vsi, (const u8 *)mac_addr->addr_bytes,
+				     NSE_FWD_TO_VSI);
+	if (status && status != NSE_ERR_DOES_NOT_EXIST) {
+		PMD_DRV_LOG(ERR, "Failed to remove MAC filter");
+		return -EINVAL;
+	}
+
+	/* Remove the mac addr from mac list */
+	TAILQ_REMOVE(&vsi->main_vsi_mac_list, f, next);
+	rte_free(f);
+	vsi->main_vsi_mac_num--;
+
+	return 0;
+}
+
+static int
+nse_macaddr_set(struct rte_eth_dev *dev, struct rte_ether_addr *mac_addr)
+{
+	struct nse_hw *hw = nse_dev_hw(dev);
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_vsi *vsi = pf->main_vsi;
+	struct nse_mac_filter *f;
+	u8 flags = 0;
+	int status;
+	int ret;
+
+	if (!is_valid_ether_addr(mac_addr)) {
+		PMD_DRV_LOG(ERR, "Tried to set invalid MAC address.");
+		return -EINVAL;
+	}
+
+	nse_info(hw, "[%s]: Start to set mac addr(" ETHER_ADDR_PRT_FMT ")",
+		 __func__, ETHER_ADDR_BYTES(mac_addr));
+
+	TAILQ_FOREACH(f, &vsi->main_vsi_mac_list, next) {
+		if (ether_addr_equal(&pf->dev_addr, &f->mac_info.mac_addr))
+			break;
+	}
+
+	if (f) {
+		ret = nse_remove_mac_filter(vsi, &f->mac_info.mac_addr);
+		if (ret) {
+			PMD_DRV_LOG(ERR, "Failed to delete mac filter, ret=%d", ret);
+			return -EIO;
+		}
+	}
+
+	ret = nse_add_mac_filter(vsi, mac_addr);
+	if (ret) {
+		PMD_DRV_LOG(ERR, "Failed to add mac filter, ret=%d", ret);
+		return -EIO;
+	}
+
+	ether_addr_copy(&pf->dev_addr, mac_addr);
+
+	flags = NSE_AQC_MAN_MAC_WFLAG_UPDATE_LMAC_ADDR;
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_MISC_SUPPORT_WOL))
+		flags |= NSE_AQC_MAN_MAC_WFLAG_UPDATE_WOL_ADDR;
+
+	status = nse_aq_manage_mac_write(hw, mac_addr->addr_bytes, flags, 0);
+	if (status)
+		PMD_DRV_LOG(ERR, "Failed to set manage mac, status=%d", status);
+
+	return 0;
+}
+
+/* Add a MAC address, and update filters */
+static int
+nse_macaddr_add(struct rte_eth_dev *dev, struct rte_ether_addr *mac_addr,
+		__rte_unused u32 index, __rte_unused u32 pool)
+{
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_vsi *vsi = pf->main_vsi;
+	int ret;
+
+	if (!is_valid_ether_addr(mac_addr))
+		return -EINVAL;
+
+	ret = nse_add_mac_filter(vsi, mac_addr);
+	if (ret)
+		PMD_DRV_LOG(ERR, "Failed to add MAC filter, ret=%d", ret);
+
+	return ret;
+}
+
+/* Remove a MAC address, and update filters */
+static void
+nse_macaddr_remove(struct rte_eth_dev *dev, u32 index)
+{
+	struct rte_eth_dev_data *data = dev->data;
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_vsi *vsi = pf->main_vsi;
+	struct rte_ether_addr *macaddr;
+	int ret;
+
+	macaddr = &data->mac_addrs[index];
+	ret = nse_remove_mac_filter(vsi, macaddr);
+	if (ret)
+		PMD_DRV_LOG(ERR, "Failed to remove MAC filter, ret=%d", ret);
+}
+
+static int
+nse_set_mc_addr_list(struct rte_eth_dev *dev,
+		     struct rte_ether_addr *mc_addr_set, u32 nb_mc_addr)
+{
+	u32 nb_old = 0, removed = 0, added = 0;
+	struct rte_ether_addr *old_addrs = NULL;
+	struct nse_pf *pf = nse_dev_pf(dev);
+	struct nse_vsi *vsi = pf->main_vsi;
+	struct nse_mac_filter *f;
+	int ret, rollback_ret;
+	u32 i;
+
+	if (nb_mc_addr > NSE_MAIN_VSI_NUM_MACADDR_MAX)
+		return -ENOSPC;
+	if (nb_mc_addr != 0 && mc_addr_set == NULL)
+		return -EINVAL;
+
+	for (i = 0; i < nb_mc_addr; i++) {
+		if (!is_multicast_ether_addr(&mc_addr_set[i]) ||
+		    is_broadcast_ether_addr(&mc_addr_set[i]))
+			return -EINVAL;
+	}
+
+	if (vsi->main_vsi_mac_num != 0) {
+		old_addrs = rte_malloc(NULL,
+				       sizeof(*old_addrs) * vsi->main_vsi_mac_num, 0);
+		if (old_addrs == NULL)
+			return -ENOMEM;
+	}
+
+	TAILQ_FOREACH(f, &vsi->main_vsi_mac_list, next) {
+		if (is_multicast_ether_addr(&f->mac_info.mac_addr) &&
+		    !is_broadcast_ether_addr(&f->mac_info.mac_addr))
+			ether_addr_copy(&old_addrs[nb_old++],
+					&f->mac_info.mac_addr);
+	}
+
+	/* Replace the multicast list, preserving unicast and broadcast filters. */
+	for (; removed < nb_old; removed++) {
+		ret = nse_remove_mac_filter(vsi, &old_addrs[removed]);
+		if (ret)
+			goto rollback;
+	}
+
+	for (; added < nb_mc_addr; added++) {
+		ret = nse_add_mac_filter(vsi, &mc_addr_set[added]);
+		if (ret)
+			goto rollback;
+	}
+
+	rte_free(old_addrs);
+	return 0;
+
+rollback:
+	while (added != 0) {
+		rollback_ret = nse_remove_mac_filter(vsi, &mc_addr_set[--added]);
+		if (rollback_ret)
+			PMD_DRV_LOG(ERR, "Failed to roll back multicast addition: %d",
+				    rollback_ret);
+	}
+	while (removed != 0) {
+		rollback_ret = nse_add_mac_filter(vsi, &old_addrs[--removed]);
+		if (rollback_ret)
+			PMD_DRV_LOG(ERR, "Failed to roll back multicast removal: %d",
+				    rollback_ret);
+	}
+
+	rte_free(old_addrs);
+	return ret;
+}
+
 void
 nse_set_no_poll(struct nse_hw *hw, bool link_change)
 {
@@ -1627,6 +1889,10 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 	.dev_set_link_down = nse_dev_set_link_down,
 	.dev_infos_get = nse_dev_info_get,
 	.link_update = nse_link_update,
+	.mac_addr_set = nse_macaddr_set,
+	.mac_addr_add = nse_macaddr_add,
+	.mac_addr_remove = nse_macaddr_remove,
+	.set_mc_addr_list = nse_set_mc_addr_list,
 	.dev_supported_ptypes_get = nse_dev_supported_ptypes_get,
 	.rx_queue_start = nse_rx_queue_start,
 	.rx_queue_stop = nse_rx_queue_stop,
diff --git a/drivers/net/nse/nse_fltr.c b/drivers/net/nse/nse_fltr.c
index 272013aa95..1cd98fa02b 100644
--- a/drivers/net/nse/nse_fltr.c
+++ b/drivers/net/nse/nse_fltr.c
@@ -71,6 +71,35 @@ nse_fltr_add_mac_to_list(struct nse_vsi *vsi, struct list_head *list,
 	return nse_fltr_add_entry_to_list(&info, list);
 }
 
+/**
+ * nse_fltr_prepare_mac - add or remove MAC rule
+ * @vsi: pointer to VSI struct
+ * @mac: MAC address to add
+ * @act_type: act_type to be performed on filter match
+ * @mac_action: pointer to add or remove MAC function
+ */
+static int
+nse_fltr_prepare_mac(struct nse_vsi *vsi, const u8 *mac,
+		     enum nse_sw_fwd_act_type act_type,
+		     int (*mac_action)(struct nse_vsi *, struct list_head *))
+{
+	struct list_head tmp_list;
+	int status;
+
+	init_list_head(&tmp_list);
+
+	status = nse_fltr_add_mac_to_list(vsi, &tmp_list, mac, act_type);
+	if (status) {
+		nse_fltr_free_list(&tmp_list);
+		return status;
+	}
+
+	status = mac_action(vsi, &tmp_list);
+	nse_fltr_free_list(&tmp_list);
+
+	return status;
+}
+
 /**
  * nse_fltr_prepare_mac_and_broadcast - add or remove MAC and broadcast filter
  * @vsi: pointer to VSI struct
@@ -113,12 +142,20 @@ nse_fltr_add_mac_list(struct nse_vsi *vsi, struct list_head *list)
 	return nse_add_mac_rule(vsi->hw, list);
 }
 
+static int
+nse_fltr_remove_mac_list(struct nse_vsi *vsi, struct list_head *list)
+{
+	if (!list || !vsi->hw)
+		return NSE_ERR_PARAM;
+
+	return nse_remove_rule_list(vsi->hw, list, RTE_BIT32(NSE_SW_LKUP_MAC));
+}
+
 static int
 nse_fltr_add_mac_flex(struct nse_vsi *vsi, const u8 *mac,
 		      enum nse_sw_fwd_act_type act_type)
 {
-	return nse_fltr_prepare_mac_and_broadcast(vsi, mac, act_type,
-						  nse_fltr_add_mac_list);
+	return nse_fltr_prepare_mac(vsi, mac, act_type, nse_fltr_add_mac_list);
 }
 
 static int
@@ -165,6 +202,27 @@ nse_fltr_add_mac_legacy(struct nse_vsi *vsi, const u8 *mac,
 	return status;
 }
 
+/**
+ * nse_fltr_add_mac - add single MAC filter
+ * @vsi: pointer to VSI struct
+ * @mac: MAC to add
+ * @act_type: act_type to be performed on filter match
+ */
+int
+nse_fltr_add_mac(struct nse_vsi *vsi, const u8 *mac,
+		 enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status = NSE_SUCCESS;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		status = nse_fltr_add_mac_flex(vsi, mac, act_type);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		status = nse_fltr_add_mac_legacy(vsi, mac, act_type);
+
+	return status;
+}
+
 static int
 nse_fltr_remove_mac_legacy(struct nse_vsi *vsi, const u8 *mac,
 			   enum nse_sw_fwd_act_type act_type)
@@ -209,6 +267,43 @@ nse_fltr_remove_mac_legacy(struct nse_vsi *vsi, const u8 *mac,
 	return NSE_SUCCESS;
 }
 
+static int
+nse_fltr_remove_mac_flex(struct nse_vsi *vsi, const u8 *mac,
+			 enum nse_sw_fwd_act_type act_type)
+{
+	return nse_fltr_prepare_mac(vsi, mac, act_type,
+				    nse_fltr_remove_mac_list);
+}
+
+/**
+ * nse_fltr_remove_mac - remove MAC filter
+ * @vsi: pointer to VSI struct
+ * @mac: filter MAC to remove
+ * @act_type: act_type to remove
+ */
+int
+nse_fltr_remove_mac(struct nse_vsi *vsi, const u8 *mac,
+		    enum nse_sw_fwd_act_type act_type)
+{
+	struct nse_hw *hw = vsi->hw;
+	int status = NSE_SUCCESS;
+
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
+		status = nse_fltr_remove_mac_flex(vsi, mac, act_type);
+	else if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		status = nse_fltr_remove_mac_legacy(vsi, mac, act_type);
+
+	return status;
+}
+
+static int
+nse_fltr_add_mac_and_broadcast_flex(struct nse_vsi *vsi, const u8 *mac,
+				    enum nse_sw_fwd_act_type act_type)
+{
+	return nse_fltr_prepare_mac_and_broadcast(vsi, mac, act_type,
+						  nse_fltr_add_mac_list);
+}
+
 /**
  * nse_fltr_add_mac_and_broadcast - add single MAC and broadcast
  * @vsi: pointer to VSI struct
@@ -223,7 +318,7 @@ nse_fltr_add_mac_and_broadcast(struct nse_vsi *vsi, const u8 *mac,
 	int status;
 
 	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_FLEX))
-		return nse_fltr_add_mac_flex(vsi, mac, act_type);
+		return nse_fltr_add_mac_and_broadcast_flex(vsi, mac, act_type);
 
 	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY)) {
 		u8 broadcast[ETH_ALEN] = {0xff, 0xff, 0xff, 0xff, 0xff, 0xff};
diff --git a/drivers/net/nse/nse_fltr.h b/drivers/net/nse/nse_fltr.h
index d72c0de981..dab6e59165 100644
--- a/drivers/net/nse/nse_fltr.h
+++ b/drivers/net/nse/nse_fltr.h
@@ -4,9 +4,15 @@
 #ifndef _NSE_FLTR_H_
 #define _NSE_FLTR_H_
 
+int
+nse_fltr_add_mac(struct nse_vsi *vsi, const u8 *mac,
+		 enum nse_sw_fwd_act_type act_type);
 int
 nse_fltr_add_mac_and_broadcast(struct nse_vsi *vsi, const u8 *mac,
 			       enum nse_sw_fwd_act_type act_type);
+int
+nse_fltr_remove_mac(struct nse_vsi *vsi, const u8 *mac,
+		    enum nse_sw_fwd_act_type act_type);
 void
 nse_fltr_cfg_sw_lldp(struct nse_vsi *vsi, bool tx, bool create);
 void
diff --git a/drivers/net/nse/nse_osdep.h b/drivers/net/nse/nse_osdep.h
index 39e70a8058..6c5ab64bdc 100644
--- a/drivers/net/nse/nse_osdep.h
+++ b/drivers/net/nse/nse_osdep.h
@@ -49,9 +49,11 @@ typedef int64_t         s64;
 #define ether_addr_copy(x, y) memcpy(x, y, RTE_ETHER_ADDR_LEN)
 #define ether_addr_equal(x, y) rte_is_same_ether_addr((const struct rte_ether_addr *)x, \
 						      (const struct rte_ether_addr *)y)
+#define is_valid_ether_addr(x) rte_is_valid_assigned_ether_addr((const struct rte_ether_addr *)x)
 #define is_zero_ether_addr(x) rte_is_zero_ether_addr((const struct rte_ether_addr *)x)
 #define is_broadcast_ether_addr(x) rte_is_broadcast_ether_addr((const struct rte_ether_addr *)x)
 #define is_unicast_ether_addr(x) rte_is_unicast_ether_addr((const struct rte_ether_addr *)x)
+#define is_multicast_ether_addr(x) rte_is_multicast_ether_addr((const struct rte_ether_addr *)x)
 
 static inline uint32_t
 readl(volatile void *addr)
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index e91587af4c..0599d7f45d 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -88,6 +88,7 @@ struct nse_pf {
 	struct nse_adapter *adapter;
 	struct rte_eth_dev_data *dev_data;
 	bool adapter_stopped;
+	struct rte_ether_addr dev_addr; /* PF device mac address */
 	nse_declare_bitmap(flags, NSE_PF_FLAGS_NBITS);
 	nse_declare_bitmap(state, NSE_STATE_NBITS);
 
-- 
2.51.0


