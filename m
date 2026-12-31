Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71792606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=KsZD1VVz
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6641840256;
	Thu, 31 Dec 2026 03:40:51 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023140.outbound.protection.outlook.com
 [40.107.44.140])
 by mails.dpdk.org (Postfix) with ESMTPS id 6CD9C4026F
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:40:49 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QJoydPM7v4Ot7zoymOSZnkJKVPZWbgDGTEjpYa8bTf+lWHZfVv/hQJQifEliM/d2S5y+ioccUDxVHluM4eudvhrOpYvyVIdH94WhmyQcL02WoCUtM0R+yT6jENozN0BTl6tlYhA/QYm7/+dmGmkKBu6zt/WJjy/d9lMe0gLR93nE2PcCTpQPGfOc0/3DrmHtd+IRchnJE+ejGwBFM0l5Wa7Ywsx3SgibMgGxA70YzI4iUwb6mOqNWNut8QDd1xH56uYnT6RQwttPAVzmnPphCzVIY/bwEQva8BmWIDyeeK54apOtBXpRv7GazkF6N6DZhn2twtDgOFAw1pk+oVeI3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9VQGwndTZPsozFVt1/MSry2w9a9GUdjEVmvjPi0m2MQ=;
 b=kKJN+WMDCCzkYkOBHUDVZY1Z/HuwDrnwdlX0E8YiaRhKWXbMr/ZoOwHGtl1P8NFUOiYl/mxKxDpjUbbZ4oA1JVW1qJaYNNhcZSxzPmb8xPUKsnp7G/TsFlInQ9kNJOO4B40TU9Av79+u//lFhUG+aI7057OHG1t/HahZKQpU4mVIO1WehhIgnwlK+yC9hr1PjUG508uL2aynSBfrhzhAuC664BSmR4uEyB4DVyCwf7hmYtEp2rHyIHk9TFlFhlcTWHAw3w5A0Sqzdun8hGHIq3Ym4SfjlyNKZnY1yuxpCOoO20+Gj90W7pc5C2/546N/f6232WFP9oT54AqdbUU4Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9VQGwndTZPsozFVt1/MSry2w9a9GUdjEVmvjPi0m2MQ=;
 b=KsZD1VVzgEwSwRmB+RhlPRwJjC2RHfx3YWxd3SeZN/JlRLdrplgRrl9wLbP5OjJPKWqhEjSQ5ljTtT2T8Yssi9B147Byi1qBJXLSP/7Y10diQgoBaxn0klo4M3Q9vCQ+MS8yvugxy5dhuu4+vtqcpVi4OwXV58X0uJKPZPrd8hIK8aIR2UROML1/HWTLUobo8lDdkAdjpGFByH7BiqSn9pTZy0oPPbDaDUK2VbVSjmQO047DTQSy4zmla3NtrvOcs36CtZ95KmQglq7d2A8dbw751jXfGhOgPXfp7g8u0Ix6if7cRsZ4g3K1BnO2zfL0Ie+G46jqy6313Npj0RBaNA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by TYNPR06MB8401.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:40:44 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:40:44 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 09/15] net/jmnd2: add Rx and Tx burst
