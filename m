Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A55606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:56:42 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 636144041D;
	Thu, 24 Dec 2026 03:55:17 +0100 (CET)
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
 by mails.dpdk.org (Postfix) with ESMTPS id 75B64402C1
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:13 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080906t65c7d655
X-QQ-Originating-IP: 3caKA7n5Jf2PcNP53P71n2bltUc58dsEBYQNg3ZL5fI=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14844951597235562175
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 11/29] net/nse: initialize PF resource trackers
Date: Thu, 24 Dec 2026 10:54:14 +0800
Message-Id: <20261224025432.17972-12-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N/ZJtBu8SqsL+ZE6JkAcb3Yx+g239exOiYPm4+S5MuakEFZsoHebbNZd
 BI6czDES2bUysAehq5PWfGFevhikKnAYLje2uVuU8PCbEq8NXNQtqNe7RhFTu48BpDeWugI
 oNYPbyw8hkm4dg6L7hc0I+RU52YiqC3YDfwyVvEIwFpKo3XiIZjBVXIlS5yC6bz96Kyixmm
 Pe3R7hQ1Y1Vqhek6YWHBHXeDzfVjKod2IeeYDocyqMbJvI9JeE60osqX0xI1EyFjYGAad8Z
 MKALCkq8KyxKwxSJLpZ2GP00s9ZcvQH9EsciW2FfYzLX+goTGKwYpTE6V5sbiVN1Nf+O39d
 QXAm44lW8broGGuhwMokbe078Yh98YRrZPf+bsTEthmhxwC9bgq4NYJ0sL961rmSCNV0+8N
 XOwBGV/qRNlPt7lD4YDKCgbjVDlrhZzG0oVf4jy5hLnhByCrNR+eeSdbUSPiR3hszxheM4x
 iBrUz2ccST3nVaFYMMPee6g+sz3/q9H9WjNjSWxmzVbVTCExjOkpivVZAG0U1Z3flzjrJQO
 I4DsQ+Vpoi5jTpeIuwY4/l/KJPddcrm8GS6oj4Tt4cXq/zJ1Q2afgPR/opWlurv9aeg0IOM
 do9qhXZsJ1A7OXnmlzul6QEew/z3lV2ef54Tc7Qc+lTt7TNQXLkeF+xJNKsOSGOKfT9C/Zc
 fSM+NgwjGpAsPh8MPK4dlOyS6ECxxiWSMO/hYLXNRARQV5RIkINH3ByaEJD5COEttUd56aA
 7+Ophv4OGAUbKX94PcNvWtpPVgyKhQ5FMU0YR27SZ6dhiGnts3gbqZYCxX/c15oxI+4dzgW
 uu+IybrkjHLcRQGPJA2U9tbAozrxEG1Z0jYpsGddXjqZY/EOf/K65MaiaX+Ak4o3HkEua4i
 3/h7d8H/2BVk54CnBSjtiSzYOeHiG5ElyLH3kzQm6GkEtUSX47e+Dt3+gHzHad8Kw0v63ns
 lbSoPAYFZ6fqDlJ1hi5qGJ37qqiXB8WQFhBppU4/cab9ShjjlTA3EEmhqrICHBkhNfObr2c
 f4RAeIdJdBKBCVnXXQJHcMHZGMPawzDKcHyFOjuJI6UK2cG1tMa3d/kaF51qs=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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

Initialize trackers for VSI IDs, LAN Rx/Tx queues, optional Tx completion
queues, RSS lookup tables and PF interrupt vectors during probe.

Release initialized resources on probe failures and device close.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/meson.build  |   1 +
 drivers/net/nse/nse_ethdev.c |  57 ++++++++++-
 drivers/net/nse/nse_lib.c    | 179 +++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_lib.h    |  16 ++++
 drivers/net/nse/nse_type.h   |  23 +++++
 5 files changed, 275 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/nse/nse_lib.c
 create mode 100644 drivers/net/nse/nse_lib.h

diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index 6a374cc1c1..31f0be24d6 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -12,6 +12,7 @@ sources = files(
         'nse_lmac_phy.c',
         'nse_switch.c',
         'nse_sched.c',
+        'nse_lib.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 867b2844b2..664de4a21c 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -4,6 +4,7 @@
 #include <errno.h>
 #include <stdlib.h>
 #include <ethdev_pci.h>
+#include <rte_interrupts.h>
 #include <rte_kvargs.h>
 #include <rte_log.h>
 
@@ -13,6 +14,7 @@
 #include "nse_logs.h"
 #include "nse_common.h"
 #include "nse_ethdev.h"
+#include "nse_lib.h"
 
 #define NSE_HW_DEBUG_MASK_ARG		"hw_debug_mask"
 #define NSE_TIMEOUT_SCALE_ARG		"timeout_scale"
@@ -261,16 +263,64 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		goto err_deinit_pf;
 	}
 
+	ret = nse_init_vsi_scheme(pf);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: init_vsi_scheme(), ret=%d", ret);
+		goto err_deinit_pf;
+	}
+
+	ret = nse_init_lanq_scheme(pf);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: init_lanq_scheme(), ret=%d", ret);
+		goto err_clear_vsi;
+	}
+
+	ret = nse_init_rss_scheme(pf);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: init_rss_scheme(), ret=%d", ret);
+		goto err_clear_lanq;
+	}
+
+	ret = nse_init_interrupt_scheme(pf);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: init_interrupt_scheme(), ret=%d", ret);
+		goto err_clear_rss;
+	}
+
+	if (pf->irq_tracker_self_region_size > rte_intr_nb_intr_get(pci_dev->intr_handle)) {
+		ret = rte_intr_event_list_update(pci_dev->intr_handle,
+						 pf->irq_tracker_self_region_size);
+		if (ret) {
+			PMD_INIT_LOG(ERR, "FAIL: intr_event_list_update(), ret=%d", ret);
+			goto err_clear_interrupt;
+		}
+	}
+
+	ret = rte_intr_max_intr_set(pci_dev->intr_handle,
+				   pf->irq_tracker_self_region_size);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: intr_max_intr_set(), ret=%d", ret);
+		goto err_clear_interrupt;
+	}
+
 	ret = nse_init_mac_address(dev);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "FAIL: init_mac_address(), ret=%d", ret);
-		goto err_deinit_pf;
+		goto err_clear_interrupt;
 	}
 
 	hw->probe_remove_state = 0;
 
 	return 0;
 
+err_clear_interrupt:
+	nse_clear_interrupt_scheme(pf);
+err_clear_rss:
+	nse_clear_rss_scheme(pf);
+err_clear_lanq:
+	nse_clear_lanq_scheme(pf);
+err_clear_vsi:
+	nse_clear_vsi_scheme(pf);
 err_deinit_pf:
 	nse_deinit_pf(pf);
 	nse_deinit_hw(hw);
@@ -300,6 +350,11 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	struct nse_hw *hw = &ad->hw;
 	struct nse_pf *pf = &ad->pf;
 
+	nse_clear_interrupt_scheme(pf);
+	nse_clear_rss_scheme(pf);
+	nse_clear_lanq_scheme(pf);
+	nse_clear_vsi_scheme(pf);
+
 	nse_deinit_pf(pf);
 	nse_deinit_hw(hw);
 
