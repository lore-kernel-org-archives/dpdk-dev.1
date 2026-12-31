Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2BD606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=HwvdQ1Qw
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EF3C540254;
	Thu, 31 Dec 2026 03:41:27 +0100 (CET)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022121.outbound.protection.outlook.com [40.107.75.121])
 by mails.dpdk.org (Postfix) with ESMTPS id EAB5140117
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:41:25 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JThGU7Fx65EoXAjvwGEUAgqGORNtbKK/k50kz2nEwM8fQK2WZG2zs0GnVM7b7FGuYzgJSPqtT6OWh7LHGuKByMzqdLcXCw9jv6+Nn+Qk4oLttj/lw5/bI8GAIBSORKAUakkiNIfdHfteRi24MU9GuT0cBbryJC3w5Nn4m/QBYzDxUDwSgQ1RsJvnWrj4m3lboojRO37yKzPXGh/RUUi4svzpByJMEItVTVZBnUwaBDPJx4kQdwYKhhE2HeuUvkDermgXKUs4Re/CpTZxXaBtLS1BLHUI1cruSj/4xmXP4ToxM+6Kypq2GJhp4xUoAVlexDqJFjCPfFioR1ynBFPZog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wVrHbjvD/oPSGIaqwtnh7AqZmP/w+eduUS4S9ZG9Yt4=;
 b=XeTnvUXccviyysohBE5ZGTP6wKXOybn9ynxtkhsJC850iNANoA7Qx0bfqIRrUnJUHkYG51awzJAytapoTUzuTLRtUGTIXwCSCcY6tWzXHOoEzoyzZAf9m0sWfV/pVMzF4jgDMzVT1wPuJRJCTWuZwr08TRUkUCtEi4+TvnXZDPCnY1pMNEYwGx7rrb0TRQueq97ZMfdQHTu8pytMk9oRjZEFfcCYlgUMCktmJRyQAXYzuC42ODJ6NhN4pwJCryv0FRhK+J7yxm8YPjEa5ALs52W3l8ZqBJ0Z/JFGdQcRv06oY8+l2kXvKMtGRU+vHa8+DozHnyjx+EziCZNKXDagcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wVrHbjvD/oPSGIaqwtnh7AqZmP/w+eduUS4S9ZG9Yt4=;
 b=HwvdQ1QwFoZBUzOnYFay4W2mSVojK4z9ZWEPQ0nGLYN0JWz18OgKk3Nzbqz/EA0+pkyyH2ZhaNztbP51xMe1zriEEflf70i6o1T1e/Xd+YFHYQs8fL54NMoGBOrUt5qTq9Cg8xAFReR9OhC9C2LFQt3G8yXmx5BWz4V7keMszSw2GUzizYvH4tZZ0UYcfB/yMdpdh1AD+mm5kTfclmhkaPz07A/eYQxbxJLXHdTo6tmTc7lrxVFIg5ADDvAb0jNt2VNZM5goBn1gWHml5Fn1pWwJW0U6FKKqnOmrMiFYF1WoYB+/+C5AY86MiXie+4A9rUUa4OuoYbZ1njV7IBEArQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by PS1PPF2A261C07C.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:41:21 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:41:21 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 12/15] net/jmnd2: support Rx filtering and MTU update
