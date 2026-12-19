Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E85D606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:59 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 19BAF40A6B;
	Sat, 19 Dec 2026 11:22:33 +0100 (CET)
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
 by mails.dpdk.org (Postfix) with ESMTPS id 32D8F40E20
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:22:30 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675728t3325eb85
X-QQ-Originating-IP: XIhcQHvNzEtLsHcBdvGGW3s0RM/VGJ9Mjvzot0x9Eeo=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:22:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11639132669476260645
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 15/26] net/rnpgbe: support link status change events
Date: Sat, 19 Dec 2026 18:21:18 +0800
Message-ID: <865C49A983C9C3FC+20261219102129.927297-16-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219102129.927297-1-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NafyJWIkf4MPz4qood8oAlc5rUGne1n8ICIa4p/Ywvwc0rdaUsKooKCr
 QUgUWMdVQZ/OMtiP4d7t74EoomrnhV8wOZMn13NgPVMyFIUH3HE5QgBQrjOFl1Sn+64jayq
 +7uucE452Lr1bfdZhYPVNzoHgRHbD81dZp+gqUgbkxfhz0ykYRjbVEAaAJc1Nis2BlpKLt0
 aYpH9X2ty9K/N9v2dojjDvaa6C9LgPV7DT0TgGFUYtkoStk/3cP+UR0K2etsU4mQviX3AuK
 5rT+H50Iigx/SGxIn2YpQ+SEQojH4esnRow9o9J86ebThEfKPxdHTMwtusKTaCirZfD15R6
 W+ix8SAeYVQLy1PFOfqzqHHuHM00mqWLYrBrSq5LYNrMp/MrE6TKBlSuR1OSSI+bMeLqFzL
 W5qPpnUTqmed9zBznkFYylb0+PIINMDnE4VYs65ECiMtP8MqmJR0MXEKe0/AgbxTY29/Teq
 4nmdFAsdcUXO58jzvxyREItEUKDYnnwjiC2+CzDuP0CbB9MwtB1xX/a3R5RfKroHe3KYIiT
 WtbGTjFEsIEBufrKm6DKFk1QhVzOSNqiMmUiuLjdl2IdR1Z5nCsegiP23Twm8Vvt609ZSIi
 L4Mp3EbCgoCFA6ny43cgeK2udtrhcXPUiqFNeClSN4h38bG6tgmM2ZJbN0iIAt2Lc6BXg7V
 fnNe248jZ908X725ccycjGq+rZ8A+dJ8fPp6HTspFaEk4jJFxxru3PkYHcLYy/04n0dBUlM
 5fJXTVVBYGTL/7JRH7wnZpXmVdcSmRbEmX4I3CXX+T52xysekHjtCVMCBkFXrFx+qnscbh8
 Y5Nchuo/56z9hCYNTM2XtDGR060eM2b7VB06y3hPiDDxN7EsV2aKI0HxnWh2qdA8KRW8xl7
 Rkf1wMuuK7Yq/7p2SX8BrWTDbYrTdC+e8p7dK5KaxWHMJ3UJHN56Wo9kIt/Xd9Ec0LFpbXa
 LCE1Z3HDVXBhaITCerz/gnHg7c3gZUo/0nPGNvm2AOTlQa0+3Y+H3Byf+g9Ya8cecgomQm9
 Rm2r7YWlQ6PAswURNVgP8YNB2fEqdI2SvEvv4m73zLtEygRhpkiImPRZo+s4GFNimfxyEdJ
 DFIVXrxbj73Nu8EJHQsLzuZk8bYuCDn+A==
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

Handle firmware notifications through interrupts or mailbox
polling with uio_pci_generic.

Refresh link status outside the interrupt thread when events
are missing or incomplete, or when MAC updates fail.

Serialize application and recovery queries to preserve reply
ordering. Keep the last reported link on query failure and log
three consecutive failures and subsequent recovery.

Retry runtime alarm scheduling failures with a preallocated
timer. Defer callbacks during startup and cancel recovery on stop.

Signed-off-by: Wenbo Cao <caowenbo@mucse.com>
---
 doc/guides/nics/features/rnpgbe.ini |   1 +
 doc/guides/nics/rnpgbe.rst          |  10 +
 drivers/net/rnpgbe/rnpgbe.h         |  27 ++-
 drivers/net/rnpgbe/rnpgbe_ethdev.c  | 320 +++++++++++++++++++++++++++-
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c | 262 ++++++++++++++++++++---
 drivers/net/rnpgbe/rnpgbe_pmd_ops.h |   3 +
 6 files changed, 591 insertions(+), 32 deletions(-)

diff --git a/doc/guides/nics/features/rnpgbe.ini b/doc/guides/nics/features/rnpgbe.ini
index 150b17bc2e..9850db985a 100644
--- a/doc/guides/nics/features/rnpgbe.ini
+++ b/doc/guides/nics/features/rnpgbe.ini
@@ -6,6 +6,7 @@
 [Features]
 Speed capabilities   = Y
 Link speed configuration = Y
+Link status event    = Y
 Linux                = Y
 x86-64               = Y
 Queue start/stop     = Y
