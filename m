Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C218606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=RKSzmQef
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CD2E640259;
	Thu, 31 Dec 2026 03:41:14 +0100 (CET)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023072.outbound.protection.outlook.com [52.101.127.72])
 by mails.dpdk.org (Postfix) with ESMTPS id F1D9440232
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:41:12 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AcQR89D+0B+cH6JAAsNxl0nd9S9TfBz2IznNE0p4Btnhhl2RhyhVDzT4T0n6C8dJHzO5Mtw7up5JGUWADozpfEp9hFcEBAeXzSc7LNmNlEgMuYRjU2WKg+iWgyGo4Wga3/gxKrTWfMW/1t6Sq37wPd/8M20WMwVp5SaYGrJ1q+crj8oOBz3ygXA4gq8Eim+uu+CmajwPjuooSWOGrHfja9NzpMALvlebRro1MdTfZdojesABAcUbYHA7CXEfn5KFNZWx/5N7L5Ync7P+EyoFydGrzWri4lguZp1moYtAbqqcYwWlA4CPPafd0QPCkZV4Besvy2l4US9oDO/HgcgICg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cS3H7jZl2VF1ttxkXLkLxeoZVl6oYsaE79ynlCsYJuA=;
 b=KFrmTztJ+fsSsZ1ET3qrBtImimai5jS/3gPN4owYLkgr/qExMAaTWzkmTBJWi4kuxMLGf1d1Ay0UBZI8b83T5iyGMPXr/tWCwU/A0wHBrWEPrgXmgxpO1z3wJiHmjuwFinq0ij5vjgSG3imuO8meOnr4a2PSgf/jn368qsxpUe2FEH/Nru+E5VvRGI+rofX/aE+W0W+TSk69I7ZbY+0n1g38mGhCQDOrvEYYgrjm8NFdJCL63rg0h57OBk8/7Emd1ezj+xwUNPpJJcT8Ed4TNU38Xq45K2okGesv4B5gYRhgHA/gIrPr7V3xB0GD1IWNb7CuBJOOGD2L0NbN7u43bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cS3H7jZl2VF1ttxkXLkLxeoZVl6oYsaE79ynlCsYJuA=;
 b=RKSzmQefWgiRlcCvLgECL5P0veSPspEWmbe3Gr5JhzQyVkgK6pESRKfK2/5lgeAyqt4GFc2i5rvJ23VOl1Z7+5fg/pVwq8d3SADjCWpl38CbSvE/icVqyplHmZkK9cYqzFnIECi6Of5Cx7jZiw8liRhmxV1im6+3fLvFzg93Mrze1zyzGHfqvuiClvZ47rGRe9kpwtqNmO7jEFnM2r8Yn/HHvT0tT5fiZFCo1aVf7huj30Oq4LkUehm5iz29va4CbHWYmoiqnOUvkDpD91TNStjiDwpFslU/Hfvjc6wCn+8N0/YYJvPg+GD+1U4Oe/7jwv0FkQHaO4rfG0v2FNmKOQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by TYNPR06MB8401.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:41:09 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:41:09 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 10/15] net/jmnd2: support link update
