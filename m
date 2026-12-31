Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D7D606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=bXc5MrY1
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EDE7E40235;
	Thu, 31 Dec 2026 03:40:42 +0100 (CET)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022110.outbound.protection.outlook.com [40.107.75.110])
 by mails.dpdk.org (Postfix) with ESMTPS id 489FB40203
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:40:40 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Edm87j8nMG/9l9GVN0nuRpPMbSzlbWS67wuvaY+0lZFtq3CHmuuqy0VKXwaU6kqW6scj/LCAGxTgZj6Osvpq3IxtWq+Slwne4c6raR4fDrlMunx613q1URM6W0rkfVvwv925KoayXkOhcjn26sftQ5F+gpa8MEF63ZNWeeG5Ge5DpoFOWfqjj9io7YSSD2sMb1gltU/G9MIpcDOeM6WQdAJWV5X7hoK3c/S2UUSDAHhuXok+a33xxXrcLgDQ/XFjn/NjACjA6pLpyMkR2NwrtqmkB+2TEcYOO2SdjC0RSUeR/FGyMCGNsp+0YSvZC8QLtfhWv0bU/qO+Q8zGvh+8EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GpcvQrU0K2diJ9BEUZwGOasffgbWHjc1nfuN0uvOAoA=;
 b=BJtoHPt2UTbdYdaj1ZROubSDTnGIFtWn2w34vMCidJIomlHPjbk71ILlkk3/q4KmdXJrgR8gRuWH0nPeQKc7v720vIdZqnacz7oJcWJY+T7ekGR7OxNyYjz3HPlKo9W/5q5v/HDMXuFRYnfPlegKGf2I2IpYWJZGkeppBbRfE4Mmhz+opbWV0vBteoju8nrBLs1o1qwZy9D0I18Em64vUvxuW+cV60+sFzfzb0cPoNGVUSTTj+RdDlA7XE8oDZYxYYpzOAgbn4YykHIyjhxNQd5Z6WIVk3vsnZfFu2bamkyAw7MNRcH18JC0hi6aT45eBjkQ02J4QiVjXAsyreAZbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GpcvQrU0K2diJ9BEUZwGOasffgbWHjc1nfuN0uvOAoA=;
 b=bXc5MrY1ACPPFWNTfDDm/0BgHMvS4kbXH87wwwV+j7D5f1b+7J+kxdCqY92oLg9z5aaGY/cgEaLJgILN9+dZtmjmPD1rKxK0XZs+7ES6E1prElpVC9AqkUiS6V92S8OXk7wvEQtkvcoKQ9RnJov+Bdl/Dto2G88tZp3dZUVRAv8jdnQWuZZTVqErfXW6wtsvkNdK32EWFhCJ0qNiNR8pOq3d8Yyizqmw2NqZiPlAEYYFrc0GLNBBWsWI8pTftURLQoZUupCUwowIRjd5h97lIHI0THK6Xcu4DbOtL4V36GS21TUT/f6xtaVEb8Q/kk1tTvnCAqaUnrdqJrgvsjcQZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by TYNPR06MB8853.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:40:34 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:40:34 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 07/15] net/jmnd2: add device init
Date: Thu, 31 Dec 2026 10:39:08 +0800
Message-ID: <20261231023917.245044-8-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|TYNPR06MB8853:EE_
X-MS-PublicTrafficType: Email
client-request-id: 33080615-6801-4e8d-b51e-a7743d9c3cee
request-id: 689076b0-026c-457f-7c9d-08df66e771ae
X-MS-Office365-Filtering-Correlation-Id: 689076b0-026c-457f-7c9d-08df66e771ae
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|52116014|261223233116899003|376014|18002099003|22082099003|55112099003|38350700014|10067099003|261026135527099003|261026130827099003|261026140227099003|261022115727099003|261028144727099003|261022105027099003|261022113327099003|261021130227099003|261021121427099003|261022075727099003|261021133027099003|261021123027099003|261026121527099003|261021135927099003|261102123227099003|261009223027099003|6133799003|21046099003|260925021311599003|260925021911599003|260925022911599003|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 8jThD26RW/Rn7m0VIAECAAnL8GXkiCZSas/O5r1tO0sunwrkLMD4T9vplzN0PCZxZa5S7Cd2bqD6FqaocYfVNA0kJbDSz9D3CDYfSiYWLc1inhIpfKIy/LMfWsjuCVZlFP+Gd+YclcYEHdVGjyiB8JX6m24l7GcPnuGJIXzfU4A0NorcJjjsPMsLjzUj8lwVTL6so5Vfwb9So85IbRLxp8yKAzhWexRAAg0N+L/KVnVFngmHBoEJMU5DKhAbCTKKbjPvqtW3BxBxCF3kWjm89WRVpaollRDpE4xmPGqM2VlFFGaSUx/M1U7gPUhsyNyX7nTyjgrZp6D/wTicqAhBYRcDzobBfxE2RAM7NaSf2aUiV4kvQ0Z3uQuNfd6FVvLLl27ellwSMmVFnUAygx3GG+0BEriWBZfNxDifb2e5A11dlCTrw8/k5jb1IGr01CNuB4pUUI2GqEoydAhtQuorQv8QYSJreWj5MDD8iRNp28BqO1SVzhaDS+nhR36PNrgZhVjdzjblc4x05kl9Z19f9pwznYa2Q1Y6eLn6oMtusbZaAybCuuvEtWC8zUSOtIPdiOlna853JrUuyGgJZBKlRDhUddr9c6cG/Bi6E2Qzjn9IAeT/Tk2X+farCiyEK8BqQ/iRTJ+BkXtjp/X6fE9NCRlqdAPT41hcYLy6KYpn28B8aJ+tdsGRpWEWuLwpIeRKNMQ6ajb1JRBbHX6UTx723RmO6Odc8AcRtfqaDrwdh30=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(261223233116899003)(376014)(18002099003)(22082099003)(55112099003)(38350700014)(10067099003)(261026135527099003)(261026130827099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021130227099003)(261021121427099003)(261022075727099003)(261021133027099003)(261021123027099003)(261026121527099003)(261021135927099003)(261102123227099003)(261009223027099003)(6133799003)(21046099003)(260925021311599003)(260925021911599003)(260925022911599003)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5jSueavFsdUyv4T5CpirqzBavTC42ncLz4x83onh85YQWT6N0N8iIFrbwK5q?=
 =?us-ascii?Q?KSY4s5HZARyNnsRiomle/ptL9pM2MOQLOjncyzSfPS6AHd3JTSZFSJgbWcNN?=
 =?us-ascii?Q?jVO9JHZUENdJzOEDZ1Eea4AYNX71x+ash149JeT7Y75PRo9Aig42uPLkBQp3?=
 =?us-ascii?Q?ms23b31bLCJf2ced9n8KXConfrVwW/eoFzi3YK0zTAMdSgTkOIDAkS0CNxGF?=
 =?us-ascii?Q?rNz94Y4Q5/UoaA6dArE57LzE9jBVs6pRdDYaNYcHYBucJ+QS5gh61Xj3Wsqg?=
 =?us-ascii?Q?YyKfSrJX3lIR8mTORkgcBLaB5GrQRM2Eog+sQ7h+0Z+bctk69xtNaL4wmTIw?=
 =?us-ascii?Q?wXh5Rb1n6Ktvloxj4y83DQEEHmAJhkQwAokqyZokoqmLfSyBSE0Ywyhjo2kw?=
 =?us-ascii?Q?CmlmJKnCh4d6nfW1yLRC+ihseyWRHhwisC3WeE2sTKdY26teT2/maoW1YOW6?=
 =?us-ascii?Q?c0Yj7sqNXAhQvg/DIV9V7bE8hScOf5LTrC0ynw+uUJqQfZglvmiN4nfxfjpL?=
 =?us-ascii?Q?7ydYabfznSaw3u5E8g3MZ72ESeVlMk2Uwur2+2rieamJh5h7YYtNWZrb+Z6J?=
 =?us-ascii?Q?fHfDOGSK3poxTKV02tVmne6dfxRagtDku76xftJaTx0+UPj+BrgMyi2RC6FW?=
 =?us-ascii?Q?M95fPbQMZKgHGjsRj71d9HvMazP1FwjF0PhhKwseueMjAOxKHMt81gfmbHvM?=
 =?us-ascii?Q?JvxliHYXF9otDWlpVJMUI9SNwQfWLeCxxi4jfyMf9wGCGNhwZSjoI8M2/u+c?=
 =?us-ascii?Q?BLRF4oLzsFGI2By2hC/bADewTiM95/U8LcWj3hWS0lAEP1Yb8ZsqbCVBb2wj?=
 =?us-ascii?Q?uImA0sbzR/avVIADVmlRl9+xXz9zkVOKs31RucSL833JO43dCO8lFg2UNUum?=
 =?us-ascii?Q?9us1tXZmpCIgQozDyIQYX7gUQ1eKiO4Uzx63x/MH4+LW20UR5j7bKKpXgCnK?=
 =?us-ascii?Q?W2Qe+TjGwpPeVuj5KtKftEImLHJHRoBgxynwl/kAoIy9HiQ1/ObF3CvO251e?=
 =?us-ascii?Q?Bmm+hOPHVggYbEhHazz/DGM5x1eWGLkce5zACMOVcEBUGTHAJxk3W48jEohH?=
 =?us-ascii?Q?TmP2LP75koQv5IxRgO6IDXbXTmszZ4yYpn3XG2Bu8IvKee8RledivtFN5T8k?=
 =?us-ascii?Q?XBmIgfuOWZIj7IhnplNyEWrNMPV51gTDYRX/MuxTGCz1GHmEPNbMvahAelR0?=
 =?us-ascii?Q?AAHQ+sa2vpFl7Y24wSCPot3/iCsjDgtxq3mk+/i0hxJTMRkqAs/roiYaGxrO?=
 =?us-ascii?Q?YqcTtUMruRk8jnVYjHgtZ6gMH261tQwshu5KQYeSZs8OSK/k/Ymg+ClAe64e?=
 =?us-ascii?Q?8m41KupVKmpURMYHDZyrPsKJegY/IfaBSbebfwcmOeLtPLEhXx4yoXayuUhA?=
 =?us-ascii?Q?EWRuj8IVouqC5K1ZOegppW0z3j2vE7/qpumxiaBoowjob30udYBAv7SZaZgU?=
 =?us-ascii?Q?edsg5t19IifK37porWAqYHqyRX66tvvWPfP/MwnAShssKn/JgB2Bye7dfnRv?=
 =?us-ascii?Q?S+NdshyrJhuQ36aXnEBS2E2ciARXPmMBGjVc73are5hBMr1cCg/N+kYwdb4O?=
 =?us-ascii?Q?KFFpIasfZ9L/+ztV64oQAJkJ15t50HmHUzamozbvPCJWukm/Xa8EBYgCYRc5?=
 =?us-ascii?Q?OrjHibOh0d0JXX/ZFGFSZunm4ATmylz+Rk1GCcWARfT1CnK5KgGXLa3zi4uk?=
 =?us-ascii?Q?QWRQqM2W+SJZe8JMERn+myAklVjv4jU8p3EOOabvnWF7Ve7PRiydMjhULs5T?=
 =?us-ascii?Q?M/cG1kCapPNXV3yyuqzSqZ2TIByfgB8=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 689076b0-026c-457f-7c9d-08df66e771ae
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:40:34.2833 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HBEqpXJU+baOXnn3OhPvV5CCkC+sd29qjUK98j2Jmsg+BlQa5NFYo7jzbbhfrB0TkVJvlPFhYlIOHmPCP9FT9A0v8su2i/Ov3T+Aq3nsS78=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR06MB8853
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