Date: Thu, 31 Dec 2026 10:39:13 +0800
Message-ID: <20261231023917.245044-13-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|PS1PPF2A261C07C:EE_
X-MS-PublicTrafficType: Email
client-request-id: a398f59f-5730-4a84-8723-ed62f7b49d78
request-id: 0c5432d6-130a-49c2-ef4f-08df66e78da6
X-MS-Office365-Filtering-Correlation-Id: 0c5432d6-130a-49c2-ef4f-08df66e78da6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|52116014|366016|23010399003|1800799024|56012099006|261009223027099003|6133799003|18002099003|22082099003|55112099003|261028144727099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: IXjZtpCKm3Od3qQoBwovH0M/9MhlCx5X6LzedD9lXJ7WuaiBYOriY0zjgD6mcXpBAT1aYZ0a0tnYv7/iz/P6ZiajmIjULrPqjhq84pYhFC4iqs1vD+JuEwvhJr3V9Hg3QATgAzCq2ad8vvCO8dOHWVxPV2NQ/WLyavGWPJdxtOion0VUlyjJ2NQ2nzDEwWA0xiZSMLxgqclvt5cwURFn48UnSjFKQgVMksrR2eFUyZz9IAjto9DB5LtRuZ695xRcd+JvuxJDCLgkvHEJbGzaQE68wetVXOBLbab9/JwdfFN4Tp+olnRKYbn6AYVKKrm6NAwQ7y4Jet6iDvloRrQqtQoC8Sq3eOxQ3MfGiHiqEdGy48iqKrynlx/24Zz6VRBiX73KdPRq2nb+yhfyGa5Tl5DCaNYO+0s4LpUzOvDFohKw1cKk6KSAj0jZHC3678zqhaGWT6lXwt66hLyfgPrRv7h7DsjeDLQDMhnHnu9h1VjK+Wc2/mmF+lBUk1bhSLk3UR15VZiPjxmHG1cnBlKt7h5WlDaU52iVWU2GMDVdk7yNNxnhSe2PynoTC6hakXpIGadBErIa13KlDyt0dOBDpYtkj5w8GQ5nTfbI6mfEeltPtGDE6LtUksbzLj7Cg6FFKzcrty6Tj5sg2KLoNNmFsqzq8L4mnxkxKJgx56PjtwYW4chRYGoRn8y4upDC+uvUW8jQgNVDRUU8+++jLJjIDtWnCHVTzLRxJwLepkxoVT8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(52116014)(366016)(23010399003)(1800799024)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(55112099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oJBkfcrQEjBnnvuc3BrE071auP1Jdg79MOqaxPYhRJKEo6g/xHn1t0p6PpVQ?=
 =?us-ascii?Q?4J+kxqNbIeKVCq8MDBbjwQgK/U32+zp902FwgdGMH2HmESHPLOtEEBUYgyAV?=
 =?us-ascii?Q?BGcCpqSR107A4wEEic5zY/vWNczHciRWT+FwWSMkoXsPLWPS+LmgPAvAhW2X?=
 =?us-ascii?Q?vuSeVoHT9rNCj1bH65furcMge7+lFLdthbbU3emgB+N+jQVcX84QgFkV+B3+?=
 =?us-ascii?Q?wLjko+vagS3elhzReyDIRPDkRjUsLN4sfKwOe6uArHKtWlpmBHCvtneuF3dd?=
 =?us-ascii?Q?PQzUtwGVu1Zkz5hb+JOFNYcWHad+8yjthl3vP/tvv5paIrlvhJbudt5hXlvW?=
 =?us-ascii?Q?xKM5c2JG3SAc5Vx1lEphw/2dKrnt8XbjsZuRMCZMWrzbBeMz7tSUCFSwGvDi?=
 =?us-ascii?Q?e8+V5T9C6QPxW9iitAGpEuVj+ZNpD4oAusdymBDEDeE2k1mVZdT9boSe/tYz?=
 =?us-ascii?Q?5Wpopi7QmivPoUytf8taWAJEMUgh6wKK+SRQtFZU3koph0q2jmGnS5VTx0Ay?=
 =?us-ascii?Q?6EZiE+VgWW55Rx2kAOPOMxgSc41P7PcWzwYKbv6Z6Un4XU8otymRiCl8lMUW?=
 =?us-ascii?Q?IIXZ6ydds1aGcC2gYN87oSzwfbV1BhFMASOkUvea5XKvAWE847rVsDRv+QMC?=
 =?us-ascii?Q?D+qtQuT3koe+dFQ5izF03bP2cL+bLDkqswPhoKcAVWleZfrpRGPxD9VUD/De?=
 =?us-ascii?Q?Crg3pOdwoghE50Qz2tgwePb3lG+oRntzmc2FguieTINkVVyVt84lpEMO9vHm?=
 =?us-ascii?Q?Hp6YaMwdWeNdc05wkMfkQVvm93gpdjOAbyG3YPF/MdpY9pZ6osidTLJe1fUq?=
 =?us-ascii?Q?d78n7Zm9MRySWUIvDeFEmOaTZ/Je5FukQJHl9nKptFzsKO8OcEwWBumaQwAF?=
 =?us-ascii?Q?D3LngaOTQIdibtTPGWCel+Q5U+50oP+gkJ7wQ0iB/KMwxcbxDzf2cntxMmYv?=
 =?us-ascii?Q?edH0g1jb/NnZS0LiVRtiVbUp79qClvCcdQoqdqj0n3qbLefAJp9ulW9ON8e+?=
 =?us-ascii?Q?+46uHdsX4ielniV6R9HivQcebyTMhAY5IdyvloPcFEv4hczaSNYqPHkcqxFu?=
 =?us-ascii?Q?ztKLiu2AkTpIKwB6DBxzpDEF/DqiU3a1HF0BkO+TX9uI/a5BVHCpIlNmddn9?=
 =?us-ascii?Q?Y+cvvHR1o3lSrNXMo7i0mX2vCcBfX5ynZW3f7uo8qVnOj6XgKwZi+14z2fN1?=
 =?us-ascii?Q?s1L5duVcp9t8CXsQTa17a5+QLiCDJ8wtsF9xBvEOB20MHfsTM8xqwq8xhZxE?=
 =?us-ascii?Q?V6n0jj1LXra7bP6QSR04NDtpdwJ+mKkyacnc2Tgsjwu4njF94q/SkqD5y6Wt?=
 =?us-ascii?Q?yg5AC9AoCPS7yEZMqs8qKk2oXuIxrIRC9Am8elLO9rrSBz+DVln/EsYSKEn5?=
 =?us-ascii?Q?o7T+fabBoppAX+NhWrRq9qFD/D9ZNWDW2uAk+24xRmpINh0d/A7EcZ1p+R2X?=
 =?us-ascii?Q?rBwfTzqXZF5DcrJTAQqXxQG2J0YJq7HXJ4jIpRd7zzPqjmsA9P/EMNVjLA4/?=
 =?us-ascii?Q?ffzxyQfGvnZdmyNDCeaG6MDhKGITbwR7KhZKIITj3GPI9abM+Ew5U73x1zfW?=
 =?us-ascii?Q?pp1ziMp1vn5kEFzXMktIpFcibzsDgkH36yfmztblbbhHu+NHBck4dHuAJtzX?=
 =?us-ascii?Q?uZws95mQpSGlRMg76RvcvajKC0gv9RG2v52umudG+m16XzOWMIeeXp+G17A7?=
 =?us-ascii?Q?eisoYAIpm6XcbOW2Bh+0GjJVyQ6WnBfX5R1vnQiRz7NflPe0dmD61fGAl4tN?=
 =?us-ascii?Q?aRy3bDEECfXclMK7MU/GOv5b2YBIoIY=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c5432d6-130a-49c2-ef4f-08df66e78da6
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:41:21.2611 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VKpGipTMWnJjBvSxs+dVI9w0pj7gLwLTL05o8QGIgA/Y1wpuSNyKb2QGpKWIvYNpKBdtGXE7+DBe0k2DE9mddWtHablylBDuZxzs+yaR2WY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF2A261C07C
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

Support promiscuous and allmulticast modes:
a PF sets the Rx flags of its L2 filter, a VF updates its vport context.

Support MTU update. The MRU is only programmed when the firmware
supports MRU fragmentation.

Support unicast MAC filter: a PF programs the L2 filter, a VF updates
its vport context. Only a trusted VF can add MAC addresses.

Support multicast MAC filter: compute the addresses to add, delete
and keep, and apply them in one batch.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   5 +
 doc/guides/nics/jmnd2.rst          |  18 +
 drivers/net/jmnd2/jmnd2.h          |  38 ++
 drivers/net/jmnd2/jmnd2_ethdev.c   | 845 +++++++++++++++++++++++++++++
 4 files changed, 906 insertions(+)

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index c5cccdf806..171b231443 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -8,7 +8,12 @@ Speed capabilities   = Y
 Link speed configuration = Y
 Link status event    = Y
 Queue start/stop     = Y
+MTU update           = Y
 Scattered Rx         = Y
+Promiscuous mode     = Y
+Allmulticast mode    = Y
+Unicast MAC filter   = Y
+Multicast MAC filter = Y
 CRC offload          = Y
 Stats per queue      = Y
 Multiprocess aware   = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index fb4f868b70..8c00fd0dae 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -62,8 +62,12 @@ Features of the JMND2 PMD are:
 - Multiple Tx and Rx queues
 - Queue start/stop
 - Scattered Rx and multi-segment Tx
+- Jumbo frames up to 10218 bytes of MTU
+- MTU update
 - Speed capabilities and link speed configuration
 - Link state information and link status event
+- Promiscuous and allmulticast mode
+- Unicast and multicast MAC filter
 - CRC keeping
 - Basic statistics per queue
 - Multi-process, with the data path only in secondary processes
@@ -94,6 +98,17 @@ Limitations
   - The requested number of descriptors is clamped to the firmware limit
     and rounded up to a power of two.
 
+- MTU:
+
+  - The maximum MTU is 10218 bytes.
+  - The port must be stopped before updating the MTU,
+    otherwise ``-EBUSY`` is returned.
+  - A MTU larger than the mbuf data room is rejected with ``-ENOTSUP``
+    unless the ``SCATTER`` Rx offload is enabled.
+  - When the firmware does not report MRU fragmentation support,
+    the new MRU is not pushed to the hardware
+    and only the software value is updated.
+
 - Link:
 
   - ``rte_eth_dev_set_link_up()`` and ``rte_eth_dev_set_link_down()``
@@ -109,7 +124,10 @@ Limitations
   - ``max_mac_addrs`` is 8 on a VF.
     On a PF it is the unicast filter count reported by the firmware,
     capped at ``RTE_ETH_NUM_RECEIVE_MAC_ADDR``.
+    The multicast list is sized by the firmware as well.
   - The default MAC address occupies the first entry of the unicast list.
+  - Adding a unicast MAC address returns ``-ENOTSUP`` on a VF that is not trusted.
+  - Duplicate addresses and non unicast addresses are rejected with ``-EINVAL``.
 
 - 32-bit architectures, FreeBSD and Windows are not supported.
 
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index dc308e7574..5c74058058 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -6,6 +6,7 @@
 #define _JMND2_H_
 
 #include <stdint.h>
+#include <stdbool.h>
 #include <unistd.h>
 #include <sys/queue.h>
 #include <rte_bitops.h>
@@ -167,10 +168,16 @@ struct jmnd2_cmd_transport_mem {
 	void *cmd_out_mem;
 };
 
+#define JMND2_VPORT_RX_PROMISC			RTE_BIT32(0)
+#define JMND2_VPORT_RX_ALLMULTI			RTE_BIT32(1)
+#define JMND2_VPORT_RX_BCAST			RTE_BIT32(2)
+#define JMND2_VPORT_RX_UCAST			RTE_BIT32(3)
+#define JMND2_VPORT_RX_MCAST			RTE_BIT32(4)
 #define JMND2_VPORT_VF				RTE_BIT32(0)
 #define JMND2_VPORT_TRUSTED_VF_EN		RTE_BIT32(1)
 
 struct jmnd2_vport_info {
+	uint16_t rx_flag;
 	uint16_t attr_flag;
 	uint32_t uc_num;
 	uint32_t mc_num;
@@ -179,6 +186,15 @@ struct jmnd2_vport_info {
 	struct rte_ether_addr *mc_addrs;
 };
 
+struct jmnd2_vport_mc_batch_data {
+	uint32_t add_num;
+	uint32_t del_num;
+	uint32_t retain_num;
+	struct rte_ether_addr *mc_retain;
+	struct rte_ether_addr *mc_add;
+	struct rte_ether_addr *mc_del;
+};
+
 struct jmnd2_cmd_chnl {
 	struct jmnd_cmd_channel *adminq;
 	struct jmnd_cmd_channel *cmdp;
@@ -217,6 +233,8 @@ struct jmnd2_priv {
 	uint8_t link_status;
 	struct jmnd2_vport_info vport_info;
 
+	bool mtu_inited;
+	uint16_t cur_mtu;
 	bool dev_umb_stats_enable;
 	uint16_t dev_umb_stats_group_id;
 	uint8_t last_event_path_seq;
@@ -235,6 +253,7 @@ struct jmnd2_priv {
 
 #define JMND2_PF(vport)		(!((vport)->attr_flag & JMND2_VPORT_VF))
 #define JMND2_VF(vport)		((vport)->attr_flag & JMND2_VPORT_VF)
+#define JMND2_VF_IS_TRUSTED(vport)	((vport)->attr_flag & JMND2_VPORT_TRUSTED_VF_EN)
 
 enum { JNET_RQ = 0, JNET_TQ = 1 };
 
@@ -326,6 +345,25 @@ jnet_queue_full(const struct jnet_queue *jq)
 	return jq->que_free_cnt == 0;
 }
 
+static inline bool
+jmnd2_mru_is_invalid(struct rte_eth_dev *eth_dev, uint32_t mru)
+{
+	uint16_t i;
+	struct jnet_queue *jq;
+
+	for (i = 0; i < eth_dev->data->nb_rx_queues; i++) {
+		jq = eth_dev->data->rx_queues[i];
+		if (jq == NULL || jq->rxq.mpool == NULL)
+			continue;
+
+		if (mru > (uint32_t)(rte_pktmbuf_data_room_size(jq->rxq.mpool) -
+				     RTE_PKTMBUF_HEADROOM))
+			return true;
+	}
+
+	return false;
+}
+
 static inline void
 jmnd2_stats_updated(struct jnet_stats *stats, struct rte_mbuf *mbuf)
 {
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index b67a048ffb..618514e2cb 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -83,6 +83,15 @@ static const struct jmnd_set_cqe_agg_templ jmnd2_cqe_agg_templ[] = {
 	},
 };
 
+static int
+jmnd2_mtu_set(struct rte_eth_dev *dev, uint16_t mtu);
+
+static int
+jmnd2_vport_ctx_upd_uc_and_mc(struct jmnd2_vport_info *vport,
+			      struct jmnd_cmd_channel *cmd_channel,
+			      uint8_t promisc_en, uint8_t promisc_chg,
+			      uint8_t allmulticast_en, uint8_t allmulticast_chg);
+
 static uint16_t
 jmnd2_set_lsc_irq(struct jmnd2_priv *hw, uint16_t vec)
 {
@@ -420,6 +429,13 @@ jmnd2_dev_configure(struct rte_eth_dev *dev)
 
 		hw->features.offloads = neo_feature;
 	}
+	ret = jmnd2_mtu_set(dev, dev->data->mtu);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "Port %u init mtu %u failed, ret=%d.",
+			      dev->data->port_id, dev->data->mtu, ret);
+		return ret;
+	}
+
 	return 0;
 }
 
@@ -941,6 +957,256 @@ jmnd2_dev_close(struct rte_eth_dev *dev)
 	return ret;
 }
 
