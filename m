Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FCD606A334
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uO2foYMz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0CA84427B1;
	Fri, 11 Dec 2026 14:51:53 +0100 (CET)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010012.outbound.protection.outlook.com [52.101.201.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 4949841157
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:51:51 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tfZYLPhgWsvQ8o5/9B+rFtMbwFl9TXuqwdpt5Bb0+PaSISP56xMGFHzWm5Zg6Yccb+0YheTUa3BRtRLf1YU6L7B8Ne7Uo2ZZzyHp0/i1E/Xcg63vJQArmkY0D6l0pYChvfPRiBEhi1GXhT9ALWNU6BRCYai3cl9jOd/kcwrIxY8Qjgi8J95jkuCqgMxlTBSKJEAYrhikgeEqpIr2gMsuc6X+aMrBU4JhmXZeh5KiuFWnwGUlhueDpS8ircZYFLtFVy8MrV42p1lAl4GJYv48VaoNENwk0dU5T4OK/SXVzx49IFGW+Qzxfoqtv0dRpjEINIEEvxSImcKMBohOJNjD6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0pdhLPEvpCjHqQgxvWmfkYdUiBrRWr31aOTZ/IyZ3uk=;
 b=pndCO8prfyXbV0uJbRqQ9ZWlPbhvPQy2vD8YjoHvG3XBo0MpU25XO6PVxzq/Vq2s0/HWIlcPiwLVZ5VAJvd9wp2UJDOJPE/YxwmifyuTo4yTth8nDGThre8ti6QFpLKnTf293YB8rfc9RfTF55DiZohTcH2I/xuVTb1LnOxZvUcPixVORm+U3oueFMRObLKEvLiTFAEAJoHXDjKqtHkzL0y+8uZOh1bU8FHdk+PyhGcz4DqrU9L02fQ3tA7h9uNxXA7D8KO+CSymXLUfXz6HtwXKm2P1ooOpKDF5JSyuw8KlgzhYd4ZOA7TNm3vbc+aBB77hWwWiR4wA35riS54sqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=gmail.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0pdhLPEvpCjHqQgxvWmfkYdUiBrRWr31aOTZ/IyZ3uk=;
 b=uO2foYMzgyJ0HZwb1pntiPP2/C0uDvVWwCAjsZj2GMlxPo0swcG+h8OjgcFIEiqJ+4RIcVPoQFWGUWp8Bwdy9IYVZKNZbN0QYLCzTHn4HY99DZISvG/3akZ7aowCUIw9pwTInrUjeRgrb86BZLM0pAltMU1nf1V5k/8VQ8uupdFzll6naCA//nELGWNMTpQa/eTKsS5lA07tNPiC2cyvfb63q+3XHrWQRMtepRzauSb//eS5oWgW/NPJYd7fz1z+tM2DRV5agbyvhNZEKzMKaTQSimoEvOJPl/dytF90ybgIBuEnWuuDoyirv5Rp1lIFEwPDuqoU0sykb75VNfoqhA==
Received: from MW4PR03CA0152.namprd03.prod.outlook.com (2603:10b6:303:8d::7)
 by IA1PR12MB6090.namprd12.prod.outlook.com (2603:10b6:208:3ee::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:51:44 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::62) by MW4PR03CA0152.outlook.office365.com
 (2603:10b6:303:8d::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:51:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:21 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:20 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Dmitry Kozlyuk <dmitry.kozliuk@gmail.com>
CC: <dev@dpdk.org>
Subject: [RFC 3/8] eal: add function to get network interface index
Date: Fri, 11 Dec 2026 14:50:51 +0100
Message-ID: <20261211135056.2698688-4-dsosnowski@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135056.2698688-1-dsosnowski@nvidia.com>
References: <20261211135056.2698688-1-dsosnowski@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|IA1PR12MB6090:EE_
X-MS-Office365-Filtering-Correlation-Id: 13dab8e0-5d68-4285-d63a-08df578de432
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|11063799006|18002099003|56012099006|6133799003|22082099003|261022075727099003|261021121427099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|10067099003|261026140227099003|261026121527099003|261022113327099003|261102130727099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Cq5expuxfhGz5nvFz8dEuIQj1zw/B7hWjSemDECdsIo0t4japs4+yHdfN+FePsYmg5+idsi2OpRqp1xMJMG9ytnKvyIuduzt250mS/gINjfnbQuRbwkd1d/4UJUybhJfw5rr0UbnEfYL5m5EpSmDR+2NuA0A8fHnGDJMDZWnAB0U60ZLwNUwZnnuhHwCPONFm5e7CtZoWqiB3xP2RFAaSct5gU69IqQQ0c4j+aune29jF/tOZgTKLpnMccR2/sn8uEfVIcQHs7ZBL/Alpk0cru6+54ucoMKy32HfAhEfGT0puXSHhURdtHOy1nKsyzrG604CimOevcNGJWi73wU2QVBSyXLdHF0NyjtEd1XimpwxyirkYRW5u6DMhUYDFTzKewKguWLlDOQL4En5T0lHxIXrBd/EYkcT7sjmEx5bO/fEVVZQU1pc2HPskF7zAr+Z58qvku1Ndf3ptWPhatdgUWiAoPMetWJiaX3mJEf28wlzd/S17Vi11J/dDkUOtwrVdYZMPEzLoQZjxQEpkUbj3Vwy9ZPntrFD1JPOWWqiX6XFJrmrfp6vEQCOJLV4rRJ8bUqluSoZChfYHN7xFMGaREWDcaHLWUx+MclCnDMbH4Xtks2+rXB95c3IA4xcspxtVjeEec2NAbpgvvnUwLiUd/DEH+TNSa6tfqzl/xWlQxB0dInymGH1x3bNYzrF3DwfU5dO5qAuCm8cYTaYzxFYpQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(18002099003)(56012099006)(6133799003)(22082099003)(261022075727099003)(261021121427099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(10067099003)(261026140227099003)(261026121527099003)(261022113327099003)(261102130727099003)(261009223027099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Tlp+hNtkTUoYkNs0mJ7UCYuvlVDqDzwBinQ28q1+PIYUi8lh0Aw/qw0iBSBnXA1z8EbUREVDXKMmzJu+4YJX5NE8+q/qROKMKtH2pdGoFJvDrVrFW3W7/4p4hB9QiK9sO3aK2v5yZSZxUhBSCDUX69ccM4oegAfCPAIznZ1fpAGFyFo8XTIjV2LE0v2uMj5LCdfy9hvi4Qj7h5JsfxCXzUIhvANT3yz3n1QOiglsTADH8ClqfD9+E0Em8jKiEzCJf1yYACb9lYcss2Zd+EuK43jPXHV+DAUKyXLOevEde6srBm4AA/HrC3JM4r+59E+UI/MCagkNje9TrjiUGF0SDMAqX40NRNuHTFl9+96KrAXP/ATIeHQX+EZhj3Kn+0NTUDkgrNdqg07JsVhUv3Z4R29j6clzDk2NKb1Iw9GeTjxsoAlOHm/HvwAaAn5rUdlp
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:43.9433 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13dab8e0-5d68-4285-d63a-08df578de432
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6090
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add rte_if_nametoindex(), a wrapper of if_nametoindex()
setting rte_errno on failure.
On Windows, it is not supported yet.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 doc/api/doxy-api-index.md   |  1 +
 lib/eal/include/meson.build |  1 +
 lib/eal/include/rte_if.h    | 41 +++++++++++++++++++++++++++++++++++++
 lib/eal/unix/meson.build    |  1 +
 lib/eal/unix/rte_if.c       | 22 ++++++++++++++++++++
 lib/eal/windows/meson.build |  1 +
 lib/eal/windows/rte_if.c    | 16 +++++++++++++++
 7 files changed, 83 insertions(+)
 create mode 100644 lib/eal/include/rte_if.h
 create mode 100644 lib/eal/unix/rte_if.c
 create mode 100644 lib/eal/windows/rte_if.c

diff --git a/doc/api/doxy-api-index.md b/doc/api/doxy-api-index.md
index 974f2d48ab..1e0dbf0814 100644
--- a/doc/api/doxy-api-index.md
+++ b/doc/api/doxy-api-index.md
@@ -36,6 +36,7 @@ The public API headers are grouped by topics:
   [bitrate](@ref rte_bitrate.h),
   [latency](@ref rte_latencystats.h),
   [devargs](@ref rte_devargs.h),
+  [network interface](@ref rte_if.h),
   [PCI](@ref rte_pci.h),
   [PCI bus](@ref rte_bus_pci.h),
   [vdev](@ref rte_bus_vdev.h)
diff --git a/lib/eal/include/meson.build b/lib/eal/include/meson.build
index 67c6a8021a..8151d47197 100644
--- a/lib/eal/include/meson.build
+++ b/lib/eal/include/meson.build
@@ -24,6 +24,7 @@ headers += files(
         'rte_fbarray.h',
         'rte_hexdump.h',
         'rte_hypervisor.h',
+        'rte_if.h',
         'rte_interrupts.h',
         'rte_keepalive.h',
         'rte_launch.h',
diff --git a/lib/eal/include/rte_if.h b/lib/eal/include/rte_if.h
new file mode 100644
index 0000000000..43f5c4fe35
--- /dev/null
+++ b/lib/eal/include/rte_if.h
@@ -0,0 +1,41 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright (c) 2026 NVIDIA Corporation & Affiliates
+ */
+
+#ifndef _RTE_IF_H_
+#define _RTE_IF_H_
+
+/**
+ * @file
+ *
+ * Network interface helpers.
+ */
+
+#include <rte_compat.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Get the index of a kernel network interface, similar to POSIX if_nametoindex().
+ *
+ * @param name
+ *   Network interface name.
+ * @return
+ *   Index of the network interface, non-zero, on success.
+ *   0 on failure, with rte_errno set to the error reported by the OS,
+ *   or to ENOTSUP if the platform does not support it.
+ */
+__rte_experimental
+unsigned int
+rte_if_nametoindex(const char *name);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* _RTE_IF_H_ */
diff --git a/lib/eal/unix/meson.build b/lib/eal/unix/meson.build
index 70af352dab..57eedebccf 100644
--- a/lib/eal/unix/meson.build
+++ b/lib/eal/unix/meson.build
@@ -10,6 +10,7 @@ sources += files(
         'eal_unix_thread.c',
         'eal_unix_timer.c',
         'rte_basename.c',
+        'rte_if.c',
         'rte_thread.c',
 )
 
diff --git a/lib/eal/unix/rte_if.c b/lib/eal/unix/rte_if.c
new file mode 100644
index 0000000000..88ad3f6799
--- /dev/null
+++ b/lib/eal/unix/rte_if.c
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright (c) 2026 NVIDIA Corporation & Affiliates
+ */
+
+#include <errno.h>
+#include <net/if.h>
+
+#include <eal_export.h>
+#include <rte_errno.h>
+#include <rte_if.h>
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_if_nametoindex, 27.03)
+unsigned int
+rte_if_nametoindex(const char *name)
+{
+	unsigned int ifindex;
+
+	ifindex = if_nametoindex(name);
+	if (ifindex == 0)
+		rte_errno = errno;
+	return ifindex;
+}
diff --git a/lib/eal/windows/meson.build b/lib/eal/windows/meson.build
index 6f909c2131..435c809245 100644
--- a/lib/eal/windows/meson.build
+++ b/lib/eal/windows/meson.build
@@ -20,6 +20,7 @@ sources += files(
         'getline.c',
         'getopt.c',
         'rte_basename.c',
+        'rte_if.c',
         'rte_thread.c',
 )
 
diff --git a/lib/eal/windows/rte_if.c b/lib/eal/windows/rte_if.c
new file mode 100644
index 0000000000..bb98250105
--- /dev/null
+++ b/lib/eal/windows/rte_if.c
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright (c) 2026 NVIDIA Corporation & Affiliates
+ */
+
+#include <errno.h>
+
+#include <rte_common.h>
+#include <rte_errno.h>
+#include <rte_if.h>
+
+unsigned int
+rte_if_nametoindex(const char *name __rte_unused)
+{
+	rte_errno = ENOTSUP;
+	return 0;
+}
-- 
2.43.0