Initialize the function at probe: read the firmware version, set the
device type, get the function index (SFI) and the device attributes,
negotiate the netdev and offload features, and bind the default CQE
and interrupt aggregation templates.

Read the permanent MAC address: a PF gets it from the device
attributes, a VF asks the firmware, and a random address is used
when none is set. Reset the L2 filter of a PF, clear the vport context
and the VLAN filter that a previous user may have left on a VF,
and program the default MAC address into the device.

Report the device limits and capabilities.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   1 +
 doc/guides/nics/jmnd2.rst          |  15 +
 drivers/net/jmnd2/jmnd2.h          | 101 +++-
 drivers/net/jmnd2/jmnd2_common.c   |  18 +
 drivers/net/jmnd2/jmnd2_common.h   |  14 +
 drivers/net/jmnd2/jmnd2_ethdev.c   | 790 +++++++++++++++++++++++++++++
 drivers/net/jmnd2/jmnd2_ethdev.h   |  12 +
 drivers/net/jmnd2/jmnd2_features.c | 116 +++++
 drivers/net/jmnd2/jmnd2_features.h |  85 ++++
 drivers/net/jmnd2/jmnd2_hwrm.c     |  98 ++++
 drivers/net/jmnd2/jmnd2_hwrm.h     |  17 +
 drivers/net/jmnd2/meson.build      |   3 +
 12 files changed, 1269 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/jmnd2/jmnd2_common.c
 create mode 100644 drivers/net/jmnd2/jmnd2_common.h
 create mode 100644 drivers/net/jmnd2/jmnd2_ethdev.h
 create mode 100644 drivers/net/jmnd2/jmnd2_features.c
 create mode 100644 drivers/net/jmnd2/jmnd2_features.h
 create mode 100644 drivers/net/jmnd2/jmnd2_hwrm.c
 create mode 100644 drivers/net/jmnd2/jmnd2_hwrm.h

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index 07a9f82aad..93b5e0fcfb 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -4,6 +4,7 @@
 ; Refer to default.ini for the full list of available PMD features.
 ;
 [Features]
+Speed capabilities   = Y
 Linux                = Y
 ARMv8                = Y
 x86-64               = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index 6c38ef6358..adfe7f5c08 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -54,6 +54,14 @@ before the DPDK application starts,
 and a given function cannot be shared with the Linux network stack.
 
 
+Features
+--------
+
+Features of the JMND2 PMD are:
+
+- Speed capabilities
+
+
 .. _jmnd2_limitations:
 
 Limitations
@@ -63,6 +71,13 @@ Limitations
   The PF and VF must be bound to ``vfio-pci``, ``igb_uio`` or ``uio_pci_generic``,
   see :ref:`linux_gsg_binding_kernel`.
 
+- MAC addresses:
+
+  - ``max_mac_addrs`` is 8 on a VF.
+    On a PF it is the unicast filter count reported by the firmware,
+    capped at ``RTE_ETH_NUM_RECEIVE_MAC_ADDR``.
+  - The default MAC address occupies the first entry of the unicast list.
+
 - 32-bit architectures, FreeBSD and Windows are not supported.
 
 
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index e58e7bdfe5..e259e88ce7 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -6,20 +6,119 @@
 #define _JMND2_H_
 
 #include <stdint.h>
+#include <unistd.h>
+#include <sys/queue.h>
+#include <rte_bitops.h>
+#include <rte_time.h>
+#include <rte_pci.h>
+#include <rte_io.h>
 #include <ethdev_driver.h>
 
+#include "jmnd2_cmd_api.h"
 #include "jmnd2_common_core.h"
 #include "jmnd2_common_priv.h"
+#include "jmnd2_dev_cmds.h"
+#include "jmnd2_features.h"
 #include "jmnd2_logs.h"
+#include "jmnd2_common.h"
+
+#define COMMON_CAP_TYPE 0x1
+#define NET_CAP_TYPE 0x2
+#define RDMA_CAP_TYPE 0x3
+#define RESOURCE_CAP_TYPE 0x4
+
+#define JMND2_MAX_UC_MAC_NUM 8
+#define JMND2_MAX_MC_MAC_NUM 8
+
+#define JMND2_SPEED_CAPA ( \
+			 RTE_ETH_LINK_SPEED_200G | \
+			 RTE_ETH_LINK_SPEED_100G | \
+			 RTE_ETH_LINK_SPEED_25G)
 
 #define JMND2_DEV_PRIVATE(priv) ((struct jmnd2_priv *)priv)
 