+static int
+jmnd2_set_rx_flag(struct jmnd_cmd_channel *cmd_channel, struct jmnd2_priv *priv,
+		  uint8_t promisc_en, uint8_t promisc_chg,
+		  uint8_t allmulticast_en, uint8_t allmulticast_chg)
+{
+	struct jmnd_cmd_l2filter_rx_flag rx_flag = {0};
+	int ret;
+
+	rx_flag.svport_id = priv->dev_attr.vnic_id;
+	rx_flag.dvport_id = priv->dev_attr.vnic_id;
+	rx_flag.bc_flag = 1;
+	rx_flag.allmulticast_flag = allmulticast_chg;
+	rx_flag.promisc_flag = promisc_chg;
+	rx_flag.bc_on = 1;
+	rx_flag.allmulticast_on = allmulticast_en;
+	rx_flag.promisc_on = promisc_en;
+
+	ret = jmnd2_cmd_set_l2_filter_rx_flag(cmd_channel, &rx_flag);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "pf Failed to set rx flag");
+		return -EAGAIN;
+	}
+
+	return 0;
+}
+
+static int
+jmnd2_promiscuous_enable(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	uint8_t allmulticast_en;
+	uint8_t allmulticast_chg;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	if (dev->data->promiscuous) {
+		JMND2_DRV_LOG(DEBUG,
+			      "vnic(%d) already in promisc mode, no need to set",
+			      priv->dev_attr.vnic_id);
+		return 0;
+	}
+
+	rte_spinlock_lock(&priv->state_lock);
+	allmulticast_en = priv->dev_attr.allmulticast_en;
+	allmulticast_chg = priv->dev_attr.allmulticast_chg_flag;
+	if (priv->dev_attr.is_pf) {
+		ret = jmnd2_set_rx_flag(cmd_channel, priv, 1, 1,
+					allmulticast_en, allmulticast_chg);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "failed to set rx flag");
+			rte_spinlock_unlock(&priv->state_lock);
+			return -EAGAIN;
+		}
+		priv->dev_attr.promisc_en = 1;
+		priv->dev_attr.promisc_chg_flag = 1;
+	}
+	rte_spinlock_unlock(&priv->state_lock);
+
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_uc_and_mc(vport, cmd_channel,
+						    1, 1, allmulticast_en,
+						    allmulticast_chg);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "vf failed to enable promisc");
+			return -EAGAIN;
+		}
+		rte_spinlock_lock(&priv->state_lock);
+		priv->dev_attr.promisc_en = 1;
+		priv->dev_attr.promisc_chg_flag = 1;
+		rte_spinlock_unlock(&priv->state_lock);
+	}
+
+	vport->rx_flag |= JMND2_VPORT_RX_PROMISC;
+	dev->data->promiscuous = 1;
+
+	return 0;
+}
+
+static int
+jmnd2_promiscuous_disable(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	uint8_t allmulticast_en;
+	uint8_t allmulticast_chg;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	if (!dev->data->promiscuous) {
+		JMND2_DRV_LOG(DEBUG,
+			      "vnic(%d) already disable promisc mode, no need to set",
+			      priv->dev_attr.vnic_id);
+		return 0;
+	}
+
+	rte_spinlock_lock(&priv->state_lock);
+	allmulticast_en = priv->dev_attr.allmulticast_en;
+	allmulticast_chg = priv->dev_attr.allmulticast_chg_flag;
+	if (priv->dev_attr.is_pf) {
+		ret = jmnd2_set_rx_flag(cmd_channel, priv, 0, 1,
+					allmulticast_en, allmulticast_chg);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "failed to set rx flag");
+			rte_spinlock_unlock(&priv->state_lock);
+			return -EAGAIN;
+		}
+		priv->dev_attr.promisc_en = 0;
+		priv->dev_attr.promisc_chg_flag = 1;
+	}
+	rte_spinlock_unlock(&priv->state_lock);
+
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_uc_and_mc(vport, cmd_channel,
+						    0, 1, allmulticast_en,
+						    allmulticast_chg);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "vf failed to disable promisc");
+			return -EAGAIN;
+		}
+		rte_spinlock_lock(&priv->state_lock);
+		priv->dev_attr.promisc_en = 0;
+		priv->dev_attr.promisc_chg_flag = 1;
+		rte_spinlock_unlock(&priv->state_lock);
+	}
+
+	vport->rx_flag &= ~JMND2_VPORT_RX_PROMISC;
+	dev->data->promiscuous = 0;
+
+	return 0;
+}
+
+static int
+jmnd2_allmulticast_enable(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	uint8_t promisc_en;
+	uint8_t promisc_chg;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	if (dev->data->all_multicast) {
+		JMND2_DRV_LOG(DEBUG,
+			      "vnic(%d) already enable allmulticast, no need to set",
+			      priv->dev_attr.vnic_id);
+		return 0;
+	}
+
+	rte_spinlock_lock(&priv->state_lock);
+	promisc_en = priv->dev_attr.promisc_en;
+	promisc_chg = priv->dev_attr.promisc_chg_flag;
+	if (priv->dev_attr.is_pf) {
+		ret = jmnd2_set_rx_flag(cmd_channel, priv,
+					promisc_en, promisc_chg, 1, 1);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "failed to set rx flag");
+			rte_spinlock_unlock(&priv->state_lock);
+			return -EAGAIN;
+		}
+		priv->dev_attr.allmulticast_en = 1;
+		priv->dev_attr.allmulticast_chg_flag = 1;
+	}
+	rte_spinlock_unlock(&priv->state_lock);
+
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_uc_and_mc(vport, cmd_channel,
+						    promisc_en, promisc_chg,
+						    1, 1);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "vf failed to enable allmulticast");
+			return -EAGAIN;
+		}
+		rte_spinlock_lock(&priv->state_lock);
+		priv->dev_attr.allmulticast_en = 1;
+		priv->dev_attr.allmulticast_chg_flag = 1;
+		rte_spinlock_unlock(&priv->state_lock);
+	}
+
+	vport->rx_flag |= JMND2_VPORT_RX_ALLMULTI;
+	dev->data->all_multicast = 1;
+
+	return 0;
+}
+
+static int
+jmnd2_allmulticast_disable(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	uint8_t promisc_en;
+	uint8_t promisc_chg;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	if (!dev->data->all_multicast) {
+		JMND2_DRV_LOG(DEBUG,
+			      "vnic(%d) already disable allmulticast, no need to set",
+			      priv->dev_attr.vnic_id);
+		return 0;
+	}
+
+	rte_spinlock_lock(&priv->state_lock);
+	promisc_en = priv->dev_attr.promisc_en;
+	promisc_chg = priv->dev_attr.promisc_chg_flag;
+	if (priv->dev_attr.is_pf) {
+		ret = jmnd2_set_rx_flag(cmd_channel, priv,
+					promisc_en, promisc_chg, 0, 1);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "failed to set rx flag");
+			rte_spinlock_unlock(&priv->state_lock);
+			return -EAGAIN;
+		}
+		priv->dev_attr.allmulticast_en = 0;
+		priv->dev_attr.allmulticast_chg_flag = 1;
+	}
+	rte_spinlock_unlock(&priv->state_lock);
+
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_uc_and_mc(vport, cmd_channel,
+						    promisc_en, promisc_chg,
+						    0, 1);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "vf failed to disable allmulticast");
+			return -EAGAIN;
+		}
+		rte_spinlock_lock(&priv->state_lock);
+		priv->dev_attr.allmulticast_en = 0;
+		priv->dev_attr.allmulticast_chg_flag = 1;
+		rte_spinlock_unlock(&priv->state_lock);
+	}
+
+	vport->rx_flag &= ~JMND2_VPORT_RX_ALLMULTI;
+	dev->data->all_multicast = 0;
+
+	return 0;
+}
+
 static int
 jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
