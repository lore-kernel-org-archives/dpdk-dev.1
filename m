Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFED8606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y7NWzKgk
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E9519402F2;
	Thu, 24 Dec 2026 08:14:28 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 37440402CC
 for <dev@dpdk.org>; Thu, 24 Dec 2026 08:14:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096467; x=1829632467;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NHio5A2fHXD6REfWB5wUH735tjm4vwjo9q8CQ1Ub1jY=;
 b=Y7NWzKgkn8hyqPbtwWcf/D+OklUEEG8SqZfDH7zNmB+RDa0yi2YlTh83
 syomquDJR3WPZF5xUxrCbDgAhW/ic76dxSqn0kMm7JFR1dOpmKZfSe6sM
 9gpzt/5IGtb29k4ghYn7SUcyg8/p0upPCd3EiW+bmxyOS9iT0vf8Rd00y
 GRhJdxFeDBaqBiTEOnPfxqVRNO8J3+ftwsS0vQ+N2ecJXk50CGFnYFoJI
 /Hpg1cdYPaguCHW+6iS5MfZ2hvvfQem9yV0n9OMHNf+WFroAPFhy8c3Ak
 IwQ9mLz8e4QAN7s0IOdZFejRB2nbfzEeC3Nu92YnC3VsKSgKYoET8Lt2N g==;
X-CSE-ConnectionGUID: DOmDkNtbSrCqvODWuErpcg==
X-CSE-MsgGUID: AQ7YeABtQ+KU6HLu6U+aSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7236094"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7236094"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:13:34 -0800
X-CSE-ConnectionGUID: OEtA4nS4SMiVMnX1QdtgyQ==
X-CSE-MsgGUID: ysGJRUUURpaBZS8HEVE6Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19244251"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 23:13:32 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	vladimir.medvedkin@intel.com
Subject: [PATCH v4 5/6] net/iavf: support Earliest TxTime First offload
Date: Thu, 24 Dec 2026 12:43:15 +0530
Message-ID: <20261224071316.3715691-6-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224071316.3715691-1-soumyadeep.hore@intel.com>
References: <20261211115807.1047717-7-soumyadeep.hore@intel.com>
 <20261224071316.3715691-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the Earliest TxTime First (ETF) offload, also known as
Tx Packet Pacing (SO_TXTIME), on iavf. It is available on E830 adapters
and is negotiated with the PF through the VIRTCHNL_VF_OFFLOAD_TXTIME
extended capability, requested with VIRTCHNL_OP_GET_VF_CAPS2.

When RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP is requested on a Tx queue, the
driver allocates a timestamp ring alongside the Tx descriptor ring, and
passes its address and the Tx time flag to the PF with
VIRTCHNL_OP_CONFIG_VSI_QUEUES. The PF sizes the timestamp ring from the
Tx ring length plus VIRTCHNL_MAX_TXTIME_FETCH_TX_DESC, as the driver
does. For each packet, the launch time is read from the dynamic mbuf Tx
timestamp field and written to the timestamp ring, and the timestamp ring
doorbell is rung. Extra timestamp descriptors are written on ring
wrap-around to avoid a malicious driver detection event.

The hardware compares the timestamp with the free running PHC time,
at 128 ns resolution over a 19-bit window, of which the half ahead of
the current time is the future. So the launch time is encoded from the
PHC time, not from the nanoseconds within the second, rounded to the
nearest 128 ns step, which keeps the error within 64 ns where truncation
launches up to 127 ns early. Launch times further than 30 ms ahead are
sent at that limit, and timestamp 0, which the hardware treats as not
paced, is used for packets without a launch time or more than 30 ms
late, so they are sent immediately.

The device time is estimated with the TSC from the last PHC read, so no
PF request is needed in the Tx path. While Tx time queues are started,
the estimate is refreshed every second from the alarm, and reads with a
round trip longer than 4 ms are not used as anchor. A missed refresh is
retried after 200 ms, well before the estimate expires after 2 s. The
alarm skips the refresh while an application reads the PHC, as it runs
in the interrupt thread that delivers the reply.

Disabling a Tx time queue with packets still waiting for their launch
time leaves the device Tx time engine stuck. So on port and queue stop,
the driver waits until the latest scheduled launch time has passed,
at most one timestamp window, except during reset recovery.

The PTP timesync dev ops (enable, disable, read Rx timestamp) and
read_clock are also implemented; applications such as testpmd use
read_clock to program the Tx launch times.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/iavf/iavf.h        |  51 ++++++++
 drivers/net/intel/iavf/iavf_ethdev.c | 174 ++++++++++++++++++++++++
 drivers/net/intel/iavf/iavf_rxtx.c   | 189 ++++++++++++++++++++++++++-
 drivers/net/intel/iavf/iavf_rxtx.h   |  29 ++++
 drivers/net/intel/iavf/iavf_vchnl.c  | 108 ++++++++++++++-
 5 files changed, 545 insertions(+), 6 deletions(-)

diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index 0c98ae28e1..9e55ae13b4 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -8,7 +8,9 @@
 #include <sys/queue.h>
 
 #include <ethdev_driver.h>
+#include <rte_cycles.h>
 #include <rte_kvargs.h>
+#include <rte_seqlock.h>
 #include <rte_tm_driver.h>
 
 #include <iavf_prototype.h>
@@ -80,6 +82,14 @@
 
 #define IAVF_ALARM_INTERVAL 50000 /* us */
 #define IAVF_PHC_SYNC_ALARM_INTERVAL_US 200000
