Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B30B606A32E
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iP6yallq
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A32B140DD5;
	Fri, 18 Dec 2026 22:37:39 +0100 (CET)
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 by mails.dpdk.org (Postfix) with ESMTPS id 7526940B9E
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:37 +0100 (CET)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3b959e3574aso1938444a91.0
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629856; x=1798234656; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SM3FkI+lWuT7z1x1haCtBL9DYTbbx/60BgnoL1TnNUM=;
 b=iP6yallqAVjQVuTGBtiqq4J7fEArB0nzvjTHFRR8PlqEslypi+zayhJci+yzSaNgkQ
 t9bXCwSBc2dUe97bi/mD+nx0FWCXY1fhyWti7IkUECRCSm2rZa4xfDbgUlg1cFS+dC1J
 TOnQVZfDwVLE9gb/CkknqJ/jMPbCJEnPLDu7xzQExYkLRwNYox7inzx1Ek8jHlYrT6kb
 L4AcunDpbs8gfkWdvR7QLxDdnele+gnoTJcHf7lAZ6uK8fqOpiM7GrOvRRUk5jMA0UnM
 ulcvic0bA4j4fnpazSq1GZnXGpySHmhJckD7mP9ZreupoU29gMXX/Udmhwi50Iwq0rDC
 9Suw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629856; x=1798234656;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SM3FkI+lWuT7z1x1haCtBL9DYTbbx/60BgnoL1TnNUM=;
 b=CU5jeRhmGizNaTs4yAfJr9HRhfdoF29CboN+gaxpGDKYIJtiEHLq4q7SsBN+QthuI0
 hW5inWv3+3XIq3XqVGvxcfMwkJfQj6UcseTBlqL2J7+i25d/w663MsMRTjc5p64n45wi
 RTakTztVm1mDu1cgDHQidYMVvomESgxmT9N3olQgR/fKgr4Edx1+1Bjdn5tkCzCH3mb+
 B5SbTYrMDQF1clCPFwsKFegeB+9m4Ni3uiQaUFnAOu4tN4b1//bN7Vka5i+LFBENzteL
 rx/6j4iOshC3fsdQbWrjM22AIrQH7BLYCIs5xug2ApHwENKYJit/cx34GC3T4uKc0uiP
 IzUw==
X-Gm-Message-State: AB4q+uG+7PIIgsuPn2LXxG8iRLYh/Ffyr2v3eT1d64+EmfJLMdS2Ie89
 pKVOrCTI3YDH836KMxxlNCe0K6E1HZ239nJbqjvSNBLfEhEEhzVkhkMfZkCT7QNSvjbcYYgwpqJ
 vL0xqJu/WNu2/kKLC9YrtngCWig==
X-Received: from pjbay21.prod.google.com ([2002:a17:90b:315:b0:3b4:2475:1d41])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:52cf:b0:3a8:32f2:f4a5 with SMTP id
 98e67ed59e1d1-3b9701e9296mr4847919a91.53.1797629855776; 
 Fri, 18 Dec 2026 13:37:35 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:52 +0000
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-11-jtranoleary@google.com>
Subject: [PATCH v2 10/10] net/gve: move dev status poller to its own thread
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: joshwash@google.com
Cc: dev@dpdk.org, stephen@networkplumber.org, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Washington <joshwash@google.com>

DPDK dispatches alarms on the same global thread that services
interrupts. The device status poller is an alarm, and the reset path it
invokes issues admin queue commands and blocks until each one
completes. While that runs, every other alarm and interrupt callback in
the process is held up.

Because that thread is managed by DPDK itself, moving the device status
poller off of it is the only viable option.

Spin off a device status thread on port start that checks for resets
while the port is running, and stop it when the port is stopped, reset
or closed. Recovery events are now raised from that thread, so document
that the application must not stop, reset or close the port from within
the event callbacks.

The thread sleeps for one polling interval before its first check and
keeps the gve_dev_fp_ops_ready() guard so recovery cannot begin until
rte_eth_dev_start() has installed the fast-path burst functions and
queue pointers, even if link_update() blocks on AdminQ during start.

Update the polling frequency to every 100ms for quicker error recovery,
since the poller is no longer on the shared thread.

Signed-off-by: Joshua Washington <joshwash@google.com>
Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
---
 doc/guides/nics/gve.rst      |   6 ++
 drivers/net/gve/gve_ethdev.c | 111 ++++++++++++++++++++---------------
 drivers/net/gve/gve_ethdev.h |  26 +++++++-
 3 files changed, 93 insertions(+), 50 deletions(-)

diff --git a/doc/guides/nics/gve.rst b/doc/guides/nics/gve.rst
index 093d619ea4..8a67dc7d7c 100644
--- a/doc/guides/nics/gve.rst
+++ b/doc/guides/nics/gve.rst
@@ -253,6 +253,12 @@ The application should register a callback for the recovery events:
    rte_eth_dev_callback_register(port_id, RTE_ETH_EVENT_RECOVERY_FAILED,
                                  dev_recovery_callback, NULL);
 
