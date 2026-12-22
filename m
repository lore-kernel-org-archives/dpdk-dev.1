Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37675606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csG+u8NS
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3FA7940221;
	Tue, 22 Dec 2026 01:15:31 +0100 (CET)
Received: from mail-pl1-x647.google.com (mail-pl1-x647.google.com
 [IPv6:2607:f8b0:4864:20::647])
 by mails.dpdk.org (Postfix) with ESMTPS id 2580B40221
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:30 +0100 (CET)
Received: by mail-pl1-x647.google.com with SMTP id
 d9443c01a7336-2f69fa74768so2430335ad.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898528; x=1798503328; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8OZ9RXfyDm0BZijb92WIuO6nQen+4GnLWKfdXy8z5ds=;
 b=csG+u8NSZmp0l2zGgm+O+lktXoXqHmIvqS3RpB401k/gg/cgiQw/5xlWOqDXxj7Zd1
 PQVl5ifmp6lJQ0tL7apEBSISc24kYzqMVZs5dlx3inEsCiAvkWNF4vxitaS3rjF/gtQt
 8MiAGOvzaakFiKfQ7IkrI8OeHwokWeI0J6OgRWlfZzNrMOs8sVbSInx7HRaBbz1H4ZuC
 TMoMQst+qnCWx4E0O/phT2I+kitLaSWf7pnS/KwrJc88CVoWOkDOBuzfa+6+q2wDVLzW
 6VbrMDY4+/LiBYcG/Z1K1mHERjWUxwDHU7WVQWu3Q+gC9fqBPMdGQIwqu9zL+894Cyef
 4ZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898528; x=1798503328;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8OZ9RXfyDm0BZijb92WIuO6nQen+4GnLWKfdXy8z5ds=;
 b=zqpCdLq7YzzZwOzMnXzuolLtkS2Zdk2zyOas8ViujFKBIyh5l3SCGUPwBQRQpxitX3
 YovhSA9xUoCZ64gz7Q6aJ/+uFlcw8Yp/WRMHVGI7yO8J1SbI35ii5omSq3TM3nj54jsV
 9zRiYHsdbBGqvgLsBA28rDSuHYMHDRIffnTdbcsNSh56Gg/REhFYXnxfL/pr0mC62p7v
 H9E5HVsPwCmC9EqKuupvNC/mw/DwZyp/Hi60lRCvgbzy5+MdsdJghfqu9U3Z0PTnHXFX
 wHSWDr9G6R8u4gGpNy/abbjZ2FcGseclA8c4gUmM2mTuaqpUqpBTyrUEfmSdc8mWMMhc
 0BTA==
X-Gm-Message-State: AB4q+uECmt7KenEbEMr2I+kkPhqm5veKSlTD1V5BpWzd088nOSnaCoq2
 Cv7nxWC1o+52vtBryrBEiXMsfROe7bnnZx5ke8gk1VC7I8tkBg0bHt3JqBD8+2NY0P0O9tKUoG1
 7dgc7EY/MN+DCKTqvjWdIWi2llsPDmsxHu32oQZ2yXcau8Zkdw8JrTkBpnFUTW1PklrB24PJLQK
 am0+HrDNH+zN3rw+Fu8NGlClr7snXzxkp+xZNz7r7I2EMiEdoBbg==
X-Received: from pjbgg13.prod.google.com ([2002:a17:90b:a0d:b0:3bb:9f07:1f23])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:442d:b0:3b9:5ed3:f549 with SMTP id
 98e67ed59e1d1-3bbbaea03e0mr442197a91.5.1797898528045; 
 Mon, 21 Dec 2026 16:15:28 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:08 +0000
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-9-jtranoleary@google.com>
Subject: [PATCH v3 08/10] net/gve: implement proactive device reset
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>,
 Joshua Washington <joshwash@google.com>, 
 Anatoly Burakov <anatoly.burakov@intel.com>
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

Report RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE in device info and monitor
for device reset requests during periodic status polling. When a reset
is detected on a started port, proactively recover the device to
re-establish the control plane, re-create queues from saved
configurations, redirect the fast-path operations table to prevent
concurrent crashes, and emit proactive recovery DPDK lifecycle events
(ERR_RECOVERING, RECOVERY_SUCCESS, RECOVERY_FAILED).

Proactive device reset supersedes the previously implemented passive
device reset convention for device-initiated resets in the gve driver,
while application-initiated resets via rte_eth_dev_reset() on a stopped
port remain supported.

Gate gve_flow_ops_get() on priv->max_flow_rules so flow operations
attempted during recovery reach reset_lock and return -EBUSY instead of
-ENOTSUP, defer recovery until rte_eth_dev_start() has installed the
fast-path operations, and stop status polling unconditionally in
gve_dev_close() in case a failed recovery cleared dev_started.

Release the control plane before tearing down flows and device resources
in gve_internal_recover_device() and gve_dev_reset(), and skip AdminQ
teardown commands when the admin queue is already down so resets do not
block waiting on AdminQ timeouts.

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 doc/guides/nics/gve.rst                | 103 ++++-
 doc/guides/rel_notes/release_27_03.rst |   7 +-
 drivers/net/gve/gve_ethdev.c           | 618 ++++++++++++++++++++-----
 drivers/net/gve/gve_flow_rule.c        |  33 +-
 drivers/net/gve/gve_rx.c               |  12 +-
 drivers/net/gve/gve_rx_dqo.c           |  12 +-
 drivers/net/gve/gve_tx.c               |  12 +-
 drivers/net/gve/gve_tx_dqo.c           |  12 +-
 8 files changed, 651 insertions(+), 158 deletions(-)

diff --git a/doc/guides/nics/gve.rst b/doc/guides/nics/gve.rst
index 40cde665f4..093d619ea4 100644
--- a/doc/guides/nics/gve.rst
+++ b/doc/guides/nics/gve.rst
@@ -171,38 +171,95 @@ require the DQO queue format.
 Device Reset
 ^^^^^^^^^^^^
 