+/* Tx time clock anchor refresh period and age beyond which it is unused */
+#define IAVF_TXTIME_CLOCK_REFRESH_US 1000000
+#define IAVF_TXTIME_CLOCK_MAX_AGE_US 2000000
+#define IAVF_TXTIME_CLOCK_RETRY_US IAVF_PHC_SYNC_ALARM_INTERVAL_US
+/* Slower PHC reads are not used as anchor, their middle is too uncertain */
+#define IAVF_TXTIME_CLOCK_MAX_RTT_US 4000
+/* Largest error of the clock estimate, half of the slowest read used */
+#define IAVF_TXTIME_CLOCK_ERROR_NS (IAVF_TXTIME_CLOCK_MAX_RTT_US * 1000ULL / 2)
 
 /* The overhead from MTU to max frame size.
  * Considering QinQ packet, the VLAN tag needs to be counted twice.
@@ -297,6 +307,7 @@ struct iavf_info {
 	bool start_pending;
 
 	uint32_t ptp_caps;
+	uint64_t vf_cap_flags2; /* extended caps negotiated via GET_VF_CAPS2 */
 	rte_spinlock_t phc_time_aq_lock;
 };
 
@@ -381,6 +392,13 @@ enum iavf_tx_func_type {
 #define IAVF_MBUF_CHECK_F_TX_SEGMENT     (1ULL << 2)
 #define IAVF_MBUF_CHECK_F_TX_OFFLOAD     (1ULL << 3)
 
+/* PHC time paired with the TSC at the middle of the PF request reading it */
+struct iavf_txtime_clock {
+	rte_seqlock_t lock;
+	uint64_t phc;
+	uint64_t tsc;
+};
+
 /* Structure to store private data for each VF instance. */
 struct iavf_adapter {
 	struct iavf_hw hw;
@@ -399,6 +417,10 @@ struct iavf_adapter {
 	rte_spinlock_t phc_sync_lock;
 	uint8_t phc_sync_ticks;
 	bool phc_sync_paused;
+	struct iavf_txtime_clock txtime_clk;
+	/* Tx time clock refresh, under phc_sync_lock */
+	bool txtime_clk_active;
+	uint64_t txtime_clk_next; /* TSC of the next refresh */
 	struct iavf_devargs devargs;
 	bool mac_primary_set;
 	bool adminq_polling; /* Interrupt setup fell back to alarm polling. */
@@ -421,6 +443,33 @@ iavf_get_eth_dev(struct iavf_adapter *adapter)
 #define IAVF_DEV_PRIVATE_TO_IAVF_SECURITY_CTX(adapter) \
 	(((struct iavf_adapter *)adapter)->security_ctx)
 
+/* Test an extended VF capability (bit position, e.g. VIRTCHNL_VF_OFFLOAD_TXTIME)
+ * negotiated via VIRTCHNL_OP_GET_VF_CAPS2.
+ */
+#define IAVF_VF_CAP2(vf, bit) (((vf)->vf_cap_flags2 & RTE_BIT64(bit)) != 0)
+
+/* PHC time extrapolated with the TSC from the last PF read, 0 if unknown */
+static inline uint64_t
+iavf_txtime_clock_now(struct iavf_adapter *adapter)
+{
+	uint64_t hz = rte_get_tsc_hz();
+	uint64_t phc, tsc, elapsed;
+	uint32_t sn;
+
+	do {
+		sn = rte_seqlock_read_begin(&adapter->txtime_clk.lock);
+		phc = adapter->txtime_clk.phc;
+		tsc = adapter->txtime_clk.tsc;
+	} while (rte_seqlock_read_retry(&adapter->txtime_clk.lock, sn));
+
+	if (tsc == 0)
+		return 0;
+	elapsed = rte_rdtsc() - tsc;
+	if (elapsed > hz / US_PER_S * IAVF_TXTIME_CLOCK_MAX_AGE_US)
+		return 0;
+	return phc + elapsed * NS_PER_S / hz;
+}
+
 /* IAVF_VSI_TO */
 #define IAVF_VSI_TO_HW(vsi) \
 	(&(((struct iavf_vsi *)vsi)->adapter->hw))
@@ -529,6 +578,7 @@ int iavf_ipsec_crypto_request(struct iavf_adapter *adapter,
 		uint8_t *resp_msg, size_t resp_msg_len);
 extern const struct rte_tm_ops iavf_tm_ops;
 int iavf_get_ptp_cap(struct iavf_adapter *adapter);
+int iavf_get_vf_caps2(struct iavf_adapter *adapter);
 int iavf_get_phc_time(struct ci_rx_queue *rxq);
 int iavf_flow_sub(struct iavf_adapter *adapter,
 		  struct iavf_fsub_conf *filter);
@@ -544,5 +594,6 @@ bool is_iavf_supported(struct rte_eth_dev *dev);
 void iavf_hash_uninit(struct iavf_adapter *ad);
 void iavf_resume_pending_start(struct rte_eth_dev *dev);
 int iavf_phc_get_time(struct iavf_adapter *adapter, uint64_t *time);
+int iavf_txtime_clock_refresh(struct iavf_adapter *adapter);
 
 #endif /* _IAVF_ETHDEV_H_ */
diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf/iavf_ethdev.c
index 10069feae2..0cef296dc3 100644
--- a/drivers/net/intel/iavf/iavf_ethdev.c
+++ b/drivers/net/intel/iavf/iavf_ethdev.c
@@ -169,6 +169,12 @@ static uint64_t iavf_get_restore_flags(struct rte_eth_dev *dev,
 				       enum rte_eth_dev_operation op);
 static int iavf_post_reset_reconfig(struct rte_eth_dev *dev);
 static int iavf_timesync_read_time(struct rte_eth_dev *dev, struct timespec *timestamp);
+static int iavf_read_clock(struct rte_eth_dev *dev, uint64_t *clock);
+static int iavf_timesync_enable(struct rte_eth_dev *dev);
+static int iavf_timesync_disable(struct rte_eth_dev *dev);
+static int iavf_timesync_read_rx_timestamp(struct rte_eth_dev *dev,
+					   struct timespec *timestamp,
+					   uint32_t flags);
 
 static const struct rte_pci_id pci_id_iavf_map[] = {
 	{ RTE_PCI_DEVICE(IAVF_INTEL_VENDOR_ID, IAVF_DEV_ID_ADAPTIVE_VF) },
@@ -270,6 +276,10 @@ static const struct eth_dev_ops iavf_eth_dev_ops = {
 	.tm_ops_get                 = iavf_tm_ops_get,
 	.get_restore_flags          = iavf_get_restore_flags,
 	.timesync_read_time         = iavf_timesync_read_time,
+	.read_clock                 = iavf_read_clock,
+	.timesync_enable            = iavf_timesync_enable,
+	.timesync_disable           = iavf_timesync_disable,
+	.timesync_read_rx_timestamp = iavf_timesync_read_rx_timestamp,
 };
 
 static int
@@ -1027,6 +1037,47 @@ iavf_start_queues(struct rte_eth_dev *dev)
 	return -1;
 }
 
+static bool
+iavf_txtime_queues_used(struct rte_eth_dev *dev)
+{
+	uint16_t i;
+
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		struct ci_tx_queue *txq = dev->data->tx_queues[i];
+
+		if (txq != NULL && txq->iavf_tsq != NULL)
+			return true;
+	}
+	return false;
+}
+
+static void
+iavf_txtime_clock_start(struct rte_eth_dev *dev)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
+	bool active = (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_CAP_PTP) &&
+		(vf->ptp_caps & VIRTCHNL_1588_PTP_CAP_READ_PHC) &&
+		iavf_txtime_queues_used(dev);
+
+	rte_spinlock_lock(&adapter->phc_sync_lock);
+	adapter->txtime_clk_active = active;
+	adapter->txtime_clk_next = 0;
+	rte_spinlock_unlock(&adapter->phc_sync_lock);
+}
+
+static void
+iavf_txtime_clock_stop(struct rte_eth_dev *dev)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
+
+	rte_spinlock_lock(&adapter->phc_sync_lock);
+	adapter->txtime_clk_active = false;
+	rte_spinlock_unlock(&adapter->phc_sync_lock);
+}
+
 static int
 iavf_dev_start(struct rte_eth_dev *dev)
 {
@@ -1116,6 +1167,7 @@ iavf_dev_start(struct rte_eth_dev *dev)
 	}
 
 	iavf_phc_sync_alarm_start(dev);