Date: Thu, 31 Dec 2026 10:39:11 +0800
Message-ID: <20261231023917.245044-11-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|TYNPR06MB8401:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3bc1e503-97ed-4af0-8978-930f6960790c
request-id: 9a5f7514-dc56-494c-f264-08df66e78666
X-MS-Office365-Filtering-Correlation-Id: 9a5f7514-dc56-494c-f264-08df66e78666
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|52116014|376014|1800799024|56012099006|6133799003|3023799007|22082099003|18002099003|55112099003|261028144727099003|261026121527099003|261026140227099003|261026130827099003|261026135527099003|261009223027099003|261021130227099003|261021121427099003|261021133027099003|261021135927099003|261021123027099003|261022105027099003|261022075727099003|261022113327099003|261022115727099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: KwsGpb9vtnqI9WKL/HO95nhYW7/YNdY3HGEkk+4Wni6B14nsLmTb+6d81VnH0Iv97O3yxJ0hX8nqmLqLeYecnifAt1VqxR3nySGi6j8GCuo68lCmcK8kVVcnXXlM3F3BzgtCKORwRnQUjTgUnFeW2ITC2plrxVv7mCIXjZ4kEuYxUwx1JJ5kgNSzAsFc8OunRaQjpq6Dn/c8HeRA1tzlI3f5r/mMse1ksVJ8uQomI5TVKTIiJCwMZfpacM1iE9BdfKeCcngNp3wlE08pz8rtBMPyiS0yqMrQW69n+umIB24e39ONPYAK/wK/TyAWEPRtt27x9IZIyGq3AQiB6YAIBbnfA0Um+rdWZ14XzbfDmC69LDr/DGF8WRe36mvKAExoA46th4exq80Bdpiq8vP5Wv0yGA9EUBC/donQvOmOPgePDOV1xOm65gJb+aGr1u3dCE6CsV9sftFO84gWh7n/5RGtawxhCXxdCBTJ24sqoUCG+bw/QDGlAP7VEfOe8HUe/hkljGtzteu+fDBy3D2b6kmJyH0YFUHQdDtCQTC3SXrw0Ae/2OX/Vv6xCIHJ6tTljzdlZxw+y0o9nnpM3O5e+pBRrN+LIBLSMPe1Dx98dCaFaXTF0oOj07dEBUNmjs7vhnEUfZtwSqwXOkWitPUwoCEfGOb+kQeZDjZDdhDOQHF8BvYq0Rfqi8aedRlzuI04lMaYNQGOxS4G9mF96Z+JeAePp1ao+SrIt4LQ8Lv39u8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(52116014)(376014)(1800799024)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(55112099003)(261028144727099003)(261026121527099003)(261026140227099003)(261026130827099003)(261026135527099003)(261009223027099003)(261021130227099003)(261021121427099003)(261021133027099003)(261021135927099003)(261021123027099003)(261022105027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ixRHwfjsEEUJarabCNosVlQfNCcIT+PeigRvTmc5sC2H+/MuDyzRiQqt6wEG?=
 =?us-ascii?Q?0l03c+oEObEyRFCfxpt7t24NhGDsQHBdCVT6kOuvXoFKPmCIsYjLNFzsJeM1?=
 =?us-ascii?Q?8ExAciXCt7O7Ad6MKqXsdg4YinCPkqi2tq1GR3IADaHvx3q9F0qZWNyZS0Zr?=
 =?us-ascii?Q?hlGt6QLMfoKzD/6gok7q5v1s1Km/qgYBzFg2HRas5t/y4ZtQ1Ux1SjZD69ve?=
 =?us-ascii?Q?Kq6H/Qi8YMzTP9NenC/fMdcKnxIK60BF5dZ1bh7X9E+wtX7t/Liq0+k0q41m?=
 =?us-ascii?Q?JFLRt0hXxx0x55HXu79VjfGPQmCPHIPCeoaDclULr4sbGjPFtrf+5lr6MMTq?=
 =?us-ascii?Q?Jnlm5T/hMDshUrrHp33PSi6nbxNCv2L3cBjZYG4OlAjWAa6VN5xG1blpnIh+?=
 =?us-ascii?Q?kHxOWPImSpKwZ735HFnrc1ZftTHe/QxVfBgaOkSGC6HrSIfdGcqdsD1kM0ux?=
 =?us-ascii?Q?cbSDxb2XzdXRd0/m5oZ8N2bctbqkxe/yXRRrLrCf3BUzB6etkHHnwZVDb5xb?=
 =?us-ascii?Q?V9hXFLZgbixw8OJzyfuoWGCnQLOYwfdAYnSxShbQ6OtA0dXMhER59b0G1vtv?=
 =?us-ascii?Q?vr0m2fSgcWfSMA86yUilwxDTgLTY4jWnzALLJbJUgVu5cx5wphELMib0RbVP?=
 =?us-ascii?Q?CH5AX4+AdnmboKPeM5VcZtQwlFsuOaHHLiEaf6SaQhFGV8PKzoY73c5XCGNZ?=
 =?us-ascii?Q?ibKFroDdS+btFk877dkZgvSPwut3VQCSQc8EAeu8kTPGUbwqp6s47+ckV4Tr?=
 =?us-ascii?Q?DawUmwGZJgBbJsLb2YeoaUChQj2Q0e406gYpxnRlVMkdeb1PT/zY53blcA2Q?=
 =?us-ascii?Q?vdhImrlK/F8gKQykyURoEWCAFFiwqWrATOir3ggyWLWE3CKUiXkDNZK3VEoS?=
 =?us-ascii?Q?BENcN7bP5NPUNcD3jdAEp/fwNUszSKpg9U7H9twXLGo1gh32UURNCQym+7AE?=
 =?us-ascii?Q?It+eJYxJhz6g7qunyE6GYBwK/pajYPnwmbedylWlxf1vOisKrzeYMGymi9BD?=
 =?us-ascii?Q?ia7Y26b9AGaOITV1C93UKke4GOrHgb+BwTZHtyB/sKgGnHvAS/tZPbdYZNmF?=
 =?us-ascii?Q?9unUXcp5mCYWpblreAszPlo42UiSTJeO04VNcei7VlVAej/5VJPzAIv00ZvE?=
 =?us-ascii?Q?CnzUL95EDPYYRMGOEd0rp0kdYDBLUuzyBxGp6Eu0imOpiEV0a85l4aopJ1bf?=
 =?us-ascii?Q?tbhvlKA4WjhHwgd8o+Qj6N42Bvbt8mAelIYMLoxT19BMAU4sQNCv2bUncsyO?=
 =?us-ascii?Q?8nzuGax4Mr60n8ygO+78HkYt5vilSyp1AbfhqJ4NSbkIY8DSilp4vZIHMiKM?=
 =?us-ascii?Q?athg9bsCHlggUvMyx2wSS7OoP2kvDoOoUu/Q0r6+K/Vq3mork5Py958vq68V?=
 =?us-ascii?Q?ZeFrXL46rQ45D1iMxcDdWUHz7+WNHWkvh2X9P2a0D+EjsQBIVNh/Si5DoXZs?=
 =?us-ascii?Q?ePoy9hBiGZgZkCi0jkEXWpK58dN9k8uU4KGsm/tVp6+poE7lJVAK25XbWfO8?=
 =?us-ascii?Q?0c3/+T8YEm6q6qKshKHHkvFePlyIxNgwS3NlWTeR3ATcWmyShWPiAx7OtNNI?=
 =?us-ascii?Q?47qH1UlWMjn4/W9UofDs9zhggH0PF4tLBvrQhz0LrOVwo4pWXNrNM7U2XBfH?=
 =?us-ascii?Q?7s415gNSz91GQKPoEXUiEE+zKgMWmdzrYZNJ2disOdqASDdfWuaGY8iCcFNt?=
 =?us-ascii?Q?NQ0LDhbUM6Jmxwp6hF2o7nGOTEyJLujw2CX6HiVi9OWMKICeaK3BUFXeSvzX?=
 =?us-ascii?Q?dDFceEItinAZBeXF69Q/hdkFoQRFZFI=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a5f7514-dc56-494c-f264-08df66e78666
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:41:09.0318 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YAeXfYpsgbG4vDlD3m5FphSUaPKUe7jEo4e0OMExWYEK1nQ/vpihft8wyKJrDB5kzyA0ZBwJHQvfsDmy0OUBSk9wkjBUd3EB4xAKLdP9Wsw=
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

Read the link status and speed from the firmware, and support
set link up and down with a fixed speed.

The firmware reports link changes through the event path of the
common configuration space; handle them in the interrupt callback
when LSC is enabled.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   2 +
 doc/guides/nics/jmnd2.rst          |  20 +-
 drivers/net/jmnd2/jmnd2.h          |   9 +
 drivers/net/jmnd2/jmnd2_ethdev.c   | 514 ++++++++++++++++++++++++++++-
 drivers/net/jmnd2/jmnd2_features.c |  64 ++++
 drivers/net/jmnd2/jmnd2_features.h |  20 ++
 6 files changed, 627 insertions(+), 2 deletions(-)

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index 4b0d22198d..aaf0b7b3eb 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -5,6 +5,8 @@
 ;
 [Features]
 Speed capabilities   = Y
+Link speed configuration = Y
+Link status event    = Y
 Queue start/stop     = Y
 Scattered Rx         = Y
 CRC offload          = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index 5a9f0ba2ce..57c7361dfa 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -62,7 +62,8 @@ Features of the JMND2 PMD are:
 - Multiple Tx and Rx queues
 - Queue start/stop
 - Scattered Rx and multi-segment Tx
-- Speed capabilities
+- Speed capabilities and link speed configuration
+- Link state information and link status event
 - CRC keeping
 - Multi-process, with the data path only in secondary processes
   (see :ref:`jmnd2_limitations`)
@@ -92,6 +93,16 @@ Limitations
   - The requested number of descriptors is clamped to the firmware limit
     and rounded up to a power of two.
 
+- Link:
+
+  - ``rte_eth_dev_set_link_up()`` and ``rte_eth_dev_set_link_down()``
+    configure the hardware on the PF only,
+    and the port must be started first.
+  - The link speed is applied by ``rte_eth_dev_set_link_up()`` only;
+    starting the port does not push ``dev_conf.link_speeds`` to the hardware.
+  - Only a single fixed speed among 25G, 100G and 200G can be requested.
+    Any other value is rejected with ``-EINVAL``.
+
 - MAC addresses:
 
   - ``max_mac_addrs`` is 8 on a VF.
@@ -192,6 +203,13 @@ with a YunbaoFengchi\ |reg| 2.0 NIC adapter.
       dpdk-testpmd -l 8-12 -a 0000:8a:00.1 -- \
           -i --rxq=4 --txq=4 --rxd=1024 --txd=1024 --nb-cores=4
 
+#. Check that the port is probed by the JMND2 PMD::
+
+      testpmd> show port summary all
+      Number of available ports: 1
+      Port MAC Address       Name         Driver         Status   Link
+      0    56:48:4D:47:42:AD 0000:8a:00.1 jmnd2_pci      up       200 Gbps
+
 #. Run the traffic::
 
       testpmd> start
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index 09e94c527e..17a3d7d200 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -217,6 +217,15 @@ struct jmnd2_priv {
 	uint8_t link_status;
 	struct jmnd2_vport_info vport_info;
 
+	uint8_t last_event_path_seq;
+	uint8_t msix_en; /* MSI-X enable bit of the MSI-X capability */
+	/*
+	 * App management thread and jmnd2 interrupt handler thread
+	 * both can change device state, this lock is meant to avoid
+	 * such a contention.
+	 */
+	rte_spinlock_t state_lock;
+	bool lsc_intr_enabled;
 	uint32_t dev_port;			/* Device port number */
 	uint32_t priv_port;			/* priv code for vnet or jmnd*/
 	struct jmnd_dev_attr dev_attr;
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index 4bc349d519..882c1c23e5 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -82,6 +82,167 @@ static const struct jmnd_set_cqe_agg_templ jmnd2_cqe_agg_templ[] = {
 	},
 };
 
+static uint16_t
+jmnd2_set_lsc_irq(struct jmnd2_priv *hw, uint16_t vec)
+{
+	struct jmnd_common_space *p_com_space =
+		hw->pub_data->cfg.p_common_cfg_space;
+
+	rte_write16(vec, (void *)(&p_com_space->event_vector));
+	return rte_read16((void *)(&p_com_space->event_vector));
+}
+
+/* Caller must hold hw->state_lock */
+static int
+jmnd2_update_link_info(struct rte_eth_dev *dev)
+{
+	int ret = 0;
+	struct rte_eth_link link = {0};
+	struct rte_eth_conf *dev_conf = &dev->data->dev_conf;
+
+	ret = jmnd2_get_fw_link_info(dev, &link);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "port%u get link info fail", dev->data->port_id);
+		return ret;
+	}
+
+	link.link_autoneg = !(dev_conf->link_speeds & RTE_ETH_LINK_SPEED_FIXED);
+	rte_eth_linkstatus_set(dev, &link);
+
+	return ret;
+}
+
+static int
+jmnd2_event_path_handler(struct rte_eth_dev *eth_dev,
+			 union jmnd_evt_path_status evt_status,
+			 struct jmnd_common_space *common_space)
+{
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+	struct jmnd_evt_entry *evt_entry_base, *evt_entry;
+	struct jmnd_evt_buff evt_buff;
+	uint32_t raw[sizeof(struct jmnd_evt_buff) / sizeof(uint32_t)];
+	struct rte_eth_link prev_link, cur_link;
+	bool lsc_changed = false;
+	uint8_t offset = 0;
+	uint8_t i;
+	int ret = 0;
+
+	/* Lock cross-repo contract: driver struct must match FW
+	 * event_buffer size, otherwise MMIO over-read + stack corrupt.
+	 */
+	RTE_BUILD_BUG_ON(sizeof(struct jmnd_evt_buff) !=
+			 sizeof(((struct jmnd_common_space *)0)->event_buffer));
+
+	rte_spinlock_lock(&hw->state_lock);
+
+	/* Copy event buffer from MMIO using rte_read32() to avoid direct
+	 * dereference which causes SIGBUS on ARM64.  Use an intermediate
+	 * uint32_t buffer to avoid alignment and strict-aliasing issues
+	 * with casting &evt_buff (alignof(struct jmnd_evt_buff) == 1).
+	 */
+	for (i = 0; i < RTE_DIM(raw); i++)
+		raw[i] = rte_read32(&((uint32_t *)common_space->event_buffer)[i]);
+	memcpy(&evt_buff, raw, sizeof(evt_buff));
+
+	if ((evt_buff.event_seq || hw->last_event_path_seq) &&
+	    (hw->last_event_path_seq == evt_buff.event_seq ||
+	     (uint8_t)(evt_buff.event_seq - hw->last_event_path_seq) > 1))
+		JMND2_DRV_LOG(ERR, "check seq fail, seq:[%u-%u]",
+			      evt_buff.event_seq, hw->last_event_path_seq);
+
+	hw->last_event_path_seq = evt_buff.event_seq;
+
+	if (evt_buff.event_entry_length > JMND_EVT_ENTRY_LEN_MAX) {
+		JMND2_DRV_LOG(ERR, "the entry length=%u is out of range.",
+			      evt_buff.event_entry_length);
+		ret = -EINVAL;
+		goto out;
+	}
+
+	if (!jmnd2_check_event_signature(&evt_buff)) {
+		JMND2_DRV_LOG(ERR, "signature = %u check err", evt_buff.event_signature);
+		ret = -EINVAL;
+		goto out;
+	}
+
+	evt_entry_base = (struct jmnd_evt_entry *)evt_buff.event_entries;
+	while (offset < evt_buff.event_entry_length) {
+		evt_entry = (struct jmnd_evt_entry *)((uint32_t *)evt_entry_base + offset);
+
+		if (evt_entry->event_data_length > JMND_EVT_ENTRY_LEN_MAX - 1) {
+			JMND2_DRV_LOG(ERR,
+				      "the data length=%u is out of range",
+				      evt_entry->event_data_length);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		offset = offset + evt_entry->event_data_length + JMND_EVT_ENTRY_HDR_SIZE;
+		if (offset > evt_buff.event_entry_length) {
+			JMND2_DRV_LOG(ERR,
+				      "the data length is out of range, offset:%u entry_length:%u",
+				      offset, evt_buff.event_entry_length);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		switch (evt_entry->event_type) {
+		case E_EVT_ENTRY_LSC:
+			if (!hw->started)
+				break;
+			rte_eth_linkstatus_get(eth_dev, &prev_link);
+			if (jmnd2_update_link_info(eth_dev) != 0) {
+				JMND2_DRV_LOG(ERR, "Failed to update link info");
+			} else {
+				rte_eth_linkstatus_get(eth_dev, &cur_link);
+				if (prev_link.link_status != cur_link.link_status)
+					lsc_changed = true;
+			}
+			break;
+		default:
+			JMND2_DRV_LOG(INFO, "unsupported event entry type=0x%x",
+				      evt_entry->event_type);
+			break;
+		}
+	}
+
+out:
+	evt_status.event_busy = 0;
+	rte_write8(evt_status.event_path_status, &common_space->evt_status.event_path_status);
+	rte_spinlock_unlock(&hw->state_lock);
+
+	if (lsc_changed)
+		rte_eth_dev_callback_process(eth_dev, RTE_ETH_EVENT_INTR_LSC, NULL);
+
+	return ret;
+}
+
+static void
+jmnd2_parse_event_buff(struct rte_eth_dev *eth_dev)
+{
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+	struct jmnd_common_space *common_space = hw->pub_data->cfg.p_common_cfg_space;
+	union jmnd_evt_path_status evt_status;
+
+	evt_status.event_path_status = rte_read8(&common_space->evt_status.event_path_status);
+	if (evt_status.event_busy == 0) {
+		JMND2_DRV_LOG(DEBUG, "[%u] none interrupt occurred, status = %u.",
+			      hw->dev_port, evt_status.event_path_status);
+		return;
+	}
+
+	if (!evt_status.event_inline) {
+		JMND2_DRV_LOG(DEBUG, "[%u] not inline, status = %u.",
+			      hw->dev_port, evt_status.event_path_status);
+		return;
+	}
+
+	if (jmnd2_event_path_handler(eth_dev, evt_status, common_space)) {
+		JMND2_DRV_LOG(DEBUG, "[%u] event handle failed", hw->dev_port);
+		return;
+	}
+}
+
 static void
 jmnd2_mac_swap(struct jmnd_mac *jmac)
 {
@@ -92,6 +253,18 @@ jmnd2_mac_swap(struct jmnd_mac *jmac)
 	}
 }
 
+static void
+jmnd2_interrupt_handler(void *param)
+{
+	struct rte_eth_dev *eth_dev = (struct rte_eth_dev *)param;
+
+	jmnd2_parse_event_buff(eth_dev);
+
+	if (rte_intr_ack(eth_dev->intr_handle) < 0)
+		JMND2_DRV_LOG(ERR, "port %u failed to ack interrupt",
+			      eth_dev->data->port_id);
+}
+
 static int
 jmnd2_negotiate_all_features(struct rte_eth_dev *eth_dev)
 {
@@ -249,11 +422,283 @@ jmnd2_dev_configure(struct rte_eth_dev *dev)
 	return 0;
 }
 
+static int
+check_speed(uint32_t link_speeds)
+{
+	uint32_t one_speed;
+
+	if (!(link_speeds & RTE_ETH_LINK_SPEED_FIXED)) {
+		JMND2_DRV_LOG(ERR, "Jmnd2 link_speeds 0x%x requires fixed speed", link_speeds);
+		return -EINVAL;
+	}
+
+	one_speed = link_speeds & ~RTE_ETH_LINK_SPEED_FIXED;
+	if (one_speed == 0 || (one_speed & (one_speed - 1))) {
+		JMND2_DRV_LOG(ERR, "Jmnd2 link_speeds 0x%x must specify a single speed",
+			      link_speeds);
+		return -EINVAL;
+	}
+	if ((one_speed & JMND2_SPEED_CAPA) != one_speed) {
+		JMND2_DRV_LOG(ERR, "Jmnd2 link_speeds 0x%x unsupported", link_speeds);
+		return -EINVAL;
+	}
+	return 0;
+}
+
+static uint16_t
+jmnd2_parse_link_speeds(uint32_t link_speeds)
+{
+	switch (link_speeds & ~RTE_ETH_LINK_SPEED_FIXED) {
+	case RTE_ETH_LINK_SPEED_10G:
+		return JMND2_SPEED_10GBASE;
+	case RTE_ETH_LINK_SPEED_25G:
+		return JMND2_SPEED_25GBASE;
+	case RTE_ETH_LINK_SPEED_40G:
+		return JMND2_SPEED_40GBASE;
+	case RTE_ETH_LINK_SPEED_50G:
+		return JMND2_SPEED_50GBASE;
+	case RTE_ETH_LINK_SPEED_100G:
+		return JMND2_SPEED_100GBASE;
+	case RTE_ETH_LINK_SPEED_200G:
+		return JMND2_SPEED_200GBASE;
+	case RTE_ETH_LINK_SPEED_400G:
+		return JMND2_SPEED_400GBASE;
+	default:
+		return JMND2_SPEED_10GBASE;
+	}
+}
+
+static int
+jmnd2_dev_set_link_up(struct rte_eth_dev *dev)
+{
+	struct rte_eth_link link = {0};
+	struct jmnd2_priv *hw = dev->data->dev_private;
+	struct rte_eth_conf *dev_conf = &dev->data->dev_conf;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_cmd_speed_duplex_set_info speed_duplex_info = {0};
+	struct jmnd_cmd_traffic_en_set_info traffic_en_info = {0};
+	int ret = 0;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	rte_spinlock_lock(&hw->state_lock);
+
+	if (!hw->started) {
+		JMND2_DRV_LOG(ERR, "Err eth dev not start, port_id=%u", dev->data->port_id);
+		ret = -EIO;
+		goto unlock;
+	}
+
+	rte_eth_linkstatus_get(dev, &link);
+
+	if (link.link_status == RTE_ETH_LINK_UP)
+		goto unlock;
+
+	link.link_status = RTE_ETH_LINK_UP;
+	link.link_speed = RTE_ETH_SPEED_NUM_NONE;
+	link.link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
+	link.link_autoneg = !(dev_conf->link_speeds & RTE_ETH_LINK_SPEED_FIXED);
+
+	if (hw->dev_attr.is_pf) {
+		if (dev_conf->link_speeds) {
+			ret = check_speed(dev_conf->link_speeds);
+			if (ret) {
+				JMND2_DRV_LOG(ERR,
+					      "Jmnd2 set link up with invalid speeds 0x%x, port_id=%u",
+					      dev_conf->link_speeds, dev->data->port_id);
+				goto unlock;
+			}
+			speed_duplex_info.vport_id = hw->dev_attr.vnic_id;
+			speed_duplex_info.auto_neg = 0;
+			speed_duplex_info.duplex_mode = JMND2_FULL_DUPLEX;
+			speed_duplex_info.speed = jmnd2_parse_link_speeds(dev_conf->link_speeds);
+			link.link_speed = jmnd2_link_speed[speed_duplex_info.speed];
+			ret = jmnd2_cmd_set_speed_duplex(cmd_channel, &speed_duplex_info);
+			if (ret) {
+				JMND2_DRV_LOG(ERR,
+					      "Jmnd2 set link up with speeds 0x%x failed, port_id=%u",
+					      dev_conf->link_speeds, dev->data->port_id);
+				goto unlock;
+			}
+		}
+		traffic_en_info.vport_id = hw->dev_attr.vnic_id;
+		traffic_en_info.enable = 1;
+		ret = jmnd2_cmd_set_traffic_en(cmd_channel, &traffic_en_info);
+		if (ret) {
+			JMND2_DRV_LOG(ERR,
+				      "Jmnd2 set link up Failed, port_id=%u", dev->data->port_id);
+			goto unlock;
+		}
+	}
+
+	rte_eth_linkstatus_set(dev, &link);
+
+unlock:
+	rte_spinlock_unlock(&hw->state_lock);
+	return ret;
+}
+
+static int
+jmnd2_dev_set_link_down(struct rte_eth_dev *dev)
+{
+	struct rte_eth_link link = {0};
+	struct jmnd_cmd_traffic_en_set_info traffic_en_info = {0};
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd2_priv *hw = dev->data->dev_private;
+	int ret = 0;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	rte_spinlock_lock(&hw->state_lock);
+
+	rte_eth_linkstatus_get(dev, &link);
+
+	if (link.link_status == RTE_ETH_LINK_DOWN)
+		goto unlock;
+
+	if (hw->dev_attr.is_pf) {
+		traffic_en_info.vport_id = hw->dev_attr.vnic_id;
+		traffic_en_info.enable = 0;
+		ret = jmnd2_cmd_set_traffic_en(cmd_channel, &traffic_en_info);
+		if (ret) {
+			JMND2_DRV_LOG(ERR,
+				      "Jmnd2 set link down Failed, port_id=%u", dev->data->port_id);
+			goto unlock;
+		}
+	}
+
+	link.link_status = RTE_ETH_LINK_DOWN;
+	rte_eth_linkstatus_set(dev, &link);
+
+unlock:
+	rte_spinlock_unlock(&hw->state_lock);
+	return ret;
+}
+
+static int
+jmnd2_link_update(struct rte_eth_dev *dev, int wait_to_complete __rte_unused)
+{
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	int ret;
+
+	/* lsc has been update link status */
+	if (dev->data->dev_conf.intr_conf.lsc)
+		return 0;
+
+	rte_spinlock_lock(&hw->state_lock);
+	ret = jmnd2_update_link_info(dev);
+	rte_spinlock_unlock(&hw->state_lock);
+
+	return ret;
+}
+
+static int
+jmnd2_intr_enable(struct rte_eth_dev *dev)
+{
+	if (rte_intr_enable(dev->intr_handle) < 0)
+		return -EIO;
+	return 0;
+}
+
+static int
+jmnd2_intr_disable(struct rte_eth_dev *dev)
+{
+	int ret;
+	off_t msix_cap_pos;
+	uint16_t msix_cap_ctrl;
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, struct rte_pci_device);
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	if (rte_intr_disable(dev->intr_handle) < 0)
+		return -EIO;
+	msix_cap_pos = rte_pci_find_capability(pci_dev, RTE_PCI_CAP_ID_MSIX);
+	if (msix_cap_pos > 0) {
+		ret = rte_pci_read_config(pci_dev,
+					  &msix_cap_ctrl,
+					  sizeof(msix_cap_ctrl),
+					  msix_cap_pos + RTE_PCI_MSIX_FLAGS);
+		if (ret == sizeof(msix_cap_ctrl))
+			hw->msix_en = !!(msix_cap_ctrl & RTE_PCI_MSIX_FLAGS_ENABLE);
+	}
+
+	return 0;
+}
+
+static int
+jmnd2_configure_intr(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	int ret;
+
+	if (dev->data->dev_conf.intr_conf.lsc == 0)
+		return 0;
+
+	if (jmnd2_set_lsc_irq(priv, 0) == JMND_MSI_NO_VECTOR) {
+		JMND2_DRV_LOG(ERR, "failed to set lsc intr vector");
+		return -EIO;
+	}
+
+	ret = rte_intr_callback_register(dev->intr_handle,
+					 jmnd2_interrupt_handler,
+					 dev);
+	if (ret < 0) {
+		JMND2_DRV_LOG(ERR, "failed to register lsc intr callback: %d", ret);
+		(void)jmnd2_set_lsc_irq(priv, JMND_MSI_NO_VECTOR);
+		return ret;
+	}
+
+	ret = jmnd2_intr_enable(dev);
+	if (ret < 0) {
+		JMND2_DRV_LOG(ERR, "interrupt enable failed");
+		rte_intr_callback_unregister_sync(dev->intr_handle,
+						  jmnd2_interrupt_handler,
+						  dev);
+		(void)jmnd2_set_lsc_irq(priv, JMND_MSI_NO_VECTOR);
+		return ret;
+	}
+
+	priv->lsc_intr_enabled = true;
+	return 0;
+}
+
+static int
+jmnd2_disable_intr(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	int ret, unreg_ret;
+
+	if (!priv->lsc_intr_enabled)
+		return 0;
+
+	ret = jmnd2_intr_disable(dev);
+	if (ret < 0)
+		JMND2_DRV_LOG(ERR, "port %u failed to disable interrupt",
+			      dev->data->port_id);
+
+	(void)jmnd2_set_lsc_irq(priv, JMND_MSI_NO_VECTOR);
+
+	unreg_ret = rte_intr_callback_unregister_sync(dev->intr_handle,
+						      jmnd2_interrupt_handler,
+						      dev);
+	if (unreg_ret < 0) {
+		JMND2_DRV_LOG(ERR, "port %u failed to unregister interrupt callback: %d",
+			      dev->data->port_id, unreg_ret);
+		if (ret == 0)
+			ret = unreg_ret;
+	}
+
+	priv->lsc_intr_enabled = false;
+	return ret;
+}
+
 static int
 jmnd2_dev_stop_internal(struct rte_eth_dev *dev)
 {
-	int ret = 0, q_ret, i;
+	int ret = 0, q_ret, intr_ret, i;
 	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct rte_eth_link link;
 
 	for (i = 0; i < dev->data->nb_rx_queues; i++) {
 		if (dev->data->rx_queue_state[i] != RTE_ETH_QUEUE_STATE_STARTED)
@@ -279,6 +724,20 @@ jmnd2_dev_stop_internal(struct rte_eth_dev *dev)
 		}
 	}
 
