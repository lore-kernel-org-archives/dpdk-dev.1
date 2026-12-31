Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828B7606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=Wlnq/Oc6
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A845C40203;
	Thu, 31 Dec 2026 03:39:44 +0100 (CET)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022097.outbound.protection.outlook.com [40.107.75.97])
 by mails.dpdk.org (Postfix) with ESMTPS id 7EFF340203
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:39:43 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTca4HOpLAEDJXv7l3U9LWOONppUt5K30RmE0+/6m4kyPXg320pnGKitMRPesAImH0OwJ7qZgc+BOHg1hf1SavEWkTgJ4YN7+X3zLs85X8elFL9hWr7Q/GcOgWfgBLPD3+hSc2HziHarTETB3TCGRIMKyH5eV1aDIVgEw9Lh8EXnDVKNj7L4Xpbn9aO7DjmG8VREL+TKYE8CmDwjp9lcJxz6tejSb6P6HX3qn5+t/N9T8zaHQBq6x7kU795TwfxgU+3qm+nPA0n03DH3LlHIlIgJ1AYDSDxNplpO32FebZW1gQhU7DUOA2QhvUdCBdrjfqXrNkUC5LEGj35j8WqQ8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=06CSpNtmKA5RPjzRIDmhwQ7beoSFVyBvMadmH+/UQR4=;
 b=EyNGXF9xG14UuWUv15maokzrMCnGR8+PLI04h/6sGqoZXAaDtl94PZBCkwnzahy/Mnai7JCjAq9AXaQP4qIMZj8XGa3BCE8ejEMgXmj09JcL079tn3QnSY0m0Klj6z5Lmj//4eqa58FeJkbBUIUIBnoGLHCeGk6XmwTubeWxt4TMrJcVxTl+xuIETvz/Tc5V6o9pMz/5SD+7arNf/amYqN73oR1ym4xgvHuqHQJG4TF6lGj8WHQMo/giwvwOafZkupYNTofSMNyxJ+2Mb32DDtxHKKg1rbsKw1ZJVtpsCKEtz6cvTiXUhrDhwItZkHkXxMexnDEuzgAt8dMFT3FdAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=06CSpNtmKA5RPjzRIDmhwQ7beoSFVyBvMadmH+/UQR4=;
 b=Wlnq/Oc6Yu+3WEmMCoROvUvTr1SpmavIa34F1huAdP/VWA1FbWyWgcVYt6ooURC0Z6N5cDyVyrQb+QH6WDj1RcJb+rsi3Py2Nav1m7vFR6NTLL05s5VK9Isdq9/R2c1c92axXKoUmnFMCb/rebNciDt3PhPAGWq6FKPtNnvNn8nD3CqUGBmulBSlKqZZM86kd2RgiDPTPbUzxwWYW2BvDuVJ8N99FWzncJlmSdtFxXBSRR+s1Iv1GtJFYrgJx8UMluvdCMM5ws+u5QlEKOUHN4se89yDXgdA/ge5cmN90ugrkeImybliZGfOOhkRQXVM1JpxlQ+qbYbc36dmewAM4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by SEYPR06MB8246.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:39:39 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:39:39 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 01/15] common/jmnd2: add base skeleton
