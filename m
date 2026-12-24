Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D119606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:58:16 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EB8E44042F;
	Thu, 24 Dec 2026 03:55:36 +0100 (CET)
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
 by mails.dpdk.org (Postfix) with ESMTPS id DF426402BA
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:32 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080924t9a3c3e6e
X-QQ-Originating-IP: gQzw4kXLUXF/zLHUqQm+yqG86c6y1ZkKSQSYsB4fH+0=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:55:23 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8283250498108923663
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 19/29] net/nse: add service task and AdminQ event handling
Date: Thu, 24 Dec 2026 10:54:22 +0800
Message-Id: <20261224025432.17972-20-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OPtS5Xt3l5tA7ZC6/sXXpGKGetb86O92SM2L6KJISzCh9yaoIOx0q1JG
 kapUuJtjVzssBV1WUaoDTHdTGD9qNYDRXmyTzA15pfCrKpcWhf/EATE93d22cKkdyMW6AF8
 q8sgFsTttfocktDGoCgrBbih1MD3wltbh651+vVZDiMkGhqK1myOsj5wm0NLxSbHQDxsdeC
 Gg1Zn0Jdsiycvl2U9i7AhVruXgZ6UwJAdFADNOzEROHTFkJDTAQrDfMfdRXBaoyc6N3xp+J
 WOlkKZ1bDyR4EHnHVCUmQnWSbog7eeBORgC1x9GC076z7Zrx4txauAbsupkcVXDob6BvWGG
 AwEDgfYSVQ7Mv4JZxz2mLajGLO6Zi+kmERlaQOJGEm4lq68sCfK8DfKI6+FDanAtCmJaRGg
 hyNCiUwq9rx3Yv5sCOJi4jK0VKWE8chzf0nmoh4Wxcy6MG4mto0vCtyXaSQBas2g1kvNM+Y
 2bRFv4CalFw2LmhlRe3uZ/L1B/qgLTwcJW5DsFelaueyh06mGOb8Y1B9QT5uz0ne9psbHs7
 f4x5hRyJwpK/unEEa3rWpJ1yq+lH6a3uE+IQEgIFSxFpYz/TCAHnr3dPi8TD8zmYbHqcgiH
 x9i39TFAn/u6THoP2Kxk/sl582ATqiOcGi48nHKlr+e9r3mG/0Aj2cCnbZDRnf4NqwMYB1t
 8BoO5DiW49ILP7KLUpCvJ/KnV0EgD5RnObkSN2WG+Um3UxUuyeHaZojkXqZPMPoiqtlpbJR
 giZ3Dlp4OPU7PgRdyQDngz5HoC5pRTP71p7+ZFwAtTr88fDC2A/pOiVxAwEdkPdSoeFjogG
 tTLXsn5BtpRqKjTm3Y8xUO9gMb4ry7OYB+b1Zc2ANSQQN/u0AOOvsnGoV13gY8/TB4AXihE
 5o69jtR5lLiw0C0XFWLirocuO69+GRlG31ehIgg3HKtELGVixazIpCx4iRVkh9BLYmsk6jD
 +TZrBMCFcIq03r26gBcPPtHpXQ6RhlPe63tOPWkPeQf2RUP5Uv5vyhd7jML6sRVrzcZH0Tn
 3vO8ZiO2q0TCzyxpYPpQPu9ReUowT1Kk0kci53BFqCKchM9i8p9SlYa/uNx0qTX+XC3naf1
 IbKqs2EvXkp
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

Read events from the AdminQ receive queue, restoring cleaned descriptors
and reclaiming event buffers.

Add the background service task, its timer and scheduling helpers, and
start and stop it during device initialization and close. Schedule the
service task from the PF interrupt handler and drain pending AdminQ
events from the clean AdminQ subtask.

Add an event handler thread to deliver ethdev events asynchronously and
manage its lifetime during device probe and remove.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/nse_aqm.c    | 116 ++++++++++++++++++-
 drivers/net/nse/nse_aqm.h    |   9 ++
 drivers/net/nse/nse_common.c | 171 +++++++++++++++++++++++++++
 drivers/net/nse/nse_common.h |   2 +
 drivers/net/nse/nse_ethdev.c | 218 +++++++++++++++++++++++++++++++++--
 drivers/net/nse/nse_ethdev.h |  11 ++
 6 files changed, 519 insertions(+), 8 deletions(-)

