Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE74606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gvgJ3cWb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7B1CB42D80;
	Fri, 11 Dec 2026 16:53:13 +0100 (CET)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010067.outbound.protection.outlook.com [52.101.46.67])
 by mails.dpdk.org (Postfix) with ESMTPS id 2CB36427A8
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:53:12 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y8D4Y1X1/3ES7FremJ9a0IgJjnhc8s1hibLeihlZ480xTZCw/OC/EsFzDocg5FuptXcqBToLu0L/lKfvAoQoM5LUtjV7kkGHk6L9SAK6dVME2v/d4vK/XF7mTx/1nhLXcz4y8yT4FVTAuDCn6RQDr4HIPBnhKybL596YzVVZm4ixa4pZSjNLcXkBHIv9EjmIfWsMV7V2dUPN+3yCzERnSeikyituGhDl3TipuuefHTZNQIG6D6HoLiAAQwqs78JF7DxevLx/G/pF716K/DIr44cL5xXfriZiNsRLotr2XlIBqk+KxXp3v893sx20+xtKHflh4ehrtKxdx1Zu1xvT3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uLldsg+Wuu6v4OTrpl2QJVgEBaUdY4JQWt9l6p7zdrE=;
 b=gbK9hAUbNaxOoRYRGWfucWXLHeR16ZBzsrdUqPlNo3g2/hwPZr5RYwFuj5n+dMkFlTFvHBkUu7Wn9YVMZXW00d8tZYj1L5lDDSgcgqBkPCTOKUiqCxZRJ9NOZxr0444WI0i+7SXU2zHhfO7SfZgr3MQdpyKAyyeMBEU4Ymuyo1R7NMAMzwA3jgp+OHGZ2QN7qH+7Ba9o/QsofRZddXSZibH2hTkOr6rwoCFf0bw0byZwgdAG7YB7yZt+uD4y5u47cJck0E6cMe9PAHFTpLwdC7Nr6qlZznkocwlIb7/j/6RuLkJ440o2v1R7d2tcBgQh7BLmmgq2XcGUro9vN7puTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uLldsg+Wuu6v4OTrpl2QJVgEBaUdY4JQWt9l6p7zdrE=;
 b=gvgJ3cWb7Z9a9Pc181zfxhGMncJb0r4RNygoyJIfe7kBam3SWJJYuwG/LZuFMEyqyAew1Hskr7md/RpLzb6tGfc0/uFB2T0U2Lhw4jTEP7bqy0HWD8VbR+vSbVF82AdTuXY6NykN4EnJOsLLzhpqJqY+//hyKBViACRt+OF44IUD34c2JH1YbbESNSKUItiY8rEnBPFIIqQaVJ0AcgDt9YYkRJM9Mw7HzrcASI4Ddpnx3ap/DK53vWudqHI1ZbxIkJ9ezkk3fsjFaNTJeDCKwMoa+bULI16D4rrQtFv2mRvZ288ZYt48ttKfwZCejYNwcRIiJ6bLZ2QoXBvNnaJU7w==
Received: from BLAP220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::16)
 by IA1PR12MB8223.namprd12.prod.outlook.com (2603:10b6:208:3f3::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:53:03 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::5) by BLAP220CA0011.outlook.office365.com
 (2603:10b6:208:32c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:53:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:53:02 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:28 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:25 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 10/13] common/mlx5: add check for managed device
