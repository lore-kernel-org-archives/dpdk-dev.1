Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07714606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YSFzmvkH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5CA9342795;
	Fri, 11 Dec 2026 16:52:42 +0100 (CET)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012070.outbound.protection.outlook.com [52.101.43.70])
 by mails.dpdk.org (Postfix) with ESMTPS id 697B64278B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:52:41 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sBJi5VzhIkPL8Eu3d/dRwpfbPIZQN0VhYRF/xn9hMC6a6NowNveG4FVwIpaIFbVKz0kTTpH0tSDSAmHB5lyZBD20t9oLoP4zZsqPvo7VP1rEnfNEHrTLWGMLVq2l/uh6tB93LpQMTwvGHCZ0h126zt/OWqUabV4aAEE9/N6O9939xfy+vt4v8G0s6Y59SUAYWJkCQGw/T519oAJx1yJNdykbq7BhbUNvytcJdtm4YfHHHbAJjNkhxEuv6orEi0KPR5dEQOKFa9eCWcBYhjQBTN1KphD6Z1VP0ShsFVcY6hS5NLavnGQ/9wJ//aix/ivsEDFNHXuQmvsXDf+JK0q+NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LyNlsSn69zSoPGBVmbuLtxYKzsQ00dxtb0wJWEqWF3I=;
 b=mpTZtjxLvBbcnxI3P+NBG4cw8iUEe9+5twmHdIn9SAG/jcaR/VGTzky3Voj8L/mjwHeI49/YEbBDnh8BqnOgwl9ZtJPJYTKL14JNYyp8dOwrSUV0cCTt7FPZSDzsUsZvXjp2wVtLmNdh+p4RQtH+jerFV3RZ5M8rfYsj2bRCC6syL5ve5OWp/UqGCEPxOIjrHxUDLWor1tmF2x0aUL4uC9G9276jST4el89i/tlfAuIW9KquBiHBFjeWTQSvkNySKkA/gCGiIzjAsPovt7+8O4JFKxQzfl0VCEyevruDKFKWS3EvyJjOc08QQOGHyhwxqogump1ZgX7XRFF7Hy0N8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LyNlsSn69zSoPGBVmbuLtxYKzsQ00dxtb0wJWEqWF3I=;
 b=YSFzmvkHLGLvaLxRniB271csWKMDOSMjI0ZpDMzaO8XNeHJlJ9Qmd2+Y0W9XXZvINbXh+SpTXhL3NpPJgfaWIfP3BD/C36xEW94mdl4tKH7yViXCzUD5MsNY9+dhBrAjDgEAjvD+2u7r8+przWIGuwgx9hjCBcDeYbH8TvkKnVonRgCydVl8VoPBHMnjjU0kFJg+eVYKNnAeqnXZ7VJGKIjiXH3lTrjBTMeT6zYkxbSS1JUreIguNFeMQrNw8n55KtEmoWmhaMxgxP8N78q2LYMyJ2GpIPw6hpaHgJGJN6jHODF9cH0yVYALah7yDRCDpPmG0g9zIqV+t7nXZgirBg==
