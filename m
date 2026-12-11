Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D04606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SPoYn8uh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 65EB6427B9;
	Fri, 11 Dec 2026 16:52:57 +0100 (CET)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012029.outbound.protection.outlook.com
 [40.107.200.29])
 by mails.dpdk.org (Postfix) with ESMTPS id 87CC8427B8
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:52:56 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A0snKI8Iv3NGnLBnADk6zEZnxP5E4xK68kYj9FNHcXgI6DzYGACQppmMslbf0F+JJeaSKmWNJCujkGNz82gBcflk6nizGrV7XuTnedNa8O4rLKvNHhpSmhVzXYFoyOnwonrrqZ1NWSVlVfFyIBcbCidiTjau+0F/qbciljGbSkVrfihgbtlvln7xmrBPbdxzlXZ8CeWEb5KEjvCsyszDlyftQiYmwG+wE4a33n2laWXwK2A7Pyt251sQZsYK48gHpaNnWHlvcNVQ2VBQgXf91bby96IKfw40jPyFlt7qJ5Alghfv0Gva+Sq0P0Brw26BRQdSDvpEdcjecs2JY4LlzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ou0Jj/ZRbAlrtmBtK6wqSJtVmGS3plcn51upcmCPrpM=;
 b=vG8IDJhNbR6lk3WI8fOsLxhClgbKcYMKjc2mpf6STF3IqkP25zMhOvJrzCsDluRz/wrelJcczW+mmjOq6RXAgEER3PCA2yWeXpKkad6ZOWLH5y5U4tJzGl6zVYX9jgRDgcA0CY8lxavrWDJiWAdo3CEkiLOVyzhLM29+e4NkrrZHwJZFA/2GH6goSoAga/XX3QW8nbw3oh7tRSs7qqvgeQ7jcEKHUY73wRRCM65J0da9prEVfyFvR3vZ2C82swLo17pSRjwvrT4QQcZduFrCFy6eexVrCW1X908Jt8th0Ou80BNV4C92VaJPdZZ5pDyalp5nsaVmWs4PgsTlZe3ISg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=gmail.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ou0Jj/ZRbAlrtmBtK6wqSJtVmGS3plcn51upcmCPrpM=;
 b=SPoYn8uhnxzDtuEXHoUYqlviPizitfmfdDYe8g/wWHB2A6FplbwnEsqjRj8nV83N3Og6T9m1++TBQxJvzGAATTWaga9qxTz2/C+xfHT2SLFJsDjelcqT6+TpxU3apjyU3XYQnYlF+46Gu8Wm6Si9kHWVzGZKGfHF8Qdo0EytxacWRsAr26B/B6CdmWkHIGq2FUjUSP8n/i0KwpTA+Aykm972XKHMAte/6R6kuBxj6NKoBgjcNxqUMJPXHepzXd+o8nXr73VBMGA3EKcRVkN30Fp3uV6KS0oSAUKuYLqFqPC2qFWSzB8grT5Qs+/X5DwtaGhQLWZLRPqM6D9XXMOoOQ==
Received: from BLAP220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::19)
 by PH8PR12MB6794.namprd12.prod.outlook.com (2603:10b6:510:1c5::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:52:50 +0000
Received: from IA0PEPF00000043.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::3c) by BLAP220CA0014.outlook.office365.com
 (2603:10b6:208:32c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 15:52:49 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:49 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:20 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:17 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>, Fan Zhang
 <fanzhang.oss@gmail.com>, Ashish Gupta <ashishg@marvell.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 07/13] common/mlx5: always use EAL device for probing
