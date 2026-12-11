Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A077F606A330
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pC8WC5/w
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C3E48427E8;
	Fri, 11 Dec 2026 14:51:55 +0100 (CET)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010003.outbound.protection.outlook.com [52.101.85.3])
 by mails.dpdk.org (Postfix) with ESMTPS id A59F5427BE
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:51:53 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TB6Xkc3IwdXOGcHe7INl78aDGJqNlRUtNCi7E1HAG8tAwnQA0yESEb/J+C1AC8ZZj8tP13QZOo1/8YCqi/QiyONaFvUAXp+LOLKF7CsKR1FJzpp5xrRRU6Y21/S+sEJyWfq4ySgsTWiCfJ85+CmGfOZf8Ym2gBXmxRylixErap5m42oLIpsrShYNsaSCC1qFhv+oYnyqTw7LKFsj6qbzL+14QN45Cc76P/LkFelAOOs5V5WYqfgEBj7xbBRzOXdU1NCWRo0OwYNPebOxo4nHRIlkSq4IvNWDaWKXHS4phQS5cybE/BCqZP4Qfqv50jN5r3+8HhOZPOiN2CDF+HDhdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EA5uUVhrnuvF6dt2NPS5+PyekOTU2mMjTrgB3GcBuK0=;
 b=Tj7fMeQSQ4DaBNI/Acqecw7loQRyvAPG6yvl0vJ6be1i+Z2L9nkTB13OIkxJIo+3SBCkM2ao9DLaZSgLRh5QdENut7mUESZ3y7yj7xXZpKbmfUBzPwK6yDtXa7xM86ky9tJA3sOp/jekieHAYHTRkHh44QZSaDBK0tSJbprl89p5zQFhmR6j7Y4EgwpoU3cCmq5Ty02+4VI6nli7udGVd9NX6CuXnG9Il+Tqvnl3Yrx5kuzYhSEsesccD8v4yHJlvA9BLDF22qE3eRFSSdBHratR1uxUm7THJeZgtgljcRaQlXYrxuoHPKn9xWNb10mogmriJzY9fXpGgL5lzEHSNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=monjalon.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EA5uUVhrnuvF6dt2NPS5+PyekOTU2mMjTrgB3GcBuK0=;
 b=pC8WC5/w1b1WbhpvJHY1TSCi3ZgY4g3FsAgTH5f2MXthcKCGm5FLCEx4yoNQMF3LP3TIkv3GXmbo2CEIdP7/vmQ7RttnDngze0vBuS7xz6LLGR7SCGoxojh37IuZdlsbx9jRgporm7fJixkzoqXWwp3/hrtgyBDq048O3+48KNmbL5ExX15k/XNr+2RgAcawjlXWU3uP4h72x8ms1VCTdYVigOHZ2OWoigickd1M6d8iHeXvZFqOYXAHINatBYKPm1Kd/pCRK9p7SkWCHAQIHAwHO40D8IWb1RLFDHaASy8m4GtwqMknZfW6oxqQ5znlrnz2yvV+xNW9MV8DHCNS2A==
Received: from BL6PEPF0006F236.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc02::706) by PH7PR12MB5782.namprd12.prod.outlook.com
 (2603:10b6:510:1d1::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:51:43 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::1ab) by BL6PEPF0006F236.outlook.office365.com
 (2603:10b6:20f:fc02::706) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:51:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 IA0PEPF00000041.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 05:51:23 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:21 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Thomas Monjalon <thomas@monjalon.net>
