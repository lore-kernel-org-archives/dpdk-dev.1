Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDDF606A329
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZTGxdcwq
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 47DC4427CF;
	Fri, 11 Dec 2026 16:52:59 +0100 (CET)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011037.outbound.protection.outlook.com [40.107.208.37])
 by mails.dpdk.org (Postfix) with ESMTPS id BB007427CF
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:52:57 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lnBbEm+9fV5ZIAqcVCH1ge0CVc282DYmSaCA20WFd+LFkuIUDKHJJOnF8EKDdGuVbXAp9VDff4WqeN0Ip8MwRdujABLawnNHV3MzvccKWN85Z+r7w7VgDj4MXC36tiVd1tDlxHpW5XBuh+z2JkMEUqdWWZjjLmW2/JY9+G/QDb95dXRmt5lTp9TgKWZmHZzYZF78/JhHncSSUKHdF4P0LfLuDZHL+wxEpJcU6+vRDLffFZqM7NXYjaRljCG04hFdI2g+EzkVw4ZRt+h9bUxGN16U4jswpjr5zQL+1CR7Oyb7edEQYyAunOvwhGJBQVWICOem/VjiDBIjZJrtjPDWWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UQIElf20NGiafXr1Nm/oNXSPiomYnL4TLVynmZD+Rh4=;
 b=uYR4jxpka44gQfulGPcnsIqPnmTJNbDE2R/8ULuPbdesXdhcyVLQjrxvoW6tHzDORgbcW/ZQksIhE02ZtMOIv6QkbH5I9WpzFMmd6U8fPKlxjr3pZ7wfrFDQU9RxKwnG2IGWX7iPjeei0hUMqjvBWsxbn1cxg+KSRuz9VckmMDkx/BiTwyAkqgNH5M0lMCbEV+aODXpYQK1QBEgeW4uKAGI/p8Kc2D3/+wXPX+u7dH/EJs7f4ECO8q49KGNras+RIe+OfoE9IG6vnBt24ZmL80V1yXAjv5XfPutFzd6bhSAAENli1m56OMCyS3NWHB+d9vuJ+wNJDJcVHZEEAhJULw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UQIElf20NGiafXr1Nm/oNXSPiomYnL4TLVynmZD+Rh4=;
 b=ZTGxdcwq1/ygQ70lF18Xlco4LphvqGGln4YPNnX4Zwxhd+zkLQbNWzKGqbcRiS+Xed63HXJgS88mbKbPfOFG6EQR/M0pIgtLfYuYXvQg/Yi/HA8bJuWeIbLUHn96sYWxXkX3Q1vsowx4HpzmN7V/XqgOVNLeK8GdGTZf8fhqmutFsbD36v08BIr/n8f5vUWlwjl9cUejIbCLehI2gf8yqe5hDDxBEcW9/zln7EQJLa4ulF0dpDU0oi/vn93vlzxjaJaG5ueSSwGgR5wFVus/VJOAfc+eAHq3Ww9dakKI8HgDW9FAtt2iE/vwww4HUYerOPeB6OmmXYJra2Rt0bPNfw==
