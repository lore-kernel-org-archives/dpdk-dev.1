Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DCB606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kmYyTYz7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 67C0A42D27;
	Fri, 11 Dec 2026 16:53:08 +0100 (CET)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011023.outbound.protection.outlook.com
 [40.93.194.23]) by mails.dpdk.org (Postfix) with ESMTPS id E08C142D7D
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:53:06 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kHQJvhA5T0kE6pg7TSenfXqj1lJ3ZA1+yvhxJldn7Ri3Z4otwxZpRAFOFrvZMx8DylMDlNrTsaSGANXUcJ3VehSZ/EqWDfdBAFygt3TaIGhLEWWwjNSQSn29MtyWP1ln6C5Xn3XSrW04Hmnl5/ELkqcZwn5toqahe+5k0kuNYCD13Ct4nBiKSSCjWV7hVf/X0cZNhe1k+Swq1hLKWDEvZT1t5D4CyQq9UqJB+9wBG8mp4w0jDQKXEadq/FrZdR6gQ1mFxhcdAn7tr/CNrpEWJR0LhxeGNZDgSAnO8cMb2fpDsqQrHiidomsg4sXXBTO4osyLuxRUilXqP7U01jWB1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VANRNI1UDll16YtoLZWKdflFKqFEEMAgc7pYMl7i2EA=;
 b=htmkPamaq7lDSLhJYuxs4JMzW3mn2iGzBMHDpHBxdstZ2oibURD0lAh4Zb7LTykUaTAQK8TnQWgrGtTDGYBuI4vpbgDM3lsPpC/1qyKMmmhUlqia4YqPvEyU1K05j45lPvoNOs9WdcGyrswwtFpIKct81jXW22yLXNccMaXEfS5lzQpEwdlQwntjI9bFhjiAkgYfr7MGQw17JPd7hWAE3EG0WNN392aqh0TOjEMNvSfl1JfCNYcUK0Q4j5746V73hadjEBF30Vxf0/tOzlnDVxcghylkhJOLaVbukanG+s9upLnT9ZtO9ooejvzxk0oEl2/oBzgbJnpQyLyxpKVn5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VANRNI1UDll16YtoLZWKdflFKqFEEMAgc7pYMl7i2EA=;
 b=kmYyTYz77FQnTxKGNZDhX8DFA/caaopN1BrZRW0KcM93Ehi53bhMAjFWZGXN3pmvKncM973baY/yDld8Gla4mL4+mwrLx9Zwzt2k9L6Cr4t0ddlULDeV54zm4Z2KQuFtZ1FzWFWZUx+ECTvkgN6nXjZsL3WxuwlhJGCtIbak79FB3Mvlid7JiZDdiFjbjkCvvRq/GMFCfV32Th7ryjxWb8YL/QqX1987SEG6FgAeyR09uV/1EJyNuSMbXxHtteWVUMrhyfJGR6vKgtTBjmyeKNOJhzzq9skyOZVTUqInwkv3kml6CUTssahX1A7YsCGpbGlf/EucIBOJuw27SuQOtQ==
Received: from PH7P222CA0013.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::34)
 by LV8PR12MB9155.namprd12.prod.outlook.com (2603:10b6:408:183::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:53:02 +0000
Received: from BY1PEPF0002695B.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::3e) by PH7P222CA0013.outlook.office365.com
 (2603:10b6:510:33a::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:53:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF0002695B.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:53:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:36 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:33 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 13/13] net/mlx5: allow multiport auxiliary device probe
Date: Fri, 11 Dec 2026 16:51:41 +0100
Message-ID: <20261211155142.2761810-14-dsosnowski@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211155142.2761810-1-dsosnowski@nvidia.com>
References: <20261026162709.1292958-1-dsosnowski@nvidia.com>
 <20261211155142.2761810-1-dsosnowski@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695B:EE_|LV8PR12MB9155:EE_
