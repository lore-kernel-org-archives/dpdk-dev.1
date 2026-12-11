Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECCA606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ith1oEk1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C7C3742D35;
	Fri, 11 Dec 2026 16:53:03 +0100 (CET)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011037.outbound.protection.outlook.com [52.101.57.37])
 by mails.dpdk.org (Postfix) with ESMTPS id DB35B427E2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:53:01 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=glesR+fs3daOY+2vXPVVjhzFMUPRQsx7kukOJMbrd7qNRUMm/HzYH2LnGkFaUaiW499WtEbxW+s1is/5ar9jjmOXJyiuyEeiY0IXMkB0Lh2nkRBoQrOW4VY6BnGIxP3V4loCuE5jaDbctPz5CcWb6ayscclpeDrjrOgS130FBSkS9WulZZvGMoRrceoj9zB+PQxTG1Hw6SZWTSG4vwd8cHHYgSvinFkrhE9tgdrww2wCXgBB/qT5wd7m5uWjxKqG9nUyPgxXCV/ZrLtR2l3nesgKeWO5ku9QA49ze03ODL/fqTLPEyRoAnep0nK5k7TjC6vjC7I8O4mPFHpXhQQrTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wttaS/ciSlk/lw+hSCBIIeeflExbGdFfqWLPCWdBMTY=;
 b=wrAYyrqigo82/S9kCQtliUD45qqbkiPKhaoXZKdo03snKItH30AXU6DRT+QIWHrG06KMBy0zojPWcPcsoIV/XlDQP2h3MrQxISH+3sV4O/za5cY8kkdHUxZPRe+cWJ6TBk8SPaVpYc1pHacJMay3QOW2hFH0BjYcAIRTZQ62RD9mB8h/gZatCjClUIhWNiRBxlzEFACT8GXqaxihVBCYDjX6uaidHjAMOVO7TZ496wob1RC1ExvhdHuNzFhXL/vENlfBzO6Hfv5JZ+77OWLsX8IzBMzuYm1Y8fmLY8Frlvv7bbS/jCTPSd+tcHGGA0EIt6eQrYfCkG4GlrxVw05/DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wttaS/ciSlk/lw+hSCBIIeeflExbGdFfqWLPCWdBMTY=;
 b=ith1oEk1WPWIXPcxhZ2JN0eMqVggYYGLxQx9YRTYqwqK8QKfhipaUKV/w7R3yjZ2+Qzgb2rlnL9Qi3lK7Sk94hXqZUp1jaGi2rXuwlXGXykZyQJvvGQ97W3LlFlX49E6w1OHHdWiA5DkIP5jbV61bTRg3P8qENGU0Mlfy8ZjWSCRG9ejIHY4Z8cKmtcc4kBOwr25uwTnw1cP0KoMYYLb2S0tPC58mn4ZIOARamOkM6+qPpo1+pe3T1W4Xv+aeP4D8af7RAvKMKOwMe3108PF0wqhBOmkS92Dhb15EvEHKiIi+eTMA9HbDFy0xdrmOrtxR397FYqgB6BMXkUZZxe3JQ==