+/* QSIZE: number of ring descs */
+#define JMND2_MIN_QSIZE 64
+#define JMND2_MAX_QSIZE 8192
+#define JMND2_QSIZE_ALIGN 2
+
+#define JMND2_NUM_VLANS 2
+#define JMND2_PKT_OVERHEAD_MAX (RTE_ETHER_HDR_LEN + RTE_VLAN_HLEN * JMND2_NUM_VLANS)
+
+#define JMND2_MRU_MAX 10240
+#define JMND2_MRU(mtu)\
+			((mtu) + JMND2_PKT_OVERHEAD_MAX)
+
+#define JMND2_MTU_MAX (JMND2_MRU_MAX - JMND2_PKT_OVERHEAD_MAX)
+#define JMND2_MAX_PKT_LEN JMND2_MRU_MAX
+#define JMND2_MIN_RX_BUFSIZE 256
+#define JMND2_MAX_SFI_NUM 4096
+
+#define JMND2_STARTUP 0
+#define JMND2_FEATURE_OK 1
+#define JMND2_DEV_OK 2
+
+struct jmnd2_cmd_transport_mem {
+	void *cmd_in_mem;
+	void *cmd_out_mem;
+};
+
+#define JMND2_VPORT_VF				RTE_BIT32(0)
+#define JMND2_VPORT_TRUSTED_VF_EN		RTE_BIT32(1)
+
+struct jmnd2_vport_info {
+	uint16_t attr_flag;
+	uint32_t uc_num;
+	uint32_t mc_num;
+	struct rte_ether_addr *uc_addrs;
+
+	struct rte_ether_addr *mc_addrs;
+};
+
+struct jmnd2_cmd_chnl {
+	struct jmnd_cmd_channel *adminq;
+	struct jmnd_cmd_channel *cmdp;
+	const struct rte_memzone *entry_base;
+	uint8_t adminq_valid;
+	uint8_t cmdp_valid;
+};
+
 struct jmnd2_init_info {
 	struct jmnd_public_data *pub_data;
 };
 
 struct jmnd2_priv {
-	struct jmnd_public_data *pub_data;
+	struct {
+		void *bar_addr[PCI_MAX_BAR_NUM];
+		struct jmnd_p_cfg cfg;
+		struct jmnd2_features features;
+		struct jmnd2_cmd_chnl cmd_chnl;
+		uint8_t dev_type;
+		uint16_t device_id;
+		uint16_t vendor_id;
+		uint16_t fw_ver_major;
+		uint16_t fw_ver_minor;
+		uint16_t fw_revision;
+		uint16_t max_queue_size;
+		struct jmnd2_cmd_transport_mem cmd_mem;
+		struct jmnd_public_data *pub_data;
+		struct jmnd2_features fs_cap;
+	};
+	uint16_t subsystem_vendor_id;
+	uint16_t subsystem_device_id;
+	uint8_t revision_id;
+	uint16_t max_queue_pairs;
+	uint16_t started;
+	/* Device properties. */
+	uint8_t link_status;
+	struct jmnd2_vport_info vport_info;
+
+	uint32_t dev_port;			/* Device port number */
+	uint32_t priv_port;			/* priv code for vnet or jmnd*/
+	struct jmnd_dev_attr dev_attr;
 };
 
+#define JMND2_PF(vport)		(!((vport)->attr_flag & JMND2_VPORT_VF))
+#define JMND2_VF(vport)		((vport)->attr_flag & JMND2_VPORT_VF)
+
 #endif
diff --git a/drivers/net/jmnd2/jmnd2_common.c b/drivers/net/jmnd2/jmnd2_common.c
new file mode 100644
index 0000000000..78dcf0feb3
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_common.c
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include <rte_pci.h>
+#include <bus_driver.h>
+#include <bus_pci_driver.h>
+#include "jmnd2_common.h"
+#include "jmnd2_ethdev.h"
+#include "jmnd2.h"
+
+struct jmnd_cmd_channel *
+jmnd2_get_cmd_channel(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = dev->data->dev_private;
+
+	return priv->pub_data->cmd_channel;
+}
diff --git a/drivers/net/jmnd2/jmnd2_common.h b/drivers/net/jmnd2/jmnd2_common.h
new file mode 100644
index 0000000000..7a37cec9e5
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_common.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_COMMON_H_
+#define _JMND2_COMMON_H_
+
+#include "ethdev_driver.h"
+#include "jmnd2_dev_cmds.h"
+
+struct jmnd_cmd_channel *
+jmnd2_get_cmd_channel(struct rte_eth_dev *dev);
+
+#endif
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index 7a97be4258..ac8b20afe6 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -2,16 +2,42 @@
  * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
  * All rights reserved.
  */
+#include <inttypes.h>
+#include <sys/queue.h>
+#include <stdio.h>
+#include <errno.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <stdarg.h>
+
 #include <rte_common.h>
+#include <rte_interrupts.h>
+#include <rte_byteorder.h>
+#include <rte_debug.h>
 #include <rte_pci.h>
 #include <rte_bus_pci.h>
+#include <rte_ether.h>
 #include <ethdev_driver.h>
 #include <ethdev_pci.h>
+#include <rte_memory.h>
 #include <rte_eal.h>
+#include <rte_errno.h>
+#include <rte_malloc.h>
+#include <rte_dev.h>
 
 #include "jmnd2.h"
 #include "jmnd2_logs.h"
 #include "jmnd2_common_core.h"
+#include "jmnd2_features.h"
+#include "jmnd2_ethdev.h"
+#include "jmnd2_common.h"
+#include "jmnd2_common_chl.h"
+#include "jmnd2_hwrm.h"
+
+/* Vector value used to disable MSI for queue. */
+#define JMND2_MSI_NO_VECTOR 0xFFFF
+#define JMND2_JNET_DEFAULT_TEMPL_ID 0xFFFF /* jnet use 8-15 templ */
+#define JMND2_JNET_DEFAULT_AGG_CNT 8
 
 static const struct rte_pci_id pci_id_jmnd2_map[] = {
 	{ RTE_PCI_DEVICE(PCI_VENDOR_ID_JMND, PCI_DEVICE_ID_JMND2_PF) },
@@ -21,25 +47,679 @@ static const struct rte_pci_id pci_id_jmnd2_map[] = {
 	},
 };
 
