Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2517606A327
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r0kI4cDF
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E0ACE427DB;
	Fri, 11 Dec 2026 14:51:57 +0100 (CET)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012025.outbound.protection.outlook.com
 [40.93.195.25]) by mails.dpdk.org (Postfix) with ESMTPS id 8A669427CB
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:51:54 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eriE0daBeYX2FH3Q2ciTG9VW8QkFMzd8zM2UXimmQgl1QVa5vnhoT6vEs58pDpjXvpYNmHcx0GU/EugNPHKeKUEjKU+qCXsLd/bMg8MjeBfFOMGZqcwJwapja3AHvEvm/91232Urw9AD2W2XlY/vAK6bWAss2YXVKqmwSOyDOVbNzRlBpHZxLWtNhFxYKY4sK0vyRZFwXTPG4PoEx1V67Ns0NzHcvzv287/UD5u3qwnV8tsOQkp84oZKgcGcHHaqbEc9Cg7HmuCkFsn1Y7EMyFDW7ikfGeg5Mkc8J5q6Cls5m/OWh4t/5bRDEK6Eo/psWWfJqGxTFm8HE+4k01zDtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=awWxkL52KSqrg2kxjHTd2LDzQ1d6gNL3DBIibY4cFa0=;
 b=tQB5mFo6zEaNJHlo4p/uLYtk7t49QDZ0LmlH4mMHo+KvrbpadBm19uhKzU9XF9+/2Pg+t0VE5L5Ybv8Qfy+BuAicb8rnRRxzprqMKPW3HBo9Y3xymJtpIyf6srfSydRC7vVgRlmD61koo/yd2S8yjCG17sXpyEo5wvLdM+QKGfZTV5xBWSi361fjEMa1g5ptGteZhdjJuq0TwXMgWG6BCVwTsuPjFFbPpkh8B9lGGeLqS3QOwhRpnPi9nIdQ7455CvXByIXLxl19KTHEhhKuVfO8e4ell1sAb4zuUgYtFEZoyhcK09a8DqPjg78L2YAAfjYbXXT3eWAHtXhvufLZrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=awWxkL52KSqrg2kxjHTd2LDzQ1d6gNL3DBIibY4cFa0=;
 b=r0kI4cDFJf15mvwWAaARJ7eDbQd/Z7dulI5+87SrRvPt+/LC5KEOWEWmpfecT3IbUsW2yy8uOiaemG4AGAjks3oEvnp8U+Cdfhl8tQDP7+jiIlIaP8fahCIUdtghNF+Bkj6sXhB4WF8NFLJrfCjAOL3hTmg0pq/cmb9l1UvSwnVEN9M/kMMheU3FNnPLj42lCZ8CEB9MrqVzKHLS5AJxe5ht7YmBNQF2p20DMgaVl94DtQhNdujO9AdM3LYZlmGX7hRMXvfQ4IJgdWayMON+b9OFEB0xnNNvdCnzsWvxVNrBE8XGsTh1Nu74/3waOjPd3nPoHcdbFlJbjOVVQvLO7g==
Received: from BL0PR02CA0058.namprd02.prod.outlook.com (2603:10b6:207:3c::42)
 by SA5PPFB1A5CE29A.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8dc) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 13:51:48 +0000
