Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34421606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E2tuIry2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 564CB427A8;
	Fri, 11 Dec 2026 16:53:15 +0100 (CET)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011069.outbound.protection.outlook.com [52.101.57.69])
 by mails.dpdk.org (Postfix) with ESMTPS id 545E2427E9
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:53:13 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UHcTEmhfx/B4lMAF3rLUzKZae1+5h1qZsoqnDGgFvKI3+mw/iET9iPHSL60GCJnxb0+on29rBP+MHPkmGvl0waOnekBoxF+OjhYuKYWfz5xXcbbR9OiqA1Hmai1PF6LBjpyYTP2dbcZgAKzvBeZ6YA3tapVHqH/b+qKw3NfiE6SvznR4INz/Jx2d+pgcH1yQFWnUo8aJYiBD/kA/WIzYNf1UzKDCR+fVzpQGBmJ5suZO98inpgCeOAU2RfJNVM9H/QNW3Z5YosMADDQjlyVKBvnQUhW78Vm4M5yEB1+bEpJORT18qyNwy9HVLXwTv45HcwBMoxM6KG1EGqntcVWNpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=004WxcimbEG29CfjYKveleRvQp663qY6O2SduOQe8ck=;
 b=XWxKCmCti51d0Z3ZFnUq+04XYWPjgUlQsEJMPf2Dgem/0RsR6B3oTRxKIslXOsOuFXpUgjfgs71al9/4ONrBj2T3nfBiRctakUk+XZxqamQ3IBoh32Y71wasHH/8SGY+UzrQV6SXxLhvnCn+RRSLpKZ1ClAI2zBCcqNqVOqh2LL5G7Ia0/4rXdSNpFL1EKC9v4KxcSejxyOoli/LHSZ478v49Q59fXoAJ1hXcPelSKUGAmlPiOAFqgodmfo4Az2ZNfBWOfjK1UeLk9EF9OsTOvjqwjhACSi9sSWn5jg9T5xjy6+4bRWVxtxjlLxAikSxxjZzzlNuMSJd+NlaPE4GUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=004WxcimbEG29CfjYKveleRvQp663qY6O2SduOQe8ck=;
 b=E2tuIry234L1t0kowP405qBEE0kDbeYXQu6g9LLFzEAeq/Nv2N4Crmd2No/J//7HNlp3x/3GW9eSpmW32UH/UWVDeNJtV4aBVy2ioecI2AWTHl4UyeRyUBJrqxVntXQx5ri6pwXWsA59lXXTZmtVpkz4yWGHlvESBztsvmugmP7p39aAJ31ihEXg62zjNZCwrfam/+LUMed31nuxqz1FBGrZ22Hr62HaZCw0jw/+QNIV3LQBQdFRgQf5eHNx0B7UKsbuy1r8HoKg2IVn4k8zk0S2i27cmr5gHyvs7alReUQauQ/RRb5UdHGjuWPq7yo7pqPL9jmKuuXix8t2QZalkg==