+	/*
+	 * Disable and synchronously unregister the LSC interrupt outside state_lock
+	 * because the interrupt handler acquires state_lock and
+	 * rte_intr_callback_unregister_sync() spins while the handler runs.
+	 */
+	intr_ret = jmnd2_disable_intr(dev);
+	if (intr_ret < 0 && ret == 0)
+		ret = intr_ret;
+
+	rte_spinlock_lock(&priv->state_lock);
+	memset(&link, 0, sizeof(link));
+	rte_eth_linkstatus_set(dev, &link);
+	rte_spinlock_unlock(&priv->state_lock);
+
 	if (ret == 0) {
 		priv->started = 0;
 		dev->data->dev_started = 0;
@@ -397,6 +856,14 @@ jmnd2_dev_start(struct rte_eth_dev *dev)
 			      dev->data->port_id);
 		goto failed;
 	}
+	ret = jmnd2_configure_intr(dev);
+	if (ret < 0)
+		goto failed;
+
+	/* Initialize Link state */
+	rte_spinlock_lock(&hw->state_lock);
+	jmnd2_update_link_info(dev);
+	rte_spinlock_unlock(&hw->state_lock);
 	JMND2_INIT_LOG(DEBUG, "Port %u started successfully.", dev->data->port_id);
 	return 0;
 failed:
