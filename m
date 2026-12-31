Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56C7606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=i4qp2Ful
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4FA8840262;
	Thu, 31 Dec 2026 03:40:46 +0100 (CET)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022118.outbound.protection.outlook.com [40.107.75.118])
 by mails.dpdk.org (Postfix) with ESMTPS id DC04740260
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:40:44 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I9yexsVspbeaKalVCb5mjSeilF5Ag++Ouey7LPwKuwDJWN8QG727TULyazcHnq5+D34fjZlHKGwNoq8OSm7l6aTvv9BJzt/Mm9XEbce6Y6xzYuoCm4+fhNM3+fbYvfvDPi3qa0x7u/g1I3CU7/zhRKp0xtdkGEUouum1ZF8xXYaPhV8Zf0y6ZQ0I1PfjxB/7HbgYqdvYWCmTkc6DUqfVlxUhsI388Dm9rXyuBeTfhLfVDieu7n5YpLY+PkGHcUiyqt7JP54f6/KYb3mJz54jaRfXv01PjbfavNmjaLMV9L7tO8y9b6o0Ya3jYk3bHVPPQukNWYSPce+lqGHVQhiDTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L+TiJT/A7Zfyg4+GiB5/YyzoF0VG1cicPwTDCrlhXfY=;
 b=heWpoowkb3ZA2Et/pdY8YZoDOXusLVioYY3qAzkn4gOlim3uTyfsCuEzHe7H6BKxkVAk/Jt4B9zLT4vQHDzsnw6ri4LAu8AG+vjDdsbZ38ndNFXVOrzN8nPIcP1uLTUbG/5q2IVzUv0HJ+trk2IpooANxVOrslrgK9G0fmc1926Ip6WKs8W1LAeXnXAXxBNib/7QS+fcmamF3yvil2dq04omKz1iqQlURDgj9geulqsaKzoQZSJ62xhyuboD0sVXQa+6S6d/kxRFGYJx2hayakbzIUBxNeuv/9V47H1+h4H+V+PGcAyeKUb+fJ4oMfnWp3Gta46GNSoTTfBfsBRHCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L+TiJT/A7Zfyg4+GiB5/YyzoF0VG1cicPwTDCrlhXfY=;
 b=i4qp2Fulcs92gr0ONe39lc0UvLF00S4M/s/BBHZorEMDIRnxuPruYg/NG7euQc/AJeNHcSe/n2We6baObDr6n0U+RWRsUs8zeYMiz5kz2yBP5X3hx2fM8DVr0Jp4RAltYP47olKStjYCig9iBzUTfB5ppTJTWP8cxeJwl4tng4XKOIpNmW6/unbOrTkcIFRVmyZGTFb6n6NL/hRZkOrYEYjV6LWaGL7YG5S2skZpGBFT68nqmXaxs4iyDgdQafDF/WAMLR2gzYKU+BF7FEoHWgxmsqKrfrrdrH0HORa5mNAQM0ChCgwm4Oc9FKeZwZHs+7qD+TUGupKLo0m17fpRrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by KUXPR06MB8293.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:40:39 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:40:38 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 08/15] net/jmnd2: support Rx and Tx queues
