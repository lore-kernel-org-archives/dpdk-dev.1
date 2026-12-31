Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E226606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=WbfUz2Lc
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BEF7840232;
	Thu, 31 Dec 2026 03:39:53 +0100 (CET)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023134.outbound.protection.outlook.com [52.101.127.134])
 by mails.dpdk.org (Postfix) with ESMTPS id 11B2F4022E
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:39:51 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YHq7QdLuwTnnDN8ViW23NRjf8bNN5FStgDg36W54r0eLeOWJcrV/CtaWU6Oj3vkK8zV1ruW6qKRM5KZSHDExuUT7ve+VFNbfYGDgY0d6kOfFp8F6oruCg2nOjjxiOOJn37pKT6d2Yr6K1jeWOneG+ghunf1gaTBjdpUMDNz4e4ptrrqVxN4jlDqW6lA2kJkL63D8e9gdnq9wGuaX0OnNMAYWEtW+VJhliy7E4nLLG3ARqJ7nqbHO3Vt/oIHCURj9Kuklcgcc6ZUGQL/5QXljRC1EtwfUBckiu6xfw78GiRHWVxH3MfpP0Gtk06f5qtcglRjloQ5Rc8cM7050hUUjCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0YqRgBNCdqzKEUMSVKgfIEK/gA1DmAKmvHr97W0Uu2g=;
 b=TaUersiNf1j/pbtIC0RYvB8h89F0oPBDPvzPyePyHAU+enCU7x35+e/tZxx7CDa176gJBkP7MRckZwG1zdDrHlQUbeZ9qlRXcmhEyLIMo3/LDugj0pqMWthQw1vXhJxeJqRtE9BOj6BixpESBhbJu5o3wHPBwDol2Hedwn/o0kOOZOo0uussigWgRRWqjkn5bryeSHvHRFF23YN8tcSlAtfr4geDWQq/x/EooA5hNl8S25sbpMikVk2c2t7hue32amEKu/5Fky3sqytY1CLfYNnP5Qpchpjw8/iExsvfcJ2dwIP0MABJK/ZTGQ90r0pn0IxwfvV1QJnLer74s/VH1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0YqRgBNCdqzKEUMSVKgfIEK/gA1DmAKmvHr97W0Uu2g=;
 b=WbfUz2LcNh912myYyz9exeBZwKIA6uNV9unU+X8aT+JfiZFJwu/RQAlQ2B9pH76yaX9eJIN8KEg0d5v5xNGMG6pxMpJnUR9+4JEotiBCMIWd/gBU6svSzwU931P8ueojBwdW4ozvAUEjqNDCDOJ/eESemPwze3227L25ZJ9qlGd+Ajs7po3PqrW5UeHgyDn6QgOkw9IHq4BZZlUhBVfa5HQWh3JTNFQeU0RxjczXf0EeaKiJEEopUdproMa9nAPdcDGea71+FxHare+rMhzfF8CpVpvhRO8vjakHCvMVkzrnDF9TysJbiF19l4UGs19XmkOi9o7NyYtvk5kBGbqqMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by KUXPR06MB8414.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:39:46 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:39:46 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 02/15] net/jmnd2: add skeleton