+/* Default interrupt moderation templates */
+static const struct jmnd_set_intr_agg_templ jmnd2_intr_mod_templ[] = {
+	{
+		.templ_id = JMND2_JNET_DEFAULT_TEMPL_ID,
+		.coalesced_frames = JMND2_DEFAULT_FRAMES_MAX,
+		.intr_timer_min = JMND2_DEFAULT_INTR_MIN,
+		.intr_timer_max = JMND2_DEFAULT_INTR_MAX,
+		.dir = JMND2_TX,
+	},
+	{
+		.templ_id = JMND2_JNET_DEFAULT_TEMPL_ID,
+		.coalesced_frames = JMND2_DEFAULT_FRAMES_MAX,
+		.intr_timer_min = JMND2_DEFAULT_INTR_MIN,
+		.intr_timer_max = JMND2_DEFAULT_INTR_MAX,
+		.dir = JMND2_RX,
+	},
+};
+
+/* Default CQE aggregation templates */
+static const struct jmnd_set_cqe_agg_templ jmnd2_cqe_agg_templ[] = {
+	{
+		.templ_id = JMND2_JNET_DEFAULT_TEMPL_ID,
+		.dir = JMND2_TX,
+		.agg_timeout = JMND2_DEFAULT_AGG_TIMEOUT,
+		.agg_count = JMND2_JNET_DEFAULT_AGG_CNT,
+	},
+	{
+		.templ_id = JMND2_JNET_DEFAULT_TEMPL_ID,
+		.dir = JMND2_RX,
+		.agg_timeout = JMND2_DEFAULT_AGG_TIMEOUT,
+		.agg_count = JMND2_JNET_DEFAULT_AGG_CNT,
+	},
+};
+
+static void
+jmnd2_mac_swap(struct jmnd_mac *jmac)
+{
+	for (uint8_t idx = 0, tmp; idx < 3; idx++) {
+		tmp = jmac->mac[idx];
+		jmac->mac[idx] = jmac->mac[5 - idx];
+		jmac->mac[5 - idx] = tmp;
+	}
+}
+
+static int
+jmnd2_negotiate_all_features(struct rte_eth_dev *eth_dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+	uint64_t req_netdev_fs = priv->features.netdev;
+	uint64_t req_offloads_fs = priv->features.offloads;
+	int ret;
+
+	ret = jmnd2_negotiate_features(eth_dev, JMND2_F_OP_NETDEV,
+				       req_netdev_fs, &priv->fs_cap.netdev, &priv->features.netdev);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port %d nego net features failed! 0x%" PRIx64 "-0x%" PRIx64 ", ret=%d.",
+			       eth_dev->data->port_id, req_netdev_fs, priv->features.netdev, ret);
+		return ret;
+	}
+	priv->fs_cap.netdev &= JMND2_PMD_SUPPORTED_NETDEV_FEATURES;
+
+	ret = jmnd2_negotiate_features(eth_dev, JMND2_F_OP_OFFLOAD, req_offloads_fs,
+				       &priv->fs_cap.offloads, &priv->features.offloads);
+	if (ret) {
+		JMND2_INIT_LOG(ERR,
+			       "port %d nego offload features failed! 0x%" PRIx64 "-0x%" PRIx64
+			       ", ret=%d.", eth_dev->data->port_id, req_offloads_fs,
+			       priv->features.offloads, ret);
+		return ret;
+	}
+	priv->fs_cap.offloads &= JMND2_PMD_SUPPORTED_OFFLOAD_FEATURES;
+
+#if defined(RTE_ARCH_ARM64) || defined(RTE_ARCH_ARM)
+	ret = jmnd2_hwrm_set_cacheline_size(priv, RTE_CACHE_LINE_SIZE);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port %u set cacheline size failed, ret=%d.",
+			eth_dev->data->port_id, ret);
+		return ret;
+	}
+#endif
+
+	return 0;
+}
+
+static int
+jmnd2_setup_net_features(struct rte_eth_dev *eth_dev)
+{
+	uint16_t i, templ_cnt;
+	int ret;
+	struct jmnd_set_cqe_agg_templ cqe_info;
+	struct jmnd_set_intr_agg_templ intr_info;
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+	uint16_t cqe_padd_en = 0;
+
+	templ_cnt = RTE_DIM(jmnd2_cqe_agg_templ);
+	for (i = 0; i < templ_cnt; i++) {
+		cqe_info = jmnd2_cqe_agg_templ[i];
+		cqe_info.sfi = priv->dev_attr.vnic_id;
+		ret = jmnd2_set_dev_cqe_templates(eth_dev, 0, &cqe_info);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "[port%u] set cqe agg templ fail, ret=%d",
+				      eth_dev->data->port_id, ret);
+			return ret;
+		}
+	}
+
+	templ_cnt = RTE_DIM(jmnd2_intr_mod_templ);
+	for (i = 0; i < templ_cnt; i++) {
+		intr_info = jmnd2_intr_mod_templ[i];
+		intr_info.sfi = priv->dev_attr.vnic_id;
+		ret = jmnd2_set_dev_intr_templates(eth_dev, 0, &intr_info);
+		if (ret != 0) {
+			JMND2_DRV_LOG(ERR, "[port%u] set intr agg templ fail, ret=%d",
+				      eth_dev->data->port_id, ret);
+			return ret;
+		}
+	}
+
+	priv->features.net_global_features = 0;
+	ret = jmnd2_get_net_feature(eth_dev, JMND2_NET_FEAT_OP_RX_CQE_PADDING, &cqe_padd_en);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "[port%u] get rx cqe padding stat failed, ret=%d",
+			      eth_dev->data->port_id, ret);
+		return ret;
+	}
+
+	if (cqe_padd_en != 0)
+		priv->features.net_global_features |= JMND2_GLOBAL_F_RX_CQE_PADDING;
+
+	ret = jmnd2_get_net_feature(eth_dev, JMND2_NET_FEAT_OP_TX_CQE_PADDING, &cqe_padd_en);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "[port%u] get tx cqe padding stat failed, ret=%d",
+			      eth_dev->data->port_id, ret);
+		return ret;
+	}
+	if (cqe_padd_en != 0)
+		priv->features.net_global_features |= JMND2_GLOBAL_F_TX_CQE_PADDING;
+
+	return 0;
+}
+
+static int
+jmnd2_unbind_net_templates(struct rte_eth_dev *eth_dev)
+{
+	int ret;
+
+	ret = jmnd2_dev_unbind_templates(eth_dev, JMND_OPC_DEV_UNBIND_INTR_AGG_TEMPL,
+					 JMND2_TEMPL_RX | JMND2_TEMPL_TX);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "[port%u] unbind intr agg templ fail, ret=%d",
+			      eth_dev->data->port_id, ret);
+		return ret;
+	}
+
+	ret = jmnd2_dev_unbind_templates(eth_dev, JMND_OPC_DEV_UNBIND_CQE_AGG_TEMPL,
+					 JMND2_TEMPL_RX | JMND2_TEMPL_TX);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "[port%u] unbind cqe agg templ fail, ret=%d",
+			      eth_dev->data->port_id, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int
 jmnd2_dev_close(struct rte_eth_dev *dev)
 {
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	int ret = 0;
+
 	JMND2_DRV_LOG(DEBUG, "port %u dev close, process type %u", dev->data->port_id,
 		      rte_eal_process_type());
 
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return 0;
+
+	ret = jmnd2_unbind_net_templates(dev);
+	if (ret != 0)
+		JMND2_DRV_LOG(ERR, "jmnd2 unbind templates fail");
+
+	if (dev->data->mac_addrs) {
+		rte_free(dev->data->mac_addrs);
+		dev->data->mac_addrs = NULL;
+	}
+
+	if (priv->cmd_mem.cmd_in_mem) {
+		rte_free(priv->cmd_mem.cmd_in_mem);
+		priv->cmd_mem.cmd_in_mem = NULL;
+	}
+
+	if (priv->cmd_mem.cmd_out_mem) {
+		rte_free(priv->cmd_mem.cmd_out_mem);
+		priv->cmd_mem.cmd_out_mem = NULL;
+	}
+	rte_free(priv->vport_info.uc_addrs);
+	priv->vport_info.uc_addrs = NULL;
+
+	rte_free(priv->vport_info.mc_addrs);
+	priv->vport_info.mc_addrs = NULL;
+
+	return ret;
+}
+
+static int
+jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	info->min_rx_bufsize = JMND2_MIN_RX_BUFSIZE;
+	info->max_rx_pktlen = JMND2_MAX_PKT_LEN;
+
+	info->min_mtu = RTE_ETHER_MIN_MTU;
+	info->max_mtu = JMND2_MTU_MAX;
+
+	/*
+	 * Since we need one CQ per QP, the limit is the minimum number
+	 * between the two values.
+	 */
+	info->max_rx_queues = priv->max_queue_pairs;
+	info->max_tx_queues = priv->max_queue_pairs;
+	info->max_mac_addrs = priv->vport_info.uc_num;
+	info->speed_capa = JMND2_SPEED_CAPA;
+
+	info->rx_desc_lim = (struct rte_eth_desc_lim) {
+		.nb_max = JMND2_MAX_QSIZE,
+		.nb_min = JMND2_MIN_QSIZE,
+		.nb_align = JMND2_QSIZE_ALIGN, /*power of 2*/
+	};
+
+	info->tx_desc_lim = (struct rte_eth_desc_lim) {
+		.nb_max = JMND2_MAX_QSIZE,
+		.nb_min = JMND2_MIN_QSIZE,
+		.nb_align = JMND2_QSIZE_ALIGN, /*power of 2*/
+	};
+
+	info->default_txconf = (struct rte_eth_txconf){
+		.tx_free_thresh = 32,
+	};
+
+	return 0;
+}
+
+static int
+jmnd2_vlan_filter_clear(struct rte_eth_dev *dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd_rx_mode rx_mode = {0};
+
+	rx_mode.svport_id = priv->dev_attr.vnic_id;
+	rx_mode.dvport_id = priv->dev_attr.vnic_id;
+	rx_mode.vlan_filter = 0;
+	rx_mode.vlan_range_num = 0;
+
+	return jmnd2_cmd_set_rx_mode(jmnd2_get_cmd_channel(dev), &rx_mode,
+				     JMND_RX_MODE_VLAN_RANGE_SET |
+				     JMND_RX_MODE_VLAN_FILTER_EN);
+}
+
+int
+jmnd2_vport_ctx_clean(struct rte_eth_dev *dev)
+{
+	int ret;
+	uint32_t len = 0;
+	struct jmnd_cmd_vport_ctx_upd *vport_ctx = NULL;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+
+	len = sizeof(struct jmnd_cmd_vport_ctx_upd);
+	len = RTE_ALIGN(len, sizeof(uint32_t));
+	vport_ctx = calloc(1, len);
+	if (vport_ctx == NULL) {
+		JMND2_DRV_LOG(ERR, "vf failed to get vport ctx memory");
+		return -ENOMEM;
+	}
+
+	vport_ctx->data.uc_chg_flag = 1;
+	vport_ctx->data.mc_chg_flag = 1;
+	vport_ctx->data.allmulticast_chg_flag = 1;
+	vport_ctx->data.promisc_chg_flag = 1;
+	vport_ctx->data.bc_chg_flag = 1;
+	vport_ctx->data.allmulticast_on = 0;
+	vport_ctx->data.promisc_on = 0;
+	vport_ctx->data.bc_on = 0;
+	vport_ctx->data.uc_list_num = 0;
+	vport_ctx->data.mc_list_num = 0;
+
+	ret = jmnd2_cmd_clean_vport_context(cmd_channel, vport_ctx, len);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "vf failed to clean vport ctx");
+		free(vport_ctx);
+		return -EAGAIN;
+	}
+
+	free(vport_ctx);
+	return ret;
+}
+
+static int
+jmnd2_vport_ctx_upd_uc(struct jmnd2_priv *priv,
+		       struct jmnd2_vport_info *vport,
+		       struct jmnd_cmd_channel *cmd_channel,
+		       struct rte_ether_addr *mac_addr,
+		       bool default_mac)
+{
+	int ret;
+	uint32_t uc_list_num = 0;
+	uint32_t mc_list_num = 0;
+	uint32_t i = 0;
+	uint32_t j = 0;
+	uint32_t pos = 0;
+	uint32_t len = 0;
+	bool exist = false;
+	struct jmnd_cmd_vport_ctx_upd *vport_ctx = NULL;
+
+	if (default_mac)
+		uc_list_num = 1;
+
+	for (i = default_mac ? 1 : 0; i < vport->uc_num; i++) {
+		if (rte_is_same_ether_addr(&vport->uc_addrs[i], mac_addr)) {
+			exist = true;
+			continue;
+		}
+		if (!rte_is_zero_ether_addr(&vport->uc_addrs[i]))
+			uc_list_num++;
+	}
+
+	for (j = 0; j < vport->mc_num; j++) {
+		if (rte_is_same_ether_addr(&vport->mc_addrs[j], mac_addr)) {
+			exist = true;
+			continue;
+		}
+		if (!rte_is_zero_ether_addr(&vport->mc_addrs[j]))
+			mc_list_num++;
+	}
+	if (!exist && !default_mac)
+		uc_list_num++;
+
+	len = sizeof(struct jmnd_cmd_vport_ctx_upd) +
+				(uc_list_num + mc_list_num) * sizeof(struct jmnd_mac);
+	len = RTE_ALIGN(len, sizeof(uint32_t));
+	vport_ctx = calloc(1, len);
+	if (vport_ctx == NULL) {
+		JMND2_DRV_LOG(ERR, "vf Failed to get mac memory");
+		return -ENOMEM;
+	}
+	vport_ctx->data.uc_list_num = uc_list_num;
+	vport_ctx->data.mc_list_num = mc_list_num;
+
+	vport_ctx->data.uc_chg_flag = 1;
+	vport_ctx->data.allmulticast_on = priv->dev_attr.allmulticast_en;
+	vport_ctx->data.promisc_on = priv->dev_attr.promisc_en;
+	vport_ctx->data.allmulticast_chg_flag = priv->dev_attr.allmulticast_chg_flag;
+	vport_ctx->data.promisc_chg_flag = priv->dev_attr.promisc_chg_flag;
+
+	if (default_mac) {
+		rte_ether_addr_copy(mac_addr,
+				    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+		pos++;
+	}
+	for (i = default_mac ? 1 : 0; i < vport->uc_num; i++) {
+		if (rte_is_same_ether_addr(&vport->uc_addrs[i], mac_addr))
+			continue;
+		if (!rte_is_zero_ether_addr(&vport->uc_addrs[i])) {
+			rte_ether_addr_copy(&vport->uc_addrs[i],
+				(struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+			pos++;
+		}
+	}
+	if (!exist && !default_mac) {
+		rte_ether_addr_copy(mac_addr,
+			    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+		pos++;
+	}
+	for (j = 0; j < vport->mc_num; j++) {
+		if (rte_is_same_ether_addr(&vport->mc_addrs[j], mac_addr))
+			continue;
+		if (!rte_is_zero_ether_addr(&vport->mc_addrs[j])) {
+			rte_ether_addr_copy(&vport->mc_addrs[j],
+			    (struct rte_ether_addr *)&vport_ctx->data.mac_list[pos]);
+			pos++;
+		}
+	}
+
+	ret = jmnd2_cmd_set_vport_context(cmd_channel, vport_ctx, len);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "vf Failed to set mac address");
+		free(vport_ctx);
+		return -EAGAIN;
+	}
+	free(vport_ctx);
+	return ret;
+}
+
+static int
+jmnd2_default_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *mac_addr)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &priv->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_l2_filter_data l2_filter = {};
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	/* Check mac_addr. */
+	if (!rte_is_unicast_ether_addr(mac_addr) || rte_is_zero_ether_addr(mac_addr)) {
+		JMND2_DRV_LOG(ERR, "invalid macs, mac_addr=" RTE_ETHER_ADDR_PRT_FMT ".",
+			      RTE_ETHER_ADDR_BYTES(mac_addr));
+		return -EINVAL;
+	}
+
+	if (rte_is_same_ether_addr(&vport->uc_addrs[0], mac_addr))
+		return 0;
+
+	/*pf notify one cell*/
+	if (priv->dev_attr.is_pf) {
+		l2_filter.svport_id = priv->dev_attr.vnic_id;
+		l2_filter.destination = priv->dev_attr.vnic_id;
+		rte_ether_addr_copy(&vport->uc_addrs[0], (struct rte_ether_addr *)&l2_filter.mac);
+		jmnd2_mac_swap(&l2_filter.mac);
+		ret = jmnd2_cmd_del_l2_filter(cmd_channel, &l2_filter);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "pf Failed to del mac address");
+			return -EAGAIN;
+		}
+
+		rte_ether_addr_copy(mac_addr, (struct rte_ether_addr *)&l2_filter.mac);
+		jmnd2_mac_swap(&l2_filter.mac);
+		ret = jmnd2_cmd_set_l2_filter(cmd_channel, &l2_filter);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "pf Failed to set mac address");
+			return -EAGAIN;
+		}
+		rte_ether_addr_copy(mac_addr, &vport->uc_addrs[0]);
+	}
+
+	/*vf notify all cell */
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_upd_uc(priv, vport, cmd_channel, mac_addr, true);
+		if (ret) {
+			JMND2_DRV_LOG(ERR, "vf Failed to set default mac address");
+			return ret;
+		}
+		rte_ether_addr_copy(mac_addr, &vport->uc_addrs[0]);
+	}
+
 	return 0;
 }
 
 static const struct eth_dev_ops jmnd2_eth_ops = {
 	.dev_close = jmnd2_dev_close,
+	.dev_infos_get = jmnd2_infos_get,
 };
 