CC: <dev@dpdk.org>
Subject: [RFC 4/8] eal: allow device class to designate device
Date: Fri, 11 Dec 2026 14:50:52 +0100
Message-ID: <20261211135056.2698688-5-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|PH7PR12MB5782:EE_
X-MS-Office365-Filtering-Correlation-Id: eba388e8-884f-4191-5d55-08df578de3c1
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: IpaCaskGCKRIouz4czDvpXlLANdNGvrMPqfDV+Sqe+OCwtqvjbVJz1k+OPmz82GjToQvDgse5KXGllSVjSTbiyWerwwkinwnAD0wNbZwbCmdt8Qz/HAlROU70ORyfZ4xJFnbu4kYesHzwriTNcWZ2hkMpdQ2O5Vz5F/icf+W3AUdwv9Tk04vXvaqCs6yKRiWp3M5uqa1+wy5oTrZUSIaNLtyzC9mXXxacWU8NRU1LEMsIj5RKN+rUuBalSdJiBfHy9bptVuqfJMhLdTvICodFemqf5Vvu9PogypHJPCbIoAtrVkm8exdh3x5o85RtM6dPabzPgllxoJewACD4lPdsq+y4RWI/5NjxW0ju3dp+DJR8E37e7WDMvCpIroFfTpwvRlANEMlWMLpoY9eqj0fC/YYyOiUP/ZWNPOIetUpD7HkbYQAyD5ArZLdyG1rGd6aXpUmx8+5L7zRl3WGnYnFemfq2n7Vh9UyXRo7dH7iILUpDl5tSlTk1FDE3I/4+9qdzSMYs1ETJ7xEDhXBsVaJa0Z+9fsAr1tSxjtDmAvauppyMKqlanYMJLJcYELJRIrZB6b3wPHcsxOR9BDqtI9fvP1fLKtvFiSgiS8z8E03lQjYSAVEci5Qu6DdA1LJENd75pWXaLIqAHeiBC1skXirgq5BF+3PGV3hDtkjisIqociwQjQD0rGej8GBZwogNdP31nDKRVnb64ELPT8hULWatg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PYbcLW4MXfLBasBJlpsTurPnIAOaPiAIm3Y4PLTS6CseE8YjCQA605VdVpkoc3ZTTSExcuI6uIjdNhQ7HKnZ335W6alHcoQ9YrJ9wPi+yuEQN0hfYGMCK9Gq8egQ/BhEyYoO/d0b0n6eNhNBfAYvg0mNrZjadTGcyhwXfAyYOYYKQ2th7ftzRPmGK88FDMVB4yUh/Y3fdfGlFyjc1SM1vX6xgAZLbMI85JSh4oK7VSDc+d0E59isNIK+4Nz1zZeLgO+AIaETir8pdcYHLsY7wllCukvc75glxESwqQH3NtfOGpHOSFztiw7zJk8nAkhri8RAysJdMh/KQtn9Gx+Y0ijD8m2bkilCtMhRKbFm72wHZnYLKQXsP5GaCP7OYXtMxHRVIJdhfGu+aYN9Ptf+VKPJa0wV+YH5Ldc+pNA5/SQ+MeyabStTAuB8qXAbdkEW
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:43.1231 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eba388e8-884f-4191-5d55-08df578de3c1
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5782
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

With the multi-layer syntax, a device string without bus layer
designates no device, so it cannot be used to probe a device.

Add an optional callback to device classes, called by
rte_devargs_parse() with the class layer.
Without bus layer, the class may set the bus and the name
of the device, based on the class arguments.

The new member is at the end of struct rte_class.
Classes are defined only by DPDK libraries,
so the size change is ignored in the ABI check.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 devtools/libabigail.abignore        |  7 +++++++
 doc/guides/prog_guide/devargs.rst   |  4 ++++
 lib/eal/common/eal_common_devargs.c |  8 ++++++++
 lib/eal/include/rte_class.h         | 16 ++++++++++++++++
 lib/eal/include/rte_devargs.h       |  4 ++++
 5 files changed, 39 insertions(+)

diff --git a/devtools/libabigail.abignore b/devtools/libabigail.abignore
index 21b8cd6113..38f2c1c4d0 100644
--- a/devtools/libabigail.abignore
+++ b/devtools/libabigail.abignore
@@ -33,3 +33,10 @@
 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 ; Temporary exceptions till next major ABI version ;
 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