@@ -985,6 +1251,23 @@ jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	return 0;
 }
 
+static bool
+jmnd2_dev_cap_mru_frag_supported(struct jmnd_cmd_channel *cmd_channel,
+				 uint16_t sfi)
+{
+	struct jmnd_dev_common_cap cap = {0};
+	int ret;
+
+	ret = jmnd2_cmd_get_dev_cap(cmd_channel, JMND_DEV_CAP_COMMON, sfi,
+				   sizeof(cap), (uint8_t *)&cap);
+	if (ret) {
+		JMND2_DRV_LOG(DEBUG, "failed to get common dev cap, ret=%d", ret);
+		return false;
+	}
+
+	return cap.mru_frag_supported != 0;
+}
+
 static void
 jmnd2_dev_probe_set_link_up(struct rte_eth_dev *dev)
 {
@@ -1019,6 +1302,54 @@ jmnd2_dev_probe_set_link_up(struct rte_eth_dev *dev)
 			      dev->data->port_id);
 }
 
+static int
+jmnd2_mtu_set(struct rte_eth_dev *dev, uint16_t mtu)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_cmd_mtu_set_info mtu_info = {0};
+	uint32_t mru;
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	if (dev->data->dev_started) {
+		JMND2_DRV_LOG(ERR, "Stop port %u before changing MTU!", dev->data->port_id);
+		return -EBUSY;
+	}
+
+	mru = (uint32_t)mtu + JMND2_PKT_OVERHEAD_MAX;
+
+	if (!(dev->data->dev_conf.rxmode.offloads & RTE_ETH_RX_OFFLOAD_SCATTER) &&
+	    jmnd2_mru_is_invalid(dev, mru)) {
+		/* New MTU is larger than rx buf and RX_OFFLOAD_SCATTER is disable */
+		JMND2_DRV_LOG(ERR, "Error New MTU (0x%x).!", mtu);
+		return -ENOTSUP;
+	}
+
+	if (priv->mtu_inited && priv->cur_mtu == mtu)
+		return 0;
+
+	mtu_info.dvport_id = priv->dev_attr.vnic_id;
+	mtu_info.mtu = mru;
+
+	if (!jmnd2_dev_cap_mru_frag_supported(cmd_channel, priv->dev_attr.vnic_id)) {
+		JMND2_DRV_LOG(DEBUG, "skip set mtu %u, mru frag capability unsupported", mru);
+	} else {
+		ret = jmnd2_cmd_set_mtu(cmd_channel, &mtu_info);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "Failed to set mtu, (MTU:%u, MRU:%u)", mtu, mru);
+			return -EAGAIN;
+		}
+	}
+
+	dev->data->mtu = mtu;
+	priv->cur_mtu = mtu;
+	priv->mtu_inited = true;
+	return 0;
+}
+
 static int
 jmnd2_vlan_filter_clear(struct rte_eth_dev *dev)
 {
@@ -1073,6 +1404,77 @@ jmnd2_vport_ctx_clean(struct rte_eth_dev *dev)
 	return ret;
 }
 