diff --git a/doc/guides/nics/rnpgbe.rst b/doc/guides/nics/rnpgbe.rst
index 6b51d44c67..a72de0584f 100644
--- a/doc/guides/nics/rnpgbe.rst
+++ b/doc/guides/nics/rnpgbe.rst
@@ -30,6 +30,10 @@ Prerequisites
 #. Bind the intended device to ``igb_uio``, ``uio_pci_generic``, or
    ``vfio-pci``.
 
+For ``uio_pci_generic``, the PMD polls the mailbox for link events.
+UIO DMA requires the device to use an IOMMU identity domain or the IOMMU
+to be disabled.
+
 The PMD provides the basic PF Rx/Tx datapath and queue start/stop operations.
 The queue information callbacks used by ``show rxq info`` and ``show txq
 info`` report descriptor counts, buffer or mempool information, thresholds,
@@ -64,3 +68,9 @@ to advertise all supported modes or select a subset of 10 Mbps and
 and 1 Gbps full-duplex modes for autonegotiation. The PMD also supports fixed
 10 Mbps or 100 Mbps half- or full-duplex link configuration. Fixed 1 Gbps and
 non-SGMII link speed configuration are not supported by the PMD.
+For non-SGMII ports, the PMD reports the auto-negotiation setting
+returned by the firmware lane status command. In
+autonegotiation mode, the link event reports the speed and duplex resolved by
+the local PHY. If the link partner is forced, the local PHY may resolve the
+duplex as half-duplex through parallel detection because the partner's forced
+duplex is not advertised.
diff --git a/drivers/net/rnpgbe/rnpgbe.h b/drivers/net/rnpgbe/rnpgbe.h
index 5012afb826..0ddced4f39 100644
--- a/drivers/net/rnpgbe/rnpgbe.h
+++ b/drivers/net/rnpgbe/rnpgbe.h
@@ -10,9 +10,12 @@
 #include <rte_ether.h>
 #include <rte_ethdev.h>
 #include <rte_spinlock.h>
+#include <rte_thread.h>
 
 #include "base/rnpgbe_hw.h"
 
