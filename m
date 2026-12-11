Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB82606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NUYl5EP8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 839EE427DF;
	Fri, 11 Dec 2026 16:53:24 +0100 (CET)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012014.outbound.protection.outlook.com [52.101.43.14])
 by mails.dpdk.org (Postfix) with ESMTPS id 05B6442DA3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:53:23 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RASxEiIjPYc7XkcwrpcN2YGaOG9m5HczKbG/SO9IdjLjiO4yVRyjN0tdnT9HjuvGXvbfP3g9ArVXqrTHt7RS5obosf5WUAUeAmHx3J768OT1DhDwCa2ujGb7XB5oDJWc7h6xprNi3Ar/kfhQuw3pUABoruq/udzQkEmvzMD3Xr3JiDRyrghXhStCE+jMOGEcTX/wIQV2RoOF3t7hnyIwqKvLiLc7W60S0LuEAw7dNbEw0ccF6az5USmkgF8JwLBzF8ZI1z8Hg8YSE8+qSxeqPscqOQbqUejQzL6ke8jxi9B9AG5gOBME1IbwvL4sesDRnfwtVy29faQxg1JRpyaDJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rNjoHGAbVefPZd101cX9tdiEr3hqJ9tmoYXyY3oXP9c=;
 b=hw5BK5q4xXEBqxFsN4jTe5RMBlRx4fLDKTsOXs2XMzywCpUogrfbrNlQUNxbvp9F6DZQQj0ncdmbf0xyJs5gd1/4HTMwKXHMtlPsB0fKmZbBIO5zwG9HrXkHSjEzEOJ3sWjUf3KUFf8CIDu/LbujS799WUdkOnNE/LGLzE/VwrgSIYkJGdgAmJzKbBkbXlZq0IagMRA+pSQDxD+pt2a0guvITK+X2hoXPG1Mc4vEbSfwqTV/PhPetYujH25UFC7in4yE7ECfX9QipHczEaTLdykypUDH5+UF1VTraek4rPqoOTyh1ok30wxAnflfr6A0tbIOXWdvq0k+zEO38q3wng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rNjoHGAbVefPZd101cX9tdiEr3hqJ9tmoYXyY3oXP9c=;
 b=NUYl5EP8mgO62ZpGWFW7ftkf6PVA8+xi/9KMZdY4L+3zvZQJMFQEQDPcQ1S4FuAbIE7sr7+k8/iIjp778PqIFWWgfNEhG7ddf+1rqWLc8o5ymWX3EuKz/YPSoxVa8cCQ+oJ94O+zcfHG8VIhlIeIgPvSHyzCZ/QvkYt8YFM+KyYRJUQb56HR7+h707IWkcTlx2x0mXQtzNyeqU4QZxF0lWmoWx7Oai57fcWGm3L47D9sncTl0JGG3f0TnEv4ECNkoqpNVAOPxcKrjaIMDYO+q3lXHw1EpoyEbT/hXKK/Cup4uaue5JpXshhMgtUWkMFx3XhPzoy+pJJL9jAQy/YCzA==
Received: from BN0PR04CA0194.namprd04.prod.outlook.com (2603:10b6:408:e9::19)
 by PH0PR12MB7885.namprd12.prod.outlook.com (2603:10b6:510:28f::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:53:08 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:408:e9:cafe::73) by BN0PR04CA0194.outlook.office365.com
 (2603:10b6:408:e9::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:53:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:53:07 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:33 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:31 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 12/13] net/mlx5: allow associated devices
