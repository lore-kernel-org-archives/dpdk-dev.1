Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F766606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XK8BhqdY
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6889E40243;
	Tue, 22 Dec 2026 01:15:35 +0100 (CET)
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 by mails.dpdk.org (Postfix) with ESMTPS id 6E98840243
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:32 +0100 (CET)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3bb94cdd277so141068a91.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898531; x=1798503331; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=D0Ug0NnErxmvg6YyWnPY08QoBNKitL9GtR7yPaJSja8=;
 b=XK8BhqdYaNxaImh3WXaH/35RC6tU/RoIUw8iq7KZY6z2WVbHFNBs+pragktdoVHhL+
 ZTakYrK74GavySHQbzVU0VDDbPzKs1TacVKH7Hvm6fdMDSgrPeRjpWqCMs8VNs51dZEt
 PHbd9hmN3/qF/uCZ6drUaUFqekr9luvB9ug5KgOkyyuZ+TvnhHfUEpkYCzuFCgFeC/rs
 HZwgWqAXBhJizvi+ZE0jyzZXXwrmFRfJunNRrZ2YeNiUfh7AqDPsH329uKObLmz7J6RG
 dF3bJa6nBUJylkZgE/UCrX4kmt1qt0zzIpdSSOA4Ua0Gu7SfpyJJtYJBYT3vZUehL+sG
 etdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898531; x=1798503331;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D0Ug0NnErxmvg6YyWnPY08QoBNKitL9GtR7yPaJSja8=;
 b=MSlQ6vh7LNQQsM5pY9ShN60Rx5Lqgte8j/IZqnoiHoGO9e2DlA0gMrP9ouoIrP2UKF
 DAwGYnE9Q9ArIT8M2N+JXXvUD/pfb1rWKmI4ZtJAixIYbeHTDLFkiqJcHt/fDGILe7UF
 stYHbi4QnL4ZCL+CjAQsPYhIu8bB/BZDynKcfgzaSY6+3m+82PDKJ07OWyXPcKisDBmc
 Y6/JTaNjP2oq+zgUeWuF4P2LElbuoiBoroBSnIySt/PkVNBhZNoSzDLsT9OOdFTBw9JD
 XpO4n0R/aZARsrRkRJfJc51hc+qW/3G8i/u6faB1ZJ2s+UCRj3nZrQAvIJT0a57wotVu
 Uwig==
X-Gm-Message-State: AB4q+uECEnCPPkdv4Gb5E3qQYV0XxtpaK2geN2MX2kqqoOKRB+QYuzun
 1S35D52ZvHCIjFdJc6+LTIjdhDae1+lnYsTBD/4ljwoC0Ga7BntsecqbQjKENw2W1HQqN8c2eC/
 eYk62nJuQxj7631pRIxZ8NYL7Sy8xX/7y7CzHaTQ5faAZItmup832A3hbjO7seeR5UQPUn1bV+H
 lp/hvkIDntUbnsZn24R1EIwiiQ8ftYVsk/50TomiKUtRacOO5s8A==
X-Received: from pjff15.prod.google.com ([2002:a17:90b:562f:b0:3bb:6764:1554])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4e8c:b0:3b9:c18e:7616 with SMTP id
 98e67ed59e1d1-3bbbb477960mr366342a91.35.1797898530991; 
 Mon, 21 Dec 2026 16:15:30 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:10 +0000
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-11-jtranoleary@google.com>
Subject: [PATCH v3 10/10] net/gve: move dev status poller to its own thread
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Joshua Washington <joshwash@google.com>, 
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
or closed. Keep its synchronization state in process-private memory and
sleep with pthread_cond_timedwait() on a CLOCK_MONOTONIC condition
variable so stop, reset, and close wake the thread immediately instead
of waiting for a poll interval, and exit the loop cleanly if a recovery
fails. Recovery events are now raised from that thread, so document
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
 drivers/net/gve/gve_ethdev.c | 168 +++++++++++++++++++++++++----------
 drivers/net/gve/gve_ethdev.h |  10 ++-
 3 files changed, 134 insertions(+), 50 deletions(-)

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
index 95d563f5e2..9e92c3b693 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -12,6 +12,7 @@
 #include "gve_rss.h"
 #include <ethdev_driver.h>
 #include <rte_cycles.h>
+#include <time.h>
 
 static void gve_start_dev_status_polling(struct rte_eth_dev *dev);
 static void gve_stop_dev_status_polling(struct rte_eth_dev *dev);