Received: from BN8PR04CA0057.namprd04.prod.outlook.com (2603:10b6:408:d4::31)
 by SJ1PR12MB6291.namprd12.prod.outlook.com (2603:10b6:a03:456::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:52:43 +0000
Received: from IA0PEPF00000042.namprd04.prod.outlook.com
 (2603:10b6:408:d4:cafe::4b) by BN8PR04CA0057.outlook.office365.com
 (2603:10b6:408:d4::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:52:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 IA0PEPF00000042.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:15 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:12 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 05/13] common/mlx5: add check for auxiliary device
Date: Fri, 11 Dec 2026 16:51:33 +0100
Message-ID: <20261211155142.2761810-6-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000042:EE_|SJ1PR12MB6291:EE_
X-MS-Office365-Filtering-Correlation-Id: c9265fb3-c874-4505-5dab-08df579ecb01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|261102130727099003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: B7RNn/Ehn9mR1Q1WPtct47tHpu2tFmW5uv7VM+THZahalthDbg2I9PCpoLTjyS3KATeJDsHJ+ZyxGUUUvz+p4MijlXSNC8LF9g/Nvp3c2u8uL3IYwR8lEjTVsV5hczwCwXo08tX81ZnddaFQrY0wE5NSIeAU1YGqemSa+cfkuiIq5goDd+iwDvEhJl40OTbHnCCV+vH/sDGZj7ZkkZTMHc0y2UyXX8sFa0fI0buzFXR1MGkUfXfdjoXgxgnkuIT32B9YNGC7qyY+R02mTLYmzWbpgGamvJ3G1Uvl/Acb6mTvy38uide84jM++QF+/s1IZ6cKRco9uLDn8TRZDcxLbYZK9J46SLi4QVSY6A4AA9qIvRc9luHxL2xG7eJhjmJBnDkE4dRTIGpByq+mGUtLPALgdHAGKm5p5Wde+lHpg3ZdsgHSkI1z2es+918OCjEUu6I8PKwmcegAA3uiV8AZTiPFq6LOTX/jek0WzyThjlhYIj+bqjWMBb++DoNQbLAAG9pP039Fbj19VxXGeVWLItswp1PCz3O5nxudF8F64r+ehTBqCi+wh4TlBqMNMfJHB53ofRdXqApET4q00kfX4ut/AId5clQNEZ+dIY9u4+5iCii417C1mTcDxabcnXLv7fHufkhtY9XVZ6xlq6lZX3iMcecXPKTsTek1DKVnjAMMuW+GTVVldTk/41OOrGxIrj2MKulK/xHSEP3XFAEMYg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261102130727099003)(261102123227099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Yae5t8baYOSHjt1K8kLPKmw53vB5I+e5P6nUdGZgVCZLoHGxgjfiIXmHujgVV9HwDxB4QESymGu/+e6R9H9/a9gXhBnCTYE4qVXDoHK01qclr+FHZOW8oxiYYMleUqF+ldPpjbzp4yEiiSuu6CEne/Slq3ywKBJ+WB/f9zr75niUuHkjyICeUQR5iGP2Es7yH+ebahuxQPP+17LURuh98535NJ5J9OW7Lv5ulKV4hTQQ1R+hnaycFRrwSyyb71eWECONvjvgDKbok1rlm8alKhdxHi2Cx4N2OFQBTRpmV70CBP+qKC7QfxiUxIeuzLqUewI3icBFPuCmZY+4jhdNN2XUyXR+awiSkVW4zEgEFMFtPmhQtouHAwK7gT2/sxh21glpBfKqK3cINwHglFtQpyQpEexaH27Bu4+A3h0mmU1NCKzGJ8XMjxePBNUu4Uwb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:43.0441 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9265fb3-c874-4505-5dab-08df579ecb01
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000042.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6291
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

Add function for checking whether given rte_device is probed
through auxiliary bus.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/mlx5_common.c |  7 +++++++
 drivers/common/mlx5/mlx5_common.h | 13 +++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/common/mlx5/mlx5_common.c b/drivers/common/mlx5/mlx5_common.c
index f4b8904366..11a53c8b56 100644
--- a/drivers/common/mlx5/mlx5_common.c
+++ b/drivers/common/mlx5/mlx5_common.c
@@ -138,6 +138,13 @@ driver_get(uint32_t class)
 	return NULL;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(mlx5_dev_is_auxiliary)
+bool
+mlx5_dev_is_auxiliary(const struct rte_device *dev)
+{
+	return strcmp(dev->bus->name, "auxiliary") == 0;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(mlx5_kvargs_process)
 int
 mlx5_kvargs_process(struct mlx5_kvargs_ctrl *mkvlist, const char *const keys[],
diff --git a/drivers/common/mlx5/mlx5_common.h b/drivers/common/mlx5/mlx5_common.h
index 8b8f20e2f4..f579ca0904 100644
--- a/drivers/common/mlx5/mlx5_common.h
+++ b/drivers/common/mlx5/mlx5_common.h
@@ -596,6 +596,19 @@ __rte_internal
 bool
 mlx5_dev_is_pci(const struct rte_device *dev);
 
+/**
+ * Test device is an auxiliary bus device.
+ *
+ * @param dev
+ *   Pointer to EAL device.
+ *
+ * @return
+ *   True if device is an auxiliary bus device. False otherwise.
+ */
+__rte_internal
+bool
+mlx5_dev_is_auxiliary(const struct rte_device *dev);
+
 /**
  * Test PCI device is a VF device.
  *
-- 
2.43.0