+	iavf_txtime_clock_start(dev);
 	adapter->stopped = 0;
 
 	/* An explicit start supersedes any pending deferred start */
@@ -1155,13 +1207,17 @@ iavf_dev_stop(struct rte_eth_dev *dev)
 		rte_intr_disable(intr_handle);
 
 	iavf_phc_sync_alarm_stop(dev);
+	iavf_txtime_clock_stop(dev);
 
 	/* Disable the interrupt for Rx */
 	rte_intr_efd_disable(intr_handle);
 	/* Rx interrupt vector mapping free */
 	rte_intr_vec_list_free(intr_handle);
 
+	iavf_txtime_drain(dev, 0, dev->data->nb_tx_queues);
+
 	iavf_stop_queues(dev);
+
 	rte_free(vf->qv_map);
 	vf->qv_map = NULL;
 
@@ -1225,6 +1281,7 @@ iavf_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 		 CI_TX_VEC_OFFLOAD_PATH_OFFLOADS | CI_TX_VEC_CTX_OFFLOAD_PATH_OFFLOADS) &
 		~(RTE_ETH_TX_OFFLOAD_OUTER_UDP_CKSUM |
 		  RTE_ETH_TX_OFFLOAD_QINQ_INSERT |
+		  RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP |
 		  RTE_ETH_TX_OFFLOAD_SECURITY);
 
 	/* X710 does not support outer udp checksum */
@@ -1238,6 +1295,9 @@ iavf_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	    vf->ptp_caps & VIRTCHNL_1588_PTP_CAP_RX_TSTAMP)
 		dev_info->rx_offload_capa |= RTE_ETH_RX_OFFLOAD_TIMESTAMP;
 
+	if (IAVF_VF_CAP2(vf, VIRTCHNL_VF_OFFLOAD_TXTIME))
+		dev_info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP;
+
 	if (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_VLAN_V2 &&
 			vf->vlan_v2_caps.offloads.insertion_support.inner &&
 			vf->vlan_v2_caps.offloads.insertion_support.outer)
@@ -2726,6 +2786,13 @@ iavf_init_vf(struct rte_eth_dev *dev)
 		PMD_INIT_LOG(ERR, "iavf_get_vf_config failed");
 		goto err_alloc;
 	}
+
+	/* Negotiate extended capabilities (e.g. TXTIME) if the PF supports it. */
+	vf->vf_cap_flags2 = 0;
+	if (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_CAPS2) {
+		if (iavf_get_vf_caps2(adapter) != 0)
+			PMD_INIT_LOG(WARNING, "failed to get VF extended capabilities");
+	}
 	/* Allocate memort for RSS info */
 	if (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_RSS_PF) {
 		vf->rss_key = rte_zmalloc("rss_key",
@@ -2921,6 +2988,25 @@ iavf_phc_sync_tick(struct rte_eth_dev *dev)
 	rte_spinlock_unlock(&adapter->phc_sync_lock);
 }
 
+/* Keep the Tx time clock estimate fresh while Tx time queues are started */
+static void
+iavf_txtime_clock_tick(struct rte_eth_dev *dev)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
+	uint64_t now = rte_rdtsc();
+	uint64_t wait_us;
+
+	rte_spinlock_lock(&adapter->phc_sync_lock);
+	if (adapter->txtime_clk_active && now >= adapter->txtime_clk_next) {
+		/* retry a missed read well before the estimate expires */
+		wait_us = iavf_txtime_clock_refresh(adapter) == 0 ?
+			IAVF_TXTIME_CLOCK_REFRESH_US : IAVF_TXTIME_CLOCK_RETRY_US;
+		adapter->txtime_clk_next = now + rte_get_tsc_hz() / US_PER_S * wait_us;
+	}
+	rte_spinlock_unlock(&adapter->phc_sync_lock);
+}
+
 void
 iavf_dev_alarm_handler(void *param)
 {
@@ -2948,6 +3034,7 @@ iavf_dev_alarm_handler(void *param)
 	}
 
 	iavf_phc_sync_tick(dev);