diff --git a/drivers/net/nse/nse_aqm.c b/drivers/net/nse/nse_aqm.c
index 973a8053be..719168a448 100644
--- a/drivers/net/nse/nse_aqm.c
+++ b/drivers/net/nse/nse_aqm.c
@@ -36,7 +36,7 @@ static void nse_aq_rq_unlock(struct nse_aqm *aqm)
 	nse_release_lock(&aqm->rq_lock);
 }
 
-static bool nse_is_regval_reset_magic(u32 regval)
+bool nse_is_regval_reset_magic(u32 regval)
 {
 	return (regval == NSE_REG_VALUE_RESET_MAGIC_1) ||
 	       (regval == NSE_REG_VALUE_RESET_MAGIC_2) ||
@@ -682,6 +682,120 @@ static void nse_debug_aqm(struct nse_hw *hw, struct nse_aq_desc *desc,
 	}
 }
 
+/**
+ * nse_clean_rq_elem
+ * @hw: pointer to the HW struct
+ * @e: event info from the receive descriptor, includes any buffers
+ * @pending: number of events that could be left to process
+ *
+ * This function cleans one Admin Receive Queue element and returns
+ * the contents through e. It can also return how many events are
+ * left to process through 'pending'.
+ */
+int nse_clean_rq_elem(struct nse_hw *hw, struct nse_rq_event_info *e,
+		      u16 *pending)
+{
+	struct nse_aqm *aqm = &hw->adminq;
+	struct nse_aqm_ring *rq = &aqm->rq;
+	u16 ntc = rq->next_to_clean;
+	u16 desc_idx, datalen, flags;
+	enum nse_aq_err rq_last_status;
+	struct nse_aq_desc *desc;
+	struct nse_dma_mem *bi;
+	u32 head_val;
+	u16 ntu;
+	int ret_code = NSE_SUCCESS;
+
+	if (nse_is_reset_in_progress(hw)) {
+		nse_debug(hw, NSE_DBG_AQM_MSG,
+			  "[%s, %d] reset_in_progress() = TRUE, return AQ_NO_WORK",
+			  __func__, __LINE__);
+		return NSE_ERR_AQ_NO_WORK;
+	}
+
+	/* pre-clean the event info */
+	memset(&e->desc, 0, sizeof(e->desc));
+
+	/* take the lock before we start messing with the ring */
+	nse_aq_rq_lock(aqm);
+
+	if (!rq->count) {
+		nse_err(hw, "Control Receive queue not initialized.");
+		ret_code = NSE_ERR_AQ_EMPTY;
+		goto clean_rq_elem_err;
+	}
+
+	/* set next_to_use to head */
+	head_val = rd32(hw, rq->head);
+	if (nse_is_regval_reset_magic(head_val)) {
+		nse_err(hw, "[%s] reset detected, return early", __func__);
+		ret_code = NSE_ERR_AQ_EMPTY;
+		goto clean_rq_elem_err;
+	}
+
+	ntu = (u16)(head_val & NSE_REG_AQM_QHEAD_M);
+
+	if (ntu == ntc) {
+		/* nothing to do - shouldn't need to update ring's values */
+		ret_code = NSE_ERR_AQ_NO_WORK;
+		goto clean_rq_elem_out;
+	}
+
+	/* now clean the next descriptor */
+	desc = NSE_AQ_DESC(rq, ntc);
+	desc_idx = ntc;
+
+	flags = le16_to_cpu(desc->flags);
+	rq_last_status = NSE_AQ_FLAG_RC(flags);
+	if (rq_last_status != NSE_AQ_RC_OK) {
+		ret_code = NSE_ERR_AQ_ERROR;
+		nse_err(hw,
+			"Control Receive Queue Event 0x%04X received with error 0x%X",
+			le16_to_cpu(desc->opcode), rq_last_status);
+	}
+	memcpy(&e->desc, desc, sizeof(e->desc));
+	datalen = le16_to_cpu(desc->datalen);
+	e->msg_len = MIN_T(u16, datalen, e->buf_len);
+	if (e->msg_buf && e->msg_len)
+		memcpy(e->msg_buf, rq->bi[desc_idx].va, e->msg_len);
+
+	nse_debug(hw, NSE_DBG_AQM_DESC, "ARQ: desc and buffer:");
+	nse_debug_aqm(hw, desc, e->msg_buf, rq->buf_size);
+
+	/* Restore the original datalen and buffer address in the desc,
+	 * FW updates datalen to indicate the event message size
+	 */
+	bi = &rq->bi[ntc];
+	memset(desc, 0, sizeof(*desc));
+	desc->flags = cpu_to_le16(NSE_AQ_FLAG_BUF);
+	if (rq->buf_size > NSE_AQ_LARGE_BUF)
+		desc->flags |= cpu_to_le16(NSE_AQ_FLAG_LB);
+	desc->datalen = cpu_to_le16(bi->size);
+	desc->addr_high = cpu_to_le32(HI_DWORD(bi->pa));
+	desc->addr_low = cpu_to_le32(LO_DWORD(bi->pa));
+
+	/* set tail = the last cleaned desc index. */
+	wr32(hw, rq->tail, ntc);
+	/* ntc is updated to tail + 1 */
+	ntc++;
+	if (ntc == rq->count)
+		ntc = 0;
+	rq->next_to_clean = ntc;
+	rq->next_to_use = ntu;
+
+clean_rq_elem_out:
+	/* Set pending if needed, unlock and return */
+	if (pending) {
+		/* re-read HW head to calculate actual pending messages */
+		ntu = (u16)(rd32(hw, rq->head) & NSE_REG_AQM_QHEAD_M);
+		*pending = (u16)((ntc > ntu ? rq->count : 0) + (ntu - ntc));
+	}
+clean_rq_elem_err:
+	nse_aq_rq_unlock(aqm);
+
+	return ret_code;
+}
+
 static bool
 nse_sq_cmd_is_need_retry(u8 opc_category, u8 opc_subcode,
 			 u32 *retry_times, u32 *retry_interval_us)