Date: Thu, 31 Dec 2026 10:39:02 +0800
Message-ID: <20261231023917.245044-2-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|SEYPR06MB8246:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8553d396-6f66-4538-b368-9726446839d4
request-id: af814f94-fa60-4d18-d63c-08df66e75102
X-MS-Office365-Filtering-Correlation-Id: af814f94-fa60-4d18-d63c-08df66e75102
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|1800799024|52116014|376014|18002099003|22082099003|55112099003|38350700014|10067099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261009220027099003|261026140227099003|261009221227099003|261102123227099003|261009223327099003|261009221727099003|261021135927099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: KN3ZO37+z/dr8DGEebSYPHQpMUZMLQ4uKJEoPjMeeoeC0g7bHVNzDoSJ3ugsrF0OFCcGLSohg4x8/hgLuvOCXZnVNUp/P20cRZZ5RM9g5KhXBVs3ne6JL5povrugogezPrkCEJ/9KxS5GIM4Ak2uXUwQ0ZpQ2IKsSnnX3zZY11h7+kM+szs49VD+2TM0KO34PPaPSJViC6jQ36PxGgwi5xM2vtLmgH8AbeB8Exiy80XfkeTfg+C1NPlTzGkYBtarSUt3dNdG8jvuicYbVxL3wIGTNtPJ7jyge9nOKROBizS39oD2gD8Cz5PWguZxcjudG5S6hhZCs3VjqbXqsAxWpwzFaJEgdtsarCm6lRzM2vAuhTYNRWX99KCY0nPS8YRYnhYdk5pC7UZ6XlOHDAv8tm7THXKoJ4hGMGLBMIpsPJ4LIzBrYDy609EKojcZUwVv1McAzJtKV+jp/ATpb2/K5hTQvWNZ7o4/+/pqOMpDGApZUr35pQ4mS0JJgkKEeKOXTNqK4VWDV6+9ClAIxDjPvkcPF+xZ+KuAt+pZKAvGl/dKYXL1nFeVl0gWVymEJg4pnVeR2wXOEsHtuIV/gZH9XQdjLVU3jpwZcZhhSKXOl+y3GOFxV+cTKJyH5FSVr/havL0qh2OHxTwjl6jb+DbXu8igRp7adEcGYfwFyxvaJiRh6ViRqHsVXoUI0WLIBP9YuImu11/iGaVvpAWY3GMk/MQsTsfXEMO7WSk17YQsKQk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(52116014)(376014)(18002099003)(22082099003)(55112099003)(38350700014)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261009220027099003)(261026140227099003)(261009221227099003)(261102123227099003)(261009223327099003)(261009221727099003)(261021135927099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/rsMNLGSVnaqNgpuiyi3LNwaeix6cF5UnNLbcvWbVHZV9QSn925emTrvdiUi?=
 =?us-ascii?Q?6RF6a9TbkXswCzWhHDrCP032xwxVhsJjDpaJ2anzhni7uhita3lYF5Aq+b9z?=
 =?us-ascii?Q?rfDz2k4AejQDvrGAwI/vT8DMxrTRoSZMHS8SFg2TRd8/OYijN+bxteOitnB2?=
 =?us-ascii?Q?Hc8J/6QyZdyQChbQ7dToHD9LoJzKFSe/TFrdce1kFyESotheq9jvXhKkmwLm?=
 =?us-ascii?Q?IyPgMNMu67OLvbRR+VxizdwK4aD5fNc5VNDc9qc/IYpNKiKAMVzJDU1aJW/u?=
 =?us-ascii?Q?g1k5kiPOyJ9dlfnObZXXbU7QmIGUA3W0SEga8s82rZmyC6dKmvqGF+WgBRD+?=
 =?us-ascii?Q?hmWPTpC4iq/ZczjvpqjNolTPwq78arbGiRjPBq/sL1Ri3KxgunRWPA9ZZ7a6?=
 =?us-ascii?Q?dQufDMZ9fxf1ggUqCoe5JppUJ65cLldaYETYbt2jie5ZfzMFisdIWbDlWqc6?=
 =?us-ascii?Q?iqXsEr+OqF198VXpn7CyRdBVN/ZtRXWSnisFlxwEYAMf/DT8LWXb8NRvhRFc?=
 =?us-ascii?Q?8I4MagfsNiCkWXpl0snW72KtXpAUcZlx7BooWAR1LOkkP05Bn9h/ZLXFQkBV?=
 =?us-ascii?Q?vrGZ6TXH0G4Bfy+pNplJpydknP8pAxMmYI8rYhGFEG1U7zaL/BjM+h6zi5g0?=
 =?us-ascii?Q?tJhf/sSlmZbOaQ7hqGE8A9cGzIpsqSPvaJGLL+a7T4tn9xxr5xHP2s51UwWj?=
 =?us-ascii?Q?ViZYxTwLOqf7L9XLBRd8bCldK9gpM5ncyiG0/lCHehVXQ98texsCBvTqSVt9?=
 =?us-ascii?Q?VvXAja6Vk6ZVN9iPrAfANO3I81hhLaPH2eHzsLUn4KI+yLY5syM6fUGrCtoN?=
 =?us-ascii?Q?441H4tvEuoDJdr4bQu/5/mnti/OayhblOncwWrv4VhsxUDLPfx+8nLST4cny?=
 =?us-ascii?Q?SHwCePvIJJxU8br+aDcg3SyInmlPWFRx66lSQydJrn/LEQtHchc61IMQwwpD?=
 =?us-ascii?Q?a1G7tawbKyEjdeqEzeOP1+meJmUcifu3tZCJ9rS9RAx9Q4kY6VOuZZVCeb+q?=
 =?us-ascii?Q?ImFB5ZJWFjTat5uClEIG4gGjBAHmtZ19sIoP1blrd+LiGLyWuqC1uYvgMeas?=
 =?us-ascii?Q?gESz2PcRbTO9gQfIATOVHWu4UA2EbNyhICAqHRGijdhB5jhO7lHBON/azB6w?=
 =?us-ascii?Q?5LKqPzfde51DwKxlnTMzDExLzDFcN4oh32+3DbdIWyG9RwjlsuwR6+zJOitC?=
 =?us-ascii?Q?e5gUiwTZwXj+ilBwpurwsJmYdrqoZRs4uNIz20kcwVMZ6iX+ZXy93EYXS2aJ?=
 =?us-ascii?Q?H80KkGPl3nvjQiPvDxLn/Ka65ZjRRmaAYOtb42TII4CyFwTV/aq3chNru5HF?=
 =?us-ascii?Q?tagoX46d9hrtCTXygNRhgJykSoZ8aWe+rYBB3kmU7hDxSNXWdWraa70ISGQG?=
 =?us-ascii?Q?R5XABiYY7tFqxjJvVlISY22hCXnIU7ZhGpyWVQloLrdKsLv5hYTMGJFp8ckV?=
 =?us-ascii?Q?zugCa9ppTa+TIXHPwf7eCOwapU1GAtpVG0cw3/nqQpgUsw6S6xVtZmE+IOLv?=
 =?us-ascii?Q?6SplqvWG7Oo70R9+Z3seEgTwCqEUD7DKJzef3lI4gr2OvFI1rsgT0H0eH+0I?=
 =?us-ascii?Q?+SvMHy4rPBUcus4dPwRDqyhrvjAgkMkpDmTrcSdsl/s4i7avDtQKSkVLWuF6?=
 =?us-ascii?Q?V151n9HXaZYGA2dWmeU2IiX1QAm9nYoxMj1Yt9MQuCE508HT5QvFgX2xdoQW?=
 =?us-ascii?Q?X8GFjV5bK26G72AlABwMn34z/VlR0lyl63K/OfgHWJ6CeDywv6H2cNljm4wY?=
 =?us-ascii?Q?iP7cV9pllpO0Db6+2OzD+viFmT3uAK0=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af814f94-fa60-4d18-d63c-08df66e75102
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:39:39.4123 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ogjR57dbK4MfNzcQEzYO2Zgt95J9pjVvD8HF+RxQPBuEkbz9t0lbuI3WITZ71Kuc/dZ85xWT3/tzQRndFNFHCG8JjpWRX4F0Wa4RuHXb6dA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB8246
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

Add the build infrastructure and the log type of the common
library shared by the Yunbao JMND2 drivers.

The common library owns the PCI device and the firmware command
channel; class drivers such as net/jmnd2 are built on top of it.

Update the maintainers file to claim responsibility.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 .mailmap                                 |  2 ++
 MAINTAINERS                              |  5 +++++
 drivers/common/jmnd2/jmnd2_common_logs.c |  7 +++++++
 drivers/common/jmnd2/jmnd2_common_logs.h | 16 ++++++++++++++++
 drivers/common/jmnd2/meson.build         | 14 ++++++++++++++
 drivers/meson.build                      |  1 +
 6 files changed, 45 insertions(+)
 create mode 100644 drivers/common/jmnd2/jmnd2_common_logs.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_logs.h
 create mode 100644 drivers/common/jmnd2/meson.build

diff --git a/.mailmap b/.mailmap
index a0096fb97a..93a89a9f46 100644
--- a/.mailmap
+++ b/.mailmap
@@ -554,6 +554,7 @@ Georgiy Levashov <georgiy.levashov@oktetlabs.ru>
 Gerald Rogers <gerald.rogers@intel.com>
 Gerry Gribbon <ggribbon@nvidia.com>
 Ghalem Boudour <ghalem.boudour@6wind.com>
+Gibson Yang <gibson.yang@jaguarmicro.com>
 Gilad Berman <giladb@mellanox.com>
 Girish Nandibasappa <girish.nandibasappa@amd.com>
 Gong Deli <gnnnnng@gmail.com>
@@ -736,6 +737,7 @@ Jay Rolette <rolette@infiniteio.com>
 Jay Wang <jay.wang2@arm.com>
 Jay Zhou <jianjay.zhou@huawei.com>
 Jayaprakash Shanmugam <jayaprakash.shanmugam@intel.com>
+Jayden Tian <jayden.tian@jaguarmicro.com>
 Jean Dao <jean.dao@6wind.com>
 Jean Tourrilhes <jt@labs.hpe.com>
 Jean-Mickael Guerin <jean-mickael.guerin@6wind.com> <jmg@6wind.com>
diff --git a/MAINTAINERS b/MAINTAINERS
index 096232e5d3..6057a5f510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1061,6 +1061,11 @@ F: drivers/net/txgbe/
 F: doc/guides/nics/txgbe.rst
 F: doc/guides/nics/features/txgbe.ini
 
+Yunbao jmnd2
+M: Jayden Tian <jayden.tian@jaguarmicro.com>
+M: Gibson Yang <gibson.yang@jaguarmicro.com>
+F: drivers/common/jmnd2/
+
 Yunsilicon xsc
 M: Renyong Wan <wanry@yunsilicon.com>
 M: Na Na <nana@yunsilicon.com>
diff --git a/drivers/common/jmnd2/jmnd2_common_logs.c b/drivers/common/jmnd2/jmnd2_common_logs.c
new file mode 100644
index 0000000000..895ff03f42
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_logs.c
@@ -0,0 +1,7 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include "jmnd2_common_logs.h"
+
+RTE_LOG_REGISTER_DEFAULT(jmnd2_common_logtype, NOTICE);
diff --git a/drivers/common/jmnd2/jmnd2_common_logs.h b/drivers/common/jmnd2/jmnd2_common_logs.h
new file mode 100644
index 0000000000..bac23d07a4
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_logs.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_COMMON_LOGS_H_
+#define _JMND2_COMMON_LOGS_H_
+
+#include <rte_log.h>
+
+extern int jmnd2_common_logtype;
+#define RTE_LOGTYPE_JMND2_COMMON jmnd2_common_logtype
+
+#define JMND2_COMMON_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, JMND2_COMMON, "%s(): ", __func__, __VA_ARGS__)
+
+#endif /* _JMND2_COMMON_LOGS_H_ */
diff --git a/drivers/common/jmnd2/meson.build b/drivers/common/jmnd2/meson.build
new file mode 100644
index 0000000000..47e438062b
--- /dev/null
+++ b/drivers/common/jmnd2/meson.build
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: BSD-3-Clause
+# Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+# All rights reserved.
+
+if not is_linux
+    build = false
+    reason = 'only supported on Linux'
+    subdir_done()
+endif
+
+deps += ['bus_pci', 'pci']
+sources = files(
+        'jmnd2_common_logs.c',
+)
diff --git a/drivers/meson.build b/drivers/meson.build
index 102a8262e5..00576d593e 100644
--- a/drivers/meson.build
+++ b/drivers/meson.build
@@ -6,6 +6,7 @@ subdirs = [
         'common',
         'bus',
         'common/cnxk',    # depends on bus.
+        'common/jmnd2',   # depends on bus.
         'common/mlx5',    # depends on bus.
         'common/nfp',     # depends on bus.
         'common/nitrox',  # depends on bus.
-- 
2.43.0