X-MS-Office365-Filtering-Correlation-Id: adf0b238-098a-49f6-0344-08df579ed5e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|11063799006|4143699003|6133799003|10067099003|22082099003|18002099003|56012099006|261021135927099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: bFr7J55I3LpeXhFmHd1aDVt36YtXyoZpatv15iyLQYqdRjbIrr+2N9pYMJ6XuEVozcmv3ouy+DWhvyV9lDQkHYxvn3ek4PFnQ6X9cleOA7aDOMShtB/1CVRBhA/i/arvJ6GotkaA7E0a8sL89zIN/8rkgzf1eFg1SCemvf30y/celqwEjIIo5IbixMGFcufR3g0aIYS7JDOWBalrlMYweQ06FM2Fib2JC1U3rOUdpqmea6rfd9JWYPjJpyHvXmU5/XP19F1UCjJnW9kKVWRTYlONwddWtjzrF57q0GrYQDgN0E0qL9zBel2dwntgS+tiPVX8TngbyRk1UVuFSxvhqCwanI+SewTUMNWC30e5AjneY3ETp1J5KXUaGWUag0/Lj3Tw2m5MHQO2A49TaIZgFPrWJqO8NKoEWCyjG/fCziHp3C6GONkpWY/SVGFur9paFK8qDZ184yzvLyUavl/pWy6R2SotFZwZb/s+aaDPuXvvEU7dUOh24a/EtlGOjKBPlam4wBIUZuD2W2B1BZ+QkRXagRGezrGRqU1XEO64Pmvzh6CmU431RukBB8LuAgCcBJRCLneXOtBaQMFZo9N0LCQFFM4zZfo1akoi/t+t4EdGA0KDHdls8o43VRm1j80gDyGObzJYEvPRNF+YaREA4QtBmte9RLcit4Jw57t5DpA4adwPEWDFbYzvs78FZIkCn9r6XHOTTXrb/Y6HBfKy/A==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(11063799006)(4143699003)(6133799003)(10067099003)(22082099003)(18002099003)(56012099006)(261021135927099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pXccj0fMEpIVdDaaoRcKvMSWC7JHIkKjTC+CkibqyNnOlU+ReAbqq+6Z9DUdIbEAL/pN8nTrJgkfuxTSdd/NGbAc9u7FK/LmArzNS10mwZyI2dM5VGCVakddMPfOxZPILy1ldbbDPVaHG0DDkO/U8gjEd9cLkBW8zZjjU2sQjo1evrWtT++9LNPZYxvAHeK6kq9Wp8NWGecTajCBSlQWxrOQ87j0fWy2t9K79568423g0GRiblwNGGDawvxqQD/2ldvTrSEIv5DyXLb7Jga9OoMjmNS056kl7rTZ2+86CmRKcVQurGKi+T1M+jHadc2Z7kESWLeoDx0eoxAMW5BMcOfSxY3kcuIPiW/8UAkX0tgjO5n9d+zGPaowO9D+/KgAciAp60o/OsIBfaQDZYF5Q5ZtPDWSQDk+EcCOAMVdVlp0RkC8zluc9TGsjaDPP1VH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:53:01.4293 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: adf0b238-098a-49f6-0344-08df579ed5e4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002695B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9155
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

Future FW versions for NVIDIA NICs and DPUs will allow
SubFunctions (SFs) to be group into local E-Switch instances.
One of such SFs would serve as a transfer proxy for that E-Switch
while others will be representors.
In this topology, probing in mlx5 networking driver must support
working with associated SF devices.

This patch addresses that by adding necessary check for multiport
IB device on auxiliary device probing. If multiport device is detected,
it'll be treated as E-Switch instance. Probing will be allowed
if and only if probed device belongs to set of network devices
associated with given IB device.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/net/mlx5/linux/mlx5_ethdev_os.c |  11 +-
 drivers/net/mlx5/linux/mlx5_os.c        | 162 +++++++++++++++++++++---
 drivers/net/mlx5/linux/mlx5_os.h        |   2 +-
 3 files changed, 152 insertions(+), 23 deletions(-)

diff --git a/drivers/net/mlx5/linux/mlx5_ethdev_os.c b/drivers/net/mlx5/linux/mlx5_ethdev_os.c
index 37c5a19482..5eb81a7ee0 100644
--- a/drivers/net/mlx5/linux/mlx5_ethdev_os.c
+++ b/drivers/net/mlx5/linux/mlx5_ethdev_os.c
@@ -48,15 +48,20 @@
 #include "mlx5_utils.h"
 
 /* Get interface index from SubFunction device name. */
-int
+unsigned int
 mlx5_auxiliary_get_ifindex(const char *sf_name)
 {
 	char if_name[IF_NAMESIZE] = { 0 };
+	unsigned int ifindex;
 
 	if (mlx5_auxiliary_get_child_name(sf_name, "/net",
 					  if_name, sizeof(if_name)) != 0)
-		return -rte_errno;
-	return if_nametoindex(if_name);
+		return 0;
+
+	ifindex = if_nametoindex(if_name);
+	if (ifindex == 0)
+		rte_errno = errno;
+	return ifindex;
 }
 
 /**
diff --git a/drivers/net/mlx5/linux/mlx5_os.c b/drivers/net/mlx5/linux/mlx5_os.c
index cdbd6eb29d..9a0b5ce4f3 100644
--- a/drivers/net/mlx5/linux/mlx5_os.c
+++ b/drivers/net/mlx5/linux/mlx5_os.c
@@ -3158,43 +3158,167 @@ mlx5_os_pci_probe(struct mlx5_common_device *cdev,
 	return ret;
 }
 
-/* Probe a single SF device on auxiliary bus, no representor support. */
+static int
+mlx5_auxiliary_fill_single_spawn_data(struct mlx5_common_device *cdev,
+				      struct rte_device *dev,
+				      struct mlx5_dev_spawn_data *spawn)
+{
+	unsigned int ifindex;
+
+	/* Probed device is the primary IB device. */
+	MLX5_ASSERT(cdev->dev == dev);
+	/* IB device is single port. */
+	MLX5_ASSERT(spawn->max_port == 1);
+	/* IB device name is provided. */
+	MLX5_ASSERT(spawn->phys_dev_name != NULL);
+
+	spawn->phys_port = 1;
+	ifindex = mlx5_auxiliary_get_ifindex(dev->name);
+	if (ifindex == 0) {
+		DRV_LOG(ERR, "dev %s failed to get ethdev ifindex (%s)",
+			dev->name, rte_strerror(rte_errno));
+		return -rte_errno;
+	}
+	spawn->ifindex = ifindex;
+	spawn->cdev = cdev;
+	spawn->dpdk_dev = dev;
+
+	return 0;
+}
+
+static int
+mlx5_auxiliary_fill_switch_spawn_data(struct mlx5_common_device *cdev,
+				      struct rte_device *dev,
+				      int nl_rdma,
+				      int nl_route,
+				      struct mlx5_dev_spawn_data *spawn)
+{
+	unsigned int dev_ifindex;
+	int ret;
+
+	/* IB device is multi port. */
+	MLX5_ASSERT(spawn->max_port > 1);
+	/* IB device name is provided. */
+	MLX5_ASSERT(spawn->phys_dev_name != NULL);
+
+	dev_ifindex = mlx5_auxiliary_get_ifindex(dev->name);
+	if (dev_ifindex == 0) {
+		DRV_LOG(ERR, "dev %s failed to get ethdev ifindex (%s)",
+			dev->name, rte_strerror(rte_errno));
+		return -rte_errno;
+	}
+
+	for (unsigned int port = 1; port <= spawn->max_port; ++port) {
+		struct mlx5_switch_info switch_info;
+		unsigned int ifindex;
+
+		ifindex = mlx5_nl_ifindex(nl_rdma, spawn->phys_dev_name, port, NULL);
+		if (ifindex == 0)
+			continue;
+
+		if (ifindex != dev_ifindex)
+			continue;
+
+		ret = mlx5_nl_switch_info(cdev, nl_route, ifindex, &switch_info);
+		if (ret < 0)
+			return ret;
+
+		if (switch_info.name_type != MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL)
+			continue;
+
+		/* All checks passed. This IB port can be used. */
+		spawn->phys_port = port;
+		spawn->ifindex = ifindex;
+		spawn->cdev = cdev;
+		spawn->dpdk_dev = dev;
+		spawn->info = switch_info;
+		return 0;
+	}
+
+	/* If no valid port was found, then probed device cannot be used. */
+	rte_errno = ENODEV;
+	return -rte_errno;
+}
+
+static int
+mlx5_auxiliary_fill_spawn_data(struct mlx5_common_device *cdev,
+			       struct rte_device *dev,
+			       struct mlx5_dev_spawn_data *spawn)
+{
+	const char *phys_dev_name;
+	unsigned int portnum;
+	int nl_route = -1;
+	int nl_rdma = -1;
+	int ret;
+
+	phys_dev_name = mlx5_os_get_ctx_device_name(cdev->ctx);
+	if (phys_dev_name == NULL)
+		return -EINVAL;
+
+	nl_rdma = mlx5_nl_init(NETLINK_RDMA, 0);
+	if (nl_rdma < 0) {
+		/* If NETLINK_RDMA is not available, assume single port for fallback. */
+		DRV_LOG(DEBUG,
+			"cdev %s Unable to open NETLINK_RDMA socket, assume single IB port (%s)",
+			cdev->dev->name, rte_strerror(rte_errno));
+		rte_errno = 0;
+		portnum = 1;
+		goto fill_spawn_data;
+	}
+
+	portnum = mlx5_nl_portnum(nl_rdma, phys_dev_name, &cdev->dev_info);
+	if (portnum == 0) {
+		ret = -rte_errno;
+		goto exit;
+	}
+
+fill_spawn_data:
+	memset(spawn, 0, sizeof(*spawn));
+	spawn->pf_bond = -1;
+	spawn->mpesw_port = MLX5_MPESW_PORT_INVALID;
+	spawn->max_port = portnum;
+	spawn->phys_dev_name = phys_dev_name;
+
+	if (portnum == 1) {
+		ret = mlx5_auxiliary_fill_single_spawn_data(cdev, dev, spawn);
+	} else {
+		nl_route = mlx5_nl_init(NETLINK_ROUTE, 0);
+		if (nl_route < 0) {
+			ret = nl_route;
+			goto exit;
+		}
+		ret = mlx5_auxiliary_fill_switch_spawn_data(cdev, dev, nl_rdma, nl_route, spawn);
+	}
+
+exit:
+	if (nl_route >= 0)
+		close(nl_route);
+	if (nl_rdma >= 0)
+		close(nl_rdma);
+	return ret;
+}
+
 static int
 mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
 			struct rte_device *dev,
 			struct mlx5_kvargs_ctrl *mkvlist)
 {
 	struct rte_eth_devargs eth_da = { .nb_ports = 0 };
-	struct mlx5_dev_spawn_data spawn = {
-		.pf_bond = -1,
-		.mpesw_port = MLX5_MPESW_PORT_INVALID,
-	};
+	struct mlx5_dev_spawn_data spawn;
 	struct rte_auxiliary_device *adev = RTE_BUS_DEVICE(dev, *adev);
 	struct rte_eth_dev *eth_dev;
 	int ret = 0;
 
-	if (cdev->dev != dev) {
-		DRV_LOG(ERR, "Invalid device %s used to probe common device %s",
-			dev->name, cdev->dev->name);
-		rte_errno = EINVAL;
-		return -rte_errno;
-	}
 	/* Parse ethdev devargs. */
 	ret = mlx5_os_parse_eth_devargs(dev, &eth_da);
 	if (ret != 0)
 		return ret;
 	/* Init spawn data. */
-	spawn.max_port = 1;
-	spawn.phys_port = 1;
-	spawn.phys_dev_name = mlx5_os_get_ctx_device_name(cdev->ctx);
-	ret = mlx5_auxiliary_get_ifindex(dev->name);
+	ret = mlx5_auxiliary_fill_spawn_data(cdev, dev, &spawn);
 	if (ret < 0) {
-		DRV_LOG(ERR, "failed to get ethdev ifindex: %s", dev->name);
+		DRV_LOG(ERR, "failed to fill spawn data: %s", dev->name);
 		return ret;
 	}
-	spawn.ifindex = ret;
-	spawn.cdev = cdev;
-	spawn.dpdk_dev = dev;
 	/* Spawn device. */
 	eth_dev = mlx5_dev_spawn(&spawn, &eth_da, mkvlist);
 	if (eth_dev == NULL)
diff --git a/drivers/net/mlx5/linux/mlx5_os.h b/drivers/net/mlx5/linux/mlx5_os.h
index 9deef72527..6a4fcedd28 100644
--- a/drivers/net/mlx5/linux/mlx5_os.h
+++ b/drivers/net/mlx5/linux/mlx5_os.h
@@ -15,7 +15,7 @@
 
 #define MLX5_NAMESIZE IF_NAMESIZE
 
-int mlx5_auxiliary_get_ifindex(const char *sf_name);
+unsigned int mlx5_auxiliary_get_ifindex(const char *sf_name);
 
 
 enum mlx5_sw_parsing_offloads {
-- 
2.43.0