+	iavf_txtime_clock_tick(dev);
 
 	rte_eal_alarm_set(IAVF_ALARM_INTERVAL,
 			  iavf_dev_alarm_handler, dev);
@@ -3084,6 +3171,7 @@ iavf_dev_init(struct rte_eth_dev *eth_dev)
 	adapter->tpid = RTE_ETHER_TYPE_VLAN; /* VLAN TPID set to 0x8100 by default */
 	rte_spinlock_init(&adapter->phc_sync_lock);
 	rte_spinlock_init(&vf->watchdog_lock);
+	rte_seqlock_init(&adapter->txtime_clk.lock);
 
 	if (!rte_atomic_load_explicit(&vf->in_reset_recovery, rte_memory_order_relaxed) &&
 	    iavf_dev_event_handler_init())
@@ -3799,6 +3887,92 @@ iavf_timesync_read_time(struct rte_eth_dev *dev, struct timespec *timestamp)
 	return 0;
 }
 
+static int
+iavf_read_clock(struct rte_eth_dev *dev, uint64_t *clock)
+{
+	struct timespec ts;
+	int ret;
+
+	ret = iavf_timesync_read_time(dev, &ts);
+	if (ret)
+		return ret;
+
+	*clock = (uint64_t)ts.tv_sec * NSEC_PER_SEC + ts.tv_nsec;
+
+	return 0;
+}
+
+static int
+iavf_timesync_enable(struct rte_eth_dev *dev)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
+
+	if (adapter->closed)
+		return -EIO;
+
+	if (!(vf->vf_res->vf_cap_flags & VIRTCHNL_VF_CAP_PTP) ||
+	    !(vf->ptp_caps & VIRTCHNL_1588_PTP_CAP_RX_TSTAMP))
+		return -ENOTSUP;
+
+	/* Rx timestamping is driven by the RTE_ETH_RX_OFFLOAD_TIMESTAMP offload
+	 * programmed at queue setup; there is nothing else to enable on the VF.
+	 */
+	if (dev->data->dev_started &&
+	    !(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_TIMESTAMP)) {
+		PMD_DRV_LOG(ERR, "Rx timestamp offload not configured");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int
+iavf_timesync_disable(struct rte_eth_dev *dev)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
+
+	if (adapter->closed)
+		return -EIO;
+
+	/* Nothing VF-specific to tear down; disabling the Rx timestamp offload
+	 * is handled through the normal queue reconfiguration path.
+	 */
+	return 0;
+}
+
+static int
+iavf_timesync_read_rx_timestamp(struct rte_eth_dev *dev,
+				struct timespec *timestamp, uint32_t flags)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
+	struct ci_rx_queue *rxq;
+
+	if (adapter->closed)
+		return -EIO;
+
+	if (!(vf->vf_res->vf_cap_flags & VIRTCHNL_VF_CAP_PTP) ||
+	    !(vf->ptp_caps & VIRTCHNL_1588_PTP_CAP_RX_TSTAMP))
+		return -ENOTSUP;
+
+	/* The 'flags' argument carries the Rx queue index to read from. */
+	if (flags >= dev->data->nb_rx_queues)
+		return -EINVAL;
+
+	rxq = dev->data->rx_queues[flags];
+	if (rxq == NULL)
+		return -EINVAL;
+
+	/* Last Rx timestamp of the queue, or the PHC time of the last resync */
+	*timestamp = rte_ns_to_timespec(rxq->phc_time);
+
+	return 0;
+}
+
 RTE_PMD_REGISTER_PCI(net_iavf, rte_iavf_pmd);
 RTE_PMD_REGISTER_PCI_TABLE(net_iavf, pci_id_iavf_map);
 RTE_PMD_REGISTER_KMOD_DEP(net_iavf, "* igb_uio | vfio-pci");
diff --git a/drivers/net/intel/iavf/iavf_rxtx.c b/drivers/net/intel/iavf/iavf_rxtx.c
index 8c84991b86..73fff7db82 100644
--- a/drivers/net/intel/iavf/iavf_rxtx.c
+++ b/drivers/net/intel/iavf/iavf_rxtx.c
@@ -16,6 +16,7 @@
 #include <rte_string_fns.h>
 #include <rte_memzone.h>
 #include <rte_mbuf.h>
+#include <rte_mbuf_dyn.h>
 #include <rte_malloc.h>
 #include <rte_ether.h>
 #include <ethdev_driver.h>
@@ -26,6 +27,7 @@
 #include <rte_net.h>
 #include <rte_vect.h>
 #include <rte_bitops.h>
+#include <rte_cycles.h>
 #include <rte_vxlan.h>
 #include <rte_gtp.h>
 #include <rte_geneve.h>