Received: from IA0PEPF00000046.namprd04.prod.outlook.com
 (2603:10b6:207:3c:cafe::36) by BL0PR02CA0058.outlook.office365.com
 (2603:10b6:207:3c::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:51:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 IA0PEPF00000046.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:48 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 05:51:28 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:26 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>
Subject: [RFC 7/8] common/mlx5: find device of network interface
Date: Fri, 11 Dec 2026 14:50:55 +0100
Message-ID: <20261211135056.2698688-8-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000046:EE_|SA5PPFB1A5CE29A:EE_
X-MS-Office365-Filtering-Correlation-Id: 14a78e55-a7b5-4f3b-7641-08df578de6ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|261102123227099003|261102130727099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4kwVxmjTaZ0Go9emowFBVXyUbqpsasxxLGNgCoO+56/IGgnyGD4R22QKMespenvopRNHTW/T7yCNswAii4S2V01EXnaLKUWJVe9tW2ZxXbpSCrhhaBJFUI7PFFmXHIWvpSkN4dXDxR7IasgeuFTqcZZ+kLV+VGqxyCrhKQvujInBlL5gVbn3K4+H/DDQ0Wnuw9n78iW96sRzm5XgaeawyHxhpwzlQK7ZCAVuyoCt7rPCvo+1p3YWpphB29tqGoCLg6XtThcPRDXQlyT9Pzxz0HilFsr5K6r0XN0Sk21uQil66h8dizXFZ4U8IAuOoFHObhkeJQXIKj6TPGSoz+UnlLy+VovJNgdRPc2ofczvWgd7McKOet1KWh8ZU3Lxw3wfynY/88Xu7e94pvXvLBlvFMIhB1pD49/fTfhGWuPhiw30R2DPVnwltj4KCCTb72dSPW0+KxbIH+L0KtboOg+W1p2zwG69wVdWJwBQVt4Y32nCUk8/wW970aCatsuMgDVa02xRfxyawEFyGjyIHp6fKZDMm7/K/0OcdbFEb6r05HC+/44ZDZy//FjzHxgsYeMEC7OH6gBzfKGdN4TajpnEIwsHgosa02U9jFWDGhgCIPhMOpn5cbI36qkJQpM+He+W96OyjpL040Y7CcHHtiPLtSZoZ3I5wlcmPvXVkoNRZ+rdKAnEGqkS6EWik6B7BZ44mC5ERfGEn7Vdl+plY0noVA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(261102130727099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RAQcdcij4n1ukV2Hqxe74FRVpHdDan/wIA9g/2e2RR4bq3ECj6mqfuMTQqefm9IPBCeIUi7JrBPqw5gtL3rDWfdt7QpHG8AF2fM1h/q1bM0gTfZoDCz5mIqRFPZaVYD0W12twsW77xOC++zAmif9x22Lw9dK77MHmT00Afvu0zMdgmsEac13AuDjnaAte5hMrNvU1SA5AAr4V4th2FM1nrSMUB5gaTEBz6r9zaH//DlkUfhErsfOgMKnAfSombmNMlCvISUVyj6wUBTvzWtTd8rFScjK36fyEB2XfPxaEf/rUZvmiXeoUiyLwgbi5PEApFCBqrvoKw2lE9uLRxLGHNtN+Y4hVGXqCkX5X9BKYZEXBD/5Dih5IAR9I5WZ58bp3Oz7YhpS8INx6T7Vb3IXRNcFKL+DeKH7ZIIQsrqN4kd2x01r7doWp55eUbXsaMm5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:48.0114 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 14a78e55-a7b5-4f3b-7641-08df578de6ab
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000046.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFB1A5CE29A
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

Add an internal function finding the mlx5 device
related to a network interface, for the "kernel_ifname"
device argument of class drivers.

The Verbs device with a port related to the network interface
is found through RDMA netlink, and its parent device is used:
a PCI function, or an SF on auxiliary bus.
For a bonding device, it is the PCI function of the bond owner.

It is not supported on Windows.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 .../common/mlx5/linux/mlx5_common_auxiliary.c |   2 +-
 drivers/common/mlx5/linux/mlx5_common_os.c    | 103 ++++++++++++++++++
 drivers/common/mlx5/mlx5_common.h             |   4 +
 drivers/common/mlx5/mlx5_common_private.h     |   1 +
 drivers/common/mlx5/windows/mlx5_common_os.c  |  16 +++
 5 files changed, 125 insertions(+), 1 deletion(-)

diff --git a/drivers/common/mlx5/linux/mlx5_common_auxiliary.c b/drivers/common/mlx5/linux/mlx5_common_auxiliary.c
index 3ee2f4638a..c0c95c601d 100644
--- a/drivers/common/mlx5/linux/mlx5_common_auxiliary.c
+++ b/drivers/common/mlx5/linux/mlx5_common_auxiliary.c
@@ -137,7 +137,7 @@ mlx5_get_aux_ibv_device(const struct rte_auxiliary_device *dev)
 	return ibv_match;
 }
 