Date: Thu, 31 Dec 2026 10:39:10 +0800
Message-ID: <20261231023917.245044-10-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|TYNPR06MB8401:EE_
X-MS-PublicTrafficType: Email
client-request-id: 32cf741b-c7f6-42a3-90f2-3e7825eaa712
request-id: ea272b4d-00a1-42c8-bf37-08df66e777a3
X-MS-Office365-Filtering-Correlation-Id: ea272b4d-00a1-42c8-bf37-08df66e777a3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|52116014|376014|1800799024|56012099006|21046099003|6133799003|22082099003|18092099006|18002099003|55112099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021121427099003|261021135927099003|261021123027099003|261022105027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: zlWoX0KKVtDm9BC7jen/jjBQDbld2VeC3ylP6Dqh70Ex0lkrPQ3q0dQRMfy6btz9H87A8zkZaUPErlPk21nWW5k3rqQ5LwXUJI6D6ktznRNpI7MVeTw7gzPGleg9TGVUaexcELXz42a9/TbLXEDmCEogOfMAkW9pJOE8b77bSzxGyQtstEQaxg6O5FEwULNSj/CkMy1pv4Kn/UEDkJn6DLMefSsZy99Kh9TTDqMHOx5Zqj8SzTd0RFpBx4eKpOlZvEac8pTckwRpNOg2qRGuYyX3/SguYFV/W9deRx9yOdeztLHWIWgxe3GRGet/GyAIwmJLWHO2DvncNWGFz8DxpRhCQlYfR9ehIs5Gv/foD2nizjzy1ZldGQjsb8F1AeimOMYLSB5wxE71zJFOl0gmWNb1p6yMJpcQ4Dt48zz85JIUeP6UphQVwv2NAaLAz5gn6l8rULoU3qtXTTwFqdzPIwCMbH4n7b27Y8HETYN6Rt0NqtkU2t9f8zFRyCHvNsgeIDyqOE4U7Nti3L2C7HZdgCrspn73aK/QTgXSeEjHOZQFkLPEgwSUlkCo9VZMp/wUGPWUXnOM97yeCtJ7LlK+8m4eIwJ2nKJ3qy8FWGecx1nS8azF36AgD8EGEMVOpoMmZIVku/FfvIGRHFJC2KUj5l3+rK1l5rR+ospMxPKXH4nmnEJmmHsvHC1xu1BWC8r/cKyklHtZVKofae59JIrDlJjVRZnc5lXU8Vge4YuOm74=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(52116014)(376014)(1800799024)(56012099006)(21046099003)(6133799003)(22082099003)(18092099006)(18002099003)(55112099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022105027099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hBcNeAjzHnLelUcsPcrMNnfZFIrhThJgx9hgOW0VUeD8yH31//27rlJIRHn2?=
 =?us-ascii?Q?4aAdj5NYowtPW5zyna+V0cpUHXMeMjhZBS/QMA79787oz1HFDbctMoWUZzJ+?=
 =?us-ascii?Q?QYle4yj5F1qvcDY/Z7o7kkBNK5NcCwZ+piP9nbGNJ7Bhg7Gr1qW7lsERxcXR?=
 =?us-ascii?Q?yUM4U/0J0NM4qOmArEZM6HxeDvGwVhJ8H3HP64ID4p1mOASmO8emfpP5r4mC?=
 =?us-ascii?Q?c+VlkcNeMAkWPQsL4sz7eLe+3VR5ZLu/UVFSOFFW+dSskI20m0CqYXMwT6rl?=
 =?us-ascii?Q?vYNoIcl3xvqwUYEqij+NO/cW+jmA1anvrHR3gZ3EwJccFSuRfX9prhzDeQ3q?=
 =?us-ascii?Q?C8qVFLDO0AKAa438upf51k1FDzFLq+Th9TIqOWdME/gIkTXqWktP42rhfx0e?=
 =?us-ascii?Q?f2L3/CcKtEPGphM8zs4BoE/W7k/+RTpMeyu5HDsIxIPB+G2ZQf0+AZKZrMrl?=
 =?us-ascii?Q?/snzq4GIatRV0b0dkxI6EzLL3tgR1VH8evjyx8eLCILgc4QVYgmytCjkX+i5?=
 =?us-ascii?Q?509EFr9fZTOECri/poNHqCcmjPVkesvfixUnRjNR5cFmUt3JuDAoycVqU2F0?=
 =?us-ascii?Q?NWG7/qTusX8wnyFLvpprK/u7TuzgM1u6PqaTJfsLhxz9CV1Qqh8H23yfrj6b?=
 =?us-ascii?Q?PJ4+W/tGUDwLiDYGQwscTOCOwUcG+jvEPMKaBRct4x8VaIaASYyZs9iTF7xc?=
 =?us-ascii?Q?6OJo8Dk6EsS0NgM9Oo9cr+ahEKC2URh+9cybUWtJjcd/tRoQXhyhI2dRQBti?=
 =?us-ascii?Q?lxxZG74g70lUZK5mtQeuU6FULYJkuMGnCvmk5nacTlS1fWYTqzmyVuaNtJ+w?=
 =?us-ascii?Q?IX4NgO2EgHyu+/HRmNFfJJAJmP1osXFNgDfQquzKaQSNorUTyn5OQmeI27d6?=
 =?us-ascii?Q?4HOrGa06e53b7IXnbSUyYyleytj63TMgDB5cWGGebFw5lV83I/9BBY2QTBX7?=
 =?us-ascii?Q?ptjMRJMCYzSjt7ZwxbP/dMvdg1EDob/f/EP3NVCs+FVUxIiO8z/NKiWWs6IR?=
 =?us-ascii?Q?hLmYN52aNCUWbLEYkUA/Tb2hJKCci0tqdWS6fZvjUQed43bdSZOeKd0RTFS0?=
 =?us-ascii?Q?5lzYpbA0j1tZhg2OmncAPkylUfdhztohOq+0guRmRT1qC/DrYm1jh1cSYZ3H?=
 =?us-ascii?Q?CqFALHWClIKGXzgU9YKRSuT3s8JQS9dlDXb3Uh1in7ojb09ia4FVrjgcDMYI?=
 =?us-ascii?Q?4zlmVZqiwSsrm8sLwfc+LXogRTzty4U2OnEb5agwE3xii5yw9o5q+akY+8n1?=
 =?us-ascii?Q?YtxqUACxpq1Dz+bZPNJzpdhYnbo73V/2YoMvf24OIZc4wHmvQ0IxBm+Iex8l?=
 =?us-ascii?Q?hYIr1raMMdv0NJ329i/OagC0eN6MoCrJTfiAwbyIRisvL5ot+0zpFPn16Oyq?=
 =?us-ascii?Q?Q07ZahGgwvouGT66OvhCsky9SAF+d5RWQybeis/1M169gu/lY4yIMUjNbS7+?=
 =?us-ascii?Q?Ej9keemn++TKztouLiz42Qmwzuv4TIDdqj6ZcVUd0+TM2YG8muzzG6IUFE15?=
 =?us-ascii?Q?yOUJfwEOoogTY/8ZxQegRihD4Lmc2nMqkFxzoyuiX3zEMWYbbAw607pRmTNK?=
 =?us-ascii?Q?Dcr/6uRa6dGNdK6tI3e8SaVc5A6edCJrGfijKfpWqpJaAZIEs48koKCDsoIJ?=
 =?us-ascii?Q?hnMh7BxHMq4aKiuTMV6Bn5BePlaEKT1mjFUFDOm+WVakE2kDcX7ZBV2v8II9?=
 =?us-ascii?Q?Fcxwy+m0qG267YlTFQI4HWDGH/E+VwLt8O5/hQfVVCmaWg8YevIdAQkzMlcV?=
 =?us-ascii?Q?LwvK1LDQPDivS8xNpo43cIjWbCu8Ky0=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea272b4d-00a1-42c8-bf37-08df66e777a3
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:40:44.3271 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8hQ28E0zUpHqLEYn/tO1wA8pYC9FRGzw7pdrnWdqyajwXJu0Ey6AgYf1Kg36Kl++1BGqzDUxFeWad+Uu9uccwulI84lL7f9KfiXyRp7oc3E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR06MB8401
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

Add configure, start and stop. Configure applies the netdev and
offload features requested by the application. Start sets the
device status to OK, starts all queues and sets the number of queue
pairs used by the firmware.

Add the scalar Rx burst. Packets larger than an mbuf are received
in several buffers and chained. Event CQEs carried on the Rx
completion ring are consumed and counted.

Add the scalar Tx burst supporting multi-segment packets.
Completions are reclaimed in order.

The burst functions are also set in secondary processes,
so the data path can be used there.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   3 +
 doc/guides/nics/jmnd2.rst          |  57 ++++
 drivers/net/jmnd2/jmnd2.h          |  67 +++++
 drivers/net/jmnd2/jmnd2_common.c   |  26 ++
 drivers/net/jmnd2/jmnd2_common.h   |   4 +
 drivers/net/jmnd2/jmnd2_ethdev.c   | 213 +++++++++++++-
 drivers/net/jmnd2/jmnd2_features.c |  26 ++
 drivers/net/jmnd2/jmnd2_features.h |   2 +
 drivers/net/jmnd2/jmnd2_hwrm.c     |  41 +++
 drivers/net/jmnd2/jmnd2_hwrm.h     |   2 +
 drivers/net/jmnd2/jmnd2_logs.h     |   6 +
 drivers/net/jmnd2/jmnd2_rxtx.c     | 442 ++++++++++++++++++++++++++++-
 drivers/net/jmnd2/jmnd2_rxtx.h     | 144 ++++++++++
 13 files changed, 1029 insertions(+), 4 deletions(-)

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index 6f51ed86e6..4b0d22198d 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -6,6 +6,9 @@
 [Features]
 Speed capabilities   = Y
 Queue start/stop     = Y
+Scattered Rx         = Y
+CRC offload          = Y
+Multiprocess aware   = Y
 Linux                = Y
 ARMv8                = Y
 x86-64               = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index 6c7b1ce283..5a9f0ba2ce 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -61,7 +61,11 @@ Features of the JMND2 PMD are:
 
 - Multiple Tx and Rx queues
 - Queue start/stop
+- Scattered Rx and multi-segment Tx
 - Speed capabilities
+- CRC keeping
+- Multi-process, with the data path only in secondary processes
+  (see :ref:`jmnd2_limitations`)
 
 
 .. _jmnd2_limitations:
@@ -73,10 +77,18 @@ Limitations
   The PF and VF must be bound to ``vfio-pci``, ``igb_uio`` or ``uio_pci_generic``,
   see :ref:`linux_gsg_binding_kernel`.
 
+- Multi-process:
+
+  - In a secondary process, the device can receive and transmit packets
+    and can be queried,
+    but control operations return ``-E_RTE_SECONDARY``.
+
 - Rx and Tx queues:
 
   - Runtime queue setup is not supported.
     Queues can only be configured while the port is stopped.
+  - ``rx_deferred_start`` and ``tx_deferred_start`` are ignored:
+    starting the port starts every configured queue.
   - The requested number of descriptors is clamped to the firmware limit
     and rounded up to a power of two.
 
@@ -139,3 +151,48 @@ Supported Firmware Versions
 ---------------------------
 
 The PMD requires firmware version 10.1.27 or later.
+
+
+Supported Hardware Offloads
+---------------------------
+
+The advertised Rx offloads are the intersection of the firmware capabilities
+and the offloads implemented by the PMD.
+
+.. table:: Supported offloads
+
+   +-------------------------------------+---------------------------------------+
+   | Offload                             | Notes                                 |
+   +=====================================+=======================================+
+   | ``RTE_ETH_RX_OFFLOAD_SCATTER``      | mapped to the firmware Rx merge       |
+   +-------------------------------------+---------------------------------------+
+   | ``RTE_ETH_RX_OFFLOAD_KEEP_CRC``     |                                       |
+   +-------------------------------------+---------------------------------------+
+   | ``RTE_ETH_TX_OFFLOAD_MULTI_SEGS``   | always advertised                     |
+   +-------------------------------------+---------------------------------------+
+
+
+Usage Example
+-------------
+
+This section demonstrates how to launch testpmd
+with a YunbaoFengchi\ |reg| 2.0 NIC adapter.
+
+#. Bind the device to ``vfio-pci``::
+
+      modprobe vfio-pci
+      dpdk-devbind.py -b vfio-pci 0000:8a:00.1
+
+#. Request huge pages if they are not configured yet::
+
+      dpdk-hugepages.py --setup 2G
+
+#. Start testpmd with the PCI address of the adapter::
+
+      dpdk-testpmd -l 8-12 -a 0000:8a:00.1 -- \
+          -i --rxq=4 --txq=4 --rxd=1024 --txd=1024 --nb-cores=4
+
+#. Run the traffic::
+
+      testpmd> start
+      testpmd> stop
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index 1b2a0985e1..09e94c527e 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -68,6 +68,14 @@ union jnet_doorbell {
 	} field;
 };
 