-The driver allows an application to reset the gVNIC device.
-This function will tear down and reinitialize the device's resources,
-including queues and administrative queues.
-
-It is the application's responsibility to reinitialize
-and restart the device after resetting it.
-
-In addition, the driver supports device-requested resets,
-which are triggered when the device encounters an unrecoverable error.
-The driver detects this via a device status register
-and raises an ``RTE_ETH_EVENT_INTR_RESET`` event.
-
-The application must register a callback to handle this event.
-The callback should handle the reset process (reset, reconfigure, restart).
+The driver supports proactive error recovery
+(``RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE``)
+for device-initiated resets;
+application-initiated resets via ``rte_eth_dev_reset()`` are also supported.
+
+While a port is started, the driver periodically polls the device status
+register to detect when the device requests a reset.
+When a device-initiated reset is triggered, the driver automatically recovers
+the port without requiring the application to reconfigure or restart it:
+
+- Emits ``RTE_ETH_EVENT_ERR_RECOVERING`` and redirects Rx/Tx burst functions
+  to dummy handlers so concurrent datapath threads of the primary process
+  can continue polling safely.
+- Tears down and re-initializes the control plane,
+  re-registers device resources,
+  and recreates Rx and Tx queues from their saved configurations.
+- Restarts the device,
+  restores the active Rx/Tx burst functions,
+  and emits ``RTE_ETH_EVENT_RECOVERY_SUCCESS``
+  (or ``RTE_ETH_EVENT_RECOVERY_FAILED`` if recovery fails).
+
+The MTU, the RSS hash key, hash types and redirection table,
+the Rx and Tx queue settings, and the statistics counters
+are retained across a recovery.
+Flow rules are not retained:
+the device loses them when it resets,
+and every flow rule handle held by the application
+is invalid after ``RTE_ETH_EVENT_RECOVERY_SUCCESS``.
+The application must discard those handles and create its flow rules again.
+
+The replacement queues are set up before the old ones are freed,
+and the old ones are kept for a few seconds
+in case a datapath thread is still using them.
+For that time, the mempool of each Rx queue must be able to supply
+a second full ring of mbufs.
+If it cannot, the recovery fails with ``RTE_ETH_EVENT_RECOVERY_FAILED``.
+
+Recovery is only coordinated within the primary process.
+The Rx/Tx burst functions of secondary processes are not redirected,
+so secondary processes must not poll the port while a recovery is in progress.
+
+Applications do not need to call ``rte_eth_dev_reset()`` in response to a
+device-requested reset.
+As with any driver that uses proactive error recovery,
+the application must not call control path functions on the port
+between ``RTE_ETH_EVENT_ERR_RECOVERING`` and the event that reports the result.
+RSS and flow rule operations attempted in that window fail with ``EBUSY``.
+The application should register a callback for the recovery events:
 
 .. code-block:: c
 
    static int
