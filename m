Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC48606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PpmAJxTW
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2D6F042798;
	Fri, 11 Dec 2026 14:51:45 +0100 (CET)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013030.outbound.protection.outlook.com
 [40.107.201.30])
 by mails.dpdk.org (Postfix) with ESMTPS id 5F8BD42798;
 Fri, 11 Dec 2026 14:51:44 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AnK8KBYMoIPMp+U5usvQ+rfY0nPef5Qy5vTop0aFA+5r/zt6ndnmxYoWkt+8pJiFE/GlI37J+sUs7Y7WXmjN0izG9EWizxGaqS49+QT0jQiCugE5Y2/Sgwj7ASQ/cFnBapU2wAi+EOaF3X5vB6Jv5mnjXfVdvxUcWjyZP7cVvm9LFnxFOzGqRD+blMpMTFLNpdJwFAk9hVl1kB048x4UQ8yd3MJFHrMaZrGCTIdkj5Fe07n3uppO/ichnQH5Z12dxAaF7GOHq3EydwV5Z+Aw90JWdIj9gzMPb45SFpo2GRyHTbYKS0ctO4ivPYLu2vn14ax9r/UscsoP/lG+vZ+lgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SztKPlVzJBZz4JgkGwdUDTGKTTJijp3Wv4TxnYTW4Vw=;
 b=KdyqJhXOpv/zGWA7V3d6Hrh864xV9fNEdcL4lEWiW8NeveCmExjS1yOaIAqYukrVU53cUr1i7KMAJR1LsVCwmVxWfpMR1R7Qa93Aa+SgVTPtKbNCTMM/eehEJdehN78JrgMOVl9ufrjWipPwJ16CXdXxxRBJ+Vvdu9i2XUvmNRGMYWga2i1gYkizl0bWszAtxW2a1M+OQTJ/ifZ38v85M71OgfAn9gN1Y5yXbhTZkig4uCDAcJqvFd39bNJmWocQEtQuXghKG5PQH3XtqJK2UPMk785Gqyl3kDPyPW8P1OdZz3bZmMFioQX/YGCh0CaNuK2mDx230lu7IpeBgOhGnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SztKPlVzJBZz4JgkGwdUDTGKTTJijp3Wv4TxnYTW4Vw=;
 b=PpmAJxTWaSqSiuzC3qBAWngGaDcNyTCVtQDGIk8cQm4DUF3G70HSFpnW3dqZgpS3zNFT13A1rdq1hzT27+5IdrwWMYDI73qED7Ksr7VHY+wlT5U8RUffAi3HQRl+OdBZBNjxjeiomTZt73auctSBsPuoLJflJE2mxZayRoz8y17iVmAjU/1cA3q8PAClCFqfOXuau7vIKysi9NnGp+zeQgKNsnpzAFvfeS1+g1Lj38BZi2DgEqsCgRCnA++ahs0wOmCpYh829qmnwRBNTlJv1zYZeYanS67CrhqMcp+gDXvZJ+hBS8xqd9RL3HWbpYW9aXb1f8J34bBukHVPm8+XtQ==
Received: from BL6PEPF0006F234.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc02::70e) by SA1PR12MB6947.namprd12.prod.outlook.com
 (2603:10b6:806:24e::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:51:38 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::1ab) by BL6PEPF0006F234.outlook.office365.com
 (2603:10b6:20f:fc02::70e) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:51:38 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:37 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 05:51:18 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:15 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>, Xueming Li
 <xuemingl@nvidia.com>
