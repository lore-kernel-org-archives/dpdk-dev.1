Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C877C606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=G5PUVmcX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6AD0C40E1C;
	Thu, 10 Dec 2026 11:56:38 +0100 (CET)
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
 by mails.dpdk.org (Postfix) with ESMTP id B28B540294;
 Thu, 10 Dec 2026 11:56:36 +0100 (CET)
Received: by linux.microsoft.com (Postfix, from userid 1231)
 id 2811320B7169; Thu, 10 Dec 2026 02:56:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2811320B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796900192;
 bh=CPgPdtbb4tuMZ2YW2zxUwrnon8YjnIvls68CavzwSEE=;
 h=From:To:Subject:Date:In-Reply-To:References:From;
 b=G5PUVmcXPTlzb3RUNiIOk07r3crCastW8kc4McjavmeNOqXqZQVm1KfcfTPGS8nLN
 UZE3dnBvyzQ+CFA8wTimTvGttRwCvBRMXsF4c9246XYv0jobmQVakZKlY1lMDCw83d
 mBEf4oT459spGkvK+BGjyciwMfAEWlFxZWpro9BA=
From: Aditya Garg <gargaditya@linux.microsoft.com>
To: dev@dpdk.org, stephen@networkplumber.org, weh@microsoft.com,
 thomas@monjalon.net, anatoly.burakov@intel.com, stable@dpdk.org,
 gargaditya@microsoft.com, gargaditya@linux.microsoft.com,
 ssengar@linux.microsoft.com
Subject: [PATCH 1/2] net/mana: retry probe during device reset
Date: Thu, 10 Dec 2026 02:56:15 -0800
Message-ID: <20261210105625.1190351-2-gargaditya@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
References: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

A device reset can leave the hardware unavailable for longer than the
initial 15-second recovery delay. Failing recovery after the first
probe prevents forwarding from resuming when the device returns.

Retry probing every 15 seconds while it returns ENODEV. Recheck the
reset state under the existing locks so that device stop, close and
PCI removal can abort the wait. Keep other probe errors terminal.

Do not announce a new ethdev when probing an existing port after reset.
Otherwise testpmd marks the retained port as being handled and cannot
restart forwarding even after hardware recovery succeeds.

Fixes: 077ca514d641 ("net/mana: support device reset")
Cc: stable@dpdk.org

Signed-off-by: Wei Hu <weh@microsoft.com>
Signed-off-by: Aditya Garg <gargaditya@linux.microsoft.com>
---
 .mailmap                 |  1 +
 doc/guides/nics/mana.rst |  6 ++-
 drivers/net/mana/mana.c  | 93 ++++++++++++++++++++++++++--------------
 3 files changed, 65 insertions(+), 35 deletions(-)

diff --git a/.mailmap b/.mailmap
index 063b980c54..eecd495a5d 100644
--- a/.mailmap
+++ b/.mailmap
@@ -20,6 +20,7 @@ Adam Hassick <ahassick@iol.unh.edu>
 Adam Ludkiewicz <adam.ludkiewicz@intel.com>
 Adel Belkhiri <adel.belkhiri@polymtl.ca>
 Adham Masarwah <adham@nvidia.com> <adham@mellanox.com>
+Aditya Garg <gargaditya@linux.microsoft.com>
 Adrian Moreno <amorenoz@redhat.com>
 Adrian Pielech <adrian.pielech@intel.com>
 Adrian Podlawski <adrian.podlawski@intel.com>
diff --git a/doc/guides/nics/mana.rst b/doc/guides/nics/mana.rst
index 25580c1082..f14863c875 100644
--- a/doc/guides/nics/mana.rst
+++ b/doc/guides/nics/mana.rst
@@ -90,8 +90,10 @@ Enter phase
 Teardown and exit phase
    The control thread tears down IB resources and queues,
    unmaps secondary process doorbell pages, and closes the device.
-   After a delay for hardware recovery, it re-probes the PCI device,
-   reinstalls the interrupt handler, reinitializes resources, and restarts queues.
+   After a delay for hardware recovery, it re-probes the PCI device.
+   If the device is still unavailable, it waits 15 seconds and retries
+   until the device returns, reinstalls the interrupt handler,
+   reinitializes resources, and restarts queues.
 
 The driver emits the following ethdev recovery events
 to notify upper layers (e.g. netvsc) of the reset lifecycle:
diff --git a/drivers/net/mana/mana.c b/drivers/net/mana/mana.c
index f624cde6b9..5bdbc15a79 100644
--- a/drivers/net/mana/mana.c
+++ b/drivers/net/mana/mana.c
@@ -1435,6 +1435,53 @@ mana_pci_remove_event_cb(const char *device_name,
 		RTE_ETH_EVENT_INTR_RMV, NULL);
 }
 