+#define RNPGBE_LINK_QUERY_LIMIT 3
+
 enum rnpgbe_port_state {
 	RNPGBE_PORT_STOPPED,
 	RNPGBE_PORT_STARTING,
@@ -24,8 +27,25 @@ struct rnpgbe_eth_port {
 	enum rnpgbe_port_state state;
 	bool link_applied;
 	bool lane_autoneg;
+	bool lsc_pending;
+	rte_thread_t refresh_thread;
+	bool refresh_needed;
+	bool incomplete_up;
+	bool track_up;
+	uint8_t refresh_wait;
+	uint8_t link_query_failures;
+	bool refresh_armed;
+	uint8_t refresh_delay;
+	bool refresh_busy;
+	bool refresh_join;
+	bool event_retry;
+	pthread_mutex_t link_query_lock;
 	struct rnpgbe_hw hw;
 	rte_spinlock_t event_poll_lock;
+	bool event_poll_mode;
+	bool event_poll_active;
+	struct rte_intr_handle *retry_intr;
+	bool retry_armed;
 	bool link_events_enabled;
 	uint64_t link_generation;
 	rte_spinlock_t stats_lock;
@@ -42,10 +62,13 @@ rnpgbe_link_autoneg(const struct rnpgbe_eth_port *port, uint32_t speeds)
 }
 
 static inline bool
-rnpgbe_sgmii_mode(struct rnpgbe_hw *hw, struct rte_eth_link *link,
+rnpgbe_link_mode(struct rnpgbe_hw *hw, struct rte_eth_link *link,
 		uint32_t speed, bool full_duplex)
 {
-	if (speed != RTE_ETH_SPEED_NUM_10M && speed != RTE_ETH_SPEED_NUM_100M &&
+	if (speed == 0 || speed == RTE_ETH_SPEED_NUM_UNKNOWN)
+		return false;
+	if (hw->is_sgmii && speed != RTE_ETH_SPEED_NUM_10M &&
+			speed != RTE_ETH_SPEED_NUM_100M &&
 			!(speed == RTE_ETH_SPEED_NUM_1G && full_duplex))
 		return false;
 
diff --git a/drivers/net/rnpgbe/rnpgbe_ethdev.c b/drivers/net/rnpgbe/rnpgbe_ethdev.c
index d0f6e5237f..e7be945f2e 100644
--- a/drivers/net/rnpgbe/rnpgbe_ethdev.c
+++ b/drivers/net/rnpgbe/rnpgbe_ethdev.c
@@ -3,9 +3,13 @@
  */
 
 #include <errno.h>
+#include <sys/timerfd.h>
+#include <unistd.h>
 
 #include <ethdev_pci.h>
+#include <rte_alarm.h>
 #include <rte_common.h>
+#include <rte_interrupts.h>
 #include <rte_malloc.h>
 #include <rte_memory.h>
 #include <rte_pci.h>
@@ -18,10 +22,302 @@
 #include "rnpgbe_logs.h"
 #include "rnpgbe_pmd_ops.h"
 
+#define RNPGBE_EVENT_POLL_INTERVAL_US 100000
+
 int rnpgbe_logtype;
 
 RTE_LOG_REGISTER_SUFFIX(rnpgbe_logtype, rnpgbe, NOTICE);
 
+static void rnpgbe_dev_interrupt_handler(void *param);
+
+static void
+rnpgbe_retry_event(void *arg)
+{
+	struct rte_eth_dev *dev = arg;
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	port->event_retry = false;
+	rte_spinlock_unlock(&port->event_poll_lock);
+	rnpgbe_dev_interrupt_handler(dev);
+}
+
+static void
+rnpgbe_dev_interrupt_handler(void *param)
+{
+	struct rte_eth_dev *dev = param;
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rnpgbe_fw_message message;
+	const struct rnpgbe_fw_link_event *event;
+	struct rte_eth_link link = { 0 };
+	uint64_t generation;
+	bool link_changed;
+	int ret;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	generation = port->link_generation;
+	rte_spinlock_unlock(&port->event_poll_lock);
+
+	ret = rnpgbe_fw_read_message(&port->hw, &message);
+	if (ret == -EBUSY) {
+		/* A command owns the mailbox. Do not spin on the interrupt thread. */
+		rte_spinlock_lock(&port->event_poll_lock);
+		if (port->link_events_enabled && !port->event_poll_mode && !port->event_retry) {
+			if (rte_eal_alarm_set(10000, rnpgbe_retry_event, dev) == 0) {
+				port->event_retry = true;
+			} else {
+				RNPGBE_LOG(ERR, "failed to defer mailbox read");
+				rnpgbe_link_recover_locked(dev, false);
+			}
+		}
+		rte_spinlock_unlock(&port->event_poll_lock);
+		return;
+	}
+	if (ret != 0)
+		return;
+	if (message.opcode != RNPGBE_FW_CMD_LINK_STATUS_EVENT)
+		return;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	if (!port->link_events_enabled || generation != port->link_generation) {
+		rte_spinlock_unlock(&port->event_poll_lock);
+		return;
+	}
+	event = (const struct rnpgbe_fw_link_event *)message.data;
+	link.link_status = (event->lane_status & UINT16_C(1)) != 0 ?
+		RTE_ETH_LINK_UP : RTE_ETH_LINK_DOWN;
+	link.link_autoneg = rnpgbe_link_autoneg(port, dev->data->dev_conf.link_speeds);
+	link.link_speed = RTE_ETH_SPEED_NUM_UNKNOWN;
+	if (link.link_status == RTE_ETH_LINK_UP) {
+		bool valid = event->status_magic == RNPGBE_FW_LINK_EVENT_SPEED_VALID;
+		bool full = (event->port[0].flags & UINT8_C(1)) != 0;
+
+		if (port->hw.is_sgmii && link.link_autoneg == RTE_ETH_LINK_FIXED) {
+			link.link_speed = port->hw.link_speed;
+			link.link_duplex = port->hw.link_full_duplex ?
+				RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
+		} else if (!valid || !rnpgbe_link_mode(&port->hw, &link,
+				event->port[0].speed, full)) {
+			rnpgbe_link_recover_locked(dev, true);
+			rte_spinlock_unlock(&port->event_poll_lock);
+			return;
+		}
+	}
+	port->incomplete_up = false;
+	port->track_up = false;
+
+	/* Invalidate any status query started before this event. */
+	port->link_generation++;
+	link_changed = rnpgbe_link_apply_locked(dev, &link, true);
+	if (port->link_query_failures || !port->link_applied ||
+			(!link.link_status && dev->data->dev_conf.intr_conf.lsc))
+		rnpgbe_link_recover_locked(dev, false);
+	else
+		port->refresh_needed = false;
+	if (link_changed && dev->data->dev_conf.intr_conf.lsc) {
+		/* Coalesce startup events until the port is ready. */
+		port->lsc_pending = port->state == RNPGBE_PORT_STARTING;
+		link_changed = port->state == RNPGBE_PORT_STARTED;
+	} else {
+		link_changed = false;
+	}
+	rte_spinlock_unlock(&port->event_poll_lock);
+	if (!link_changed)
+		return;
+	RNPGBE_LOG(DEBUG, "link event lanes=0x%x status=%u speed=%u duplex=%u magic=0x%x",
+		event->lane_status, link.link_status, link.link_speed,
+		link.link_duplex, event->status_magic);
+	rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_LSC, NULL);
+}
+
+static void rnpgbe_event_poll(void *arg);
+
+/* A failed alarm allocation must not leave polling without a wakeup.
+ * Use a one-shot timer allocated at probe. Coalesce simultaneous retries.
+ */
+void
+rnpgbe_retry_arm_locked(struct rnpgbe_eth_port *port)
+{
+	const struct itimerspec delay = {
+		.it_value.tv_nsec = RNPGBE_EVENT_POLL_INTERVAL_US * 1000,
+	};
+
+	if (port->retry_armed)
+		return;
+	if (timerfd_settime(rte_intr_fd_get(port->retry_intr), 0, &delay, NULL) == 0)
+		port->retry_armed = true;
+	else
+		RNPGBE_LOG(ERR, "failed to arm mailbox retry timer: %d", errno);
+}
+
+static void
+rnpgbe_poll_rearm_locked(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	port->event_poll_active = rte_eal_alarm_set(RNPGBE_EVENT_POLL_INTERVAL_US,
+			rnpgbe_event_poll, dev) == 0;
+	if (!port->event_poll_active)
+		rnpgbe_retry_arm_locked(port);
+}
+
+static void
+rnpgbe_retry_alarms(void *arg)
+{
+	struct rte_eth_dev *dev = arg;
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	port->retry_armed = false;
+	if (port->event_poll_mode && !port->event_poll_active)
+		rnpgbe_poll_rearm_locked(dev);
+	if (port->link_events_enabled && !port->refresh_armed &&
+			(port->refresh_needed || port->refresh_join || port->lsc_pending))
+		rnpgbe_refresh_rearm_locked(dev);
+	rte_spinlock_unlock(&port->event_poll_lock);
+}
+
+static int
+rnpgbe_retry_init(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_intr_handle *intr;
+	int fd, ret;
+
+	fd = timerfd_create(CLOCK_MONOTONIC, TFD_NONBLOCK | TFD_CLOEXEC);
+	if (fd < 0)
+		return -errno;
+	intr = rte_intr_instance_alloc(RTE_INTR_INSTANCE_F_PRIVATE);
+	if (intr == NULL) {
+		close(fd);
+		return -ENOMEM;
+	}
+	ret = rte_intr_fd_set(intr, fd);
+	if (ret != 0) {
+		close(fd);
+		rte_intr_instance_free(intr);
+		return ret;
+	}
+	ret = rte_intr_type_set(intr, RTE_INTR_HANDLE_ALARM);
+	if (ret == 0) {
+		ret = rte_intr_callback_register(intr, rnpgbe_retry_alarms, dev);
+		/* Registration can fail after the callback has been inserted. */
+		if (ret != 0)
+			rte_intr_callback_unregister_sync(intr, rnpgbe_retry_alarms, dev);
+	}
+	if (ret != 0) {
+		rte_intr_fd_close(intr);
+		rte_intr_instance_free(intr);
+		return ret;
+	}
+	ret = pthread_mutex_init(&port->link_query_lock, NULL);
+	if (ret != 0) {
+		rte_intr_callback_unregister_sync(intr, rnpgbe_retry_alarms, dev);
+		rte_intr_fd_close(intr);
+		rte_intr_instance_free(intr);
+		return -ret;
+	}
+	port->retry_intr = intr;
+	return 0;
+}
+
+static void
+rnpgbe_retry_fini(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_intr_handle *intr = port->retry_intr;
+
+	if (intr == NULL)
+		return;
+	rte_intr_callback_unregister_sync(intr, rnpgbe_retry_alarms, dev);
+	rte_intr_fd_close(intr);
+	rte_intr_instance_free(intr);
+	pthread_mutex_destroy(&port->link_query_lock);
+	port->retry_intr = NULL;
+	port->retry_armed = false;
+}
+
+/* uio_pci_generic may not generate a mailbox interrupt on legacy INTx. */
+static void
+rnpgbe_event_poll(void *arg)
+{
+	struct rte_eth_dev *dev = arg;
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	bool active;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	active = port->event_poll_mode;
+	if (active)
+		rnpgbe_poll_rearm_locked(dev);
+	rte_spinlock_unlock(&port->event_poll_lock);
+	/* Do not access port after dispatch: a callback may close the port. */
+	if (active)
+		rnpgbe_dev_interrupt_handler(dev);
+}
+
+static int
+rnpgbe_intr_register(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_pci_device *pci_dev =
+		RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+	int ret;
+
+	rte_spinlock_init(&port->event_poll_lock);
+	if (rte_intr_type_get(pci_dev->intr_handle) == RTE_INTR_HANDLE_UIO_INTX) {
+		rte_spinlock_lock(&port->event_poll_lock);
+		port->event_poll_mode = true;
+		rnpgbe_poll_rearm_locked(dev);
+		ret = port->event_poll_active || port->retry_armed ? 0 : -EIO;
+		if (ret != 0)
+			port->event_poll_mode = false;
+		rte_spinlock_unlock(&port->event_poll_lock);
+		return ret;
+	}
+
+	ret = rte_intr_callback_register(pci_dev->intr_handle,
+		rnpgbe_dev_interrupt_handler, dev);
+	if (ret == 0)
+		ret = rte_intr_enable(pci_dev->intr_handle);
+	if (ret != 0) {
+		rte_intr_callback_unregister_sync(pci_dev->intr_handle,
+			rnpgbe_dev_interrupt_handler, dev);
+		return ret;
+	}
+	port->hw.intr_registered = true;
+
+	return 0;
+}
+
+static void
+rnpgbe_intr_unregister(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_pci_device *pci_dev =
+		RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
+
+	if (port->event_poll_mode) {
+		rte_spinlock_lock(&port->event_poll_lock);
+		port->event_poll_mode = false;
+		port->event_poll_active = false;
+		rte_spinlock_unlock(&port->event_poll_lock);
+		rte_eal_alarm_cancel(rnpgbe_event_poll, dev);
+		return;
+	}
+	if (!port->hw.intr_registered)
+		return;
+	rte_intr_disable(pci_dev->intr_handle);
+	/* An LSC callback may close this port on the interrupt thread.
+	 * Defer removal until the active handler returns in that case.
+	 */
+	if (!rte_thread_is_intr() ||
+		rte_intr_callback_unregister_pending(pci_dev->intr_handle,
+			rnpgbe_dev_interrupt_handler, dev, NULL) <= 0)
+		rte_intr_callback_unregister_sync(pci_dev->intr_handle,
+			rnpgbe_dev_interrupt_handler, dev);
+	port->hw.intr_registered = false;
+}
+
 static int
 rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 {
@@ -41,6 +337,10 @@ rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 		RNPGBE_LOG(ERR, "memory exceeds the 56-bit DMA address limit");
 		return -ENODEV;
 	}
+	/* Clear stale firmware link-event state before querying the device. */
+	ret = rnpgbe_fw_set_link_events(hw, false);
+	if (ret != 0)
+		return ret;
 	ret = rnpgbe_fw_get_capability(hw, &capability);
 	if (ret != 0)
 		return ret;
@@ -88,8 +388,15 @@ rnpgbe_eth_dev_init(struct rte_eth_dev *eth_dev)
 	rte_ether_addr_copy(&port->permanent_mac_addr,
 		eth_dev->data->mac_addrs);
 
-	rte_spinlock_init(&port->event_poll_lock);
 	rnpgbe_pmd_ops_setup(port, eth_dev);
+	ret = rnpgbe_retry_init(eth_dev);
+	if (ret != 0)
+		goto driver_unload;
+	ret = rnpgbe_intr_register(eth_dev);
+	if (ret != 0) {
+		rnpgbe_retry_fini(eth_dev);
+		goto driver_unload;
+	}
 
 	return 0;
 
@@ -113,7 +420,10 @@ rnpgbe_dev_close(struct rte_eth_dev *eth_dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	rnpgbe_intr_unregister(eth_dev);
 	ret = rnpgbe_pmd_close(eth_dev);
+	rte_eal_alarm_cancel(rnpgbe_retry_event, eth_dev);
+	rnpgbe_retry_fini(eth_dev);
 	if (ret != 0)
 		return ret;
 	powerdown_ret = rnpgbe_fw_set_driver_state(&port->hw, false);
@@ -141,6 +451,12 @@ rnpgbe_pci_uninit(struct rte_eth_dev *eth_dev)
 {
 	int ret;
 
+	/* Keep interrupt and retry resources intact if stop must be retried. */
+	if (eth_dev->data->dev_started) {
+		ret = rte_eth_dev_stop(eth_dev->data->port_id);
+		if (ret != 0)
+			return ret;
+	}
 	ret = rnpgbe_eth_dev_uninit(eth_dev);
 	if (ret != 0)
 		RNPGBE_LOG(ERR, "device shutdown failed during PCI removal: %d", ret);
@@ -184,7 +500,7 @@ static const struct rte_pci_id rnpgbe_pci_id_map[] = {
 
 static struct rte_pci_driver rnpgbe_pmd = {
 	.id_table = rnpgbe_pci_id_map,
-	.drv_flags = RTE_PCI_DRV_NEED_MAPPING,
+	.drv_flags = RTE_PCI_DRV_NEED_MAPPING | RTE_PCI_DRV_INTR_LSC,
 	.probe = rnpgbe_pci_probe,
 	.remove = rnpgbe_pci_remove,
 };
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
index 291ab00677..f380b3eb55 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.c
@@ -3,8 +3,11 @@
  */
 
 #include <ethdev_driver.h>
+#include <rte_alarm.h>
+#include <rte_cycles.h>
 #include <rte_ether.h>
 
+#include <errno.h>
 #include <string.h>
 
 #include "rnpgbe.h"
@@ -15,6 +18,7 @@
 #include "base/rnpgbe_fw.h"
 #include "base/rnpgbe_mac.h"
 
+#define RNPGBE_START_LSC_DELAY_US 1000
 #define RNPGBE_MAX_RX_QUEUES 8
 #define RNPGBE_MAX_TX_QUEUES 8
 #define RNPGBE_MAX_FRAME_LEN 9722
@@ -220,6 +224,147 @@ rnpgbe_link_events_set_locked(struct rnpgbe_eth_port *port, bool enable)
 	port->link_generation++;
 	port->link_applied = false;
 	port->link_events_enabled = enable;
+	port->link_query_failures = 0;
+	port->incomplete_up = false;
+	port->track_up = false;
+	port->refresh_wait = 0;
+	port->refresh_needed = false;
+	if (!enable)
+		port->lsc_pending = false;
+}
+
+static void
+rnpgbe_start_lsc(void *arg)
+{
+	struct rte_eth_dev *dev = arg;
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	bool notify;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	notify = port->lsc_pending && port->state == RNPGBE_PORT_STARTED;
+	port->lsc_pending = false;
+	rte_spinlock_unlock(&port->event_poll_lock);
+	if (notify)
+		rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_LSC, NULL);
+}
+
+static int rnpgbe_link_poll(struct rte_eth_dev *dev, bool recovery);
+static void rnpgbe_refresh_alarm(void *arg);
+
+static int
+rnpgbe_refresh_schedule(struct rte_eth_dev *dev, uint64_t delay)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	int ret;
+
+	if (port->refresh_armed)
+		return 0;
+	ret = rte_eal_alarm_set(delay, rnpgbe_refresh_alarm, dev);
+	if (ret == 0)
+		port->refresh_armed = true;
+	return ret;
+}
+
+void
+rnpgbe_refresh_rearm_locked(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	if (rnpgbe_refresh_schedule(dev, US_PER_S) != 0)
+		rnpgbe_retry_arm_locked(port);
+}
+
+/* Firmware commands may block. Run one query outside the interrupt thread. */
+static uint32_t
+rnpgbe_refresh_once(void *arg)
+{
+	struct rte_eth_dev *dev = arg;
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	rnpgbe_link_poll(dev, true);
+	rte_spinlock_lock(&port->event_poll_lock);
+	port->refresh_busy = false;
+	if (port->link_events_enabled)
+		rnpgbe_refresh_rearm_locked(dev);
+	rte_spinlock_unlock(&port->event_poll_lock);
+	return 0;
+}
+
+static void
+rnpgbe_refresh_alarm(void *arg)
+{
+	struct rte_eth_dev *dev = arg;
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	bool notify;
+	int ret;
+
+	rte_spinlock_lock(&port->event_poll_lock);
+	port->refresh_armed = false;
+	notify = port->lsc_pending && port->state == RNPGBE_PORT_STARTED;
+	if (port->refresh_join && !port->refresh_busy) {
+		rte_thread_join(port->refresh_thread, NULL);
+		port->refresh_join = false;
+	}
+	if (!port->link_events_enabled)
+		goto out;
+
+	if (port->refresh_needed)
+		rnpgbe_refresh_rearm_locked(dev);
+	if (!port->refresh_needed || port->refresh_busy || port->state != RNPGBE_PORT_STARTED)
+		goto out;
+	if (port->refresh_wait != 0) {
+		port->refresh_wait--;
+		goto out;
+	}
+	port->refresh_wait = port->refresh_delay - 1;
+	port->refresh_delay = RTE_MIN(2 * port->refresh_delay, 30);
+	port->refresh_busy = true;
+	rte_spinlock_unlock(&port->event_poll_lock);
+	ret = rte_thread_create_internal_control(&port->refresh_thread, "rnpgbe-lnk",
+			rnpgbe_refresh_once, dev);
+	rte_spinlock_lock(&port->event_poll_lock);
+	if (ret != 0) {
+		port->refresh_busy = false;
+		RNPGBE_LOG(ERR, "failed to start link recovery: %d", ret);
+	} else {
+		port->refresh_join = true;
+	}
+out:
+	rte_spinlock_unlock(&port->event_poll_lock);
+	if (notify)
+		rnpgbe_start_lsc(dev);
+}
+
+static void
+rnpgbe_refresh_stop(struct rte_eth_dev *dev)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	rte_eal_alarm_cancel(rnpgbe_refresh_alarm, dev);
+	port->refresh_armed = false;
+	if (port->refresh_join) {
+		rte_thread_join(port->refresh_thread, NULL);
+		port->refresh_join = false;
+	}
+}
+
+void
+rnpgbe_link_recover_locked(struct rte_eth_dev *dev, bool incomplete)
+{
+	struct rnpgbe_eth_port *port = dev->data->dev_private;
+
+	if (incomplete && !port->incomplete_up) {
+		port->link_generation++;
+		port->incomplete_up = true;
+		port->track_up = true;
+		port->refresh_needed = false;
+	}
+	if (!port->refresh_needed) {
+		port->refresh_needed = true;
+		port->refresh_delay = 1;
+		port->refresh_wait = 0;
+	}
+	rnpgbe_refresh_rearm_locked(dev);
 }
 
 static int
@@ -229,6 +374,10 @@ static int
 rnpgbe_link_start(struct rte_eth_dev *dev)
 {
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
+	struct rte_eth_link initial = {
+		.link_speed = RTE_ETH_SPEED_NUM_UNKNOWN,
+		.link_autoneg = rnpgbe_link_autoneg(port, dev->data->dev_conf.link_speeds),
+	};
 	int ret;
 
 	rte_spinlock_lock(&port->event_poll_lock);
@@ -240,18 +389,36 @@ rnpgbe_link_start(struct rte_eth_dev *dev)
 		rte_spinlock_unlock(&port->event_poll_lock);
 		return 0;
 	}
+	rte_eth_linkstatus_set(dev, &initial);
 	ret = rnpgbe_mac_configure(&port->hw, dev->data->mtu > RTE_ETHER_MTU);
 	if (ret == 0)
 		ret = rnpgbe_mac_tx_enable(&port->hw, true);
+	/* Firmware may report link up during either mailbox command. */
 	if (ret == 0)
 		rnpgbe_link_events_set_locked(port, true);
 	rte_spinlock_unlock(&port->event_poll_lock);
 	if (ret != 0)
 		return ret;
+	ret = rnpgbe_fw_set_link_events(&port->hw, true);
+	if (ret != 0)
+		goto events_down;
 	ret = rnpgbe_fw_set_interface_state(&port->hw, true);
 	if (ret != 0)
 		goto events_down;
-	return 0;
+	/* Allow the initial event to arrive before falling back to polling. */
+	rte_spinlock_lock(&port->event_poll_lock);
+	if (dev->data->dev_conf.intr_conf.lsc && port->link_events_enabled) {
+		if (!port->link_applied && !port->refresh_needed) {
+			port->refresh_needed = true;
+			port->refresh_delay = 1;
+			port->refresh_wait = 3;
+		}
+		if (port->refresh_needed)
+			ret = rnpgbe_refresh_schedule(dev, US_PER_S);
+	}
+	rte_spinlock_unlock(&port->event_poll_lock);
+	if (ret == 0)
+		return 0;
 
 events_down:
 	rnpgbe_link_shutdown(dev);
@@ -297,6 +464,9 @@ rnpgbe_link_shutdown(struct rte_eth_dev *dev)
 	rte_spinlock_unlock(&port->event_poll_lock);
 	ret = rnpgbe_mac_tx_enable(&port->hw, false);
 	err = rnpgbe_mac_rx_enable(&port->hw, false);
+	if (ret == 0)
+		ret = err;
+	err = rnpgbe_fw_set_link_events(&port->hw, false);
 	if (ret == 0)
 		ret = err;
 	err = rnpgbe_fw_set_interface_state(&port->hw, false);
@@ -395,8 +565,17 @@ rnpgbe_dev_start(struct rte_eth_dev *dev)
 		goto stop_tx;
 
 	rte_spinlock_lock(&port->event_poll_lock);
+	if (port->lsc_pending) {
+		ret = rte_eal_alarm_set(RNPGBE_START_LSC_DELAY_US, rnpgbe_start_lsc, dev);
+		if (ret != 0) {
+			rte_spinlock_unlock(&port->event_poll_lock);
+			goto stop_tx;
+		}
+	}
 	dev->rx_pkt_burst = rnpgbe_rx_burst;
 	dev->tx_pkt_burst = rnpgbe_tx_burst;
+	/* Publish close protection before an LSC callback can run. */
+	dev->data->dev_started = 1;
 	port->state = RNPGBE_PORT_STARTED;
 	rte_spinlock_unlock(&port->event_poll_lock);
 	return 0;
@@ -425,6 +604,8 @@ rnpgbe_port_quiesce(struct rte_eth_dev *dev)
 	port->state = RNPGBE_PORT_STOPPING;
 	rnpgbe_link_disable_locked(dev);
 	rte_spinlock_unlock(&port->event_poll_lock);
+	rnpgbe_refresh_stop(dev);
+	rte_eal_alarm_cancel(rnpgbe_start_lsc, dev);
 
 	dev->rx_pkt_burst = rte_eth_pkt_burst_dummy;
 	dev->tx_pkt_burst = rte_eth_pkt_burst_dummy;
@@ -487,7 +668,7 @@ rnpgbe_pmd_close(struct rte_eth_dev *dev)
 }
 
 static int
-rnpgbe_link_update(struct rte_eth_dev *dev, int wait_to_complete)
+rnpgbe_link_poll(struct rte_eth_dev *dev, bool recovery)
 {
 	struct rnpgbe_eth_port *port = dev->data->dev_private;
 	struct rte_eth_link link = {
@@ -499,56 +680,81 @@ rnpgbe_link_update(struct rte_eth_dev *dev, int wait_to_complete)
 	bool link_up;
 	int ret;
 
-	RTE_SET_USED(wait_to_complete);
+	/* Order mailbox queries and their results without blocking events. */
+	pthread_mutex_lock(&port->link_query_lock);
 	rte_spinlock_lock(&port->event_poll_lock);
-	if (!port->link_events_enabled) {
-		rte_spinlock_unlock(&port->event_poll_lock);
-		return -1;
+	if (!port->link_events_enabled || (recovery && !port->refresh_needed)) {
+		ret = -1;
+		goto out;
 	}
 	generation = port->link_generation;
 	rte_spinlock_unlock(&port->event_poll_lock);
 
 	ret = rnpgbe_fw_get_lane_status(&port->hw, &lane);
-	if (ret != 0)
-		return ret;
-	link_up = (lane.flags & RNPGBE_FW_LANE_LINK_UP) != 0;
-
 	rte_spinlock_lock(&port->event_poll_lock);
 	/* Discard stale replies before updating the negotiated mode. */
 	if (generation != port->link_generation) {
-		rte_spinlock_unlock(&port->event_poll_lock);
-		return -1;
+		ret = -1;
+		goto out;
+	}
+	if (ret != 0) {
+		if (port->link_query_failures < RNPGBE_LINK_QUERY_LIMIT &&
+				++port->link_query_failures == RNPGBE_LINK_QUERY_LIMIT)
+			RNPGBE_LOG(ERR, "port %u firmware link query failed %u times: %d",
+				dev->data->port_id, port->link_query_failures, ret);
+		rnpgbe_link_recover_locked(dev, false);
+		goto out;
 	}
+	if (port->link_query_failures == RNPGBE_LINK_QUERY_LIMIT)
+		RNPGBE_LOG(INFO, "port %u firmware link query recovered", dev->data->port_id);
+	port->link_query_failures = 0;
+	link_up = (lane.flags & RNPGBE_FW_LANE_LINK_UP) != 0;
 	port->lane_autoneg = (lane.flags & RNPGBE_FW_LANE_AUTONEG) != 0;
 	link.link_status = link_up ? RTE_ETH_LINK_UP : RTE_ETH_LINK_DOWN;
-	if (link_up && port->hw.is_sgmii &&
-			!(dev->data->dev_conf.link_speeds & RTE_ETH_LINK_SPEED_FIXED)) {
-		if (!rnpgbe_sgmii_mode(&port->hw, &link, lane.speed,
+	if (link_up && !(dev->data->dev_conf.link_speeds & RTE_ETH_LINK_SPEED_FIXED)) {
+		if (!rnpgbe_link_mode(&port->hw, &link, lane.speed,
 				(lane.flags & RNPGBE_FW_LANE_FULL_DUPLEX) != 0)) {
-			rte_spinlock_unlock(&port->event_poll_lock);
-			return -1;
-		}
-	} else if (link_up && !port->hw.is_sgmii) {
-		if (lane.speed == 0 || lane.speed == RTE_ETH_SPEED_NUM_UNKNOWN) {
-			rte_spinlock_unlock(&port->event_poll_lock);
-			return -1;
+			rnpgbe_link_recover_locked(dev, true);
+			ret = -1;
+			goto out;
 		}
-		link.link_speed = lane.speed;
-		link.link_duplex = (lane.flags & RNPGBE_FW_LANE_FULL_DUPLEX) ?
-			RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
-		port->hw.link_speed = link.link_speed;
-		port->hw.link_full_duplex = link.link_duplex == RTE_ETH_LINK_FULL_DUPLEX;
 	} else if (link_up) {
 		link.link_speed = port->hw.link_speed;
 		link.link_duplex = port->hw.link_full_duplex ?
 			RTE_ETH_LINK_FULL_DUPLEX : RTE_ETH_LINK_HALF_DUPLEX;
 	}
 	link.link_autoneg = rnpgbe_link_autoneg(port, dev->data->dev_conf.link_speeds);
-	ret = rnpgbe_link_apply_locked(dev, &link, false) ? 0 : -1;
+	ret = rnpgbe_link_apply_locked(dev, &link, port->incomplete_up) ? 0 : -1;
+	/* Keep tracking a missing UP across transient DOWN replies. */
+	if (!link_up || port->link_applied)
+		port->incomplete_up = false;
+	if (link_up && port->link_applied)
+		port->track_up = false;
+	if (!port->link_applied || (!link_up &&
+			(port->track_up || dev->data->dev_conf.intr_conf.lsc)))
+		rnpgbe_link_recover_locked(dev, false);
+	else
+		port->refresh_needed = false;
+	if (recovery && ret == 0 && dev->data->dev_conf.intr_conf.lsc && !port->lsc_pending) {
+		port->lsc_pending = true;
+		if (rte_eal_alarm_set(RNPGBE_START_LSC_DELAY_US, rnpgbe_start_lsc, dev) != 0) {
+			/* The next recovery alarm will deliver the pending callback. */
+			RNPGBE_LOG(ERR, "failed to schedule link notification");
+		}
+	}
+out:
 	rte_spinlock_unlock(&port->event_poll_lock);
+	pthread_mutex_unlock(&port->link_query_lock);
 	return ret;
 }
 
+static int
+rnpgbe_link_update(struct rte_eth_dev *dev, int wait_to_complete)
+{
+	RTE_SET_USED(wait_to_complete);
+	return rnpgbe_link_poll(dev, false);
+}
+
 static void
 rnpgbe_rxq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
 		struct rte_eth_rxq_info *qinfo)
diff --git a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
index b69d8e4d41..4a6a556879 100644
--- a/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
+++ b/drivers/net/rnpgbe/rnpgbe_pmd_ops.h
@@ -9,6 +9,9 @@ struct rnpgbe_eth_port;
 struct rte_eth_dev;
 struct rte_eth_link;
 
+void rnpgbe_retry_arm_locked(struct rnpgbe_eth_port *port);
+void rnpgbe_refresh_rearm_locked(struct rte_eth_dev *dev);
+void rnpgbe_link_recover_locked(struct rte_eth_dev *dev, bool incomplete);
 bool rnpgbe_link_apply_locked(struct rte_eth_dev *dev,
 		struct rte_eth_link *link, bool event);
 
-- 
2.43.0

