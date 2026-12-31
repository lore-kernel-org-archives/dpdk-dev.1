Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A71606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=FnGk+nSj
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2006E40292;
	Thu, 31 Dec 2026 03:41:31 +0100 (CET)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022101.outbound.protection.outlook.com [40.107.75.101])
 by mails.dpdk.org (Postfix) with ESMTPS id 29BB640232
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:41:29 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OwIt+AFCv0qS43yu3VteJ5TP6Nl8mOJrnvvxCG6Lp7isybEFlBPgYYXhBK0qJ+JZaXknW4/QokJnZEsEglOccFycNfMpWSSkYan3YwZ7RuF6yB+Ftb85mjIqAFghgfH2Z3bKbTOGLc3UMPbdvBGm8MOILjAUCU/+J91K0gEiG6bOyl5Em/UzXH5m/o1dlTURBGeGBzhWmAhey48x+tLNxYvj2LyiV7Wrm6ZWxs9erQ5GlRXt+81pASM0TEJJxOGjLXMNNgAGJugCBCd+xj9ICHUnrBqoaAse38zcCAXarSZ2Xy6OwGJHkF5oGRDX+aSxgSupv63EMCblMAsiotvPWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mORv3Rh8c9bojQpC6dxCxQdsBbpxTH/hToMMnAGT8pY=;
 b=iPi/zvCu6dKpSQQJnCQQjjO+zWdHpAXXPSV4ZQfIvA0/Za+pMk8d1FClDWxG0hFEWMxYAFBQALzLeXekzY59pUZs1Q2z4nHHryzMgIVYyjoHcQmRgo9xV4ciUx2WjOPukiRjUO7NL6PAZqFJhYSr4DqWYVYONwG8cw6rDrmsP8XqlSbm2vKLMapM6TP5JRMAwOi2OSuoNDMq3Q0zi55tGqBfuIH4M/fgPx74bq5a4rq6rvp3WTpzfwFiNGax1wh1MwKg6wXfmPS2xXYHqj1CyzceNi5bTSl726NMB73t8i3ISC1xadJJnAFL3+yUj2aOPdt5PE3viZvVcXf59qbaXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mORv3Rh8c9bojQpC6dxCxQdsBbpxTH/hToMMnAGT8pY=;
 b=FnGk+nSjkfh/qJST6T4kNssveTpeI0n7Du6u0EBshdefioCY+89z9ET9bjb7IOJ/Qu6fqA1KGdQ8KslWRQ16F2VXRsV+3aq69WJUOjwDESDqVDNyl5Vl+qFqyqbJ64z8vBc/vKvUH6F2MMKo2qivhvCYgJHOBkSkg/UoJsfg7DFYzBUYtxDKqG+5PBgUtushVQWlSjlqH91/0A+lejzj8I2q4qKwJOLTJsWv0Khw8EfQf7AWHAYHwaGoWTjuxR8brnzNZqU5Kdg7qBVTWKaC73P3fs7s5aEMDtm4j7II5PBmJSc0dS3GVCMiC9t4LrEUk+RD2L592w3TxE6kKPnSaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by SEZPR06MB7292.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:41:17 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:41:17 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 11/15] net/jmnd2: support basic stats