@@ -671,8 +672,6 @@ gve_dev_start_locked(struct rte_eth_dev *dev)
 		}
 	}
 
-	gve_start_dev_status_polling(dev);
-
 	return 0;
 }
 
@@ -691,6 +690,9 @@ gve_dev_start(struct rte_eth_dev *dev)
 	ret = gve_dev_start_locked(dev);
 	pthread_mutex_unlock(&priv->reset_lock);
 
+	if (ret == 0)
+		gve_start_dev_status_polling(dev);
+
 	return ret;
 }
 
@@ -799,9 +801,9 @@ gve_dev_stop(struct rte_eth_dev *dev)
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
@@ -982,7 +984,7 @@ gve_dev_close(struct rte_eth_dev *dev)
 	}
 
 	/*
-	 * Ensure status polling is stopped even if dev_started was cleared
+	 * Ensure the polling thread is stopped even if dev_started was cleared
 	 * by a failed proactive reset recovery.
 	 */
 	gve_stop_dev_status_polling(dev);
@@ -1011,6 +1013,8 @@ gve_dev_close(struct rte_eth_dev *dev)
 	process_priv->ctrl_ops->free_ctrl_plane(priv);
 	gve_free_device_resources(priv);
 
+	pthread_cond_destroy(&process_priv->dev_status_cond);
+	pthread_mutex_destroy(&process_priv->dev_status_lock);
 	pthread_mutex_destroy(&priv->flow_rule_lock);
 	pthread_mutex_destroy(&priv->nic_ts_lock);
 	pthread_mutex_destroy(&priv->reset_lock);
@@ -1934,8 +1938,6 @@ gve_internal_recover_device(struct rte_eth_dev *dev)
 
 	rte_atomic_thread_fence(rte_memory_order_release);
 
-	gve_stop_dev_status_polling(dev);
-
 	/*
 	 * Release the control plane first so subsequent teardown does not
 	 * send AdminQ commands to a device that requested a reset.
@@ -2067,80 +2069,126 @@ gve_dev_fp_ops_ready(const struct rte_eth_dev *dev)
 	       rte_eth_fp_ops[port_id].txq.data == dev->data->tx_queues;
 }
 
-static void
+/*
+ * Sleep for one polling interval, or return false immediately if the poller
+ * has been asked to stop.
+ */
+static bool
+gve_dev_status_sleep(struct gve_process_private *process_priv)
+{
+	struct timespec deadline;
+	bool keep_running;
+
+	clock_gettime(CLOCK_MONOTONIC, &deadline);
+	deadline.tv_nsec += (long)GVE_DEV_POLL_INTERVAL_MS *
+		(NS_PER_S / MS_PER_S);
+	if (deadline.tv_nsec >= NS_PER_S) {
+		deadline.tv_sec++;
+		deadline.tv_nsec -= NS_PER_S;
+	}
+
+	pthread_mutex_lock(&process_priv->dev_status_lock);
+	while (process_priv->dev_status_poller_run) {
+		if (pthread_cond_timedwait(&process_priv->dev_status_cond,
+					   &process_priv->dev_status_lock,
+					   &deadline) != 0)
+			break;
+	}
+	keep_running = process_priv->dev_status_poller_run;
+	pthread_mutex_unlock(&process_priv->dev_status_lock);
+
+	return keep_running;
+}
+
+static uint32_t
 gve_check_device_status(void *arg)
 {
 	struct gve_process_private *process_priv;
 	struct rte_eth_dev *dev = arg;
-	struct gve_priv *priv = dev->data->dev_private;
+	struct gve_priv *priv;
 	int ret;
 
 	process_priv = dev->process_private;
+	priv = dev->data->dev_private;
+
+	/*
+	 * Sleep before checking, not after, to match the prior alarm cadence;
+	 * gve_dev_fp_ops_ready() below ensures recovery waits until
+	 * rte_eth_dev_start() has installed the fast-path ops.
+	 */
+	while (gve_dev_status_sleep(process_priv)) {
+		gve_clean_zombie_queues(priv, false);
 
-	gve_clean_zombie_queues(priv, false);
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
+
 		if (ret != 0)
-			PMD_DRV_LOG(ERR,
-				    "Port %u: Failed to re-arm alarm poller!",
-				    dev->data->port_id);
+			break;
 	}
+
+	return 0;
 }
 
 static void
 gve_start_dev_status_polling(struct rte_eth_dev *dev)
 {
+	struct gve_process_private *process_priv = dev->process_private;
 	int ret;
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return;
 
-	ret = rte_eal_alarm_set(GVE_DEV_POLL_INTERVAL_US,
-				gve_check_device_status,
-				dev);
+	pthread_mutex_lock(&process_priv->dev_status_lock);
+	if (process_priv->dev_status_thread_started) {
+		pthread_mutex_unlock(&process_priv->dev_status_lock);
+		return;
+	}
 
+	process_priv->dev_status_poller_run = true;
+	ret = rte_thread_create_internal_control(&process_priv->dev_status_thread,
+						 "gve-status",
+						 gve_check_device_status, dev);
 	if (ret != 0) {
+		process_priv->dev_status_poller_run = false;
+		pthread_mutex_unlock(&process_priv->dev_status_lock);
 		PMD_DRV_LOG(ERR,
-			"Port %u: Failed to arm device reset polling alarm! Err=%d",
+			"Port %u: Failed to create device status thread! Err=%d",
 			dev->data->port_id, ret);
 	} else {
+		process_priv->dev_status_thread_started = true;
+		pthread_mutex_unlock(&process_priv->dev_status_lock);
 		PMD_DRV_LOG(INFO,
-			"Port %u: Armed device reset polling alarm.",
+			"Port %u: Started device status thread.",
 			dev->data->port_id);
 	}
 }