Received: from MW4PR04CA0039.namprd04.prod.outlook.com (2603:10b6:303:6a::14)
 by PH8PR12MB6795.namprd12.prod.outlook.com (2603:10b6:510:1c6::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:52:41 +0000
Received: from BY1PEPF00026959.namprd05.prod.outlook.com
 (2603:10b6:303:6a:cafe::83) by MW4PR04CA0039.outlook.office365.com
 (2603:10b6:303:6a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:52:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF00026959.mail.protection.outlook.com (10.167.244.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:12 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:10 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 04/13] common/mlx5: query parent device over Netlink
Date: Fri, 11 Dec 2026 16:51:32 +0100
Message-ID: <20261211155142.2761810-5-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026959:EE_|PH8PR12MB6795:EE_
X-MS-Office365-Filtering-Correlation-Id: 3aaa6978-0fe5-4295-9863-08df579ec960
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|18002099003|22082099003|261026130827099003|261022113327099003|261026140227099003|261021121427099003|261021130227099003|261009223027099003|261022105027099003|261022115727099003|261102123227099003|261021135927099003|261021133027099003|261021123027099003|261026135527099003|10067099003|261026121527099003|261028144727099003|261022075727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: jHXFbC4y1jHIanU+pkpQoHH3vgbz5m2PKdz5F+kom2vC62uYjNgWJ/JQxLKD+S5XKe6mXCocQxDYfSx1azWmIZszk22glYLHx7Eb0/RtNiEW8rRJzvysRCYz3tBX1lZrODq24rZuyuhUJbULQT4UKeq9Dr53aImVTaA4bLd4T2Vwb4ICyjH110M7+beEK0WqIcGddKtnd0jZeBSzYOHQmTYLCNDDOCQ0FoYp62DtpVZDBc6K0GEgnXBhVdRzlJFVdXJWZPHIMCZo8ZUWJPi43fqr2KPHmRXK/M2GudemeAZ2bip9KyAtV/NScF5OsRZOtNc9zo6uwputXDE2jUekGKYGvuO1VxWI80BLb9s59lv+tJsENy33aU4vCcrP1HJyhe9zhKzoue65/2MuHVNRIe4116Gje+vE8l73jJ/LEw/2dZVZJyTBZB/OI1lf/GOnMZwPp6W+SDCs10gTYsBb5dJkZsPIjP0Aox7ci4sVlcmdUzsWrVZNEzj5ol0Pm+2MjRFXzfmk2UXJz0GXm5WT1X3OwoOMK8EcpoD2+4cMhkvbFHcoY1XuV/DvllkAL/lt6aVEgvzPQJxNvMcABHCGmEsiO/bZmBFF8zpIUUxNUJKl7Kyv3FB7GMidKdQ9gcxkV5WoyPWQpJ3Q8KNsN19dfsli3p/cvrOPS2EE8FenWSSkFDhYzfQQ31v8fI0y3TmfbhNHuEcXcdm0lDzgJdfrpQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(18002099003)(22082099003)(261026130827099003)(261022113327099003)(261026140227099003)(261021121427099003)(261021130227099003)(261009223027099003)(261022105027099003)(261022115727099003)(261102123227099003)(261021135927099003)(261021133027099003)(261021123027099003)(261026135527099003)(10067099003)(261026121527099003)(261028144727099003)(261022075727099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vIJn3OF8J5uQe+NUlHrO9vR/0lfVfqway55Ms8RjFFBWPWzgQQDMnmDXZImQUfm1CwTd2Su/iQEr0jK/p7pZRGsQHtfN7e9+KqXD08tAqiRGTmuRjMw0zO6tQWXviHRwgwPe1mKLLsy+4+3qebzGUW2TXCbge+44qLJQBlvkJ64JgMQyQPQn49PHaJOPLSDX8z7AupyLEZpPsHw/gXy3mj5FgsOKiouXF7cbJ5Qb3+uhj5IAurXoIEneVYWcLkwBISI4wRJ93TVfuS6lEfrq4ndOE2pp9/Ua57Ih8PUxdClhPPw7o9uR6NeE/bYrlMKeZEN+ECwpCjIfgd3INXWGnUeZy4HOeMR3OSc+/+KWW7uYXZQ0CopHARcQCTjpZvBWJInrbI1cXjHb5gO7TcKFfNfwwvjSnW7POM6er2DtbeyZ9IWywhYauCMR0+4AbfOd
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:40.4611 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aaa6978-0fe5-4295-9863-08df579ec960
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026959.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6795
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

Extend mlx5_nl_netdev_info_get() to gather Linux netdev's
parent device and bus name. This will be used in follow up patches
to match probed additional rte_device related to
single mlx5 common device.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/linux/meson.build |  4 ++++
 drivers/common/mlx5/linux/mlx5_nl.c   | 24 ++++++++++++++++++++++++
 drivers/common/mlx5/linux/mlx5_nl.h   | 10 ++++++++++
 3 files changed, 38 insertions(+)

diff --git a/drivers/common/mlx5/linux/meson.build b/drivers/common/mlx5/linux/meson.build
index 038b76b844..f910844338 100644
--- a/drivers/common/mlx5/linux/meson.build
+++ b/drivers/common/mlx5/linux/meson.build
@@ -154,6 +154,10 @@ has_sym_args = [
             'IFLA_PHYS_SWITCH_ID' ],
         [ 'HAVE_IFLA_PHYS_PORT_NAME', 'linux/if_link.h',
             'IFLA_PHYS_PORT_NAME' ],
+        [ 'HAVE_IFLA_PARENT_DEV_NAME', 'linux/if_link.h',
+            'IFLA_PARENT_DEV_NAME' ],
+        [ 'HAVE_IFLA_PARENT_DEV_BUS_NAME', 'linux/if_link.h',
+            'IFLA_PARENT_DEV_BUS_NAME' ],
         [ 'HAVE_RDMA_NL_NLDEV', 'rdma/rdma_netlink.h',
             'RDMA_NL_NLDEV' ],
         [ 'HAVE_RDMA_NLDEV_CMD_GET', 'rdma/rdma_netlink.h',
diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index c784c36b49..fcee43de5a 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -113,6 +113,12 @@
 #ifndef HAVE_IFLA_PHYS_PORT_NAME
 #define IFLA_PHYS_PORT_NAME 38
 #endif
+#ifndef HAVE_IFLA_PARENT_DEV_NAME
+#define IFLA_PARENT_DEV_NAME 56
+#endif
+#ifndef HAVE_IFLA_PARENT_DEV_BUS_NAME
+#define IFLA_PARENT_DEV_BUS_NAME 57
+#endif
 
 /*
  * Some Devlink defines may be missed in old kernel versions,
@@ -1427,6 +1433,24 @@ mlx5_nl_netdev_info_cb(struct nlmsghdr *nh, void *arg)
 			}
 			info.flags |= MLX5_NETDEV_INFO_FLAG_PHYS_SWITCH_ID;
 			break;
+		case IFLA_PARENT_DEV_NAME:
+			payload_len = RTA_PAYLOAD(ra);
+			/* Some kernels do not pad attributes with zero. */
+			if (payload_len > 0 && payload_len < MLX5_PARENT_DEV_NAME_MAX) {
+				memcpy(info.parent_dev_name, payload, payload_len);
+				info.parent_dev_name[payload_len] = '\0';
+				info.flags |= MLX5_NETDEV_INFO_FLAG_PARENT_DEV_NAME;
+			}
+			break;
+		case IFLA_PARENT_DEV_BUS_NAME:
+			payload_len = RTA_PAYLOAD(ra);
+			/* Some kernels do not pad attributes with zero. */
+			if (payload_len > 0 && payload_len < MLX5_PARENT_DEV_BUS_NAME_MAX) {
+				memcpy(info.parent_dev_bus_name, payload, payload_len);
+				info.parent_dev_bus_name[payload_len] = '\0';
+				info.flags |= MLX5_NETDEV_INFO_FLAG_PARENT_DEV_BUS_NAME;
+			}
+			break;
 		}
 	}
 	*out = info;
diff --git a/drivers/common/mlx5/linux/mlx5_nl.h b/drivers/common/mlx5/linux/mlx5_nl.h
index dcc0b755d8..32005c4d79 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.h
+++ b/drivers/common/mlx5/linux/mlx5_nl.h
@@ -56,9 +56,17 @@ struct mlx5_nl_port_info {
 /* Maximal physical port name length. */
 #define MLX5_PHYS_PORT_NAME_MAX 128
 
+/* Maximum length of parent device name. */
+#define MLX5_PARENT_DEV_NAME_MAX 128
+
+/* Maximum length of parent device bus name. */
+#define MLX5_PARENT_DEV_BUS_NAME_MAX 128
+
 #define MLX5_NETDEV_INFO_FLAG_NUM_VF RTE_BIT32(0)
 #define MLX5_NETDEV_INFO_FLAG_PHYS_PORT_NAME RTE_BIT32(1)
 #define MLX5_NETDEV_INFO_FLAG_PHYS_SWITCH_ID RTE_BIT32(2)
+#define MLX5_NETDEV_INFO_FLAG_PARENT_DEV_NAME RTE_BIT32(3)
+#define MLX5_NETDEV_INFO_FLAG_PARENT_DEV_BUS_NAME RTE_BIT32(4)
 
 struct mlx5_netdev_info {
 	unsigned int ifindex; /* [in] */
@@ -66,6 +74,8 @@ struct mlx5_netdev_info {
 	uint32_t num_vf; /* [out] */
 	char phys_port_name[MLX5_PHYS_PORT_NAME_MAX]; /* [out] */
 	uint64_t phys_switch_id; /* [out] */
+	char parent_dev_name[MLX5_PARENT_DEV_NAME_MAX]; /* [out] */
+	char parent_dev_bus_name[MLX5_PARENT_DEV_BUS_NAME_MAX]; /* [out] */
 };
 
 __rte_internal
-- 
2.43.0