diff --git a/drivers/net/nse/nse_aqm.h b/drivers/net/nse/nse_aqm.h
index aac24d72ec..4a9ca2914e 100644
--- a/drivers/net/nse/nse_aqm.h
+++ b/drivers/net/nse/nse_aqm.h
@@ -50,7 +50,16 @@ struct nse_aqm {
 	struct nse_lock rq_lock;	/* receive queue lock */
 };
 
+/* rq event information */
+struct nse_rq_event_info {
+	struct nse_aq_desc desc;
+	u16 msg_len;
+	u16 buf_len;
+	u8 *msg_buf;
+};
+
 void nse_fill_dflt_aq_desc(struct nse_aq_desc *desc,
 			   u8 opc_category, u8 opc_subcode);
+bool nse_is_regval_reset_magic(u32 regval);
 
 #endif /* _NSE_AQM_H_ */
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 6ab3e1b1bb..43f540384c 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -1,6 +1,14 @@
 /* SPDX-License-Identifier: BSD-3-Clause */
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
+#include <errno.h>
+#include <sys/queue.h>
+#include <unistd.h>
+
+#include <rte_stdatomic.h>
+#include <rte_tailq.h>
+#include <rte_thread.h>
+
 #include "ethdev_driver.h"
 
 #include "nse_osdep.h"
@@ -15,6 +23,169 @@
 #include "nse_switch.h"
 #include "nse_sched.h"
 