Date: Fri, 11 Dec 2026 16:51:38 +0100
Message-ID: <20261211155142.2761810-11-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|IA1PR12MB8223:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b5f77c9-3ee2-4d8a-b8eb-08df579ed6c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|4143699003|261021123027099003|261021121427099003|11063799006|261009223027099003|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: tuVhTx/v5y6G5+TtSMN3j0Fh6cL5IKqYos5mq0RO2XKYdVaYWES5Qzy7WrozEmLZwOSuvcHPAOfDrrgi9oOUowjv+3CWeWrMxEezjHZ5QUwgZbhgWhAN3X5GQqqrNzueZK+8mTo8bmRa+/28/GaTT/XrgC6fBugQwDAqD64let5LRBDptQjyxQw8InRPSU8/lgiySobUXKDVgMp9SXdI10fDwjDPm5pEo2ww4mR+kglevU5TPjOdp/7ZTDqvcABzMhHZFEL1jBrDgolA8YVBjOEhep6DOFfM0K6z0s5PnknbNnyATQSdRbQ9q7gYaXskOWDgh3LwgvaTRBt1AyOfmFrVpAyus4myPIJkc14yGg6y+6uXr5vBqF7+Yl7yGoBBruROkxm7WJbl5e3BDMySMk3hGfowzEbg5st//AU9Je7kbMDeKZqNC9EXVgt1gcfpDVBaJFDisyCaiOrbodLwgMpX8xL32XeHAsHsI/ORZFm6eiilTQSD4kBdJ9CNH2JCROTLVCQyGa81Ry6qtXe+n3sXboOlkxSKrUtqzTsz/I5K3TPYQmXlWvzR7/CA0AEezYZ+GGOQwBvQIDOpvO8TksgYbLrEwLZTv65usX/ZLVS0uQfUstkF9Vb/Xqjsh3/fhFFKw8mMqHQV1tHb5JCaNXc5nFDQ2xxUFhs4bcrqI55amlvz0H1wvSdiy9qSMOLM0ugiPdUUiHeD8256Sg2WHw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(4143699003)(261021123027099003)(261021121427099003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7Jif4XMtXU9Dn+5HOxWCjJiaJWLSVkEIkGg8czv94QXaOGEDw3/V8UKMbAlM8qkO91sllitQrX+KpRuP078iok0JNklG8UHVkVDpjC0KYaQZ/TucUvNtzQgZKw52cvXIRDHW+yr5lnrFNMZN++XU6AWiey0PJHO1FuNJOsvBVUCynAeaGlE0h/zZCSMtUIt7Wivy/eergLNpPp3DWPOMw/ZcWBO4zS4tZFHoXJOajIhJFqu34yibbKEQt9Ph7SKQyE84L6oeI8XldWrqek7Js/8N0f1cJ1mgKAsiuAGbrva0A0Ch7btjohvOLCRDtM7caR0lEaPAEeYB8MSgFMCi4490Zc7ZJ30mAi5gq9xvh8yHV75YEK1McOnloDFssd+GA5jqVDPkgYInM4aAmDumuD78nv2RxQiXQxmyYc3HgM8gVdqybKAvB8w/LyTJo7Nj
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:53:02.7753 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b5f77c9-3ee2-4d8a-b8eb-08df579ed6c6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8223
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

Add a common function for checking whether given
device is managed by any mlx5 driver.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/mlx5_common.c | 11 +++++++++++
 drivers/common/mlx5/mlx5_common.h | 14 ++++++++++++++
 drivers/net/mlx5/mlx5.c           |  8 +-------
 3 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/common/mlx5/mlx5_common.c b/drivers/common/mlx5/mlx5_common.c
index 57f484fcb7..46da81ebd8 100644
--- a/drivers/common/mlx5/mlx5_common.c
+++ b/drivers/common/mlx5/mlx5_common.c
@@ -1516,6 +1516,17 @@ mlx5_devx_uar_prepare(struct mlx5_common_device *cdev, struct mlx5_uar *uar)
 	return 0;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(mlx5_dev_is_managed)
+bool
+mlx5_dev_is_managed(const struct rte_device *dev)
+{
+	if (dev == NULL || dev->driver == NULL || dev->driver->name == NULL)
+		return false;
+
+	return strcmp(dev->driver->name, MLX5_PCI_DRIVER_NAME) == 0 ||
+	       strcmp(dev->driver->name, MLX5_AUXILIARY_DRIVER_NAME) == 0;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(mlx5_dev_matches)
 bool
 mlx5_dev_matches(const struct rte_device *dev,
diff --git a/drivers/common/mlx5/mlx5_common.h b/drivers/common/mlx5/mlx5_common.h
index 0d940b1fdf..548f0c887b 100644
--- a/drivers/common/mlx5/mlx5_common.h
+++ b/drivers/common/mlx5/mlx5_common.h
@@ -601,6 +601,20 @@ __rte_internal
 void
 mlx5_class_driver_register(struct mlx5_class_driver *driver);
 
+/**
+ * Check if given EAL device is managed by any mlx5 driver.
+ *
+ * @param dev
+ *   Pointer to device.
+ *
+ * @return
+ *   - True if device is managed by mlx5 driver.
+ *   - False otherwise.
+ */
+__rte_internal
+bool
+mlx5_dev_is_managed(const struct rte_device *dev);
+
 /**
  * Test device is a PCI bus device.
  *
diff --git a/drivers/net/mlx5/mlx5.c b/drivers/net/mlx5/mlx5.c
index 915ad5816f..7df970b754 100644
--- a/drivers/net/mlx5/mlx5.c
+++ b/drivers/net/mlx5/mlx5.c
@@ -3492,13 +3492,7 @@ mlx5_eth_find_next(uint16_t port_id, struct rte_device *odev)
 
 		if (dev->state != RTE_ETH_DEV_UNUSED &&
 		    dev->device &&
-		    (dev->device == odev ||
-		     (dev->device->driver &&
-		     dev->device->driver->name &&
-		     ((strcmp(dev->device->driver->name,
-			      MLX5_PCI_DRIVER_NAME) == 0) ||
-		      (strcmp(dev->device->driver->name,
-			      MLX5_AUXILIARY_DRIVER_NAME) == 0)))))
+		    (dev->device == odev || mlx5_dev_is_managed(dev->device)))
 			break;
 		port_id++;
 	}
-- 
2.43.0