Date: Thu, 31 Dec 2026 10:39:12 +0800
Message-ID: <20261231023917.245044-12-jayden.tian@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR01CA0088.apcprd01.prod.exchangelabs.com
 (2603:1096:990:55::17) To TY0PR06MB5305.apcprd06.prod.outlook.com
 (2603:1096:400:210::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|SEZPR06MB7292:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a87eaba-6d50-48c0-8519-56a01afd47ea
request-id: f8d43c65-30a2-4c67-3a47-08df66e78b5d
X-MS-Office365-Filtering-Correlation-Id: f8d43c65-30a2-4c67-3a47-08df66e78b5d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|52116014|23010399003|366016|1800799024|260925022911599003|260925021311599003|260925021911599003|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|55112099003|261102123227099003|261021123027099003|261021121427099003|261022115727099003|261022075727099003|261022105027099003|261022113327099003|261021133027099003|261021135927099003|261028144727099003|261021130227099003|261026121527099003|261026130827099003|261026135527099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 0r17thuwZHN9o0x9k8aSrypB2oBULhZfntglF5S9StO3bdJge/S/MvJ45OiM1mjdDiHk6efMMbKhfy2DjgLx7SdK9pAX3YIlNnQDl+q3sTt7R3fF95izU44fH402N4KABj5Gu3+A+RbXOU+YKm/1mD9GObwfj2TzE9ygEhRRDcbW581MH86lZYNDr6qJfYBUp4IHOaTw6QCzNw2IoMRU1k3kYgkVwQguH8xwSgaL/ZgJYVytdiG/DbNzicTsZCaCUTWH+NR9C0WdKQTdIZ4tvAkl+xuLFa508fSjdi6SNkP779/7ZSTV6bHasQnWouc9SdCOQ4m/66natw/7eqX1ckC3kpVIN0pnsJLYsEE6t/5YbN6HSfL42BHd/MbDaTjXB4IXQIf7JIYUqqBT6WjlIc33F7Jem1tpXLpk4sXRadGpmWn2WPg54RoLHrY+IrBNa4gA4YqkUkyn+2g85uH7kQY4nWzupfs6HFgsFMDraBsFTSVwvh1gmKQO3fb6Zf/L7h4fGIGu9uXXWE92i4VlI1pCpfa0UksXkLHnJqAkhdV+RnPwYyCDVkCEgcdaXLuaK8+8tV4WU/IaXdU2AaN1PSmwC/eC6eMXP/K04X3OZeeoeJCj6TyOjr4J4ML5BGjc6sZWZLCiIS0TDkBKf85TqhAfqMBgh6txD3QX8aj08za+cGMG7WGO5kUxO7M2WXRqe8T98H3uYwd19/9JnzDcQdEZYHYqf+Q5dzEhLXwr1PI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(52116014)(23010399003)(366016)(1800799024)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(55112099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021133027099003)(261021135927099003)(261028144727099003)(261021130227099003)(261026121527099003)(261026130827099003)(261026135527099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UHXIIbTjfRzCt6oREZsKH+Jx2Zx28Vde8f/k2DZ2xU+ULc8eOwwkHRCj0PAR?=
 =?us-ascii?Q?NiDAfrk5ClDuFxG2aSwthdtekJMJ9p2pjPhdmbuJXY36EKRISGHuXY3L//ls?=
 =?us-ascii?Q?AxcqIlISabrslNxBhMb0D2KZn6vFNiFF40LDRHNWQq75jTov75VQVomjj9rN?=
 =?us-ascii?Q?99PaZMxaZE4/KAHTcfLd0Me9vXq3TxeIB9eaUJi6N/rhQuUUqTHbKI+lQEVe?=
 =?us-ascii?Q?Nke752Ald7AcRB46A4VkiRS6mJcXsi5/TX4y63Pgfp8O//QQ5eH940uIxJf2?=
 =?us-ascii?Q?6EtQdsAjF2wtnpB964VIhsEPewoZDMNdFaoNW3QdMEmmcKjH1lQh3pDxPD91?=
 =?us-ascii?Q?R7G7VpIv+3+1o8+NmD7eigIPJwe6ClnUXQIJqvRE8h5z/MCfSHIeH37NyzJ+?=
 =?us-ascii?Q?k/Yo8uOHgWRsrTcRIEFxfmKoo/u/HsirXb71f40vjmW+VjVmzWzYsjwAPwxl?=
 =?us-ascii?Q?WK7JQll3vQMkwYOGf3zAu5dsjvFaI7nRxwzQM2LcLNBFbcv7lmJmL6HKAnaj?=
 =?us-ascii?Q?w5Q9SzaEHK4OzwS6rWum97eNenyaO1slOxaxtPu3Wtwhb8MmOvV03STOM4CP?=
 =?us-ascii?Q?rVtEXPwf71ufmFQMs3dzluRLLxY7SQgSy1AGQMRGjtzKr2RsvbtxV5p7Qdh7?=
 =?us-ascii?Q?FtXypOpCt5sQD7ptsoz1e14vHvzcUF/LIx9or/1+ujpsu9zD2jBSm7hDKEt0?=
 =?us-ascii?Q?ysxcgiV84WePA2U+h1YUzIK4+Q3SjON+2+1H1CkFaT4XSNV3gauLfBvCthn4?=
 =?us-ascii?Q?iKHj5v1dXTCB/LXktNtk9ijaPL7V32JF2WdF+7xpd0thsPIlF7nAdIn4UkPb?=
 =?us-ascii?Q?FUlof57L1aW5h6JgjtEeRxmIEk3ILfJnTXbHNdtzWiDM+lQVuV5brFNhrqf/?=
 =?us-ascii?Q?r48mmz3TVwciCOVhXbbJBXDUngRUsMEkNaDe8zBLkMLc6GYQMA+DBbrCflKy?=
 =?us-ascii?Q?6QljntiEFlILhS0i5o45N23cYhWzx8JrnxuGMVH/TMoC7eSNPdTAfpifAVLg?=
 =?us-ascii?Q?/2SOGkJP4DcOwGpJ6aQPf6yH5S15ArFKFF6K9pFoO0PivFOgjDyjbOqkIcq1?=
 =?us-ascii?Q?ikGeivvXAmuMpMZMNBL5g/Gpo38H4kOBPfnYEG/kma70Owv/rvA6++vmw6Pu?=
 =?us-ascii?Q?KGVF0X2vbJZHXU2PV3qJRaCnNatia4qPNx0wEHupwWzWhPzBGkTX2PBi93kl?=
 =?us-ascii?Q?JIkmFkewUXMURFwUIYrzQsaM7o6omDFHBYHmSci7kLsWErO+32lGir5loYgQ?=
 =?us-ascii?Q?3vMssItYoZeCibAXNwHrpY1/0O/EJjGDE96a2Gm0h5Qkj7EfSjxlq0X4AM4R?=
 =?us-ascii?Q?5UCwEPHaJu5wPcSKMxT92mroJyPNev0K32WQA7sjvKSlWfFPFfjSEQbjZLAh?=
 =?us-ascii?Q?TuW8H+AaWgwUVYpwvkBzYJzHjccY2EPE7/asXehtgxnyP3JbJA2Tx9vs6vxy?=
 =?us-ascii?Q?dBoYEFzN9UGQC5Ti5s1hW6AHXND7moSw2EZgVHzlZWZwNBUdcMTXXApIA7Ah?=
 =?us-ascii?Q?Mtz1xxEcOxAlyNyN+oqRWk18RPFgDCK0g7IGJ/rOIPp8Bwkrtyi/YX5055Ew?=
 =?us-ascii?Q?+1zKNyAJuia+LQqwEdQShGGgasO8lKtGcjRsyzg8zJaBIBRp81ba3x9YyZN4?=
 =?us-ascii?Q?XqsEG0MLT79F5oSrHf/ML/Czs/I27tZ9cuQMWIbPRWk6Cd45gPcU2Eur5HMB?=
 =?us-ascii?Q?8cKPq/u03eUWyKOZBWRW/TFo56dGb+9RPJ4Lt2pTgsZIAdbdn/FtZjYCTPgK?=
 =?us-ascii?Q?3b/CBed2g/Ixwf5s+PRk/uAPXOLsqDI=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8d43c65-30a2-4c67-3a47-08df66e78b5d
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:41:17.2453 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sq0PrVsVL8wbYIyvBfM4jg6i4rmzXi1i7pjhlnseyAYZfYqLqd7sl98OWi73p8uUOkeZGE62tHezpP0KYGmfEpC50kk10YMUA3DHxlu2/Q0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB7292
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

Count packets, bytes and errors per queue in software. The number
of dropped packets is read from the device UMB counters, which are
enabled when the port is started.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   1 +
 doc/guides/nics/jmnd2.rst          |  21 ++++-
 drivers/net/jmnd2/jmnd2.h          |   2 +
 drivers/net/jmnd2/jmnd2_ethdev.c   |  15 ++++
 drivers/net/jmnd2/jmnd2_hwrm.c     | 126 +++++++++++++++++++++++++++++
 drivers/net/jmnd2/jmnd2_hwrm.h     |   5 ++
 drivers/net/jmnd2/jmnd2_stats.c    | 118 +++++++++++++++++++++++++++
 drivers/net/jmnd2/jmnd2_stats.h    |  14 ++++
 drivers/net/jmnd2/meson.build      |   1 +
 9 files changed, 302 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/jmnd2/jmnd2_stats.c
 create mode 100644 drivers/net/jmnd2/jmnd2_stats.h

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index aaf0b7b3eb..c5cccdf806 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -10,6 +10,7 @@ Link status event    = Y
 Queue start/stop     = Y
 Scattered Rx         = Y
 CRC offload          = Y
+Stats per queue      = Y
 Multiprocess aware   = Y
 Linux                = Y
 ARMv8                = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index 57c7361dfa..fb4f868b70 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -65,6 +65,7 @@ Features of the JMND2 PMD are:
 - Speed capabilities and link speed configuration
 - Link state information and link status event
 - CRC keeping
+- Basic statistics per queue
 - Multi-process, with the data path only in secondary processes
   (see :ref:`jmnd2_limitations`)
 
@@ -113,6 +114,23 @@ Limitations
 - 32-bit architectures, FreeBSD and Windows are not supported.
 
 
+Statistics
+----------
+
+Port statistics are queried with ``rte_eth_stats_get()``.
+Packet and byte counters, as well as the error counters,
+are accumulated per queue in software by the burst functions.
+Byte counters accumulate ``mbuf->pkt_len`` and do not include the CRC.
+
+The ``imissed`` counter is read from the firmware UMB statistics block of the port.
+The block is allocated when the port starts and released when it stops,
+so ``imissed`` restarts from zero after a stop and start cycle.
+If the allocation fails, ``imissed`` is not reported.
+
+``rte_eth_stats_reset()`` clears the per queue counters and,
+in the primary process, the UMB block.
+
+
 Configuration
 -------------
 
@@ -210,7 +228,8 @@ with a YunbaoFengchi\ |reg| 2.0 NIC adapter.
       Port MAC Address       Name         Driver         Status   Link
       0    56:48:4D:47:42:AD 0000:8a:00.1 jmnd2_pci      up       200 Gbps
 
-#. Run the traffic::
+#. Run the traffic and read the counters::
 
       testpmd> start
+      testpmd> show port stats 0
       testpmd> stop
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index 17a3d7d200..dc308e7574 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -217,6 +217,8 @@ struct jmnd2_priv {
 	uint8_t link_status;
 	struct jmnd2_vport_info vport_info;
 
+	bool dev_umb_stats_enable;
+	uint16_t dev_umb_stats_group_id;
 	uint8_t last_event_path_seq;
 	uint8_t msix_en; /* MSI-X enable bit of the MSI-X capability */
 	/*
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index 882c1c23e5..b67a048ffb 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -34,6 +34,7 @@
 #include "jmnd2_common.h"
 #include "jmnd2_common_chl.h"
 #include "jmnd2_hwrm.h"
+#include "jmnd2_stats.h"
 
 /* Vector value used to disable MSI for queue. */
 #define JMND2_MSI_NO_VECTOR 0xFFFF
@@ -700,6 +701,11 @@ jmnd2_dev_stop_internal(struct rte_eth_dev *dev)
 	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
 	struct rte_eth_link link;
 
+	if (priv->dev_umb_stats_enable) {
+		(void)jmnd2_hwrm_clear_dev_umb_stats(priv);
+		(void)jmnd2_hwrm_disable_dev_umb_stats(priv);
+	}
+
 	for (i = 0; i < dev->data->nb_rx_queues; i++) {
 		if (dev->data->rx_queue_state[i] != RTE_ETH_QUEUE_STATE_STARTED)
 			continue;
@@ -806,6 +812,7 @@ jmnd2_dev_start(struct rte_eth_dev *dev)
 {
 	int ret;
 	uint16_t i;
+	uint16_t group_id = 0;
 	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
@@ -840,6 +847,12 @@ jmnd2_dev_start(struct rte_eth_dev *dev)
 		goto failed;
 	}
 
+	ret = jmnd2_hwrm_enable_dev_umb_stats(hw, &group_id);
+	if (ret == 0) {
+		hw->dev_umb_stats_group_id = group_id;
+		hw->dev_umb_stats_enable = true;
+	}
+
 	dev->data->scattered_rx = jmnd2_get_rx_scattered(dev);
 	jmnd2_set_rxtx_funcs(dev);
 	/*
@@ -1221,6 +1234,8 @@ static const struct eth_dev_ops jmnd2_eth_ops = {
 	.dev_set_link_down = jmnd2_dev_set_link_down,
 	.dev_close = jmnd2_dev_close,
 	.link_update = jmnd2_link_update,
+	.stats_get = jmnd2_stats_get,
+	.stats_reset = jmnd2_stats_reset,
 	.dev_infos_get = jmnd2_infos_get,
 	.rx_queue_start = jmnd2_rx_queue_start,
 	.rx_queue_stop = jmnd2_rx_queue_stop,
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.c b/drivers/net/jmnd2/jmnd2_hwrm.c
index e9e8a6bbce..f32d5c55df 100644
--- a/drivers/net/jmnd2/jmnd2_hwrm.c
+++ b/drivers/net/jmnd2/jmnd2_hwrm.c
@@ -131,6 +131,132 @@ int jmnd2_hwrm_set_dev_qp_num(struct jmnd2_priv *hw, uint32_t qp_num)
 				 hw->dev_attr.vnic_id, qp_num);
 }
 
+int
+jmnd2_hwrm_enable_dev_umb_stats(struct jmnd2_priv *hw, uint16_t *group_id)
+{
+	uint32_t sfi = (uint32_t)hw->dev_attr.vnic_id;
+	struct jmnd_dev_umb_stats_output_para output_para = {0};
+	uint32_t cmd_in_size = sizeof(struct jmnd_cmd_input_header) + sizeof(sfi);
+	uint32_t expect_out_size = sizeof(struct jmnd_cmd_output_header) + sizeof(output_para);
+	uint32_t out_size = expect_out_size;
+	struct jmnd_cmd_input_header *cmd_in = hw->cmd_mem.cmd_in_mem;
+	struct jmnd_cmd_output_header *cmd_out = hw->cmd_mem.cmd_out_mem;
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_INIT_LOG(ERR, "invalid cmd buffer (in_null=%d, out_null=%d)",
+			       cmd_in == NULL, cmd_out == NULL);
+		return -EINVAL;
+	}
+
+	cmd_in->command_id = JMND_OPC_DEV_ENABLE_UMB_STATS;
+	cmd_in->command_op = 0;
+	memcpy(jmnd_cmd_in_data(cmd_in), &sfi, sizeof(sfi));
+
+	ret = jmnd2_cmd_send_bcr(hw->pub_data->cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_INIT_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+			cmd_in->command_id, cmd_in->command_op, ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	if (out_size < expect_out_size) {
+		JMND2_INIT_LOG(ERR, "cmd %u short response: out_size=%u expect=%u",
+			       cmd_in->command_id, out_size, expect_out_size);
+		return -EBADMSG;
+	}
+
+	memcpy(&output_para, jmnd_cmd_out_data(cmd_out), sizeof(output_para));
+
+	*group_id = output_para.group_id;
+
+	return 0;
+}
+
+int
+jmnd2_hwrm_disable_dev_umb_stats(struct jmnd2_priv *hw)
+{
+	int ret;
+	uint32_t sfi = (uint32_t)hw->dev_attr.vnic_id;
+
+	ret = jmnd2_cmd_set_dev_data(hw->pub_data->cmd_channel,
+				    hw->cmd_mem.cmd_in_mem, hw->cmd_mem.cmd_out_mem,
+				    JMND_OPC_DEV_DISABLE_UMB_STATS, 0,
+				    (void *)&sfi, sizeof(sfi));
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port=%u disable_dev_umb_stats failed!", hw->dev_port);
+		return ret;
+	}
+
+	hw->dev_umb_stats_group_id = 0;
+	hw->dev_umb_stats_enable = false;
+	JMND2_INIT_LOG(DEBUG, "port=%u disable_dev_umb_stats success!", hw->dev_port);
+	return ret;
+}
+
+int
+jmnd2_hwrm_clear_dev_umb_stats(struct jmnd2_priv *hw)
+{
+	int ret;
+	uint32_t sfi = (uint32_t)hw->dev_attr.vnic_id;
+
+	ret = jmnd2_cmd_set_dev_data(hw->pub_data->cmd_channel,
+				    hw->cmd_mem.cmd_in_mem, hw->cmd_mem.cmd_out_mem,
+				    JMND_OPC_CLEAR_DEV_UMB_STATS, 0,
+				    (void *)&sfi, sizeof(sfi));
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port=%u clear_dev_umb_stats failed", hw->dev_port);
+		return ret;
+	}
+
+	JMND2_INIT_LOG(DEBUG, "port=%u clear_dev_umb_stats success!", hw->dev_port);
+	return ret;
+}
+
+int
+jmnd2_hwrm_get_port_umb_stats(struct jmnd2_priv *hw, struct jmnd_umb_stats *umb_stats)
+{
+	struct jmnd_queue_umb_stats_input_para input_para = {
+		.qp_id = 0,
+		.sfi = hw->dev_attr.vnic_id,
+	};
+	uint32_t cmd_in_size = sizeof(struct jmnd_cmd_input_header) + sizeof(input_para);
+	uint32_t expect_out_size = sizeof(struct jmnd_cmd_output_header) + sizeof(*umb_stats);
+	uint32_t out_size = expect_out_size;
+	struct jmnd_cmd_input_header *cmd_in = hw->cmd_mem.cmd_in_mem;
+	struct jmnd_cmd_output_header *cmd_out = hw->cmd_mem.cmd_out_mem;
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_INIT_LOG(ERR, "invalid cmd buffer (in_null=%d, out_null=%d)",
+			       cmd_in == NULL, cmd_out == NULL);
+		return -EINVAL;
+	}
+
+	cmd_in->command_id = JMND_OPC_GET_DEV_UMB_STATS;
+	cmd_in->command_op = 0;
+	memcpy(jmnd_cmd_in_data(cmd_in), &input_para, sizeof(input_para));
+
+	ret = jmnd2_cmd_send_bcr(hw->pub_data->cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_INIT_LOG(ERR, "port=%u get_dev_umb_stats failed, ret=%d, status=%d",
+			       hw->dev_port, ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	if (out_size < expect_out_size) {
+		JMND2_INIT_LOG(ERR, "port=%u get_dev_umb_stats short response: %u < %u",
+			       hw->dev_port, out_size, expect_out_size);
+		return -EBADMSG;
+	}
+
+	memcpy(umb_stats, jmnd_cmd_out_data(cmd_out), sizeof(*umb_stats));
+
+	return 0;
+}
+
 int
 jmnd2_hwrm_set_cacheline_size(struct jmnd2_priv *hw, uint16_t size)
 {
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.h b/drivers/net/jmnd2/jmnd2_hwrm.h
index 9b4662dea0..bb9a00e15e 100644
--- a/drivers/net/jmnd2/jmnd2_hwrm.h
+++ b/drivers/net/jmnd2/jmnd2_hwrm.h
@@ -16,5 +16,10 @@ int jmnd2_hwrm_set_dev_status(struct jmnd2_priv *priv, uint32_t dev_status);
 int jmnd2_hwrm_set_dev_qp_num(struct jmnd2_priv *hw, uint32_t qp_num);
 int jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type);
 
+int jmnd2_hwrm_enable_dev_umb_stats(struct jmnd2_priv *hw, uint16_t *group_id);
+int jmnd2_hwrm_disable_dev_umb_stats(struct jmnd2_priv *hw);
+int jmnd2_hwrm_clear_dev_umb_stats(struct jmnd2_priv *hw);
+int jmnd2_hwrm_get_port_umb_stats(struct jmnd2_priv *hw, struct jmnd_umb_stats *umb_stats);
+
 int jmnd2_hwrm_set_cacheline_size(struct jmnd2_priv *hw, uint16_t size);
 #endif
diff --git a/drivers/net/jmnd2/jmnd2_stats.c b/drivers/net/jmnd2/jmnd2_stats.c
new file mode 100644
index 0000000000..d01caaddc3
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_stats.c
@@ -0,0 +1,118 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include <errno.h>
+#include <stdbool.h>
+#include <stdint.h>
+
+#include <rte_eal.h>
+
+#include "jmnd2.h"
+#include "jmnd2_hwrm.h"
+#include "jmnd2_stats.h"
+
+#define JMND2_DEV_UMB_STATS_GROUP_CNT 512
+#define JMND2_VALID_UMB_GROUP_ID(group_id)				\
+	((group_id) < JMND2_DEV_UMB_STATS_GROUP_CNT)
+
+/* UMB counters are read through the command channel, owned by the primary process. */
+static inline bool
+jmnd2_umb_stats_avail(const struct jmnd2_priv *hw)
+{
+	return rte_eal_process_type() == RTE_PROC_PRIMARY && hw->dev_umb_stats_enable &&
+	       JMND2_VALID_UMB_GROUP_ID(hw->dev_umb_stats_group_id);
+}
+
+int
+jmnd2_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats,
+		struct eth_queue_stats *qstats)
+{
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	unsigned int i;
+
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		struct jnet_queue *jq = dev->data->tx_queues[i];
+		const struct jnet_tx *txq;
+
+		if (jq == NULL)
+			continue;
+		txq = &jq->txq;
+
+		stats->opackets += txq->stats.packets;
+		stats->obytes += txq->stats.bytes;
+		stats->oerrors += txq->stats.errors;
+
+		if (qstats != NULL) {
+			qstats[i].q_opackets = txq->stats.packets;
+			qstats[i].q_obytes = txq->stats.bytes;
+		}
+	}
+
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		struct jnet_queue *jq = dev->data->rx_queues[i];
+		const struct jnet_rx *rxq;
+
+		if (jq == NULL)
+			continue;
+		rxq = &jq->rxq;
+
+		stats->ipackets += rxq->stats.packets;
+		stats->ibytes += rxq->stats.bytes;
+		stats->ierrors += rxq->stats.errors;
+
+		if (qstats != NULL) {
+			qstats[i].q_ipackets = rxq->stats.packets;
+			qstats[i].q_ibytes = rxq->stats.bytes;
+		}
+	}
+
+	stats->rx_nombuf = dev->data->rx_mbuf_alloc_failed;
+
+	if (jmnd2_umb_stats_avail(hw)) {
+		struct jmnd_umb_stats umb_stats = { 0 };
+
+		if (jmnd2_hwrm_get_port_umb_stats(hw, &umb_stats) == 0)
+			stats->imissed = umb_stats.rx_drop_pkt;
+	}
+
+	return 0;
+}
+
+int
+jmnd2_stats_reset(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	uint16_t i;
+	int ret = 0;
+
+	for (i = 0; i < dev->data->nb_tx_queues; i++) {
+		struct jnet_queue *jq = dev->data->tx_queues[i];
+		struct jnet_tx *txq;
+
+		if (jq == NULL)
+			continue;
+		txq = &jq->txq;
+		txq->stats.packets = 0;
+		txq->stats.bytes = 0;
+		txq->stats.errors = 0;
+	}
+
+	for (i = 0; i < dev->data->nb_rx_queues; i++) {
+		struct jnet_queue *jq = dev->data->rx_queues[i];
+		struct jnet_rx *rxq;
+
+		if (jq == NULL)
+			continue;
+		rxq = &jq->rxq;
+		rxq->stats.packets = 0;
+		rxq->stats.bytes = 0;
+		rxq->stats.errors = 0;
+	}
+
+	if (jmnd2_umb_stats_avail(hw) &&
+	    jmnd2_hwrm_clear_dev_umb_stats(hw) != 0)
+		ret = -EIO;
+
+	return ret;
+}
diff --git a/drivers/net/jmnd2/jmnd2_stats.h b/drivers/net/jmnd2/jmnd2_stats.h
new file mode 100644
index 0000000000..f8eeeabe7a
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_stats.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_STATS_H_
+#define _JMND2_STATS_H_
+
+#include <ethdev_driver.h>
+#include <rte_ethdev.h>
+
+int jmnd2_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats,
+		struct eth_queue_stats *qstats);
+int jmnd2_stats_reset(struct rte_eth_dev *dev);
+#endif
diff --git a/drivers/net/jmnd2/meson.build b/drivers/net/jmnd2/meson.build
index e5355dd203..c94c6eb895 100644
--- a/drivers/net/jmnd2/meson.build
+++ b/drivers/net/jmnd2/meson.build
@@ -16,4 +16,5 @@ sources = files(
         'jmnd2_hwrm.c',
         'jmnd2_logs.c',
         'jmnd2_rxtx.c',
+        'jmnd2_stats.c',
 )
-- 
2.43.0