+#define NSE_MAX_EVENT_PENDING	16
+
+struct nse_event_element {
+	TAILQ_ENTRY(nse_event_element) next;
+	struct rte_eth_dev *dev;
+	enum rte_eth_event_type event;
+	void *param;
+	size_t param_alloc_size;
+	uint8_t param_alloc_data[];
+};
+
+struct nse_event_handler {
+	RTE_ATOMIC(uint16_t) ndev;
+	rte_thread_t tid;
+	int fd[2];
+	struct nse_lock lock;
+	TAILQ_HEAD(event_list, nse_event_element) pending;
+};
+
+static struct nse_event_handler event_handler = {
+	.fd = { -1, -1 },
+};
+
+static RTE_ATOMIC(uint32_t) nse_event_thread_run;
+
+static uint32_t
+nse_dev_event_handle(void *param __rte_unused)
+{
+	struct nse_event_handler *handler = &event_handler;
+	TAILQ_HEAD(event_list, nse_event_element) pending;
+	struct nse_event_element *pos, *tmp;
+	char unused[NSE_MAX_EVENT_PENDING];
+	ssize_t nr;
+
+	while (rte_atomic_load_explicit(&nse_event_thread_run,
+				       rte_memory_order_relaxed)) {
+		nr = read(handler->fd[0], unused, sizeof(unused));
+		if (nr <= 0)
+			break;
+
+		TAILQ_INIT(&pending);
+		nse_acquire_lock(&handler->lock);
+		TAILQ_CONCAT(&pending, &handler->pending, next);
+		nse_release_lock(&handler->lock);
+
+		RTE_TAILQ_FOREACH_SAFE(pos, &pending, next, tmp) {
+			TAILQ_REMOVE(&pending, pos, next);
+			rte_eth_dev_callback_process(pos->dev, pos->event,
+						     pos->param);
+			rte_free(pos);
+		}
+	}
+
+	return 0;
+}
+
+void
+nse_dev_event_post(struct rte_eth_dev *dev,
+		   enum rte_eth_event_type event,
+		   void *param, size_t param_alloc_size)
+{
+	struct nse_event_handler *handler = &event_handler;
+	struct nse_event_element *elem;
+	char notify_byte = 0;
+	ssize_t nw;
+
+	if (handler->fd[1] < 0)
+		return;
+
+	elem = rte_malloc(NULL, sizeof(*elem) + param_alloc_size, 0);
+	if (elem == NULL)
+		return;
+
+	elem->dev = dev;
+	elem->event = event;
+	elem->param = param;
+	elem->param_alloc_size = param_alloc_size;
+	if (param != NULL && param_alloc_size != 0) {
+		memcpy(elem->param_alloc_data, param, param_alloc_size);
+		elem->param = elem->param_alloc_data;
+	}
+
+	nse_acquire_lock(&handler->lock);
+	TAILQ_INSERT_TAIL(&handler->pending, elem, next);
+	nse_release_lock(&handler->lock);
+
+	nw = write(handler->fd[1], &notify_byte, sizeof(notify_byte));
+	RTE_SET_USED(nw);
+}
+
+int
+nse_dev_event_handler_init(void)
+{
+	struct nse_event_handler *handler = &event_handler;
+	int ret;
+
+	if (rte_atomic_fetch_add_explicit(&handler->ndev, 1,
+					  rte_memory_order_acq_rel) >= 1)
+		return 0;
+
+	ret = pipe(handler->fd);
+	if (ret != 0) {
+		ret = -errno;
+		goto err_ndev;
+	}
+
+	TAILQ_INIT(&handler->pending);
+	nse_init_lock(&handler->lock);
+	rte_atomic_store_explicit(&nse_event_thread_run, 1,
+				  rte_memory_order_relaxed);
+
+	ret = rte_thread_create_control(&handler->tid, "nse-event",
+					nse_dev_event_handle, NULL);
+	if (ret != 0) {
+		close(handler->fd[0]);
+		close(handler->fd[1]);
+		handler->fd[0] = -1;
+		handler->fd[1] = -1;
+		goto err_ndev;
+	}
+
+	return 0;
+
+err_ndev:
+	rte_atomic_fetch_sub_explicit(&handler->ndev, 1,
+				      rte_memory_order_release);
+	return ret;
+}
+
+void
+nse_dev_event_handler_fini(void)
+{
+	struct nse_event_handler *handler = &event_handler;
+	struct nse_event_element *pos, *tmp;
+	char notify_byte = 0;
+	ssize_t nw;
+
+	if (rte_atomic_fetch_sub_explicit(&handler->ndev, 1,
+					  rte_memory_order_acq_rel) > 1)
+		return;
+
+	rte_atomic_store_explicit(&nse_event_thread_run, 0,
+				  rte_memory_order_relaxed);
+	if (handler->fd[1] >= 0) {
+		nw = write(handler->fd[1], &notify_byte,
+			   sizeof(notify_byte));
+		RTE_SET_USED(nw);
+	}
+	rte_thread_join(handler->tid, NULL);
+
+	close(handler->fd[0]);
+	close(handler->fd[1]);
+	handler->fd[0] = -1;
+	handler->fd[1] = -1;
+
+	nse_acquire_lock(&handler->lock);
+	RTE_TAILQ_FOREACH_SAFE(pos, &handler->pending, next, tmp) {
+		TAILQ_REMOVE(&handler->pending, pos, next);
+		rte_free(pos);
+	}
+	nse_release_lock(&handler->lock);
+}
+
 static int nse_set_mac_type(struct nse_hw *hw)
 {
 	if (hw->vendor_id != PCI_VENDOR_ID_WANGXUN)
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 8e3876317d..08901aa4dc 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -22,6 +22,8 @@ int nse_aq_send_cmd(struct nse_hw *hw, struct nse_aq_desc *desc,
 		    void *buf, u16 buf_size);
 int nse_init_adminq(struct nse_hw *hw);
 void nse_shutdown_adminq(struct nse_hw *hw, bool drv_unloading);
+int nse_clean_rq_elem(struct nse_hw *hw, struct nse_rq_event_info *e,
+		      u16 *pending);
 int nse_init_hw(struct nse_hw *hw);
 void nse_deinit_hw(struct nse_hw *hw);
 
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 730c3ecd69..bcfc405fb7 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -4,6 +4,7 @@
 #include <errno.h>
 #include <stdlib.h>
 #include <ethdev_pci.h>
+#include <rte_alarm.h>
 #include <rte_interrupts.h>
 #include <rte_kvargs.h>
 #include <rte_log.h>
@@ -383,6 +384,179 @@ nse_interrupt_handler(void *param)
 	/* Enable interrupt */
 	nse_pf_enable_irq0(pf);
 	rte_intr_ack(dev->intr_handle);
+
+	nse_service_task_schedule(pf);
+}
+
+static void
+nse_handle_aq_msg(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	struct nse_rq_event_info event;
+	u16 pending, opcode;
+	int ret;
+
+	if (nse_is_bit_set(NSE_RESET_STATE_FAILED, hw->reset_state) ||
+	    nse_is_reset_in_progress(hw))
+		return;
+
+	event.buf_len = NSE_AQ_MAX_BUF_LEN;
+	event.msg_buf = rte_zmalloc(NULL, event.buf_len, 0);
+	if (!event.msg_buf) {
+		PMD_DRV_LOG(ERR, "Failed to allocate mem");
+		return;
+	}
+
+	pending = 1;
+	while (pending) {
+		ret = nse_clean_rq_elem(hw, &event, &pending);
+		if (ret == NSE_ERR_AQ_NO_WORK || ret == NSE_ERR_AQ_EMPTY)
+			break;
+		if (ret != NSE_SUCCESS) {
+			PMD_DRV_LOG(INFO,
+				    "Failed to read msg from AdminQ, ret=%d",
+				    ret);
+			break;
+		}
+
+		opcode = le16_to_cpu(event.desc.opcode);
+		PMD_DRV_LOG(INFO, "Receive Queue unknown event 0x%04x ignored",
+			    opcode);
+	}
+	rte_free(event.msg_buf);
+}
+
+static bool
+nse_aq_pending(struct nse_hw *hw)
+{
+	struct nse_aqm_ring *rq = &hw->adminq.rq;
+	u32 rq_head;
+	u16 ntu;
+
+	rq_head = rd32(hw, rq->head);
+	if (nse_is_regval_reset_magic(rq_head))
+		return false;
+
+	ntu = (u16)(rq_head & NSE_REG_AQM_QHEAD_M);
+	return rq->next_to_clean != ntu;
+}
+
+static void
+nse_clean_adminq_subtask(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	if (nse_is_reset_in_progress(hw)) {
+		nse_clear_bit(NSE_ADMINQ_EVENT_PENDING, pf->state);
+		return;
+	}
+
+	if (!nse_is_bit_set(NSE_ADMINQ_EVENT_PENDING, pf->state))
+		return;
+
+	nse_handle_aq_msg(pf);
+
+	nse_clear_bit(NSE_ADMINQ_EVENT_PENDING, pf->state);
+
+	if (nse_aq_pending(hw))
+		nse_handle_aq_msg(pf);
+}
+
+static void
+nse_service_task_complete(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	if (!nse_is_bit_set(NSE_SERVICE_SCHED, pf->state))
+		nse_warn(hw, "[%s] NSE_SERVICE_SCHED unset?", __func__);
+
+	nse_clear_bit(NSE_SERVICE_SCHED, pf->state);
+}
+
+static void
+nse_service_task(void *cb_arg)
+{
+	struct nse_pf *pf = (struct nse_pf *)cb_arg;
+
+	nse_clean_adminq_subtask(pf);
+
+	/* Clear NSE_SERVICE_SCHED flag to allow scheduling next event */
+	nse_service_task_complete(pf);
+
+	if (nse_is_bit_set(NSE_ADMINQ_EVENT_PENDING, pf->state))
+		nse_service_task_schedule(pf);
+}
+
+int
+nse_service_task_schedule(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	int ret = 0;
+
+	if (!nse_is_bit_set(NSE_SERVICE_DIS, pf->state) &&
+	    !nse_test_and_set_bit(NSE_SERVICE_SCHED, pf->state) &&
+	    !nse_is_bit_set(NSE_NEEDS_RESTART, pf->state)) {
+		ret = rte_eal_alarm_set(NSE_SERVICE_TASK_PERIOD,
+					&nse_service_task, (void *)pf);
+		if (ret) {
+			nse_err(hw,
+				"[%s] FAIL schedule service_task, ret=%d",
+				__func__, ret);
+			nse_clear_bit(NSE_SERVICE_SCHED, pf->state);
+		}
+	}
+
+	return ret;
+}
+
+static void
+nse_service_timer(void *cb_arg)
+{
+	struct nse_pf *pf = (struct nse_pf *)cb_arg;
+
+	nse_service_task_schedule(pf);
+
+	rte_eal_alarm_set(NSE_SERVICE_TIMER_PERIOD,
+			  &nse_service_timer, (void *)pf);
+}
+
+static int
+nse_service_task_restart(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+	int ret = 0;
+
+	nse_clear_bit(NSE_SERVICE_DIS, pf->state);
+
+	ret = nse_service_task_schedule(pf);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: service_task_schedule(), ret=%d",
+			__func__, ret);
+		return ret;
+	}
+
+	ret = rte_eal_alarm_set(NSE_SERVICE_TIMER_PERIOD,
+				&nse_service_timer, (void *)pf);
+	if (ret) {
+		nse_err(hw, "[%s] FAIL: start service_timer, ret=%d",
+			__func__, ret);
+		return ret;
+	}
+
+	return ret;
+}
+
+static void
+nse_service_task_stop(struct nse_pf *pf)
+{
+	struct nse_hw *hw = nse_pf_hw(pf);
+
+	nse_ftrace(hw, NSE_DBG_SYS);
+
+	nse_set_bit(NSE_SERVICE_DIS, pf->state);
+	rte_eal_alarm_cancel(&nse_service_timer, (void *)pf);
+	rte_eal_alarm_cancel(&nse_service_task, (void *)pf);
+	nse_clear_bit(NSE_SERVICE_SCHED, pf->state);
 }
 
 static void