CC: <dev@dpdk.org>, <stable@dpdk.org>
Subject: [RFC 1/8] net/mlx5: fix error code on devargs parsing failure
Date: Fri, 11 Dec 2026 14:50:49 +0100
Message-ID: <20261211135056.2698688-2-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|SA1PR12MB6947:EE_
X-MS-Office365-Filtering-Correlation-Id: ee28cad5-150a-4035-416e-08df578de083
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|36860700016|1800799024|11063799006|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: d+lfOMM01gXXn9o05QVybLxf6gOWs5SG146uXfwKchbkVSSgYOWRwYo50bWXfUOJzLH5o1c6nghfcoHmjjuG3arQTtADluQhqo2We6Ld7vZowLRR2hnS5m8xHvN/1tZ2RWKD1aqFYHP8uULynjblurEDrwFHh2M/DStuGP6zU51CdUpd1p2dqobd1qAgqc3F1CWIMtPsWPJIZHhw4PbtBSIeZ7ldngRssTayedmis2tBB5hSis/5pT3CHb2yCF29oHyx/PWrViZIiyO0VMpt7gOuBbuPl7XDk1jRuI2vdDFi9L5TTYO+QD35ovZUCWRsy6fq/jZBz1td/PK0b333z44wULrGsgKNV2O5B/VjZax+WEf6VAPxNIFmX/xqSbF5by1nv3RXLtzxXsCWB2WnsO2qeaRQAED07d8nZlfch5zNsvQeMLm4zjZPe7SIm666Br+rjMuAHVtlPMg1H0Zq6KyrJrLMeVMSLapAjWWQZnB66APrL9Y3ydZgRf3iIBSjz/wyvchUxklG3Exdbc4TgIJEI0kJVYOpeRugkpcHzQWZzHt+bVbk4RxU6Avuu3wLMdAfCCvcjKVJ9g4l5XnBXqGmrtL+rAsXPNltug9iCdUYH0AsGiQm5yED9SPIRsvvkaX2+Qpme1ohtpYUHQzarm/Jd6QRgvGCK9tCmAtUPdTbaCeR9b8gfA2sfKozSuAxTaCfZ/XUs+e2hpRhqgPMNg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(36860700016)(1800799024)(11063799006)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BPFRvBtAGDvsGpziYT5D7fQDrQ+3uOarwN1d7GFZsxdyLCmUlfJ2ZaSBnCy8+6yn47QjFUp29xbDyFjOsPjUZ6otX1LcRt7012WieqU0rhTlwFyAlRrVel0YXd0Lv0mEV6AT6M/8xBefrrrtmF+ALkuU6H6j4QSsvZ8Ai6QR03NHz1SnvIkpUaMv7NmgDnOIaZD+vTwYNKObg4h7mdmXcGtrSOw0hzqO9US4ApEU4vc5AxPaT845bonN3oph4EYVxmYAHLUNNToZM8StS3VslWL1j7S/+azzUtbENw4VlzESmWuZjmCp46d5LIyGTCdIyRmrFyEqS486X1dooLif+Zo29FYnmyHcAPy3XllaU07Fuq4vrR/5FKy82z7EVH6KAyRcbWrbzQ5NIpEatSDGiNwI5YJjtyOjkwyRIam/45q/mKU6kx7ea23YpIftOyaa
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:37.6875 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee28cad5-150a-4035-416e-08df578de083
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6947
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

rte_eth_devargs_parse() does not set rte_errno.
On failure, -rte_errno was returned, which can be 0,
so probing continued with partially parsed device arguments.

Fixes: cb95feefdd03 ("net/mlx5: support sub-function representor")
Cc: stable@dpdk.org

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 drivers/net/mlx5/linux/mlx5_os.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/mlx5/linux/mlx5_os.c b/drivers/net/mlx5/linux/mlx5_os.c
index 65c21c0a6a..686ccfa66f 100644
--- a/drivers/net/mlx5/linux/mlx5_os.c
+++ b/drivers/net/mlx5/linux/mlx5_os.c
@@ -3056,6 +3056,7 @@ mlx5_os_parse_eth_devargs(struct rte_device *dev,
 	if (ret < 0) {
 		DRV_LOG(ERR, "failed to parse device arguments: %s",
 			dev->devargs->cls_str);
+		rte_errno = EINVAL;
 		return -rte_errno;
 	}
 	if (eth_da->type == RTE_ETH_REPRESENTOR_NONE && dev->devargs->args) {
@@ -3064,6 +3065,7 @@ mlx5_os_parse_eth_devargs(struct rte_device *dev,
 		if (ret < 0) {
 			DRV_LOG(ERR, "failed to parse device arguments: %s",
 				dev->devargs->args);
+			rte_errno = EINVAL;
 			return -rte_errno;
 		}
 	}
-- 
2.43.0

