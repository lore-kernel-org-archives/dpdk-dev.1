Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B5B606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=gw7fi8O0
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 80D0D4023A;
	Thu, 31 Dec 2026 03:39:57 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023142.outbound.protection.outlook.com
 [40.107.44.142])
 by mails.dpdk.org (Postfix) with ESMTPS id 5017940238
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:39:55 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zLb3JKFB3ZdhcGgHCWBLFDRQZ4y6TiGa1CUmecmSLoV6riI+DHEksHZQNtfYgafcivGyINSPQJLqXVFNZiFGisUESnnf5JwVyZhgEgv0zyLqIv/KIuXejnc1I6ENZsjeVs7EGsnDPGl7uL6mp7ZyDfJx5KAnGdke42CuNpONjUYoANjaAfgjKlMND0Bjx3T627D13LpbuPxnyWwMVj+zURRfL5pyCP+/CNGkgaEye73WFKMX0OYR88kaeF5Jmn2AFmHgIIkkHMiOxHInsk1FPG+uxSTH2uamvQbTOicdfN86imOlDs4zXA1ByVyJUhDzXmkIHiA6mNLWbKCgDCBuPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D76mVIghXdKAdacNtAY6ZrZ4+bvJ43L1Gtoa/4aQvCM=;
 b=T7oZzsco2NLTfpuQM2rnNjzACyt1nO8dmIM1i5A2ItIRACGIpvmP9ccXLUet5lSYUkzBemFa71SWsTYt5QnQ0So8pmhw9nO3SWTdeaOsJI4JLRrtXjHk2lhsr9Gdrfiy9rPdVRzY0VzV7SbJarQkBjOcT/Mg2CZF3eNsFGGq8mwcJ4HKoTjM/8TGeQ0R/lQOC2uRs8bS0WXkHrSeZkGjH/qxkGAEv5OAbG8zNLJzFIU2Z7Kz7WnUM9hk9PjYYzM70ByM4RsV7aqx+Wris0XHuxYC4CZCQAQWhhQ7KBDtjCasyyX/WJMV7Dek6w7dqTGVr7w3GYFkS/PHYBJqnzPChg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D76mVIghXdKAdacNtAY6ZrZ4+bvJ43L1Gtoa/4aQvCM=;
 b=gw7fi8O0CTjGQrB06Pg5PBX52hVKf876h1e/gSn4N4+PkHFydfjNqcgKCdJt0Lqa1arFsh9f0g2aKPlpEEwrBtCmP7n86dasalv7Lpay0zihdjVm0jp6+vkoyUPv6wwYmtr4tx5+Vgk+V66gonEVkUHxG5cdtP5lzcDpz+DnA60eYhOEX+ylhr+OHXyKjQtkTM9vH5Upr6+/w4h0/r0f5AukY+W4IiViFYl2rjHtAbiyyCd5Jyv0lIzBglsozPKDnDUDYFtOVnfes6861puZnjekLI2uprbeXH81JCKJwRGlvk9JjZXfZgh0LIUKIZwQNvjLJ8IR563WU2bMMtk+ng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by TYNPR06MB8903.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:39:49 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:39:49 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 03/15] common/jmnd2: add PCI driver and class registration