Date: Fri, 11 Dec 2026 16:51:40 +0100
Message-ID: <20261211155142.2761810-13-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|PH0PR12MB7885:EE_
X-MS-Office365-Filtering-Correlation-Id: 79f95fb4-d40a-4633-3245-08df579ed991
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261102123227099003|56012099006|261022075727099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261102130727099003|261009223027099003|6133799003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: K/XW/9UaqpCWx0yrE7SViiT/xFAaQRaPjVVWiEAd9WDg2zAuB/Uage0KvXLDYwuKa3ROB/h2MN+GsN6j1b1hldDes3xL5hnKIwDyU3FljC1RZe0hDiKd2oCfyEhgf01+hidl7MTra3Yz3nSuaB9ywOhACMBjGZicodg834Kt6NqgLgi+Pthd0ARR+t4gW9S8qJfEpZ+ptnGI/lMQSQRWkeZp8zfVyW2pxKE1fOFSQptSbeB477pC8kWmI2fBpWQ6py+eU1WRi7HwKB+izxMM2d2PK+rMQbbIhOKmdHuvt8mmHMxrZdrwZ87m7ZdScDjjBdBdpTJRwelqbKQuS6QklW4bpo/fccdVQv+5W3oJT8TCW2GAwxQFpaJn8MXnPSRNpfKbKOcEPaLIrQdFlmMU1swIU56pRIIgJGluRHY4RffUYm4SEabNdPJePvmj354EIyqVaDPHBmil7ZOTTU9qF9kh6auLQpLNXtZQ4aTqOJkf2sijoSebfHN7AqYJKvYrl0QB6m/eLnAtoDo7f4b1u3oDs69fjA2kZVSVFTkGyyYGG+qS2vZLIzfCVY/9eZJy7J+7ayd6QOrE9kRhyhqjA7FfqMjLcbIANIksmmmiJI+KlqGVyn4z6HPE1j34bSoIX5NwIQYqxsLLC2k2Ab+MUUXHW5h6kIJXgP/a2KAsNOX2ozlL8e1irf5extKZ7ho6rKERynGNB+vw/B0gcb23WQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261102130727099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hEMEMbqvRoJcK7smzXtxmoz86oCKB/WHTkSIsu8IA2sbrRqR39s26GmoUepKjviPMPsMkhY7HTI+JsgZHhrohAaYRoVFQlGEe4oFpu70k3Zj6YBQzUwUrjlvFJdUehVJNeJZjSc/HSrJLs42VDCPbgI/oNCE2ntY/goX56U7vSrupZLGoUviTw0b4+8If56pO1UoJvVSskf6ooc1ijQ84DkovWy/RS/CkMaQJRU2cpUXBjoMV885ILqqeDRV/u68jqprJ+pCe9jsel5VVdRDjaBrfYLii+r0QQE8ri47E2nWS/2qBHZoLk5BF6wfa9/2ZYZHYbAwvy//fh9jxCYZuRei1kEEJTUiKorJ2rGFV4meZGMxhNHyB8Nw/rgZWkZDKeOluvGfz0R+1NIgwMmHtLJBk9y/+MGdzon5dgnAH0WZKTjlsGqBcQPX6h8fsyWs
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:53:07.4836 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 79f95fb4-d40a-4633-3245-08df579ed991
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7885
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

Allow probing mlx5 networking devices using multiple rte_device's,
which are associated with single mlx5 common device.
This requires a few changes in probing:

- When going through list of IB devices to check for MPESW
  or bond setups, use owner IB device from common device,
  not the probed device.
- When preparing data for a list of spawned ports,
  keep "probed device" and "owner device" separate.
- Use the name of "probed device" when
  ethdev port name is constructed.
- Any device related to VIRTUAL devlink port,
  which is not an E-Switch owner should be accepted
  as a representor port. Representor devarg is not required.

Patch also extends mlx5_nl_check_switch_info() to query
the flavour of related devlink port if phys_port_name is not available.

As of this patch, probing through associated devices
is only allowed for PCI devices.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/linux/mlx5_nl.c |  95 +++++++++++++++++++++++-
 drivers/common/mlx5/linux/mlx5_nl.h |   4 +-
 drivers/common/mlx5/mlx5_common.h   |   5 ++
 drivers/net/mlx5/linux/mlx5_os.c    | 109 +++++++++++++++++++++-------
 drivers/net/mlx5/mlx5.c             |   3 +-
 drivers/net/mlx5/mlx5.h             |   1 +
 drivers/net/mlx5/mlx5_ethdev.c      |  13 +++-
 drivers/net/mlx5/mlx5_mac.c         |   6 +-
 8 files changed, 199 insertions(+), 37 deletions(-)

diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index bb8944256d..a05016306f 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -1620,7 +1620,7 @@ mlx5_nl_devlink_port_info_get_cb(struct nlmsghdr *nh, void *arg)
 	return -rte_errno;
 }
 