+/*
+ * Wait for the recovery timer before re-probing.
+ * Check dev_state under reset_cond_mutex before waiting:
+ * if mana_pci_remove_event_cb already set RESET_FAILED
+ * (under the same mutex), we skip the wait entirely.
+ * This avoids losing a condvar signal that arrived before
+ * we entered the wait.
+ *
+ * The function expects reset_ops_lock to be unlocked on entry.
+ * On success it returns 0 with reset_ops_lock held. If another
+ * path changed dev_state (for example dev_stop/dev_close or
+ * PCI remove), it returns -1 after releasing reset_ops_lock.
+ */
+static int
+mana_reset_wait(struct mana_priv *priv)
+{
+	struct timespec ts;
+
+	DRV_LOG(INFO, "Waiting %us for hardware recovery",
+		(unsigned int)(MANA_RESET_TIMER_US / 1000000));
+
+	clock_gettime(CLOCK_REALTIME, &ts);
+	ts.tv_sec += MANA_RESET_TIMER_US / 1000000;
+
+	pthread_mutex_lock(&priv->reset_cond_mutex);
+	while (rte_atomic_load_explicit(&priv->dev_state,
+	       rte_memory_order_acquire) == MANA_DEV_RESET_EXIT) {
+		if (pthread_cond_timedwait(&priv->reset_cond,
+		    &priv->reset_cond_mutex, &ts))
+			break; /* timeout */
+	}
+	pthread_mutex_unlock(&priv->reset_cond_mutex);
+
+	pthread_mutex_lock(&priv->reset_ops_lock);
+
+	if (rte_atomic_load_explicit(&priv->dev_state,
+	    rte_memory_order_acquire) != MANA_DEV_RESET_EXIT) {
+		DRV_LOG(INFO, "Reset thread: dev_state=%d, skipping exit",
+			(int)rte_atomic_load_explicit(&priv->dev_state,
+			rte_memory_order_acquire));
+		pthread_mutex_unlock(&priv->reset_ops_lock);
+		return -1;
+	}
+
+	return 0;
+}
+
 /*
  * Reset thread: performs teardown immediately, waits for the
  * recovery timer, then re-probes and restarts the device.
@@ -1447,7 +1494,6 @@ mana_reset_thread(void *arg)
 {
 	struct mana_priv *priv = (struct mana_priv *)arg;
 	struct rte_eth_dev *dev = &rte_eth_devices[priv->port_id];
-	struct timespec ts;
 	int ret;
 	int i;
 
@@ -1500,38 +1546,8 @@ mana_reset_thread(void *arg)
 
 	pthread_mutex_unlock(&priv->reset_ops_lock);
 
-	/* Wait for the recovery timer before re-probing.
-	 * Check dev_state under reset_cond_mutex before waiting:
-	 * if mana_pci_remove_event_cb already set RESET_FAILED
-	 * (under the same mutex), we skip the wait entirely.
-	 * This avoids losing a condvar signal that arrived before
-	 * we entered the wait.
-	 */
-	DRV_LOG(INFO, "Waiting %us for hardware recovery",
-		(unsigned int)(MANA_RESET_TIMER_US / 1000000));
-
-	clock_gettime(CLOCK_REALTIME, &ts);
-	ts.tv_sec += MANA_RESET_TIMER_US / 1000000;
-
-	pthread_mutex_lock(&priv->reset_cond_mutex);
-	while (rte_atomic_load_explicit(&priv->dev_state,
-	       rte_memory_order_acquire) == MANA_DEV_RESET_EXIT) {
-		if (pthread_cond_timedwait(&priv->reset_cond,
-		    &priv->reset_cond_mutex, &ts))
-			break; /* timeout */
-	}
-	pthread_mutex_unlock(&priv->reset_cond_mutex);
-
-	pthread_mutex_lock(&priv->reset_ops_lock);
-
-	if (rte_atomic_load_explicit(&priv->dev_state,
-	    rte_memory_order_acquire) != MANA_DEV_RESET_EXIT) {
-		DRV_LOG(INFO, "Reset thread: dev_state=%d, skipping exit",
-			(int)rte_atomic_load_explicit(&priv->dev_state,
-			rte_memory_order_acquire));
-		pthread_mutex_unlock(&priv->reset_ops_lock);
+	if (mana_reset_wait(priv))
 		return 0;
-	}
 
 	DRV_LOG(INFO, "Reset thread: initiating reset exit");
 	mana_reset_exit(priv);
@@ -1680,7 +1696,17 @@ mana_reset_exit_delay(void *arg)
 	}
 	priv->ib_ctx = NULL;
 
+retry_probe:
 	ret = mana_pci_probe(NULL, pci_dev);
+	if (ret == -ENODEV) {
+		DRV_LOG(WARNING,
+			"MANA device not ready after reset, retrying in %us",
+			(unsigned int)(MANA_RESET_TIMER_US / 1000000));
+		pthread_mutex_unlock(&priv->reset_ops_lock);
+		if (mana_reset_wait(priv))
+			return 0;
+		goto retry_probe;
+	}
 	if (ret) {
 		DRV_LOG(ERR, "Failed to probe mana pci dev ret %d", ret);
 		rte_atomic_store_explicit(&priv->dev_state, MANA_DEV_RESET_FAILED,
@@ -2349,7 +2375,8 @@ mana_probe_port(struct ibv_device *ibdev, struct ibv_device_attr_ex *dev_attr,
 	DRV_LOG(INFO, "device %s priv %p dev port %d at port %u",
 		name, priv, priv->dev_port, eth_dev->data->port_id);
 
-	rte_eth_dev_probing_finish(eth_dev);
+	if (!is_reset)
+		rte_eth_dev_probing_finish(eth_dev);
 
 	return 0;
 
-- 
2.43.0