Date: Thu, 31 Dec 2026 10:39:04 +0800
Message-ID: <20261231023917.245044-4-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|TYNPR06MB8903:EE_
X-MS-PublicTrafficType: Email
client-request-id: 41858327-1d39-49dd-8e8f-7e5269f45e92
request-id: acde48c3-f013-4c7d-d1f2-08df66e756f7
X-MS-Office365-Filtering-Correlation-Id: acde48c3-f013-4c7d-d1f2-08df66e756f7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|261223233116899003|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|261022105027099003|261021121427099003|261022113327099003|38350700014|10067099003|260925022911599003|261009223027099003|260925021311599003|260925021911599003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info: RezwkCBwKzQiq1xMbXTkswxifq5H+477GoNQEENbqH1c3Owt4W3wXZpUcekFRBR5+z3CrvTIEEpQA7DdKpz1FIKiDxK7mPatkd4NR7nHh1i3nLjyrr6KduH9AVogD21YiaIAXBNFfW4nfxY0xJKtvaeFliO7Udr9XJFMQ8fCnnTzVpkNmGvy1W4C39FQzc2TvHUOCg8t0dgessfDKMRux4gst0i7Z7gvbg20on0CW6LnTfzKtIZj1sUFK7lfEOVqOacRf59VjdDY1F/hlRiLfy2UvhibqyE6Pooawwx7lVXPcKohZ9rwDpN/BjwJvwsDJ5VAfxzQr4ZUqIV7AKAHof0tHcLVfWZ5cyEQWv3Bf0uKTQmYrUsB6z1S83oRPelCx33khOTe7TIZhBFV0nNmU3ebhm9jJd4BNjskYjY+oPc0IOBK85CadCJo6h2qIgynUS2Qz9seQS+7J86mio3fNyzlzlEKU7+1N99fFdeO8LNzngFeRKVJFNkhp8IQm3S98GVnhNlSG4Zo5o1kbBqVz8Cql1Vp+fmgJEDtMrjBHXxb6dKhw01eSAM42RJeDnCl2IZ+a8r63pMUhxorevDpwHZ7RmZcM6/NamnN5Qv1bWw1/4yblp8K+DIZDQ4JkKJAL89rNytJn4l5V1wyGFOWVgZsMImgFtfC6VaC3GqWU0fUEVHSzY01WCNvCguoOeKwHonTahMux2XBSCQqn6WopAW3wdIONUWggMnU/8E34kI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(261022105027099003)(261021121427099003)(261022113327099003)(38350700014)(10067099003)(260925022911599003)(261009223027099003)(260925021311599003)(260925021911599003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(6133799003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9lVkrZW8FZtDlJYaJ0AKKChpTd7hJM5be6DldOJ+fickbf6eUtzhD/XG+h1E?=
 =?us-ascii?Q?g0c15fKikjaBeZjb4VbgVw6Zk8Uf/S9PHFThKw/hLpQPxxEwc/Xe+4sg6S8i?=
 =?us-ascii?Q?Bbq5swrkj8DwltFMNeUEUiCHu2kj7FfIrfTMqVoJaq1ONqibkEcBfVJS05e/?=
 =?us-ascii?Q?iPyVLwzWU9XMxMDnXWwNCCyZ39iNIx5+BpZBnuQ0uffdR5QamecjzZJVcd8t?=
 =?us-ascii?Q?O9PEsq20T7YyeHo5Ujv8AZZqashRWUms6/ffVb7XIJ9M4wBhig88o6JQHkvV?=
 =?us-ascii?Q?G8yRiN4PDOYUsigzjR7jSbnRtuPHHOnZXYLAo7PRtxbsHWKblb+/ATScN0+w?=
 =?us-ascii?Q?s3OCHKcveNyZ3HevSgX58Gp6jgVYa+qTFrD/qfdHqsiwbOXGhUhocHcVXV2s?=
 =?us-ascii?Q?PJrVOLyaPDtOjhuHa+c/DTj7XtM2NAm/10O34LVh4hJ0FRZmC4TuffetjeQa?=
 =?us-ascii?Q?+uqB+fXj8uglPt/DhC7BNdLSCkPVV6FjeZIkjvEjHamk0QSfk7L56gA0rjCj?=
 =?us-ascii?Q?0Tvt7O+F7jA/FTihIz3QVCPoiJ+oE2Hnnd0bhTiQa1BpiDoMjYVknjPzzMFy?=
 =?us-ascii?Q?coBKE/jKPq6w64BTWpv9hcx0f9rieq0EQ1DtUv/pNvY+i7WC2JM5M/nGL81D?=
 =?us-ascii?Q?HNFJFriX6dDPVB97+Iwamiu5kuBr/+YF3zFmNAWBlmHrSFWGYXHg8UBri5/t?=
 =?us-ascii?Q?pdNmflxl3Ig8YOaLY/9TrwphrTtdSvvfyqPdinnVPTCKbjtVubmWwFaA17Sa?=
 =?us-ascii?Q?MHJt7cQf6P7rXSgNKU2lYC2ZtY2iUKuczp0vJeFqy2325DVaLw14+Z2653ln?=
 =?us-ascii?Q?ogFOauISjavgIUYB+rouLOSU+L/nwn7TE5hV0GvRMHtwjBCgH/HuzkZoT2h1?=
 =?us-ascii?Q?HVpPUMRk5ib3awn29x1l0WH0Wqr+fFxYQo5o+Z+qEvJpwzdtNoMWKUG4fjTU?=
 =?us-ascii?Q?TkNNNW/yih9PD0YdjGdVAQT3aWkQOxgGyapecd6RA6Qs6jgVT2hniPwIURa7?=
 =?us-ascii?Q?bHQJFDFmgNdZ5eE/MDehqOFB/BACY4xo6sEq5S64v7I1uewDHGf4+JiyovB7?=
 =?us-ascii?Q?wut/fJFKgfyNVoehAibvoIvgDsT1oZ2jGYs0j4fPkU0iok9yytR2J1kbTirv?=
 =?us-ascii?Q?U2EZCA/HN81061sXHBztZZZsXtJUYNkKUpkltBn8nBJuEKY6sKPq9pTTT6pe?=
 =?us-ascii?Q?jFqW4q9UPoILoWGGbAIdfgONMSVo2igq0EqFTxKImdW6961nUfV8MRyQIEtO?=
 =?us-ascii?Q?zVsUiSZs6rW5E0iF4eXppv+XbdIYmUxdsJSvfwezyqMzKj3m/aeKGD5mCrL2?=
 =?us-ascii?Q?8p+Ywm/WtwMU5GReqxSqXlx2rA6hyU9Wyoav7Pfoau1zS4ADlmGBxDJ+vjFL?=
 =?us-ascii?Q?407O/fMdtnKEKs1/ByZTMm0nY0XAQ86kjnCyL1RmUFiZ0YfazpVqVExzc/kC?=
 =?us-ascii?Q?HGA5abtwtOD8e1xQNd/XsB1pKGOQNgBT9u2WXAXXon41PDQG855F/3h8L7Q0?=
 =?us-ascii?Q?HSKxZUtIj1HA+dKut+glGUAVJkbugsO27ExDMHLyFyZ3GKas899zcKu+1nX3?=
 =?us-ascii?Q?2heJLq+4YoEE3BpYHLo+YpmpsWehjlKrOfeRtZlLdNHbXf5GVzkQF+En0Z9i?=
 =?us-ascii?Q?Cy9R/KZV9HTsxCxle4BBiQ+QQaJsIH++RoHfX+ipfKkzG5mEkIqqFX8X4P1d?=
 =?us-ascii?Q?UG7qVZLgpzvbn62yWbIx0vr5ppUmzlb5jFDhhVwq2+Q9Cekf0TONZdhL4Xuf?=
 =?us-ascii?Q?lehmisJ363VIsDnvnM1NtEDb02OLeRw=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acde48c3-f013-4c7d-d1f2-08df66e756f7
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:39:49.5752 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G+XN2YnEP5asYjTQRF3M6NO74urnucCj9lGKvCQ4iPMp+3HNU5UN45+vHL8wAklAoSWX1mtXh7mQPh0DMxccC9OUOtlBjKS6m5+g9yVPkLo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR06MB8903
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

The PCI device of a JMND2 function is probed by the common library,
which maps the BARs once and then hands the device to the registered
class drivers.

Add the class driver registration API and the PCI driver whose ID
table is the union of the tables of the registered class drivers.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 drivers/common/jmnd2/jmnd2_common_core.c | 326 +++++++++++++++++++++++
 drivers/common/jmnd2/jmnd2_common_core.h |  27 ++
 drivers/common/jmnd2/jmnd2_common_pci.c  | 179 +++++++++++++
 drivers/common/jmnd2/jmnd2_common_priv.h | 115 ++++++++
 drivers/common/jmnd2/meson.build         |   2 +
 5 files changed, 649 insertions(+)
 create mode 100644 drivers/common/jmnd2/jmnd2_common_core.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_core.h
 create mode 100644 drivers/common/jmnd2/jmnd2_common_pci.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_priv.h

diff --git a/drivers/common/jmnd2/jmnd2_common_core.c b/drivers/common/jmnd2/jmnd2_common_core.c
new file mode 100644
index 0000000000..35d7bfa3e7
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_core.c
@@ -0,0 +1,326 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ *
+ * Small portions derived from code Copyright(c) 2010-2014 Intel Corporation
+ * and Copyright 2013-2014 6WIND S.A.
+ */
+#include <errno.h>
+#include <pthread.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <bus_pci_driver.h>
+#include <eal_export.h>
+#include <rte_common.h>
+#include <rte_errno.h>
+
+#include "jmnd2_common_core.h"
+
+static pthread_mutex_t devices_list_lock = PTHREAD_MUTEX_INITIALIZER;
+static bool jmnd_common_initialized;
+
+/* Head of list of drivers. */
+static TAILQ_HEAD(jmnd_drivers, jmnd_class_driver) drivers_list =
+				TAILQ_HEAD_INITIALIZER(drivers_list);
+
+/* Head of devices. */
+static TAILQ_HEAD(jmnd_devices, jmnd_common_device) devices_list =
+				TAILQ_HEAD_INITIALIZER(devices_list);
+
+/* Match the PCI Driver and Device using the ID Table */
+static bool
+jmnd_pci_match(const struct rte_pci_id *id_table_map,
+	       const struct rte_pci_device *pci_dev)
+{
+	const struct rte_pci_id *id_table;
+
+	for (id_table = id_table_map; id_table->vendor_id != 0;
+	     id_table++) {
+		/* check if device's identifiers match the driver's ones */
+		if (id_table->vendor_id != pci_dev->id.vendor_id &&
+		    id_table->vendor_id != RTE_PCI_ANY_ID)
+			continue;
+		if (id_table->device_id != pci_dev->id.device_id &&
+		    id_table->device_id != RTE_PCI_ANY_ID)
+			continue;
+		if (id_table->subsystem_vendor_id !=
+		    pci_dev->id.subsystem_vendor_id &&
+		    id_table->subsystem_vendor_id != RTE_PCI_ANY_ID)
+			continue;
+		if (id_table->subsystem_device_id !=
+		    pci_dev->id.subsystem_device_id &&
+		    id_table->subsystem_device_id != RTE_PCI_ANY_ID)
+			continue;
+		if (id_table->class_id != pci_dev->id.class_id &&
+		    id_table->class_id != RTE_CLASS_ANY_ID)
+			continue;
+
+		return true;
+	}
+
+	return false;
+}
+
+static bool
+jmnd_cdev_match(struct jmnd_class_driver *driver, struct jmnd_common_device *cdev)
+{
+	struct rte_pci_device *pci_dev = NULL;
+
+	if (jmnd2_dev_is_pci(cdev->dev) && driver->id_table) {
+		pci_dev = RTE_BUS_DEVICE(cdev->dev, struct rte_pci_device);
+		return jmnd_pci_match(driver->id_table, pci_dev);
+	}
+
+	JMND2_COMMON_LOG(DEBUG, "device bus %s, driver name %s, not match",
+			cdev->dev->bus->name,
+			driver->name);
+	if (jmnd2_dev_is_pci(cdev->dev)) {
+		pci_dev = RTE_BUS_DEVICE(cdev->dev, struct rte_pci_device);
+		JMND2_COMMON_LOG(DEBUG, "pcie bdf %u:%u:%u", pci_dev->addr.bus,
+				pci_dev->addr.devid, pci_dev->addr.function);
+	}
+	return false;
+}
+
+static struct jmnd_class_driver *
+driver_get(struct jmnd_common_device *cdev, uint32_t class)
+{
+	struct jmnd_class_driver *driver;
+
+	TAILQ_FOREACH(driver, &drivers_list, next) {
+		if ((uint32_t)driver->drv_class == class) {
+			if (jmnd_cdev_match(driver, cdev))
+				return driver;
+		}
+	}
+	return NULL;
+}
+
+static int
+drivers_remove(struct jmnd_common_device *cdev, uint32_t enabled_classes)
+{
+	struct jmnd_class_driver *driver;
+	int local_ret = -ENODEV;
+	unsigned int i = 0;
+	int ret = 0;
+
+	while (enabled_classes) {
+		if ((enabled_classes & RTE_BIT32(i)) != 0) {
+			driver = driver_get(cdev, RTE_BIT32(i));
+			if (driver != NULL) {
+				local_ret = driver->remove(cdev);
+				if (local_ret == 0)
+					cdev->classes_loaded &= ~RTE_BIT32(i);
+				else if (ret == 0)
+					ret = local_ret;
+			}
+			enabled_classes &= ~RTE_BIT32(i);
+		}
+		i++;
+	}
+	if (local_ret != 0 && ret == 0)
+		ret = local_ret;
+	return ret;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_class_driver_register)
+int
+jmnd2_class_driver_register(struct jmnd_class_driver *driver)
+{
+	int ret;
+
+	ret = jmnd2_common_driver_on_register_pci(driver);
+	if (ret != 0)
+		return ret;
+
+	TAILQ_INSERT_TAIL(&drivers_list, driver, next);
+	return 0;
+}
+
+static void
+jmnd_common_driver_init(void)
+{
+	jmnd2_common_pci_init();
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_common_init)
+void
+jmnd2_common_init(void)
+{
+	if (jmnd_common_initialized)
+		return;
+
+	jmnd_common_driver_init();
+	jmnd_common_initialized = true;
+}
+
+static int
+drivers_probe(uint32_t user_classes, struct jmnd_common_device *cdev)
+{
+	struct jmnd_class_driver *driver;
+	uint32_t enabled_classes = 0;
+	int ret = -EINVAL;
+
+	TAILQ_FOREACH(driver, &drivers_list, next) {
+		if ((driver->drv_class & user_classes) == 0)
+			continue;
+
+		if (!jmnd_cdev_match(driver, cdev))
+			continue;
+
+		if ((cdev->classes_loaded & driver->drv_class) && !driver->probe_again) {
+			JMND2_COMMON_LOG(ERR, "device %s is already probed by %s",
+					cdev->dev->name, driver->name);
+			ret = -EEXIST;
+			goto probe_err;
+		}
+
+		ret = driver->probe(cdev);
+		if (ret != 0) {
+			JMND2_COMMON_LOG(ERR, "Failed to load driver %s",
+					driver->name);
+			goto probe_err;
+		}
+		enabled_classes |= driver->drv_class;
+	}
+	if (!ret) {
+		cdev->classes_loaded |= enabled_classes;
+		return 0;
+	}
+
+probe_err:
+	enabled_classes &= ~cdev->classes_loaded;
+	drivers_remove(cdev, enabled_classes);
+
+	return ret;
+}
+
+static struct jmnd_common_device *
+to_jmnd_device(struct rte_device *dev)
+{
+	struct jmnd_common_device *cdev;
+
+	pthread_mutex_lock(&devices_list_lock);
+	TAILQ_FOREACH(cdev, &devices_list, next) {
+		if (dev == cdev->dev)
+			break;
+	}
+	pthread_mutex_unlock(&devices_list_lock);
+	return cdev;
+}
+
+static void
+jmnd_common_dev_release(struct jmnd_common_device *cdev)
+{
+	if (cdev == NULL)
+		return;
+
+	pthread_mutex_lock(&devices_list_lock);
+	TAILQ_REMOVE(&devices_list, cdev, next);
+	pthread_mutex_unlock(&devices_list_lock);
+
+	free(cdev);
+}
+
+int
+jmnd2_common_dev_remove(struct rte_device *dev)
+{
+	int ret = -ENODEV;
+	struct jmnd_common_device *cdev = to_jmnd_device(dev);
+
+	if (cdev) {
+		ret = drivers_remove(cdev, cdev->classes_loaded);
+		if (ret == 0) {
+			if (jmnd2_dev_is_pci(cdev->dev))
+				rte_pci_unmap_device(RTE_BUS_DEVICE(cdev->dev,
+						struct rte_pci_device));
+
+			jmnd_common_dev_release(cdev);
+		}
+	}
+
+	return ret;
+}
+
+static struct jmnd_common_device *
+jmnd_common_dev_create(struct rte_device *dev)
+{
+	struct jmnd_common_device *cdev;
+
+	cdev = calloc(1, sizeof(*cdev));
+	if (!cdev) {
+		JMND2_COMMON_LOG(ERR, "Device allocation failure.");
+		rte_errno = ENOMEM;
+		return NULL;
+	}
+	cdev->dev = dev;
+
+	pthread_mutex_lock(&devices_list_lock);
+	TAILQ_INSERT_HEAD(&devices_list, cdev, next);
+	pthread_mutex_unlock(&devices_list_lock);
+	return cdev;
+}
+
+int
+jmnd2_common_dev_probe(struct rte_device *dev, uint32_t dev_class)
+{
+	uint32_t classes = dev_class;
+	int ret = 0;
+	struct jmnd_common_device *cdev = NULL;
+	struct rte_pci_device *pci_dev = NULL;
+	bool pci_dev_mapped = false;
+
+	JMND2_COMMON_LOG(INFO, "probe device \"%s\".", dev->name);
+	cdev = to_jmnd_device(dev);
+	if (cdev != NULL) {
+		/*
+		 * Probe again: the device is already mapped and initialized,
+		 * only let the class drivers probe again.
+		 */
+		if (classes & ~cdev->classes_loaded) {
+			JMND2_COMMON_LOG(ERR, "cannot add classes 0x%x to probed device %s",
+					classes & ~cdev->classes_loaded, dev->name);
+			ret = -ENOTSUP;
+		} else {
+			ret = drivers_probe(classes, cdev);
+		}
+		return ret;
+	}
+
+	cdev = jmnd_common_dev_create(dev);
+	if (!cdev) {
+		JMND2_COMMON_LOG(ERR, "create jmnd dev err!");
+		ret = -ENOMEM;
+		goto class_err;
+	}
+
+	if (jmnd2_dev_is_pci(dev)) {
+		pci_dev = RTE_BUS_DEVICE(cdev->dev, struct rte_pci_device);
+		ret = rte_pci_map_device(pci_dev);
+		if (ret) {
+			JMND2_COMMON_LOG(WARNING, "failed to map pci device, ret=%d!", ret);
+			goto class_err;
+		}
+		pci_dev_mapped = true;
+		cdev->pub_data.bar_addr[0] = (void *)pci_dev->mem_resource[0].addr;
+		JMND2_COMMON_LOG(DEBUG, "bar0 mapped, len=%zu",
+				 (size_t)pci_dev->mem_resource[0].len);
+	}
+
+	/* load the class drivers */
+	ret = drivers_probe(classes, cdev);
+	if (ret != 0) {
+		JMND2_COMMON_LOG(ERR, "classes 0x%x, no matching driver loaded", classes);
+		goto class_err;
+	}
+
+	return 0;
+class_err:
+	if (pci_dev_mapped && jmnd2_dev_is_pci(dev)) {
+		pci_dev = RTE_BUS_DEVICE(cdev->dev, struct rte_pci_device);
+		rte_pci_unmap_device(pci_dev);
+	}
+	jmnd_common_dev_release(cdev);
+	return ret;
+}
diff --git a/drivers/common/jmnd2/jmnd2_common_core.h b/drivers/common/jmnd2/jmnd2_common_core.h
new file mode 100644
index 0000000000..f9eb652532
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_core.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_COMMON_CORE_H_
+#define _JMND2_COMMON_CORE_H_
+
+#include <stdbool.h>
+#include <stdint.h>
+
+#include <rte_compat.h>
+
+#include "jmnd2_common_logs.h"
+#include "jmnd2_common_priv.h"
+
+bool
+jmnd2_dev_is_pci(const struct rte_device *dev);
+
+__rte_internal
+int
+jmnd2_class_driver_register(struct jmnd_class_driver *driver);
+
+__rte_internal
+void
+jmnd2_common_init(void);
+
+#endif /* _JMND2_COMMON_CORE_H_ */
diff --git a/drivers/common/jmnd2/jmnd2_common_pci.c b/drivers/common/jmnd2/jmnd2_common_pci.c
new file mode 100644
index 0000000000..3b4b5b0f11
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_pci.c
@@ -0,0 +1,179 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ *
+ * Small portions derived from code Copyright 2020 Mellanox Technologies Ltd.
+ */
+
+#include <stdlib.h>
+#include <string.h>
+
+#include <bus_pci_driver.h>
+#include <rte_common.h>
+
+#include "jmnd2_common_core.h"
+
+static struct rte_pci_id *jmnd_pci_id_table;
+
+static int
+jmnd_common_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
+		      struct rte_pci_device *pci_dev)
+{
+	return jmnd2_common_dev_probe(&pci_dev->device, JMND_CLASS_ETH);
+}
+
+static int
+jmnd_common_pci_remove(struct rte_pci_device *pci_dev)
+{
+	return jmnd2_common_dev_remove(&pci_dev->device);
+}
+
+static struct rte_pci_driver jmnd_common_pci_driver = {
+	.driver = {
+		.name = "jmnd2_pci",
+	},
+	.probe = jmnd_common_pci_probe,
+	.remove = jmnd_common_pci_remove,
+	.drv_flags = RTE_PCI_DRV_INTR_LSC,
+};
+
+static int
+pci_id_table_size_get(const struct rte_pci_id *id_table)
+{
+	int table_size = 0;
+
+	for (; id_table->vendor_id != 0; id_table++)
+		table_size++;
+	return table_size;
+}
+
+static bool
+pci_id_exists(const struct rte_pci_id *id, const struct rte_pci_id *table,
+	      int next_idx)
+{
+	int i;
+
+	for (i = 0; i < next_idx; i++) {
+		if (id->device_id == table[i].device_id &&
+		    id->vendor_id == table[i].vendor_id &&
+		    id->subsystem_vendor_id == table[i].subsystem_vendor_id &&
+		    id->subsystem_device_id == table[i].subsystem_device_id)
+			return true;
+	}
+	return false;
+}
+
+static void
+pci_id_insert(struct rte_pci_id *new_table, int *next_idx,
+	      const struct rte_pci_id *id_table)
+{
+	/* Traverse the id_table, check if entry exists in new_table;
+	 * Add non duplicate entries to new table.
+	 */
+	for (; id_table->vendor_id != 0; id_table++) {
+		if (!pci_id_exists(id_table, new_table, *next_idx)) {
+			/* New entry; add to the table. */
+			new_table[*next_idx] = *id_table;
+			(*next_idx)++;
+		}
+	}
+}
+
+bool
+jmnd2_dev_is_pci(const struct rte_device *dev)
+{
+	return strcmp(dev->bus->name, "pci") == 0;
+}
+
+static int
+pci_ids_table_update(const struct rte_pci_id *driver_id_table)
+{
+	const struct rte_pci_id *id_iter;
+	struct rte_pci_id *updated_table;
+	struct rte_pci_id *old_table;
+	int num_ids = 0;
+	int i = 0;
+
+	old_table = jmnd_pci_id_table;
+	if (old_table)
+		num_ids = pci_id_table_size_get(old_table);
+	num_ids += pci_id_table_size_get(driver_id_table);
+	/* Increase size by one for the termination entry of vendor_id = 0. */
+	num_ids += 1;
+	updated_table = calloc(num_ids, sizeof(*updated_table));
+	if (!updated_table)
+		return -ENOMEM;
+	if (old_table == NULL) {
+		/* Copy the first driver's ID table. */
+		for (id_iter = driver_id_table; id_iter->vendor_id != 0;
+		     id_iter++, i++)
+			updated_table[i] = *id_iter;
+	} else {
+		/* First copy existing table entries. */
+		for (id_iter = old_table; id_iter->vendor_id != 0;
+		     id_iter++, i++)
+			updated_table[i] = *id_iter;
+		/* New id to be added at the end of current ID table. */
+		pci_id_insert(updated_table, &i, driver_id_table);
+	}
+	/* Terminate table with empty entry. */
+	updated_table[i].vendor_id = 0;
+	jmnd_common_pci_driver.id_table = updated_table;
+	jmnd_pci_id_table = updated_table;
+	free(old_table);
+	return 0;
+}
+
+int
+jmnd2_common_driver_on_register_pci(struct jmnd_class_driver *driver)
+{
+	int ret;
+
+	if (driver->id_table != NULL) {
+		ret = pci_ids_table_update(driver->id_table);
+		if (ret != 0) {
+			JMND2_COMMON_LOG(ERR, "failed to update PCI ID table for %s: %d",
+					driver->name, ret);
+			return ret;
+		}
+	}
+
+	if (driver->probe_again)
+		jmnd_common_pci_driver.drv_flags |= RTE_PCI_DRV_PROBE_AGAIN;
+	if (driver->intr_lsc)
+		jmnd_common_pci_driver.drv_flags |= RTE_PCI_DRV_INTR_LSC;
+	if (driver->intr_rmv)
+		jmnd_common_pci_driver.drv_flags |= RTE_PCI_DRV_INTR_RMV;
+
+	return 0;
+}
+
+void
+jmnd2_common_pci_init(void)
+{
+	const struct rte_pci_id empty_table[] = {
+		{
+			.vendor_id = 0
+		},
+	};
+
+	/* All jmnd PMDs constructor runs at same priority. So any of the PMD
+	 * including this one can register the PCI table first. If any other
+	 * PMD(s) have registered the PCI ID table, No need to register an empty
+	 * default one.
+	 */
+	if (jmnd_pci_id_table == NULL && pci_ids_table_update(empty_table))
+		return;
+	rte_pci_register(&jmnd_common_pci_driver);
+}
+
+RTE_FINI(jmnd_common_pci_finish)
+{
+	if (jmnd_pci_id_table != NULL) {
+		/* Constructor doesn't register with PCI bus if it failed
+		 * to build the table.
+		 */
+		rte_pci_unregister(&jmnd_common_pci_driver);
+		free(jmnd_pci_id_table);
+	}
+}
diff --git a/drivers/common/jmnd2/jmnd2_common_priv.h b/drivers/common/jmnd2/jmnd2_common_priv.h
new file mode 100644
index 0000000000..dc55a16e22
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_priv.h
@@ -0,0 +1,115 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_COMMON_PRIV_H_
+#define _JMND2_COMMON_PRIV_H_
+
+
+#include <stdbool.h>
+#include <stdint.h>
+#include <sys/queue.h>
+
+#include <rte_bitops.h>
+#include <rte_pci.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif /* __cplusplus */
+
+#define PCI_MAX_BAR_NUM 6
+
+#define PCI_VENDOR_ID_JMND			0x1F53
+#define PCI_DEVICE_ID_JMND2_PF 0x1B20
+#define PCI_DEVICE_ID_JMND2_VF 0x1B21
+
+enum jmnd_eswitch_mode {
+	JMND_ESWITCH_LEGACY,
+};
+
+enum e_jmnd_evt_entry_type {
+	E_EVT_ENTRY_LSC = 0x201,
+};
+
+struct jmnd_evt_entry {
+	uint16_t event_data_length : 8;
+	uint16_t event_sub_type : 8;
+	uint16_t event_type;
+	uint8_t event_data[];
+};
+
+/* sizes in double words */
+#define JMND_EVT_ENTRY_LEN_MAX 7
+#define JMND_EVT_ENTRY_HDR_SIZE 1
+#define JMND_EVT_BUFF_HDR_SIZE 1
+
+struct jmnd_evt_buff {
+	/* dw0 */
+	uint8_t bd_size : 3; /* for cq event */
+	uint8_t bd_type : 2; /* for cq event */
+	uint8_t rsv : 2; /* for cq event */
+	uint8_t wrap_counter : 1; /* for cq event */
+	uint8_t event_seq;
+	uint8_t event_signature;
+	uint8_t event_entry_length;
+	/* dw1-dw7 event_entries, max JMND_EVT_ENTRY_LEN_MAX DWORDS */
+	uint8_t event_entries[JMND_EVT_ENTRY_LEN_MAX * 4];
+};
+
+enum jmnd_class {
+	JMND_CLASS_ETH = RTE_BIT32(0),
+};
+
+struct jmnd_public_data {
+	void *bar_addr[PCI_MAX_BAR_NUM];
+};
+
+struct jmnd_common_device {
+	struct rte_device *dev;
+
+	TAILQ_ENTRY(jmnd_common_device) next;
+	struct jmnd_public_data pub_data;
+	uint32_t classes_loaded;
+};
+
+/**
+ * Initialization function for the driver called during device probing.
+ */
+typedef int (jmnd_class_driver_probe_t)(struct jmnd_common_device *cdev);
+
+/**
+ * Uninitialization function for the driver called during hot-unplugging.
+ */
+typedef int (jmnd_class_driver_remove_t)(struct jmnd_common_device *cdev);
+
+/**
+ * A structure describing a jmnd common class driver.
+ */
+struct jmnd_class_driver {
+	TAILQ_ENTRY(jmnd_class_driver) next;
+	enum jmnd_class drv_class;            /**< Class of this driver. */
+	const char *name;                     /**< Driver name. */
+	jmnd_class_driver_probe_t *probe;     /**< Device probe function. */
+	jmnd_class_driver_remove_t *remove;   /**< Device remove function. */
+	const struct rte_pci_id *id_table;    /**< ID table, NULL terminated. */
+	uint8_t probe_again;
+	/**< Device already probed can be probed again to check new device. */
+	uint8_t intr_lsc; /**< Supports link state interrupt. */
+	uint8_t intr_rmv; /**< Supports device remove interrupt. */
+};
+
+/* Common bus driver: */
+
+int jmnd2_common_dev_probe(struct rte_device *pci_dev, uint32_t dev_class);
+int jmnd2_common_dev_remove(struct rte_device *pci_dev);
+
+/* Common PCI bus driver: */
+
+void jmnd2_common_pci_init(void);
+int jmnd2_common_driver_on_register_pci(struct jmnd_class_driver *driver);
+
+#ifdef __cplusplus
+}
+#endif /* __cplusplus */
+
+#endif /* _JMND2_COMMON_PRIV_H_ */
diff --git a/drivers/common/jmnd2/meson.build b/drivers/common/jmnd2/meson.build
index 47e438062b..84a851e890 100644
--- a/drivers/common/jmnd2/meson.build
+++ b/drivers/common/jmnd2/meson.build
@@ -10,5 +10,7 @@ endif
 
 deps += ['bus_pci', 'pci']
 sources = files(
+        'jmnd2_common_core.c',
         'jmnd2_common_logs.c',
+        'jmnd2_common_pci.c',
 )
-- 
2.43.0