+static int
+jmnd2_vport_ctx_upd_uc_and_mc(struct jmnd2_vport_info *vport,
+			      struct jmnd_cmd_channel *cmd_channel,
+			      uint8_t promisc_en, uint8_t promisc_chg,
+			      uint8_t allmulticast_en, uint8_t allmulticast_chg)
+{
+	int ret = 0;
+	uint32_t uc_list_num = 0;
+	uint32_t mc_list_num = 0;
+	uint32_t i = 0;
+	uint32_t j = 0;
+	uint32_t pos = 0;
+	uint32_t len = 0;
+	struct jmnd_cmd_vport_ctx_upd *vport_ctx = NULL;
+
+	for (i = 0; i < vport->uc_num; i++) {
+		if (!rte_is_zero_ether_addr(&vport->uc_addrs[i]))
+			uc_list_num++;
+	}
+
+	for (j = 0; j < vport->mc_num; j++) {
+		if (!rte_is_zero_ether_addr(&vport->mc_addrs[j]))
+			mc_list_num++;
+	}
+
+	len = sizeof(struct jmnd_cmd_vport_ctx_upd) +
+				(uc_list_num + mc_list_num) * sizeof(struct jmnd_mac);
+	len = RTE_ALIGN(len, sizeof(uint32_t));
+	vport_ctx = calloc(1, len);
+	if (vport_ctx == NULL) {
+		JMND2_DRV_LOG(ERR, "vf Failed to get mac memory");
+		return -ENOMEM;
+	}
+
+	vport_ctx->data.uc_list_num = uc_list_num;
+	vport_ctx->data.mc_list_num = mc_list_num;
+	vport_ctx->data.uc_chg_flag = 1;
+	vport_ctx->data.allmulticast_on = allmulticast_en;
+	vport_ctx->data.promisc_on = promisc_en;
+	vport_ctx->data.allmulticast_chg_flag = allmulticast_chg;
+	vport_ctx->data.promisc_chg_flag = promisc_chg;
+
+	for (i = 0; i < vport->uc_num; i++) {
+		if (rte_is_zero_ether_addr(&vport->uc_addrs[i]))
+			continue;
+
+		rte_ether_addr_copy(&vport->uc_addrs[i],
+				    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+		pos++;
+	}
+
+	for (j = 0; j < vport->mc_num; j++) {
+		if (rte_is_zero_ether_addr(&vport->mc_addrs[j]))
+			continue;
+
+		rte_ether_addr_copy(&vport->mc_addrs[j],
+				    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+		pos++;
+	}
+
+	ret = jmnd2_cmd_set_vport_context(cmd_channel, vport_ctx, len);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "vf failed to update vport context");
+		free(vport_ctx);
+		return -EAGAIN;
+	}
+
+	free(vport_ctx);
+	return ret;
+}
+
 static int
 jmnd2_vport_ctx_upd_uc(struct jmnd2_priv *priv,
 		       struct jmnd2_vport_info *vport,
@@ -1226,6 +1628,440 @@ jmnd2_default_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *mac_a
 	return 0;
 }
 