@@ -715,12 +889,18 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 		goto err_free_mac_addr;
 	}
 
+	ret = nse_service_task_restart(pf);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: service_task_restart(), ret=%d", ret);
+		goto err_stop_service_task;
+	}
+
 	/* register callback func to eal lib */
 	ret = rte_intr_callback_register(intr_handle,
 					 nse_interrupt_handler, dev);
 	if (ret) {
 		PMD_INIT_LOG(ERR, "FAIL: intr_callback_register(), ret=%d", ret);
-		goto err_release_vsi;
+		goto err_stop_service_task;
 	}
 
 	nse_pf_enable_irq0(pf);
@@ -740,7 +920,8 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	rte_intr_disable(intr_handle);
 	nse_pf_disable_irq0(pf);
 	rte_intr_callback_unregister(intr_handle, nse_interrupt_handler, dev);
-err_release_vsi:
+err_stop_service_task:
+	nse_service_task_stop(pf);
 	nse_vsi_release_all(pf);
 	pf->main_vsi = NULL;
 err_free_mac_addr:
@@ -768,15 +949,29 @@ static int
 nse_pci_probe_first(struct rte_pci_device *pci_dev)
 {
 	struct nse_adapter_init_param ad_init_param = {};
+	int ret;
 
 	PMD_INIT_FUNC_TRACE();
 
 	ad_init_param.in_probe_first = true;
 
-	return rte_eth_dev_create(&pci_dev->device, pci_dev->device.name,
-				  sizeof(struct nse_adapter),
-				  eth_dev_pci_specific_init, pci_dev,
-				  nse_dev_init, &ad_init_param);
+	ret = nse_dev_event_handler_init();
+	if (ret) {
+		PMD_INIT_LOG(ERR,
+			     "FAIL: dev_event_handler_init(), ret=%d", ret);
+		return ret;
+	}
+
+	ret = rte_eth_dev_create(&pci_dev->device, pci_dev->device.name,
+				 sizeof(struct nse_adapter),
+				 eth_dev_pci_specific_init, pci_dev,
+				 nse_dev_init, &ad_init_param);
+	if (ret) {
+		PMD_INIT_LOG(ERR, "FAIL: dev_create(), ret=%d", ret);
+		nse_dev_event_handler_fini();
+	}
+
+	return ret;
 }
 
 static int