Received: from PH7P221CA0030.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:32a::35)
 by DM6PR12MB4314.namprd12.prod.outlook.com (2603:10b6:5:211::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:52:35 +0000
Received: from BY1PEPF00026957.namprd05.prod.outlook.com
 (2603:10b6:510:32a:cafe::16) by PH7P221CA0030.outlook.office365.com
 (2603:10b6:510:32a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:52:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF00026957.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:06 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:04 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 02/13] common/mlx5: allow ifindex query without cache
Date: Fri, 11 Dec 2026 16:51:30 +0100
Message-ID: <20261211155142.2761810-3-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026957:EE_|DM6PR12MB4314:EE_
X-MS-Office365-Filtering-Correlation-Id: 97739af6-31d5-4285-67cb-08df579ec5a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|82310400026|36860700016|4143699003|11063799006|261009223027099003|6133799003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: KdrnbM52JxZShJIpaNa2LrpnW/5lB11LcioR88tWuNwvBAhWfwE1sx/rYIppdcyF0PfDnu1hN6elqMAZ31n8IYSb7QlqwNVugDbOvNjkR2dmaOdxQK29K59NWsoarYh0lA7cVJey4mvIdqNpB8/2mJD1oHxSXOkdCoPPx+KlgwybLXgjFmsqFjNotVT3I0kuXo5exlGvyghmL5VA1do7qITM+CUeBep4845zMffGZwtTe4EpwiUIyqVskEYvyuTJT7j/0G8Z70X7NNFm08p45WIdqaw6HcZBNeywLWBmVBQ7S0UahX0g5Q6aNuDMa39UvdwOTjtRv81MklGYaCrqWuEIxjscHiLsGNzv02wv+C3vJx6IB80UydiqNId/I72/bxc+ydQYmCsmtysLlVELdxVUO5Y8QwF5CchGt9BsFUoelaPiVqovg4AQAEh01b87YZ/LSA1GG9u3VvxNm6B3cfT5yeI5LO5Idd+vkG1FocJEWJUQhLsdQLhhGKe/1dFkl9wxuuGP3jNlmpGz6RDem2O47dEyJywjdUHuNIMM/K4FSxsW+Mc+cZ2q3QcdoOvOfYSKfEv+MHzjIfJzCW44I7YpP+Q5SHceDQaBNvL0NiH2g2Bu1O+nAl9yB7V/eO+nuzAn/EnhIM9fp2XLbnSzcSJ8jobimVV6zvB/ZScywmlYpJOKCyMCtLssU0tWeF4Wu6doWi5GXn8rXi9+SNJSYg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(82310400026)(36860700016)(4143699003)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: L9NdZK/YJHcwaaX3sg5oVuvAe2InYQ2vXh42bO/h8NZtBWeHooRAb8uPntJWlE1TJ6YegtrPQziWipTfFmvkbCBLtGnEROGAaeJWxSTkTDghAWYh6mTFtTCEyrxBRa9utgFqnYNHgjsv9o6jxv+2W+tq/irH6lQvzh1SPNuLXbVrBOeUsYODILmyshplW0mdxRS9n68lRLjlzKe1ITD/QsYR1XlkTdonqWLt+FMwGL/A9/jL/FKTTsn5lR6R7cFlUn4xR18oDLFrvg5suzI8Updghrbjc4DevyXWZz07Min0Yg//0G5TOm7iVppKGBChNQ+1NBIgd6aAsKDn3eiJHDeqBu0lfHyNe6PTmCDj3ZMyTH8Byi4q1niCUhZGrhV/tVdEmf8xnH4/hC/kgavR0I+TmuCYfVsXHa2ObefZvOUksdqCbyMxT0ctd12xLC2r
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:34.1853 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 97739af6-31d5-4285-67cb-08df579ec5a4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026957.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4314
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

Translating IB port to netdev ifindex requires that cache
on mlx5 common device is initialized and RDMA monitoring
is set up. Latter happens only when ethdev mlx5 port is spawned.

To enable usage of mlx5_nl_ifindex() inside common driver code,
allow calling it without cache.
If cache is not provided, netlink query will always be executed.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/linux/mlx5_nl.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index c0afbc1d74..f4c342c357 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -1181,14 +1181,14 @@ mlx5_nl_port_info(int nl, uint32_t pindex, struct mlx5_nl_port_info *data)
  * when faced with port representors. Unfortunately it requires at least
  * Linux 4.17.
  *
- * @param nl
+ * @param[in] nl
  *   Netlink socket of the RDMA kind (NETLINK_RDMA).
  * @param[in] name
  *   IB device name.
  * @param[in] pindex
  *   IB device port index, starting from 1
- * @param[in] dev_info
- *   Cached mlx5 device information.
+ * @param[in,out] dev_info
+ *   Cached mlx5 device information. If NULL, netlink query is done and caching is skipped.
  * @return
  *   A valid (nonzero) interface index on success, 0 otherwise and rte_errno
  *   is set.
@@ -1206,6 +1206,9 @@ mlx5_nl_ifindex(int nl, const char *name, uint32_t pindex, struct mlx5_dev_info
 			.flags = 0,
 	};
 
+	if (dev_info == NULL)
+		goto query_port_info;
+
 	if (dev_info->probe_opt && !strcmp(name, dev_info->ibname)) {
 		if (dev_info->port_info && pindex <= dev_info->port_num &&
 		    dev_info->port_info[pindex].valid) {
@@ -1222,8 +1225,9 @@ mlx5_nl_ifindex(int nl, const char *name, uint32_t pindex, struct mlx5_dev_info
 		rte_errno = ENODEV;
 		return 0;
 	}
+query_port_info:
 	ret = mlx5_nl_port_info(nl, pindex, &data);
-	if (dev_info->probe_opt && !strcmp(dev_info->ibname, name)) {
+	if (dev_info != NULL && dev_info->probe_opt && !strcmp(dev_info->ibname, name)) {
 		if ((!ret || ret == -ENODEV) && dev_info->port_info &&
 		    pindex <= dev_info->port_num) {
 			if (!ret)
-- 
2.43.0