@@ -2148,8 +2196,23 @@ gve_start_dev_status_polling(struct rte_eth_dev *dev)
 static void
 gve_stop_dev_status_polling(struct rte_eth_dev *dev)
 {
-	/* Blocks until all in-progress callbacks have completed. */
-	rte_eal_alarm_cancel(gve_check_device_status, dev);
+	struct gve_process_private *process_priv = dev->process_private;
+	bool join = false;
+
+	pthread_mutex_lock(&process_priv->dev_status_lock);
+	if (process_priv->dev_status_thread_started) {
+		process_priv->dev_status_poller_run = false;
+		pthread_cond_signal(&process_priv->dev_status_cond);
+		join = true;
+	}
+	pthread_mutex_unlock(&process_priv->dev_status_lock);
+
+	if (join) {
+		rte_thread_join(process_priv->dev_status_thread, NULL);
+		pthread_mutex_lock(&process_priv->dev_status_lock);
+		process_priv->dev_status_thread_started = false;
+		pthread_mutex_unlock(&process_priv->dev_status_lock);
+	}
 }
 
 /*
@@ -2506,6 +2569,7 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 	struct rte_pci_device *pci_dev;
 	struct gve_registers *reg_bar;
 	pthread_mutexattr_t mutexattr;
+	pthread_condattr_t condattr;
 	rte_be32_t *db_bar;
 	int err;
 
@@ -2565,9 +2629,17 @@ gve_dev_init(struct rte_eth_dev *eth_dev)
 
 	pthread_mutexattr_destroy(&mutexattr);
 
+	pthread_mutex_init(&process_priv->dev_status_lock, NULL);
+	pthread_condattr_init(&condattr);
+	pthread_condattr_setclock(&condattr, CLOCK_MONOTONIC);
+	pthread_cond_init(&process_priv->dev_status_cond, &condattr);
+	pthread_condattr_destroy(&condattr);
+
 	priv->mbuf_timestamp_offset = -1;
 	err = gve_init_priv(priv);
 	if (err) {
+		pthread_cond_destroy(&process_priv->dev_status_cond);
+		pthread_mutex_destroy(&process_priv->dev_status_lock);
 		pthread_mutex_destroy(&priv->flow_rule_lock);
 		pthread_mutex_destroy(&priv->nic_ts_lock);
 		pthread_mutex_destroy(&priv->reset_lock);
diff --git a/drivers/net/gve/gve_ethdev.h b/drivers/net/gve/gve_ethdev.h
index f46ce4f8ef..d5d1217fd5 100644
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
+#define GVE_DEV_POLL_INTERVAL_MS 100
 
 /* A list of pages registered with the device during setup and used by a queue
  * as buffers
@@ -352,6 +351,13 @@ struct gve_ctrl_ops {
 
 struct gve_process_private {
 	const struct gve_ctrl_ops *ctrl_ops;
+
+	/* Primary-process device status polling thread */
+	rte_thread_t dev_status_thread;
+	pthread_mutex_t dev_status_lock;
+	pthread_cond_t dev_status_cond;
+	bool dev_status_thread_started;
+	bool dev_status_poller_run;
 };
 
 struct gve_priv {
-- 
2.98.0.rc2.307.g244b56dba8-goog