Received: from BLAP220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::16)
 by PH7PR12MB5831.namprd12.prod.outlook.com (2603:10b6:510:1d6::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:53:05 +0000
Received: from IA0PEPF00000043.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::24) by BLAP220CA0011.outlook.office365.com
 (2603:10b6:208:32c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:53:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 IA0PEPF00000043.mail.protection.outlook.com (10.167.249.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:53:04 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:30 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:28 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 11/13] net/mlx5: add sibling device iteration macro
Date: Fri, 11 Dec 2026 16:51:39 +0100
Message-ID: <20261211155142.2761810-12-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000043:EE_|PH7PR12MB5831:EE_
X-MS-Office365-Filtering-Correlation-Id: 61513ddc-83c9-4960-647a-08df579ed7fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|261022075727099003|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|6133799003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: OrnLSGN4QFAHmeVlXxmXG8vTVrPtnvIRtHzjoEV1ArimaF3dScbDtbkCCrxRNBvgL+67p5VJPGJdD4n3vcJ/ZAe+LIRMREt/aRshs6c5BDa2aUaZ5dlMAhdBNkDheMy91HmlXSYCzdbqhurHiCFrl5U+NZxdXySjVJGZKDROsm1xNuaipvwWI8uG3aFx+YhttoLthmHi9nulyYhtoc9dwzbm9eN3VhqjGUUu3QRDE49u7bI/sL2GV84LxcCk+B9aULRp2aRxIVeBj9StY5/nfvF9Vw58mJGAw1FtEndwEah0MMRxLBSg51KEYcw7bS2OeJY9vSLRvOOl/Qqv+Ubc45jIkdgcz3iNoScy3Jy2gVVK/7/P3PpVCAsQOys9M9svbxykPqdRA25Lb8n/WAvWW37fEOlsG5aPERuDL5NzlbrVifqBEFswl+9VDLsYWeiJDf3XB9ip/OlvrlmPhqS9PXxH/wGDGvMdgmZ1vcXuQeYVGYmHkh8wuEAfb5LFb2CYhF8bmbcp/HxoZBw/9SZ5rh+/s7F4RVbdpSJCxJq2zlrVRGMBlcbHuL50SBdAdX+BzIk30zVXgukhwYejh9kRluNvNLfr5CPZJH+rbwoK19NGlDDoIiZn4e0JI03dULV+7H2CXL3fFSRXhNpI+FpvV/0iWo3qiXaRjZNLaE0dPZN+DPIfWXrZMNQUA7hPEkMRoOa1yw6Fj+UKpbpTPKfvtQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(261022075727099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HsHWY06tIx/vrzqr9yjt/43HrSRNV5LqUh++G40KHhWahA3/YaAs9tv4pZw5bKySqNi4Goc7Q66flHIBBDpEMa8iI8PjeTSGo6+s65AIXcZvD8vPtLzBuw7MlWNf3xTnSm+cLFUX+Znko7EpOHjMehOwex+FpUxUsR8B8fjolOPd2jMWpjIJeBz+6uc93DsB7He6nhJkqyfgUcPOYuIBV7wEFsTmjfdMgKFjz0iJS6c/4UZwy3F66dQk4+gmFcQ4ot1e0FtVpiih27uObxoKw0pUGmQm/F+8y03+8c8cAmcTgoPJT+eL0Q/W6rNYScMOBeWTAf2cEDe8IEWeKNNQiSt23IHFRkUb9oW6MAznoDw6WrBVljZu1gPIE67Vkp+3ZGJGMIbIZuXVC3LnWLfq4g4+AxePUUrNPpf/OPBHAbFvzjkd3bXj9SEbWjLt+o8+
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:53:04.8073 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 61513ddc-83c9-4960-647a-08df579ed7fa
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000043.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5831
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

In some embedded switch topologies, not all DPDK representor ports
will be based on the same rte_device.
One such example is ConnectX socket direct configurations
or nested switches based on VFs/SFs.
mlx5 networking driver in many cases requires to iterate
over all DPDK ethdev ports belonging to the same switch.
In the past it relied on "one rte_device" assumption.

This patch introduces a new macro - MLX5_ETH_FOREACH_SIBLING -
which iterates over all ethdev ports managed by mlx5 driver,
which share the same mlx5 common device.
All relevant usages of previous iteration macros are replaced with
MLX5_ETH_FOREACH_SIBLING, in preparation for allowing usage of multiple
rte_device's in mlx5 networking driver.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/net/mlx5/linux/mlx5_ethdev_os.c | 13 ++---
 drivers/net/mlx5/linux/mlx5_os.c        | 22 +++-----
 drivers/net/mlx5/mlx5.c                 | 70 ++++++++++++++++++++-----
 drivers/net/mlx5/mlx5.h                 |  6 +++
 drivers/net/mlx5/mlx5_ethdev.c          | 27 +++-------
 drivers/net/mlx5/mlx5_flow.c            | 24 ++++-----
 drivers/net/mlx5/mlx5_mac.c             |  2 +-
 drivers/net/mlx5/mlx5_trigger.c         | 10 ++--
 drivers/net/mlx5/windows/mlx5_os.c      | 24 ++++-----
 9 files changed, 105 insertions(+), 93 deletions(-)

diff --git a/drivers/net/mlx5/linux/mlx5_ethdev_os.c b/drivers/net/mlx5/linux/mlx5_ethdev_os.c
index 91ae944bd4..37c5a19482 100644
--- a/drivers/net/mlx5/linux/mlx5_ethdev_os.c
+++ b/drivers/net/mlx5/linux/mlx5_ethdev_os.c
@@ -300,18 +300,13 @@ mlx5_find_master_dev(struct rte_eth_dev *dev)
 {
 	struct mlx5_priv *priv;
 	uint16_t port_id;
-	uint16_t domain_id;
 
 	priv = dev->data->dev_private;
-	domain_id = priv->domain_id;
 	MLX5_ASSERT(priv->representor);
-	MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
-		struct mlx5_priv *opriv =
-			rte_eth_devices[port_id].data->dev_private;
-		if (opriv &&
-		    opriv->master &&
-		    opriv->domain_id == domain_id &&
-		    opriv->sh == priv->sh)
+	MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+		struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
+
+		if (opriv->master)
 			return &rte_eth_devices[port_id];
 	}
 	return NULL;
diff --git a/drivers/net/mlx5/linux/mlx5_os.c b/drivers/net/mlx5/linux/mlx5_os.c
index ef150006ce..358adf4977 100644
--- a/drivers/net/mlx5/linux/mlx5_os.c
+++ b/drivers/net/mlx5/linux/mlx5_os.c
@@ -1572,14 +1572,10 @@ mlx5_dev_spawn(struct rte_device *dpdk_dev,
 	 * Look for sibling devices in order to reuse their switch domain
 	 * if any, otherwise allocate one.
 	 */
-	MLX5_ETH_FOREACH_DEV(port_id, dpdk_dev) {
-		const struct mlx5_priv *opriv =
-			rte_eth_devices[port_id].data->dev_private;
-
-		if (!opriv ||
-		    opriv->sh != priv->sh ||
-			opriv->domain_id ==
-			RTE_ETH_DEV_SWITCH_DOMAIN_ID_INVALID)
+	MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+		const struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
+
+		if (opriv->domain_id == RTE_ETH_DEV_SWITCH_DOMAIN_ID_INVALID)
 			continue;
 		priv->domain_id = opriv->domain_id;
 		DRV_LOG(DEBUG, "dev_port-%u inherit domain_id=%u\n",
@@ -1698,13 +1694,9 @@ mlx5_dev_spawn(struct rte_device *dpdk_dev,
 	if (priv->representor) {
 		eth_dev->data->dev_flags |= RTE_ETH_DEV_REPRESENTOR;
 		eth_dev->data->representor_id = eth_dev->data->port_id;
-		MLX5_ETH_FOREACH_DEV(port_id, dpdk_dev) {
-			struct mlx5_priv *opriv =
-				rte_eth_devices[port_id].data->dev_private;
-			if (opriv &&
-			    opriv->master &&
-			    opriv->domain_id == priv->domain_id &&
-			    opriv->sh == priv->sh) {
+		MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+			struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
+			if (opriv->master) {
 				eth_dev->data->backer_port_id = port_id;
 				break;
 			}
diff --git a/drivers/net/mlx5/mlx5.c b/drivers/net/mlx5/mlx5.c
index 7df970b754..1b7c28eaae 100644
--- a/drivers/net/mlx5/mlx5.c
+++ b/drivers/net/mlx5/mlx5.c
@@ -2558,23 +2558,14 @@ mlx5_dev_close(struct rte_eth_dev *dev)
 	mlx5_free(priv->mac);
 	dev->data->mac_addrs = NULL;
 	mlx5_free(priv->mac_own);
-	/*
-	 * Free the shared context in last turn, because the cleanup
-	 * routines above may use some shared fields, like
-	 * mlx5_os_mac_addr_flush() uses ibdev_path for retrieving
-	 * ifindex if Netlink fails.
-	 */
-	mlx5_free_shared_dev_ctx(sh);
 	if (priv->domain_id != RTE_ETH_DEV_SWITCH_DOMAIN_ID_INVALID) {
 		unsigned int c = 0;
 		uint16_t port_id;
 
-		MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
-			struct mlx5_priv *opriv =
-				rte_eth_devices[port_id].data->dev_private;
+		MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+			struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
 
-			if (!opriv ||
-			    opriv->domain_id != priv->domain_id ||
+			if (opriv->domain_id != priv->domain_id ||
 			    &rte_eth_devices[port_id] == dev)
 				continue;
 			++c;
@@ -2583,6 +2574,13 @@ mlx5_dev_close(struct rte_eth_dev *dev)
 		if (!c)
 			claim_zero(rte_eth_switch_domain_free(priv->domain_id));
 	}
+	/*
+	 * Free the shared context in last turn, because the cleanup
+	 * routines above may use some shared fields, like
+	 * mlx5_os_mac_addr_flush() uses ibdev_path for retrieving
+	 * ifindex if Netlink fails.
+	 */
+	mlx5_free_shared_dev_ctx(sh);
 	mlx5_flow_pools_destroy(priv);
 	memset(priv, 0, sizeof(*priv));
 	priv->domain_id = RTE_ETH_DEV_SWITCH_DOMAIN_ID_INVALID;
@@ -3501,6 +3499,54 @@ mlx5_eth_find_next(uint16_t port_id, struct rte_device *odev)
 	return port_id;
 }
 
+/**
+ * Look for the ethernet device belonging to mlx5 driver, which share the device context.
+ *
+ * If port index is found, then caller can assume that:
+ *
+ * - Port is a valid ethdev port, managed by mlx5 driver.
+ * - Port has private device data set (mlx5_priv).
+ * - Port has shared mlx5 device context set (priv->sh).
+ * - Port is based on the @p cdev common device.
+ *
+ * @param[in] start_port_id
+ *   Port index to start looking for device.
+ * @param[in] cdev
+ *   Pointer to common device.
+ *
+ * @return
+ *   Port index of found device, RTE_MAX_ETHPORTS if not found.
+ */
+uint16_t
+mlx5_eth_find_next_sibling(uint16_t start_port_id, struct mlx5_common_device *cdev)
+{
+	struct mlx5_priv *priv;
+	uint16_t port_id;
+
+	if (cdev == NULL)
+		return RTE_MAX_ETHPORTS;
+
+	for (port_id = start_port_id; port_id < RTE_MAX_ETHPORTS; port_id++) {
+		if (rte_eth_dev_is_valid_port(port_id) == 0)
+			continue;
+
+		if (!mlx5_dev_is_managed(rte_eth_devices[port_id].device))
+			continue;
+
+		priv = rte_eth_devices[port_id].data->dev_private;
+		if (priv == NULL || priv->sh == NULL)
+			continue;
+
+		if (priv->sh->cdev == cdev)
+			break;
+	}
+
+	if (port_id >= RTE_MAX_ETHPORTS)
+		return RTE_MAX_ETHPORTS;
+
+	return port_id;
+}
+
 static int
 mlx5_hairpin_queue_counter_supported(struct mlx5_priv *priv)
 {
diff --git a/drivers/net/mlx5/mlx5.h b/drivers/net/mlx5/mlx5.h
index 091e120bdf..a3fce573e7 100644
--- a/drivers/net/mlx5/mlx5.h
+++ b/drivers/net/mlx5/mlx5.h
@@ -2302,6 +2302,7 @@ void mlx5_proc_priv_uninit(struct rte_eth_dev *dev);
 int mlx5_udp_tunnel_port_add(struct rte_eth_dev *dev,
 			      struct rte_eth_udp_tunnel *udp_tunnel);
 uint16_t mlx5_eth_find_next(uint16_t port_id, struct rte_device *odev);
+uint16_t mlx5_eth_find_next_sibling(uint16_t port_id, struct mlx5_common_device *cdev);
 int mlx5_dev_close(struct rte_eth_dev *dev);
 int mlx5_net_remove(struct mlx5_common_device *cdev);
 bool mlx5_is_hpf(struct rte_eth_dev *dev);
@@ -2319,6 +2320,11 @@ int mlx5_disable_per_queue_hairpin_counter(struct rte_eth_dev *dev, uint64_t id)
 	for (port_id = mlx5_eth_find_next(0, dev); \
 	     port_id < RTE_MAX_ETHPORTS; \
 	     port_id = mlx5_eth_find_next(port_id + 1, dev))
+/* Macro to iterate over all valid ports for mlx5 driver spawned on given common device. */
+#define MLX5_ETH_FOREACH_SIBLING(port_id, cdev) \
+	for (port_id = mlx5_eth_find_next_sibling(0, cdev); \
+	     port_id < RTE_MAX_ETHPORTS; \
+	     port_id = mlx5_eth_find_next_sibling(port_id + 1, cdev))
 void mlx5_rt_timestamp_config(struct mlx5_dev_ctx_shared *sh,
 			      struct mlx5_hca_attr *hca_attr);
 struct mlx5_dev_ctx_shared *
diff --git a/drivers/net/mlx5/mlx5_ethdev.c b/drivers/net/mlx5/mlx5_ethdev.c
index 26ee58d164..b55e3dc9da 100644
--- a/drivers/net/mlx5/mlx5_ethdev.c
+++ b/drivers/net/mlx5/mlx5_ethdev.c
@@ -424,15 +424,12 @@ mlx5_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	if (priv->representor) {
 		uint16_t port_id;
 
-		MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
-			struct mlx5_priv *opriv =
-				rte_eth_devices[port_id].data->dev_private;
-
-			if (!opriv ||
-			    opriv->representor ||
-			    opriv->sh != priv->sh ||
-			    opriv->domain_id != priv->domain_id)
+		MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+			struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
+
+			if (opriv->representor)
 				continue;
+
 			/*
 			 * Override switch name with that of the master
 			 * device.
@@ -523,14 +520,9 @@ mlx5_representor_info_count(struct rte_eth_dev *dev)
 	uint16_t port_id;
 	unsigned int count = 0;
 
-	MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
+	MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
 		struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
 
-		if (!opriv ||
-		    opriv->sh != priv->sh ||
-		    opriv->domain_id != priv->domain_id)
-			continue;
-
 		count += mlx5_representor_info_count_one(opriv);
 	}
 
@@ -629,14 +621,9 @@ mlx5_representor_info_fill(struct rte_eth_dev *dev,
 	info->controller = priv->port_info.ctrl_num;
 	info->pf = RTE_BUS_DEVICE(dev->device, struct rte_pci_device)->addr.function;
 
-	MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
+	MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
 		struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
 
-		if (!opriv ||
-		    opriv->sh != priv->sh ||
-		    opriv->domain_id != priv->domain_id)
-			continue;
-
 		mlx5_representor_info_fill_one(opriv, info);
 	}
 
diff --git a/drivers/net/mlx5/mlx5_flow.c b/drivers/net/mlx5/mlx5_flow.c
index f20214857f..3ef270d4e1 100644
--- a/drivers/net/mlx5/mlx5_flow.c
+++ b/drivers/net/mlx5/mlx5_flow.c
@@ -1665,15 +1665,12 @@ mlx5_flow_rxq_mark_flag_set(struct rte_eth_dev *dev)
 	if (priv->sh->shared_mark_enabled)
 		return;
 	if (priv->master || priv->representor) {
-		MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
-			struct mlx5_priv *opriv =
-				rte_eth_devices[port_id].data->dev_private;
-
-			if (!opriv ||
-			    opriv->sh != priv->sh ||
-			    opriv->domain_id != priv->domain_id ||
-			    opriv->mark_enabled)
+		MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+			struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
+
+			if (opriv->mark_enabled)
 				continue;
+
 			LIST_FOREACH(rxq_ctrl, &opriv->rxqsctrl, next) {
 				rxq_ctrl->rxq.mark = 1;
 			}
@@ -12310,12 +12307,9 @@ mlx5_flow_pick_transfer_proxy(struct rte_eth_dev *dev,
 		*proxy_port_id = dev->data->port_id;
 		return 0;
 	}
-	MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
-		const struct rte_eth_dev *port_dev = &rte_eth_devices[port_id];
-		const struct mlx5_priv *port_priv = port_dev->data->dev_private;
-
-		if (port_priv->master &&
-		    port_priv->domain_id == priv->domain_id) {
+	MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+		const struct mlx5_priv *port_priv = rte_eth_devices[port_id].data->dev_private;
+		if (port_priv->master) {
 			*proxy_port_id = port_id;
 			return 0;
 		}
@@ -12531,7 +12525,7 @@ flow_disable_steering_run_on_related(struct rte_eth_dev *dev,
 		}
 
 		/* Run callback on representors. */
-		MLX5_ETH_FOREACH_DEV(other_port_id, dev->device) {
+		MLX5_ETH_FOREACH_SIBLING(other_port_id, priv->sh->cdev) {
 			struct rte_eth_dev *other_dev = &rte_eth_devices[other_port_id];
 
 			if (other_port_id != proxy_port_id)
diff --git a/drivers/net/mlx5/mlx5_mac.c b/drivers/net/mlx5/mlx5_mac.c
index 9e7bf7f2ec..8cbaaf67dd 100644
--- a/drivers/net/mlx5/mlx5_mac.c
+++ b/drivers/net/mlx5/mlx5_mac.c
@@ -191,7 +191,7 @@ mlx5_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *mac_addr)
 				mac_addr,
 				MLX5_REPRESENTOR_REPR(priv->representor_id));
 		}
-		RTE_ETH_FOREACH_DEV_SIBLING(port_id, dev->data->port_id) {
+		MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
 			pf_priv = rte_eth_devices[port_id].data->dev_private;
 			if (pf_priv->master == 1)
 				return mlx5_os_vf_mac_addr_modify
diff --git a/drivers/net/mlx5/mlx5_trigger.c b/drivers/net/mlx5/mlx5_trigger.c
index 4fa307351e..60d87774ed 100644
--- a/drivers/net/mlx5/mlx5_trigger.c
+++ b/drivers/net/mlx5/mlx5_trigger.c
@@ -1580,13 +1580,11 @@ mlx5_hw_proxy_port_allowed_stop(struct rte_eth_dev *dev)
 	/* If transfer proxy port was not configured for HWS, then stopping it is allowed. */
 	if (!priv->dr_ctx)
 		return 0;
-	MLX5_ETH_FOREACH_DEV(port_id, dev->device) {
-		const struct rte_eth_dev *port_dev = &rte_eth_devices[port_id];
-		const struct mlx5_priv *port_priv = port_dev->data->dev_private;
+	MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+		struct rte_eth_dev *odev = &rte_eth_devices[port_id];
+		struct mlx5_priv *opriv = odev->data->dev_private;
 
-		if (port_id != dev->data->port_id &&
-		    port_priv->domain_id == priv->domain_id &&
-		    port_dev->data->dev_started)
+		if (opriv->representor && odev->data->dev_started)
 			representor_started = true;
 	}
 	if (representor_started) {
diff --git a/drivers/net/mlx5/windows/mlx5_os.c b/drivers/net/mlx5/windows/mlx5_os.c
index 8e3baa95b4..2dbcbb1acb 100644
--- a/drivers/net/mlx5/windows/mlx5_os.c
+++ b/drivers/net/mlx5/windows/mlx5_os.c
@@ -437,16 +437,14 @@ mlx5_dev_spawn(struct rte_device *dpdk_dev,
 	 * Look for sibling devices in order to reuse their switch domain
 	 * if any, otherwise allocate one.
 	 */
-	MLX5_ETH_FOREACH_DEV(port_id, dpdk_dev) {
-		const struct mlx5_priv *opriv =
-			rte_eth_devices[port_id].data->dev_private;
-
-		if (!opriv ||
-		    opriv->sh != priv->sh ||
-			opriv->domain_id ==
-			RTE_ETH_DEV_SWITCH_DOMAIN_ID_INVALID)
+	MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+		const struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
+
+		if (opriv->domain_id == RTE_ETH_DEV_SWITCH_DOMAIN_ID_INVALID)
 			continue;
 		priv->domain_id = opriv->domain_id;
+		DRV_LOG(DEBUG, "dev_port-%u inherit domain_id=%u",
+			priv->dev_port, priv->domain_id);
 		break;
 	}
 	if (priv->domain_id == RTE_ETH_DEV_SWITCH_DOMAIN_ID_INVALID) {
@@ -476,13 +474,9 @@ mlx5_dev_spawn(struct rte_device *dpdk_dev,
 	if (priv->representor) {
 		eth_dev->data->dev_flags |= RTE_ETH_DEV_REPRESENTOR;
 		eth_dev->data->representor_id = priv->representor_id;
-		MLX5_ETH_FOREACH_DEV(port_id, dpdk_dev) {
-			struct mlx5_priv *opriv =
-				rte_eth_devices[port_id].data->dev_private;
-			if (opriv &&
-			    opriv->master &&
-			    opriv->domain_id == priv->domain_id &&
-			    opriv->sh == priv->sh) {
+		MLX5_ETH_FOREACH_SIBLING(port_id, priv->sh->cdev) {
+			struct mlx5_priv *opriv = rte_eth_devices[port_id].data->dev_private;
+			if (opriv->master) {
 				eth_dev->data->backer_port_id = port_id;
 				break;
 			}
-- 
2.43.0