+union jnet_evt_doorbell {
+	uint16_t doorbell;
+	struct {
+		uint8_t credits;
+		uint8_t qid;
+	} field;
+};
+
 struct jnet_stats {
 	uint64_t packets;
 	uint64_t bytes;
@@ -249,7 +257,14 @@ jmnd2_get_jnet_queue(const struct rte_eth_dev *dev, uint16_t queue_idx)
 #define JMND2_MBUF_ADDR(mbuf_addr, jq)   \
 	((uint64_t)(*(uintptr_t *)((uintptr_t)(mbuf_addr) + (jq)->mbuf_addr_offset)))
 
+#define JMND2_MBUF_DATA_DMA_ADDR(_mbuf, vq)  \
+	({                                          \
+		typeof(_mbuf) _tmp_mbuf = (_mbuf);      \
+		JMND2_MBUF_ADDR(_tmp_mbuf, vq) + (_tmp_mbuf)->data_off; \
+	})
+
 #define jnet_rxq_to_que(rxq_p) container_of(rxq_p, struct jnet_queue, rxq)
+#define jnet_txq_to_que(txq_p) container_of(txq_p, struct jnet_queue, txq)
 
 #define JMND_TX_DIR 0
 #define JMND_RX_DIR 1
@@ -270,4 +285,56 @@ jnet_doorbell_rq(struct jnet_queue *jq)
 	rte_write32(db.doorbell, jq->doorbell_addr);
 }
 
+static inline void
+jnet_doorbell_sq(struct jnet_queue *jq)
+{
+	union jnet_doorbell db = {0};
+
+	db.field.type = JMND_DOORBELL_SQ;
+	db.field.index = jq->que_avail_idx;
+	db.field.vqn = jq->queue_index;
+	rte_write32(db.doorbell, jq->doorbell_addr);
+}
+
+static inline void
+jnet_doorbell_evtq(struct jnet_queue *jq, const uint8_t credits)
+{
+	struct jmnd2_priv *hw = jq->hw;
+	union jnet_evt_doorbell db;
+	uint16_t *addr = &hw->cfg.p_common_cfg_space->event_credit_doorbell;
+
+	db.field.qid = jq->queue_index;
+	db.field.credits = credits;
+
+	rte_write16(db.doorbell, addr);
+}
+
+static inline int
+jnet_queue_full(const struct jnet_queue *jq)
+{
+	return jq->que_free_cnt == 0;
+}
+
+static inline void
+jmnd2_stats_updated(struct jnet_stats *stats, struct rte_mbuf *mbuf)
+{
+	uint32_t s = mbuf->pkt_len;
+	const struct rte_ether_addr *const ea =
+		rte_pktmbuf_mtod(mbuf, const struct rte_ether_addr *);
+
+	stats->bytes += s;
+
+	if (s >= 1024)
+		stats->size_bins[6 + (s > 1518)]++;
+	else if (s <= 64)
+		stats->size_bins[s >> 6]++;
+	else
+		stats->size_bins[32UL - rte_clz32(s) - 5]++;
+
+	RTE_BUILD_BUG_ON(offsetof(struct jnet_stats, broadcast) !=
+			 offsetof(struct jnet_stats, multicast) + sizeof(uint64_t));
+	if (unlikely(rte_is_multicast_ether_addr(ea)))
+		(&stats->multicast)[rte_is_broadcast_ether_addr(ea)]++;
+}
+
 #endif
diff --git a/drivers/net/jmnd2/jmnd2_common.c b/drivers/net/jmnd2/jmnd2_common.c
index 78dcf0feb3..f874a35f95 100644
--- a/drivers/net/jmnd2/jmnd2_common.c
+++ b/drivers/net/jmnd2/jmnd2_common.c
@@ -16,3 +16,29 @@ jmnd2_get_cmd_channel(struct rte_eth_dev *dev)
 
 	return priv->pub_data->cmd_channel;
 }
+
+int
+jmnd2_set_eswitch_mode(struct rte_eth_dev *dev,
+		       uint16_t eswitch_mode)
+{
+	int ret = -1;
+	struct jmnd_set_eswitch in = {0};
+	struct jmnd_set_eswitch_mode_out out = {0};
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd2_priv *hw = dev->data->dev_private;
+
+	if (hw->dev_attr.is_pf || (hw->dev_attr.is_vf0 && hw->dev_attr.is_trust)) {
+		in.vport_id = hw->dev_attr.vnic_id;
+	} else {
+		JMND2_DRV_LOG(DEBUG,
+				"vnic(%d)have no permission to set eswitch mode",
+				hw->dev_attr.vnic_id);
+		return ret;
+	}
+	in.eswitch_mode = eswitch_mode;
+	ret = jmnd2_cmd_set_eswitch_mode(cmd_channel, &in, &out, JMND_DPE_ESWTICH_MODE_SET);
+	if (ret)
+		JMND2_DRV_LOG(ERR, "set eswitch mode failed!");
+
+	return ret;
+}
diff --git a/drivers/net/jmnd2/jmnd2_common.h b/drivers/net/jmnd2/jmnd2_common.h
index 7a37cec9e5..00608248bc 100644
--- a/drivers/net/jmnd2/jmnd2_common.h
+++ b/drivers/net/jmnd2/jmnd2_common.h
@@ -11,4 +11,8 @@
 struct jmnd_cmd_channel *
 jmnd2_get_cmd_channel(struct rte_eth_dev *dev);
 
+int
+jmnd2_set_eswitch_mode(struct rte_eth_dev *dev,
+		       uint16_t eswitch_mode);
+
 #endif
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index fb635b7efb..4bc349d519 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -213,11 +213,203 @@ jmnd2_unbind_net_templates(struct rte_eth_dev *eth_dev)
 	return 0;
 }
 