Date: Fri, 11 Dec 2026 16:51:35 +0100
Message-ID: <20261211155142.2761810-8-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000043:EE_|PH8PR12MB6794:EE_
X-MS-Office365-Filtering-Correlation-Id: 771d2c39-f30f-41f4-0da3-08df579ecef8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|261021123027099003|56012099006|261026121527099003|10067099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|4143699003|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info: BSi9ojc2Cv+X5ox+GG1nmU4Le5+Lwm1SjugdhkqTq6jfDaAR79M8I4LR/9FUVm1SMJSdkfR5OJQcY44aVWBEFxV0KMzPrkMwNymTD3bTTCANfkQZpMuRQfjOoAzP8KuNGiVIFOLbLtzJK8gPj5L2wnU2zuRALG+/bKN3N4INPTTZG28IuPqu1hIovAvXztz2+hQ6urhrQp5QBgRCVY8nmVWyz0dbegzmB/2mF/D5xbPzNG1Bi17K6Cdwn/PLHcvzVPi7SmG0NNRkDwxKpFPAKdo21TQJ3mA2uTSOxrsM+UHLr1VaHfaPT/roMRiruakW1XVMKrPfo6jSa+uUOLZjZXeSpGUhWhsUz5vtrLBQOMDxkOdbKZ/WCYg5azrZbuMVmAYJvoWV+4ZooTN4lZIjk5UYnl6GorP/qIgBTk9u1XV359EWcwlXoTRCh05D3dLDr2/Wh9qKcI7t53hqcls1pWv6QuYesg6ntFGajSyREfpf6FHPsedpdS58OMRlN1QzbOy2h4zSvtQSkqsvgGubbtIW/Y659JYD1obRVS2WDkcXUwVzXzU8WWDz7eUcgrqEihzdxAZDBnAqrPfvf1jTrg2H+Kr6DNghZKS5HiJaCfvBDSodtqBoI/Kcs3/VurmRf49AxeX39i40dh23NDAwnywkqcP9o6lG2OKQ3W1OwYyF07oGUGKIuCIMPvQaJ22RaT2s91F1+bPloEtn8KAtPw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(261021123027099003)(56012099006)(261026121527099003)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(4143699003)(11063799006)(6133799003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NEgcqxrmtWI+X/GkYFjr8LTSjEnx9M3z8OHc7SnSmMVt6C5Mz/d5y4vCQ7obwUq7KR2LqoKAPoM6zNiPkKkyul2s729QMNSUetewShBRViOOEKxEX8rxWL/6Uc5w770K5MMuevSSVPAekoH205MTqC/qVeRBL/iIOKNO5eNY7lk3s/Tjw7ce/EZoXvze+pRizfWsjxNryjR1dOu6dpAUlFyzAqJTQFj+2340tfuSD3AsTgWwtQIBFwfwPgYvDdc/U9LuJlFIUUSWf9Z2GZTJMu3FF5IZ99xmGIIHGBKobP8kotdKlZGB2q0MM8nJq/86nPfJsZqU+l+LONiKOTHCYZ2LT53vCd62uynv39pwnFXnbkN9L5eQLC3MVUXfQ2w3fHIJXBnwugSGJMQqLRadVpQhCkg500CKZyWJtpw2zFkS6OfyXx2GmZuaMyTNAupg
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:49.7006 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 771d2c39-f30f-41f4-0da3-08df579ecef8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000043.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6794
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

Previous patch added gathering a list of all associated devices
for each mlx5 common device.
This patch prepars the mlx5 driver probing to take requested rte_device,
instead of relying on mlx5 common device to rte_device correspondence.

As of this patch, all mlx5 drivers will support only probing
with the main device (IB device owner).
Future patches will allow networking driver to probe
using multiple rte_device's.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/mlx5_common.c     | 38 ++++++++++++++++++++++-----
 drivers/common/mlx5/mlx5_common.h     |  2 ++
 drivers/compress/mlx5/mlx5_compress.c |  1 +
 drivers/crypto/mlx5/mlx5_crypto.c     |  1 +
 drivers/net/mlx5/linux/mlx5_os.c      |  3 +++
 drivers/net/mlx5/mlx5.h               |  1 +
 drivers/net/mlx5/windows/mlx5_os.c    |  1 +
 drivers/regex/mlx5/mlx5_regex.c       |  1 +
 drivers/vdpa/mlx5/mlx5_vdpa.c         |  1 +
 9 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/common/mlx5/mlx5_common.c b/drivers/common/mlx5/mlx5_common.c
index 67566e01b2..57f484fcb7 100644
--- a/drivers/common/mlx5/mlx5_common.c
+++ b/drivers/common/mlx5/mlx5_common.c
@@ -470,13 +470,30 @@ mlx5_bus_match(const struct mlx5_class_driver *drv,
 	return true;
 }
 
+static bool
+mlx5_associated_device_contains(struct mlx5_common_device *cdev,
+			        const struct rte_device *rte_dev)
+{
+	struct mlx5_associated_device *assoc;
+
+	TAILQ_FOREACH(assoc, &cdev->associated_devices, next) {
+		if (assoc->is_rte_device && rte_dev == assoc->dev)
+			return true;
+
+		if (mlx5_dev_matches(rte_dev, assoc->info.bus_name, assoc->info.dev_name))
+			return true;
+	}
+
+	return false;
+}
+
 static struct mlx5_common_device *
 to_mlx5_device(const struct rte_device *rte_dev)
 {
 	struct mlx5_common_device *cdev;
 
 	TAILQ_FOREACH(cdev, &devices_list, next) {
-		if (rte_dev == cdev->dev)
+		if (mlx5_associated_device_contains(cdev, rte_dev))
 			return cdev;
 	}
 	return NULL;
@@ -981,7 +998,9 @@ drivers_remove(struct mlx5_common_device *cdev, uint32_t enabled_classes)
 }
 
 static int
-drivers_probe(struct mlx5_common_device *cdev, uint32_t user_classes,
+drivers_probe(struct mlx5_common_device *cdev,
+	      struct rte_device *dev,
+	      uint32_t user_classes,
 	      struct mlx5_kvargs_ctrl *mkvlist)
 {
 	struct mlx5_class_driver *driver;
@@ -992,16 +1011,21 @@ drivers_probe(struct mlx5_common_device *cdev, uint32_t user_classes,
 	TAILQ_FOREACH(driver, &drivers_list, next) {
 		if ((driver->drv_class & user_classes) == 0)
 			continue;
-		if (!mlx5_bus_match(driver, cdev->dev))
+		if (!mlx5_bus_match(driver, dev))
 			continue;
+		if (!driver->probe_associated && cdev->dev != dev) {
+			DRV_LOG(ERR, "Invalid device %s used to probe on common device %s",
+				dev->name, cdev->dev->name);
+			ret = -EINVAL;
+			goto probe_err;
+		}
 		already_loaded = cdev->classes_loaded & driver->drv_class;
 		if (already_loaded && driver->probe_again == 0) {
-			DRV_LOG(ERR, "Device %s is already probed",
-				cdev->dev->name);
+			DRV_LOG(ERR, "Device %s is already probed", dev->name);
 			ret = -EEXIST;
 			goto probe_err;
 		}
-		ret = driver->probe(cdev, mkvlist);
+		ret = driver->probe(cdev, dev, mkvlist);
 		if (ret < 0) {
 			DRV_LOG(ERR, "Failed to load driver %s",
 				driver->name);
@@ -1091,7 +1115,7 @@ mlx5_common_dev_probe(struct rte_device *eal_dev)
 		DRV_LOG(ERR, "Unsupported mlx5 classes combination.");
 		goto class_err;
 	}
-	ret = drivers_probe(cdev, classes, mkvlist_p);
+	ret = drivers_probe(cdev, eal_dev, classes, mkvlist_p);
 	if (ret)
 		goto class_err;
 	/*
diff --git a/drivers/common/mlx5/mlx5_common.h b/drivers/common/mlx5/mlx5_common.h
index 8f8ab01700..0d940b1fdf 100644
--- a/drivers/common/mlx5/mlx5_common.h
+++ b/drivers/common/mlx5/mlx5_common.h
@@ -565,6 +565,7 @@ mlx5_imported_pd_and_ctx(struct mlx5_common_device *cdev)
  * Initialization function for the driver called during device probing.
  */
 typedef int (mlx5_class_driver_probe_t)(struct mlx5_common_device *cdev,
+					struct rte_device *dev,
 					struct mlx5_kvargs_ctrl *mkvlist);
 
 /**
@@ -584,6 +585,7 @@ struct mlx5_class_driver {
 	const struct rte_pci_id *id_table;    /**< ID table, NULL terminated. */
 	uint32_t probe_again:1;
 	/**< Device already probed can be probed again to check new device. */
+	uint32_t probe_associated:1; /**< Supports probing using associated devices. */
 	uint32_t intr_lsc:1; /**< Supports link state interrupt. */
 	uint32_t intr_rmv:1; /**< Supports device remove interrupt. */
 };
diff --git a/drivers/compress/mlx5/mlx5_compress.c b/drivers/compress/mlx5/mlx5_compress.c
index 1361dab630..ab503d74e3 100644
--- a/drivers/compress/mlx5/mlx5_compress.c
+++ b/drivers/compress/mlx5/mlx5_compress.c
@@ -820,6 +820,7 @@ mlx5_compress_fill_caps(struct mlx5_compress_priv *priv,
 
 static int
 mlx5_compress_dev_probe(struct mlx5_common_device *cdev,
+			struct rte_device *dev __rte_unused,
 			struct mlx5_kvargs_ctrl *mkvlist)
 {
 	struct rte_compressdev *compressdev;
diff --git a/drivers/crypto/mlx5/mlx5_crypto.c b/drivers/crypto/mlx5/mlx5_crypto.c
index 821dd54b31..aba56b300d 100644
--- a/drivers/crypto/mlx5/mlx5_crypto.c
+++ b/drivers/crypto/mlx5/mlx5_crypto.c
@@ -344,6 +344,7 @@ mlx5_crypto_parse_devargs(struct mlx5_kvargs_ctrl *mkvlist,
 
 static int
 mlx5_crypto_dev_probe(struct mlx5_common_device *cdev,
+		      struct rte_device *dev __rte_unused,
 		      struct mlx5_kvargs_ctrl *mkvlist)
 {
 	struct rte_cryptodev *crypto_dev;
diff --git a/drivers/net/mlx5/linux/mlx5_os.c b/drivers/net/mlx5/linux/mlx5_os.c
index 65c21c0a6a..ef150006ce 100644
--- a/drivers/net/mlx5/linux/mlx5_os.c
+++ b/drivers/net/mlx5/linux/mlx5_os.c
@@ -3170,6 +3170,8 @@ mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
  *
  * @param[in] cdev
  *   Pointer to the common mlx5 device.
+ * @param[in] dev
+ *   Pointer to the probed EAL device.
  * @param[in, out] mkvlist
  *   Pointer to mlx5 kvargs control, can be NULL if there is no devargs.
  *
@@ -3178,6 +3180,7 @@ mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
  */
 int
 mlx5_os_net_probe(struct mlx5_common_device *cdev,
+		  struct rte_device *dev __rte_unused,
 		  struct mlx5_kvargs_ctrl *mkvlist)
 {
 	int ret;
diff --git a/drivers/net/mlx5/mlx5.h b/drivers/net/mlx5/mlx5.h
index 0356d963d1..091e120bdf 100644
--- a/drivers/net/mlx5/mlx5.h
+++ b/drivers/net/mlx5/mlx5.h
@@ -2643,6 +2643,7 @@ struct rte_pci_driver;
 int mlx5_os_capabilities_prepare(struct mlx5_dev_ctx_shared *sh);
 void mlx5_os_free_shared_dr(struct mlx5_priv *priv);
 int mlx5_os_net_probe(struct mlx5_common_device *cdev,
+		      struct rte_device *dev,
 		      struct mlx5_kvargs_ctrl *mkvlist);
 void mlx5_os_dev_shared_handler_install(struct mlx5_dev_ctx_shared *sh);
 void mlx5_os_dev_shared_handler_uninstall(struct mlx5_dev_ctx_shared *sh);
diff --git a/drivers/net/mlx5/windows/mlx5_os.c b/drivers/net/mlx5/windows/mlx5_os.c
index cc60f07e17..8e3baa95b4 100644
--- a/drivers/net/mlx5/windows/mlx5_os.c
+++ b/drivers/net/mlx5/windows/mlx5_os.c
@@ -900,6 +900,7 @@ mlx5_os_get_allmulti(struct rte_eth_dev *dev)
  */
 int
 mlx5_os_net_probe(struct mlx5_common_device *cdev,
+		  struct rte_device *dev __rte_unused,
 		  struct mlx5_kvargs_ctrl *mkvlist)
 {
 	struct rte_pci_device *pci_dev = RTE_BUS_DEVICE(cdev->dev, *pci_dev);
diff --git a/drivers/regex/mlx5/mlx5_regex.c b/drivers/regex/mlx5/mlx5_regex.c
index 042f585abd..b5f4bfa875 100644
--- a/drivers/regex/mlx5/mlx5_regex.c
+++ b/drivers/regex/mlx5/mlx5_regex.c
@@ -68,6 +68,7 @@ mlx5_regex_get_name(char *name, struct rte_device *dev)
 
 static int
 mlx5_regex_dev_probe(struct mlx5_common_device *cdev,
+		     struct rte_device *dev __rte_unused,
 		     struct mlx5_kvargs_ctrl *mkvlist __rte_unused)
 {
 	struct mlx5_regex_priv *priv = NULL;
diff --git a/drivers/vdpa/mlx5/mlx5_vdpa.c b/drivers/vdpa/mlx5/mlx5_vdpa.c
index 1bb5de51b6..a087b232b6 100644
--- a/drivers/vdpa/mlx5/mlx5_vdpa.c
+++ b/drivers/vdpa/mlx5/mlx5_vdpa.c
@@ -813,6 +813,7 @@ mlx5_vdpa_create_dev_resources(struct mlx5_vdpa_priv *priv)
 
 static int
 mlx5_vdpa_dev_probe(struct mlx5_common_device *cdev,
+		    struct rte_device *dev __rte_unused,
 		    struct mlx5_kvargs_ctrl *mkvlist)
 {
 	struct mlx5_vdpa_priv *priv = NULL;
-- 
2.43.0