@@ -421,6 +888,10 @@ jmnd2_dev_close(struct rte_eth_dev *dev)
 	if (stop_ret != 0)
 		JMND2_DRV_LOG(ERR, "jmnd2 stop failed! ret %d", stop_ret);
 
+	/* reset the NIC */
+	if (dev->data->dev_flags & RTE_ETH_DEV_INTR_LSC)
+		(void)jmnd2_set_lsc_irq(priv, JMND_MSI_NO_VECTOR);
+
 	ret = jmnd2_unbind_net_templates(dev);
 	if (ret != 0)
 		JMND2_DRV_LOG(ERR, "jmnd2 unbind templates fail");
@@ -501,6 +972,40 @@ jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	return 0;
 }
 
+static void
+jmnd2_dev_probe_set_link_up(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_dev_common_cap cap = {0};
+	struct jmnd_cmd_traffic_en_set_info link_force_down_info = {0};
+	int ret;
+
+	/* link force down cap is only meaningful for PF */
+	if (!hw->dev_attr.is_pf)
+		return;
+
+	ret = jmnd2_cmd_get_dev_cap(cmd_channel, JMND_DEV_CAP_COMMON,
+				   hw->dev_attr.vnic_id, sizeof(cap),
+				   (uint8_t *)&cap);
+	if (ret) {
+		JMND2_DRV_LOG(DEBUG, "failed to get common dev cap, ret=%d", ret);
+		return;
+	}
+
+	if (!cap.link_force_down_supported)
+		return;
+
+	link_force_down_info.vport_id = hw->dev_attr.vnic_id;
+	/* 0x817 on crete fw means link force down: enable=0 cancels force, link up */
+	link_force_down_info.enable = 0;
+	ret = jmnd2_cmd_set_traffic_en(cmd_channel, &link_force_down_info);
+	if (ret)
+		JMND2_DRV_LOG(ERR,
+			      "Jmnd2 probe set link up Failed, port_id=%u",
+			      dev->data->port_id);
+}
+
 static int
 jmnd2_vlan_filter_clear(struct rte_eth_dev *dev)
 {
@@ -712,7 +1217,10 @@ static const struct eth_dev_ops jmnd2_eth_ops = {
 	.dev_configure = jmnd2_dev_configure,
 	.dev_start = jmnd2_dev_start,
 	.dev_stop = jmnd2_dev_stop,
+	.dev_set_link_up = jmnd2_dev_set_link_up,
+	.dev_set_link_down = jmnd2_dev_set_link_down,
 	.dev_close = jmnd2_dev_close,
+	.link_update = jmnd2_link_update,
 	.dev_infos_get = jmnd2_infos_get,
 	.rx_queue_start = jmnd2_rx_queue_start,
 	.rx_queue_stop = jmnd2_rx_queue_stop,
@@ -956,6 +1464,7 @@ jmnd2_dev_init(struct rte_eth_dev *eth_dev, void *params)
 
 	memcpy(&priv->cfg, &dev_params->pub_data->cfg, sizeof(struct jmnd_p_cfg));
 	memset(&priv->features, 0, sizeof(priv->features));
+	rte_spinlock_init(&priv->state_lock);
 	priv->dev_port = eth_dev->data->port_id;
 	priv->vendor_id = pci_dev->id.vendor_id;
 	priv->device_id = pci_dev->id.device_id;
@@ -1001,6 +1510,8 @@ jmnd2_dev_init(struct rte_eth_dev *eth_dev, void *params)
 		goto err_exit;
 	}
 
+	jmnd2_dev_probe_set_link_up(eth_dev);
+
 	ret = jmnd2_reset_l2_filter(eth_dev);
 	if (ret != 0) {
 		JMND2_INIT_LOG(ERR, "Fail to reset l2 filter,sfi=%d ret=%d", sfi, ret);
@@ -1119,6 +1630,7 @@ static struct jmnd_class_driver jmnd2_net_driver = {
 	.id_table = pci_id_jmnd2_map,
 	.probe = jmnd2_pci_probe,
 	.remove = jmnd2_pci_remove,
+	.intr_lsc = 1,
 };
 
 /**
diff --git a/drivers/net/jmnd2/jmnd2_features.c b/drivers/net/jmnd2/jmnd2_features.c
index e6b1fb8931..7b3fad2ff4 100644
--- a/drivers/net/jmnd2/jmnd2_features.c
+++ b/drivers/net/jmnd2/jmnd2_features.c
@@ -140,3 +140,67 @@ jmnd2_negotiate_features(struct rte_eth_dev *eth_dev, uint64_t feature_type,
 	*neg_feature = *hw_features & req_features;
 	return jmnd2_set_dev_feature(eth_dev, feature_type, *neg_feature);
 }
+
+const uint32_t jmnd2_link_speed[JMND2_SPEED_MAX] = {
+	[JMND2_SPEED_10GBASE] = RTE_ETH_SPEED_NUM_10G,
+	[JMND2_SPEED_25GBASE] = RTE_ETH_SPEED_NUM_25G,
+	[JMND2_SPEED_40GBASE] = RTE_ETH_SPEED_NUM_40G,
+	[JMND2_SPEED_50GBASE] = RTE_ETH_SPEED_NUM_50G,
+	[JMND2_SPEED_100GBASE] = RTE_ETH_SPEED_NUM_100G,
+	[JMND2_SPEED_200GBASE] = RTE_ETH_SPEED_NUM_200G,
+	[JMND2_SPEED_400GBASE] = RTE_ETH_SPEED_NUM_400G,
+};
+
+static const uint32_t jmnd2_link_duplex[JMND2_DUPLEX_MAX] = {
+	[JMND2_HALF_DUPLEX] = RTE_ETH_LINK_HALF_DUPLEX,
+	[JMND2_FULL_DUPLEX] = RTE_ETH_LINK_FULL_DUPLEX,
+};
+
+int
+jmnd2_get_fw_link_info(struct rte_eth_dev *dev, struct rte_eth_link *link)
+{
+	int ret;
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd_input_dev_attr cmd_in = {0};
+	struct jmnd_output_dev_attr cmd_out = {0};
+	struct jmnd_in_ctx_speed_duplex in_info = {0};
+	struct jmnd_out_ctx_speed_duplex out_info = {0};
+	uint64_t speed_cmd_in[RTE_ALIGN_CEIL(sizeof(struct jmnd_cmd_input_header) +
+					     sizeof(struct jmnd_in_ctx_speed_duplex),
+					     sizeof(uint64_t)) / sizeof(uint64_t)] = {0};
+	uint64_t speed_cmd_out[RTE_ALIGN_CEIL(sizeof(struct jmnd_cmd_output_header) +
+					      sizeof(struct jmnd_out_ctx_speed_duplex),
+					      sizeof(uint64_t)) / sizeof(uint64_t)] = {0};
+
+	cmd_in.vnic_id = priv->dev_attr.vnic_id;
+	ret = jmnd2_cmd_get_dev_link_attr(priv->pub_data->cmd_channel, &cmd_in, &cmd_out);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "port=%u failed to get attr info, ret=%d",
+				  priv->dev_port, ret);
+		return ret;
+	}
+	link->link_status = cmd_out.output.link_state;
+	priv->dev_attr.link_state = link->link_status;
+
+	in_info.vport_id = priv->dev_attr.vnic_id;
+	ret = jmnd2_cmd_get_speed_duplex(priv->pub_data->cmd_channel,
+					speed_cmd_in, speed_cmd_out,
+					&in_info, &out_info);
+	if (ret != 0) {
+		JMND2_DRV_LOG(INFO, "port=%u failed to get speed duplex info, ret=%d",
+			      priv->dev_port, ret);
+		return ret;
+	}
+
+	if (out_info.speed < JMND2_SPEED_MAX)
+		link->link_speed = jmnd2_link_speed[out_info.speed];
+	else
+		link->link_speed = RTE_ETH_SPEED_NUM_UNKNOWN;
+
+	if (out_info.duplex_mode < JMND2_DUPLEX_MAX)
+		link->link_duplex = jmnd2_link_duplex[out_info.duplex_mode];
+	else
+		link->link_duplex = RTE_ETH_LINK_FULL_DUPLEX;
+
+	return 0;
+}
diff --git a/drivers/net/jmnd2/jmnd2_features.h b/drivers/net/jmnd2/jmnd2_features.h
index 4b93e77684..09d08d8fc8 100644
--- a/drivers/net/jmnd2/jmnd2_features.h
+++ b/drivers/net/jmnd2/jmnd2_features.h
@@ -62,6 +62,25 @@ struct jmnd2_features {
 	uint32_t net_global_features; /*cqe padding */
 };
 
+enum jmnd2_link_speed_op {
+	JMND2_SPEED_10GBASE = 1,
+	JMND2_SPEED_25GBASE,
+	JMND2_SPEED_40GBASE,
+	JMND2_SPEED_50GBASE,
+	JMND2_SPEED_100GBASE,
+	JMND2_SPEED_200GBASE,
+	JMND2_SPEED_400GBASE,
+	JMND2_SPEED_MAX,
+};
+
+enum jmnd2_link_duplex_op {
+	JMND2_HALF_DUPLEX = 0,
+	JMND2_FULL_DUPLEX,
+	JMND2_DUPLEX_MAX,
+};
+
+extern const uint32_t jmnd2_link_speed[JMND2_SPEED_MAX];
+
 #define JMND2_TX 1
 #define JMND2_RX 0
 #define JMND2_DEFAULT_FRAMES_MAX 20
@@ -83,5 +102,6 @@ int jmnd2_set_dev_intr_templates(struct rte_eth_dev *dev, uint16_t cmd_op,
 int jmnd2_dev_unbind_templates(struct rte_eth_dev *dev, uint16_t cmd_id, uint16_t cmd_op);
 int jmnd2_negotiate_features(struct rte_eth_dev *eth_dev, uint64_t feature_type,
 			     uint64_t req_features, uint64_t *hw_features, uint64_t *neg_feature);
+int jmnd2_get_fw_link_info(struct rte_eth_dev *dev, struct rte_eth_link *link);
 
 #endif
-- 
2.43.0