Date: Thu, 31 Dec 2026 10:39:09 +0800
Message-ID: <20261231023917.245044-9-jayden.tian@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR03CA0110.apcprd03.prod.outlook.com
 (2603:1096:4:182::6) To TY0PR06MB5305.apcprd06.prod.outlook.com
 (2603:1096:400:210::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|KUXPR06MB8293:EE_
X-MS-PublicTrafficType: Email
client-request-id: b63976f2-ebe2-45a4-8a51-5c8b63996329
request-id: e2e74a86-4b4a-4061-8809-08df66e77431
X-MS-Office365-Filtering-Correlation-Id: e2e74a86-4b4a-4061-8809-08df66e77431
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|1800799024|366016|23010399003|261223233116899003|22082099003|18002099003|55112099003|38350700014|10067099003|260925021911599003|260925022911599003|260925021311599003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261022113327099003|261022075727099003|261021135927099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 2ihMoB/XZ1/DCtRG7ZhvhY9amWy0obWVXrhbaXnxqxvtReiatilOtpflcIPIIHi5vUPAAZlwQVr+FkeQUvspWZGVtYckWhdhl3lqQCJzOt9PAPjemedN3dbGbw8cSXqDUILjEcxaB7Ux5iF6PZyFNAWMhNVyXas4CS38cqtfZfteIZe1CewgIG9UmgsctIc5Z391VeO0wD00eCzBavlzKr98qy4Xo5h78gsLQ/jaHYoRQWdFUE7hI+yjsPOMbFgqs7hGb9euPCez7tjLS0GrJLzy4eab/tnko3KkZg3aEIeXNv5B4e43DKXFHG5+ybQTOAuWG9s3313UeRQ8XIRHNxeJ7kXaVEDqrdzzmMDmPFTQkCvQOrCKJJk671qCru+PniDUEH1CrBaFV1l1vKV/+o2HQ1Od5A9w64p4ai2uUZw3QAHmsjUZa9VEAoQgMdw55a0imdXT1UNCHrIn1BVoF68Hr0rD3+DnBWYscPzy7RO5JfyGjGkaVEZAssUzZ6ttCeeWOKoXLdyNhxUfVgkejOA4oby6F9KIDt/Z6AYeuMq7IDBU4lmeof1MnyRSY5oxRgOBectKmIIcpozmDbeWs5ucJdugzj45U+H978oivUarGXAUZmjxLTGUsU9KiAshXsJJOXe0NbHMlUJUOvTrbYIwUIYhd1MsuDfy0A9VQa00umASEiDTGgVugCgE4hM3HehHSDV8yRxfj132CsP11bZ7+ijSdTMz6R6StS+X8z8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(52116014)(1800799024)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(55112099003)(38350700014)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022113327099003)(261022075727099003)(261021135927099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dwkdy2x934Nl7Ga0RTyEuYGYbA0Vb6msefajZ3p06Go0YyXTGCc7x6ilzOH+?=
 =?us-ascii?Q?dxjtNx550WfJKeF5oz1SOcWxSNELq1tQ6ctfX5wXG3tAdvUchhPcXav8Zmlv?=
 =?us-ascii?Q?U2vfiIARDfJoW4TZx0/5D37K7lfDhAfRELNe4XMw+ekxGLXifici2Sysoto1?=
 =?us-ascii?Q?Css8AWDv63Kg/waMVQWKPIF47bW+zpF0N/VhcU5DvKs9uRjoPWczGo889EpX?=
 =?us-ascii?Q?+7QgUIHxrB/733SM6tHiX+ny46nxk3wG0ErTiYt+mALQRUussbk7HbDGVFTT?=
 =?us-ascii?Q?0T7KSsEo5owrhcYWi+rC6yzHF3I/0MzwKOrkHhHLblUQrOvLlscZlP5FssOE?=
 =?us-ascii?Q?AQcB6RmHmxgta54BtKcbRK86ZsO7FN0bZvoZOaoNW650YiedyzF6EGB/XTQ6?=
 =?us-ascii?Q?mtosqXpfLqnyzgMeC283ij7f3CCvJT17DEHdaUVxvmH0y/O2civi6b7uNgZe?=
 =?us-ascii?Q?WxASQ2aliORPslL7io9q9fHYEX+4TjDp/yxJXBGvBWtPERfr4T61EmwKtiIg?=
 =?us-ascii?Q?1BC9L0shmk39r1hrJs0RZoCUs+ljWRQB7y6Y8h9CcmV42hSod5spaiqA0LJy?=
 =?us-ascii?Q?4NEtZbNPDEJEhJSiVVM7xmlVrZ+ONLCKeyB9odW4Sfc8J/4Ad192L23g7VWV?=
 =?us-ascii?Q?BtaRGpiKc5JePd9Ti+vgaZpo+C3pmes06ZLucUtaGx56jy6fGNghEIbRdw0L?=
 =?us-ascii?Q?eif87Yvmnb9F1erwu47lWzm/mJZLwo764qYJ+hZbHPfosA/t79Oeb2Loh8rp?=
 =?us-ascii?Q?J/TYK1Jlnmn3W0rBUssbuTZMv1HPDRmkvTtEZuMoF1ca0hSFyehqMgIcSBP9?=
 =?us-ascii?Q?Bghp+Haq69a4H4EwlSsd8fZ4/hCFQSBM6B9a/4WcTjT96v6bTtLs8vmSlAN0?=
 =?us-ascii?Q?KOq7bdWDpvSQWztPbCwYQc/FDP8aJOQQIqO2D7QOIk+Id1CKLZwLtCV2lX6n?=
 =?us-ascii?Q?ghfBy9GIM3Omll36eBotDvSP9i8ZpI8E3QDCZhLsiMbh+ifc7UM/LQ9ZccXy?=
 =?us-ascii?Q?/iUvMHVzAhkVdIeF4kXnGH51e664FYHg6MKSG+W/3bR1Q7ATeoeU9WP4OXNS?=
 =?us-ascii?Q?ywuU3BTiYqlChz47FQWnuLZi+b8ZN0znD/n+dEvO1LNOJA9lfMizARPf+tAI?=
 =?us-ascii?Q?EqwApAMrlQ0vMDEw4/DqxSUEnvTlSl4KDJ6W52iSiGCwEP5ge5wzBe6RQmg8?=
 =?us-ascii?Q?hq9UC3esYJHKIOu7c9HHVV8HXwcxnwnD/qJbQ1mO0RDaNXZJWnJSLn9pHdV/?=
 =?us-ascii?Q?BIOQUyLj20fQUoIbj1bP6zWgqk4tfbsd3XdtaEhtDeTUTXPwTEIdNGfAhe1k?=
 =?us-ascii?Q?NVjFJoMDCuYBCOWJvG0wedYNOrBPgoAd6yCJr3l1l6IJYwGYE+CVnSIB/TBu?=
 =?us-ascii?Q?WZlGME2mGQ4lkXnfZA8EJEsZgimNF2qqLZ7h125RXZgGaRiFQyXGpkT/nay9?=
 =?us-ascii?Q?FwHPAxjhM82cswduYb2KvkY/wV1supOwPPbwHe7/xkDf4lg3jEZXFYD9s7LI?=
 =?us-ascii?Q?kHs543hqB8Oo8/lMS9wR/zDU2x1T/ddg5Luo+h8xeAMCh21JCy574NYcaQsh?=
 =?us-ascii?Q?QOO3HPmKrtUdFqKm1Bog8r9xKlHtd23BxKH2GnRL62+9cGm7c56T0U8lVIDR?=
 =?us-ascii?Q?QC5GnkOLAUdPiLWtgnx15S69X0SOA7Wze+i1kZz/T0UpdKxJd4ZMjfeYUyGe?=
 =?us-ascii?Q?9p0u4p5tP0weCqEUt+GFv9piPcNEDYgiFyg8qbViB9Npu+4wq2Cs/UwHF0rf?=
 =?us-ascii?Q?wcqMZw+fhMLkryQkWwzdKVnkU6Z3U6U=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2e74a86-4b4a-4061-8809-08df66e77431
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:40:38.7314 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FLi4Go9AlU+CcBahC2queNcdNr+jwwTY2V6bkWSHfFuTixrtLr2BwMS3OojvBcN3QFmmd3IRfSCWIcMIfHvmy4YUGmklFtmDOwJhStTKhAM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB8293
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Each Rx or Tx queue is a descriptor ring and a completion ring.
Rx queue N and Tx queue N use the hardware queue indexes 2N and 2N + 1.
The rings are registered to the firmware when the queue is set up.

Starting an Rx queue fills its ring with mbufs and rings the
doorbell. Stopping a queue disables and resets it in the firmware,
then releases the mbufs it still owns.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   1 +
 doc/guides/nics/jmnd2.rst          |   9 +
 drivers/net/jmnd2/jmnd2.h          | 149 +++++
 drivers/net/jmnd2/jmnd2_ethdev.c   |  15 +
 drivers/net/jmnd2/jmnd2_hwrm.c     |  21 +
 drivers/net/jmnd2/jmnd2_hwrm.h     |   1 +
 drivers/net/jmnd2/jmnd2_logs.h     |   5 +
 drivers/net/jmnd2/jmnd2_rxtx.c     | 904 +++++++++++++++++++++++++++++
 drivers/net/jmnd2/jmnd2_rxtx.h     | 121 ++++
 drivers/net/jmnd2/meson.build      |   1 +
 10 files changed, 1227 insertions(+)
 create mode 100644 drivers/net/jmnd2/jmnd2_rxtx.c
 create mode 100644 drivers/net/jmnd2/jmnd2_rxtx.h

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index 93b5e0fcfb..6f51ed86e6 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -5,6 +5,7 @@
 ;
 [Features]
 Speed capabilities   = Y
+Queue start/stop     = Y
 Linux                = Y
 ARMv8                = Y
 x86-64               = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index adfe7f5c08..6c7b1ce283 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -59,6 +59,8 @@ Features
 
 Features of the JMND2 PMD are:
 
+- Multiple Tx and Rx queues
+- Queue start/stop
 - Speed capabilities
 
 
@@ -71,6 +73,13 @@ Limitations
   The PF and VF must be bound to ``vfio-pci``, ``igb_uio`` or ``uio_pci_generic``,
   see :ref:`linux_gsg_binding_kernel`.
 
+- Rx and Tx queues:
+
+  - Runtime queue setup is not supported.
+    Queues can only be configured while the port is stopped.
+  - The requested number of descriptors is clamped to the firmware limit
+    and rounded up to a power of two.
+
 - MAC addresses:
 
   - ``max_mac_addrs`` is 8 on a VF.
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index e259e88ce7..1b2a0985e1 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -58,6 +58,102 @@
 #define JMND2_FEATURE_OK 1
 #define JMND2_DEV_OK 2
 
+union jnet_doorbell {
+	uint32_t doorbell;
+	struct {
+		uint32_t index : 16;
+		uint32_t vqn : 11;
+		uint32_t debug_trace : 1;
+		uint32_t type : 4;
+	} field;
+};
+
+struct jnet_stats {
+	uint64_t packets;
+	uint64_t bytes;
+	uint64_t errors;
+	uint64_t multicast;
+	uint64_t broadcast;
+	uint64_t size_bins[8];
+	uint64_t events;
+	uint64_t err_events;
+	uint64_t err_event_type;
+	uint64_t drop_counter_stats;
+	uint64_t max_drop_counter_stats;
+	uint64_t cq_wrap_stats;
+};
+
+struct jnet_tx {
+	uint8_t tx_deferred_start;
+	uint16_t queue_id; /**< DPDK queue index. */
+	uint16_t port_id; /**< Device port identifier. */
+	uint16_t next_buf_id;
+	uint16_t tx_free_thresh;
+	uint64_t offloads;
+	/* Statistics */
+	struct jnet_stats stats;
+	const struct rte_memzone *mz; /**< mem zone to populate TX ring. */
+	const struct rte_memzone *mz_cq;
+	rte_iova_t txq_ring_mem_iova;
+	rte_iova_t cq_ring_mem_iova;
+	void *txq_ring_addr;
+	void *cq_ring_addr;
+};
+
+struct jnet_rx {
+	struct rte_mempool *mpool; /**< mempool for mbuf allocation */
+	uint8_t rx_deferred_start;
+	uint8_t rx_offset_padding;
+	uint16_t queue_id; /**< DPDK queue index. */
+	uint16_t port_id; /**< Device port identifier. */
+	uint16_t next_buf_id;
+	uint16_t rx_free_thresh;
+	struct rte_mbuf			fake_mbuf;
+	/* reserve num for eq, installed buffer des equal to que_nentries subtract evt_rsv*/
+	uint16_t evt_rsv;
+	/* Statistics */
+	struct jnet_stats stats;
+	const struct rte_memzone *mz; /**< mem zone to populate RX ring. */
+	const struct rte_memzone *mz_cq;
+	rte_iova_t rxq_ring_mem_iova;
+	rte_iova_t cq_ring_mem_iova;
+	void *rxq_ring_addr;
+	void *cq_ring_addr;
+};
+
+struct que_desc_extra {
+	void *cookie;
+};
+
+struct jmnd2_priv;
+
+#define JMND2_CQ_WRAP_CNT 1
+struct __rte_cache_aligned jnet_queue {
+	uint8_t swq_started;/*0: stopped, 1: started*/
+	uint8_t last_evt_seq;
+	uint16_t queue_index;
+	uint16_t que_nentries;
+	uint16_t cq_cons_idx;
+	uint16_t cq_nentries;
+	uint16_t que_free_cnt;
+	uint16_t que_avail_idx;
+	uint16_t que_ring_size;
+	uint16_t cq_wrap_cnt;
+	uint32_t que_ring_mem_size;
+	uint32_t cq_ring_mem_size;
+	uint32_t mbuf_addr_offset;
+	uint16_t cq_doorbell_idx;
+	uint16_t cq_cons_buf_idx;
+	union {
+		struct jnet_rx rxq;
+		struct jnet_tx txq;
+	};
+	rte_iova_t que_ring_mem;
+	uint32_t *doorbell_addr;
+	struct jmnd2_priv *hw;
+	alignas(RTE_CACHE_LINE_SIZE) struct que_desc_extra que_descx[];
+};
+
 struct jmnd2_cmd_transport_mem {
 	void *cmd_in_mem;
 	void *cmd_out_mem;
@@ -121,4 +217,57 @@ struct jmnd2_priv {
 #define JMND2_PF(vport)		(!((vport)->attr_flag & JMND2_VPORT_VF))
 #define JMND2_VF(vport)		((vport)->attr_flag & JMND2_VPORT_VF)
 
+enum { JNET_RQ = 0, JNET_TQ = 1 };
+
+static inline int
+jnet_get_queue_type(uint16_t vq_idx)
+{
+	if (vq_idx % 2 == 0)
+		return JNET_RQ;
+	else
+		return JNET_TQ;
+}
+
+static inline struct jnet_queue *
+jmnd2_get_jnet_queue(const struct rte_eth_dev *dev, uint16_t queue_idx)
+{
+	if (queue_idx % 2 == 0)
+		return dev->data->rx_queues[queue_idx / 2];
+	else
+		return dev->data->tx_queues[queue_idx / 2];
+}
+
+#define JNET_QUEUE_MAX_NAME_SZ 64
+#define JNET_SQ_BD_SZ 16
+#define JNET_SCQ_BD_SZ 16
+#define JNET_RQ_BD_SZ 16
+#define JNET_RCQ_BD_SZ 32
+#define JNET_EQ_SIZE 8 /* must be even */
+#define JNET_HW_BD_BASESIZE 16
+#define JNET_QUEUE_ADDR_ALIGN 4096
+
+#define JMND2_MBUF_ADDR(mbuf_addr, jq)   \
+	((uint64_t)(*(uintptr_t *)((uintptr_t)(mbuf_addr) + (jq)->mbuf_addr_offset)))
+
+#define jnet_rxq_to_que(rxq_p) container_of(rxq_p, struct jnet_queue, rxq)
+
+#define JMND_TX_DIR 0
+#define JMND_RX_DIR 1
+#define JMND_DOORBELL_RQ 0
+#define JMND_DOORBELL_SQ 1
+#define JMND_DOORBELL_RX_CQ 2
+#define JMND_DOORBELL_TX_CQ 3
+
+static inline void
+jnet_doorbell_rq(struct jnet_queue *jq)
+{
+	union jnet_doorbell db = {0};
+
+	db.field.type = JMND_DOORBELL_RQ;
+	db.field.index = jq->que_avail_idx;
+	db.field.vqn = jq->queue_index;
+
+	rte_write32(db.doorbell, jq->doorbell_addr);
+}
+
 #endif
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index ac8b20afe6..fb635b7efb 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -26,6 +26,7 @@
 #include <rte_dev.h>
 
 #include "jmnd2.h"
+#include "jmnd2_rxtx.h"
 #include "jmnd2_logs.h"
 #include "jmnd2_common_core.h"
 #include "jmnd2_features.h"
@@ -228,6 +229,12 @@ jmnd2_dev_close(struct rte_eth_dev *dev)
 	if (ret != 0)
 		JMND2_DRV_LOG(ERR, "jmnd2 unbind templates fail");
 
+	for (int i = 0; i < dev->data->nb_rx_queues; i++)
+		jmnd2_free_one_queue(dev, i * 2);
+
+	for (int i = 0; i < dev->data->nb_tx_queues; i++)
+		jmnd2_free_one_queue(dev, i * 2 + 1);
+
 	if (dev->data->mac_addrs) {
 		rte_free(dev->data->mac_addrs);
 		dev->data->mac_addrs = NULL;
@@ -500,6 +507,14 @@ jmnd2_default_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *mac_a
 static const struct eth_dev_ops jmnd2_eth_ops = {
 	.dev_close = jmnd2_dev_close,
 	.dev_infos_get = jmnd2_infos_get,
+	.rx_queue_start = jmnd2_rx_queue_start,
+	.rx_queue_stop = jmnd2_rx_queue_stop,
+	.tx_queue_start = jmnd2_tx_queue_start,
+	.tx_queue_stop = jmnd2_tx_queue_stop,
+	.rx_queue_setup = jmnd2_rx_queue_setup,
+	.rx_queue_release = jmnd2_rx_queue_release,
+	.tx_queue_setup = jmnd2_tx_queue_setup,
+	.tx_queue_release = jmnd2_tx_queue_release,
 };
 
 static void
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.c b/drivers/net/jmnd2/jmnd2_hwrm.c
index 5ca67ef6f1..2037bd50d7 100644
--- a/drivers/net/jmnd2/jmnd2_hwrm.c
+++ b/drivers/net/jmnd2/jmnd2_hwrm.c
@@ -34,6 +34,27 @@ jmnd2_hwrm_get_dev_sfi(struct rte_eth_dev *dev, uint16_t command_op, uint32_t va
 	return ret;
 }
 
+int
+jmnd2_hwrm_queue_enable(struct jmnd2_priv *hw, uint16_t qid, uint16_t enable)
+{
+	int ret;
+	uint64_t cmd_in[RTE_ALIGN_CEIL(sizeof(struct jmnd_cmd_input_header) +
+				       sizeof(struct jmnd_cmd_qid_set_info),
+				       sizeof(uint64_t)) / sizeof(uint64_t)] = {0};
+	uint64_t cmd_out[RTE_ALIGN_CEIL(sizeof(struct jmnd_cmd_output_header) +
+					sizeof(struct jmnd_cmd_io_queue_result),
+					sizeof(uint64_t)) / sizeof(uint64_t)] = {0};
+
+	/* Use per-call buffers to avoid clobbering shared cmd_mem from the LSC thread. */
+	ret = jmnd2_cmd_fw_queue_enable(hw->pub_data->cmd_channel, cmd_in,
+				       cmd_out, hw->dev_attr.vnic_id, qid,
+				       enable);
+	if (ret)
+		JMND2_INIT_LOG(ERR, "Queue %s operation failed: port=%u qid=%u (error=%d)",
+			       (enable == 0) ? "disable" : "enable", hw->dev_port, qid, ret);
+	return ret;
+}
+
 int
 jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type)
 {
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.h b/drivers/net/jmnd2/jmnd2_hwrm.h
index 1fef571021..534c9e195b 100644
--- a/drivers/net/jmnd2/jmnd2_hwrm.h
+++ b/drivers/net/jmnd2/jmnd2_hwrm.h
@@ -11,6 +11,7 @@
 
 int jmnd2_hwrm_get_dev_sfi(struct rte_eth_dev *dev, uint16_t command_op, uint32_t value,
 			   uint16_t *sfi);
+int jmnd2_hwrm_queue_enable(struct jmnd2_priv *hw, uint16_t qid, uint16_t enable);
 int jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type);
 
 int jmnd2_hwrm_set_cacheline_size(struct jmnd2_priv *hw, uint16_t size);
diff --git a/drivers/net/jmnd2/jmnd2_logs.h b/drivers/net/jmnd2/jmnd2_logs.h
index 30d75481f4..0ab5a8ba33 100644
--- a/drivers/net/jmnd2/jmnd2_logs.h
+++ b/drivers/net/jmnd2/jmnd2_logs.h
@@ -18,7 +18,12 @@ extern int jmnd2_logtype_driver;
 #define JMND2_INIT_LOG_RAW(level, ...) \
 	RTE_LOG_LINE(level, JMND2_INIT, __VA_ARGS__)
 
+#define JMND2_INIT_FUNC_TRACE() JMND2_INIT_LOG(DEBUG, ">>")
+
 #define JMND2_DRV_LOG(level, ...) \
 	RTE_LOG_LINE_PREFIX(level, JMND2_DRIVER, "%s(): ", __func__, __VA_ARGS__)
 
+#define JMND2_TX_LOG(level, ...) \
+	RTE_LOG_DP_LINE_PREFIX(level, JMND2_DRIVER, "%s() tx: ", __func__, __VA_ARGS__)
+
 #endif /* _JMND2_LOGS_H_ */
diff --git a/drivers/net/jmnd2/jmnd2_rxtx.c b/drivers/net/jmnd2/jmnd2_rxtx.c
new file mode 100644
index 0000000000..09ccc5f16b
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_rxtx.c
@@ -0,0 +1,904 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ *
+ * Small portions derived from code Copyright(c) 2014-2018 Netronome Systems, Inc.
+ * and Copyright(c) 2010-2015 Intel Corporation.
+ */
+#include <inttypes.h>
+#include <stdlib.h>
+
+#include <ethdev_driver.h>
+#include <rte_eal.h>
+#include <rte_errno.h>
+#include <rte_malloc.h>
+#include <rte_net.h>
+#include <rte_string_fns.h>
+
+#include "jmnd2_rxtx.h"
+#include "jmnd2_common_chl.h"
+#include "jmnd2_hwrm.h"
+
+void
+jmnd2_init_jq_ring(struct rte_eth_dev *dev, uint16_t queue_idx)
+{
+	int queue_type = jnet_get_queue_type(queue_idx);
+	struct jnet_queue *jq = jmnd2_get_jnet_queue(dev, queue_idx);
+	struct jnet_rx *rxq = NULL;
+	struct jnet_tx *txq = NULL;
+
+	if (!jq) {
+		JMND2_INIT_LOG(ERR, "port[%u] has no queue[%u], need alloct first.",
+			       dev->data->port_id, queue_idx);
+		return;
+	}
+
+	if (queue_type == JNET_RQ) {
+		rxq = &jq->rxq;
+		rxq->next_buf_id = 0;
+		jq->que_free_cnt = jq->que_nentries - rxq->evt_rsv;
+		memset(rxq->mz->addr, 0, rxq->mz->len);
+		memset(rxq->mz_cq->addr, 0, rxq->mz_cq->len);
+	} else {
+		txq = &jq->txq;
+		txq->next_buf_id = 0;
+		jq->que_free_cnt = jq->que_nentries - SQ_RSV_CNT;
+		memset(txq->mz->addr, 0, txq->mz->len);
+		memset(txq->mz_cq->addr, 0, txq->mz_cq->len);
+	}
+
+	jq->last_evt_seq = 0;
+	jq->cq_wrap_cnt = JMND2_CQ_WRAP_CNT;
+	jq->cq_cons_idx = 0;
+	jq->que_avail_idx = 0;
+	jq->cq_doorbell_idx = 0;
+	jq->cq_cons_buf_idx = 0;
+	memset(jq->que_descx, 0, sizeof(struct que_desc_extra) * jq->que_nentries);
+}
+
+/*
+ * queue_index: index of queues, even value means rx, odd value means tx;
+ *
+ * return: 0 -> success
+ *         non-0 -> failed
+ */
+static int
+jmnd2_alloc_jq_ring(struct rte_eth_dev *dev, uint16_t queue_index)
+{
+	char mz_nm[JNET_QUEUE_MAX_NAME_SZ];
+	char mz_cq_nm[JNET_QUEUE_MAX_NAME_SZ];
+	const struct rte_memzone *mz = NULL;
+	const struct rte_memzone *mz_cq = NULL;
+
+	struct jnet_rx *rxq = NULL;
+	struct jnet_tx *txq = NULL;
+	struct jnet_queue *jq = jmnd2_get_jnet_queue(dev, queue_index);
+	int queue_type = jnet_get_queue_type(queue_index);
+	int numa_node = dev->device->numa_node;
+
+	snprintf(mz_nm, sizeof(mz_nm), "port%d_q%d", dev->data->port_id, queue_index);
+	snprintf(mz_cq_nm, sizeof(mz_cq_nm), "port%d_cq%d", dev->data->port_id, queue_index);
+
+	JMND2_INIT_LOG(DEBUG, "%s queue mem size: 0x%x,cq mem size: 0x%x",
+		       mz_nm, jq->que_ring_mem_size, jq->cq_ring_mem_size);
+
+	mz = rte_memzone_reserve_aligned(mz_nm, jq->que_ring_mem_size, numa_node,
+					 RTE_MEMZONE_IOVA_CONTIG, JNET_QUEUE_ADDR_ALIGN);
+	if (mz == NULL) {
+		JMND2_INIT_LOG(ERR, "fail to alloc mz_nm:%s! mem size:0x%x.",
+			       mz_nm, jq->que_ring_mem_size);
+		return -ENOMEM;
+	}
+	mz_cq = rte_memzone_reserve_aligned(mz_cq_nm, jq->cq_ring_mem_size, numa_node,
+					    RTE_MEMZONE_IOVA_CONTIG, JNET_QUEUE_ADDR_ALIGN);
+	if (mz_cq == NULL) {
+		rte_memzone_free(mz);
+		JMND2_INIT_LOG(ERR, "fail to alloc mz_cq_nm:%s! mem size:0x%x.",
+			       mz_cq_nm, jq->cq_ring_mem_size);
+		return -ENOMEM;
+	}
+
+	JMND2_INIT_LOG(DEBUG, "%s q addr %p,iova: 0x%" PRIx64, mz_nm, mz->addr, mz->iova);
+	JMND2_INIT_LOG(DEBUG, "%s cq addr %p,iova: 0x%" PRIx64, mz_cq_nm, mz_cq->addr, mz_cq->iova);
+
+	if (queue_type == JNET_RQ) {
+		rxq = &jq->rxq;
+		rxq->rxq_ring_addr = mz->addr;
+		rxq->rxq_ring_mem_iova = mz->iova;
+		rxq->cq_ring_addr = mz_cq->addr;
+		rxq->cq_ring_mem_iova = mz_cq->iova;
+		rxq->port_id = dev->data->port_id;
+		rxq->mz = mz;
+		rxq->mz_cq = mz_cq;
+		rxq->queue_id = queue_index / 2;
+		rxq->evt_rsv = JNET_EQ_SIZE;
+	} else {
+		txq = &jq->txq;
+		txq->txq_ring_addr = mz->addr;
+		txq->txq_ring_mem_iova = mz->iova;
+		txq->cq_ring_addr = mz_cq->addr;
+		txq->cq_ring_mem_iova = mz_cq->iova;
+		txq->port_id = dev->data->port_id;
+		txq->mz = mz;
+		txq->mz_cq = mz_cq;
+		txq->queue_id = queue_index / 2;
+	}
+
+	jmnd2_init_jq_ring(dev, queue_index);
+	return 0;
+}
+
+/*
+ * queue_id: index of (tx or rx) queues;
+ * queue_nentries: number of 16B entries;
+ * queue_type: tx or rx;
+ *
+ * return: 0 -> alloc success
+ *         non-0 -> alloc failed
+ */
+int
+jmnd2_alloc_one_queue(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t queue_nentries,
+		      int queue_type, int socket_id)
+{
+	char jq_name[JNET_QUEUE_MAX_NAME_SZ];
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jnet_queue *jq = NULL;
+	int ret = 0;
+	uint32_t size = 0;
+	uint16_t rsv_entries, que_nentries;
+	uint32_t q_idx;
+
+	if (queue_nentries > hw->max_queue_size) {
+		JMND2_INIT_LOG(ERR, "err queue_nentries exceeds the HW capability! (%u>%u).",
+			       queue_nentries, hw->max_queue_size);
+		queue_nentries = hw->max_queue_size;
+	}
+
+	if (!rte_is_power_of_2(queue_nentries))
+		queue_nentries = rte_align32pow2(queue_nentries);
+
+	que_nentries = queue_nentries <= JMND2_MAX_QSIZE ? queue_nentries : JMND2_MAX_QSIZE;
+
+	if (queue_type == JNET_RQ) {
+		rsv_entries = JMND2_RX_DESCS_PER_LOOP_VEC;
+		q_idx = 2 * queue_id;
+	} else {
+		rsv_entries = 0;
+		q_idx = 2 * queue_id + 1;
+	}
+
+	snprintf(jq_name, sizeof(jq_name), "port%d_q%d", dev->data->port_id, q_idx);
+	size = RTE_ALIGN_CEIL(sizeof(struct jnet_queue) + (que_nentries + rsv_entries) *
+								  sizeof(struct que_desc_extra),
+			      RTE_CACHE_LINE_SIZE);
+	jq = rte_zmalloc_socket(jq_name, size, RTE_CACHE_LINE_SIZE, socket_id);
+	if (jq == NULL) {
+		JMND2_INIT_LOG(ERR, "%s alloc jq failed!! need mem size:0x%x.", jq_name, size);
+		return -ENOMEM;
+	}
+	jq->que_nentries = que_nentries;
+	jq->hw = hw;
+	jq->queue_index = q_idx;
+	jq->cq_wrap_cnt = JMND2_CQ_WRAP_CNT;
+	jq->que_avail_idx = 0;
+	if (rte_eal_iova_mode() == RTE_IOVA_VA)
+		jq->mbuf_addr_offset = offsetof(struct rte_mbuf, buf_addr);
+	else
+		jq->mbuf_addr_offset = offsetof(struct rte_mbuf, buf_iova);
+	jq->doorbell_addr = (uint32_t *)hw->cfg.p_net_cfg_space;
+	jq->swq_started = 0;
+
+	/* HW device's default rq/sq and rcq/tcq ring entry base size are both 16B and
+	 * HW device allowed max rcq/tcq nentries is 32K. Due to 64B rx cqe supporting,
+	 * rcq ring size should be 4*rq ring size (max rq/sq ring size is 8K * 16B).
+	 */
+
+	if (queue_type == JNET_RQ) {
+		jq->que_ring_mem_size = jq->que_nentries * JNET_RQ_BD_SZ;
+		/* PMD: rcq nentries should be 2*rq nentries for 64B rx cqe supporting. */
+		jq->cq_nentries = jq->que_nentries * 2;
+		jq->cq_ring_mem_size = (jq->cq_nentries + rsv_entries) * JNET_RCQ_BD_SZ;
+		dev->data->rx_queues[queue_id] = jq;
+	} else {
+		/* HW device's default sq and scq ring entry base size are both 16B. */
+		jq->que_nentries = queue_nentries;
+		jq->que_ring_mem_size = jq->que_nentries * JNET_SQ_BD_SZ;
+		/* Due to the need to support CQE padding, the TX CQE will */
+		/* be 4 times the size of the SQE. */
+		jq->cq_nentries = jq->que_nentries * SQ_CQE_MULT;
+		jq->cq_ring_mem_size = jq->cq_nentries * JNET_SCQ_BD_SZ;
+		dev->data->tx_queues[queue_id] = jq;
+	}
+
+	ret = jmnd2_alloc_jq_ring(dev, q_idx);
+	if (ret)
+		goto free_jq;
+
+	ret = jmnd2_hw_queues_manage(dev, JMND_OPC_CREATE_QUEUE, q_idx, 1);
+	if (ret)
+		goto free_jq;
+
+	JMND2_INIT_LOG(DEBUG,
+		       "setup queue: %s on socket %d, queue_size =%u, queue type=%u done.",
+		       jq_name, socket_id, queue_nentries, queue_type);
+	return 0;
+
+free_jq:
+	jmnd2_free_one_queue(dev, q_idx);
+	JMND2_INIT_LOG(ERR,
+		"setup queue: %s on socket %d, queue_size =%u, queue type=%u failed.(ret=%d).",
+		jq_name, socket_id, queue_nentries, queue_type, ret);
+	return ret;
+}
+
+void
+jmnd2_free_one_queue(struct rte_eth_dev *dev, uint16_t queue_idx)
+{
+	struct jnet_queue *jq = jmnd2_get_jnet_queue(dev, queue_idx);
+	int queue_type = jnet_get_queue_type(queue_idx);
+
+	if (jq == NULL)
+		return;
+
+	/* free jq ring mem*/
+	if (queue_type == JNET_RQ) {
+		rte_memzone_free(jq->rxq.mz);
+		rte_memzone_free(jq->rxq.mz_cq);
+		dev->data->rx_queues[queue_idx / 2] = NULL;
+	} else {
+		rte_memzone_free(jq->txq.mz);
+		rte_memzone_free(jq->txq.mz_cq);
+		dev->data->tx_queues[queue_idx / 2] = NULL;
+	}
+
+	/* free jq mem */
+	rte_free(jq);
+}
+
+int
+jmnd2_reset_queues(struct rte_eth_dev *dev, uint16_t que_start, uint16_t nb_queues)
+{
+	uint16_t q_idx, max_free_cnt;
+	int queue_type;
+	struct jnet_queue *jq = NULL;
+
+	for (q_idx = que_start; q_idx < (que_start + nb_queues); q_idx++) {
+		jq = jmnd2_get_jnet_queue(dev, q_idx);
+		queue_type = jnet_get_queue_type(q_idx);
+
+		if (queue_type == JNET_TQ) {
+			jmnd2_xmit_cleanup(jq, jq->que_nentries - jq->que_free_cnt);
+			max_free_cnt = jq->que_nentries - SQ_RSV_CNT;
+		} else {
+			jmnd2_rx_queue_mbufs_release(jq);
+			max_free_cnt = jq->que_nentries - jq->rxq.evt_rsv;
+		}
+
+		if (jq->que_free_cnt != max_free_cnt)
+			JMND2_DRV_LOG(WARNING,
+				"port%u que%u reset, free_cnt:%u not equal to max_free_cnt:%u",
+				dev->data->port_id, q_idx, jq->que_free_cnt, max_free_cnt);
+
+		jmnd2_init_jq_ring(dev, jq->queue_index);
+	}
+
+	return 0;
+}
+
+static void
+fill_io_q_contex(struct rte_eth_dev *eth_dev, struct jnet_queue *jq,
+				 struct jmnd_cmd_io_q_context *ctx)
+{
+	int queue_type = jnet_get_queue_type(jq->queue_index);
+	const struct rte_memzone *mz = NULL;
+	const struct rte_memzone *mz_cq = NULL;
+
+	if (queue_type == JNET_RQ) {
+		mz = jq->rxq.mz;
+		mz_cq = jq->rxq.mz_cq;
+		ctx->queue_size = jq->que_nentries;
+		ctx->cq_size = jq->cq_nentries * 2;
+		if (eth_dev->data->dev_conf.intr_conf.rxq)
+			ctx->queue_vec = jq->queue_index / 2 + 1;
+		else
+			ctx->queue_vec = 0xFFFF;
+	} else {
+		mz = jq->txq.mz;
+		mz_cq = jq->txq.mz_cq;
+		ctx->queue_size = jq->que_ring_mem_size / JNET_HW_BD_BASESIZE;
+		ctx->cq_size = jq->cq_ring_mem_size / JNET_HW_BD_BASESIZE;
+		ctx->queue_vec = 0xFFFF;
+	}
+
+	ctx->qid = jq->queue_index; /* Rx and Tx are distinguished by parity */
+	ctx->event_credit = JNET_EQ_SIZE;
+	if (rte_eal_iova_mode() == RTE_IOVA_VA) {
+		ctx->sq_base = (uint64_t)mz->addr;
+		ctx->cq_base = (uint64_t)mz_cq->addr;
+	} else {
+		ctx->sq_base = mz->iova;
+		ctx->cq_base = mz_cq->iova;
+	}
+}
+
+int
+jmnd2_hw_queues_manage(struct rte_eth_dev *eth_dev, uint16_t cmd_id,
+		       uint32_t qid_start, uint16_t nb_queues)
+{
+	int i, ret = 0;
+	struct jnet_queue *jq;
+	uint32_t *op_data;
+	struct jmnd_cmd_io_q_context *op_ctx;
+	struct jmnd_cmd_io_queue_result *out_result;
+
+	struct jmnd_cmd_input_header *cmd_in = NULL;
+	uint32_t in_len = sizeof(struct jmnd_cmd_input_header);
+	struct jmnd_cmd_output_header *cmd_out = NULL;
+	uint32_t out_len = sizeof(struct jmnd_cmd_output_header);
+	uint32_t expect_out_len = 0;
+
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+
+	if (cmd_id < JMND_OPC_CREATE_QUEUE ||
+	    cmd_id > JMND_OPC_GET_QUEUE_STATE) {
+		JMND2_DRV_LOG(ERR, "port %u hwq mng unsupported cmd(0x%x) !!",
+			      eth_dev->data->port_id, cmd_id);
+		return -EINVAL;
+	}
+
+	if (nb_queues == 0 || qid_start + nb_queues > JMND2_NB_QUEUES_MAX) {
+		JMND2_DRV_LOG(ERR, "port %u hwq mng failed! qid_start %u, nb_queues %u.",
+			      eth_dev->data->port_id, qid_start, nb_queues);
+		return -EINVAL;
+	}
+
+	in_len += (cmd_id == JMND_OPC_CREATE_QUEUE ?
+		   nb_queues * sizeof(struct jmnd_cmd_io_q_context) :
+		   nb_queues * sizeof(uint32_t));
+	out_len += (nb_queues * sizeof(struct jmnd_cmd_io_queue_result));
+	expect_out_len = out_len;
+
+	cmd_in = calloc(1, in_len);
+	cmd_out = calloc(1, out_len);
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_DRV_LOG(ERR, "port %u hwq mng alloc cmd buf failed",
+			      eth_dev->data->port_id);
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	op_data = (uint32_t *)jmnd_cmd_in_data(cmd_in);
+	op_ctx = (struct jmnd_cmd_io_q_context *)op_data;
+	cmd_in->command_id = cmd_id;
+	cmd_in->command_op = nb_queues;
+
+	out_result = (struct jmnd_cmd_io_queue_result *)jmnd_cmd_out_data(cmd_out);
+
+	for (i = 0; i < nb_queues; i++) {
+		if (cmd_id == JMND_OPC_CREATE_QUEUE) {
+			jq = jmnd2_get_jnet_queue(eth_dev, qid_start + i);
+			fill_io_q_contex(eth_dev, jq, &op_ctx[i]);
+		} else {
+			op_data[i] = qid_start + i;
+		}
+	}
+
+	ret = jmnd2_cmd_send_bcr(priv->pub_data->cmd_channel, cmd_in, in_len, cmd_out, &out_len);
+	if (ret != 0 || out_len != expect_out_len || cmd_out->status != 0) {
+		JMND2_DRV_LOG(ERR, "port %u mng hwq failed(cmd=0x%x), ret=%d, out: %u, %u--%u.",
+			      eth_dev->data->port_id, cmd_in->command_id, ret, cmd_out->status,
+			      out_len, expect_out_len);
+		ret = -EIO;
+		goto out;
+	}
+
+	for (i = 0; i < nb_queues; i++) {
+		if (out_result[i].op_result != JMND_QUEUE_OP_SUCCESS) {
+			JMND2_DRV_LOG(ERR, "p-q %u-%u cmd 0x%x err! op_result:%u, hw state:%u.",
+				      eth_dev->data->port_id, out_result[i].qid,
+				      cmd_in->command_id, out_result[i].op_result,
+				      out_result[i].state);
+			ret = -EIO;
+			goto out;
+		}
+
+		if (cmd_id == JMND_OPC_GET_QUEUE_STATE)
+			JMND2_DRV_LOG(DEBUG, "port %u que %u hw state:%u.",
+				      eth_dev->data->port_id, qid_start + i,
+				      out_result[i].state);
+	}
+
+out:
+	free(cmd_in);
+	free(cmd_out);
+	return ret;
+}
+
+int
+jmnd2_rx_queue_setup(struct rte_eth_dev *dev, uint16_t rx_queue_id,
+		     uint16_t nb_rx_desc, unsigned int socket_id,
+		     const struct rte_eth_rxconf *rx_conf, struct rte_mempool *mb_pool)
+{
+	int ret;
+	struct jnet_queue *jq;
+	struct jnet_rx *rxq;
+	uint32_t data_room_size;
+	uint16_t buffer_size;
+	uint64_t offloads;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	JMND2_INIT_FUNC_TRACE();
+
+	if (dev->data->rx_queues[rx_queue_id] != NULL) {
+		JMND2_INIT_LOG(ERR, "rx queue is exist! (port=%u queue=%u).",
+			       dev->data->port_id, rx_queue_id);
+		return -EINVAL;
+	}
+
+	if (nb_rx_desc < JMND2_MIN_QSIZE) {
+		JMND2_INIT_LOG(ERR,
+			       "Unsupported rx ring size: %u,min size: %u (port=%u queue=%u).",
+			       nb_rx_desc, JMND2_MIN_QSIZE, dev->data->port_id, rx_queue_id);
+		return -EINVAL;
+	}
+
+	data_room_size = rte_pktmbuf_data_room_size(mb_pool);
+	if (data_room_size < (uint32_t)RTE_PKTMBUF_HEADROOM + JMND2_MIN_RX_BUFSIZE) {
+		JMND2_INIT_LOG(ERR,
+			"Unsupported rx mbuf data room: %u, min: %u (port=%u queue=%u).",
+			data_room_size,
+			(uint32_t)RTE_PKTMBUF_HEADROOM + JMND2_MIN_RX_BUFSIZE,
+			dev->data->port_id, rx_queue_id);
+		return -EINVAL;
+	}
+	buffer_size = (uint16_t)(data_room_size - RTE_PKTMBUF_HEADROOM);
+
+	if (JMND2_MRU((uint32_t)dev->data->mtu) > buffer_size) {
+		JMND2_INIT_LOG(ERR,
+			       "Rx buf size %u < MRU %u (port=%u queue=%u).",
+			       buffer_size, JMND2_MRU((uint32_t)dev->data->mtu),
+			       dev->data->port_id, rx_queue_id);
+		return -ENOTSUP;
+	}
+
+	ret = jmnd2_alloc_one_queue(dev, rx_queue_id, nb_rx_desc, JNET_RQ, socket_id);
+	if (ret)
+		return ret;
+
+	jq = dev->data->rx_queues[rx_queue_id];
+
+	rxq = &jq->rxq;
+	rxq->mpool = mb_pool;
+	rxq->rx_deferred_start = rx_conf->rx_deferred_start;
+
+	rxq->rx_free_thresh = RTE_MIN((uint16_t)(rte_align32pow2(nb_rx_desc) >> 2),
+				      (uint16_t)JNET_BURST_MAX);
+
+	if (jq->hw->features.netdev & JMND2_NETDEV_F_SOP_PADDING)
+		rxq->rx_offset_padding = JMND2_SOP_PADDING_LEN;
+	else
+		rxq->rx_offset_padding = 0;
+
+	if (!rxq->rx_deferred_start)
+		jq->swq_started = 1;
+
+	offloads = dev->data->dev_conf.rxmode.offloads | rx_conf->offloads;
+
+	JMND2_INIT_LOG_RAW(INFO, "port %u rx queue %u rx free thresh %d, offloads 0x%" PRIx64 ".",
+		       dev->data->port_id, rx_queue_id, rxq->rx_free_thresh, offloads);
+
+	return 0;
+}
+
+static void
+jmnd2_rx_queue_rqe_init(struct jnet_queue *jq)
+{
+	uint32_t i;
+	struct jmnd2_rqe_bd *rqe_base = jq->rxq.rxq_ring_addr;
+	struct que_desc_extra *dxp;
+
+	for (i = 0; i < jq->que_nentries + JMND2_RX_DESCS_PER_LOOP_VEC; i++) {
+		dxp = &jq->que_descx[i];
+		dxp->cookie = &jq->rxq.fake_mbuf;
+		if (i < jq->que_nentries) {
+			rqe_base[i].buf_len = rte_pktmbuf_data_room_size(jq->rxq.mpool) -
+					      RTE_PKTMBUF_HEADROOM;
+			rqe_base[i].buf_id = i;
+		}
+	}
+}
+
+int
+jmnd2_rx_queue_setup_finish(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	struct jnet_queue *jq = dev->data->rx_queues[queue_id];
+	struct jnet_rx *rxq = &jq->rxq;
+	uint16_t free_cnt = jq->que_free_cnt;
+	struct rte_mbuf **pkts;
+	int ret, i;
+
+	jmnd2_rx_queue_rqe_init(jq);
+
+	pkts = malloc(sizeof(*pkts) * free_cnt);
+	if (pkts == NULL) {
+		JMND2_INIT_LOG(ERR, "alloc mbuf array failed (port=%u queue=%u)",
+			       dev->data->port_id, queue_id);
+		return -ENOMEM;
+	}
+
+	ret = rte_pktmbuf_alloc_bulk(rxq->mpool, pkts, free_cnt);
+	if (ret == 0) {
+		ret = jmnd2_rx_queue_mbufs_refill(jq, pkts, free_cnt);
+		if (unlikely(ret != 0)) {
+			for (i = 0; i < free_cnt; i++)
+				rte_pktmbuf_free(pkts[i]);
+			JMND2_INIT_LOG(ERR, "rx fill bufs failed (port=%u queue=%u)",
+				       dev->data->port_id, queue_id);
+			free(pkts);
+			return ret;
+		}
+		JMND2_INIT_LOG(DEBUG, "Allocated %d bufs done !(port=%u queue=%u)", free_cnt,
+			       dev->data->port_id, queue_id);
+	} else {
+		JMND2_INIT_LOG(ERR, "Allocated %d bufs failed (port=%u queue=%u)", free_cnt,
+			       dev->data->port_id, queue_id);
+	}
+	free(pkts);
+	return ret;
+}
+
+void
+jmnd2_rx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	struct jnet_queue *jq = dev->data->rx_queues[queue_id];
+	struct jnet_rx *rxq = &jq->rxq;
+
+	JMND2_INIT_FUNC_TRACE();
+	rte_memzone_free(rxq->mz);
+	rte_memzone_free(rxq->mz_cq);
+	rte_free(jq);
+}
+
+int
+jmnd2_tx_queue_setup(struct rte_eth_dev *dev, uint16_t tx_queue_id,
+		     uint16_t nb_tx_desc, unsigned int socket_id,
+		     const struct rte_eth_txconf *tx_conf)
+{
+	int ret;
+	struct jnet_queue *jq;
+	struct jnet_tx *txq;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	JMND2_INIT_FUNC_TRACE();
+
+	if (dev->data->tx_queues[tx_queue_id] != NULL) {
+		JMND2_INIT_LOG(ERR, "tx queue is exist!! (port=%u,tx_queue_id=%u).",
+			       dev->data->port_id, tx_queue_id);
+		return -EINVAL;
+	}
+
+	if (nb_tx_desc < JMND2_MIN_QSIZE) {
+		JMND2_INIT_LOG(ERR,
+			       "Unsupported tx ring size: %u,min size: %u (port=%u queue=%u).",
+			       nb_tx_desc, JMND2_MIN_QSIZE, dev->data->port_id, tx_queue_id);
+		return -EINVAL;
+	}
+
+	ret = jmnd2_alloc_one_queue(dev, tx_queue_id, nb_tx_desc, JNET_TQ, socket_id);
+	if (ret)
+		return ret;
+	jq = dev->data->tx_queues[tx_queue_id];
+	txq = &jq->txq;
+	txq->tx_free_thresh = RTE_MIN(rte_align32pow2(nb_tx_desc) / 4, RTE_JMND2_MAX_TX_BURST);
+	txq->tx_deferred_start = tx_conf->tx_deferred_start;
+	txq->offloads = dev->data->dev_conf.txmode.offloads | tx_conf->offloads;
+
+	JMND2_INIT_LOG_RAW(INFO, "port %u tx queue %u tx free thresh %d, offloads 0x%" PRIx64 ".",
+		       dev->data->port_id, tx_queue_id, txq->tx_free_thresh, txq->offloads);
+
+	if (!txq->tx_deferred_start)
+		jq->swq_started = 1;
+
+	return 0;
+}
+
+void
+jmnd2_tx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id)
+{
+	struct jnet_queue *jq = dev->data->tx_queues[queue_id];
+	struct jnet_tx *txq = &jq->txq;
+
+	JMND2_INIT_FUNC_TRACE();
+	rte_memzone_free(txq->mz);
+	rte_memzone_free(txq->mz_cq);
+	rte_free(jq);
+}
+
+int
+jmnd2_rx_queue_start(struct rte_eth_dev *eth_dev, uint16_t rx_qid)
+{
+	int ret = 0;
+	uint32_t q_idx = 2 * rx_qid;
+	struct jnet_queue *jq = eth_dev->data->rx_queues[rx_qid];
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	ret = jmnd2_rx_queue_setup_finish(eth_dev, rx_qid);
+	if (ret != 0)
+		return ret;
+
+	ret = jmnd2_hwrm_queue_enable(hw, q_idx, 1);
+	if (ret) {
+		jmnd2_rx_queue_mbufs_release(jq);
+		jmnd2_init_jq_ring(eth_dev, q_idx);
+		return ret;
+	}
+
+	/* Sends db before swq started, prevents multi-cores
+	 * from operating on the same queue in parallel.
+	 */
+	jnet_doorbell_rq(jq);
+	eth_dev->data->rx_queue_state[rx_qid] = RTE_ETH_QUEUE_STATE_STARTED;
+	jq->swq_started = 1;
+	return 0;
+}
+
+int
+jmnd2_rx_queue_stop(struct rte_eth_dev *eth_dev, uint16_t rx_qid)
+{
+	int ret;
+	uint32_t q_idx = 2 * rx_qid;
+	struct jnet_queue *jq = eth_dev->data->rx_queues[rx_qid];
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	ret = jmnd2_hwrm_queue_enable(hw, q_idx, 0);
+	if (ret)
+		return ret;
+
+	ret = jmnd2_hw_queues_manage(eth_dev, JMND_OPC_RESET_QUEUE, q_idx, 1);
+	if (ret)
+		return ret;
+
+	/*Wait for swq_started to take effect to prevent multi-core accessing jq sw resource*/
+	rte_delay_ms(1);
+
+	ret = jmnd2_reset_queues(eth_dev, q_idx, 1);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "port %u rxq %u resource reset err! ret=%d.",
+			      eth_dev->data->port_id, rx_qid, ret);
+		return ret;
+	}
+	eth_dev->data->rx_queue_state[rx_qid] = RTE_ETH_QUEUE_STATE_STOPPED;
+	jq->swq_started = 0;
+	return 0;
+}
+
+int
+jmnd2_tx_queue_start(struct rte_eth_dev *eth_dev, uint16_t tx_qid)
+{
+	int ret = 0;
+	uint32_t q_idx = 2 * tx_qid + 1;
+	struct jnet_queue *jq = eth_dev->data->tx_queues[tx_qid];
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	ret = jmnd2_hwrm_queue_enable(hw, q_idx, 1);
+	if (ret)
+		return ret;
+
+	eth_dev->data->tx_queue_state[tx_qid] = RTE_ETH_QUEUE_STATE_STARTED;
+	jq->swq_started = 1;
+	return 0;
+}
+
+int
+jmnd2_tx_queue_stop(struct rte_eth_dev *eth_dev, uint16_t tx_qid)
+{
+	int ret = 0;
+	uint32_t q_idx = 2 * tx_qid + 1;
+	struct jnet_queue *jq = eth_dev->data->tx_queues[tx_qid];
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	ret = jmnd2_hwrm_queue_enable(hw, q_idx, 0);
+	if (ret)
+		return ret;
+
+	ret = jmnd2_hw_queues_manage(eth_dev, JMND_OPC_RESET_QUEUE, q_idx, 1);
+	if (ret)
+		return ret;
+
+	/*Wait for swq_started to take effect to prevent multi-core accessing jq sw resource*/
+	rte_delay_ms(1);
+
+	ret = jmnd2_reset_queues(eth_dev, q_idx, 1);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "port %u txq %u resource reset err! ret=%d.",
+			      eth_dev->data->port_id, tx_qid, ret);
+		return ret;
+	}
+	eth_dev->data->tx_queue_state[tx_qid] = RTE_ETH_QUEUE_STATE_STOPPED;
+	jq->swq_started = 0;
+
+	return 0;
+}
+
+void
+jmnd2_rx_queue_mbufs_release(struct jnet_queue *jq)
+{
+	uint16_t i, count = 0;
+	uint16_t rx_max_free_cnt = jq->que_nentries - jq->rxq.evt_rsv;
+
+	if (jq->que_free_cnt == rx_max_free_cnt)
+		goto free_done;
+
+	for (i = 0; i < jq->que_nentries; i++) {
+		if (jq->que_descx[i].cookie != NULL &&
+		    jq->que_descx[i].cookie != &jq->rxq.fake_mbuf) {
+			rte_pktmbuf_free_seg(jq->que_descx[i].cookie);
+			jq->que_descx[i].cookie = NULL;
+			count++;
+		}
+	}
+	JMND2_DRV_LOG(DEBUG, "port %u rxq %u release mbufs! (used cnt %u,max %u,need free %u).",
+		      jq->rxq.port_id, jq->queue_index / 2, jq->que_free_cnt, rx_max_free_cnt,
+		      count);
+free_done:
+	jq->que_avail_idx = 0;
+	jq->cq_cons_buf_idx = 0;
+	jq->que_free_cnt = rx_max_free_cnt;
+}
+
+int
+jmnd2_rx_queue_mbufs_refill(struct jnet_queue *jq, struct rte_mbuf **cookies, uint16_t num)
+{
+	struct que_desc_extra *dxp;
+	struct jmnd2_rqe_bd *rqe_base;
+	uint16_t head_idx, idx, i = 0;
+
+	if (unlikely(jq->que_free_cnt == 0))
+		return -ENOSPC;
+	if (unlikely(jq->que_free_cnt < num))
+		return -EMSGSIZE;
+
+	head_idx = jq->que_avail_idx & (jq->que_nentries - 1);
+	rqe_base = jq->rxq.rxq_ring_addr;
+
+	while (i < num) {
+		idx = head_idx & (jq->que_nentries - 1);
+		dxp = &jq->que_descx[idx];
+		dxp->cookie = cookies[i];
+		rqe_base[idx].addr = JMND2_MBUF_ADDR(cookies[i], jq) + cookies[i]->data_off;
+		rqe_base[idx].buf_len = cookies[i]->buf_len - RTE_PKTMBUF_HEADROOM;
+		rqe_base[idx].buf_id = idx;
+		head_idx++;
+		i++;
+	}
+	jq->que_avail_idx += num;
+	jq->que_free_cnt = (uint16_t)(jq->que_free_cnt - num);
+	return 0;
+}
+
+static inline uint16_t
+jmnd2_free_send_mbuf(struct jnet_queue *jq, struct que_desc_extra *dxp, uint16_t buf_idx)
+{
+	struct rte_mbuf *send_mbuf;
+	uint16_t step = 0;
+
+	send_mbuf = dxp->cookie;
+	if (likely(send_mbuf != NULL)) {
+		step = send_mbuf->nb_segs;
+		rte_pktmbuf_free(send_mbuf);
+		dxp->cookie = NULL;
+	} else {
+		JMND2_TX_LOG(ERR, "queue %d-%d buf idx 0x%x mbuf is NULL", jq->txq.port_id,
+			     jq->txq.queue_id, buf_idx);
+	}
+
+	return step;
+}
+
+static inline uint16_t
+jmnd2_xmit_free_bufs_inorder(struct jnet_queue *jq, uint16_t used_idx, uint16_t last_buf_id,
+			     uint16_t buf_id)
+{
+	struct que_desc_extra *dxp;
+	uint16_t i, step = 0;
+	uint16_t free_cnt = 0;
+
+	if (unlikely(buf_id >= jq->que_nentries)) {
+		JMND2_TX_LOG(ERR, "queue %u-%u cqe idx 0x%x invalid buf_id 0x%x",
+			     jq->txq.port_id, jq->txq.queue_id, used_idx, buf_id);
+		return 0;
+	}
+
+	for (i = last_buf_id; i != buf_id; i = (i + step) & (jq->que_nentries - 1)) {
+		dxp = &jq->que_descx[i];
+		step = jmnd2_free_send_mbuf(jq, dxp, i);
+		if (step == 0)
+			return free_cnt;
+
+		free_cnt += step;
+	}
+
+	dxp = &jq->que_descx[buf_id];
+	step = jmnd2_free_send_mbuf(jq, dxp, buf_id);
+	if (step == 0)
+		return free_cnt;
+
+	free_cnt += step;
+	jq->txq.next_buf_id = (buf_id + step) & (jq->que_nentries - 1);
+
+	if (unlikely(free_cnt > jq->que_nentries)) {
+		JMND2_TX_LOG(ERR,
+			"queue %d-%d cqe idx 0x%x, invalid free cnt %d,buf idx 0x%x",
+			jq->txq.port_id, jq->txq.queue_id, used_idx, free_cnt, buf_id);
+		return 0;
+	}
+	return free_cnt;
+}
+
+uint16_t
+jmnd2_xmit_cleanup(struct jnet_queue *jq, uint16_t num)
+{
+	uint16_t used_idx, id, free_cnt = 0;
+	uint16_t size = jq->cq_nentries;
+	struct jmnd2_sq_cqe *cqe = jq->txq.cq_ring_addr;
+	uint16_t entry_free_cnt;
+	int nb = num;
+	uint16_t next_buf_id;
+	uint16_t padding_step;
+
+	used_idx = jq->cq_cons_idx;
+	while (nb > 0 && (jq->que_free_cnt + free_cnt < jq->que_nentries) &&
+	       sq_cqe_is_used(&cqe[used_idx], jq)) {
+		if (cqe[used_idx].bd_type == CQE_TYPE_PADDING) {
+			padding_step =
+				SQ_CQE_CACHE_SEGMENTS - (used_idx & SQ_CQE_PADDING_MASK);
+			used_idx += padding_step;
+			if (used_idx >= size) {
+				used_idx -= size;
+				jq->cq_wrap_cnt ^= 1;
+				jq->txq.stats.cq_wrap_stats++;
+			}
+			jq->cq_doorbell_idx += padding_step;
+			continue;
+		}
+		next_buf_id = jq->txq.next_buf_id;
+		id = cqe[used_idx].buf_id;
+		if (unlikely(id >= jq->que_nentries)) {
+			JMND2_TX_LOG(ERR, "queue %u-%u cqe idx 0x%x invalid buf_id 0x%x",
+				     jq->txq.port_id, jq->txq.queue_id, used_idx, id);
+			break;
+		}
+		entry_free_cnt = jmnd2_xmit_free_bufs_inorder(jq, used_idx, next_buf_id, id);
+		free_cnt += entry_free_cnt;
+		nb -= entry_free_cnt;
+		used_idx++;
+		if (used_idx >= size) {
+			used_idx -= size;
+			jq->cq_wrap_cnt ^= 1;
+			jq->txq.stats.cq_wrap_stats++;
+		}
+		jq->cq_doorbell_idx++;
+	}
+
+	jq->cq_cons_idx = used_idx;
+	jq->que_free_cnt += free_cnt;
+	jq->cq_cons_buf_idx += free_cnt;
+
+	return jq->que_free_cnt;
+}
diff --git a/drivers/net/jmnd2/jmnd2_rxtx.h b/drivers/net/jmnd2/jmnd2_rxtx.h
new file mode 100644
index 0000000000..ee265c8111
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_rxtx.h
@@ -0,0 +1,121 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef __JMND2_RXTX_H__
+#define __JMND2_RXTX_H__
+
+#include <stdint.h>
+#include <rte_memory.h>
+#include <rte_mempool.h>
+#include <rte_ethdev.h>
+
+#include "jmnd2_common_core.h"
+#include "jmnd2_logs.h"
+#include "jmnd2.h"
+#include "jmnd2_dev_cmds.h"
+
+#define Q_STOPPED_WAIT_LOOP_CNT 10
+#define JMND2_NB_QPS_MAX 128
+#define JMND2_NB_QUEUES_MAX (JMND2_NB_QPS_MAX * 2)
+#define JNET_BURST_MAX 64
+#define JMND2_RX_DESCS_PER_LOOP_VEC 8U
+
+struct __rte_packed_begin jmnd2_rqe_bd {
+	uint16_t bd_size : 3;
+	uint16_t rsv1 : 13;
+	uint16_t buf_id;
+	uint16_t buf_len;
+	uint16_t rsv2;
+	uint64_t addr;
+} __rte_packed_end;
+
+#define JMND2_RX_CQE_BD_SIZE_MASK 0x7
+#define JMND2_RX_CQE_BD_TYPE_MASK (0x3 << 3)
+
+#define JNET_SQE_BD_SIZE_SHIFT 0
+
+/* Maximum transmit burst for JMND vector mode.  */
+#define RTE_JMND2_MAX_TX_BURST 64U
+
+struct __rte_packed_begin jmnd2_sq_cqe {
+	/* dw 0 */
+	uint16_t bd_size : 3;
+	uint16_t bd_type : 2;
+	uint16_t rsv0 : 2;
+	uint16_t wrap_counter : 1;
+	uint16_t rsv1 : 8;
+	uint16_t buf_id;
+	/* dw 1 */
+	uint32_t errors;
+	/* dw 2 */
+	uint32_t rsv2;
+	/* dw 3 */
+	uint32_t timestamp;
+} __rte_packed_end;
+
+#define CQE_SIZE_16B 0
+#define CQE_SIZE_32B 1
+#define CQE_SIZE_64B 3
+
+#define CQE_TYPE_DATA 0
+#define CQE_TYPE_PADDING 1
+#define CQE_TYPE_EVT 2
+#define SQ_CQE_MULT 4
+#define SQ_CQE_PADDING_MASK 0x3
+#define SQ_CQE_CACHE_SEGMENTS 0x4
+#define SQ_RSV_CNT 2
+
+#define JMND2_SOP_PADDING_LEN 2
+
+enum jmnd2_event_type {
+	/* completion group */
+	CMD_PATH_COMPLETE = 0x100,
+	ADMIN_QUEUE_COMPLETE = 0x101,
+	/* error report group */
+	RX_REPORT_TEST = 0x300,
+	/* data transfer group */
+	PTP_TIMESTAMP = 0x400,
+};
+
+static inline int
+sq_cqe_is_used(volatile struct jmnd2_sq_cqe *cqe, struct jnet_queue *jq)
+{
+	uint16_t wrap_cnt = cqe->wrap_counter;
+
+	rte_io_rmb();
+	return wrap_cnt == jq->cq_wrap_cnt;
+}
+
+int jmnd2_rx_queue_mbufs_refill(struct jnet_queue *jq, struct rte_mbuf **cookies, uint16_t num);
+void jmnd2_rx_queue_mbufs_release(struct jnet_queue *jq);
+
+void jmnd2_init_jq_ring(struct rte_eth_dev *dev, uint16_t queue_idx);
+int jmnd2_alloc_one_queue(struct rte_eth_dev *dev, uint16_t queue_id, uint16_t queue_nentries,
+			  int queue_type, int socket_id);
+void jmnd2_free_one_queue(struct rte_eth_dev *dev, uint16_t queue_idx);
+int jmnd2_reset_queues(struct rte_eth_dev *dev, uint16_t que_start, uint16_t nb_queues);
+int jmnd2_rx_queue_stop(struct rte_eth_dev *eth_dev, uint16_t rx_qid);
+int jmnd2_rx_queue_start(struct rte_eth_dev *eth_dev, uint16_t rx_qid);
+int jmnd2_tx_queue_stop(struct rte_eth_dev *eth_dev, uint16_t tx_qid);
+int jmnd2_tx_queue_start(struct rte_eth_dev *eth_dev, uint16_t tx_qid);
+int jmnd2_hw_queues_manage(struct rte_eth_dev *eth_dev, uint16_t cmd_id,
+			   uint32_t qid_start, uint16_t nb_queues);
+
+int jmnd2_rx_queue_setup(struct rte_eth_dev *dev, uint16_t rx_queue_id,
+			 uint16_t nb_rx_desc, unsigned int socket_id,
+			 const struct rte_eth_rxconf *rx_conf,
+			 struct rte_mempool *mb_pool);
+
+int jmnd2_rx_queue_setup_finish(struct rte_eth_dev *dev, uint16_t queue_id);
+
+void jmnd2_rx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id);
+int jmnd2_tx_queue_setup(struct rte_eth_dev *dev, uint16_t tx_queue_id,
+			 uint16_t nb_tx_desc, unsigned int socket_id,
+			 const struct rte_eth_txconf *tx_conf);
+
+void jmnd2_tx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id);
+
+uint16_t jmnd2_xmit_cleanup(struct jnet_queue *jq, uint16_t num);
+
+#endif
diff --git a/drivers/net/jmnd2/meson.build b/drivers/net/jmnd2/meson.build
index a8095872bd..e5355dd203 100644
--- a/drivers/net/jmnd2/meson.build
+++ b/drivers/net/jmnd2/meson.build
@@ -15,4 +15,5 @@ sources = files(
         'jmnd2_features.c',
         'jmnd2_hwrm.c',
         'jmnd2_logs.c',
+        'jmnd2_rxtx.c',
 )
-- 
2.43.0