-static bool
+bool
 mlx5_common_auxiliary_match(const char *name)
 {
 	return strncmp(name, MLX5_AUXILIARY_PREFIX,
diff --git a/drivers/common/mlx5/linux/mlx5_common_os.c b/drivers/common/mlx5/linux/mlx5_common_os.c
index 71d67b71e1..8168093a8a 100644
--- a/drivers/common/mlx5/linux/mlx5_common_os.c
+++ b/drivers/common/mlx5/linux/mlx5_common_os.c
@@ -10,6 +10,8 @@
 #include <dlfcn.h>
 #endif
 #include <dirent.h>
+#include <libgen.h>
+#include <limits.h>
 #include <net/if.h>
 #include <fcntl.h>
 
@@ -730,6 +732,107 @@ mlx5_os_get_ibv_dev(const struct rte_device *dev)
 	return ibv;
 }
 
+/* Get the name of the mlx5 device a Verbs device belongs to. */
+static int
+mlx5_ibv_parent_name(const struct ibv_device *ibv, char *name, size_t size)
+{
+	char path[PATH_MAX];
+	MKSTR(drv_link, "%s/device/driver", ibv->ibdev_path);
+	MKSTR(dev_link, "%s/device", ibv->ibdev_path);
+
+	if (realpath(drv_link, path) == NULL ||
+	    strncmp(basename(path), "mlx5_core", strlen("mlx5_core")) != 0)
+		return -ENODEV;
+	if (realpath(dev_link, path) == NULL ||
+	    rte_strscpy(name, basename(path), size) < 0)
+		return -ENODEV;
+	return 0;
+}
+
+static bool
+mlx5_ibv_has_ifindex(int nl_rdma, const struct ibv_device *ibv, unsigned int ifindex)
+{
+	struct mlx5_dev_info info = { .probe_opt = 0 };
+	unsigned int np = mlx5_nl_portnum(nl_rdma, ibv->name, &info);
+	unsigned int i;
+
+	for (i = 1; i <= np; i++)
+		if (mlx5_nl_ifindex(nl_rdma, ibv->name, i, &info) == ifindex)
+			return true;
+	return false;
+}
+
+/* Get the name of the parent of the Verbs device with a port of the network interface. */
+static int
+mlx5_kernel_ifname_dev_name(const char *kernel_ifname, char *devname, size_t size)
+{
+	struct ibv_device **ibv_list;
+	unsigned int ifindex;
+	int ret = -ENODEV;
+	int nl_rdma;
+	int n;
+	int i;
+
+	ifindex = if_nametoindex(kernel_ifname);
+	if (ifindex == 0 || mlx5_glue == NULL)
+		return -ENODEV;
+	nl_rdma = mlx5_nl_init(NETLINK_RDMA, 0);
+	if (nl_rdma < 0)
+		return -ENODEV;
+	ibv_list = mlx5_glue->get_device_list(&n);
+	if (ibv_list != NULL) {
+		for (i = 0; i < n; i++) {
+			if (mlx5_ibv_parent_name(ibv_list[i], devname, size) == 0 &&
+			    mlx5_ibv_has_ifindex(nl_rdma, ibv_list[i], ifindex)) {
+				ret = 0;
+				break;
+			}
+		}
+		mlx5_glue->free_device_list(ibv_list);
+	}
+	close(nl_rdma);
+	return ret;
+}
+
+/**
+ * Find the mlx5 device related to a network interface.
+ *
+ * The device is the parent of the Verbs device with a port
+ * related to the network interface: a PCI function or an SF.
+ * For a bonding device, it is the PCI function of the bond owner.
+ *
+ * @param[in] kernel_ifname
+ *   Network interface name.
+ * @param[out] da
+ *   Device arguments, in which the bus and the device name are set on success.
+ *
+ * @return
+ *   0 on success, -ENODEV otherwise.
+ */
+RTE_EXPORT_INTERNAL_SYMBOL(mlx5_os_kernel_ifname_resolve)
+int
+mlx5_os_kernel_ifname_resolve(const char *kernel_ifname, struct rte_devargs *da)
+{
+	char name[RTE_DEV_NAME_MAX_LEN];
+	struct rte_pci_addr addr;
+	struct rte_bus *bus;
+
+	if (mlx5_kernel_ifname_dev_name(kernel_ifname, name, sizeof(name)) != 0)
+		return -ENODEV;
+	if (rte_pci_addr_parse(name, &addr) == 0) {
+		bus = rte_bus_find_by_name("pci");
+		rte_pci_device_name(&addr, name, sizeof(name));
+	} else if (mlx5_common_auxiliary_match(name)) {
+		bus = rte_bus_find_by_name("auxiliary");
+	} else {
+		return -ENODEV;
+	}
+	if (bus == NULL || rte_strscpy(da->name, name, sizeof(da->name)) < 0)
+		return -ENODEV;
+	da->bus = bus;
+	return 0;
+}
+
 static struct ibv_device *
 mlx5_vdpa_get_ibv_dev(const struct rte_device *dev)
 {
diff --git a/drivers/common/mlx5/mlx5_common.h b/drivers/common/mlx5/mlx5_common.h
index 8b8f20e2f4..3a5ada8c69 100644
--- a/drivers/common/mlx5/mlx5_common.h
+++ b/drivers/common/mlx5/mlx5_common.h
@@ -633,6 +633,10 @@ __rte_internal
 void *
 mlx5_os_get_physical_device_ctx(struct mlx5_common_device *cdev);
 
+__rte_internal
+int
+mlx5_os_kernel_ifname_resolve(const char *kernel_ifname, struct rte_devargs *da);
+
 int mlx5_os_open_device(struct mlx5_common_device *cdev, uint32_t classes);
 int mlx5_os_pd_prepare(struct mlx5_common_device *cdev);
 int mlx5_os_pd_release(struct mlx5_common_device *cdev);
diff --git a/drivers/common/mlx5/mlx5_common_private.h b/drivers/common/mlx5/mlx5_common_private.h
index 12a5bdb41b..eade6736b4 100644
--- a/drivers/common/mlx5/mlx5_common_private.h
+++ b/drivers/common/mlx5/mlx5_common_private.h
@@ -36,6 +36,7 @@ struct ibv_device *mlx5_get_aux_ibv_device(
 		const struct rte_auxiliary_device *dev);
 int mlx5_auxiliary_get_pci_str(const struct rte_auxiliary_device *dev,
 			       char *addr, size_t size);
+bool mlx5_common_auxiliary_match(const char *name);
 
 #ifdef __cplusplus
 }
diff --git a/drivers/common/mlx5/windows/mlx5_common_os.c b/drivers/common/mlx5/windows/mlx5_common_os.c
index ca68ca05d6..ba6fc323ab 100644
--- a/drivers/common/mlx5/windows/mlx5_common_os.c
+++ b/drivers/common/mlx5/windows/mlx5_common_os.c
@@ -267,6 +267,22 @@ mlx5_os_open_device(struct mlx5_common_device *cdev, uint32_t classes)
 	return -rte_errno;
 }
 
+/**
+ * Find the mlx5 device related to a network interface.
+ *
+ * Not supported on Windows.
+ *
+ * @return
+ *   -ENODEV.
+ */
+RTE_EXPORT_INTERNAL_SYMBOL(mlx5_os_kernel_ifname_resolve)
+int
+mlx5_os_kernel_ifname_resolve(const char *kernel_ifname __rte_unused,
+			      struct rte_devargs *da __rte_unused)
+{
+	return -ENODEV;
+}
+
 /**
  * API function to obtain a new MLX5 context for a given common device.
  *
-- 
2.43.0