+static int
+jmnd2_dev_configure(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	int ret;
+	uint64_t req_feature = 0;
+	uint64_t neo_feature = 0;
+	uint64_t net_feature = hw->features.netdev;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	JMND2_DRV_LOG(DEBUG, "JMND2 DEV configure, (dev-port: 0x%x-%u).",
+		      hw->device_id, dev->data->port_id);
+
+	jmnd2_handle_offload_features(dev, &net_feature, &req_feature);
+	neo_feature = req_feature & hw->fs_cap.offloads;
+
+	if (net_feature != hw->features.netdev) {
+		ret = jmnd2_set_dev_feature(dev, JMND2_F_OP_NETDEV, net_feature);
+		if (ret)
+			return ret;
+
+		hw->features.netdev = net_feature;
+	}
+
+	if (neo_feature != hw->features.offloads) {
+		ret = jmnd2_set_dev_feature(dev, JMND2_F_OP_OFFLOAD, neo_feature);
+		if (ret)
+			return ret;
+
+		hw->features.offloads = neo_feature;
+	}
+	return 0;
+}
+
+static int
+jmnd2_dev_stop_internal(struct rte_eth_dev *dev)
+{
+	int ret = 0, q_ret, i;
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		if (dev->data->rx_queue_state[i] != RTE_ETH_QUEUE_STATE_STARTED)
+			continue;
+		q_ret = jmnd2_rx_queue_stop(dev, i);
+		if (q_ret < 0) {
+			JMND2_DRV_LOG(ERR, "port %u failed to stop rxq %d, ret=%d",
+				      dev->data->port_id, i, q_ret);
+			if (ret == 0)
+				ret = q_ret;
+		}
+	}
+
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		if (dev->data->tx_queue_state[i] != RTE_ETH_QUEUE_STATE_STARTED)
+			continue;
+		q_ret = jmnd2_tx_queue_stop(dev, i);
+		if (q_ret < 0) {
+			JMND2_DRV_LOG(ERR, "port %u failed to stop txq %d, ret=%d",
+				      dev->data->port_id, i, q_ret);
+			if (ret == 0)
+				ret = q_ret;
+		}
+	}
+
+	if (ret == 0) {
+		priv->started = 0;
+		dev->data->dev_started = 0;
+	}
+
+	return ret;
+}
+
+static int
+jmnd2_dev_stop(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct rte_eth_intr_conf *intr_conf = &dev->data->dev_conf.intr_conf;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	JMND2_DRV_LOG(DEBUG, "port %u dev stop, intr_conf:(lsc=%u, rxq=%u).",
+		      dev->data->port_id, intr_conf->lsc, intr_conf->rxq);
+	if (priv->started == 0)
+		return 0;
+
+	return jmnd2_dev_stop_internal(dev);
+}
+
+static int
+jmnd2_get_rx_scattered(struct rte_eth_dev *eth_dev)
+{
+	uint16_t buf_size;
+	int i;
+
+	if (eth_dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER)
+		return 1;
+
+	for (i = 0; i < eth_dev->data->nb_rx_queues; i++) {
+		struct jnet_queue *jq = eth_dev->data->rx_queues[i];
+
+		buf_size = (uint16_t)(rte_pktmbuf_data_room_size(jq->rxq.mpool) -
+				      RTE_PKTMBUF_HEADROOM);
+		if (eth_dev->data->mtu + JMND2_PKT_OVERHEAD_MAX > buf_size)
+			return 1;
+	}
+	return 0;
+}
+
+/*
+ * VLAN filtering and stripping are not supported, but they may have been
+ * left enabled in the device by a previous user.
+ */
+static int
+jmnd2_vlan_offload_disable(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd_rx_mode rx_mode = {0};
+
+	rx_mode.dvport_id = priv->dev_attr.vnic_id;
+	rx_mode.vlan_filter = 0;
+	rx_mode.vlan_strip = 0;
+
+	return jmnd2_cmd_set_rx_mode(jmnd2_get_cmd_channel(dev), &rx_mode,
+				     JMND_RX_MODE_VLAN_FILTER_EN | JMND_RX_MODE_VLAN_STRIP_EN);
+}
+
+static int
+jmnd2_dev_start(struct rte_eth_dev *dev)
+{
+	int ret;
+	uint16_t i;
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	JMND2_INIT_LOG(DEBUG, "start port %d,rx queues %u,tx queues %u.", dev->data->port_id,
+		       dev->data->nb_rx_queues, dev->data->nb_tx_queues);
+
+	ret = jmnd2_hwrm_set_dev_status(hw, JMND2_DEV_OK);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port_id=%d set dev status %d failed.ret=%d", hw->dev_port,
+			       JMND2_DEV_OK, ret);
+		goto failed;
+	}
+
+	/* Finish the initialization of the queues */
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		ret = jmnd2_rx_queue_start(dev, i);
+		if (ret < 0)
+			goto failed;
+	}
+
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		ret = jmnd2_tx_queue_start(dev, i);
+		if (ret < 0)
+			goto failed;
+	}
+
+	ret = jmnd2_hwrm_set_dev_qp_num(hw, dev->data->nb_rx_queues);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port%u set qp num fail, ret=%d", dev->data->port_id, ret);
+		goto failed;
+	}
+
+	dev->data->scattered_rx = jmnd2_get_rx_scattered(dev);
+	jmnd2_set_rxtx_funcs(dev);
+	/*
+	 * The embedded switch mode may be left over from a previous user
+	 * of the device, only the legacy mode is supported.
+	 */
+	jmnd2_set_eswitch_mode(dev, JMND_ESWITCH_LEGACY);
+	hw->started = 1;
+	dev->data->dev_started = 1;
+	ret = jmnd2_vlan_offload_disable(dev);
+	if (ret) {
+		JMND2_DRV_LOG(ERR,
+			      "port %u failed to disable vlan offload",
+			      dev->data->port_id);
+		goto failed;
+	}
+	JMND2_INIT_LOG(DEBUG, "Port %u started successfully.", dev->data->port_id);
+	return 0;
+failed:
+	JMND2_INIT_LOG(ERR, "Port %u start failed", dev->data->port_id);
+	jmnd2_dev_stop_internal(dev);
+	return ret;
+}
+
 static int
 jmnd2_dev_close(struct rte_eth_dev *dev)
 {
 	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
-	int ret = 0;
+	int ret = 0, stop_ret;
 
 	JMND2_DRV_LOG(DEBUG, "port %u dev close, process type %u", dev->data->port_id,
 		      rte_eal_process_type());
@@ -225,6 +417,10 @@ jmnd2_dev_close(struct rte_eth_dev *dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	stop_ret = jmnd2_dev_stop(dev);
+	if (stop_ret != 0)
+		JMND2_DRV_LOG(ERR, "jmnd2 stop failed! ret %d", stop_ret);
+
 	ret = jmnd2_unbind_net_templates(dev);
 	if (ret != 0)
 		JMND2_DRV_LOG(ERR, "jmnd2 unbind templates fail");
@@ -255,6 +451,9 @@ jmnd2_dev_close(struct rte_eth_dev *dev)
 	rte_free(priv->vport_info.mc_addrs);
 	priv->vport_info.mc_addrs = NULL;
 
+	if (ret == 0)
+		ret = stop_ret;
+
 	return ret;
 }
 
@@ -278,6 +477,9 @@ jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	info->max_mac_addrs = priv->vport_info.uc_num;
 	info->speed_capa = JMND2_SPEED_CAPA;
 
+	jmnd2_get_rte_offloads(dev, &info->rx_offload_capa);
+	info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_MULTI_SEGS;
+
 	info->rx_desc_lim = (struct rte_eth_desc_lim) {
 		.nb_max = JMND2_MAX_QSIZE,
 		.nb_min = JMND2_MIN_QSIZE,
@@ -288,6 +490,8 @@ jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 		.nb_max = JMND2_MAX_QSIZE,
 		.nb_min = JMND2_MIN_QSIZE,
 		.nb_align = JMND2_QSIZE_ALIGN, /*power of 2*/
+		.nb_seg_max = JMND2_TX_MAX_SEGS,
+		.nb_mtu_seg_max = JMND2_TX_MAX_SEGS,
 	};
 
 	info->default_txconf = (struct rte_eth_txconf){
@@ -505,6 +709,9 @@ jmnd2_default_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *mac_a
 }
 
 static const struct eth_dev_ops jmnd2_eth_ops = {
+	.dev_configure = jmnd2_dev_configure,
+	.dev_start = jmnd2_dev_start,
+	.dev_stop = jmnd2_dev_stop,
 	.dev_close = jmnd2_dev_close,
 	.dev_infos_get = jmnd2_infos_get,
 	.rx_queue_start = jmnd2_rx_queue_start,
@@ -738,8 +945,10 @@ jmnd2_dev_init(struct rte_eth_dev *eth_dev, void *params)
 
 	eth_dev->dev_ops = &jmnd2_eth_ops;
 
-	if (rte_eal_process_type() == RTE_PROC_SECONDARY)
+	if (rte_eal_process_type() == RTE_PROC_SECONDARY) {
+		jmnd2_set_rxtx_funcs(eth_dev);
 		return 0;
+	}
 
 	rte_eth_copy_pci_info(eth_dev, pci_dev);
 
diff --git a/drivers/net/jmnd2/jmnd2_features.c b/drivers/net/jmnd2/jmnd2_features.c
index 2a854053f4..e6b1fb8931 100644
--- a/drivers/net/jmnd2/jmnd2_features.c
+++ b/drivers/net/jmnd2/jmnd2_features.c
@@ -15,6 +15,32 @@
 #include "jmnd2_cmd_api.h"
 #include "jmnd2_dev_cmds.h"
 
+void
+jmnd2_handle_offload_features(struct rte_eth_dev *dev, uint64_t *p_net_fs, uint64_t *p_ol_fs)
+{
+	const struct rte_eth_rxmode *rxmode = &dev->data->dev_conf.rxmode;
+
+	if (rxmode->offloads & RTE_ETH_RX_OFFLOAD_SCATTER)
+		*p_net_fs |= JMND2_NETDEV_F_RX_MERGE; /* rx_merge_en forever on */
+
+	if (rxmode->offloads & RTE_ETH_RX_OFFLOAD_KEEP_CRC)
+		*p_ol_fs |= JMND2_OFFLOAD_F_RX_KEEP_CRC;
+}
+
+void
+jmnd2_get_rte_offloads(struct rte_eth_dev *dev, uint64_t *rx_offloads)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	uint64_t net_fs = priv->fs_cap.netdev;
+	uint64_t ol_fs = priv->fs_cap.offloads;
+
+	if (net_fs & JMND2_NETDEV_F_RX_MERGE)
+		*rx_offloads |= RTE_ETH_RX_OFFLOAD_SCATTER;
+
+	if (ol_fs & JMND2_OFFLOAD_F_RX_KEEP_CRC)
+		*rx_offloads |= RTE_ETH_RX_OFFLOAD_KEEP_CRC;
+}
+
 int
 jmnd2_get_dev_feature(struct rte_eth_dev *dev, uint16_t feature_type, uint64_t *payload)
 {
diff --git a/drivers/net/jmnd2/jmnd2_features.h b/drivers/net/jmnd2/jmnd2_features.h
index 7b2d02ece2..4b93e77684 100644
--- a/drivers/net/jmnd2/jmnd2_features.h
+++ b/drivers/net/jmnd2/jmnd2_features.h
@@ -71,6 +71,8 @@ struct jmnd2_features {
 
 struct rte_eth_dev;
 
+void jmnd2_handle_offload_features(struct rte_eth_dev *dev, uint64_t *p_net_fs, uint64_t *p_ol_fs);
+void jmnd2_get_rte_offloads(struct rte_eth_dev *dev, uint64_t *rx_offloads);
 int jmnd2_get_dev_feature(struct rte_eth_dev *dev, uint16_t feature_type, uint64_t *payload);
 int jmnd2_set_dev_feature(struct rte_eth_dev *dev, uint16_t feature_type, uint64_t payload);
 int jmnd2_get_net_feature(struct rte_eth_dev *dev, uint16_t op_type, uint16_t *en);
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.c b/drivers/net/jmnd2/jmnd2_hwrm.c
index 2037bd50d7..e9e8a6bbce 100644
--- a/drivers/net/jmnd2/jmnd2_hwrm.c
+++ b/drivers/net/jmnd2/jmnd2_hwrm.c
@@ -55,6 +55,40 @@ jmnd2_hwrm_queue_enable(struct jmnd2_priv *hw, uint16_t qid, uint16_t enable)
 	return ret;
 }
 
+int jmnd2_hwrm_set_dev_status(struct jmnd2_priv *priv, uint32_t dev_status)
+{
+	int ret = 0;
+	uint32_t fw_dev_status = (uint32_t)-1;
+
+	ret = jmnd2_cmd_set_dev_data(priv->pub_data->cmd_channel,
+				    priv->cmd_mem.cmd_in_mem, priv->cmd_mem.cmd_out_mem,
+				    JMND_OPC_SET_STATUS, 0x1,
+				    (void *)&dev_status, sizeof(dev_status));
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "port=%u failed set_dev_status.", priv->dev_port);
+		return ret;
+	}
+
+	ret = jmnd2_cmd_get_dev_data(priv->pub_data->cmd_channel,
+				    priv->cmd_mem.cmd_in_mem, priv->cmd_mem.cmd_out_mem,
+				    JMND_OPC_GET_STATUS, 0x1,
+				    sizeof(fw_dev_status), &fw_dev_status);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "port=%u failed get_dev_type.", priv->dev_port);
+		return ret;
+	}
+
+	if (dev_status != fw_dev_status) {
+		JMND2_DRV_LOG(ERR, "port=%u get_dev_status (in:%u,out:%u).",
+			      priv->dev_port, dev_status, fw_dev_status);
+		return -EIO;
+	}
+
+	JMND2_DRV_LOG(DEBUG, "port=%u set_dev_status success! val=%u.",
+		      priv->dev_port, dev_status);
+	return ret;
+}
+
 int
 jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type)
 {
@@ -90,6 +124,13 @@ jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type)
 	return ret;
 }
 
