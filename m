Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F02D606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=ROPsoOJe
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 379D14024B;
	Thu, 31 Dec 2026 03:42:01 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023128.outbound.protection.outlook.com
 [40.107.44.128])
 by mails.dpdk.org (Postfix) with ESMTPS id B573440238
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:41:59 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nq4r865UT0l7NulRgMxpjOcmNPMkoKCYNetagG9uZLM18m4E2nsLJmAjVNRK2o6aVIASmjVDDOAY9qAmQCrw3MX1kSGQzXZFf/hpicwvLQFrO8tl6NBqJdWRe4vZzktNlP/kzOlZ1SlBr2oO3Iq6S6ljaccXLWYbff9ZOwctAW4M+16vSS3YqjYi9iM1U/VRohEXBNuk/TZF5Zd7lHuKbSCpDeKORM0I5Djfo4c+MSDM/Prd8BzzSYYmB/IhGePloC/rn88h46eSa+TZQfEZh5JqGD4P1yJm5fs9rJzR+4v32ozns9kSoh0TVbgIc1S4pvUz4v5O3fRrWtV5pMExOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ycqBH+usFBNjm4g1KUKTdISW2eQ67aW703B8zP4YlDE=;
 b=keWwh4iDZj+J09JQ2a0gD0XRypra0ljSDyo1t2AuiNOXAkirLSKWcyKQHJF7jxM5FEYCANYuDqs9hf/IRRaWsCryucU6QXs1+x6KxX03PEMiQvF9jDRaoRWftGpzTtcDvSfDCIuwLaAZkT3e7hfMcGvvQ8rW+eKvoEx7Jkv7z99QYdkG+G7EET4RUpR+f+6S2iNJsTZ6cU41WXd9JEX2XZ8IqblUZ0uZVkoyqSHLqI8y99b942Bo6hKU7A65NKlPY9wFdKVUt4R2gIZ5hRrgs5r+wYV0yLDyJ9aGzyil/fKZibNfUJkYlBinEwQsyc5zl8VHqpYKxrk2WTwLggbSLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ycqBH+usFBNjm4g1KUKTdISW2eQ67aW703B8zP4YlDE=;
 b=ROPsoOJe5bmWpGT7qOYDmj05eTiJEjOE2jU3U8XxbNCgtpmDEyLiYNEedfdNND4e6r2KoN1S7XwDJ+dtzQ7TxtdxYeWY0I/vavvsLifpOW3+Ef5w9em4SzOLOjKbe5kP7Tcg6QyqUyJfR9a3ousoA29e4HWgOZIVCZqa5tq9YyA24dEqPuRsTio87InuGBKhOAzrasZU5B1sZGzN7iiKi6c2uS7xwtJQISME+5p+o7yiKjCOflJ7ruo39BqSfmSWsWJDAjBuI1CrB6ctDffB5V5K9gSc47u6sRMZWjzpv3EX3vETe4tv31FQW7ny4QBZX8tNwz8Xk6ez5gBqfRZHqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by TYZPR06MB6990.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:41:54 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:41:54 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 15/15] net/jmnd2: support descriptor status and info queries