@@ -909,6 +1104,8 @@ __nse_dev_close(struct rte_eth_dev *dev)
 	rte_intr_callback_unregister_sync(intr_handle,
 					  nse_interrupt_handler, dev);
 
+	nse_service_task_stop(pf);
+
 	ret = nse_dev_stop(dev);
 	if (ret)
 		return ret;
@@ -1215,6 +1412,7 @@ nse_pci_remove(struct rte_pci_device *pci_dev)
 {
 	struct rte_eth_dev *ethdev;
 	struct nse_adapter *ad;
+	int ret;
 
 	ethdev = rte_eth_dev_allocated(pci_dev->device.name);
 	if (!ethdev)
@@ -1223,7 +1421,13 @@ nse_pci_remove(struct rte_pci_device *pci_dev)
 	ad = (struct nse_adapter *)ethdev->data->dev_private;
 	ad->hw.probe_remove_state = NSE_PROBE_REMOVE_STATE_IN_REMOVE;
 
-	return rte_eth_dev_pci_generic_remove(pci_dev, nse_dev_uninit);
+	ret = rte_eth_dev_pci_generic_remove(pci_dev, nse_dev_uninit);
+	if (ret)
+		return ret;
+
+	nse_dev_event_handler_fini();
+
+	return 0;
 }
 
 static struct rte_pci_driver rte_nse_pmd = {
diff --git a/drivers/net/nse/nse_ethdev.h b/drivers/net/nse/nse_ethdev.h
index 0e865fab38..843d0e9bbd 100644
--- a/drivers/net/nse/nse_ethdev.h
+++ b/drivers/net/nse/nse_ethdev.h
@@ -120,4 +120,15 @@ nse_pf_hw(struct nse_pf *pf)
 
 void nse_set_no_poll(struct nse_hw *hw, bool link_change);
 
+#define NSE_SERVICE_TIMER_PERIOD	2000000	/* usec, 2 sec */
+#define NSE_SERVICE_TASK_PERIOD		10	/* 10 usec, very soon */
+
+int nse_service_task_schedule(struct nse_pf *pf);
+
+int nse_dev_event_handler_init(void);
+void nse_dev_event_handler_fini(void);
+void nse_dev_event_post(struct rte_eth_dev *dev,
+			enum rte_eth_event_type event,
+			void *param, size_t param_alloc_size);
+
 #endif /* _NSE_ETHDEV_H_ */
-- 
2.51.0