diff --git a/drivers/net/nse/nse_lib.c b/drivers/net/nse/nse_lib.c
new file mode 100644
index 0000000000..2884b7eeb5
--- /dev/null
+++ b/drivers/net/nse/nse_lib.c
@@ -0,0 +1,179 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include <ethdev_driver.h>
+
+#include "nse_type.h"
+#include "nse_ethdev.h"
+#include "nse_logs.h"
+#include "nse_lib.h"
+
+int nse_init_vsi_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	nse_init_lock(&pf->vsi_tracker_mutex);
+
+	pf->next_nonvf_vsi = 0;
+	pf->nonvf_vsi_region_size = pf->vsi_space_size;
+
+	pf->vsi_tracker = rte_zmalloc(NULL,
+				      nse_struct_size(pf->vsi_tracker, list,
+						      pf->vsi_space_size), 0);
+	if (!pf->vsi_tracker)
+		goto err;
+
+	pf->vsi_tracker->num_entries = pf->vsi_space_size;
+	pf->vsi_tracker->end = pf->vsi_space_size;
+
+	pf->vsi = rte_zmalloc(NULL, pf->vsi_space_size * sizeof(*pf->vsi), 0);
+	if (!pf->vsi)
+		goto err;
+
+	return 0;
+
+err:
+	nse_clear_vsi_scheme(pf);
+	return -ENOMEM;
+}
+
+void nse_clear_vsi_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	if (pf->vsi_tracker) {
+		rte_free(pf->vsi_tracker);
+		pf->vsi_tracker = NULL;
+	}
+
+	if (pf->vsi) {
+		rte_free(pf->vsi);
+		pf->vsi = NULL;
+	}
+}
+
+int nse_init_lanq_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	nse_init_lock(&pf->lan_rxq_tracker_mutex);
+	nse_init_lock(&pf->lan_txq_tracker_mutex);
+	nse_init_lock(&pf->lan_txcq_tracker_mutex);
+
+	pf->lan_rxq_tracker = rte_zmalloc(NULL,
+					  nse_struct_size(pf->lan_rxq_tracker,
+							  list,
+							  pf->lan_rxq_space_size),
+					  0);
+	pf->lan_txq_tracker = rte_zmalloc(NULL,
+					  nse_struct_size(pf->lan_txq_tracker,
+							  list,
+							  pf->lan_txq_space_size),
+					  0);
+
+	if (!pf->lan_rxq_tracker || !pf->lan_txq_tracker)
+		goto err;
+
+	pf->lan_rxq_tracker->num_entries = pf->lan_rxq_space_size;
+	pf->lan_rxq_tracker->end = pf->lan_rxq_space_size;
+	pf->lan_txq_tracker->num_entries = pf->lan_txq_space_size;
+	pf->lan_txq_tracker->end = pf->lan_txq_space_size;
+
+	if (pf->lan_txcq_space_valid && pf->sw_conf.lan_tx_use_cq) {
+		pf->lan_txcq_tracker = rte_zmalloc(NULL,
+						   nse_struct_size(pf->lan_txcq_tracker,
+								   list,
+								   pf->lan_txcq_space_size),
+						   0);
+		if (!pf->lan_txcq_tracker)
+			goto err;
+
+		pf->lan_txcq_tracker->num_entries = pf->lan_txcq_space_size;
+		pf->lan_txcq_tracker->end = pf->lan_txcq_space_size;
+	}
+
+	return 0;
+
+err:
+	nse_clear_lanq_scheme(pf);
+	return -ENOMEM;
+}
+
+void nse_clear_lanq_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	if (pf->lan_rxq_tracker) {
+		rte_free(pf->lan_rxq_tracker);
+		pf->lan_rxq_tracker = NULL;
+	}
+
+	if (pf->lan_txq_tracker) {
+		rte_free(pf->lan_txq_tracker);
+		pf->lan_txq_tracker = NULL;
+	}
+
+	if (pf->lan_txcq_tracker) {
+		rte_free(pf->lan_txcq_tracker);
+		pf->lan_txcq_tracker = NULL;
+	}
+}
+
+int nse_init_rss_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	nse_init_lock(&pf->rss_lut_tracker_mutex);
+
+	pf->rss_lut_tracker = rte_zmalloc(NULL,
+					  nse_struct_size(pf->rss_lut_tracker,
+							  list,
+							  pf->rss_lut_size),
+					  0);
+	if (!pf->rss_lut_tracker)
+		return -ENOMEM;
+
+	pf->rss_lut_tracker->num_entries = pf->rss_lut_size;
+	pf->rss_lut_tracker->end = pf->rss_lut_size;
+
+	return 0;
+}
+
+void nse_clear_rss_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	if (pf->rss_lut_tracker) {
+		rte_free(pf->rss_lut_tracker);
+		pf->rss_lut_tracker = NULL;
+	}
+}
+
+int nse_init_interrupt_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	nse_init_lock(&pf->irq_tracker_self_region_mutex);
+
+	pf->irq_tracker_self_region = rte_zmalloc(NULL,
+			nse_struct_size(pf->irq_tracker_self_region, list,
+					pf->irq_space_size), 0);
+	if (!pf->irq_tracker_self_region)
+		return -ENOMEM;
+
+	pf->irq_tracker_self_region->num_entries = pf->irq_space_size;
+	pf->irq_tracker_self_region->end = pf->irq_space_size;
+	pf->irq_tracker_self_region_size = pf->irq_space_size;
+
+	return 0;
+}
+
+void nse_clear_interrupt_scheme(struct nse_pf *pf)
+{
+	nse_ftrace(nse_pf_hw(pf), NSE_DBG_SYS);
+
+	if (pf->irq_tracker_self_region) {
+		rte_free(pf->irq_tracker_self_region);
+		pf->irq_tracker_self_region = NULL;
+	}
+}
diff --git a/drivers/net/nse/nse_lib.h b/drivers/net/nse/nse_lib.h
new file mode 100644
index 0000000000..3ab73b54be
--- /dev/null
+++ b/drivers/net/nse/nse_lib.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_LIB_H_
+#define _NSE_LIB_H_
+
+int nse_init_vsi_scheme(struct nse_pf *pf);
+void nse_clear_vsi_scheme(struct nse_pf *pf);
+int nse_init_lanq_scheme(struct nse_pf *pf);
+void nse_clear_lanq_scheme(struct nse_pf *pf);
+int nse_init_rss_scheme(struct nse_pf *pf);
+void nse_clear_rss_scheme(struct nse_pf *pf);
+int nse_init_interrupt_scheme(struct nse_pf *pf);
+void nse_clear_interrupt_scheme(struct nse_pf *pf);
+
+#endif /* !_NSE_LIB_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index d4eaa522b6..189c7260cd 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -41,6 +41,12 @@ struct nse_pf_sw_conf {
 	bool lan_tx_use_cq_for_vf;
 };
 