+int jmnd2_hwrm_set_dev_qp_num(struct jmnd2_priv *hw, uint32_t qp_num)
+{
+	return jmnd2_cmd_fw_qp_set(hw->pub_data->cmd_channel,
+				 hw->cmd_mem.cmd_in_mem, hw->cmd_mem.cmd_out_mem,
+				 hw->dev_attr.vnic_id, qp_num);
+}
+
 int
 jmnd2_hwrm_set_cacheline_size(struct jmnd2_priv *hw, uint16_t size)
 {
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.h b/drivers/net/jmnd2/jmnd2_hwrm.h
index 534c9e195b..9b4662dea0 100644
--- a/drivers/net/jmnd2/jmnd2_hwrm.h
+++ b/drivers/net/jmnd2/jmnd2_hwrm.h
@@ -12,6 +12,8 @@
 int jmnd2_hwrm_get_dev_sfi(struct rte_eth_dev *dev, uint16_t command_op, uint32_t value,
 			   uint16_t *sfi);
 int jmnd2_hwrm_queue_enable(struct jmnd2_priv *hw, uint16_t qid, uint16_t enable);
+int jmnd2_hwrm_set_dev_status(struct jmnd2_priv *priv, uint32_t dev_status);
+int jmnd2_hwrm_set_dev_qp_num(struct jmnd2_priv *hw, uint32_t qp_num);
 int jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type);
 
 int jmnd2_hwrm_set_cacheline_size(struct jmnd2_priv *hw, uint16_t size);
diff --git a/drivers/net/jmnd2/jmnd2_logs.h b/drivers/net/jmnd2/jmnd2_logs.h
index 0ab5a8ba33..805717a4d5 100644
--- a/drivers/net/jmnd2/jmnd2_logs.h
+++ b/drivers/net/jmnd2/jmnd2_logs.h
@@ -23,7 +23,13 @@ extern int jmnd2_logtype_driver;
 #define JMND2_DRV_LOG(level, ...) \
 	RTE_LOG_LINE_PREFIX(level, JMND2_DRIVER, "%s(): ", __func__, __VA_ARGS__)
 
+#define JMND2_RX_LOG(level, ...) \
+	RTE_LOG_DP_LINE_PREFIX(level, JMND2_DRIVER, "%s() rx: ", __func__, __VA_ARGS__)
+
 #define JMND2_TX_LOG(level, ...) \
 	RTE_LOG_DP_LINE_PREFIX(level, JMND2_DRIVER, "%s() tx: ", __func__, __VA_ARGS__)
 
+#define JMND2_EVT_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, JMND2_DRIVER, "%s() evt: ", __func__, __VA_ARGS__)
+
 #endif /* _JMND2_LOGS_H_ */
diff --git a/drivers/net/jmnd2/jmnd2_rxtx.c b/drivers/net/jmnd2/jmnd2_rxtx.c
index 09ccc5f16b..a85e732ec9 100644
--- a/drivers/net/jmnd2/jmnd2_rxtx.c
+++ b/drivers/net/jmnd2/jmnd2_rxtx.c
@@ -455,9 +455,10 @@ jmnd2_rx_queue_setup(struct rte_eth_dev *dev, uint16_t rx_queue_id,
 	}
 	buffer_size = (uint16_t)(data_room_size - RTE_PKTMBUF_HEADROOM);
 
-	if (JMND2_MRU((uint32_t)dev->data->mtu) > buffer_size) {
+	if (!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER) &&
+	    JMND2_MRU((uint32_t)dev->data->mtu) > buffer_size) {
 		JMND2_INIT_LOG(ERR,
-			       "Rx buf size %u < MRU %u (port=%u queue=%u).",
+			       "Rx buf size %u < MRU %u without SCATTER (port=%u queue=%u).",
 			       buffer_size, JMND2_MRU((uint32_t)dev->data->mtu),
 			       dev->data->port_id, rx_queue_id);
 		return -ENOTSUP;
@@ -902,3 +903,440 @@ jmnd2_xmit_cleanup(struct jnet_queue *jq, uint16_t num)
 
 	return jq->que_free_cnt;
 }
