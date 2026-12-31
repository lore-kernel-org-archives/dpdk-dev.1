Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3090606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=ql8zb++j
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 63D6240242;
	Thu, 31 Dec 2026 03:39:59 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023102.outbound.protection.outlook.com
 [40.107.44.102])
 by mails.dpdk.org (Postfix) with ESMTPS id A85764023E
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:39:57 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XsduzN9CYj3u2oQHLXj9G4IPKywTUDDxdtL26bm+ToFgqKVZeRUhJoWXi2gTS145tR3XkvLKZYQpdc9Z1QkiFULwa6wLfDG472oXU02S2AOnvR8/08hqS1IM/Uo5U8/9qyVAVwDcxKIOxBVLwF8w8lk8Z0ORLox/nfVLDcBo71oODjgK1mD6QjYpvsnOxRBshzzAVgXOZssfOPP1xXQgsOZeS9sE/klS6EZiAtKWTFGT4lImAPcrllaVLbXxaTXg16bvY23X+c7NjKjze7YWjVqcpzgsmaZdz0OE22ak3MVDHRKUbWMWCm1e8glckPDPh6NKGuiNngW62cvmZ2gBuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bDC1Sct0gKSZ9gSLfEWT8hd+FONI/U1NSBy1MSbiUwg=;
 b=q3ah3auESBxEY7NpYHm1pCX4a+41t7UNW/IsX0XNOGlpSDJ/tE1fGs9Bf/4MprRMBZ8OlcrUBuCzJOhFbbNjgUJkXjBj3LMJgY64izu4msXX/2f2Qfuit1lJX1mqNQ9jmAFFb82m187CjbUY51rsYfUD/CjNpH3snFuRvnAKFP6GCRD7ba/Z/WBifcLj7XUaARP+tyPkWOIX2sNuKoWRstOilGt01EBh5mj4MMyvKxX12rTR1QAwyyHGGjN1Xf1trrKF4KaCjMjJotT5/27w+taU9M96XuGouQ80K04i1qptdkltXmHqREIsssB6jGHa8Ob+u3/dXxDHx18ByAnPvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bDC1Sct0gKSZ9gSLfEWT8hd+FONI/U1NSBy1MSbiUwg=;
 b=ql8zb++jrShVW3D3OdgCM4sb/AwGQK+2UQ7trdA+nfU3iMOlR3eh2rwgx85sRMXrM+pIXFZSIMt39KLbyngPLUIFJCsQnvk0ukobsQAAjb0PqYENcjIqhEI9pV+ix9cWrhnyyoKN4o7vt+mnvMGTF2ERX0PyY/hgZcjDjfrsg9fjfOFAE3+FW0iOCBMJANV8+fUrtneoEpCwnDtgJLvWNeRxgRfVFxJrFKGROoE+3iNOaUlHDrFGl9wqGMvsrpr9MPOLXYyXF9aO1tz3sHkeKUVE2HBVlkjLJUsNjYiKpX6Gs6XxWuTrZ3ScKleLjwlhPaqsSoRvHMBBrdKJOGxAOQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by SEYPR06MB5816.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:39:53 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:39:52 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 04/15] net/jmnd2: add probe and remove