+The callbacks run on the driver's device status thread.
+Do not call ``rte_eth_dev_stop()``, ``rte_eth_dev_reset()``
+or ``rte_eth_dev_close()`` from within a callback,
+because these functions wait for that thread to exit;
+defer them to another thread instead.
+
 If recovery fails, the port is left stopped
 and its Rx/Tx burst functions remain dummy handlers.
 The application should close the port;
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 956e8cc06b..4e9686f5f6 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -671,8 +671,6 @@ gve_dev_start_locked(struct rte_eth_dev *dev)
 		}
 	}
 
-	gve_start_dev_status_polling(dev);
-
 	return 0;
 }
 
@@ -691,6 +689,9 @@ gve_dev_start(struct rte_eth_dev *dev)
 	ret = gve_dev_start_locked(dev);
 	pthread_mutex_unlock(&priv->reset_lock);
 
+	if (ret == 0)
+		gve_start_dev_status_polling(dev);
+
 	return ret;
 }
 
@@ -799,9 +800,9 @@ gve_dev_stop(struct rte_eth_dev *dev)
 	}
 
 	/*
-	 * Block until all polling callbacks have concluded before tearing down
-	 * any device resources. Do so before trying to acquire the reset lock
-	 * because a polling callback could be invoking a reset which will
+	 * Block until the polling thread has exited before tearing down any
+	 * device resources. Do so before trying to acquire the reset lock
+	 * because the polling thread could be invoking a reset which will
 	 * itself try to acquire the lock.
 	 */
 	gve_stop_dev_status_polling(dev);
@@ -981,7 +982,7 @@ gve_dev_close(struct rte_eth_dev *dev)
 	}
 
 	/*
-	 * Ensure status polling is stopped even if dev_started was cleared
+	 * Ensure the polling thread is stopped even if dev_started was cleared
 	 * by a failed proactive reset recovery.
 	 */
 	gve_stop_dev_status_polling(dev);
@@ -1933,8 +1934,6 @@ gve_internal_recover_device(struct rte_eth_dev *dev)
 
 	rte_atomic_thread_fence(rte_memory_order_release);
 
-	gve_stop_dev_status_polling(dev);
-
 	if (gve_get_flow_subsystem_ok(priv))
 		gve_teardown_flow_subsystem(priv);
 
@@ -2062,7 +2061,7 @@ gve_dev_fp_ops_ready(const struct rte_eth_dev *dev)
 	       rte_eth_fp_ops[port_id].txq.data == dev->data->tx_queues;
 }
 