+
+; Ignore new member at the end of rte_class,
+; because device classes are defined only by DPDK libraries
+[suppress_type]
+        name = rte_class
+        type_kind = struct
+        has_data_member_inserted_at = end
diff --git a/doc/guides/prog_guide/devargs.rst b/doc/guides/prog_guide/devargs.rst
index c8a7224aa0..7f91188284 100644
--- a/doc/guides/prog_guide/devargs.rst
+++ b/doc/guides/prog_guide/devargs.rst
@@ -82,6 +82,10 @@ The above example will pass ``representor=[0-3]`` devarg
 only to device corresponding to PCI address ``0000:02:00.0``,
 and only if it is managed by ``ice`` driver.
 
+Without ``bus`` layer, a device class may designate the device
+from the arguments of the ``class`` layer.
+The supported arguments are documented by each device class.
+
 
 Simplified syntax
 ~~~~~~~~~~~~~~~~~
diff --git a/lib/eal/common/eal_common_devargs.c b/lib/eal/common/eal_common_devargs.c
index c523429d67..790761aa96 100644
--- a/lib/eal/common/eal_common_devargs.c
+++ b/lib/eal/common/eal_common_devargs.c
@@ -189,6 +189,7 @@ rte_devargs_parse(struct rte_devargs *da, const char *dev)
 	const char *devname;
 	const size_t maxlen = sizeof(da->name);
 	size_t i;
+	int ret;
 
 	if (da == NULL)
 		return -EINVAL;
@@ -196,6 +197,13 @@ rte_devargs_parse(struct rte_devargs *da, const char *dev)
 
 	/* First parse according global device syntax. */
 	if (rte_devargs_layers_parse(da, dev) == 0) {
+		if (da->cls != NULL && da->cls->devargs_parse != NULL) {
+			ret = da->cls->devargs_parse(da);
+			if (ret != 0) {
+				rte_devargs_reset(da);
+				return ret;
+			}
+		}
 		if (da->bus != NULL || da->cls != NULL)
 			return 0;
 		rte_devargs_reset(da);
diff --git a/lib/eal/include/rte_class.h b/lib/eal/include/rte_class.h
index 7631e36e82..e2a00cd1fd 100644
--- a/lib/eal/include/rte_class.h
+++ b/lib/eal/include/rte_class.h
@@ -27,6 +27,21 @@ extern "C" {
 /** Double linked list of classes */
 RTE_TAILQ_HEAD(rte_class_list, rte_class);
 
+/**
+ * Parse the class layer of device arguments.
+ *
+ * Called by rte_devargs_parse() for a device string with a class layer.
+ * If the device string has no bus layer, the class may designate
+ * the device by setting the bus and the device name.
+ *
+ * @param da
+ *   Device arguments, with the class layer in cls_str.
+ *
+ * @return
+ *   0 on success, negative errno value otherwise.
+ */
+typedef int (*rte_class_devargs_parse_t)(struct rte_devargs *da);
+
 /**
  * A structure describing a generic device class.
  */
@@ -34,6 +49,7 @@ struct rte_class {
 	RTE_TAILQ_ENTRY(rte_class) next; /**< Next device class in linked list */
 	const char *name; /**< Name of the class */
 	rte_dev_iterate_t dev_iterate; /**< Device iterator. */
+	rte_class_devargs_parse_t devargs_parse; /**< Parse class devargs, optional. */
 };
 
 /**
diff --git a/lib/eal/include/rte_devargs.h b/lib/eal/include/rte_devargs.h
index ed5a4675d9..fd4f1f221f 100644
--- a/lib/eal/include/rte_devargs.h
+++ b/lib/eal/include/rte_devargs.h
@@ -111,6 +111,10 @@ struct rte_devargs {
  *     05.00.0,arg=val
  *     vdev:net_ring0
  *
+ * With the multi-layer syntax, the class layer is given to the class
+ * (see rte_class_devargs_parse_t). Without bus layer,
+ * the class may designate the device from the class arguments.
+ *
  * @param da
  *   The devargs structure holding the device information.
  *
-- 
2.43.0