Date: Thu, 31 Dec 2026 10:39:03 +0800
Message-ID: <20261231023917.245044-3-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|KUXPR06MB8414:EE_
X-MS-PublicTrafficType: Email
client-request-id: ad97f3c7-40f4-48c8-9bd8-7ee56e11496c
request-id: f86ae91d-d8f0-40ae-eaee-08df66e75524
X-MS-Office365-Filtering-Correlation-Id: f86ae91d-d8f0-40ae-eaee-08df66e75524
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|52116014|261223233116899003|366016|1800799024|56012099006|6133799003|55112099003|18002099003|22082099003|261022075727099003|261022105027099003|261021121427099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261021135927099003|261009223027099003|261026140227099003|261026121527099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: TiCdd6GP3iSiNr4ECcSp1c7N7LI8gXFqdc60i3yANSUXGOkZt2bQn3hDbpPGc5nUbA0WFibST2GxxbOFMnpvg2IRzN9lTnIzrT8XKcpSXRwYLMPS0VsYuE62TFwcKN3MxuGfj2Xr+aTi1z9xkiS+UmWkDWyeasfP3ndg18lAvwSZXsuutt8LczVfnB6RrScHDNS5k6IuZ1LbeYfTZPlPJF8QcklvkVl/8LxlHeO7ScrOe6M5sehHGJJ1DPRXwvxUIfmLueMDfVYXSnDI3kIQ3v6/pMzOjhIHBzTnEQVe/ljdjuXA6896lZkX4RAm/WxY7rRPvNjoFQJ/ny0MNBGsleuztbs81/lfffqxLYdZi23BB2/fMYyrfUz1oE9afVPEFgJ7lE0S9vy+THnzb6G6z99x/EedteZjK0s27PVxORsMoyBjKk/syeOPk5RxXThOXpSFJ2WUvdB/ZTEzC/6w66l80GOP60RwVK1HmDazzNiRgsfZYaeHdPy8pWyh3G5qZwRRZNIeibwehxQkDrR5aJDk9K4rYFvU4ceb81Byb+ih0wuYMldz8CLuyfvunho9gvUqA4M7T5npg5bL4D79o3zt755VDjFShhYdY1HnOlkQ4YZTM88m6tiNcl7MF89OZxZeqxNQSu43GAt3lIc4OboRXOLF2hom/xU96OKr6Ck=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(52116014)(261223233116899003)(366016)(1800799024)(56012099006)(6133799003)(55112099003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261021121427099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261021135927099003)(261009223027099003)(261026140227099003)(261026121527099003)(261028144727099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zulkZR2oXo5y3/ITC+FNfU/uI12oe9skgQdE8KUlNLQDm5ENbsPSMpvdMf3R?=
 =?us-ascii?Q?Nuh1TBzsw9N8Xq8Be3pow2IaPSqNJ202RC34aylh3HU55Hid7FbVdPD9Oe+K?=
 =?us-ascii?Q?07kM/PFJanvAbMQ3HrXRQQ2uWDpgdtoqPcNCdosnEE/mttGyVgNoQDdFEWCO?=
 =?us-ascii?Q?vqRgE0CCFAnxFc1zSAvn50tsYrMUPIasMiMOXUBUjfjzIU0gCjL7zzEYaV3t?=
 =?us-ascii?Q?Mar7Dihq7Gsq4F39FQWAW5WnPKhpXh1xEwUJGgRccEnIVERDYzV6nVFNKDid?=
 =?us-ascii?Q?+ipYM7GsP2nACV2/984Vq2J+bdidRwRS/S0dCyCo+pnnmif4hO05TXLkumlo?=
 =?us-ascii?Q?8ugm/NX6xx9R4R37utFHZBfmpmEvFjVLc2SP/ek17iYFIRS+tkZwoUYXmRpp?=
 =?us-ascii?Q?4M3227uwtvaI8dTBrlxfgKIgCRlI6Zsz6/nLBdHl+UkxAe4yp0fNgbMjFvBz?=
 =?us-ascii?Q?uqYo9o32i2OUTs70+1S2Y794jZNbi7gdMWpjUIWrldLDQJxBCeBGH9egeh0T?=
 =?us-ascii?Q?gih4rtQgBMq4BrblMz6eh7La7HJLBViiFKrvSKcf+e+S/aEfSJJ7jR6UOUUI?=
 =?us-ascii?Q?fpU4eJ2ZdJlvsowag5dp+k3W/pshZs7D9tdeN+ZFWTQcqbnbIC3UkLdrJZAK?=
 =?us-ascii?Q?QDwBJm0qpZG6LVHPmgBuwWH2xxN3jH3+UEa15C7yfJp9ySlIxCcDWm3AJ1/Q?=
 =?us-ascii?Q?bAhvBba0ENMsAztWETY/zSgNBL+5m2uKdRbDADcXm4z5W9ib+RblTBP5AjU4?=
 =?us-ascii?Q?Qqnj5QNMNMhvvL+ZqNsVEqAEFvhVF4EOHg/0jgWJuAmtkdAY+LW3cgQ/A0nX?=
 =?us-ascii?Q?vgvgludVHqoe6YCpfsQ1RbKvBeSqRy+zUoJSR/ZN4QgjopzUXe4KjmrHBp7m?=
 =?us-ascii?Q?K4evUl1ApTCHnwFOshDtpeQsNMNLTGHqEyWGilD2rPR0lc1nxgLSuYu8idrv?=
 =?us-ascii?Q?jk4MtLSO5u5yLXk0qfOFLlUL6Q0Pfd8bWQU1FaIk6yZqo/du40YBORlzvoLB?=
 =?us-ascii?Q?9aGVvp5QFsxXJ1GRgEyHOwLW6HBJt1cNIa2W3odQBv2W0CJ0uhlnpdh+Buk9?=
 =?us-ascii?Q?Hol9wPvb6RT5G343gYiHPZbvfYh2qUO5sQUItom2cOhxMZRDS0gfV0vJE4yN?=
 =?us-ascii?Q?guqTz5vu9t6E/pzFjrFh6S5VSa9yM0vWyZSrbdmPqvfeXLi/iRji/70l39dc?=
 =?us-ascii?Q?NCn+MLHJQc6z5wjvH7zP3V826JhMGV+iA2jyYz5z/RaBVt3qJY+hB6Pkrl0N?=
 =?us-ascii?Q?JFDCBQ5hC36muyXU88v33lv/brbL34j0nnIhHE12sZDh1wbUI2z4iDPslI/5?=
 =?us-ascii?Q?Zg59uRQfRU+vJs/Dj9sDrBqQd4pvQVdLR5tLOGFvzkoJ3weE8gjLrXStPFL3?=
 =?us-ascii?Q?hiAQmQwvg8ILqgiIvPR7d3ikRo3nfOsIfQZDPm+lUkxQIEM85rh5a4JGcALL?=
 =?us-ascii?Q?tWJUwrIToZivaQeWxiWqeHoa7TFHJ6jXy4AtsY9NbNT4MAgMs+HBNWkg68Fg?=
 =?us-ascii?Q?NYTeJV9yOgMz8rpL2p5bjDgudVgrja4Sk0ZMZs3NaCQRiX1WVNGi0KR3qHmO?=
 =?us-ascii?Q?tuve/8qEI614GBIw98pAE4mTSvnKXE6z5Sv4rfzeyzK7BHJa9aOQEcIhF6fh?=
 =?us-ascii?Q?D2Cq8j5iyDYr+NiG1OdmS1Aaluv6E6OFtEAGiCMvXpjM/zYnU/1/TXiTpeJd?=
 =?us-ascii?Q?/C2eSc772X9z/JkcmF41deNhOrrTEjJQAFoRBoeNPbcFVLRZKu65iZvTTka4?=
 =?us-ascii?Q?eoWdiuV3+jUiE14rF12aP7Y6c/khGt8=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f86ae91d-d8f0-40ae-eaee-08df66e75524
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:39:46.3505 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OklBXOkCE7FFaVLeUTFIt0BMFMoF4AdeBjRcn2I0Jvkcdjf0TS0X3rqh/mER60vNCBcR3vSoVYHxienw7Sda5R9snHAjtqsEf7zNLCXHsKY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB8414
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

Add the build infrastructure, the documentation skeleton
and the release notes of the Yunbao JMND2 network poll mode driver
for the YunbaoFengchi 2.0 NIC series of adapters.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 MAINTAINERS                            |   3 +
 doc/guides/nics/features/jmnd2.ini     |   9 ++
 doc/guides/nics/index.rst              |   1 +
 doc/guides/nics/jmnd2.rst              | 117 +++++++++++++++++++++++++
 doc/guides/rel_notes/release_27_03.rst |   5 ++
 drivers/net/jmnd2/jmnd2_ethdev.c       |   4 +
 drivers/net/jmnd2/meson.build          |  13 +++
 drivers/net/meson.build                |   1 +
 8 files changed, 153 insertions(+)
 create mode 100644 doc/guides/nics/features/jmnd2.ini
 create mode 100644 doc/guides/nics/jmnd2.rst
 create mode 100644 drivers/net/jmnd2/jmnd2_ethdev.c
 create mode 100644 drivers/net/jmnd2/meson.build

diff --git a/MAINTAINERS b/MAINTAINERS
index 6057a5f510..c12877409b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1065,6 +1065,9 @@ Yunbao jmnd2
 M: Jayden Tian <jayden.tian@jaguarmicro.com>
 M: Gibson Yang <gibson.yang@jaguarmicro.com>
 F: drivers/common/jmnd2/
+F: drivers/net/jmnd2/
+F: doc/guides/nics/jmnd2.rst
+F: doc/guides/nics/features/jmnd2.ini
 
 Yunsilicon xsc
 M: Renyong Wan <wanry@yunsilicon.com>
diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
new file mode 100644
index 0000000000..07a9f82aad
--- /dev/null
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -0,0 +1,9 @@
+;
+; Supported features of the 'jmnd2' network poll mode driver.
+;
+; Refer to default.ini for the full list of available PMD features.
+;
+[Features]
+Linux                = Y
+ARMv8                = Y
+x86-64               = Y
diff --git a/doc/guides/nics/index.rst b/doc/guides/nics/index.rst
index e20be478f8..f421546793 100644
--- a/doc/guides/nics/index.rst
+++ b/doc/guides/nics/index.rst
@@ -45,6 +45,7 @@ Network Interface Controller Drivers
     ionic
     ipn3ke
     ixgbe
+    jmnd2
     mana
     memif
     mlx4
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
new file mode 100644
index 0000000000..6c38ef6358
--- /dev/null
+++ b/doc/guides/nics/jmnd2.rst
@@ -0,0 +1,117 @@
+..  SPDX-License-Identifier: BSD-3-Clause
+    Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+    All rights reserved.
+
+.. include:: <isonum.txt>
+
+JMND2 Poll Mode Driver
+======================
+
+The JMND2 Ethernet poll mode driver library (``librte_net_jmnd2``)
+provides support for the YunbaoFengchi\ |reg| 2.0 NIC series
+of 25/100/200/400 Gb/s adapters,
+as well as their virtual functions (VF) in SR-IOV context.
+The series covers single-port and dual-port adapters
+in PCIe (CEM) and OCP form factors.
+
+More information about the adapters can be found on the
+`official product page <https://www.jaguarmicro.com/en/products1-5.html>`_.
+
+The PMD relies on the common library ``librte_common_jmnd2``,
+which registers the PCI driver
+and owns the firmware command channel.
+
+
+Design
+------
+
+JMND2 is a pure user space PMD:
+it does not depend on a vendor kernel module nor on a verbs library.
+The data path programs the queues and rings their doorbells directly,
+while the control path (link, MTU, filters, RSS, statistics
+and firmware queries) is carried over a BAR based command channel
+to the device firmware.
+
+The driver is split into two parts:
+
+``drivers/common/jmnd2``
+   Registers the PCI driver ``jmnd2_pci``,
+   negotiates capabilities with the firmware
+   and provides the command channel.
+
+``drivers/net/jmnd2``
+   Registers the ``jmnd2_eth`` class driver
+   which implements the ethdev operations.
+   Every PCI function probed by ``jmnd2_pci`` is handed to it.
+
+As the ethdev port is attached to the PCI device,
+the driver name reported in ``rte_eth_dev_info.driver_name``
+(``Driver name`` in testpmd ``show port info``) is ``jmnd2_pci``.
+
+As the PMD is not a bifurcated driver,
+the PF and the VF must be unbound from the vendor kernel driver
+before the DPDK application starts,
+and a given function cannot be shared with the Linux network stack.
+
+
+.. _jmnd2_limitations:
+
+Limitations
+-----------
+
+- The PMD is not bifurcated.
+  The PF and VF must be bound to ``vfio-pci``, ``igb_uio`` or ``uio_pci_generic``,
+  see :ref:`linux_gsg_binding_kernel`.
+
+- 32-bit architectures, FreeBSD and Windows are not supported.
+
+
+Configuration
+-------------
+
+Environment Configuration
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The PMD has no specific environment requirement beyond the generic ones.
+Both IOVA modes are supported,
+so ``vfio-pci`` with or without IOMMU and ``igb_uio`` can be used.
+
+Firmware Configuration
+~~~~~~~~~~~~~~~~~~~~~~
+
+There is no user visible firmware configuration step.
+The capabilities are negotiated with the firmware when the device is probed:
+the PMD keeps the intersection of the firmware capabilities
+and what it implements, and reports the result through ``rte_eth_dev_info``.
+
+Runtime Configuration
+~~~~~~~~~~~~~~~~~~~~~
+
+The PMD has no device argument.
+
+
+Supported NICs
+--------------
+
+The following YunbaoFengchi\ |reg| 2.0 NIC series adapters
+are supported by the same driver.
+
+Single port adapters:
+
+- YunbaoFengchi\ |reg| 2.0 NIC N1400 Series (1x400GbE)
+
+Dual port adapters:
+
+- YunbaoFengchi\ |reg| 2.0 NIC N2025 Series (2x25GbE)
+- YunbaoFengchi\ |reg| 2.0 NIC N2100 Series (2x100GbE)
+- YunbaoFengchi\ |reg| 2.0 NIC N2200 Series (2x200GbE)
+
+Each PCI function is exposed as one ethdev port.
+A port is identified by the vendor ID ``0x1f53``
+and the device ID ``0x1b20`` for a PF or ``0x1b21`` for a VF.
+
+
+Supported Firmware Versions
+---------------------------
+
+The PMD requires firmware version 10.1.27 or later.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..b6e4e4075e 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,11 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added Yunbao jmnd2 net driver.**
+
+  Added network driver for the YunbaoFengchi 2.0 NIC series of adapters.
+  See the :doc:`../nics/jmnd2` guide for more details.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
new file mode 100644
index 0000000000..4f4b1ea215
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -0,0 +1,4 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
diff --git a/drivers/net/jmnd2/meson.build b/drivers/net/jmnd2/meson.build
new file mode 100644
index 0000000000..99c0da996d
--- /dev/null
+++ b/drivers/net/jmnd2/meson.build
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: BSD-3-Clause
+# Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+# All rights reserved.
+
+if not is_linux or not dpdk_conf.get('RTE_ARCH_64')
+    build = false
+    reason = 'only supported on 64-bit Linux'
+    subdir_done()
+endif
+
+sources = files(
+        'jmnd2_ethdev.c',
+)
diff --git a/drivers/net/meson.build b/drivers/net/meson.build
index 4e8ccb945f..dc85055e18 100644
--- a/drivers/net/meson.build
+++ b/drivers/net/meson.build
@@ -35,6 +35,7 @@ drivers = [
         'intel/ixgbe',
         'intel/cpfl',  # depends on idpf, so must come after it
         'ionic',
+        'jmnd2',
         'mana',
         'memif',
         'mlx4',
-- 
2.43.0