Date: Thu, 31 Dec 2026 10:39:16 +0800
Message-ID: <20261231023917.245044-16-jayden.tian@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR01CA0086.apcprd01.prod.exchangelabs.com
 (2603:1096:990:55::11) To TY0PR06MB5305.apcprd06.prod.outlook.com
 (2603:1096:400:210::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|TYZPR06MB6990:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e90bb5b-5440-490a-8124-a7e315cebf20
request-id: c00ca74b-3485-4ea1-2974-08df66e7a160
X-MS-Office365-Filtering-Correlation-Id: c00ca74b-3485-4ea1-2974-08df66e7a160
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|52116014|376014|366016|23010399003|1800799024|56012099006|6133799003|55112099003|22082099003|18002099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|261022105027099003|261021135927099003|261026121527099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: EZnbOkLlgIvSCA7jBQwvY13uACn09gX3bSsWmojS/VvhSv8g4DwuBgKKpczWGWBFPq2+cmyZT7qzEXufw2/7xbwpQNiOUwS4e4BJFW/aUUp+gqWCbtkUrUODkRBvpNmWq+pji5d1FFqboEAGNzNXIfqoYX/GZY2j5o/KN7mGEft2butqgvvACdGBNLO3mDPwZZ8QAE8EbXfolmkbwb/g2Z62kxSDeFbvb5s1G/JyJU/ZTDXbyJyUOPY13XJhpo/ZQqWoI1s8aJrw9AQBQQ6TlaKudaKlv/pFrPogk4iixSkiWy9MMQ25F+XlsGkIV3ARoliDRsmy+f5nGsX5jyPznecFfApU3rkIzgHhiybFtqiIXFz0PyWH/Gu/ZsymhqKzNu8EX4Gy/K9wQm1ufvQfXpIw1LeOkHf6BSUI9as6G+XJDN3QUTvteAtL0bGd2VYvGZspN7Gnt+ZKcJR3YMjB1HcXqvl6pBILd/88nxyVXiI5kJKlsUHTnHggyc/DpuPbb3OrSqfCnnHeFZzW5O1b91xmI/ZSBh/29R0T2yZ1DtOZZUyUvon7/eJb/ZFrqPoDQNSGSepZ9+gWgLvKY6Ex8RSyJ5Pm/WVBa+n8ccpx0ntg9wznl2pZ6VUfpWViUEs+8S4pSD1Hao3RFPiEiGg44vl3fDh2WBWFFP41QloUmJQK4cXI8Ph1IC2m4Mh1By3risE/JxxzRC27w1Ojb+NYOMFc9NqtyIudVHmZssIN+Us=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(52116014)(376014)(366016)(23010399003)(1800799024)(56012099006)(6133799003)(55112099003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021135927099003)(261026121527099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GI1OXnCoVOWrvEy0G+Ce1o3Ns4+jNVaGwrewVPXK6vIWR9Zd/ROAUA4phwey?=
 =?us-ascii?Q?XE99hsWb/Dv69ORX+giXB7WdYa+biwdrFpzR0lx8WbuO2UHj+6ZO73rkkIFI?=
 =?us-ascii?Q?1cNZAuyT3hSk2U3DmJrxvvE0gY8pBGaqU3FHUC81/1BgHEt0tRlsWeMhj459?=
 =?us-ascii?Q?jzncGDHV8X+QzMejj+X4X9OTJ/jU0mgWRweSwNUbhjzhkxIeg84vkqOhgo2h?=
 =?us-ascii?Q?kEIXeULJSNLZO0bqBKT3KFlQcPFPqDFRrDuauqhc5tRtR/3U/UYGrRuZc4NU?=
 =?us-ascii?Q?w+Svle8DvJh/DVR0StIxKdQUyGevX9NkjNbBTm7uK+XgT5htH39dd3fQzzqy?=
 =?us-ascii?Q?PwTVujER0lUo1kKGxdTR3W6y/LBeWX883OCG4pxx0j6Ng4nJZD9WCdZIVpid?=
 =?us-ascii?Q?UE3Yh5tWKF6EPWjL79EtTnYO3ZwFF0tzWIKm8uM42HTlGgzhbewrC7vigabH?=
 =?us-ascii?Q?UMX8xXmz1FwSyn/cWe9mYj2tWkdJFSlmqcc9ytPpGtMNGZUKTE8xYX5pCcNK?=
 =?us-ascii?Q?5e02OSdqGWqkMBUCrIh+osbmhfxr+UYxzYVzdFkNSvzyf0NQnAv+Gc8iuyiH?=
 =?us-ascii?Q?3gHYMSvGatLh05Wt2WqPkfuhElVDI7aWWw0Xibb+E6tuOan3BQEPSgfKTdVx?=
 =?us-ascii?Q?dvt0iLvi2PnYaPe/S4iHnRyoHok/GCKLnYlvvi1VmPhyuZKe3ANycjPzpubQ?=
 =?us-ascii?Q?TMtRy4i+lJuV9SNDgavHHE7aPnktlkPi3CTSWS57/uFRpha+I8UsEYeVTvN3?=
 =?us-ascii?Q?H+c/Ym+Kr4/0K+Q0pglTH1aJLrt+49jI/SAaTeRM8TnvVdsFqs/3zwObjIAc?=
 =?us-ascii?Q?87+emP05r+zw7q+rH9WNl5f253QLwzDxZo+M68r9Z+mZ5Ex7/rDJJ0JW2zRA?=
 =?us-ascii?Q?h7h2nFzHQbjRQr9xSqGj17WA1bZ/0XBm1Pbw3LUZwPJyCca6tQHtycLuLK7U?=
 =?us-ascii?Q?eeUcQ3/ctqEMpcPKvOJjInC64hwzAlJ8Z3T1mHE74PojG/HRjUEvYX5op75N?=
 =?us-ascii?Q?MhHWYBdpYQ/SRKjIutIamv/3o7rTQdtQ0Yk2MokBV1Q4IVm4UV5l5+LY2i4M?=
 =?us-ascii?Q?yJzTs9lfakWNb3lVRv1ppgA5eCS7zjVOsZYmu7Qi18gReqPS6YhZLlLaRZl7?=
 =?us-ascii?Q?31Uv/6lX4OZj6JlejwWCFFqv1qYtKyF6rLpwgUykhYC4bGadO2M98ouM/UJ7?=
 =?us-ascii?Q?qcSGhW68E/lqqbRUFr8Ly6muO5zrvMUSnweeW9MSS6dphCcWoCqsmbrveuz8?=
 =?us-ascii?Q?Pp1sAhQBfR3BKCjnjaKWFRURGuww0ERFZOhfPPinrckI6cMNfU1RBTj4xwmR?=
 =?us-ascii?Q?2uV6WrHhzzJJ3ttDcfFBGGff744aNuagvmhlprhBHvRyoRbUk1kShxil6dBC?=
 =?us-ascii?Q?oU4ZxvGfTa5rVH5+xHj6SYGluZxgb5p227+DXGac6aC93M1v3Dm7btHZTVEX?=
 =?us-ascii?Q?H8HK6560CisoQbuPBf8EyWjx4MxN9DDYA1z7o8X7zDTnSASSVTON2rLjzUYa?=
 =?us-ascii?Q?MvbUOF6BHmUjH8aZXRoIBVtdCkvJIJ3g+sj2eTl8kklp6c1K6krv4zraFsMn?=
 =?us-ascii?Q?X2k1vjgnE/cM+DKRsBumE0LCFkUz0FYnSxqSTDKA5Qg9QtI4rKu80q56b6ZM?=
 =?us-ascii?Q?4ZJNSptiZu8OZRJ7rX9qrbkTowUFjTYoeK/ENIeI/zK/9ybBqowCa2T/PVlN?=
 =?us-ascii?Q?HIAnKW+inXAy8QI22NkkfSbzcS3Fozv2rfydBm7e4pgdMz7m4rVkKsUzcVr+?=
 =?us-ascii?Q?P0jfS+LuGDX2OAmBi36cvz04jCeR/tI=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c00ca74b-3485-4ea1-2974-08df66e7a160
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:41:54.2196 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3KbH3HyQZD/vs4QdvcWtRsjFfVQY3GcQYjkl3cL611g7SdEYfBFSc0gtRAoRhaXvZzMtILjIRdkMIrWXGo5ACIGS0xnxIf22K6dgxr4Xv4k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB6990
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

Add Rx queue count and Rx/Tx descriptor status.

Report the Rx/Tx queue configuration and the name of the burst
function in use.

Report the firmware version read from the common configuration
space at probe.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   3 +
 doc/guides/nics/jmnd2.rst          |   8 ++
 drivers/net/jmnd2/jmnd2.h          |   2 +
 drivers/net/jmnd2/jmnd2_ethdev.c   |  28 +++++
 drivers/net/jmnd2/jmnd2_rxtx.c     | 160 +++++++++++++++++++++++++++++
 drivers/net/jmnd2/jmnd2_rxtx.h     |  13 +++
 6 files changed, 214 insertions(+)

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index c5dbd0d9f3..0fae027235 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -8,6 +8,7 @@ Speed capabilities   = Y
 Link speed configuration = Y
 Link status event    = Y
 Queue start/stop     = Y
+Burst mode info      = Y
 MTU update           = Y
 Scattered Rx         = Y
 Promiscuous mode     = Y
@@ -19,7 +20,9 @@ RSS key update       = Y
 RSS reta update      = Y
 CRC offload          = Y
 Packet type parsing  = Y
+Descriptor status    = Y
 Stats per queue      = Y
+FW version           = Y
 Multiprocess aware   = Y
 Linux                = Y
 ARMv8                = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index bed243e8ba..8355e5aa59 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -61,6 +61,7 @@ Features of the JMND2 PMD are:
 
 - Multiple Tx and Rx queues
 - Queue start/stop
+- Burst mode information
 - Scattered Rx and multi-segment Tx
 - Jumbo frames up to 10218 bytes of MTU
 - MTU update
@@ -72,7 +73,9 @@ Features of the JMND2 PMD are:
 - RETA update
 - CRC keeping
 - Packet type parsing
+- Rx/Tx descriptor status
 - Basic statistics per queue
+- Firmware version
 - Multi-process, with the data path only in secondary processes
   (see :ref:`jmnd2_limitations`)
 
@@ -100,6 +103,8 @@ Limitations
     starting the port starts every configured queue.
   - The requested number of descriptors is clamped to the firmware limit
     and rounded up to a power of two.
+    The effective value can be read back with ``rte_eth_rx_queue_info_get()``
+    and ``rte_eth_tx_queue_info_get()``.
 
 - MTU:
 
@@ -202,6 +207,9 @@ Supported Firmware Versions
 
 The PMD requires firmware version 10.1.27 or later.
 
+The running firmware version can be queried with ``rte_eth_dev_fw_version_get()``
+(or ``show port info`` in testpmd).
+
 
 Supported Hardware Offloads
 ---------------------------
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index e04a992233..ba689caced 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -37,6 +37,8 @@
 			 RTE_ETH_LINK_SPEED_100G | \
 			 RTE_ETH_LINK_SPEED_25G)
 
+#define JMND_FW_VERSION_LEN 32
+
 #define JMND2_DEV_PRIVATE(priv) ((struct jmnd2_priv *)priv)
 
 /* QSIZE: number of ring descs */
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index 7aea55dfbc..dfc9aa3885 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -2131,6 +2131,26 @@ jmnd2_mc_mac_addr_list_set(struct rte_eth_dev *dev, struct rte_ether_addr *mc_ad
 	return ret;
 }
 
+static int
+jmnd2_fw_version_get(struct rte_eth_dev *dev, char *fw_ver, size_t fw_size)
+{
+	char version[JMND_FW_VERSION_LEN];
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	snprintf(version, JMND_FW_VERSION_LEN, "%u.%u.%u", priv->fw_ver_major,
+		 priv->fw_ver_minor, priv->fw_revision);
+
+	size_t size = strnlen(version, sizeof(version)) + 1;
+
+	if (fw_size < size)
+		return size;
+
+	if (fw_ver != NULL)
+		strlcpy(fw_ver, version, fw_size);
+
+	return 0;
+}
+
 static const struct eth_dev_ops jmnd2_eth_ops = {
 	.dev_configure = jmnd2_dev_configure,
 	.dev_start = jmnd2_dev_start,
@@ -2156,10 +2176,15 @@ static const struct eth_dev_ops jmnd2_eth_ops = {
 	.rx_queue_release = jmnd2_rx_queue_release,
 	.tx_queue_setup = jmnd2_tx_queue_setup,
 	.tx_queue_release = jmnd2_tx_queue_release,
+	.rx_burst_mode_get = jmnd2_rx_burst_mode_get,
+	.tx_burst_mode_get = jmnd2_tx_burst_mode_get,
 	.mac_addr_set = jmnd2_default_mac_addr_set,
 	.mac_addr_add = jmnd2_mac_addr_add,
 	.mac_addr_remove = jmnd2_mac_addr_remove,
 	.set_mc_addr_list = jmnd2_mc_mac_addr_list_set,
+	.rxq_info_get = jmnd2_rxq_info_get,
+	.txq_info_get = jmnd2_txq_info_get,
+	.fw_version_get = jmnd2_fw_version_get,
 	.reta_update = jmnd2_rss_reta_update,
 	.reta_query = jmnd2_rss_reta_query,
 	.rss_hash_update = jmnd2_rss_hash_update,
@@ -2386,6 +2411,9 @@ jmnd2_dev_init(struct rte_eth_dev *eth_dev, void *params)
 	struct jmnd2_vport_info *vport = &priv->vport_info;
 
 	eth_dev->dev_ops = &jmnd2_eth_ops;
+	eth_dev->rx_queue_count = jmnd2_rx_queue_count;
+	eth_dev->rx_descriptor_status = jmnd2_rx_descriptor_status;
+	eth_dev->tx_descriptor_status = jmnd2_tx_descriptor_status;
 
 	if (rte_eal_process_type() == RTE_PROC_SECONDARY) {
 		jmnd2_set_rxtx_funcs(eth_dev);
diff --git a/drivers/net/jmnd2/jmnd2_rxtx.c b/drivers/net/jmnd2/jmnd2_rxtx.c
index a4cf394964..a0f931659e 100644
--- a/drivers/net/jmnd2/jmnd2_rxtx.c
+++ b/drivers/net/jmnd2/jmnd2_rxtx.c
@@ -638,6 +638,56 @@ static const alignas(RTE_CACHE_LINE_SIZE) uint32_t jmnd2_ptype_table[0x360] = {
 		     RTE_PTYPE_INNER_L4_FRAG,
 };
 
+static const struct {
+	eth_rx_burst_t pkt_burst;
+	const char *info;
+} jmnd2_rx_burst_info[] = {
+	{jmnd2_recv_pkts,		"Scalar"},
+};
+
+int
+jmnd2_rx_burst_mode_get(struct rte_eth_dev *dev, uint16_t queue_id __rte_unused,
+			struct rte_eth_burst_mode *mode)
+{
+	eth_rx_burst_t pkt_burst = dev->rx_pkt_burst;
+	size_t i;
+
+	for (i = 0; i < RTE_DIM(jmnd2_rx_burst_info); i++) {
+		if (pkt_burst == jmnd2_rx_burst_info[i].pkt_burst) {
+			strlcpy(mode->info, jmnd2_rx_burst_info[i].info,
+				sizeof(mode->info));
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+
+static const struct {
+	eth_tx_burst_t pkt_burst;
+	const char *info;
+} jmnd2_tx_burst_info[] = {
+	{jmnd2_xmit_pkts,		"Scalar"},
+};
+
+int
+jmnd2_tx_burst_mode_get(struct rte_eth_dev *dev, uint16_t queue_id __rte_unused,
+			struct rte_eth_burst_mode *mode)
+{
+	eth_tx_burst_t pkt_burst = dev->tx_pkt_burst;
+	size_t i;
+
+	for (i = 0; i < RTE_DIM(jmnd2_tx_burst_info); i++) {
+		if (pkt_burst == jmnd2_tx_burst_info[i].pkt_burst) {
+			strlcpy(mode->info, jmnd2_tx_burst_info[i].info,
+				sizeof(mode->info));
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+
 void
 jmnd2_init_jq_ring(struct rte_eth_dev *dev, uint16_t queue_idx)
 {
@@ -1033,6 +1083,42 @@ jmnd2_hw_queues_manage(struct rte_eth_dev *eth_dev, uint16_t cmd_id,
 	return ret;
 }
 
+void
+jmnd2_rxq_info_get(struct rte_eth_dev *dev, uint16_t queue_id, struct rte_eth_rxq_info *qinfo)
+{
+	struct jnet_queue *jq = dev->data->rx_queues[queue_id];
+	struct jnet_rx *rxq = &jq->rxq;
+
+	qinfo->mp = rxq->mpool;
+
+	/*
+	 * If there are no available Rx buffer descriptors, incoming packets
+	 * are always dropped by hardware.
+	 */
+	qinfo->conf.rx_drop_en = 1;
+	qinfo->conf.rx_free_thresh = rxq->rx_free_thresh;
+	qinfo->conf.rx_deferred_start = rxq->rx_deferred_start;
+	qinfo->scattered_rx = dev->data->scattered_rx;
+	qinfo->rx_buf_size = rte_pktmbuf_data_room_size(rxq->mpool) - RTE_PKTMBUF_HEADROOM;
+	qinfo->conf.offloads = dev->data->dev_conf.rxmode.offloads;
+	qinfo->nb_desc = jq->que_nentries;
+}
+
+void
+jmnd2_txq_info_get(struct rte_eth_dev *dev, uint16_t queue_id, struct rte_eth_txq_info *qinfo)
+{
+	struct jnet_queue *jq = dev->data->tx_queues[queue_id];
+	struct jnet_tx *txq = &jq->txq;
+
+	qinfo->nb_desc = jq->que_nentries;
+	qinfo->conf.tx_deferred_start = txq->tx_deferred_start;
+	qinfo->conf.offloads = txq->offloads;
+	qinfo->conf.tx_thresh.pthresh = 0;
+	qinfo->conf.tx_thresh.hthresh = 0;
+	qinfo->conf.tx_thresh.wthresh = 0;
+	qinfo->conf.tx_free_thresh = txq->tx_free_thresh;
+}
+
 int
 jmnd2_rx_queue_setup(struct rte_eth_dev *dev, uint16_t rx_queue_id,
 		     uint16_t nb_rx_desc, unsigned int socket_id,
@@ -1356,6 +1442,80 @@ jmnd2_tx_queue_stop(struct rte_eth_dev *eth_dev, uint16_t tx_qid)
 	return 0;
 }
 
+int
+jmnd2_rx_queue_count(void *rx_queue)
+{
+	uint16_t used_idx, next_buf_id, id, step, bd_type;
+	volatile struct jmnd2_rq_cqe_32B *cqe;
+	struct jnet_queue *jq = rx_queue;
+	uint16_t bd_size = 0;
+	uint16_t wrap_cnt = jq->cq_wrap_cnt;
+	uint16_t max_loops = jq->cq_nentries;
+	uint32_t count = 0;
+
+	cqe = jq->rxq.cq_ring_addr;
+	used_idx = jq->cq_cons_idx;
+	next_buf_id = jq->rxq.next_buf_id;
+	while (max_loops-- > 0 && cqe[used_idx].wrap_counter == wrap_cnt) {
+		bd_type = get_rq_cqe_type_size(&cqe[used_idx], &bd_size);
+		if (unlikely(bd_type == JMND2_CQE_TYPE_INVALID))
+			return count;
+		step = (bd_size == CQE_SIZE_64B) ? 2 : 1;
+		if (bd_type == CQE_TYPE_EVT || bd_type == CQE_TYPE_PADDING) {
+			used_idx += step;
+			if (used_idx >= jq->cq_nentries) {
+				used_idx -= jq->cq_nentries;
+				wrap_cnt ^= 1;
+			}
+			continue;
+		}
+
+		id = cqe[used_idx].buf_id;
+		if (next_buf_id <= id)
+			count += id - next_buf_id + 1;
+		else
+			count += id + jq->que_nentries - next_buf_id + 1;
+
+		next_buf_id = (id + 1) & (jq->que_nentries - 1);
+		used_idx += step;
+		if (used_idx >= jq->cq_nentries) {
+			used_idx -= jq->cq_nentries;
+			wrap_cnt ^= 1;
+		}
+	}
+
+	return count;
+}
+
+int
+jmnd2_rx_descriptor_status(void *rx_queue, uint16_t offset)
+{
+	struct jnet_queue *jq = rx_queue;
+
+	if (offset >= jq->que_nentries)
+		return -EINVAL;
+	if (offset + jq->rxq.evt_rsv >= jq->que_nentries)
+		return RTE_ETH_RX_DESC_UNAVAIL;
+	if (offset < jmnd2_rx_queue_count(rx_queue))
+		return RTE_ETH_RX_DESC_DONE;
+	return RTE_ETH_RX_DESC_AVAIL;
+}
+
+int
+jmnd2_tx_descriptor_status(void *tx_queue, uint16_t offset)
+{
+	struct jnet_queue *jq = tx_queue;
+
+	if (offset >= jq->que_nentries)
+		return -EINVAL;
+
+	jmnd2_xmit_cleanup(jq, jq->que_nentries - jq->que_free_cnt);
+	if (offset < jq->que_free_cnt)
+		return RTE_ETH_TX_DESC_DONE;
+
+	return RTE_ETH_TX_DESC_FULL;
+}
+
 void
 jmnd2_rx_queue_mbufs_release(struct jnet_queue *jq)
 {
diff --git a/drivers/net/jmnd2/jmnd2_rxtx.h b/drivers/net/jmnd2/jmnd2_rxtx.h
index 598eb298a7..a3fcb059d2 100644
--- a/drivers/net/jmnd2/jmnd2_rxtx.h
+++ b/drivers/net/jmnd2/jmnd2_rxtx.h
@@ -288,6 +288,19 @@ int jmnd2_tx_queue_setup(struct rte_eth_dev *dev, uint16_t tx_queue_id,
 			 const struct rte_eth_txconf *tx_conf);
 
 void jmnd2_tx_queue_release(struct rte_eth_dev *dev, uint16_t queue_id);
+int jmnd2_rx_queue_count(void *rx_queue);
+int jmnd2_rx_descriptor_status(void *rx_queue, uint16_t offset);
+int jmnd2_tx_descriptor_status(void *tx_queue, uint16_t offset);
+
+int jmnd2_rx_burst_mode_get(struct rte_eth_dev *dev, uint16_t queue_id __rte_unused,
+			    struct rte_eth_burst_mode *mode);
+int jmnd2_tx_burst_mode_get(struct rte_eth_dev *dev, uint16_t queue_id __rte_unused,
+			    struct rte_eth_burst_mode *mode);
+
+void jmnd2_rxq_info_get(struct rte_eth_dev *dev, uint16_t rx_queue_id,
+			struct rte_eth_rxq_info *qinfo);
+void jmnd2_txq_info_get(struct rte_eth_dev *dev, uint16_t tx_queue_id,
+			struct rte_eth_txq_info *qinfo);
 
 uint16_t jmnd2_xmit_cleanup(struct jnet_queue *jq, uint16_t num);
 uint16_t jmnd2_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts);
-- 
2.43.0