Date: Thu, 31 Dec 2026 10:39:05 +0800
Message-ID: <20261231023917.245044-5-jayden.tian@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR01CA0062.apcprd01.prod.exchangelabs.com
 (2603:1096:990:57::6) To TY0PR06MB5305.apcprd06.prod.outlook.com
 (2603:1096:400:210::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|SEYPR06MB5816:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9ec94ce3-5d0b-495f-9204-19eb43b8e5c4
request-id: 79f3c97a-b91b-448f-1273-08df66e758ff
X-MS-Office365-Filtering-Correlation-Id: 79f3c97a-b91b-448f-1273-08df66e758ff
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|52116014|23010399003|366016|261223233116899003|18002099003|22082099003|55112099003|38350700014|10067099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261102130727099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info: X0pOaCMnrJO/C0aIz//72NA5gTKUvVKvfrx6BykmSeKdd6t1lnoJZMptIkF13uhQw7lHaQzrGnqviukqhis8I4tyjSi8txe006xmxhwPwxooLuNBHe2v72HRW34KaGxCYOmumX14ZPJ4LhyKhEF8Jlg+cFhwD72x76rIe/vJKaesZcWFGa7ol/88lT6/StFwqJ1Zl8UaAoo3g74ShRpyZ/LUkZW/W4VFpWfcnzftAWYXnVduWrsBAXWE59n1FeufzJGyisazTjaJkv/SK1noffLTGOf6R2j7YTkHvEowD6UDnyTYIhqRtzUHOaOxOVvpKi4CKl1vy+l55/KdGwDvQYxTnzu9jI+CXC48F1v0tNflgu853viyjj22SN2rxiPXUiRNt6G4IctRL8fRCCGV0xdZzC+O+GKmKO/uJr8lweqvBPkD+2W/zBZSkvyuZkikp8DUU21GcMGvlwxVjXCF5uQV+Bd4PZVMsWqparwxwMKyxqW9y22N4kgEeNHg17KCvSUfDm2IKr7Z4fX2ZTlyDXDju7NOoPjt0KqC0P7Mblewpn2f1V50QKERqhvALPwSS6IsZgzda+xrBEBMEGQ0EDvqDj/3MVIwJgoTRKYso0UK3FnMGDSthPkCNWcP0KdJ0kCHiNpRgVVPneDA/F0Jf2r4QFkU22URmveoKsZV9KHq5UTXEO1lx9u1EcxBpGdnr5f5THxhNP5VxNf2GBva+rwT3gwfY9bggLuA6sH/CEk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(52116014)(23010399003)(366016)(261223233116899003)(18002099003)(22082099003)(55112099003)(38350700014)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261102130727099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?E3M2fF9pwzDtgIszv5Imo6MrYR5+rbR6rOY143bz5V457O7Mc8HXraeNZWOT?=
 =?us-ascii?Q?RSraamM52jqmPmB6FTe2urSCrOkFc7jNnWXGhKyL4x184ixkh3qt6w5f1Nc7?=
 =?us-ascii?Q?VuxYSZ214O+174yEZ0MV+R7wc4/gMn/Doi0PILMbg++VpE0QPoGOinI1yjQZ?=
 =?us-ascii?Q?3MqPcPaZFZQ7YwygO7fDNYcNxQnS+BJ/0DLN//mdnq0i0cwVIMM5KHpYc6M0?=
 =?us-ascii?Q?aXlJh8I8+L1EGI5pd5GRuZPFNqcQIZ3/qFqMZEItVgCE/7k048p6F2bWWgzI?=
 =?us-ascii?Q?AvGPUuWWVj0cLQVqkdg0Yz8hkJwTqbSsF9lqrDMrdKC9IoNk23WZxsGPpBVf?=
 =?us-ascii?Q?nyxsKap7o6eOLoNDc1lMyrrEZ+CImjpfvu5LcU8Q8eS949lr8SrvVxEraQZ4?=
 =?us-ascii?Q?VpE5VHYHUcarWS2I29LJUdqSClnwkBI9IirwcZ70nq1nZsZComhzJrd/Md+K?=
 =?us-ascii?Q?WHFaOGzn8GlgO7pmmUscAfYvNJUFfbcKXZQo18AJiSiYaoYSw4nREJDxADTn?=
 =?us-ascii?Q?Su4xPBOl7N2OpSy4QPHZtXIwPAbJ7Nx6rZ8aIq81Znawvf3M56gHr1PvwOUv?=
 =?us-ascii?Q?DU2qeQ8OP1pXgWalJmwb0jYjw6eJzdwhQ7PvsXOwIocYM8u1oCySsYOW506O?=
 =?us-ascii?Q?Lez0kk16++6Oj1rOcDDPaA9BiQhKwAeyqmx8zoh3mbOSDLWiyCM8ucgr9ojU?=
 =?us-ascii?Q?lny1DFGzJLY08O+atQBCnFogEu9pU36E6HejD1igKz2/DHIPpq/ChF0IyDvB?=
 =?us-ascii?Q?l143/wyt1L18hFoPnMwOImwoHAAEbgz9mHXL8DzHyqJ9AQrLqaTSg7vV6BAk?=
 =?us-ascii?Q?f5ZXynLm/ijX98YFZa1LrlWacXkeCIKNylielUbult3Zz5LZa0YaHvYLrfe6?=
 =?us-ascii?Q?5Rp9bUGZREUqFj6I7v6wbLrrWYmR8bxjpxQJrUql1c/nHfpnHkrqjpUaPVAX?=
 =?us-ascii?Q?7EFisXrjyws9SkBk36uWSWpnnlt4PXHLieq74fZAUdF+eKdFUBUVR3DH5ZDn?=
 =?us-ascii?Q?2Euc5LNBff3Q2Y28WFA4QQLDzx6MR6SoEHNdzk3ZQF5GCthGekH+oqwMLVat?=
 =?us-ascii?Q?9FbwZnTKBt5i0Amf7PSnANxwjjob35a2TGdyjU2k1UOFOioCyIceNyw4mkeQ?=
 =?us-ascii?Q?6QNTu90j/v1yhfFQ9VisMsjYVH0lvtOj5jWxkMlqBYJ4elv8iH4G+0V1eMkc?=
 =?us-ascii?Q?FxYCpPISplNAbIXkgLq8UBnlwwS2Hukt0S43PfgXr5AANl7YingIpy+WW6Ne?=
 =?us-ascii?Q?r3KItjkixDLNjlP6V4YJOOWIaUs52UcMGJP5FBhgLAHeAa821qxDb+yxEJFF?=
 =?us-ascii?Q?teWpRo0Yrel9crUHkI7OpjlOOWcMhdIUznuNFC/fCX8AgMRW+jzvghKUm4kZ?=
 =?us-ascii?Q?2XZJoxRXRWklI9VFiJGI0wd1xwy5ooY3nqRa5Cp6m4tGZLWb5rZtMOSF45bg?=
 =?us-ascii?Q?+SYBwY4MgB+GjRvTdQmiN2648m/v4yklljTMtcMRkJgdrZ1OBjDU5HERfp/n?=
 =?us-ascii?Q?HtmG7ioK4Np4pO4jRIW6YFu+8eqB2CNfKTDf1C/39lJ4wsGvbwtj0yyaX/jR?=
 =?us-ascii?Q?3fsm1/22sfr3qv9OtcTXFpegASEojovQQYfXMRBvNneMLHoJsHBNIX5B7EJl?=
 =?us-ascii?Q?7evis48tV3ssqDNMbct+FWqJMVzV8PmLocnK5PvP8sLmqd3Dk09z4FOXC4qY?=
 =?us-ascii?Q?gzEZZfOzs2zQuWDb77ZYPj20eurLLp5ZQTQNSqS+Tb4emFnsjuNbIOEQFGnQ?=
 =?us-ascii?Q?PZ3jyI4xCXdJ0XZbg/ckXeWPe7xUks0=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79f3c97a-b91b-448f-1273-08df66e758ff
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:39:52.8439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3anm7mROwb2/dS/w0HsiTCkIXzNukbahrdPKmOCwGITUjVI6l2wA7QOmJgC2111S2zRyBf8GICyxxrbmMjBEn/rkX9dvg0GAeyibQOu0J+g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB5816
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

Register the net class driver with its PCI ID table and allocate
an ethdev port for each probed function.

Add the init and driver log types.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 drivers/net/jmnd2/jmnd2.h        |  25 +++++++
 drivers/net/jmnd2/jmnd2_ethdev.c | 122 +++++++++++++++++++++++++++++++
 drivers/net/jmnd2/jmnd2_logs.c   |  13 ++++
 drivers/net/jmnd2/jmnd2_logs.h   |  24 ++++++
 drivers/net/jmnd2/meson.build    |   2 +
 5 files changed, 186 insertions(+)
 create mode 100644 drivers/net/jmnd2/jmnd2.h
 create mode 100644 drivers/net/jmnd2/jmnd2_logs.c
 create mode 100644 drivers/net/jmnd2/jmnd2_logs.h

diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
new file mode 100644
index 0000000000..e58e7bdfe5
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_H_
+#define _JMND2_H_
+
+#include <stdint.h>
+#include <ethdev_driver.h>
+
+#include "jmnd2_common_core.h"
+#include "jmnd2_common_priv.h"
+#include "jmnd2_logs.h"
+
+#define JMND2_DEV_PRIVATE(priv) ((struct jmnd2_priv *)priv)
+
+struct jmnd2_init_info {
+	struct jmnd_public_data *pub_data;
+};
+
+struct jmnd2_priv {
+	struct jmnd_public_data *pub_data;
+};
+
+#endif
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index 4f4b1ea215..7a97be4258 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -2,3 +2,125 @@
  * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
  * All rights reserved.
  */
+#include <rte_common.h>
+#include <rte_pci.h>
+#include <rte_bus_pci.h>
+#include <ethdev_driver.h>
+#include <ethdev_pci.h>
+#include <rte_eal.h>
+
+#include "jmnd2.h"
+#include "jmnd2_logs.h"
+#include "jmnd2_common_core.h"
+
+static const struct rte_pci_id pci_id_jmnd2_map[] = {
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_JMND, PCI_DEVICE_ID_JMND2_PF) },
+	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_JMND, PCI_DEVICE_ID_JMND2_VF) },
+	{
+		.vendor_id = 0,
+	},
+};
+
+static int
+jmnd2_dev_close(struct rte_eth_dev *dev)
+{
+	JMND2_DRV_LOG(DEBUG, "port %u dev close, process type %u", dev->data->port_id,
+		      rte_eal_process_type());
+
+	return 0;
+}
+
+static const struct eth_dev_ops jmnd2_eth_ops = {
+	.dev_close = jmnd2_dev_close,
+};
+
+static int
+jmnd2_dev_init(struct rte_eth_dev *eth_dev, void *params)
+{
+	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(eth_dev, struct rte_pci_device);
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+	struct jmnd2_init_info *dev_params = (struct jmnd2_init_info *)params;
+
+	eth_dev->dev_ops = &jmnd2_eth_ops;
+
+	if (rte_eal_process_type() == RTE_PROC_SECONDARY)
+		return 0;
+
+	rte_eth_copy_pci_info(eth_dev, pci_dev);
+
+	priv->pub_data = dev_params->pub_data;
+
+	return 0;
+}
+
+static int
+jmnd2_dev_uninit(struct rte_eth_dev *eth_dev)
+{
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return 0;
+
+	jmnd2_dev_close(eth_dev);
+
+	return 0;
+}
+
+static int
+jmnd2_pci_probe(struct jmnd_common_device *cdev)
+{
+	struct rte_pci_device *pci_dev = RTE_BUS_DEVICE(cdev->dev, struct rte_pci_device);
+	struct jmnd2_init_info dev_params;
+	int ret;
+
+	JMND2_INIT_LOG_RAW(INFO, "JMND2: %s enter into %s", pci_dev->device.name, __func__);
+
+	dev_params.pub_data = &cdev->pub_data;
+	ret = rte_eth_dev_create(&pci_dev->device, pci_dev->device.name,
+				 sizeof(struct jmnd2_priv),
+				 eth_dev_pci_specific_init, pci_dev,
+				 jmnd2_dev_init, &dev_params);
+	if (ret != 0)
+		JMND2_INIT_LOG(ERR, "dev %s probe failed.", pci_dev->device.name);
+
+	return ret;
+}
+
+static int
+jmnd2_pci_remove(struct jmnd_common_device *cdev)
+{
+	struct rte_pci_device *pci_dev = RTE_BUS_DEVICE(cdev->dev, struct rte_pci_device);
+	struct rte_eth_dev *eth_dev;
+
+	eth_dev = rte_eth_dev_allocated(pci_dev->device.name);
+	if (!eth_dev) {
+		JMND2_INIT_LOG(DEBUG, "device %s has been removed", pci_dev->device.name);
+		return 0;
+	}
+
+	return rte_eth_dev_destroy(eth_dev, jmnd2_dev_uninit);
+}
+
+static struct jmnd_class_driver jmnd2_net_driver = {
+	.drv_class = JMND_CLASS_ETH,
+	.name = "jmnd2_eth",
+	.id_table = pci_id_jmnd2_map,
+	.probe = jmnd2_pci_probe,
+	.remove = jmnd2_pci_remove,
+};
+
+/**
+ * Driver initialization routine.
+ */
+RTE_INIT(rte_jmnd2_pmd_init)
+{
+	int ret;
+
+	jmnd2_common_init();
+
+	ret = jmnd2_class_driver_register(&jmnd2_net_driver);
+	if (ret != 0)
+		JMND2_INIT_LOG(ERR, "failed to register jmnd2 net class driver: %d", ret);
+}
+
+RTE_PMD_EXPORT_NAME(net_jmnd2);
+RTE_PMD_REGISTER_PCI_TABLE(net_jmnd2, pci_id_jmnd2_map);
+RTE_PMD_REGISTER_KMOD_DEP(net_jmnd2, "* igb_uio | uio_pci_generic | vfio-pci");
diff --git a/drivers/net/jmnd2/jmnd2_logs.c b/drivers/net/jmnd2/jmnd2_logs.c
new file mode 100644
index 0000000000..d59c34685c
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_logs.c
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include <rte_log.h>
+
+#include "jmnd2_logs.h"
+
+int jmnd2_logtype_init;
+int jmnd2_logtype_driver;
+
+RTE_LOG_REGISTER_SUFFIX(jmnd2_logtype_init, init, INFO);
+RTE_LOG_REGISTER_SUFFIX(jmnd2_logtype_driver, driver, INFO);
diff --git a/drivers/net/jmnd2/jmnd2_logs.h b/drivers/net/jmnd2/jmnd2_logs.h
new file mode 100644
index 0000000000..30d75481f4
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_logs.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_LOGS_H_
+#define _JMND2_LOGS_H_
+
+#include <rte_log.h>
+
+extern int jmnd2_logtype_init;
+#define RTE_LOGTYPE_JMND2_INIT jmnd2_logtype_init
+extern int jmnd2_logtype_driver;
+#define RTE_LOGTYPE_JMND2_DRIVER jmnd2_logtype_driver
+
+#define JMND2_INIT_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, JMND2_INIT, "%s(): ", __func__, __VA_ARGS__)
+
+#define JMND2_INIT_LOG_RAW(level, ...) \
+	RTE_LOG_LINE(level, JMND2_INIT, __VA_ARGS__)
+
+#define JMND2_DRV_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, JMND2_DRIVER, "%s(): ", __func__, __VA_ARGS__)
+
+#endif /* _JMND2_LOGS_H_ */
diff --git a/drivers/net/jmnd2/meson.build b/drivers/net/jmnd2/meson.build
index 99c0da996d..5c60e44aeb 100644
--- a/drivers/net/jmnd2/meson.build
+++ b/drivers/net/jmnd2/meson.build
@@ -8,6 +8,8 @@ if not is_linux or not dpdk_conf.get('RTE_ARCH_64')
     subdir_done()
 endif
 
+deps += 'common_jmnd2'
 sources = files(
         'jmnd2_ethdev.c',
+        'jmnd2_logs.c',
 )
-- 
2.43.0