-   dev_rst_req_callback(uint16_t port_id, enum rte_eth_event_type type,
-                        void *param, void *ret_param)
+   dev_recovery_callback(uint16_t port_id, enum rte_eth_event_type type,
+                         void *param, void *ret_param)
    {
        RTE_SET_USED(param);
        RTE_SET_USED(ret_param);
 
-       if (type == RTE_ETH_EVENT_INTR_RESET) {
-           printf("Device requested reset on port %u\n", port_id);
-           rte_eth_dev_reset(port_id);
-           /* Reconfigure and restart port ... */
+       switch (type) {
+       case RTE_ETH_EVENT_ERR_RECOVERING:
+           printf("Port %u: entering recovery\n", port_id);
+           break;
+       case RTE_ETH_EVENT_RECOVERY_SUCCESS:
+           printf("Port %u: recovery succeeded\n", port_id);
+           break;
+       case RTE_ETH_EVENT_RECOVERY_FAILED:
+           printf("Port %u: recovery failed\n", port_id);
+           break;
+       default:
+           break;
        }
        return 0;
    }
 
-   /* Register this callback in the main execution flow */
-   rte_eth_dev_callback_register(port_id, RTE_ETH_EVENT_INTR_RESET,
-                     dev_rst_req_callback, NULL);
+   /* Register the callback in the main execution flow */
+   rte_eth_dev_callback_register(port_id, RTE_ETH_EVENT_ERR_RECOVERING,
+                                 dev_recovery_callback, NULL);
+   rte_eth_dev_callback_register(port_id, RTE_ETH_EVENT_RECOVERY_SUCCESS,
+                                 dev_recovery_callback, NULL);
+   rte_eth_dev_callback_register(port_id, RTE_ETH_EVENT_RECOVERY_FAILED,
+                                 dev_recovery_callback, NULL);
+
+If recovery fails, the port is left stopped
+and its Rx/Tx burst functions remain dummy handlers.
+The application should close the port;
+it may instead reset it with ``rte_eth_dev_reset()``
+and then reconfigure and restart it.
+
+Applications may still initiate an explicit reset via ``rte_eth_dev_reset()``,
+which stops the port, frees existing queues, and re-initializes the device
+control plane in the stopped state;
+the application must then reconfigure and restart the port.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 19a15f1b27..05c60bd1e9 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -65,7 +65,12 @@ New Features
 
 * **Updated Google gve driver.**
 
-  Added scattered Rx support on DQO queues.
+  * Added scattered Rx support on DQO queues.
+  * Added support for proactive device reset recovery
+    (``RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE``),
+    replacing ``RTE_ETH_EVENT_INTR_RESET`` with the standard recovery events
+    (``RTE_ETH_EVENT_ERR_RECOVERING``, ``RTE_ETH_EVENT_RECOVERY_SUCCESS``,
+    and ``RTE_ETH_EVENT_RECOVERY_FAILED``).
 
 * **Updated Huawei hinic3 ethernet driver.**
 
diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index af3e134287..d1c1535c8f 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -13,7 +13,6 @@
 #include <ethdev_driver.h>
 #include <rte_cycles.h>
 
-static int gve_init_priv(struct gve_priv *priv, bool skip_describe_device);
 static void gve_start_dev_status_polling(struct rte_eth_dev *dev);
 static void gve_stop_dev_status_polling(struct rte_eth_dev *dev);
 
@@ -313,14 +312,16 @@ gve_teardown_queue_page_list(struct gve_priv *priv,
 	struct gve_process_private *process_priv;
 	int err;
 
-	if (qpl->registered) {
+	if (qpl->registered && gve_get_admin_queue_ok(priv)) {
 		process_priv = rte_eth_devices[priv->port_id].process_private;
 		err = process_priv->ctrl_ops->unregister_page_list(priv, qpl->id);
 		if (err) {
+			/* The device may still be using these pages. */
 			PMD_DRV_LOG(CRIT, "Unable to unregister qpl %d!", qpl->id);
 			return err;
 		}
-		priv->num_registered_pages -= qpl->num_entries;
+		if (priv->num_registered_pages >= qpl->num_entries)
+			priv->num_registered_pages -= qpl->num_entries;
 	}
 	gve_free_queue_page_list(qpl);
 	return 0;
@@ -649,13 +650,16 @@ gve_dev_start_locked(struct rte_eth_dev *dev)
 
 	/* No stats available yet for Dqo. */
 	if (gve_is_gqi(priv)) {
-		ret = gve_alloc_stats_report(priv,
-				dev->data->nb_tx_queues,
-				dev->data->nb_rx_queues);
-		if (ret != 0) {
-			PMD_DRV_LOG(ERR,
-				"Failed to allocate region for stats reporting.");
-			return ret;
+		/* The region is kept across a proactive recovery. */
+		if (priv->stats_report_mem == NULL) {
+			ret = gve_alloc_stats_report(priv,
+					dev->data->nb_tx_queues,
+					dev->data->nb_rx_queues);
+			if (ret != 0) {
+				PMD_DRV_LOG(ERR,
+					"Failed to allocate region for stats reporting.");
+				return ret;
+			}
 		}
 		ret = process_priv->ctrl_ops->setup_stats_report(priv,
 				priv->stats_report_len,
@@ -804,6 +808,14 @@ gve_dev_stop(struct rte_eth_dev *dev)
 
 	pthread_mutex_lock(&priv->reset_lock);
 
+	/*
+	 * A recovery that overlapped this stop restored the burst functions
+	 * after the ethdev layer had replaced them with dummy ones.
+	 */
+	rte_eth_fp_ops[dev->data->port_id].rx_pkt_burst = rte_eth_pkt_burst_dummy;
+	rte_eth_fp_ops[dev->data->port_id].tx_pkt_burst = rte_eth_pkt_burst_dummy;
+	rte_eth_fp_ops[dev->data->port_id].tx_pkt_prepare = rte_eth_tx_pkt_prepare_dummy;
+
 	dev->data->dev_started = 0;
 	dev->data->dev_link.link_status = RTE_ETH_LINK_DOWN;
 
@@ -819,6 +831,13 @@ gve_dev_stop(struct rte_eth_dev *dev)
 	if (gve_is_gqi(dev->data->dev_private))
 		gve_free_stats_report(dev);
 
+	/*
+	 * Nothing frees the queues retired by a recovery while the port is
+	 * stopped. The datapath is quiesced by now, so free them here rather
+	 * than hold on to their mbufs and memory.
+	 */
+	gve_clean_zombie_queues(priv, true);
+
 	pthread_mutex_unlock(&priv->reset_lock);
 
 	return 0;
@@ -938,7 +957,8 @@ gve_deconfigure_device_resources(struct gve_priv *priv)
 	}
 
 	process_priv = rte_eth_devices[priv->port_id].process_private;
-	if (process_priv->ctrl_ops->free_db_resources) {
+	if (process_priv->ctrl_ops->free_db_resources &&
+	    gve_get_admin_queue_ok(priv)) {
 		err = process_priv->ctrl_ops->free_db_resources(priv);
 		if (err)
 			PMD_DRV_LOG(ERR,
@@ -961,12 +981,22 @@ gve_dev_close(struct rte_eth_dev *dev)
 		return 0;
 	}
 
+	/*
+	 * Ensure status polling is stopped even if dev_started was cleared
+	 * by a failed proactive reset recovery.
+	 */
+	gve_stop_dev_status_polling(dev);
+
 	if (dev->data->dev_started) {
 		err = gve_dev_stop(dev);
 		if (err != 0)
 			PMD_DRV_LOG(ERR, "Failed to stop dev.");
 	}
 
+	/* Left behind when a proactive recovery fails. */
+	if (priv->stats_report_mem != NULL)
+		gve_free_stats_report(dev);
+
 	if (gve_get_flow_subsystem_ok(priv))
 		gve_teardown_flow_subsystem(priv);
 
@@ -999,50 +1029,6 @@ gve_dev_close(struct rte_eth_dev *dev)
 	return err;
 }
 
-static int
-gve_dev_reset(struct rte_eth_dev *dev)
-{
-	struct gve_process_private *process_priv = dev->process_private;
-	struct gve_priv *priv = dev->data->dev_private;
-	int err;
-
-	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
-		PMD_DRV_LOG(ERR,
-			"Device reset on port %u not supported in secondary processes.",
-			dev->data->port_id);
-		return -EPERM;
-	}
-
-	pthread_mutex_lock(&priv->reset_lock);
-
-	/* Tear down all device resources before re-initializing. */
-	if (gve_get_flow_subsystem_ok(priv))
-		gve_teardown_flow_subsystem(priv);
-
-	/*
-	 * Note that gve_teardown_flow_subsystem does not destroy the
-	 * flow_rule_lock. The lock is preserved across device resets and only
-	 * destroyed on dev_close.
-	 */
-	gve_free_queues(dev);
-	gve_deconfigure_device_resources(priv);
-	process_priv->ctrl_ops->free_ctrl_plane(priv);
-	gve_free_device_resources(priv);
-
-	err = gve_init_priv(priv, true);
-	if (err != 0) {
-		PMD_DRV_LOG(ERR,
-			"Failed to re-init device on port %u after reset.",
-			dev->data->port_id);
-		pthread_mutex_unlock(&priv->reset_lock);
-		return err;
-	}
-
-	pthread_mutex_unlock(&priv->reset_lock);
-
-	return 0;
-}
-
 static int
 gve_verify_driver_compatibility(struct gve_priv *priv)
 {
@@ -1164,6 +1150,7 @@ gve_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	dev_info->flow_type_rss_offloads = GVE_RTE_RSS_OFFLOAD_ALL;
 	dev_info->hash_key_size = GVE_RSS_HASH_KEY_SIZE;
 	dev_info->reta_size = GVE_RSS_INDIR_SIZE;
+	dev_info->err_handle_mode = RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE;
 
 	return 0;
 }
@@ -1654,7 +1641,7 @@ gve_flow_ops_get(struct rte_eth_dev *dev, const struct rte_flow_ops **ops)
 {
 	struct gve_priv *priv = dev->data->dev_private;
 
-	if (!gve_get_flow_subsystem_ok(priv))
+	if (priv->max_flow_rules == 0)
 		return -ENOTSUP;
 
 	*ops = &gve_flow_ops;
@@ -1694,55 +1681,6 @@ gve_read_clock(struct rte_eth_dev *dev, uint64_t *clock)
 	return 0;
 }
 
-static const struct eth_dev_ops gve_eth_dev_ops = {
-	.dev_configure        = gve_dev_configure,
-	.dev_start            = gve_dev_start,
-	.dev_stop             = gve_dev_stop,
-	.dev_close            = gve_dev_close,
-	.dev_reset            = gve_dev_reset,
-	.dev_infos_get        = gve_dev_info_get,
-	.rx_queue_setup       = gve_rx_queue_setup,
-	.tx_queue_setup       = gve_tx_queue_setup,
-	.rx_queue_release     = gve_rx_queue_release,
-	.tx_queue_release     = gve_tx_queue_release,
-	.flow_ops_get         = gve_flow_ops_get,
-	.link_update          = gve_link_update,
-	.stats_get            = gve_dev_stats_get,
-	.stats_reset          = gve_dev_stats_reset,
-	.mtu_set              = gve_dev_mtu_set,
-	.xstats_get           = gve_xstats_get,
-	.xstats_get_names     = gve_xstats_get_names,
-	.rss_hash_update      = gve_rss_hash_update,
-	.rss_hash_conf_get    = gve_rss_hash_conf_get,
-	.reta_update          = gve_rss_reta_update,
-	.reta_query           = gve_rss_reta_query,
-};
-
-static const struct eth_dev_ops gve_eth_dev_ops_dqo = {
-	.dev_configure        = gve_dev_configure,
-	.dev_start            = gve_dev_start,
-	.dev_stop             = gve_dev_stop,
-	.dev_close            = gve_dev_close,
-	.dev_reset            = gve_dev_reset,
-	.dev_infos_get        = gve_dev_info_get,
-	.rx_queue_setup       = gve_rx_queue_setup_dqo,
-	.tx_queue_setup       = gve_tx_queue_setup_dqo,
-	.rx_queue_release     = gve_rx_queue_release_dqo,
-	.tx_queue_release     = gve_tx_queue_release_dqo,
-	.flow_ops_get         = gve_flow_ops_get,
-	.link_update          = gve_link_update,
-	.stats_get            = gve_dev_stats_get,
-	.stats_reset          = gve_dev_stats_reset,
-	.mtu_set              = gve_dev_mtu_set,
-	.xstats_get           = gve_xstats_get,
-	.xstats_get_names     = gve_xstats_get_names,
-	.rss_hash_update      = gve_rss_hash_update,
-	.rss_hash_conf_get    = gve_rss_hash_conf_get,
-	.reta_update          = gve_rss_reta_update,
-	.reta_query           = gve_rss_reta_query,
-	.read_clock           = gve_read_clock,
-};
-
 static int
 pci_dev_msix_vec_count(struct rte_pci_device *pdev)
 {
@@ -1866,6 +1804,269 @@ gve_set_default_ring_size_bounds(struct gve_priv *priv)
 	priv->min_rx_desc_cnt = GVE_DEFAULT_MIN_RX_RING_SIZE;
 }
 
+static int
+gve_recreate_queues(struct rte_eth_dev *dev)
+{
+	struct gve_priv *priv = dev->data->dev_private;
+	uint16_t port_id = dev->data->port_id;
+	uint16_t i;
+	int ret;
+
+	if (priv->rxq_configs == NULL || priv->txq_configs == NULL) {
+		PMD_DRV_LOG(ERR, "Port %u: Queue configurations not allocated",
+			    port_id);
+		return -EINVAL;
+	}
+
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		struct gve_rxq_config *rx_cfg = &priv->rxq_configs[i];
+		struct gve_rx_queue *new_rxq = NULL;
+		struct gve_rx_queue *old_rxq;
+
+		if (!rx_cfg->allocated)
+			continue;
+
+		if (gve_is_gqi(priv))
+			ret = gve_rx_queue_setup_internal(dev, i,
+							  rx_cfg->nb_descriptors,
+							  rx_cfg->socket_id,
+							  &rx_cfg->conf,
+							  rx_cfg->mb_pool,
+							  &new_rxq);
+		else
+			ret = gve_rx_queue_setup_internal_dqo(dev, i,
+							      rx_cfg->nb_descriptors,
+							      rx_cfg->socket_id,
+							      &rx_cfg->conf,
+							      rx_cfg->mb_pool,
+							      &new_rxq);
+		if (ret != 0) {
+			PMD_DRV_LOG(ERR,
+				    "Port %u: Failed to re-create RX queue %u",
+				    port_id, i);
+			return ret;
+		}
+
+		old_rxq = dev->data->rx_queues[i];
+		/* Counters carry on from where the old queue left off. */
+		if (old_rxq != NULL)
+			new_rxq->stats = old_rxq->stats;
+		rte_atomic_thread_fence(rte_memory_order_release);
+		dev->data->rx_queues[i] = new_rxq;
+		if (old_rxq != NULL)
+			gve_add_zombie_rx_queue(priv, old_rxq);
+	}
+
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		struct gve_txq_config *tx_cfg = &priv->txq_configs[i];
+		struct gve_tx_queue *new_txq = NULL;
+		struct gve_tx_queue *old_txq;
+
+		if (!tx_cfg->allocated)
+			continue;
+
+		if (gve_is_gqi(priv))
+			ret = gve_tx_queue_setup_internal(dev, i,
+							  tx_cfg->nb_descriptors,
+							  tx_cfg->socket_id,
+							  &tx_cfg->conf,
+							  &new_txq);
+		else
+			ret = gve_tx_queue_setup_internal_dqo(dev, i,
+							      tx_cfg->nb_descriptors,
+							      tx_cfg->socket_id,
+							      &tx_cfg->conf,
+							      &new_txq);
+		if (ret != 0) {
+			PMD_DRV_LOG(ERR,
+				    "Port %u: Failed to re-create TX queue %u",
+				    port_id, i);
+			return ret;
+		}
+
+		old_txq = dev->data->tx_queues[i];
+		if (old_txq != NULL)
+			new_txq->stats = old_txq->stats;
+		rte_atomic_thread_fence(rte_memory_order_release);
+		dev->data->tx_queues[i] = new_txq;
+		if (old_txq != NULL)
+			gve_add_zombie_tx_queue(priv, old_txq);
+	}
+
+	return 0;
+}
+
+static void
+gve_set_link_down(struct rte_eth_dev *dev)
+{
+	struct rte_eth_link link = {
+		.link_status = RTE_ETH_LINK_DOWN,
+		.link_speed = RTE_ETH_SPEED_NUM_NONE,
+		.link_duplex = RTE_ETH_LINK_FULL_DUPLEX,
+		.link_autoneg = RTE_ETH_LINK_AUTONEG,
+	};
+
+	rte_eth_linkstatus_set(dev, &link);
+}
+
+/*
+ * Proactive recovery for device-initiated resets on a started port.
+ * Caller must hold priv->reset_lock and have checked that the port is
+ * started. Leaves dev_started == 1 on success, or transitions to
+ * dev_started == 0 with dummy burst handlers on failure. The caller reports
+ * the result to the application once it has released the lock.
+ */
+static int
+gve_internal_recover_device(struct rte_eth_dev *dev)
+{
+	struct gve_process_private *process_priv = dev->process_private;
+	struct gve_priv *priv = dev->data->dev_private;
+	uint16_t port_id = dev->data->port_id;
+	int ret;
+
+	rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_ERR_RECOVERING, NULL);
+
+	gve_set_link_down(dev);
+
+	rte_eth_fp_ops[port_id].rx_pkt_burst = rte_eth_pkt_burst_dummy;
+	rte_eth_fp_ops[port_id].tx_pkt_burst = rte_eth_pkt_burst_dummy;
+	rte_eth_fp_ops[port_id].tx_pkt_prepare = rte_eth_tx_pkt_prepare_dummy;
+
+	rte_atomic_thread_fence(rte_memory_order_release);
+
+	gve_stop_dev_status_polling(dev);
+
+	/*
+	 * Release the control plane first so subsequent teardown does not
+	 * send AdminQ commands to a device that requested a reset.
+	 */
+	process_priv->ctrl_ops->free_ctrl_plane(priv);
+
+	if (gve_get_flow_subsystem_ok(priv))
+		gve_teardown_flow_subsystem(priv);
+
+	gve_deconfigure_device_resources(priv);
+
+	priv->reset_generation++;
+	priv->num_registered_pages = 0;
+	ret = process_priv->ctrl_ops->init_ctrl_plane(priv);
+	if (ret != 0) {
+		PMD_DRV_LOG(ERR,
+			    "Port %u: Failed to re-init control plane after reset",
+			    port_id);
+		goto recover_fail;
+	}
+
+	if (priv->max_flow_rules) {
+		ret = gve_setup_flow_subsystem(priv);
+		if (ret != 0) {
+			PMD_DRV_LOG(ERR,
+				    "Port %u: Failed to re-init flow subsystem after reset",
+				    port_id);
+			goto recover_fail;
+		}
+	}
+
+	ret = gve_configure_device_resources(priv);
+	if (ret != 0)
+		goto recover_fail;
+
+	if (priv->rss_config.key != NULL && priv->rss_config.indir != NULL &&
+	    priv->rss_config.key_size > 0 && priv->rss_config.indir_size > 0) {
+		struct gve_rss_config rss_conf;
+
+		/* A copy, because configure_rss updates priv->rss_config from it. */
+		ret = gve_init_rss_config_from_priv(priv, &rss_conf);
+		if (ret == 0) {
+			ret = process_priv->ctrl_ops->configure_rss(priv, &rss_conf);
+			gve_free_rss_config(&rss_conf);
+		}
+		if (ret != 0) {
+			PMD_DRV_LOG(ERR,
+				    "Port %u: Failed to restore RSS configuration: %d",
+				    port_id, ret);
+			goto recover_fail;
+		}
+	} else if (process_priv->ctrl_ops->query_rss != NULL) {
+		priv->rss_cache_dirty = true;
+	}
+
+	/*
+	 * Memzone names only distinguish two queue generations. Free any queue
+	 * retired by an earlier reset before allocating a third generation.
+	 */
+	gve_clean_zombie_queues(priv, true);
+
+	ret = gve_recreate_queues(dev);
+	if (ret != 0)
+		goto recover_fail;
+
+	/* Restores MTU, creates/starts HW queues, and updates link status. */
+	ret = gve_dev_start_locked(dev);
+	if (ret != 0) {
+		PMD_DRV_LOG(ERR,
+			    "Port %u: Failed to restart device after reset",
+			    port_id);
+		goto recover_fail;
+	}
+
+	rte_eth_fp_ops[port_id].rxq.data = dev->data->rx_queues;
+	rte_eth_fp_ops[port_id].txq.data = dev->data->tx_queues;
+
+	/* Ensure queue data pointers are visible before restoring burst fns. */
+	rte_atomic_thread_fence(rte_memory_order_release);
+
+	rte_eth_fp_ops[port_id].rx_pkt_burst = dev->rx_pkt_burst;
+	rte_eth_fp_ops[port_id].tx_pkt_burst = dev->tx_pkt_burst;
+	rte_eth_fp_ops[port_id].tx_pkt_prepare = dev->tx_pkt_prepare;
+
+	PMD_DRV_LOG(INFO, "Port %u: Proactive reset recovery successful",
+		    port_id);
+
+	return 0;
+
+recover_fail:
+	/*
+	 * Leave existing queue structures mapped behind rte_eth_pkt_burst_dummy
+	 * while worker lcores may still be polling; they will be freed when the
+	 * application calls rte_eth_dev_reset() or rte_eth_dev_close().
+	 */
+	dev->data->dev_started = 0;
+	gve_set_link_down(dev);
+	gve_clear_device_rings_ok(priv);
+	process_priv->ctrl_ops->free_ctrl_plane(priv);
+
+	if (gve_get_flow_subsystem_ok(priv))
+		gve_teardown_flow_subsystem(priv);
+	gve_deconfigure_device_resources(priv);
+
+	rte_eth_fp_ops[port_id].rx_pkt_burst = rte_eth_pkt_burst_dummy;
+	rte_eth_fp_ops[port_id].tx_pkt_burst = rte_eth_pkt_burst_dummy;
+	rte_eth_fp_ops[port_id].tx_pkt_prepare = rte_eth_tx_pkt_prepare_dummy;
+	PMD_DRV_LOG(ERR, "Port %u: Proactive reset recovery failed", port_id);
+
+	return ret;
+}
+
+/*
+ * rte_eth_dev_start() installs the fast-path burst functions and queue data
+ * pointers via eth_dev_fp_ops_setup() only after gve_dev_start() returns (and
+ * after link_update(), which may block on AdminQ). Defer proactive recovery
+ * until eth_dev_fp_ops_setup() has published them so ethdev cannot overwrite
+ * the dummy burst handlers while recovery is in progress.
+ */
+static bool
+gve_dev_fp_ops_ready(const struct rte_eth_dev *dev)
+{
+	uint16_t port_id = dev->data->port_id;
+
+	return rte_eth_fp_ops[port_id].rx_pkt_burst == dev->rx_pkt_burst &&
+	       rte_eth_fp_ops[port_id].tx_pkt_burst == dev->tx_pkt_burst &&
+	       rte_eth_fp_ops[port_id].tx_pkt_prepare == dev->tx_pkt_prepare &&
+	       rte_eth_fp_ops[port_id].rxq.data == dev->data->rx_queues &&
+	       rte_eth_fp_ops[port_id].txq.data == dev->data->tx_queues;
+}
+
 static void
 gve_check_device_status(void *arg)
 {
@@ -1874,22 +2075,50 @@ gve_check_device_status(void *arg)
 	struct gve_priv *priv = dev->data->dev_private;
 	int ret;
 
-	process_priv = rte_eth_devices[priv->port_id].process_private;
+	process_priv = dev->process_private;
+
+	gve_clean_zombie_queues(priv, false);
 
 	if (process_priv->ctrl_ops->check_device_needs_reset(priv)) {
-		PMD_DRV_LOG(INFO,
-			"Device on port %u requests a reset. Stopping device status polling.",
-			dev->data->port_id);
-		rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET,
-			NULL);
-	} else {
+		pthread_mutex_lock(&priv->reset_lock);
+
+		/*
+		 * Defend against TOCTOU by checking if the port is still
+		 * started and a reset is still needed after acquiring the lock.
+		 */
+		if (dev->data->dev_started &&
+		    gve_dev_fp_ops_ready(dev) &&
+		    process_priv->ctrl_ops->check_device_needs_reset(priv)) {
+			PMD_DRV_LOG(NOTICE,
+				    "Port %u: Device requested reset; starting recovery.",
+				    dev->data->port_id);
+
+			ret = gve_internal_recover_device(dev);
+			pthread_mutex_unlock(&priv->reset_lock);
+
+			/*
+			 * Report the result with the reset lock released: the
+			 * application may use the control path again from here.
+			 */
+			rte_eth_dev_callback_process(dev, ret == 0 ?
+					RTE_ETH_EVENT_RECOVERY_SUCCESS :
+					RTE_ETH_EVENT_RECOVERY_FAILED, NULL);
+
+			/* A successful recovery re-armed the poller. */
+			if (ret == 0)
+				return;
+		} else {
+			pthread_mutex_unlock(&priv->reset_lock);
+		}
+	}
+
+	if (dev->data->dev_started) {
 		ret = rte_eal_alarm_set(GVE_DEV_POLL_INTERVAL_US,
 					gve_check_device_status, dev);
-		if (ret != 0) {
+		if (ret != 0)
 			PMD_DRV_LOG(ERR,
-				"Port %u: Failed to re-arm alarm poller!",
-				dev->data->port_id);
-		}
+				    "Port %u: Failed to re-arm alarm poller!",
+				    dev->data->port_id);
 	}
 }
 