+static int
+jmnd2_mac_addr_add(struct rte_eth_dev *dev, struct rte_ether_addr *mac_addr,
+		   uint32_t index __rte_unused, uint32_t vmdq __rte_unused)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_l2_filter_data l2_filter = {};
+	uint32_t i = 0;
+	uint32_t uc_list_num = 0;
+	uint32_t ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	/* Check if dev is pf or trust_vf. */
+	if (JMND2_VF(vport) && !JMND2_VF_IS_TRUSTED(vport)) {
+		JMND2_DRV_LOG(ERR, "cannot add MAC address to a VF interface");
+		return -ENOTSUP;
+	}
+
+	/* Check mac_addr. */
+	if (!rte_is_unicast_ether_addr(mac_addr) || rte_is_zero_ether_addr(mac_addr)) {
+		JMND2_DRV_LOG(ERR, "invalid macs, mac_addr=" RTE_ETHER_ADDR_PRT_FMT ".",
+			      RTE_ETHER_ADDR_BYTES(mac_addr));
+		return -EINVAL;
+	}
+
+	for (i = 0; i < vport->uc_num; i++) {
+		if (rte_is_same_ether_addr(mac_addr, &vport->uc_addrs[i])) {
+			JMND2_DRV_LOG(ERR,
+				      "two same macs, mac_addrs=" RTE_ETHER_ADDR_PRT_FMT ".",
+				      RTE_ETHER_ADDR_BYTES(mac_addr));
+			return -EINVAL;
+		}
+
+		if (!rte_is_zero_ether_addr(&vport->uc_addrs[i]))
+			uc_list_num++;
+	}
+
+
+	if (uc_list_num >= vport->uc_num) {
+		JMND2_DRV_LOG(ERR, "set uc mac exceed support %u num",
+				vport->uc_num);
+		return -ENOTSUP;
+	}
+
+	/* pf notify add cell */
+	if (priv->dev_attr.is_pf) {
+		l2_filter.svport_id = priv->dev_attr.vnic_id;
+		l2_filter.destination = priv->dev_attr.vnic_id;
+		rte_ether_addr_copy(mac_addr, (struct rte_ether_addr *)&l2_filter.mac);
+		jmnd2_mac_swap(&l2_filter.mac);
+		ret = jmnd2_cmd_set_l2_filter(cmd_channel, &l2_filter);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "pf Failed to set mac address");
+			return -EAGAIN;
+		}
+	}
+
+	/*vf notify all cell */
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_uc(priv, vport, cmd_channel, mac_addr, false);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "vf Failed to set mac address");
+			return -EAGAIN;
+		}
+	}
+
+	for (i = 0; i < vport->uc_num; i++) {
+		if (rte_is_zero_ether_addr(&vport->uc_addrs[i])) {
+			rte_ether_addr_copy(mac_addr, &vport->uc_addrs[i]);
+			break;
+		}
+	}
+
+	return 0;
+}
+
+static void
+jmnd2_mac_addr_remove(struct rte_eth_dev *dev, uint32_t index)
+{
+	struct rte_ether_addr *mac_addr = NULL;
+	struct rte_ether_addr null_mac_addr = {0};
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_l2_filter_data l2_filter = {};
+	bool find = false;
+	uint32_t ret;
+	uint32_t i = 0;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return;
+
+	/* Check if dev is pf or trust_vf. */
+	if (JMND2_VF(vport) && !JMND2_VF_IS_TRUSTED(vport)) {
+		JMND2_DRV_LOG(ERR, "cannot remove MAC address from a VF interface");
+		return;
+	}
+
+	/* Check mac_addr. */
+	mac_addr = &dev->data->mac_addrs[index];
+	if (!rte_is_unicast_ether_addr(mac_addr) || rte_is_zero_ether_addr(mac_addr)) {
+		JMND2_DRV_LOG(ERR, "invalid macs, mac_addr=" RTE_ETHER_ADDR_PRT_FMT ".",
+			      RTE_ETHER_ADDR_BYTES(mac_addr));
+		return;
+	}
+
+	for (i = 0; i < vport->uc_num; i++) {
+		if (rte_is_unicast_ether_addr(&vport->uc_addrs[i]) &&
+		    !rte_is_zero_ether_addr(&vport->uc_addrs[i]) &&
+		    rte_is_same_ether_addr(&vport->uc_addrs[i], mac_addr)) {
+			rte_ether_addr_copy(&vport->uc_addrs[i],
+			    (struct rte_ether_addr *)&l2_filter.mac);
+			find = true;
+			break;
+		}
+	}
+	if (!find) {
+		JMND2_DRV_LOG(ERR, "mac remove mac_addr=" RTE_ETHER_ADDR_PRT_FMT " not found",
+			      RTE_ETHER_ADDR_BYTES(mac_addr));
+		return;
+	}
+	if (priv->dev_attr.is_pf) {
+		l2_filter.svport_id = priv->dev_attr.vnic_id;
+		l2_filter.destination = priv->dev_attr.vnic_id;
+		rte_ether_addr_copy(mac_addr, (struct rte_ether_addr *)&l2_filter.mac);
+		jmnd2_mac_swap(&l2_filter.mac);
+		ret = jmnd2_cmd_del_l2_filter(cmd_channel, &l2_filter);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "pf failed to delete mac address");
+			return;
+		}
+	}
+
+	/* A VF also updates its vport context. */
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_uc(priv, vport, cmd_channel, mac_addr, false);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "vf failed to delete mac address");
+			return;
+		}
+	}
+
+	for (i = 0; i < vport->uc_num; i++)
+		if (rte_is_same_ether_addr(&vport->uc_addrs[i], mac_addr))
+			rte_ether_addr_copy(&null_mac_addr, &vport->uc_addrs[i]);
+}
+
+static bool
+jmnd2_mc_mac_addr_is_exist(struct rte_ether_addr *mc_addrs, uint32_t num,
+			   struct rte_ether_addr *mc_addr)
+{
+	uint32_t i = 0;
+
+	for (i = 0; i < num; i++) {
+		if (rte_is_same_ether_addr(mc_addr, &mc_addrs[i]))
+			return true;
+	}
+	return false;
+}
+
+static int
+jmnd2_vport_ctx_upd_mc_list(struct jmnd2_priv *priv,
+			    struct jmnd2_vport_info *vport,
+			    struct jmnd_cmd_channel *cmd_channel,
+			    struct jmnd2_vport_mc_batch_data *mc_batch)
+{
+	int ret = 0;
+	uint32_t uc_list_num = 0;
+	uint32_t mc_list_num = 0;
+	uint32_t i = 0;
+	uint32_t j = 0;
+	uint32_t pos = 0;
+	uint32_t len = 0;
+
+	struct jmnd_cmd_vport_ctx_upd *vport_ctx = NULL;
+
+	for (i = 0; i < vport->uc_num; i++)
+		if (!rte_is_zero_ether_addr(&vport->uc_addrs[i]))
+			uc_list_num++;
+
+	for (j = 0; j < mc_batch->add_num; j++) {
+		if (!rte_is_zero_ether_addr(&mc_batch->mc_add[j]))
+			mc_list_num++;
+	}
+	for (j = 0; j < mc_batch->retain_num; j++) {
+		if (!rte_is_zero_ether_addr(&mc_batch->mc_retain[j]))
+			mc_list_num++;
+	}
+
+	len = sizeof(struct jmnd_cmd_vport_ctx_upd) +
+				(uc_list_num + mc_list_num) * sizeof(struct jmnd_mac);
+	len = RTE_ALIGN(len, sizeof(uint32_t));
+	vport_ctx = calloc(1, len);
+	if (vport_ctx == NULL) {
+		JMND2_DRV_LOG(ERR, "vf Failed to get mac memory");
+		return -ENOMEM;
+	}
+
+	vport_ctx->data.uc_list_num = uc_list_num;
+	vport_ctx->data.mc_list_num = mc_list_num;
+
+	vport_ctx->data.mc_chg_flag = 1;
+	vport_ctx->data.allmulticast_on = priv->dev_attr.allmulticast_en;
+	vport_ctx->data.promisc_on = priv->dev_attr.promisc_en;
+	vport_ctx->data.allmulticast_chg_flag = priv->dev_attr.allmulticast_chg_flag;
+	vport_ctx->data.promisc_chg_flag = priv->dev_attr.promisc_chg_flag;
+
+	for (i = 0; i < vport->uc_num; i++) {
+		if (!rte_is_zero_ether_addr(&vport->uc_addrs[i])) {
+			rte_ether_addr_copy(&vport->uc_addrs[i],
+			    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+			pos++;
+		}
+	}
+
+	for (j = 0; j < mc_batch->add_num; j++) {
+		if (!rte_is_zero_ether_addr(&mc_batch->mc_add[j])) {
+			rte_ether_addr_copy(&mc_batch->mc_add[j],
+			    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+			pos++;
+		}
+	}
+
+	for (j = 0; j < mc_batch->retain_num; j++) {
+		if (!rte_is_zero_ether_addr(&mc_batch->mc_retain[j])) {
+			rte_ether_addr_copy(&mc_batch->mc_retain[j],
+			    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+			pos++;
+		}
+	}
+
+	ret = jmnd2_cmd_set_vport_context(cmd_channel, vport_ctx, len);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "vf failed to set multicast mac address");
+		free(vport_ctx);
+		return -EAGAIN;
+	}
+	free(vport_ctx);
+	return ret;
+}
+
+static int
+jmnd2_mc_list_get_batch(struct jmnd2_priv *priv,
+			struct rte_ether_addr *mc_addr_set,
+			uint32_t nb_mc_addr,
+			struct jmnd2_vport_mc_batch_data *mc_batch)
+{
+	int ret = 0;
+	uint32_t i = 0;
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct rte_ether_addr *mc_retain = NULL;
+	struct rte_ether_addr *mc_add = NULL;
+	struct rte_ether_addr *mc_del = NULL;
+	uint32_t add_num = 0;
+	uint32_t del_num = 0;
+	uint32_t retain_num = 0;
+
+	mc_retain = calloc(priv->vport_info.mc_num, sizeof(*mc_retain));
+	mc_add = calloc(priv->vport_info.mc_num, sizeof(*mc_add));
+	mc_del = calloc(priv->vport_info.mc_num, sizeof(*mc_del));
+
+	if (mc_retain == NULL || mc_add == NULL || mc_del == NULL) {
+		ret = -ENOMEM;
+		JMND2_DRV_LOG(ERR, "mc_list mem fail");
+		goto error;
+	}
+
+	for (i = 0; i < nb_mc_addr; i++) {
+		if (rte_is_zero_ether_addr(&mc_addr_set[i]))
+			continue;
+		if (jmnd2_mc_mac_addr_is_exist(vport->mc_addrs,
+					       priv->vport_info.mc_num,
+					       &mc_addr_set[i])) {
+			mc_retain[retain_num] = mc_addr_set[i];
+			retain_num++;
+		} else {
+			mc_add[add_num++] = mc_addr_set[i];
+		}
+	}
+
+	for (i = 0; i < priv->vport_info.mc_num; i++) {
+		if (rte_is_zero_ether_addr(&vport->mc_addrs[i]))
+			continue;
+		if (!jmnd2_mc_mac_addr_is_exist(mc_addr_set,
+						nb_mc_addr,
+						&vport->mc_addrs[i])) {
+			mc_del[del_num] = vport->mc_addrs[i];
+			del_num++;
+		}
+	}
+
+	mc_batch->add_num = add_num;
+	mc_batch->del_num = del_num;
+	mc_batch->retain_num = retain_num;
+	mc_batch->mc_retain = mc_retain;
+	mc_batch->mc_add = mc_add;
+	mc_batch->mc_del = mc_del;
+
+	return 0;
+error:
+	free(mc_add);
+	free(mc_del);
+	free(mc_retain);
+
+	return ret;
+}
+
+static void
+jmnd2_mc_list_ret_batch(struct jmnd2_vport_mc_batch_data *mc_batch)
+{
+	free(mc_batch->mc_add);
+	free(mc_batch->mc_del);
+	free(mc_batch->mc_retain);
+}
+
+static int
+jmnd2_mc_mac_addr_list_set(struct rte_eth_dev *dev, struct rte_ether_addr *mc_addr_set,
+			   uint32_t nb_mc_addr)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	uint32_t i = 0;
+	uint32_t j = 0;
+	uint32_t pos = 0;
+	int ret = 0;
+	struct jmnd2_vport_mc_batch_data mc_batch = {};
+	struct jmnd_l2_filter_data l2_filter = {};
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	/* Check nb_mc_addr. */
+	if (nb_mc_addr > priv->vport_info.mc_num) {
+		JMND2_DRV_LOG(ERR, "invalid nb_mc_addr, nb_mc_addr=%u mc_num=%u",
+			      nb_mc_addr, priv->vport_info.mc_num);
+		return -EINVAL;
+	}
+
+	if (priv->vport_info.mc_num == 0)
+		return 0;
+
+	/* Check mc_addr_set. */
+	for (i = 0; i < nb_mc_addr; i++) {
+		if (!rte_is_multicast_ether_addr(&mc_addr_set[i])) {
+			JMND2_DRV_LOG(ERR, "invalid macs, mac_addr=" RTE_ETHER_ADDR_PRT_FMT ".",
+				      RTE_ETHER_ADDR_BYTES(&mc_addr_set[i]));
+			return -EINVAL;
+		}
+
+		for (j = i + 1; j < nb_mc_addr; j++) {
+			if (rte_is_same_ether_addr(&mc_addr_set[i], &mc_addr_set[j])) {
+				JMND2_DRV_LOG(ERR,
+					      "two same macs, mac_addrs=" RTE_ETHER_ADDR_PRT_FMT ".",
+					      RTE_ETHER_ADDR_BYTES(&mc_addr_set[i]));
+				return -EINVAL;
+			}
+		}
+	}
+	ret = jmnd2_mc_list_get_batch(priv, mc_addr_set, nb_mc_addr, &mc_batch);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "mc list get batch ret = %d err", ret);
+		return ret;
+	}
+
+	if (priv->dev_attr.is_pf) {
+		l2_filter.svport_id = priv->dev_attr.vnic_id;
+		l2_filter.destination = priv->dev_attr.vnic_id;
+		for (i = 0; i < mc_batch.del_num; i++) {
+			rte_ether_addr_copy(&mc_batch.mc_del[i],
+					    (struct rte_ether_addr *)&l2_filter.mac);
+			jmnd2_mac_swap(&l2_filter.mac);
+			ret = jmnd2_cmd_del_l2_filter(cmd_channel, &l2_filter);
+			if (ret) {
+				JMND2_DRV_LOG(ERR, "pf mc mac list del l2 filter fail");
+				ret = -EAGAIN;
+				goto error;
+			}
+		}
+
+		for (i = 0; i < mc_batch.add_num; i++) {
+			rte_ether_addr_copy(&mc_batch.mc_add[i],
+					(struct rte_ether_addr *)&l2_filter.mac);
+			jmnd2_mac_swap(&l2_filter.mac);
+			ret = jmnd2_cmd_set_l2_filter(cmd_channel, &l2_filter);
+			if (ret) {
+				JMND2_DRV_LOG(ERR, "pf mc mac list add l2 filter fail");
+				ret = -EAGAIN;
+				goto error;
+			}
+		}
+	}
+
+	/* A VF also updates its vport context. */
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_mc_list(priv, vport, cmd_channel, &mc_batch);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "vf mc list upd ctx fail");
+			ret = -EAGAIN;
+			goto error;
+		}
+	}
+
+	if (mc_batch.add_num || mc_batch.retain_num) {
+		vport->rx_flag |= JMND2_VPORT_RX_MCAST;
+		memset(vport->mc_addrs, 0,
+			priv->vport_info.mc_num * sizeof(struct rte_ether_addr));
+
+		for (i = 0; i < mc_batch.retain_num; i++) {
+			rte_ether_addr_copy(&mc_batch.mc_retain[i], &vport->mc_addrs[pos]);
+			pos++;
+		}
+
+		for (i = 0; i < mc_batch.add_num; i++) {
+			rte_ether_addr_copy(&mc_batch.mc_add[i], &vport->mc_addrs[pos]);
+			pos++;
+		}
+	} else {
+		vport->rx_flag &= (~JMND2_VPORT_RX_MCAST);
+		memset(vport->mc_addrs, 0,
+			priv->vport_info.mc_num * sizeof(struct rte_ether_addr));
+	}
+
+	jmnd2_mc_list_ret_batch(&mc_batch);
+
+	return 0;
+error:
+	jmnd2_mc_list_ret_batch(&mc_batch);
+	return ret;
+}
+
 static const struct eth_dev_ops jmnd2_eth_ops = {
 	.dev_configure = jmnd2_dev_configure,
 	.dev_start = jmnd2_dev_start,
@@ -1233,10 +2069,15 @@ static const struct eth_dev_ops jmnd2_eth_ops = {
 	.dev_set_link_up = jmnd2_dev_set_link_up,
 	.dev_set_link_down = jmnd2_dev_set_link_down,
 	.dev_close = jmnd2_dev_close,
+	.promiscuous_enable = jmnd2_promiscuous_enable,
+	.promiscuous_disable = jmnd2_promiscuous_disable,
+	.allmulticast_enable = jmnd2_allmulticast_enable,
+	.allmulticast_disable = jmnd2_allmulticast_disable,
 	.link_update = jmnd2_link_update,
 	.stats_get = jmnd2_stats_get,
 	.stats_reset = jmnd2_stats_reset,
 	.dev_infos_get = jmnd2_infos_get,
+	.mtu_set = jmnd2_mtu_set,
 	.rx_queue_start = jmnd2_rx_queue_start,
 	.rx_queue_stop = jmnd2_rx_queue_stop,
 	.tx_queue_start = jmnd2_tx_queue_start,
@@ -1245,6 +2086,10 @@ static const struct eth_dev_ops jmnd2_eth_ops = {
 	.rx_queue_release = jmnd2_rx_queue_release,
 	.tx_queue_setup = jmnd2_tx_queue_setup,
 	.tx_queue_release = jmnd2_tx_queue_release,
+	.mac_addr_set = jmnd2_default_mac_addr_set,
+	.mac_addr_add = jmnd2_mac_addr_add,
+	.mac_addr_remove = jmnd2_mac_addr_remove,
+	.set_mc_addr_list = jmnd2_mc_mac_addr_list_set,
 };
 
 static void
-- 
2.43.0