+
+static inline int
+jmnd2_enqueue_xmit(struct jnet_tx *txq, struct rte_mbuf *cookie)
+{
+	struct jnet_queue *jq = jnet_txq_to_que(txq);
+	struct jmnd2_sqe_16B *dp_base;
+	struct jmnd2_sqe_16B *dp;
+	struct rte_mbuf *mbuf = cookie;
+	struct que_desc_extra *dxp;
+	uint16_t i, buf_id, avail_idx;
+	uint16_t nb_segs = cookie->nb_segs;
+
+	if (unlikely(nb_segs == 0 || nb_segs > JMND2_TX_MAX_SEGS)) {
+		JMND2_TX_LOG(ERR, "invalid nb_segs=%u, port=%d, queue=%d",
+			     nb_segs, txq->port_id, txq->queue_id);
+		txq->stats.errors++;
+		return -1;
+	}
+
+	if (unlikely(nb_segs > jq->que_free_cnt))
+		return -1;
+
+	dp_base = jq->txq.txq_ring_addr;
+	avail_idx = jq->que_avail_idx;
+	buf_id = avail_idx & (jq->que_nentries - 1);
+	for (i = 0; i < nb_segs; i++) {
+		if (!mbuf) {
+			JMND2_TX_LOG(ERR, "mbuf seg %d is null, port=%d,queue=%d", i,
+				     txq->port_id, txq->queue_id);
+			txq->stats.errors++;
+			return -1;
+		}
+		dp = &dp_base[avail_idx & (jq->que_nentries - 1)];
+		/* The ring slot may hold a stale descriptor, rewrite all of it. */
+		*dp = (struct jmnd2_sqe_16B){
+			.bd_size = JMND2_SQE_TYPE_16B,
+			.addr = JMND2_MBUF_DATA_DMA_ADDR(mbuf, jq),
+			.buf_len = mbuf->data_len,
+		};
+		if (i == 0) {
+			dp->bd_num = nb_segs;
+			dxp = &jq->que_descx[buf_id];
+			dxp->cookie = cookie;
+		}
+		avail_idx++;
+		mbuf = mbuf->next;
+	}
+
+	/** last seg */
+	dp->buf_id = buf_id;
+	dp->eop = 1;
+
+	jq->que_avail_idx = avail_idx;
+	jq->que_free_cnt -= nb_segs;
+	return 0;
+}
+
+uint16_t
+jmnd2_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
+{
+	struct jnet_queue *jq = tx_queue;
+	struct jnet_tx *txq = &jq->txq;
+	struct jmnd2_priv *hw = jq->hw;
+	struct rte_mbuf *txm = NULL;
+	uint16_t nb_tx = 0;
+	int ret = 0;
+
+	if (unlikely(!hw->started || !jq->swq_started))
+		return nb_tx;
+
+	if (unlikely(nb_pkts == 0))
+		return 0;
+
+	if (jmnd2_tx_bds_inflight(jq) >= txq->tx_free_thresh)
+		jmnd2_xmit_cleanup(jq, jq->que_nentries);
+
+	for (nb_tx = 0; nb_tx < nb_pkts; nb_tx++) {
+		txm = tx_pkts[nb_tx];
+		ret = jmnd2_enqueue_xmit(txq, txm);
+		if (ret < 0)
+			break;
+		jmnd2_stats_updated(&txq->stats, txm);
+	}
+	if (likely(nb_tx)) {
+		jnet_doorbell_sq(jq);
+		txq->stats.packets += nb_tx;
+	}
+	return nb_tx;
+}
+
+static void
+jmnd2_handle_cqe_event_type(struct jmnd_evt_entry *evt_entry, struct jnet_queue *jq)
+{
+	uint8_t i;
+	uint8_t data_length = evt_entry->event_data_length;
+	uint16_t type = evt_entry->event_type + evt_entry->event_sub_type;
+	uint32_t *data = (uint32_t *)evt_entry->event_data;
+
+	if (data_length > JMND_EVT_ENTRY_LEN_MAX - 1) {
+		JMND2_EVT_LOG(ERR, "event invalid data length");
+		return;
+	}
+
+	switch (type) {
+	case RX_REPORT_TEST:
+		for (i = 0; i < data_length; i++)
+			JMND2_EVT_LOG(INFO, " data[%u]: %x", i, data[i]);
+		jq->rxq.stats.events++;
+		break;
+	default:
+		jq->rxq.stats.err_event_type++;
+		JMND2_EVT_LOG(ERR, "receive event entry, type: %x", type);
+		break;
+	}
+}
+
+static void
+jmnd2_handle_cqe_event(struct jnet_queue *jq, uint16_t index)
+{
+	uint8_t seq, entry_length, data_length;
+	uint16_t offset = 0;
+	struct jmnd2_rq_cqe_32B *cqe;
+	struct jmnd_evt_buff *evt_cqe;
+	struct jmnd_evt_entry *evt_entry_base, *evt_entry;
+
+	cqe = jq->rxq.cq_ring_addr;
+	evt_cqe = (struct jmnd_evt_buff *)&cqe[index];
+	seq = evt_cqe->event_seq;
+	entry_length = evt_cqe->event_entry_length;
+
+	if ((seq || jq->last_evt_seq) &&
+	    (jq->last_evt_seq == seq || (uint8_t)(seq - jq->last_evt_seq) > 1))
+		JMND2_EVT_LOG(ERR, "check seq fail, seq: [%u-%u]", seq, jq->last_evt_seq);
+
+	jq->last_evt_seq = seq;
+
+	if (entry_length > JMND_EVT_ENTRY_LEN_MAX) {
+		jq->rxq.stats.err_events++;
+		JMND2_EVT_LOG(ERR, "the entry length is out of range, length: %u", entry_length);
+		goto exit;
+	}
+
+	if (!jmnd2_check_event_signature(evt_cqe)) {
+		jq->rxq.stats.err_events++;
+		JMND2_EVT_LOG(ERR, "signature check err, signature: %u", evt_cqe->event_signature);
+		goto exit;
+	}
+
+	evt_entry_base = (struct jmnd_evt_entry *)evt_cqe->event_entries;
+	while (offset < entry_length) {
+		evt_entry = (struct jmnd_evt_entry *)((uint32_t *)evt_entry_base + offset);
+		data_length = evt_entry->event_data_length;
+
+		if (data_length > JMND_EVT_ENTRY_LEN_MAX - 1) {
+			jq->rxq.stats.err_events++;
+			JMND2_EVT_LOG(ERR, "the data length=%u is out of range", data_length);
+			goto exit;
+		}
+
+		offset = offset + data_length + JMND_EVT_ENTRY_HDR_SIZE;
+		if (offset > entry_length) {
+			jq->rxq.stats.err_events++;
+			JMND2_EVT_LOG(ERR, "the data length is out of range");
+			goto exit;
+		}
+
+		jmnd2_handle_cqe_event_type(evt_entry, jq);
+	}
+
+exit:
+	jnet_doorbell_evtq(jq, 1);
+}
+
+static inline void
+jmnd2_rx_reclaim_bufs(struct jnet_queue *jq, uint16_t start_id, uint16_t end_id)
+{
+	struct rte_mbuf *mbuf;
+	uint16_t buf_id = start_id;
+	struct que_desc_extra *descx;
+
+	while (1) {
+		descx = &jq->que_descx[buf_id];
+		mbuf = (struct rte_mbuf *)descx->cookie;
+		rte_pktmbuf_free(mbuf);
+		descx->cookie = NULL;
+		jq->que_free_cnt++;
+
+		if (buf_id == end_id)
+			break;
+		if (++buf_id >= jq->que_nentries)
+			buf_id -= jq->que_nentries;
+	}
+}
+
+static struct rte_mbuf *
+jmnd2_reassemble_packets(struct jnet_queue *jq, uint16_t start_id, uint16_t end_id,
+			 uint32_t pkt_size)
+{
+	struct rte_mbuf *cur;
+	struct rte_mbuf *prev = NULL;
+	struct rte_mbuf *head = NULL;
+	struct rte_mbuf *end = NULL;
+	uint16_t buf_id = start_id;
+	struct que_desc_extra *descx = NULL;
+
+	while (1) {
+		descx = &jq->que_descx[buf_id];
+		cur = (struct rte_mbuf *)descx->cookie;
+		if (unlikely(cur == NULL)) {
+			JMND2_DRV_LOG(ERR, "descx[%u]=NULL start_id %u end_id %u pktsize %u",
+				      buf_id, start_id, end_id, pkt_size);
+			goto err;
+		}
+		descx->cookie = NULL;
+		cur->next = NULL;
+		cur->data_len = cur->buf_len - RTE_PKTMBUF_HEADROOM;
+
+		if (head == NULL) {
+			head = cur;
+			head->nb_segs = 1;
+			head->pkt_len = 0;
+			/* process SOP padding on first segment */
+			if (jq->hw->features.netdev & JMND2_NETDEV_F_SOP_PADDING) {
+				if (unlikely(cur->data_len < JMND2_SOP_PADDING_LEN)) {
+					JMND2_DRV_LOG(ERR,
+						      "invalid first seg len %u with SOP padding, "
+						      "start_id %u end_id %u",
+						      cur->data_len, start_id, end_id);
+					goto err;
+				}
+				cur->data_off += JMND2_SOP_PADDING_LEN;
+				cur->data_len -= JMND2_SOP_PADDING_LEN;
+			}
+		} else {
+			prev->next = cur;
+			head->nb_segs++;
+		}
+		prev = cur;
+
+		if (buf_id == end_id) {
+			end = cur;
+			end->next = NULL;
+			break;
+		}
+
+		/* accumulate non-final segment length for final size validation */
+		head->pkt_len += cur->data_len;
+		buf_id++;
+		if (buf_id >= jq->que_nentries)
+			buf_id -= jq->que_nentries;
+	}
+
+	if (unlikely(end == NULL)) {
+		JMND2_DRV_LOG(ERR, "vring last descriptor with no mbuf cookie at %u", buf_id);
+		goto err;
+	}
+
+	/* validate packet length and cap final segment length */
+	if (pkt_size <= head->pkt_len ||
+	    (pkt_size > (head->pkt_len + end->data_len))) {
+		JMND2_DRV_LOG(ERR, "rx pkt size 0x%x, head pkt size 0x%x, end seg len 0x%x",
+			      pkt_size, head->pkt_len, end->data_len);
+		goto err;
+	}
+
+	end->data_len = pkt_size - head->pkt_len;
+	head->pkt_len = pkt_size;
+	jq->que_free_cnt += head->nb_segs;
+	return head;
+
+err:
+	rte_pktmbuf_free(head);
+	jmnd2_rx_reclaim_bufs(jq, start_id, end_id);
+	return NULL;
+}
+
+static uint16_t
+jmnd2_dequeue_burst_rx(struct jnet_queue *jq, struct rte_mbuf **rx_pkts, uint32_t *len,
+			    uint16_t num)
+{
+	struct rte_mbuf *mbuf;
+	uint16_t used_idx, id, step, next_buf_id;
+	uint16_t i = 0;
+	struct jmnd2_rq_cqe_32B *cqe = jq->rxq.cq_ring_addr;
+	uint16_t bd_type, bd_size = 0;
+
+	while (i < num) {
+		used_idx = jq->cq_cons_idx;
+		rte_prefetch0(&cqe[used_idx]);
+		if (!rq_cqe_is_used(&cqe[used_idx], jq))
+			return i;
+		bd_type = get_rq_cqe_type_size(&cqe[used_idx], &bd_size);
+		if (unlikely(bd_type == JMND2_CQE_TYPE_INVALID))
+			return i;
+
+		step = (bd_size == CQE_SIZE_64B) ? 2 : 1;
+		if (bd_type == CQE_TYPE_EVT || bd_type == CQE_TYPE_PADDING) {
+			jmnd2_update_cqe_idx(jq, step);
+			if (bd_type == CQE_TYPE_EVT)
+				jmnd2_handle_cqe_event(jq, used_idx);
+			continue;
+		}
+
+		if (bd_size == CQE_SIZE_64B) {
+			rte_prefetch0(&cqe[(used_idx + 1) & (jq->cq_nentries - 1)]);
+			if (used_idx + 1 < jq->cq_nentries) {
+				if (!rq_cqe_is_used(&cqe[used_idx + 1], jq)) {
+					JMND2_DRV_LOG(DEBUG, "cqe 0x%x 64B BD is not ready",
+						      used_idx);
+					break;
+				}
+			} else {
+				if (rq_cqe_is_used(&cqe[(used_idx + 1) & (jq->cq_nentries - 1)],
+						   jq)) {
+					JMND2_DRV_LOG(DEBUG,
+						      "cqe reverse 0x%x 64B BD is not ready",
+						      used_idx);
+					break;
+				}
+			}
+		}
+
+		next_buf_id = jq->rxq.next_buf_id;
+		id = cqe[used_idx].buf_id;
+		if (unlikely(id >= jq->que_nentries)) {
+			JMND2_DRV_LOG(ERR, "invalid rx cqe id: 0x%x", id);
+			return i;
+		}
+
+		len[i] = cqe[used_idx].pkt_len;
+
+		if (cqe[used_idx].rx_drop_counter > 0) {
+			jq->rxq.stats.drop_counter_stats += cqe[used_idx].rx_drop_counter;
+			if (cqe[used_idx].rx_drop_counter == JMND2_RX_MAX_DROP_CNT)
+				jq->rxq.stats.max_drop_counter_stats++;
+		}
+
+		mbuf = jmnd2_reassemble_packets(jq, next_buf_id, id, len[i]);
+		if (unlikely(mbuf == NULL)) {
+			jq->rxq.stats.errors++;
+			jq->rxq.next_buf_id = (id + 1) & (jq->que_nentries - 1);
+			jmnd2_update_cqe_idx(jq, step);
+			continue;
+		}
+
+		rte_prefetch0(mbuf);
+		rte_prefetch1(rte_pktmbuf_mtod(mbuf, void *));
+		rx_pkts[i] = mbuf;
+
+		jq->rxq.next_buf_id = (id + 1) & (jq->que_nentries - 1);
+		jmnd2_update_cqe_idx(jq, step);
+		i++;
+	}
+	return i;
+}
+
+uint16_t
+jmnd2_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
+{
+	struct jnet_queue *jq = rx_queue;
+	struct jnet_rx *rxq = &jq->rxq;
+	struct jmnd2_priv *hw = jq->hw;
+	struct rte_mbuf *rxm;
+	uint16_t num, nb_rx = 0;
+	struct rte_mbuf *rcv_pkts[JNET_BURST_MAX];
+	uint32_t len[JNET_BURST_MAX] = {0};
+	uint32_t nb_enqueued = 0;
+	uint32_t i;
+	int error;
+
+	nb_rx = 0;
+	if (unlikely(!hw->started || !jq->swq_started))
+		return nb_rx;
+	num = RTE_MIN(JNET_BURST_MAX, nb_pkts);
+	if (num > jq->que_nentries || num > JNET_BURST_MAX) {
+		JMND2_RX_LOG(ERR, "invalid num:%d", num);
+		return 0;
+	}
+	num = jmnd2_dequeue_burst_rx(jq, rcv_pkts, len, num);
+	if (num > jq->que_nentries || num > JNET_BURST_MAX) {
+		JMND2_RX_LOG(ERR, "dequeue num(%u) have overflowed", num);
+		return 0;
+	}
+	if (num == 0)
+		goto rxq_mbuf_refill;
+
+	nb_enqueued = 0;
+	for (i = 0; i < num; i++) {
+		rxm = rcv_pkts[i];
+
+		if (unlikely(len[i] < RTE_ETHER_HDR_LEN)) {
+			nb_enqueued++;
+			rxq->stats.errors++;
+			rte_pktmbuf_free(rxm);
+			continue;
+		}
+
+		rx_pkts[nb_rx++] = rxm;
+		jmnd2_stats_updated(&rxq->stats, rxm);
+	}
+
+	rxq->stats.packets += nb_rx;
+
+rxq_mbuf_refill:
+	while (!jnet_queue_full(jq)) {
+		struct rte_mbuf *new_pkts[JNET_BURST_MAX];
+		uint16_t free_cnt = RTE_MIN(jq->que_free_cnt, JNET_BURST_MAX);
+
+		if (unlikely(rte_pktmbuf_alloc_bulk(rxq->mpool, new_pkts, free_cnt) != 0)) {
+			struct rte_eth_dev *dev = &rte_eth_devices[rxq->port_id];
+
+			dev->data->rx_mbuf_alloc_failed += free_cnt;
+			break;
+		}
+		error = jmnd2_rx_queue_mbufs_refill(jq, new_pkts, free_cnt);
+		if (unlikely(error)) {
+			for (i = 0; i < free_cnt; i++)
+				rte_pktmbuf_free(new_pkts[i]);
+			break;
+		}
+		nb_enqueued += free_cnt;
+	}
+
+	if (likely(nb_enqueued))
+		jnet_doorbell_rq(jq);
+
+	return nb_rx;
+}
+
+void
+jmnd2_set_rxtx_funcs(struct rte_eth_dev *eth_dev)
+{
+	JMND2_INIT_LOG(DEBUG, "port %d setup  TX/RX func", eth_dev->data->port_id);
+
+	eth_dev->rx_pkt_burst = jmnd2_recv_pkts;
+	eth_dev->tx_pkt_burst = jmnd2_xmit_pkts;
+}
diff --git a/drivers/net/jmnd2/jmnd2_rxtx.h b/drivers/net/jmnd2/jmnd2_rxtx.h
index ee265c8111..0c98cabfec 100644
--- a/drivers/net/jmnd2/jmnd2_rxtx.h
+++ b/drivers/net/jmnd2/jmnd2_rxtx.h
@@ -33,10 +33,79 @@ struct __rte_packed_begin jmnd2_rqe_bd {
 #define JMND2_RX_CQE_BD_SIZE_MASK 0x7
 #define JMND2_RX_CQE_BD_TYPE_MASK (0x3 << 3)
 
+struct __rte_packed_begin jmnd2_rq_cqe_32B {
+	/* dw0 */
+	uint16_t bd_size : 3;
+	uint16_t bd_type : 2;
+	uint16_t rsv : 2;
+	uint16_t wrap_counter : 1;
+	uint16_t pkt_err_type : 3;
+	uint16_t l4_chksum_ok : 1;
+	uint16_t l3_chksum_ok : 1;
+	uint16_t l2_type : 2;
+	uint16_t ptp_type : 1;
+	uint16_t buf_id;
+
+	/* dw1 here bit span byte so not use bit*/
+	uint32_t pkt_len : 17;
+	uint32_t l4_hdr_type : 3;
+	uint32_t l3_hdr_type : 3;
+	uint32_t outer_l3_type : 1;
+	uint32_t ip_frag : 1;
+	uint32_t tunnel_mode : 2;
+	uint32_t l2_valid : 1;
+	uint32_t outer_ip_ext_opts : 1;
+	uint32_t tunnel_ip_ext_opts : 1;
+	uint32_t tunnel_l3_type : 1;
+	uint32_t ip_ext_opts : 1;
+
+	/* dw2 */
+	uint16_t src_port_id : 12;
+	uint16_t rsv1 : 4;
+	uint16_t pkt_type : 4;
+	uint16_t rsv2 : 2;
+	uint16_t rss_level : 2;
+	uint16_t rss_type : 8;
+
+	/* dw3 */
+	uint32_t rss_hash;
+	/* dw4 */
+	uint32_t timestamp;
+	/* dw5 */
+	uint16_t vlan_tci;
+	uint16_t strip_vlan_tpid : 3;
+	uint16_t vlan_strip : 1;
+	uint16_t rsv3 : 4;
+	uint16_t rx_drop_counter : 8;
+	/* dw6 */
+	uint32_t metadata0;
+	/* dw7 */
+	uint32_t metadata1;
+} __rte_packed_end;
+
 #define JNET_SQE_BD_SIZE_SHIFT 0
 
 /* Maximum transmit burst for JMND vector mode.  */
 #define RTE_JMND2_MAX_TX_BURST 64U
+struct __rte_packed_begin jmnd2_sqe_16B {
+	/* dw 0 */
+	uint16_t bd_size : 3;
+	uint16_t rsv0 : 2;
+	uint16_t eop : 1;
+	uint16_t debug_trace : 1;
+	uint16_t rsv1 : 1;
+	uint16_t bd_num : 6;
+	uint16_t outmost_l3_cksum : 1;
+	uint16_t outmost_l4_cksum : 1;
+	uint16_t buf_id;
+	/* dw 1 */
+	uint16_t dst_port : 12;
+	uint16_t rsv2 : 3;
+	uint16_t dst_port_valid : 1;
+	uint16_t buf_len;
+	/* dw 2/3 */
+	uint64_t addr;
+} __rte_packed_end;
 
 struct __rte_packed_begin jmnd2_sq_cqe {
 	/* dw 0 */
@@ -66,7 +135,18 @@ struct __rte_packed_begin jmnd2_sq_cqe {
 #define SQ_CQE_CACHE_SEGMENTS 0x4
 #define SQ_RSV_CNT 2
 
+#define JMND2_CQE_TYPE_INVALID 0x1F
+#define JMND2_BYTES_PER_DW 4
 #define JMND2_SOP_PADDING_LEN 2
+#define JMND2_RX_MAX_DROP_CNT 255
+#define JMND2_TX_MAX_SEGS 63
+
+enum {
+	JMND2_SQE_TYPE_16B = 0,
+	JMND2_SQE_TYPE_32B = 1,
+	JMND2_SQE_TYPE_48B = 2,
+	JMND2_SQE_TYPE_INVALID = 0xF,
+};
 
 enum jmnd2_event_type {
 	/* completion group */
@@ -78,6 +158,37 @@ enum jmnd2_event_type {
 	PTP_TIMESTAMP = 0x400,
 };
 
+static inline bool
+jmnd2_check_event_signature(struct jmnd_evt_buff *evt_buff)
+{
+	uint8_t i;
+	uint8_t signature = 0;
+	uint8_t len = (evt_buff->event_entry_length + JMND_EVT_BUFF_HDR_SIZE) *
+		      JMND2_BYTES_PER_DW;
+	uint8_t *data = (uint8_t *)evt_buff;
+
+	/* skip wrap_counter when calculating the signature */
+	signature ^= (data[0] & 0x7f);
+
+	for (i = 1; i < len; i++)
+		signature ^= data[i];
+
+	return signature == 0xff;
+}
+
+static inline int
+get_rq_cqe_type_size(volatile struct jmnd2_rq_cqe_32B *cqe, uint16_t *bd_size)
+{
+	uint16_t bd_type = cqe->bd_type;
+
+	if (bd_type != CQE_TYPE_DATA && bd_type != CQE_TYPE_PADDING &&
+	    bd_type != CQE_TYPE_EVT)
+		return JMND2_CQE_TYPE_INVALID;
+
+	*bd_size = cqe->bd_size;
+	return bd_type;
+}
+
 static inline int
 sq_cqe_is_used(volatile struct jmnd2_sq_cqe *cqe, struct jnet_queue *jq)
 {
@@ -87,6 +198,31 @@ sq_cqe_is_used(volatile struct jmnd2_sq_cqe *cqe, struct jnet_queue *jq)
 	return wrap_cnt == jq->cq_wrap_cnt;
 }
 
+static inline int
+rq_cqe_is_used(volatile struct jmnd2_rq_cqe_32B *cqe, struct jnet_queue *jq)
+{
+	uint16_t wrap_cnt = cqe->wrap_counter;
+	if (wrap_cnt == jq->cq_wrap_cnt) {
+		rte_atomic_thread_fence(rte_memory_order_acquire);
+		return 1;
+	}
+	return 0;
+}
+
+static inline void
+jmnd2_update_cqe_idx(struct jnet_queue *jq, uint16_t step)
+{
+	jq->cq_cons_idx += step;
+	if (jq->cq_cons_idx >= jq->cq_nentries) {
+		jq->cq_cons_idx -= jq->cq_nentries;
+		jq->cq_wrap_cnt ^= 1;
+		jq->rxq.stats.cq_wrap_stats++;
+	}
+	jq->cq_doorbell_idx += (step << 1);
+}
+
+void jmnd2_set_rxtx_funcs(struct rte_eth_dev *eth_dev);
+
 int jmnd2_rx_queue_mbufs_refill(struct jnet_queue *jq, struct rte_mbuf **cookies, uint16_t num);
 void jmnd2_rx_queue_mbufs_release(struct jnet_queue *jq);
 
@@ -117,5 +253,13 @@ int jmnd2_tx_queue_setup(struct rte_eth_dev *dev, uint16_t tx_queue_id,
 void jmnd2_tx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id);
 
 uint16_t jmnd2_xmit_cleanup(struct jnet_queue *jq, uint16_t num);
+uint16_t jmnd2_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts);
+uint16_t jmnd2_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts);
+
+static inline uint16_t
+jmnd2_tx_bds_inflight(struct jnet_queue *jq)
+{
+	return jq->que_avail_idx - jq->cq_cons_buf_idx;
+}
 
 #endif
-- 
2.43.0