@@ -1923,6 +2152,163 @@ gve_stop_dev_status_polling(struct rte_eth_dev *dev)
 	rte_eal_alarm_cancel(gve_check_device_status, dev);
 }
 
+/*
+ * Application-initiated reset via rte_eth_dev_reset() on a stopped port.
+ * Leaves dev_started == 0 so the application can reconfigure and restart.
+ */
+static int
+gve_dev_reset(struct rte_eth_dev *dev)
+{
+	struct gve_process_private *process_priv = dev->process_private;
+	struct gve_priv *priv = dev->data->dev_private;
+	uint16_t port_id = dev->data->port_id;
+	int err;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		PMD_DRV_LOG(ERR,
+			    "Device reset on port %u not supported in secondary processes.",
+			    port_id);
+		return -EPERM;
+	}
+
+	gve_stop_dev_status_polling(dev);
+
+	pthread_mutex_lock(&priv->reset_lock);
+	if (dev->data->dev_started) {
+		PMD_DRV_LOG(ERR, "Port %u must be stopped before reset",
+			    port_id);
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
+	/*
+	 * Free the control plane first, which resets the device before
+	 * tearing down flows, device resources, and queues. That avoids
+	 * sending AdminQ commands (such as flow reset, resource deconfigure,
+	 * or queue page list unregister) to a device that may have requested
+	 * this reset.
+	 */
+	process_priv->ctrl_ops->free_ctrl_plane(priv);
+
+	/*
+	 * Note that gve_teardown_flow_subsystem does not destroy the
+	 * flow_rule_lock. The lock is preserved across device resets and only
+	 * destroyed on dev_close.
+	 */
+	if (gve_get_flow_subsystem_ok(priv))
+		gve_teardown_flow_subsystem(priv);
+
+	/* Left behind when a proactive recovery fails. */
+	if (priv->stats_report_mem != NULL)
+		gve_free_stats_report(dev);
+
+	gve_deconfigure_device_resources(priv);
+
+	gve_free_queues(dev);
+	gve_clean_zombie_queues(priv, true);
+	if (priv->rxq_configs != NULL)
+		memset(priv->rxq_configs, 0,
+		       priv->max_nb_rxq * sizeof(*priv->rxq_configs));
+	if (priv->txq_configs != NULL)
+		memset(priv->txq_configs, 0,
+		       priv->max_nb_txq * sizeof(*priv->txq_configs));
+
+	gve_free_rss_config(&priv->rss_config);
+
+	priv->num_registered_pages = 0;
+	err = process_priv->ctrl_ops->init_ctrl_plane(priv);
+	if (err != 0) {
+		PMD_DRV_LOG(ERR,
+			    "Port %u: Failed to re-init control plane during reset: %d",
+			    port_id, err);
+		goto out_unlock;
+	}
+
+	if (process_priv->ctrl_ops->query_rss != NULL)
+		priv->rss_cache_dirty = true;
+
+	if (priv->max_flow_rules) {
+		err = gve_setup_flow_subsystem(priv);
+		if (err != 0) {
+			PMD_DRV_LOG(ERR,
+				    "Port %u: Failed to re-init flow subsystem during reset: %d",
+				    port_id, err);
+			goto err_ctrl_plane;
+		}
+	}
+
+	err = gve_configure_device_resources(priv);
+	if (err != 0) {
+		PMD_DRV_LOG(ERR,
+			    "Port %u: Failed to configure device resources during reset: %d",
+			    port_id, err);
+		goto err_flow;
+	}
+
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return 0;
+
+err_flow:
+	if (gve_get_flow_subsystem_ok(priv))
+		gve_teardown_flow_subsystem(priv);
+err_ctrl_plane:
+	process_priv->ctrl_ops->free_ctrl_plane(priv);
+out_unlock:
+	pthread_mutex_unlock(&priv->reset_lock);
+
+	return err;
+}
+
+static const struct eth_dev_ops gve_eth_dev_ops = {
+	.dev_configure        = gve_dev_configure,
+	.dev_start            = gve_dev_start,
+	.dev_stop             = gve_dev_stop,
+	.dev_close            = gve_dev_close,
+	.dev_reset            = gve_dev_reset,
+	.dev_infos_get        = gve_dev_info_get,
+	.rx_queue_setup       = gve_rx_queue_setup,
+	.tx_queue_setup       = gve_tx_queue_setup,
+	.rx_queue_release     = gve_rx_queue_release,
+	.tx_queue_release     = gve_tx_queue_release,
+	.flow_ops_get         = gve_flow_ops_get,
+	.link_update          = gve_link_update,
+	.stats_get            = gve_dev_stats_get,
+	.stats_reset          = gve_dev_stats_reset,
+	.mtu_set              = gve_dev_mtu_set,
+	.xstats_get           = gve_xstats_get,
+	.xstats_get_names     = gve_xstats_get_names,
+	.rss_hash_update      = gve_rss_hash_update,
+	.rss_hash_conf_get    = gve_rss_hash_conf_get,
+	.reta_update          = gve_rss_reta_update,
+	.reta_query           = gve_rss_reta_query,
+};
+
+static const struct eth_dev_ops gve_eth_dev_ops_dqo = {
+	.dev_configure        = gve_dev_configure,
+	.dev_start            = gve_dev_start,
+	.dev_stop             = gve_dev_stop,
+	.dev_close            = gve_dev_close,
+	.dev_reset            = gve_dev_reset,
+	.dev_infos_get        = gve_dev_info_get,
+	.rx_queue_setup       = gve_rx_queue_setup_dqo,
+	.tx_queue_setup       = gve_tx_queue_setup_dqo,
+	.rx_queue_release     = gve_rx_queue_release_dqo,
+	.tx_queue_release     = gve_tx_queue_release_dqo,
+	.flow_ops_get         = gve_flow_ops_get,
+	.link_update          = gve_link_update,
+	.stats_get            = gve_dev_stats_get,
+	.stats_reset          = gve_dev_stats_reset,
+	.mtu_set              = gve_dev_mtu_set,
+	.xstats_get           = gve_xstats_get,
+	.xstats_get_names     = gve_xstats_get_names,
+	.rss_hash_update      = gve_rss_hash_update,
+	.rss_hash_conf_get    = gve_rss_hash_conf_get,
+	.reta_update          = gve_rss_reta_update,
+	.reta_query           = gve_rss_reta_query,
+	.read_clock           = gve_read_clock,
+};
+
 static int
 gve_adminq_get_device_properties(struct gve_priv *priv)
 {
diff --git a/drivers/net/gve/gve_flow_rule.c b/drivers/net/gve/gve_flow_rule.c
index 4d025b324a..3f7b91e932 100644
--- a/drivers/net/gve/gve_flow_rule.c
+++ b/drivers/net/gve/gve_flow_rule.c
@@ -661,14 +661,16 @@ gve_free_flow_rules(struct gve_priv *priv)
 	process_priv = rte_eth_devices[priv->port_id].process_private;
 
 	if (!TAILQ_EMPTY(&priv->active_flows)) {
-		err = process_priv->ctrl_ops->reset_flow_rules(priv);
-		if (err) {
-			PMD_DRV_LOG(ERR,
-				"Failed to reset flow rules, internal device err=%d",
-				err);
+		if (gve_get_admin_queue_ok(priv)) {
+			err = process_priv->ctrl_ops->reset_flow_rules(priv);
+			if (err) {
+				PMD_DRV_LOG(ERR,
+					"Failed to reset flow rules, internal device err=%d",
+					err);
+			}
 		}
 
-		/* Free flows even if AQ fails to avoid leaking memory. */
+		/* Free flows even if AQ is down or fails to avoid leaking memory. */
 		while (!TAILQ_EMPTY(&priv->active_flows)) {
 			flow = TAILQ_FIRST(&priv->active_flows);
 			TAILQ_REMOVE(&priv->active_flows, flow, list_handle);
@@ -784,6 +786,7 @@ gve_destroy_flow_rule_locked(struct rte_eth_dev *dev,
 	struct gve_process_private *process_priv = dev->process_private;
 	struct gve_priv *priv = dev->data->dev_private;
 	struct gve_flow *flow;
+	struct gve_flow *iter;
 	bool flow_rule_active;
 	int err;
 
@@ -807,6 +810,24 @@ gve_destroy_flow_rule_locked(struct rte_eth_dev *dev,
 		goto unlock;
 	}
 
+	/*
+	 * Validate that the handle is on the active list before reading from
+	 * it. Applications must still discard handles after
+	 * RTE_ETH_EVENT_RECOVERY_SUCCESS since reused addresses cannot be
+	 * distinguished.
+	 */
+	TAILQ_FOREACH(iter, &priv->active_flows, list_handle) {
+		if (iter == flow)
+			break;
+	}
+	if (iter == NULL) {
+		rte_flow_error_set(error, EINVAL,
+			RTE_FLOW_ERROR_TYPE_HANDLE, NULL,
+			"Failed to destroy flow, flow rule does not exist.");
+		err = -EINVAL;
+		goto unlock;
+	}
+
 	if (flow->rule_id >= priv->max_flow_rules) {
 		PMD_DRV_LOG(ERR,
 			"Cannot destroy flow rule with invalid ID %d.",
diff --git a/drivers/net/gve/gve_rx.c b/drivers/net/gve/gve_rx.c
index 2545f287cd..dff8c7ea11 100644
--- a/drivers/net/gve/gve_rx.c
+++ b/drivers/net/gve/gve_rx.c
@@ -604,6 +604,9 @@ gve_rx_queue_stop(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 		return -EINVAL;
 
 	rxq = dev->data->rx_queues[rx_queue_id];
+	if (rxq == NULL)
+		return 0;
+
 	gve_release_rxq_mbufs(rxq);
 	gve_reset_rxq(rxq);
 
@@ -623,9 +626,12 @@ gve_stop_rx_queues(struct rte_eth_dev *dev)
 	if (!gve_is_gqi(hw))
 		return gve_stop_rx_queues_dqo(dev);
 
-	err = process_priv->ctrl_ops->destroy_rx_queues(hw, dev->data->nb_rx_queues);
-	if (err != 0)
-		PMD_DRV_LOG(WARNING, "failed to destroy rxqs");
+	if (gve_get_admin_queue_ok(hw)) {
+		err = process_priv->ctrl_ops->destroy_rx_queues(hw,
+								dev->data->nb_rx_queues);
+		if (err != 0)
+			PMD_DRV_LOG(WARNING, "failed to destroy rxqs");
+	}
 
 	for (i = 0; i < dev->data->nb_rx_queues; i++)
 		if (gve_rx_queue_stop(dev, i) != 0)
diff --git a/drivers/net/gve/gve_rx_dqo.c b/drivers/net/gve/gve_rx_dqo.c
index 71ebbcebc4..66eaec2cb8 100644
--- a/drivers/net/gve/gve_rx_dqo.c
+++ b/drivers/net/gve/gve_rx_dqo.c
@@ -687,6 +687,9 @@ gve_rx_queue_stop_dqo(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 		return -EINVAL;
 
 	rxq = dev->data->rx_queues[rx_queue_id];
+	if (rxq == NULL)
+		return 0;
+
 	gve_release_rxq_mbufs_dqo(rxq);
 	gve_reset_rx_ring_state_dqo(rxq);
 
@@ -703,9 +706,12 @@ gve_stop_rx_queues_dqo(struct rte_eth_dev *dev)
 	uint16_t i;
 	int err;
 
-	err = process_priv->ctrl_ops->destroy_rx_queues(hw, dev->data->nb_rx_queues);
-	if (err != 0)
-		PMD_DRV_LOG(WARNING, "failed to destroy rxqs");
+	if (gve_get_admin_queue_ok(hw)) {
+		err = process_priv->ctrl_ops->destroy_rx_queues(hw,
+								dev->data->nb_rx_queues);
+		if (err != 0)
+			PMD_DRV_LOG(WARNING, "failed to destroy rxqs");
+	}
 
 	for (i = 0; i < dev->data->nb_rx_queues; i++)
 		if (gve_rx_queue_stop_dqo(dev, i) != 0)
diff --git a/drivers/net/gve/gve_tx.c b/drivers/net/gve/gve_tx.c
index 8ce1560b68..4c6d60b85c 100644
--- a/drivers/net/gve/gve_tx.c
+++ b/drivers/net/gve/gve_tx.c
@@ -820,6 +820,9 @@ gve_tx_queue_stop(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 		return -EINVAL;
 
 	txq = dev->data->tx_queues[tx_queue_id];
+	if (txq == NULL)
+		return 0;
+
 	gve_release_txq_mbufs(txq);
 	gve_reset_txq(txq);
 
@@ -839,9 +842,12 @@ gve_stop_tx_queues(struct rte_eth_dev *dev)
 	if (!gve_is_gqi(hw))
 		return gve_stop_tx_queues_dqo(dev);
 
-	err = process_priv->ctrl_ops->destroy_tx_queues(hw, dev->data->nb_tx_queues);
-	if (err != 0)
-		PMD_DRV_LOG(WARNING, "failed to destroy txqs");
+	if (gve_get_admin_queue_ok(hw)) {
+		err = process_priv->ctrl_ops->destroy_tx_queues(hw,
+								dev->data->nb_tx_queues);
+		if (err != 0)
+			PMD_DRV_LOG(WARNING, "failed to destroy txqs");
+	}
 
 	for (i = 0; i < dev->data->nb_tx_queues; i++)
 		if (gve_tx_queue_stop(dev, i) != 0)
diff --git a/drivers/net/gve/gve_tx_dqo.c b/drivers/net/gve/gve_tx_dqo.c
index 6fbae0bc48..20e1b3b90d 100644
--- a/drivers/net/gve/gve_tx_dqo.c
+++ b/drivers/net/gve/gve_tx_dqo.c
@@ -777,6 +777,9 @@ gve_tx_queue_stop_dqo(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 		return -EINVAL;
 
 	txq = dev->data->tx_queues[tx_queue_id];
+	if (txq == NULL)
+		return 0;
+
 	gve_release_txq_mbufs_dqo(txq);
 	gve_reset_tx_ring_state_dqo(txq);
 
@@ -793,9 +796,12 @@ gve_stop_tx_queues_dqo(struct rte_eth_dev *dev)
 	uint16_t i;
 	int err;
 
-	err = process_priv->ctrl_ops->destroy_tx_queues(hw, dev->data->nb_tx_queues);
-	if (err != 0)
-		PMD_DRV_LOG(WARNING, "failed to destroy txqs");
+	if (gve_get_admin_queue_ok(hw)) {
+		err = process_priv->ctrl_ops->destroy_tx_queues(hw,
+								dev->data->nb_tx_queues);
+		if (err != 0)
+			PMD_DRV_LOG(WARNING, "failed to destroy txqs");
+	}
 
 	for (i = 0; i < dev->data->nb_tx_queues; i++)
 		if (gve_tx_queue_stop_dqo(dev, i) != 0)
-- 
2.98.0.rc2.307.g244b56dba8-goog