+struct nse_res_tracker {
+	u16 num_entries;
+	u16 end;
+	u16 list[];
+};
+
 struct nse_pf {
 	struct nse_adapter *adapter;
 	nse_declare_bitmap(flags, NSE_PF_FLAGS_NBITS);
@@ -54,6 +60,11 @@ struct nse_pf {
 
 	u16 vsi_space_start;
 	u16 vsi_space_size;
+	struct nse_res_tracker *vsi_tracker;
+	struct nse_lock vsi_tracker_mutex;
+	struct nse_vsi **vsi; /* VSIs created by the driver */
+	u16 next_nonvf_vsi; /* Next free slot in pf->vsi[], for non-VF VSI - 0-based */
+	u16 nonvf_vsi_region_size;
 
 	u16 lan_rxq_space_start;
 	u16 lan_rxq_space_size;
@@ -62,13 +73,25 @@ struct nse_pf {
 	u16 lan_txcq_space_start;
 	u16 lan_txcq_space_size;
 	u16 lan_txcq_space_valid;
+	struct nse_res_tracker *lan_rxq_tracker;
+	struct nse_res_tracker *lan_txq_tracker;
+	struct nse_res_tracker *lan_txcq_tracker;
+	struct nse_lock lan_rxq_tracker_mutex;
+	struct nse_lock lan_txq_tracker_mutex;
+	struct nse_lock lan_txcq_tracker_mutex;
 
 	u16 rss_lut_start;
 	u16 rss_lut_size;
+	struct nse_res_tracker *rss_lut_tracker;
+	struct nse_lock rss_lut_tracker_mutex;
 
 	u16 irq_space_start;
 	u16 irq_space_size;
 
+	struct nse_res_tracker *irq_tracker_self_region;
+	u16 irq_tracker_self_region_size;
+	struct nse_lock irq_tracker_self_region_mutex;
+
 	struct nse_dma_mem tso_hsb;
 	bool tso_hsb_usable;
 };
-- 
2.51.0