+static void
+jmnd2_priv_fw_version_fill(struct jmnd2_priv *priv)
+{
+	struct jmnd_common_space *common_cfg = priv->cfg.p_common_cfg_space;
+
+	if (common_cfg) {
+		priv->fw_ver_major = rte_read16((void *)&common_cfg->fw_ver_major);
+		priv->fw_ver_minor = rte_read16((void *)&common_cfg->fw_ver_minor);
+		priv->fw_revision = rte_read16((void *)&common_cfg->fw_revision);
+	}
+}
+
+static int
+jmnd2_get_qp_capability(struct jmnd2_priv *priv)
+{
+	int ret;
+	struct jmnd_cmd_qp_capbility_result result = {0};
+
+	ret = jmnd2_cmd_get_dev_data(priv->pub_data->cmd_channel,
+				    priv->cmd_mem.cmd_in_mem, priv->cmd_mem.cmd_out_mem,
+				    JMND_OPC_GET_QP_CAP, 0,
+				    sizeof(result), &result);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "sfi=%u failed get_qp_capability.", priv->dev_attr.vnic_id);
+		return ret;
+	}
+
+	priv->max_queue_pairs = result.max_qp_num;
+	priv->max_queue_size = result.max_queue_size;
+	/* ctrl_queue_size = result.ctrl_queue_size; */
+	JMND2_INIT_LOG(DEBUG, "sfi=%u get_qp_capability success! qp_num=%u,q_size=%u,ctrl_qsize=%u)",
+		       priv->dev_attr.vnic_id, result.max_qp_num,
+		       result.max_queue_size, result.ctrl_queue_size);
+	return ret;
+}
+
+/*only no sriov and pf*/
+static int
+jmnd2_reset_l2_filter(struct rte_eth_dev *dev)
+{
+	int ret;
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_l2_filter_reset_t l2_filter_reset = {};
+
+	if (!hw->dev_attr.is_pf)
+		return 0;
+
+	l2_filter_reset.svport_id =  hw->dev_attr.vnic_id;
+	l2_filter_reset.eswitch_reset = 0;
+
+	ret = jmnd2_cmd_reset_l2_filter(cmd_channel, &l2_filter_reset);
+	if (ret) {
+		JMND2_DRV_LOG(ERR, "pf = %u reset l2 filter fail",
+				l2_filter_reset.svport_id);
+		return -EAGAIN;
+	}
+
+	return 0;
+}
+int
+jmnd2_get_dev_attr(struct rte_eth_dev *dev)
+{
+	int rtn;
+	uint32_t len = 0;
+	struct jmnd2_priv *hw = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_vport_info *vport = &hw->vport_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_input_dev_attr cmd_in;
+	struct jmnd_output_dev_attr cmd_out;
+
+	cmd_in.vnic_id = hw->dev_attr.vnic_id;
+	rtn = jmnd2_cmd_get_dev_attr(cmd_channel, &cmd_in, &cmd_out);
+	if (rtn) {
+		JMND2_DRV_LOG(ERR, "get dev attr failed!");
+		return -EIO;
+	}
+
+	if (hw->dev_attr.vnic_id == cmd_out.output.vnic_id) {
+		memcpy(&hw->dev_attr, &cmd_out.output, sizeof(hw->dev_attr));
+	} else {
+		JMND2_DRV_LOG(ERR, "the return sfi %d and expected sfi %d are not equal",
+			      cmd_out.output.vnic_id, hw->dev_attr.vnic_id);
+		return -EIO;
+	}
+
+	if (hw->dev_attr.is_trust)
+		vport->attr_flag |= JMND2_VPORT_TRUSTED_VF_EN;
+
+	if (hw->dev_attr.is_pf)
+		vport->uc_num = hw->dev_attr.fw_uc_list_num;
+	else
+		vport->uc_num = JMND2_MAX_UC_MAC_NUM;
+	vport->uc_num = RTE_MIN(vport->uc_num,
+				(uint32_t)RTE_ETH_NUM_RECEIVE_MAC_ADDR);
+
+	if (hw->dev_attr.is_pf)
+		vport->mc_num = hw->dev_attr.eswitch_mc_mac_num;
+	else
+		vport->mc_num = JMND2_MAX_MC_MAC_NUM;
+
+	if (vport->uc_num) {
+		len = vport->uc_num * sizeof(struct rte_ether_addr);
+		vport->uc_addrs = rte_zmalloc(NULL, len, 0);
+		if (vport->uc_addrs == NULL) {
+			JMND2_DRV_LOG(ERR, "dev attr uc addr mem failed");
+			rtn = -ENOMEM;
+			goto error;
+		}
+	}
+	if (vport->mc_num) {
+		len = vport->mc_num * sizeof(struct rte_ether_addr);
+		vport->mc_addrs = rte_zmalloc(NULL, len, 0);
+		if (vport->mc_addrs == NULL) {
+			JMND2_DRV_LOG(ERR, "dev attr mc addr mem failed");
+			rtn = -ENOMEM;
+			goto error;
+		}
+	}
+
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR vnic_id=%d", hw->dev_attr.vnic_id);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR fw_uc_list_num=%u", hw->dev_attr.fw_uc_list_num);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR fw_vst_vlan_layer=%u", hw->dev_attr.fw_vst_vlan_layer);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR fw_vgt_vlan_layer=%u", hw->dev_attr.fw_vgt_vlan_layer);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR fw_mtu_max_size=%u", hw->dev_attr.fw_mtu_max_size);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR eswitch_uc_mac_num=%u", hw->dev_attr.eswitch_uc_mac_num);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR eswitch_mc_mac_num=%u", hw->dev_attr.eswitch_mc_mac_num);
+
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR default_mac=0x%x-%x-%x-%x-%x-%x",
+		      hw->dev_attr.default_mac[5],
+		      hw->dev_attr.default_mac[4], hw->dev_attr.default_mac[3],
+		      hw->dev_attr.default_mac[2], hw->dev_attr.default_mac[1],
+		      hw->dev_attr.default_mac[0]);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR is_pf=%d", hw->dev_attr.is_pf);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR is_trust=%d", hw->dev_attr.is_trust);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR mac_port_id=%d", hw->dev_attr.mac_port_id);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR lag_id=%d", hw->dev_attr.lag_id);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR lag_enable=%d", hw->dev_attr.lag_enable);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR link_state=%d", hw->dev_attr.link_state);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR is_sriov=%d", hw->dev_attr.is_sriov);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR is_vf0=%d", hw->dev_attr.is_vf0);
+	JMND2_DRV_LOG(DEBUG, "DEV_ATTR fw_mc_mac_list_num=%d", hw->dev_attr.fw_mc_mac_list_num);
+
+	return 0;
+error:
+	rte_free(vport->uc_addrs);
+	vport->uc_addrs = NULL;
+	rte_free(vport->mc_addrs);
+	vport->mc_addrs = NULL;
+	return rtn;
+}
+
+static int
+jmnd2_get_hwaddr(struct rte_eth_dev *eth_dev)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(eth_dev);
+	struct jmnd_input_get_permanet_mac in = {0};
+	struct jmnd_output_get_permanet_mac out = {0};
+	uint32_t max_mac = priv->vport_info.uc_num;
+	int ret;
+
+	if (max_mac == 0) {
+		JMND2_DRV_LOG(ERR, "no unicast MAC address entry");
+		return -EINVAL;
+	}
+
+	/* The table size must match max_mac_addrs reported in dev_infos_get. */
+	if (eth_dev->data->mac_addrs == NULL)
+		eth_dev->data->mac_addrs =
+		    rte_zmalloc("jmnd2_mac_tbl", RTE_ETHER_ADDR_LEN * max_mac, 0);
+	if (eth_dev->data->mac_addrs == NULL) {
+		JMND2_DRV_LOG(ERR, "failed to allocate MAC address table");
+		return -ENOMEM;
+	}
+
+	/* default use random mac */
+	rte_eth_random_addr((uint8_t *)&eth_dev->data->mac_addrs[0]);
+
+	/* try to get pf mac from crete */
+	if (priv->dev_attr.is_pf) {
+		if (rte_is_zero_ether_addr((struct rte_ether_addr *)priv->dev_attr.default_mac)) {
+			JMND2_DRV_LOG(WARNING, "get pf mac is all zero");
+			return 0;
+		}
+
+		rte_ether_addr_copy((struct rte_ether_addr *)priv->dev_attr.default_mac,
+				    &eth_dev->data->mac_addrs[0]);
+		jmnd2_mac_swap((struct jmnd_mac *)&eth_dev->data->mac_addrs[0]);
+		return 0;
+	}
+
+	/* try to get vf mac from crete */
+	ret = jmnd2_cmd_get_permanent_mac(cmd_channel, &in, &out);
+	if (ret) {
+		JMND2_DRV_LOG(WARNING, "can not get vf mac");
+		return 0;
+	}
+
+	if (rte_is_zero_ether_addr((struct rte_ether_addr *)out.get_mac.mac)) {
+		JMND2_DRV_LOG(WARNING, "get vf mac is all zero");
+		return 0;
+	}
+
+	rte_ether_addr_copy((struct rte_ether_addr *)out.get_mac.mac,
+			    &eth_dev->data->mac_addrs[0]);
+	return 0;
+}
+
 static int
 jmnd2_dev_init(struct rte_eth_dev *eth_dev, void *params)
 {
+	int ret;
+	uint16_t sfi;
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(eth_dev, struct rte_pci_device);
 	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(eth_dev->data->dev_private);
 	struct jmnd2_init_info *dev_params = (struct jmnd2_init_info *)params;
+	struct jmnd2_vport_info *vport = &priv->vport_info;
 
 	eth_dev->dev_ops = &jmnd2_eth_ops;
 
@@ -50,7 +730,117 @@ jmnd2_dev_init(struct rte_eth_dev *eth_dev, void *params)
 
 	priv->pub_data = dev_params->pub_data;
 
+	memcpy(&priv->cfg, &dev_params->pub_data->cfg, sizeof(struct jmnd_p_cfg));
+	memset(&priv->features, 0, sizeof(priv->features));
+	priv->dev_port = eth_dev->data->port_id;
+	priv->vendor_id = pci_dev->id.vendor_id;
+	priv->device_id = pci_dev->id.device_id;
+	if (priv->device_id  == PCI_DEVICE_ID_JMND2_VF)
+		priv->vport_info.attr_flag |= JMND2_VPORT_VF;
+
+	priv->cmd_mem.cmd_in_mem = rte_malloc("cmd_input_mem", 1024, 0);
+	if (priv->cmd_mem.cmd_in_mem == NULL) {
+		JMND2_DRV_LOG(ERR, "reserve mem for cmd in desc fail!");
+		ret = -ENOMEM;
+		goto err_exit;
+	}
+
+	priv->cmd_mem.cmd_out_mem = rte_malloc("cmd_output_mem", 1024, 0);
+	if (priv->cmd_mem.cmd_out_mem == NULL) {
+		JMND2_DRV_LOG(ERR, "reserve mem for cmd out desc fail!");
+		ret = -ENOMEM;
+		goto err_exit;
+	}
+
+	jmnd2_priv_fw_version_fill(priv);
+	JMND2_INIT_LOG(DEBUG, "fw_ver_major=%d, fw_ver_minor=%d, fw_revision=%d",
+			priv->fw_ver_major, priv->fw_ver_minor, priv->fw_revision);
+
+	ret = jmnd2_hwrm_set_dev_type(priv, JMND2_DEV_TYPE_JMND_NET);
+	if (ret)
+		goto err_exit;
+
+	priv->dev_type = JMND2_DEV_TYPE_JMND_NET;
+	ret = jmnd2_hwrm_get_dev_sfi(eth_dev, JMND_GET_DEV_SFI_OP_SELF, 0, &sfi);
+	if (ret != 0) {
+		JMND2_INIT_LOG(ERR, "Fail to get dev sfi, ret=%d", ret);
+		goto err_exit;
+	}
+
+	priv->dev_attr.vnic_id = sfi;
+	JMND2_INIT_LOG(DEBUG, "port_id %d[sfi %u] vendorID=0x%x deviceID=0x%x",
+		       eth_dev->data->port_id, priv->dev_attr.vnic_id, pci_dev->id.vendor_id,
+		       pci_dev->id.device_id);
+	ret = jmnd2_get_dev_attr(eth_dev);
+	if (ret != 0) {
+		JMND2_INIT_LOG(ERR, "Fail to get dev attr,sfi=%d ret=%d", sfi, ret);
+		goto err_exit;
+	}
+
+	ret = jmnd2_reset_l2_filter(eth_dev);
+	if (ret != 0) {
+		JMND2_INIT_LOG(ERR, "Fail to reset l2 filter,sfi=%d ret=%d", sfi, ret);
+		goto err_exit;
+	}
+
+	if (JMND2_VF(vport)) {
+		ret = jmnd2_vport_ctx_clean(eth_dev);
+		if (ret)
+			goto err_exit;
+
+		/* A previous process may have left its vlan filter on this VF. */
+		ret = jmnd2_vlan_filter_clear(eth_dev);
+		if (ret)
+			goto err_exit;
+	}
+
+	/* configure mac address */
+	ret = jmnd2_get_hwaddr(eth_dev);
+	if (ret)
+		goto err_exit;
+	ret = jmnd2_default_mac_addr_set(eth_dev, &eth_dev->data->mac_addrs[0]);
+	if (ret)
+		goto err_exit;
+
+	priv->features.netdev = JMND2_PMD_SUPPORTED_NETDEV_FEATURES;
+	priv->features.offloads = JMND2_PMD_SUPPORTED_OFFLOAD_FEATURES;
+	ret = jmnd2_negotiate_all_features(eth_dev);
+	if (ret)
+		goto err_exit;
+
+	ret = jmnd2_setup_net_features(eth_dev);
+	if (ret)
+		goto err_exit;
+
+	ret = jmnd2_get_qp_capability(priv);
+	if (ret)
+		goto err_exit;
+
+	JMND2_INIT_LOG(DEBUG, "port %u queue pair capability: max_qp=%u, max_qsize=%u.",
+		       eth_dev->data->port_id, priv->max_queue_pairs, priv->max_queue_size);
 	return 0;
+err_exit:
+
+	if (priv->cmd_mem.cmd_in_mem) {
+		rte_free(priv->cmd_mem.cmd_in_mem);
+		priv->cmd_mem.cmd_in_mem = NULL;
+	}
+
+	if (priv->cmd_mem.cmd_out_mem) {
+		rte_free(priv->cmd_mem.cmd_out_mem);
+		priv->cmd_mem.cmd_out_mem = NULL;
+	}
+
+	rte_free(vport->uc_addrs);
+	vport->uc_addrs = NULL;
+	rte_free(vport->mc_addrs);
+	vport->mc_addrs = NULL;
+
+	if (eth_dev->data->mac_addrs) {
+		rte_free(eth_dev->data->mac_addrs);
+		eth_dev->data->mac_addrs = NULL;
+	}
+	return ret;
 }
 
 static int
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.h b/drivers/net/jmnd2/jmnd2_ethdev.h
new file mode 100644
index 0000000000..3f49f4f4b9
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_ethdev.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_ETHDEV_H_
+#define _JMND2_ETHDEV_H_
+#include "ethdev_driver.h"
+#include "jmnd2.h"
+
+int jmnd2_get_dev_attr(struct rte_eth_dev *dev);
+int jmnd2_vport_ctx_clean(struct rte_eth_dev *dev);
+#endif
diff --git a/drivers/net/jmnd2/jmnd2_features.c b/drivers/net/jmnd2/jmnd2_features.c
new file mode 100644
index 0000000000..2a854053f4
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_features.c
@@ -0,0 +1,116 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include <errno.h>
+#include <inttypes.h>
+#include <rte_common.h>
+#include <rte_memory.h>
+#include <rte_malloc.h>
+#include <rte_dev.h>
+#include <ethdev_driver.h>
+
+#include "jmnd2.h"
+#include "jmnd2_logs.h"
+#include "jmnd2_cmd_api.h"
+#include "jmnd2_dev_cmds.h"
+
+int
+jmnd2_get_dev_feature(struct rte_eth_dev *dev, uint16_t feature_type, uint64_t *payload)
+{
+	int ret;
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	if (feature_type > JMND2_F_OP_OFFLOAD) {
+		JMND2_INIT_LOG(ERR, "unknown feature_type %u", feature_type);
+		return -EINVAL;
+	}
+
+	ret = jmnd2_cmd_get_dev_data(priv->pub_data->cmd_channel,
+				    priv->cmd_mem.cmd_in_mem, priv->cmd_mem.cmd_out_mem,
+				    JMND_OPC_GET_FEATURES, feature_type,
+				    sizeof(*payload), payload);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port=%u failed get_dev_feature.", priv->dev_port);
+		return ret;
+	}
+
+	JMND2_INIT_LOG(DEBUG, "port=%u get_dev_feature success! type=%u,val=%" PRIx64 ".",
+		       priv->dev_port, feature_type, *payload);
+	return ret;
+}
+
+int
+jmnd2_set_dev_feature(struct rte_eth_dev *dev, uint16_t feature_type, uint64_t payload)
+{
+	int ret;
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	if (feature_type > JMND2_F_OP_OFFLOAD) {
+		JMND2_INIT_LOG(ERR, "unknown feature_type %u", feature_type);
+		return -EINVAL;
+	}
+
+	ret = jmnd2_cmd_set_dev_data(priv->pub_data->cmd_channel,
+				    priv->cmd_mem.cmd_in_mem, priv->cmd_mem.cmd_out_mem,
+				    JMND_OPC_SET_FEATURES, feature_type,
+				    (void *)&payload, sizeof(payload));
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port=%u failed set_dev_feature.", priv->dev_port);
+		return ret;
+	}
+
+	JMND2_INIT_LOG(DEBUG, "port=%u set_dev_feature success! type=%u, val=%" PRIx64 ".",
+		       priv->dev_port, feature_type, payload);
+	return ret;
+}
+
+int
+jmnd2_get_net_feature(struct rte_eth_dev *dev, uint16_t op_type, uint16_t *en)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	return jmnd2_cmd_get_net_feature(priv->pub_data->cmd_channel,
+				       priv->dev_attr.vnic_id, op_type, en);
+}
+
+int
+jmnd2_set_dev_cqe_templates(struct rte_eth_dev *dev, uint16_t cmd_op,
+			    struct jmnd_set_cqe_agg_templ *cqe_templ)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	return jmnd2_cmd_set_dev_cqe_templ(priv->pub_data->cmd_channel, cmd_op, cqe_templ);
+}
+
+int
+jmnd2_set_dev_intr_templates(struct rte_eth_dev *dev, uint16_t cmd_op,
+			     struct jmnd_set_intr_agg_templ *intr_templ)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	return jmnd2_cmd_set_dev_intr_templ(priv->pub_data->cmd_channel, cmd_op, intr_templ);
+}
+
+int
+jmnd2_dev_unbind_templates(struct rte_eth_dev *dev, uint16_t cmd_id, uint16_t cmd_op)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+
+	return jmnd2_cmd_dev_unbind_templates(priv->pub_data->cmd_channel, cmd_id, cmd_op,
+					 priv->dev_attr.vnic_id);
+}
+
+int
+jmnd2_negotiate_features(struct rte_eth_dev *eth_dev, uint64_t feature_type,
+			 uint64_t req_features, uint64_t *hw_features, uint64_t *neg_feature)
+{
+	int ret;
+
+	ret = jmnd2_get_dev_feature(eth_dev, feature_type, hw_features);
+	if (ret)
+		return ret;
+
+	*neg_feature = *hw_features & req_features;
+	return jmnd2_set_dev_feature(eth_dev, feature_type, *neg_feature);
+}
diff --git a/drivers/net/jmnd2/jmnd2_features.h b/drivers/net/jmnd2/jmnd2_features.h
new file mode 100644
index 0000000000..7b2d02ece2
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_features.h
@@ -0,0 +1,85 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef __JMND2_FEATURES_H__
+#define __JMND2_FEATURES_H__
+
+#include <stdint.h>
+#include <rte_ethdev.h>
+
+/* Crete netdev Features(negotiated by driver and device) */
+#define JMND2_NETDEV_F_SOP_PADDING RTE_BIT64(0)
+#define JMND2_NETDEV_F_EOP_PADDING RTE_BIT64(1)/*only decided by device, driver does nothing*/
+#define JMND2_NETDEV_F_AUTO_SUPPRESS RTE_BIT64(2)
+#define JMND2_NETDEV_F_INT_MODERATION RTE_BIT64(3)
+#define JMND2_NETDEV_F_TX_INORDER RTE_BIT64(4)
+#define JMND2_NETDEV_F_CQE_AGGREGATION RTE_BIT64(5)
+#define JMND2_NETDEV_F_RX_MERGE RTE_BIT64(6)
+
+#define JMND2_GLOBAL_F_TX_CQE_PADDING RTE_BIT32(0)
+#define JMND2_GLOBAL_F_RX_CQE_PADDING RTE_BIT32(1)
+
+#define JMND2_NET_FEAT_OP_RX_CQE_PADDING (5)
+#define JMND2_NET_FEAT_OP_TX_CQE_PADDING (6)
+
+#define JMND2_PMD_SUPPORTED_NETDEV_FEATURES \
+	(JMND2_NETDEV_F_SOP_PADDING | \
+	JMND2_NETDEV_F_EOP_PADDING  | \
+	JMND2_NETDEV_F_AUTO_SUPPRESS    | \
+	JMND2_NETDEV_F_INT_MODERATION   | \
+	JMND2_NETDEV_F_TX_INORDER       | \
+	JMND2_NETDEV_F_CQE_AGGREGATION  | \
+	JMND2_NETDEV_F_RX_MERGE)
+
+/* Crete Offload Features(negotiated by driver and device) */
+#define JMND2_OFFLOAD_F_RX_RSS_HASH			RTE_BIT64(11)
+#define JMND2_OFFLOAD_F_RX_TIMESTAMP		RTE_BIT64(12)
+#define JMND2_OFFLOAD_F_RX_KEEP_CRC			RTE_BIT64(13)
+#define JMND2_OFFLOAD_F_TX_SEND_ON_TIMESTAMP	RTE_BIT64(43)
+
+#define JMND2_PMD_SUPPORTED_OFFLOAD_FEATURES	\
+	(JMND2_OFFLOAD_F_RX_KEEP_CRC)
+
+#define JMND2_TEMPL_RX RTE_BIT32(0)
+#define JMND2_TEMPL_TX RTE_BIT32(1)
+
+enum jmnd2_features_op_type {
+	JMND2_F_OP_NETDEV = 0,
+	JMND2_F_OP_VIRTIO,
+	JMND2_F_OP_OFFLOAD,
+};
+
+enum jmnd2_dev_type {
+	JMND2_DEV_TYPE_VIRTIO_NET = 0,
+	JMND2_DEV_TYPE_JMND_NET = 1,
+};
+
+struct jmnd2_features {
+	uint64_t netdev; /*See JMND2_NETDEV_F_* above*/
+	uint64_t virtio;
+	uint64_t offloads; /*See JMND2_OFFLOAD_F_* above*/
+	uint32_t net_global_features; /*cqe padding */
+};
+
+#define JMND2_TX 1
+#define JMND2_RX 0
+#define JMND2_DEFAULT_FRAMES_MAX 20
+#define JMND2_DEFAULT_INTR_MIN 1
+#define JMND2_DEFAULT_INTR_MAX 2
+#define JMND2_DEFAULT_AGG_TIMEOUT 50
+
+struct rte_eth_dev;
+
+int jmnd2_get_dev_feature(struct rte_eth_dev *dev, uint16_t feature_type, uint64_t *payload);
+int jmnd2_set_dev_feature(struct rte_eth_dev *dev, uint16_t feature_type, uint64_t payload);
+int jmnd2_get_net_feature(struct rte_eth_dev *dev, uint16_t op_type, uint16_t *en);
+int jmnd2_set_dev_cqe_templates(struct rte_eth_dev *dev, uint16_t cmd_op,
+				struct jmnd_set_cqe_agg_templ *cqe_templ);
+int jmnd2_set_dev_intr_templates(struct rte_eth_dev *dev, uint16_t cmd_op,
+				 struct jmnd_set_intr_agg_templ *intr_templ);
+int jmnd2_dev_unbind_templates(struct rte_eth_dev *dev, uint16_t cmd_id, uint16_t cmd_op);
+int jmnd2_negotiate_features(struct rte_eth_dev *eth_dev, uint64_t feature_type,
+			     uint64_t req_features, uint64_t *hw_features, uint64_t *neg_feature);
+
+#endif
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.c b/drivers/net/jmnd2/jmnd2_hwrm.c
new file mode 100644
index 0000000000..5ca67ef6f1
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_hwrm.c
@@ -0,0 +1,98 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include <errno.h>
+#include <string.h>
+#include <unistd.h>
+#include <rte_common.h>
+
+#include "jmnd2_logs.h"
+#include "jmnd2_common_chl.h"
+#include "jmnd2_dev_cmds.h"
+#include "jmnd2_hwrm.h"
+
+int
+jmnd2_hwrm_get_dev_sfi(struct rte_eth_dev *dev, uint16_t command_op, uint32_t value,
+		       uint16_t *sfi)
+{
+	int ret;
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd_public_data *pub_data = priv->pub_data;
+	uint32_t out_val = 0;
+
+	ret = jmnd2_cmd_get_dev_val(pub_data->cmd_channel, priv->cmd_mem.cmd_in_mem,
+				   priv->cmd_mem.cmd_out_mem, JMND_OPC_GET_DEV_SFI, command_op,
+				   &value, &out_val);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port=%u failed get_dev_sfi.", priv->dev_port);
+		return ret;
+	}
+
+	*sfi = (uint16_t)out_val;
+	JMND2_INIT_LOG(DEBUG, "port=%u get_dev_sfi(%u) success!.", priv->dev_port, out_val);
+	return ret;
+}
+
+int
+jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type)
+{
+	int ret;
+	uint32_t fw_dev_type = (uint32_t)-1;
+
+	ret = jmnd2_cmd_set_dev_data(hw->pub_data->cmd_channel,
+				    hw->cmd_mem.cmd_in_mem, hw->cmd_mem.cmd_out_mem,
+				    JMND_OPC_SET_DEV_TYPE, 0,
+				    (void *)&dev_type, sizeof(dev_type));
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port=%u failed set_dev_type.", hw->dev_port);
+		return ret;
+	}
+
+	ret = jmnd2_cmd_get_dev_data(hw->pub_data->cmd_channel,
+				    hw->cmd_mem.cmd_in_mem, hw->cmd_mem.cmd_out_mem,
+				    JMND_OPC_GET_DEV_TYPE, 0,
+				    sizeof(fw_dev_type), &fw_dev_type);
+	if (ret) {
+		JMND2_INIT_LOG(ERR, "port=%u failed get_dev_type.", hw->dev_port);
+		return ret;
+	}
+
+	if (dev_type != fw_dev_type) {
+		JMND2_INIT_LOG(ERR, "port=%u get_dev_type (in:%u,out:%u).",
+			       hw->dev_port, dev_type, fw_dev_type);
+		return -EIO;
+	}
+
+	JMND2_INIT_LOG(DEBUG, "port=%u set_dev_type success! val=%u.",
+		       hw->dev_port, dev_type);
+	return ret;
+}
+
+int
+jmnd2_hwrm_set_cacheline_size(struct jmnd2_priv *hw, uint16_t size)
+{
+	uint32_t cmd_in_size = sizeof(struct jmnd_cmd_input_header) + sizeof(uint32_t);
+	uint32_t out_size = sizeof(struct jmnd_cmd_output_header);
+	uint64_t cmd_in_tmp[RTE_ALIGN_CEIL(sizeof(struct jmnd_cmd_input_header) + sizeof(uint32_t),
+				       sizeof(uint64_t)) / sizeof(uint64_t)] = {0};
+	uint64_t cmd_out_tmp[RTE_ALIGN_CEIL(sizeof(struct jmnd_cmd_output_header),
+					sizeof(uint64_t)) / sizeof(uint64_t)] = {0};
+	struct jmnd_cmd_input_header *cmd_in = (struct jmnd_cmd_input_header *)cmd_in_tmp;
+	struct jmnd_cmd_output_header *cmd_out = (struct jmnd_cmd_output_header *)cmd_out_tmp;
+	int ret;
+
+	cmd_in->command_id = JMND_OPC_SET_CACHELINE_SIZE;
+	cmd_in->command_op = 0;
+	memcpy(jmnd_cmd_in_data(cmd_in), &size, sizeof(size));
+
+	ret = jmnd2_cmd_send_bcr(hw->pub_data->cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_INIT_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+			cmd_in->command_id, cmd_in->command_op, ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	return ret;
+}
diff --git a/drivers/net/jmnd2/jmnd2_hwrm.h b/drivers/net/jmnd2/jmnd2_hwrm.h
new file mode 100644
index 0000000000..1fef571021
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_hwrm.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_HWRM_H_
+#define _JMND2_HWRM_H_
+
+#include <inttypes.h>
+#include <stdbool.h>
+#include "jmnd2.h"
+
+int jmnd2_hwrm_get_dev_sfi(struct rte_eth_dev *dev, uint16_t command_op, uint32_t value,
+			   uint16_t *sfi);
+int jmnd2_hwrm_set_dev_type(struct jmnd2_priv *hw, uint16_t dev_type);
+
+int jmnd2_hwrm_set_cacheline_size(struct jmnd2_priv *hw, uint16_t size);
+#endif
diff --git a/drivers/net/jmnd2/meson.build b/drivers/net/jmnd2/meson.build
index 5c60e44aeb..a8095872bd 100644
--- a/drivers/net/jmnd2/meson.build
+++ b/drivers/net/jmnd2/meson.build
@@ -10,6 +10,9 @@ endif
 
 deps += 'common_jmnd2'
 sources = files(
+        'jmnd2_common.c',
         'jmnd2_ethdev.c',
+        'jmnd2_features.c',
+        'jmnd2_hwrm.c',
         'jmnd2_logs.c',
 )
-- 
2.43.0