-static int __rte_unused
+static int
 mlx5_nl_devlink_port_info_get(int nl, int family, struct mlx5_devlink_port_info *info)
 {
 	struct nlmsghdr *nlh;
@@ -1668,6 +1668,8 @@ mlx5_nl_devlink_port_info_get(int nl, int family, struct mlx5_devlink_port_info
  * Analyze gathered port parameters via Netlink to recognize master
  * and representor devices for E-Switch configuration.
  *
+ * @param[in] parent_dev_match
+ *   True if underlying netdev's parent device is the same as for IB device.
  * @param[in] num_vf_set
  *   flag of presence of number of VFs port attribute.
  * @param[inout] switch_info
@@ -1679,7 +1681,8 @@ mlx5_nl_devlink_port_info_get(int nl, int family, struct mlx5_devlink_port_info
  *   recognized parameters (if any).
  */
 static void
-mlx5_nl_check_switch_info(bool num_vf_set,
+mlx5_nl_check_switch_info(bool parent_dev_match,
+			  bool num_vf_set,
 			  struct mlx5_switch_info *switch_info)
 {
 	switch (switch_info->name_type) {
@@ -1714,12 +1717,67 @@ mlx5_nl_check_switch_info(bool num_vf_set,
 		/* New representors naming schema. */
 		switch_info->representor = 1;
 		break;
+	case MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL:
+		switch_info->master = parent_dev_match;
+		switch_info->representor = !parent_dev_match;
+		break;
 	}
 }
 
+static void
+check_virtual_port(struct mlx5_netdev_info *netdev_info,
+		   struct mlx5_switch_info *switch_info)
+{
+	struct mlx5_devlink_port_info devlink_port_info = {
+		.bus_name = netdev_info->devlink_port_bus_name,
+		.dev_name = netdev_info->devlink_port_dev_name,
+		.index = netdev_info->devlink_port_index,
+	};
+	int nl;
+	int family;
+	int ret = 0;
+
+	nl = mlx5_nl_init(NETLINK_GENERIC, 0);
+	if (nl < 0) {
+		DRV_LOG(DEBUG, "Unable to open NETLINK_GENERIC socket");
+		return;
+	}
+
+	family = mlx5_nl_devlink_family_id_get(nl);
+	if (family < 0) {
+		DRV_LOG(DEBUG, "Unable to query devlink genetlink family ID");
+		goto exit_end;
+	}
+
+	if (mlx5_netdev_info_has_devlink_port(netdev_info)) {
+		ret = mlx5_nl_devlink_port_info_get(nl, family, &devlink_port_info);
+	} else {
+		/*
+		 * TODO: Kernel too old. Devlink port must be found by dumping all ports
+		 * and matching by netdev_ifindex. Until this is done, log unsupported.
+		 */
+		DRV_LOG(DEBUG, "Kernel does not expose IFLA_DEVLINK_PORT");
+		ret = -ENOTSUP;
+	}
+
+	if (ret < 0) {
+		DRV_LOG(DEBUG, "Unable to query devlink port flavour");
+		goto exit_end;
+	}
+
+	if ((devlink_port_info.flags & MLX5_DEVLINK_PORT_INFO_FLAG_FLAVOUR) &&
+	    devlink_port_info.flavour == MLX5_DEVLINK_PORT_FLAVOUR_VIRTUAL)
+		switch_info->name_type = MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL;
+
+exit_end:
+	close(nl);
+}
+
 /**
  * Get switch information associated with network interface.
  *
+ * @param cdev
+ *   Pointer to common device.
  * @param nl
  *   Netlink socket of the ROUTE kind (NETLINK_ROUTE).
  * @param ifindex
@@ -1732,12 +1790,15 @@ mlx5_nl_check_switch_info(bool num_vf_set,
  */
 RTE_EXPORT_INTERNAL_SYMBOL(mlx5_nl_switch_info)
 int
-mlx5_nl_switch_info(int nl, unsigned int ifindex,
+mlx5_nl_switch_info(struct mlx5_common_device *cdev,
+		    int nl,
+		    unsigned int ifindex,
 		    struct mlx5_switch_info *info)
 {
 	struct mlx5_netdev_info netdev_info = {
 		.ifindex = ifindex,
 	};
+	bool parent_dev_match;
 	bool num_vf_set;
 	int ret;
 
@@ -1756,7 +1817,33 @@ mlx5_nl_switch_info(int nl, unsigned int ifindex,
 
 	if (netdev_info.flags & MLX5_NETDEV_INFO_FLAG_PHYS_SWITCH_ID) {
 		info->switch_id = netdev_info.phys_switch_id;
-		mlx5_nl_check_switch_info(num_vf_set, info);
+
+		if (info->name_type == MLX5_PHYS_PORT_NAME_TYPE_NOTSET)
+			check_virtual_port(&netdev_info, info);
+
+		/* Port type could be updated to virtual. Recheck. */
+		if (info->name_type == MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL) {
+			if (!(netdev_info.flags & MLX5_NETDEV_INFO_FLAG_PARENT_DEV_NAME) ||
+			    !(netdev_info.flags & MLX5_NETDEV_INFO_FLAG_PARENT_DEV_BUS_NAME)) {
+				DRV_LOG(ERR, "ifindex %u cannot get parent dev", ifindex);
+				rte_errno = EINVAL;
+				return -rte_errno;
+			}
+
+			strlcpy(info->parent_dev_bus_name, netdev_info.parent_dev_bus_name,
+				sizeof(info->parent_dev_bus_name));
+			strlcpy(info->parent_dev_name, netdev_info.parent_dev_name,
+				sizeof(info->parent_dev_name));
+
+			parent_dev_match = mlx5_dev_matches(cdev->dev,
+							    netdev_info.parent_dev_bus_name,
+							    netdev_info.parent_dev_name);
+		} else {
+			/* Irrelevant for other port flavours. */
+			parent_dev_match = false;
+		}
+
+		mlx5_nl_check_switch_info(parent_dev_match, num_vf_set, info);
 	}
 
 	if (info->master && info->representor) {
diff --git a/drivers/common/mlx5/linux/mlx5_nl.h b/drivers/common/mlx5/linux/mlx5_nl.h
index e52c2d6cfb..44e7ea268b 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.h
+++ b/drivers/common/mlx5/linux/mlx5_nl.h
@@ -144,7 +144,9 @@ __rte_internal
 int mlx5_nl_vf_mac_addr_modify(int nlsk_fd, unsigned int iface_idx,
 			       struct rte_ether_addr *mac, int vf_index);
 __rte_internal
-int mlx5_nl_switch_info(int nl, unsigned int ifindex,
+int mlx5_nl_switch_info(struct mlx5_common_device *cdev,
+			int nl,
+			unsigned int ifindex,
 			struct mlx5_switch_info *info);
 
 __rte_internal
diff --git a/drivers/common/mlx5/mlx5_common.h b/drivers/common/mlx5/mlx5_common.h
index 548f0c887b..fb73b3a038 100644
--- a/drivers/common/mlx5/mlx5_common.h
+++ b/drivers/common/mlx5/mlx5_common.h
@@ -152,6 +152,7 @@ enum mlx5_nl_phys_port_name_type {
 	MLX5_PHYS_PORT_NAME_TYPE_PFVF, /* pf0vf0, kernel ver >= 5.0 */
 	MLX5_PHYS_PORT_NAME_TYPE_PFHPF, /* pf0, kernel ver >= 5.7, HPF rep */
 	MLX5_PHYS_PORT_NAME_TYPE_PFSF, /* pf0sf0, kernel ver >= 5.0 */
+	MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL, /* Virtual devlink port. */
 	MLX5_PHYS_PORT_NAME_TYPE_UNKNOWN, /* Unrecognized. */
 };
 
@@ -169,6 +170,8 @@ struct mlx5_dev_info {
 	struct mlx5_port_nl_info *port_info;
 };
 
+#define MLX5_SWITCH_INFO_PARENT_DEV_NAME_MAX (128)
+
 /** Switch information returned by mlx5_nl_switch_info(). */
 struct mlx5_switch_info {
 	uint32_t master:1; /**< Master device. */
@@ -179,6 +182,8 @@ struct mlx5_switch_info {
 	int32_t port_name; /**< Representor port name. */
 	int32_t mpesw_owner; /**< MPESW owner port number. */
 	uint64_t switch_id; /**< Switch identifier. */
+	char parent_dev_bus_name[MLX5_SWITCH_INFO_PARENT_DEV_NAME_MAX];
+	char parent_dev_name[MLX5_SWITCH_INFO_PARENT_DEV_NAME_MAX];
 };
 
 /* CQE status. */
diff --git a/drivers/net/mlx5/linux/mlx5_os.c b/drivers/net/mlx5/linux/mlx5_os.c
index 358adf4977..cdbd6eb29d 100644
--- a/drivers/net/mlx5/linux/mlx5_os.c
+++ b/drivers/net/mlx5/linux/mlx5_os.c
@@ -1129,6 +1129,9 @@ build_port_name(struct rte_device *dpdk_dev,
 		written += ret;
 		if (written >= (int)name_sz)
 			return written;
+	} else if (spawn->info.name_type == MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL) {
+		/* All relevant information was put in the name. Finish here. */
+		goto end;
 	} else if (spawn->info.representor) {
 		/*
 		 * If port is a representor, then switchdev has been enabled.
@@ -1258,6 +1261,13 @@ mlx5_representor_match(struct mlx5_dev_spawn_data *spawn,
 	bool ignore_ctrl_num = eth_da->nb_mh_controllers == 0 ||
 			       switch_info->name_type == MLX5_PHYS_PORT_NAME_TYPE_UPLINK;
 
+	/*
+	 * Representor on virtual devlink port always match.
+	 * Probing logic filters out unwanted ports before mlx5_dev_spawn() is reached.
+	 */
+	if (switch_info->name_type == MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL)
+		return true;
+
 	switch (eth_da->type) {
 	case RTE_ETH_REPRESENTOR_PF:
 		if (switch_info->name_type != MLX5_PHYS_PORT_NAME_TYPE_UPLINK) {
@@ -1308,8 +1318,6 @@ mlx5_representor_match(struct mlx5_dev_spawn_data *spawn,
 /**
  * Spawn an Ethernet device from Verbs information.
  *
- * @param dpdk_dev
- *   Backing DPDK device.
  * @param spawn
  *   Verbs device parameters (name, port, switch_info) to spawn.
  * @param eth_da
@@ -1325,11 +1333,11 @@ mlx5_representor_match(struct mlx5_dev_spawn_data *spawn,
  *   EEXIST: device is already spawned
  */
 static struct rte_eth_dev *
-mlx5_dev_spawn(struct rte_device *dpdk_dev,
-	       struct mlx5_dev_spawn_data *spawn,
+mlx5_dev_spawn(struct mlx5_dev_spawn_data *spawn,
 	       struct rte_eth_devargs *eth_da,
 	       struct mlx5_kvargs_ctrl *mkvlist)
 {
+	struct rte_device *dpdk_dev = spawn->dpdk_dev;
 	const struct mlx5_switch_info *switch_info = &spawn->info;
 	struct mlx5_dev_ctx_shared *sh = NULL;
 	struct ibv_port_attr port_attr = { .state = IBV_PORT_NOP };
@@ -2484,6 +2492,7 @@ calc_nb_uplinks_hpfs(struct ibv_device **ibv_match,
  */
 static int
 mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
+		     struct rte_device *dev,
 		     struct rte_eth_devargs *req_eth_da,
 		     uint16_t owner_id, struct mlx5_kvargs_ctrl *mkvlist)
 {
@@ -2518,13 +2527,22 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 	 *  >= 0 - MPESW device. Value is the port index of the MPESW owner.
 	 */
 	int mpesw = MLX5_MPESW_PORT_INVALID;
-	struct rte_pci_device *pci_dev = RTE_BUS_DEVICE(cdev->dev, *pci_dev);
+	struct rte_pci_device *owner_pci_dev;
 	struct mlx5_dev_spawn_data *list = NULL;
 	struct rte_eth_devargs eth_da = *req_eth_da;
-	struct rte_pci_addr owner_pci = pci_dev->addr; /* Owner PF. */
+	struct rte_pci_addr owner_pci; /* Owner PF. */
 	struct mlx5_bond_info bond_info;
 	int ret = -1;
 
+	if (!mlx5_dev_is_pci(cdev->dev)) {
+		DRV_LOG(ERR, "Owner device is not PCI: dev %s owner %s",
+			dev->name, cdev->dev->name);
+		rte_errno = EINVAL;
+		return -rte_errno;
+	}
+	owner_pci_dev = RTE_BUS_DEVICE(cdev->dev, *owner_pci_dev);
+	owner_pci = owner_pci_dev->addr;
+
 	errno = 0;
 	ibv_list = mlx5_glue->get_device_list(&ret);
 	if (!ibv_list) {
@@ -2706,8 +2724,9 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 			list[ns].phys_port = i;
 			list[ns].phys_dev_name = ibv_match[0]->name;
 			list[ns].eth_dev = NULL;
-			list[ns].pci_dev = pci_dev;
+			list[ns].pci_dev = owner_pci_dev;
 			list[ns].cdev = cdev;
+			list[ns].dpdk_dev = dev;
 			list[ns].pf_bond = bd;
 			list[ns].mpesw_port = MLX5_MPESW_PORT_INVALID;
 			list[ns].ifindex = mlx5_nl_ifindex(nl_rdma,
@@ -2725,7 +2744,7 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 			}
 			ret = -1;
 			if (nl_route >= 0)
-				ret = mlx5_nl_switch_info(nl_route,
+				ret = mlx5_nl_switch_info(cdev, nl_route,
 							  list[ns].ifindex,
 							  &list[ns].info);
 			if (ret || (!list[ns].info.representor &&
@@ -2738,6 +2757,11 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 				ret = mlx5_sysfs_switch_info(list[ns].ifindex,
 							     &list[ns].info);
 			}
+			/* Allow usage of associated devices only for VIRTUAL devlink ports. */
+			if (!ret &&
+			    list[ns].info.name_type != MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL &&
+			    cdev->dev != dev)
+				continue;
 			if (!ret && bd >= 0) {
 				switch (list[ns].info.name_type) {
 				case MLX5_PHYS_PORT_NAME_TYPE_UPLINK:
@@ -2797,13 +2821,26 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 					list[ns].info.mpesw_owner = mpesw;
 					ns++;
 					break;
+				case MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL:
+					list[ns].mpesw_port = mpesw;
+					list[ns].info.mpesw_owner = mpesw;
+					/* Spawn the device if and only if it matches. */
+					if (mlx5_dev_matches(list[ns].dpdk_dev,
+							     list[ns].info.parent_dev_bus_name,
+							     list[ns].info.parent_dev_name))
+						ns++;
+					break;
 				default:
 					break;
 				}
 				continue;
 			}
-			if (!ret && (list[ns].info.representor ^
-				     list[ns].info.master))
+			if (!ret && list[ns].info.name_type == MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL) {
+				if (mlx5_dev_matches(list[ns].dpdk_dev,
+						     list[ns].info.parent_dev_bus_name,
+						     list[ns].info.parent_dev_name))
+					ns++;
+			} else if (!ret && (list[ns].info.representor ^ list[ns].info.master))
 				ns++;
 		}
 	} else {
@@ -2831,8 +2868,9 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 			list[ns].phys_port = 1;
 			list[ns].phys_dev_name = ibv_match[i]->name;
 			list[ns].eth_dev = NULL;
-			list[ns].pci_dev = pci_dev;
+			list[ns].pci_dev = owner_pci_dev;
 			list[ns].cdev = cdev;
+			list[ns].dpdk_dev = dev;
 			list[ns].pf_bond = -1;
 			list[ns].mpesw_port = MLX5_MPESW_PORT_INVALID;
 			list[ns].ifindex = 0;
@@ -2879,7 +2917,7 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 			}
 			ret = -1;
 			if (nl_route >= 0)
-				ret = mlx5_nl_switch_info(nl_route,
+				ret = mlx5_nl_switch_info(cdev, nl_route,
 							  list[ns].ifindex,
 							  &list[ns].info);
 			if (ret || (!list[ns].info.representor &&
@@ -2892,6 +2930,11 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 				ret = mlx5_sysfs_switch_info(list[ns].ifindex,
 							     &list[ns].info);
 			}
+			/* Allow usage of associated devices only for VIRTUAL devlink ports. */
+			if (!ret &&
+			    list[ns].info.name_type != MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL &&
+			    cdev->dev != dev)
+				continue;
 			if (!ret && (list[ns].info.representor ^
 				     list[ns].info.master)) {
 				ns++;
@@ -2928,7 +2971,12 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 			list[0].info.representor = 0;
 		}
 	}
-	MLX5_ASSERT(ns);
+	if (ns == 0) {
+		DRV_LOG(ERR, "Unable to match any IB port to probed device");
+		rte_errno = ENOENT;
+		ret = -rte_errno;
+		goto exit;
+	}
 	/* Calculate number of uplinks and host PFs for each matched IB device. */
 	calc_nb_uplinks_hpfs(ibv_match, nd, list, ns);
 	/*
@@ -2941,7 +2989,7 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 		if (eth_da.nb_ports == 0 && ns > 0) {
 			if (list[0].pf_bond >= 0 && list[0].info.representor)
 				DRV_LOG(WARNING, "Representor on Bonding device should use pf#vf# syntax: %s",
-					pci_dev->device.devargs->args);
+					dev->devargs->args);
 			eth_da.nb_ports = 1;
 			eth_da.ports[0] = list[0].info.port_name;
 		}
@@ -2953,8 +3001,7 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 	for (i = 0; i != ns; ++i) {
 		uint32_t restore;
 
-		list[i].eth_dev = mlx5_dev_spawn(cdev->dev, &list[i], &eth_da,
-						 mkvlist);
+		list[i].eth_dev = mlx5_dev_spawn(&list[i], &eth_da, mkvlist);
 		if (!list[i].eth_dev) {
 			if (rte_errno != EBUSY && rte_errno != EEXIST)
 				break;
@@ -2962,7 +3009,7 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 			continue;
 		}
 		restore = list[i].eth_dev->data->dev_flags;
-		rte_eth_copy_pci_info(list[i].eth_dev, pci_dev);
+		rte_eth_copy_pci_info(list[i].eth_dev, list[i].pci_dev);
 		/**
 		 * Each representor has a dedicated interrupts vector.
 		 * rte_eth_copy_pci_info() assigns PF interrupts handle to
@@ -3077,21 +3124,22 @@ mlx5_os_parse_eth_devargs(struct rte_device *dev,
  */
 static int
 mlx5_os_pci_probe(struct mlx5_common_device *cdev,
+		  struct rte_device *dev,
 		  struct mlx5_kvargs_ctrl *mkvlist)
 {
-	struct rte_pci_device *pci_dev = RTE_BUS_DEVICE(cdev->dev, *pci_dev);
+	struct rte_pci_device *pci_dev = RTE_BUS_DEVICE(dev, *pci_dev);
 	struct rte_eth_devargs eth_da = { .nb_ports = 0 };
 	int ret = 0;
 	uint16_t p;
 
-	ret = mlx5_os_parse_eth_devargs(cdev->dev, &eth_da);
+	ret = mlx5_os_parse_eth_devargs(dev, &eth_da);
 	if (ret != 0)
 		return ret;
 
 	if (eth_da.nb_ports > 0) {
 		/* Iterate all port if devargs pf is range: "pf[0-1]vf[...]". */
 		for (p = 0; p < eth_da.nb_ports; p++) {
-			ret = mlx5_os_pci_probe_pf(cdev, &eth_da,
+			ret = mlx5_os_pci_probe_pf(cdev, dev, &eth_da,
 						   eth_da.ports[p], mkvlist);
 			if (ret) {
 				DRV_LOG(INFO, "Probe of PCI device " PCI_PRI_FMT " "
@@ -3105,7 +3153,7 @@ mlx5_os_pci_probe(struct mlx5_common_device *cdev,
 			}
 		}
 	} else {
-		ret = mlx5_os_pci_probe_pf(cdev, &eth_da, 0, mkvlist);
+		ret = mlx5_os_pci_probe_pf(cdev, dev, &eth_da, 0, mkvlist);
 	}
 	return ret;
 }
@@ -3113,6 +3161,7 @@ mlx5_os_pci_probe(struct mlx5_common_device *cdev,
 /* Probe a single SF device on auxiliary bus, no representor support. */
 static int
 mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
+			struct rte_device *dev,
 			struct mlx5_kvargs_ctrl *mkvlist)
 {
 	struct rte_eth_devargs eth_da = { .nb_ports = 0 };
@@ -3120,11 +3169,16 @@ mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
 		.pf_bond = -1,
 		.mpesw_port = MLX5_MPESW_PORT_INVALID,
 	};
-	struct rte_device *dev = cdev->dev;
 	struct rte_auxiliary_device *adev = RTE_BUS_DEVICE(dev, *adev);
 	struct rte_eth_dev *eth_dev;
 	int ret = 0;
 
+	if (cdev->dev != dev) {
+		DRV_LOG(ERR, "Invalid device %s used to probe common device %s",
+			dev->name, cdev->dev->name);
+		rte_errno = EINVAL;
+		return -rte_errno;
+	}
 	/* Parse ethdev devargs. */
 	ret = mlx5_os_parse_eth_devargs(dev, &eth_da);
 	if (ret != 0)
@@ -3140,8 +3194,9 @@ mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
 	}
 	spawn.ifindex = ret;
 	spawn.cdev = cdev;
+	spawn.dpdk_dev = dev;
 	/* Spawn device. */
-	eth_dev = mlx5_dev_spawn(dev, &spawn, &eth_da, mkvlist);
+	eth_dev = mlx5_dev_spawn(&spawn, &eth_da, mkvlist);
 	if (eth_dev == NULL)
 		return -rte_errno;
 	/* Post create. */
@@ -3172,7 +3227,7 @@ mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
  */
 int
 mlx5_os_net_probe(struct mlx5_common_device *cdev,
-		  struct rte_device *dev __rte_unused,
+		  struct rte_device *dev,
 		  struct mlx5_kvargs_ctrl *mkvlist)
 {
 	int ret;
@@ -3191,10 +3246,10 @@ mlx5_os_net_probe(struct mlx5_common_device *cdev,
 			strerror(rte_errno));
 		return -rte_errno;
 	}
-	if (mlx5_dev_is_pci(cdev->dev))
-		return mlx5_os_pci_probe(cdev, mkvlist);
+	if (mlx5_dev_is_pci(dev))
+		return mlx5_os_pci_probe(cdev, dev, mkvlist);
 	else
-		return mlx5_os_auxiliary_probe(cdev, mkvlist);
+		return mlx5_os_auxiliary_probe(cdev, dev, mkvlist);
 }
 
 /**
diff --git a/drivers/net/mlx5/mlx5.c b/drivers/net/mlx5/mlx5.c
index 1b7c28eaae..f53113a281 100644
--- a/drivers/net/mlx5/mlx5.c
+++ b/drivers/net/mlx5/mlx5.c
@@ -3874,7 +3874,7 @@ mlx5_net_remove(struct mlx5_common_device *cdev)
 	uint16_t port_id;
 	int ret = 0;
 
-	RTE_ETH_FOREACH_DEV_OF(port_id, cdev->dev) {
+	MLX5_ETH_FOREACH_SIBLING(port_id, cdev) {
 		/*
 		 * mlx5_dev_close() is not registered to secondary process,
 		 * call the close function explicitly for secondary process.
@@ -3992,6 +3992,7 @@ static struct mlx5_class_driver mlx5_net_driver = {
 	.probe = mlx5_os_net_probe,
 	.remove = mlx5_net_remove,
 	.probe_again = 1,
+	.probe_associated = 1,
 	.intr_lsc = MLX5_NET_INTR_LSC_SUPPORTED,
 	.intr_rmv = 1,
 };
diff --git a/drivers/net/mlx5/mlx5.h b/drivers/net/mlx5/mlx5.h
index a3fce573e7..05993e0563 100644
--- a/drivers/net/mlx5/mlx5.h
+++ b/drivers/net/mlx5/mlx5.h
@@ -234,6 +234,7 @@ struct mlx5_dev_spawn_data {
 	const char *phys_dev_name; /**< Name of physical device. */
 	struct rte_eth_dev *eth_dev; /**< Associated Ethernet device. */
 	struct rte_pci_device *pci_dev; /**< Backend PCI device. */
+	struct rte_device *dpdk_dev; /**< Backend DPDK device. */
 	struct mlx5_common_device *cdev; /**< Backend common device. */
 	struct mlx5_bond_info *bond_info;
 };
diff --git a/drivers/net/mlx5/mlx5_ethdev.c b/drivers/net/mlx5/mlx5_ethdev.c
index b55e3dc9da..9405a24912 100644
--- a/drivers/net/mlx5/mlx5_ethdev.c
+++ b/drivers/net/mlx5/mlx5_ethdev.c
@@ -472,6 +472,8 @@ mlx5_representor_id_encode(const struct mlx5_switch_info *info,
 		type = RTE_ETH_REPRESENTOR_PF;
 		pf = info->mpesw_owner;
 		break;
+	case MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL:
+		return UINT16_MAX;
 	case MLX5_PHYS_PORT_NAME_TYPE_PFSF:
 		type = RTE_ETH_REPRESENTOR_SF;
 		break;
@@ -507,10 +509,13 @@ mlx5_representor_info_count_one(struct mlx5_priv *priv)
 	case MLX5_PHYS_PORT_NAME_TYPE_PFSF:
 		/* FALLTHROUGH */
 	case MLX5_PHYS_PORT_NAME_TYPE_UNKNOWN:
-		/* FALLTHROUGH */
-	default:
 		return 1;
+	case MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL:
+		return 0;
 	}
+
+	/* Suppress "control reaches end of non-void function" warning without adding "default". */
+	return 0;
 }
 
 static unsigned int
@@ -606,6 +611,10 @@ mlx5_representor_info_fill_one(struct mlx5_priv *priv,
 		range->id_end = range->id_base;
 		snprintf(range->name, sizeof(range->name), "pf%dvf", range->pf);
 		break;
+	case MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL:
+		/* Rejected by mlx5_representor_info_count_one() */
+		MLX5_ASSERT(false);
+		break;
 	}
 
 	info->nb_ranges += count;
diff --git a/drivers/net/mlx5/mlx5_mac.c b/drivers/net/mlx5/mlx5_mac.c
index 8cbaaf67dd..2ee8580f14 100644
--- a/drivers/net/mlx5/mlx5_mac.c
+++ b/drivers/net/mlx5/mlx5_mac.c
@@ -177,10 +177,12 @@ mlx5_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *mac_addr)
 	 * need to skip the special cases:
 	 * - HPF on BlueField,
 	 * - SF representors,
-	 * - uplink ports when running in MPESW mode.
+	 * - uplink ports when running in MPESW mode,
+	 * - VIRTUAL switch ports (nested E-Switch).
 	 */
 	if (priv->representor && !mlx5_is_hpf(dev) && !mlx5_is_sf_repr(dev) &&
-	    !priv->mpesw_uplink) {
+	    !priv->mpesw_uplink &&
+	    priv->port_info.type != MLX5_PHYS_PORT_NAME_TYPE_VIRTUAL) {
 		DRV_LOG(DEBUG, "VF represented by port %u setting primary MAC address",
 			dev->data->port_id);
 		if (priv->pf_bond >= 0) {
-- 
2.43.0