-static void
+static uint32_t
 gve_check_device_status(void *arg)
 {
 	struct gve_process_private *process_priv;
@@ -2072,70 +2071,79 @@ gve_check_device_status(void *arg)
 
 	process_priv = dev->process_private;
 
-	gve_clean_zombie_queues(priv, false);
+	while (gve_get_dev_status_poller_ok(priv)) {
+		/*
+		 * Sleep before checking, not after, to match the prior alarm
+		 * cadence; gve_dev_fp_ops_ready() below ensures recovery waits
+		 * until rte_eth_dev_start() has installed the fast-path ops.
+		 */
+		rte_delay_us_sleep(GVE_DEV_POLL_INTERVAL_US);
+		if (!gve_get_dev_status_poller_ok(priv))
+			break;
+
+		gve_clean_zombie_queues(priv, false);
+
+		if (!dev->data->dev_started ||
+		    !gve_dev_fp_ops_ready(dev) ||
+		    !process_priv->ctrl_ops->check_device_needs_reset(priv))
+			continue;
 
-	if (process_priv->ctrl_ops->check_device_needs_reset(priv)) {
 		pthread_mutex_lock(&priv->reset_lock);
 
 		/*
 		 * Defend against TOCTOU by checking if the port is still
 		 * started and a reset is still needed after acquiring the lock.
 		 */
-		if (dev->data->dev_started &&
-		    gve_dev_fp_ops_ready(dev) &&
-		    process_priv->ctrl_ops->check_device_needs_reset(priv)) {
-			PMD_DRV_LOG(NOTICE,
-				    "Port %u: Device requested reset; starting recovery.",
-				    dev->data->port_id);
-
-			ret = gve_internal_recover_device(dev);
-			pthread_mutex_unlock(&priv->reset_lock);
-
-			/*
-			 * Report the result with the reset lock released: the
-			 * application may use the control path again from here.
-			 */
-			rte_eth_dev_callback_process(dev, ret == 0 ?
-					RTE_ETH_EVENT_RECOVERY_SUCCESS :
-					RTE_ETH_EVENT_RECOVERY_FAILED, NULL);
-
-			/* A successful recovery re-armed the poller. */
-			if (ret == 0)
-				return;
-		} else {
+		if (!dev->data->dev_started ||
+		    !gve_dev_fp_ops_ready(dev) ||
+		    !process_priv->ctrl_ops->check_device_needs_reset(priv)) {
 			pthread_mutex_unlock(&priv->reset_lock);
+			continue;
 		}
-	}
 
-	if (dev->data->dev_started) {
-		ret = rte_eal_alarm_set(GVE_DEV_POLL_INTERVAL_US,
-					gve_check_device_status, dev);
-		if (ret != 0)
-			PMD_DRV_LOG(ERR,
-				    "Port %u: Failed to re-arm alarm poller!",
-				    dev->data->port_id);
+		PMD_DRV_LOG(NOTICE,
+			    "Port %u: Device requested reset; starting recovery.",
+			    dev->data->port_id);
+
+		ret = gve_internal_recover_device(dev);
+		pthread_mutex_unlock(&priv->reset_lock);
+
+		/*
+		 * Report the result with the reset lock released: the
+		 * application may use the control path again from here.
+		 */
+		rte_eth_dev_callback_process(dev, ret == 0 ?
+				RTE_ETH_EVENT_RECOVERY_SUCCESS :
+				RTE_ETH_EVENT_RECOVERY_FAILED, NULL);
 	}
+
+	return 0;
 }
 
 static void
 gve_start_dev_status_polling(struct rte_eth_dev *dev)
 {
+	struct gve_priv *priv = dev->data->dev_private;
 	int ret;
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return;
 
-	ret = rte_eal_alarm_set(GVE_DEV_POLL_INTERVAL_US,
-				gve_check_device_status,
-				dev);
+	if (gve_get_dev_status_poller_ok(priv))
+		return;
 
+	gve_set_dev_status_poller_ok(priv);
+	ret = rte_thread_create_internal_control(&priv->dev_status_thread,
+						 "gve-status",
+						 gve_check_device_status, dev);
 	if (ret != 0) {
+		gve_clear_dev_status_poller_ok(priv);
 		PMD_DRV_LOG(ERR,
-			"Port %u: Failed to arm device reset polling alarm! Err=%d",
+			"Port %u: Failed to create device status thread! Err=%d",
 			dev->data->port_id, ret);
 	} else {
 		PMD_DRV_LOG(INFO,
-			"Port %u: Armed device reset polling alarm.",
+			"Port %u: Started device status thread.",
 			dev->data->port_id);
 	}
 }
@@ -2143,8 +2151,15 @@ gve_start_dev_status_polling(struct rte_eth_dev *dev)
 static void
 gve_stop_dev_status_polling(struct rte_eth_dev *dev)
 {
-	/* Blocks until all in-progress callbacks have completed. */
-	rte_eal_alarm_cancel(gve_check_device_status, dev);
+	struct gve_priv *priv = dev->data->dev_private;
+
+	if (!gve_get_dev_status_poller_ok(priv))
+		return;
+
+	/* Ask the polling thread to exit and wait for it. */
+	gve_clear_dev_status_poller_ok(priv);
+
+	rte_thread_join(priv->dev_status_thread, NULL);
 }
 
 /*
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index f46ce4f8ef..3c87a25a54 100644
--- a/drivers/net/gve/gve_ethdev.h
+++ b/drivers/net/gve/gve_ethdev.h
@@ -7,7 +7,6 @@
 
 #include <ethdev_driver.h>
 #include <ethdev_pci.h>
-#include <rte_alarm.h>
 #include <rte_ether.h>
 #include <rte_pci.h>
 #include <pthread.h>
@@ -66,7 +65,7 @@
 	RTE_ETH_RSS_NONFRAG_IPV6_UDP |	\
 	RTE_ETH_RSS_IPV6_UDP_EX)
 
-#define GVE_DEV_POLL_INTERVAL_US (1 * 1000 * 1000) /* 1 second in microseconds */
+#define GVE_DEV_POLL_INTERVAL_US (100 * 1000) /* 100ms in microseconds */
 
 /* A list of pages registered with the device during setup and used by a queue
  * as buffers
@@ -396,6 +395,8 @@ struct gve_priv {
 	struct gve_rx_queue **zombie_rx_queues;
 	struct gve_tx_queue **zombie_tx_queues;
 
+	rte_thread_t dev_status_thread;
+	RTE_ATOMIC(uint32_t) dev_status_poller_run;
 	pthread_mutex_t reset_lock;
 
 	struct gve_registers __iomem *reg_bar0; /* see gve_register.h */
@@ -606,6 +607,27 @@ gve_clear_flow_subsystem_ok(struct gve_priv *priv)
 				&priv->state_flags);
 }
 
+static inline bool
+gve_get_dev_status_poller_ok(struct gve_priv *priv)
+{
+	return !!rte_atomic_load_explicit(&priv->dev_status_poller_run,
+					  rte_memory_order_acquire);
+}
+
+static inline void
+gve_set_dev_status_poller_ok(struct gve_priv *priv)
+{
+	rte_atomic_store_explicit(&priv->dev_status_poller_run, 1,
+				  rte_memory_order_release);
+}
+
+static inline void
+gve_clear_dev_status_poller_ok(struct gve_priv *priv)
+{
+	rte_atomic_store_explicit(&priv->dev_status_poller_run, 0,
+				  rte_memory_order_release);
+}
+
 int
 gve_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t nb_desc,
 		   unsigned int socket_id, const struct rte_eth_rxconf *conf,
-- 
2.98.0.rc2.307.g244b56dba8-goog