@@ -743,6 +745,7 @@ iavf_dev_tx_queue_setup(struct rte_eth_dev *dev,
 	uint32_t ring_size;
 	uint16_t tx_rs_thresh, tx_free_thresh;
 	uint64_t offloads;
+	int err;
 
 	PMD_INIT_FUNC_TRACE();
 
@@ -751,6 +754,12 @@ iavf_dev_tx_queue_setup(struct rte_eth_dev *dev,
 
 	offloads = tx_conf->offloads | dev->data->dev_conf.txmode.offloads;
 
+	if ((offloads & RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP) &&
+	    !IAVF_VF_CAP2(vf, VIRTCHNL_VF_OFFLOAD_TXTIME)) {
+		PMD_INIT_LOG(ERR, "Tx Time offload is not supported by the PF");
+		return -ENOTSUP;
+	}
+
 	if (nb_desc % IAVF_ALIGN_RING_DESC != 0 ||
 	    nb_desc > IAVF_MAX_RING_DESC ||
 	    nb_desc < IAVF_MIN_RING_DESC) {
@@ -864,6 +873,51 @@ iavf_dev_tx_queue_setup(struct rte_eth_dev *dev,
 	dev->data->tx_queues[queue_idx] = txq;
 	txq->qtx_tail = hw->hw_addr + IAVF_QTX_TAIL1(queue_idx);
 
+	/* Earliest TxTime First (SO_TXTIME) offload: allocate a timestamp ring
+	 * alongside the Tx descriptor ring. HW reads the per-packet transmit
+	 * time from this ring to schedule the packet.
+	 */
+	if (offloads & RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP) {
+		struct iavf_txtime *tsq;
+		const struct rte_memzone *ts_mz;
+		uint32_t ts_ring_size;
+
+		tsq = rte_zmalloc_socket("iavf txtime queue", sizeof(*tsq),
+					 RTE_CACHE_LINE_SIZE, socket_id);
+		if (!tsq) {
+			PMD_INIT_LOG(ERR, "Failed to allocate memory for Tx time queue");
+			err = -ENOMEM;
+			goto txtime_err;
+		}
+		txq->iavf_tsq = tsq;
+
+		if (rte_mbuf_dyn_tx_timestamp_register(&tsq->ts_offset,
+						       &tsq->ts_flag)) {
+			PMD_INIT_LOG(ERR, "Cannot register Tx mbuf field/flag for timestamp");
+			err = -EINVAL;
+			goto txtime_err;
+		}
+
+		/* The PF sizes the VF timestamp ring the same way from ring_len. */
+		tsq->nb_ts_desc = nb_desc + VIRTCHNL_MAX_TXTIME_FETCH_TX_DESC;
+		ts_ring_size = sizeof(struct iavf_ts_desc) * tsq->nb_ts_desc;
+		ts_ring_size = RTE_ALIGN(ts_ring_size, IAVF_DMA_MEM_ALIGN);
+		ts_mz = rte_eth_dma_zone_reserve(dev, "iavf_tstamp_ring", queue_idx,
+						 ts_ring_size, IAVF_RING_BASE_ALIGN,
+						 socket_id);
+		if (!ts_mz) {
+			PMD_INIT_LOG(ERR, "Failed to reserve DMA memory for Tx timestamp ring");
+			err = -ENOMEM;
+			goto txtime_err;
+		}
+		tsq->ts_mz = ts_mz;
+		tsq->ts_ring = ts_mz->addr;
+		tsq->ts_tail = 0;
+
+		/* Tx time queues are rung through the timestamp ring doorbell */
+		tsq->tail = hw->hw_addr + IAVF_GLQTX_TXTIME_DBELL_LSB(queue_idx);
+	}
+
 	if (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_QOS &&
 	    vf->tm_conf.committed) {
 		int tc;
@@ -881,6 +935,11 @@ iavf_dev_tx_queue_setup(struct rte_eth_dev *dev,
 	}
 
 	return 0;
+
+txtime_err:
+	iavf_dev_tx_queue_release(dev, queue_idx);
+	dev->data->tx_queues[queue_idx] = NULL;
+	return err;
 }
 
 int
@@ -956,6 +1015,16 @@ iavf_dev_tx_queue_start(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 
 	txq = dev->data->tx_queues[tx_queue_id];
 
+	/* Start a Tx time queue from an empty timestamp ring.
+	 * The doorbell is not reset: a VF write of 0 here is a Tx MDD.
+	 */
+	if (txq->iavf_tsq != NULL) {
+		memset((void *)(uintptr_t)txq->iavf_tsq->ts_ring, 0,
+		       txq->iavf_tsq->nb_ts_desc * sizeof(struct iavf_ts_desc));
+		txq->iavf_tsq->ts_tail = 0;
+		txq->iavf_tsq->last_launch = 0;
+	}
+
 	/* Init the RX tail register. */
 	IAVF_PCI_REG_WRITE(txq->qtx_tail, 0);
 	IAVF_WRITE_FLUSH(hw);
@@ -1009,6 +1078,46 @@ iavf_dev_rx_queue_stop(struct rte_eth_dev *dev, uint16_t rx_queue_id)
 	return 0;
 }
 
+/*
+ * Wait for the packets scheduled on the Tx time queues [first, first + nb)
+ * to be sent, as disabling a queue with packets still waiting for their
+ * launch time leaves the device Tx time engine stuck.
+ */
+void
+iavf_txtime_drain(struct rte_eth_dev *dev, uint16_t first, uint16_t nb)
+{
+	struct iavf_adapter *adapter =
+		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
+	uint64_t last = 0, now, wait_ns;
+	uint16_t i;
+
+	/* the queues are gone with the VF reset, the adminq is down */
+	if (rte_atomic_load_explicit(&vf->in_reset_recovery, rte_memory_order_relaxed))
+		return;
+
+	for (i = first; i < first + nb && i < dev->data->nb_tx_queues; i++) {
+		struct ci_tx_queue *txq = dev->data->tx_queues[i];
+
+		if (txq == NULL || txq->iavf_tsq == NULL)
+			continue;
+		last = RTE_MAX(last, txq->iavf_tsq->last_launch);
+		txq->iavf_tsq->last_launch = 0;
+	}
+	if (last == 0)
+		return;
+
+	now = iavf_txtime_clock_now(adapter);
+	if (now == 0)
+		wait_ns = IAVF_TXTIME_WINDOW_NS;
+	else if (last + IAVF_TXTIME_CLOCK_ERROR_NS > now)
+		wait_ns = RTE_MIN(last + IAVF_TXTIME_CLOCK_ERROR_NS - now,
+				  IAVF_TXTIME_WINDOW_NS);
+	else
+		return;
+	rte_delay_us_sleep(wait_ns / (NS_PER_S / US_PER_S) + 1);
+}
+
 int
 iavf_dev_tx_queue_stop(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 {
@@ -1023,6 +1132,8 @@ iavf_dev_tx_queue_stop(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 	if (tx_queue_id >= dev->data->nb_tx_queues)
 		return -EINVAL;
 
+	iavf_txtime_drain(dev, tx_queue_id, 1);
+
 	if (!vf->lv_enabled)
 		err = iavf_switch_queue(adapter, tx_queue_id, false, false);
 	else
@@ -1068,6 +1179,11 @@ iavf_dev_tx_queue_release(struct rte_eth_dev *dev, uint16_t qid)
 	ci_txq_release_all_mbufs(q, q->use_ctx);
 	rte_free(q->sw_ring);
 	rte_free(q->rs_last_id);
+	if (q->iavf_tsq) {
+		rte_memzone_free(q->iavf_tsq->ts_mz);
+		rte_free(q->iavf_tsq);
+		q->iavf_tsq = NULL;
+	}
 	rte_memzone_free(q->mz);
 	rte_free(q);
 }
@@ -2591,6 +2707,65 @@ iavf_get_context_desc(uint64_t ol_flags, const struct rte_mbuf *mbuf,
 	return 1; /* One context descriptor needed */
 }
 
+/* Tx Time (SO_TXTIME / ETF) timestamp-queue callbacks for ci_xmit_pkts */
+static uint16_t
+iavf_get_ts_tail(struct ci_tx_queue *txq)
+{
+	return txq->iavf_tsq->ts_tail;
+}
+
+static uint16_t
+iavf_write_ts_desc(struct ci_tx_queue *txq, struct rte_mbuf *tx_pkt,
+		   uint16_t tx_id, uint16_t ts_id)
+{
+	struct iavf_txtime *tsq = txq->iavf_tsq;
+	uint64_t txtime = *RTE_MBUF_DYNFIELD(tx_pkt, tsq->ts_offset, uint64_t *);
+	const uint32_t desc_tx_id = (tx_id == 0) ? txq->nb_tx_desc : tx_id;
+	const bool clock_known = tsq->now != 0;
+	const bool too_late = clock_known && txtime + IAVF_TXTIME_HORIZON_NS < tsq->now;
+	const bool beyond_horizon = clock_known && txtime > tsq->now + IAVF_TXTIME_HORIZON_NS;
+	uint32_t tstamp = 0;
+	rte_le32_t ts_desc;
+
+	/* Timestamp 0 means not paced: send unscheduled and long late packets now */
+	if ((tx_pkt->ol_flags & tsq->ts_flag) && !too_late) {
+		/* Further ahead the timestamp would read as expired */
+		if (beyond_horizon)
+			txtime = tsq->now + IAVF_TXTIME_HORIZON_NS;
+		tsq->last_launch = RTE_MAX(tsq->last_launch, txtime);
+		/* The hardware compares against the free running PHC, not ns in second */
+		tstamp = (uint32_t)((txtime + IAVF_TXTIME_ROUND_NS) >>
+				    IAVF_TXTIME_RESOLUTION_128NS);
+		tstamp &= IAVF_TXTIME_STAMP_M >> IAVF_TXTIME_STAMP_S;
+		if (tstamp == 0)
+			tstamp = 1;
+	}
+	ts_desc = rte_cpu_to_le_32((desc_tx_id & IAVF_TXTIME_TX_DESC_IDX_M) |
+			((tstamp << IAVF_TXTIME_STAMP_S) & IAVF_TXTIME_STAMP_M));
+
+	tsq->ts_ring[ts_id].tx_desc_idx_tstamp = ts_desc;
+	ts_id++;
+
+	/* To prevent an MDD, when wrapping the timestamp ring create additional
+	 * TS descriptors equal to the number of fetch TS descriptors. HW merges
+	 * TS descriptors with the same timestamp value into a single descriptor.
+	 */
+	if (ts_id == tsq->nb_ts_desc) {
+		uint16_t fetch = tsq->nb_ts_desc - txq->nb_tx_desc;
+		ts_id = 0;
+		for (; ts_id < fetch; ts_id++)
+			tsq->ts_ring[ts_id].tx_desc_idx_tstamp = ts_desc;
+	}
+	return ts_id;
+}
+
+static void
+iavf_write_ts_tail(struct ci_tx_queue *txq, uint16_t ts_id)
+{
+	IAVF_PCI_REG_WRITE(txq->iavf_tsq->tail, ts_id);
+	txq->iavf_tsq->ts_tail = ts_id;
+}
+
 /* TX function */
 uint16_t
 iavf_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
@@ -2605,7 +2780,19 @@ iavf_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 		.calc_segment_len = iavf_calc_ipsec_segment_len,
 	};
 
-	/* IAVF does not support timestamp queues, so pass NULL for ts_fns */
+	/* If Tx Time offload is enabled, drive the timestamp ring doorbell. */
+	if (txq->iavf_tsq != NULL) {
+		const struct ci_timestamp_queue_fns ts_fns = {
+			.get_ts_tail = iavf_get_ts_tail,
+			.write_ts_desc = iavf_write_ts_desc,
+			.write_ts_tail = iavf_write_ts_tail,
+		};
+
+		txq->iavf_tsq->now = iavf_txtime_clock_now(txq->iavf_vsi->adapter);
+		return ci_xmit_pkts(txq, tx_pkts, nb_pkts, vlan_pos, vlan_pos,
+				    iavf_get_context_desc, &ipsec_ops, &ts_fns);
+	}
+
 	return ci_xmit_pkts(txq, tx_pkts, nb_pkts, vlan_pos, vlan_pos,
 			    iavf_get_context_desc, &ipsec_ops, NULL);
 }
diff --git a/drivers/net/intel/iavf/iavf_rxtx.h b/drivers/net/intel/iavf/iavf_rxtx.h
index 812d7e23ee..63f571bf4f 100644
--- a/drivers/net/intel/iavf/iavf_rxtx.h
+++ b/drivers/net/intel/iavf/iavf_rxtx.h
@@ -21,6 +21,33 @@
 /* Base address of the HW descriptor ring should be 128B aligned. */
 #define IAVF_RING_BASE_ALIGN      128
 
+/* Tx Time (Earliest TxTime First / SO_TXTIME) offload definitions */
+#define IAVF_TXTIME_TX_DESC_IDX_M	RTE_GENMASK32(12, 0)
+#define IAVF_TXTIME_STAMP_S		13
+#define IAVF_TXTIME_STAMP_M		RTE_GENMASK32(31, 13)
+/* Tx time ring timestamp resolution is 128ns */
+#define IAVF_TXTIME_RESOLUTION_128NS	7
+#define IAVF_TXTIME_ROUND_NS		(1 << (IAVF_TXTIME_RESOLUTION_128NS - 1))
+/* Furthest launch time accepted, inside the ~33.5 ms future half of the window */
+#define IAVF_TXTIME_HORIZON_NS		30000000ULL
+/* Full timestamp window, the longest a packet can wait for its launch time */
+#define IAVF_TXTIME_WINDOW_NS		\
+	((uint64_t)((IAVF_TXTIME_STAMP_M >> IAVF_TXTIME_STAMP_S) + 1) << \
+	 IAVF_TXTIME_RESOLUTION_128NS)
+
+/* Structure associated with a Tx Time based queue */
+struct iavf_txtime {
+	volatile struct iavf_ts_desc *ts_ring; /* Tx time ring virtual address */
+	volatile uint8_t *tail; /* timestamp ring doorbell register address */
+	uint16_t nb_ts_desc; /* number of Tx Time descriptors */
+	uint16_t ts_tail; /* current value of tail register */
+	int ts_offset; /* dynamic mbuf Tx timestamp field offset */
+	uint64_t ts_flag; /* dynamic mbuf Tx timestamp flag */
+	uint64_t now; /* estimated PHC time at the start of a Tx burst, 0 if unknown */
+	uint64_t last_launch; /* latest launch time scheduled, 0 if none */
+	const struct rte_memzone *ts_mz;
+};
+
 /* used for Rx Bulk Allocate */
 #define IAVF_RX_MAX_BURST         CI_RX_MAX_BURST
 
@@ -51,6 +78,7 @@
 		RTE_ETH_TX_OFFLOAD_MULTI_SEGS |		\
 		RTE_ETH_TX_OFFLOAD_MBUF_FAST_FREE |	\
 		RTE_ETH_TX_OFFLOAD_SECURITY |		\
+		RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP |	\
 		RTE_ETH_TX_OFFLOAD_OUTER_UDP_CKSUM)
 
 /* basic scalar path */
@@ -470,6 +498,7 @@ int iavf_dev_tx_queue_setup(struct rte_eth_dev *dev,
 			   const struct rte_eth_txconf *tx_conf);
 int iavf_dev_tx_queue_start(struct rte_eth_dev *dev, uint16_t tx_queue_id);
 int iavf_dev_tx_queue_stop(struct rte_eth_dev *dev, uint16_t tx_queue_id);
+void iavf_txtime_drain(struct rte_eth_dev *dev, uint16_t first, uint16_t nb);
 int iavf_dev_tx_done_cleanup(void *txq, uint32_t free_cnt);
 void iavf_dev_tx_queue_release(struct rte_eth_dev *dev, uint16_t qid);
 void iavf_stop_queues(struct rte_eth_dev *dev);
diff --git a/drivers/net/intel/iavf/iavf_vchnl.c b/drivers/net/intel/iavf/iavf_vchnl.c
index 64ca93c20b..363aadd186 100644
--- a/drivers/net/intel/iavf/iavf_vchnl.c
+++ b/drivers/net/intel/iavf/iavf_vchnl.c
@@ -856,6 +856,7 @@ iavf_get_vf_resource(struct iavf_adapter *adapter)
 		VIRTCHNL_VF_LARGE_NUM_QPAIRS |
 		VIRTCHNL_VF_OFFLOAD_QOS |
 		VIRTCHNL_VF_OFFLOAD_INLINE_IPSEC_CRYPTO |
+		VIRTCHNL_VF_CAPS2 |
 		VIRTCHNL_VF_CAP_PTP;
 
 	args.in_args = (uint8_t *)&caps;
@@ -1489,6 +1490,15 @@ iavf_configure_queue_pair(struct iavf_adapter *adapter,
 	if (q_idx < adapter->dev_data->nb_tx_queues) {
 		vc_qp->txq.ring_len = txq[q_idx]->nb_tx_desc;
 		vc_qp->txq.dma_ring_addr = txq[q_idx]->tx_ring_dma;
+
+		/* Tx Time (SO_TXTIME / ETF) offload: pass the timestamp ring
+		 * address and request the PF to enable TXTIME on this queue.
+		 */
+		if (txq[q_idx]->iavf_tsq != NULL) {
+			vc_qp->txq.flags |= VIRTCHNL_TXQ_FLAG_TXTIME_ENABLED;
+			vc_qp->txq.dma_txtime_addr =
+				txq[q_idx]->iavf_tsq->ts_mz->iova;
+		}
 	}
 
 	/* is this rxq active? */
@@ -2569,34 +2579,122 @@ iavf_get_ptp_cap(struct iavf_adapter *adapter)
 }
 
 int
-iavf_phc_get_time(struct iavf_adapter *adapter, uint64_t *time)
+iavf_get_vf_caps2(struct iavf_adapter *adapter)
 {
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
+	uint8_t msg_buf[IAVF_AQ_BUF_SZ] = {0};
+	/* u32 storage keeps the request aligned, it ends in a flexible array */
+	uint32_t req_buf[1 + RTE_DIV_ROUND_UP(VIRTCHNL_VF_CAPS_MAX, 32)] = {0};
+	struct virtchnl_vf_caps2 *req = (struct virtchnl_vf_caps2 *)req_buf;
+	struct virtchnl_vf_caps2 *resp;
+	struct iavf_cmd_info args;
+	uint32_t i;
+	int err;
+
+	/* Request the already-granted base caps plus the extended TXTIME bit. */
+	req->flags_len = RTE_DIM(req_buf) - 1;
+	req->vf_cap_flags[0] = vf->vf_res->vf_cap_flags;
+	req->vf_cap_flags[VIRTCHNL_VF_OFFLOAD_TXTIME / 32] |=
+		RTE_BIT32(VIRTCHNL_VF_OFFLOAD_TXTIME % 32);
+
+	args.ops = VIRTCHNL_OP_GET_VF_CAPS2;
+	args.in_args = (uint8_t *)req_buf;
+	args.in_args_size = sizeof(req_buf);
+	args.out_buffer = msg_buf;
+	args.out_size = IAVF_AQ_BUF_SZ;
+
+	err = iavf_execute_vf_cmd_safe(adapter, &args);
+	if (err) {
+		PMD_DRV_LOG(ERR,
+			    "Failed to execute command of VIRTCHNL_OP_GET_VF_CAPS2");
+		return err;
+	}
+
+	/* The PF replies with the bitmap of enabled extended capabilities. */
+	resp = (struct virtchnl_vf_caps2 *)args.out_buffer;
+	vf->vf_cap_flags2 = 0;
+	for (i = 0; i < resp->flags_len &&
+		    i < sizeof(vf->vf_cap_flags2) / sizeof(resp->vf_cap_flags[0]); i++)
+		vf->vf_cap_flags2 |= (uint64_t)resp->vf_cap_flags[i] << (32 * i);
+
+	return 0;
+}
+
+/* Read the PHC, with phc_time_aq_lock held; *anchored tells if the Tx time
+ * clock estimate was updated.
+ */
+static int
+iavf_phc_read_locked(struct iavf_adapter *adapter, uint64_t *time, bool *anchored)
+{
 	uint8_t msg_buf[IAVF_AQ_BUF_SZ] = {0};
 	struct virtchnl_phc_time phc_time;
 	struct iavf_cmd_info args;
-	int err = 0;
+	uint64_t tsc_start, rtt;
+	int err;
 
+	*anchored = false;
 	args.ops = VIRTCHNL_OP_1588_PTP_GET_TIME;
 	args.in_args = (uint8_t *)&phc_time;
 	args.in_args_size = sizeof(phc_time);
 	args.out_buffer = msg_buf;
 	args.out_size = IAVF_AQ_BUF_SZ;
 
-	rte_spinlock_lock(&vf->phc_time_aq_lock);
+	tsc_start = rte_rdtsc();
 	err = iavf_execute_vf_cmd_safe(adapter, &args);
 	if (err) {
 		PMD_DRV_LOG(ERR,
 			    "Failed to execute command of VIRTCHNL_OP_1588_PTP_GET_TIME");
-		goto out;
+		return err;
 	}
 	*time = ((struct virtchnl_phc_time *)args.out_buffer)->time;
 
-out:
+	/* anchor the Tx time clock estimate to the middle of a fast request */
+	rtt = rte_rdtsc() - tsc_start;
+	if (rtt <= rte_get_tsc_hz() / US_PER_S * IAVF_TXTIME_CLOCK_MAX_RTT_US) {
+		rte_seqlock_write_lock(&adapter->txtime_clk.lock);
+		adapter->txtime_clk.phc = *time;
+		adapter->txtime_clk.tsc = tsc_start + rtt / 2;
+		rte_seqlock_write_unlock(&adapter->txtime_clk.lock);
+		*anchored = true;
+	}
+	return 0;
+}
+
+int
+iavf_phc_get_time(struct iavf_adapter *adapter, uint64_t *time)
+{
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
+	bool anchored;
+	int err;
+
+	rte_spinlock_lock(&vf->phc_time_aq_lock);
+	err = iavf_phc_read_locked(adapter, time, &anchored);
 	rte_spinlock_unlock(&vf->phc_time_aq_lock);
 	return err;
 }
 
+/*
+ * Refresh the Tx time clock estimate from the interrupt thread. It must not
+ * wait for an application PHC read, whose reply this thread delivers.
+ * Returns 0 if the estimate was updated.
+ */
+int
+iavf_txtime_clock_refresh(struct iavf_adapter *adapter)
+{
+	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(adapter);
+	bool anchored;
+	uint64_t phc;
+	int err;
+
+	if (!rte_spinlock_trylock(&vf->phc_time_aq_lock))
+		return -EBUSY;
+	err = iavf_phc_read_locked(adapter, &phc, &anchored);
+	rte_spinlock_unlock(&vf->phc_time_aq_lock);
+	if (err != 0)
+		return err;
+	return anchored ? 0 : -EAGAIN;
+}
+
 int
 iavf_get_phc_time(struct ci_rx_queue *rxq)
 {
-- 
2.43.0

