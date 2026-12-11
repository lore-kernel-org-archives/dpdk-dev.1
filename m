Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A1F606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Rk8dQl9v
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 20AAC42795;
	Fri, 11 Dec 2026 16:53:03 +0100 (CET)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010002.outbound.protection.outlook.com [52.101.46.2])
 by mails.dpdk.org (Postfix) with ESMTPS id 19B87427DB
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:53:00 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=th6d1AErmZAWhqAScJz4axBwugxNTQuHmMEmIusFLz8rAN3upl6XByQeBCSxQnYBjJpKC0gJoRA65gRCbhRQcxNrwBxXYVOUTBPgUyJiU/U9cCm0FeiC60FauoDodTWRpIUuNNLyH+NwqM6MdjqIv3chUaq5vfLZP+X8s/Rsl8xwmB4GFbLc3FgKRpcafRKQdf2OTqLBkpM1Uy/jx/pCrHyrwvceJf2vN4HdW5/v9qrq4sD7SEHPyoE5KYxqqzO5s5lUNBPYtGketUsAfboYZKJQkap/bTF6KLHW2AqAVWAzhaKyxkON+fc4wanJjXKW0Iwg46wlHRL5pchH+qUx5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BV7aVnLwpG/Y2P79MyfWyMTxI8VMyFizke1hGWex2F4=;
 b=ErFr4h6xocmDk4bcy5MJujfyx1YVAt52373LyvpR4G04M1GIVUcfh56R/TJcufMgOPHO68hGbaM99CTBveCxO3NklF/z3c7mLQbnUf0vI7eMIeOWaNRiIvL9pg30nlstR7rlCHDoL8lrB9GNatzxeUIhOH1LZbwfyiEge1DkNqkgIBoXl+IxboyK6zFTXARgK3JDIKVRmh37orSwnUTWrjmwi+1jPYCpQVzO9D3mCtbxv7ulyGn8bPor2j+ZXRT3pZqc+v7dUrEdS62oVcQzL2rDr2bchXJBlbHXh7tYVRUVwBxsm/6uyGN1h0bzsZh8NqbtTOivbiit1Hvao0P3KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BV7aVnLwpG/Y2P79MyfWyMTxI8VMyFizke1hGWex2F4=;
 b=Rk8dQl9vx0ro0+ZOz7/yBDsJpVKkmi11BPM+PQ4if3O9w/wR0ZWjF40DZaOpcmPry297V8snRvgo/VzyQ2tLZ8fh5V+VVAhD/MMszLtlA5IzELDPNlfmpYOxh8zCeXzcpzzV0XMoH3bJc+2craN8ux1J7U0T3UQo3VlO35s3Go52YiqfLiXAoCo72KJCSzoAVMjui4SbycsUBdQbiLidJyZSGxeK66qJgJKZZdyKhC1QQsHkgaL/nfUOBkRAwOIGgy4GZmAZwhAOCmZd+cuTqv2MHWK/+lxEtQ5z3oC5vhNa2m4/JL1peD5ib8kD2AyQo7z/5evFPkQFQ5RBhcmfMw==
Received: from BLAP220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::16)
 by CH3PR12MB8756.namprd12.prod.outlook.com (2603:10b6:610:17f::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 11 Dec
 2026 15:52:53 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::75) by BLAP220CA0011.outlook.office365.com
 (2603:10b6:208:32c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:52:53 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:53 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:23 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:20 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 08/13] common/mlx5: query devlink port for netdevs
Date: Fri, 11 Dec 2026 16:51:36 +0100
Message-ID: <20261211155142.2761810-9-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|CH3PR12MB8756:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c4f5516-018d-4e01-e276-08df579ed0fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|261026121527099003|261026130827099003|261022105027099003|56012099006|261021133027099003|10067099003|11063799006|261021130227099003|261009223027099003|261022075727099003|261022113327099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261021135927099003|261022115727099003|261026135527099003|22082099003|18002099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: EsKrNaD3jcaOXuk6YhljEDvM4jT2vkWGWRPH35smP3i79+y7p1Q44eCSBVCrhbRPViwaqdcA+F6qZ6XGKfwbWnPq1wOLMT4gJ/tH05HqE1PSLzgImfd3CJMnytL0Gunjl6HApkjnsFwttCTSHBydEEaJhlB/5yhvyePjXokcu6TusMb1UU2mc6LJWdt16jdySMjUhgYmNxTpJY2YCMasXRYOv37TQ2Zhg8xjkgIp4duFyEgXgrlrL1g0iQJikwPkAOg2puhWGC3Zz8TGvB8hL5+g1LMcf6tn8QtRPe5TGyMEm1gGgsDupXOLRfhPWV0NkH6q1wL2JSCWQgCoEG31+AXdrNdKmYDSSPAEz3jVvyIlgHw8arv8G2IXS7XEh7S1vyL4GaOEVU2nF2SxJr151WiyG3fluQ0FNJSNBT99d3shZG7yEPLapRWYjzWiVxfHR8GLnP+6MQHtPDEGSFWIiBQYm4o1ybF7KIAxR8+Qs+JLgg6+RYy7cGMLf7FZwXzpMMZnSRbsGrdOWlIt3tejpLzYm0rTrEQ8DeEYZChrc3ZSGjpzDt5bGGUriY1/KKpD9A2HOqNC9+9RoA54HfnjdloctvD+Vc4lOXtmaxdeneGDIgIDlNQ6i5wr41e0ND8b8PAVvFrsVGjyzMBsX90CSgZfWuswz67/RhYgs2ZqblMSSsjhIVgj+/3c7oJnW+vp2NoJhmHjYIXQIAVvpXYgYg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(261026121527099003)(261026130827099003)(261022105027099003)(56012099006)(261021133027099003)(10067099003)(11063799006)(261021130227099003)(261009223027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021135927099003)(261022115727099003)(261026135527099003)(22082099003)(18002099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DujiHvU/62ebeVEA0E8bYS/vmMr5EVDMWwqLS+Umt0dm+EPMJYFq0r0BVlRfoygJU9994yCreB8G2ZoYPGzlye5uEaLhC9pp93lBnBP6mE7Qx4PM9HjmDpRKdyNkvAGIZfOyAIJ/qVhI9znIsOSK4tpMhNo73WdCFSGsOLMNichdXwGQGh/mwLXxr3g0QvFio8jYEjPOOcGHH27ZNLDs86ekns4Ux/NQOY1XCLU5fKMTNAZlgDUy9cwN0Je2oOWAgI5ooGPXqREZMyFKy2ajh/L8rwMesY7bBf4fIzHjoZK+n5xWf5Rr0mL4HYsSwmiwfgpprXXV2/iMmNZ8sSdxdjPCrSmEoiRQn5DM/I8FV3Knn7W9tz07fYWHYslqVXLN8i6pa6ZFP1baLUN6Kxh9/c2/Rn0a7P5nCh6VeMJp2wKQwijjiSKSbFrKdDUGaQoy
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:53.0708 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c4f5516-018d-4e01-e276-08df579ed0fb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8756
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

Representor matching in mlx5 driver is based on physical port name
(phys_port_name) reported by Linux kernel.
Port type and its location in the topology was derived from this name.
It is available only on representor netdevs.

As a result, when embedded switch is shared by netdevs
based on real VFs/SFs mlx5 driver is unable to deduce port's type.
As a replacement, flavour of a devlink port related to netdev
can be used.

This patch adds parsing of IFLA_DEVLINK_PORT attribute
to mlx5_netdev_info_get(). This info will be used in follow up patches
to query devlink port info.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/linux/meson.build |  2 +
 drivers/common/mlx5/linux/mlx5_nl.c   | 67 ++++++++++++++++++++++++++-
 drivers/common/mlx5/linux/mlx5_nl.h   | 17 +++++++
 3 files changed, 85 insertions(+), 1 deletion(-)

diff --git a/drivers/common/mlx5/linux/meson.build b/drivers/common/mlx5/linux/meson.build
index f910844338..c61fe97073 100644
--- a/drivers/common/mlx5/linux/meson.build
+++ b/drivers/common/mlx5/linux/meson.build
@@ -158,6 +158,8 @@ has_sym_args = [
             'IFLA_PARENT_DEV_NAME' ],
         [ 'HAVE_IFLA_PARENT_DEV_BUS_NAME', 'linux/if_link.h',
             'IFLA_PARENT_DEV_BUS_NAME' ],
+        [ 'HAVE_IFLA_DEVLINK_PORT', 'linux/if_link.h',
+            'IFLA_DEVLINK_PORT' ],
         [ 'HAVE_RDMA_NL_NLDEV', 'rdma/rdma_netlink.h',
             'RDMA_NL_NLDEV' ],
         [ 'HAVE_RDMA_NLDEV_CMD_GET', 'rdma/rdma_netlink.h',
diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index fcee43de5a..bcec64cc4f 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -119,6 +119,9 @@
 #ifndef HAVE_IFLA_PARENT_DEV_BUS_NAME
 #define IFLA_PARENT_DEV_BUS_NAME 57
 #endif
+#ifndef HAVE_IFLA_DEVLINK_PORT
+#define IFLA_DEVLINK_PORT 62
+#endif
 
 /*
  * Some Devlink defines may be missed in old kernel versions,
@@ -1385,6 +1388,64 @@ mlx5_nl_portnum(int nl, const char *name, struct mlx5_dev_info *dev_info)
 	return mlx5_dev_info_set_portnum(name, dev_info, &data);
 }
 
+static inline bool
+nla_ok(const struct nlattr *nla, const ssize_t len)
+{
+	return len >= NLA_HDRLEN &&
+	       nla->nla_len >= NLA_HDRLEN &&
+	       nla->nla_len <= len;
+}
+
+static inline struct nlattr *
+nla_next(struct nlattr *nla, ssize_t *len)
+{
+	ptrdiff_t off = NLA_ALIGN(nla->nla_len);
+
+	*len -= off;
+	return RTE_PTR_ADD(nla, off);
+}
+
+static void
+parse_ifla_devlink_port(void *payload, ssize_t len, struct mlx5_netdev_info *info)
+{
+	struct nlattr *nla = payload;
+	uint32_t *val;
+	size_t payload_len;
+	char *src;
+
+	while (nla_ok(nla, len)) {
+		payload_len = nla->nla_len - NLA_HDRLEN;
+
+		switch (nla->nla_type & NLA_TYPE_MASK) {
+		case DEVLINK_ATTR_BUS_NAME:
+			if (payload_len > 0 && payload_len < MLX5_NETDEV_INFO_NAME_MAX) {
+				src = RTE_PTR_ADD(nla, NLA_HDRLEN);
+				memcpy(info->devlink_port_bus_name, src, payload_len);
+				info->devlink_port_bus_name[payload_len] = 0;
+				info->flags |= MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_BUS_NAME;
+			}
+			break;
+		case DEVLINK_ATTR_DEV_NAME:
+			if (payload_len > 0 && payload_len < MLX5_NETDEV_INFO_NAME_MAX) {
+				src = RTE_PTR_ADD(nla, NLA_HDRLEN);
+				memcpy(info->devlink_port_dev_name, src, payload_len);
+				info->devlink_port_dev_name[payload_len] = 0;
+				info->flags |= MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_DEV_NAME;
+			}
+			break;
+		case DEVLINK_ATTR_PORT_INDEX:
+			if (payload_len < sizeof(uint32_t))
+				break;
+			val = RTE_PTR_ADD(nla, NLA_HDRLEN);
+			info->devlink_port_index = *val;
+			info->flags |= MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_INDEX;
+			break;
+		}
+
+		nla = nla_next(nla, &len);
+	}
+}
+
 static int
 mlx5_nl_netdev_info_cb(struct nlmsghdr *nh, void *arg)
 {
@@ -1409,7 +1470,7 @@ mlx5_nl_netdev_info_cb(struct nlmsghdr *nh, void *arg)
 		void *payload = RTA_DATA(ra);
 		unsigned int i;
 
-		switch (ra->rta_type) {
+		switch (ra->rta_type & NLA_TYPE_MASK) {
 		case IFLA_NUM_VF:
 			if (RTA_PAYLOAD(ra) < sizeof(uint32_t))
 				goto error;
@@ -1451,6 +1512,10 @@ mlx5_nl_netdev_info_cb(struct nlmsghdr *nh, void *arg)
 				info.flags |= MLX5_NETDEV_INFO_FLAG_PARENT_DEV_BUS_NAME;
 			}
 			break;
+		case IFLA_DEVLINK_PORT:
+			payload_len = RTA_PAYLOAD(ra);
+			parse_ifla_devlink_port(payload, payload_len, &info);
+			break;
 		}
 	}
 	*out = info;
diff --git a/drivers/common/mlx5/linux/mlx5_nl.h b/drivers/common/mlx5/linux/mlx5_nl.h
index 32005c4d79..ed4b195173 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.h
+++ b/drivers/common/mlx5/linux/mlx5_nl.h
@@ -62,11 +62,17 @@ struct mlx5_nl_port_info {
 /* Maximum length of parent device bus name. */
 #define MLX5_PARENT_DEV_BUS_NAME_MAX 128
 
+/* Maximum length of a name stored inside netdev info */
+#define MLX5_NETDEV_INFO_NAME_MAX 128
+
 #define MLX5_NETDEV_INFO_FLAG_NUM_VF RTE_BIT32(0)
 #define MLX5_NETDEV_INFO_FLAG_PHYS_PORT_NAME RTE_BIT32(1)
 #define MLX5_NETDEV_INFO_FLAG_PHYS_SWITCH_ID RTE_BIT32(2)
 #define MLX5_NETDEV_INFO_FLAG_PARENT_DEV_NAME RTE_BIT32(3)
 #define MLX5_NETDEV_INFO_FLAG_PARENT_DEV_BUS_NAME RTE_BIT32(4)
+#define MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_BUS_NAME RTE_BIT32(5)
+#define MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_DEV_NAME RTE_BIT32(6)
+#define MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_INDEX RTE_BIT32(7)
 
 struct mlx5_netdev_info {
 	unsigned int ifindex; /* [in] */
@@ -76,8 +82,19 @@ struct mlx5_netdev_info {
 	uint64_t phys_switch_id; /* [out] */
 	char parent_dev_name[MLX5_PARENT_DEV_NAME_MAX]; /* [out] */
 	char parent_dev_bus_name[MLX5_PARENT_DEV_BUS_NAME_MAX]; /* [out] */
+	char devlink_port_bus_name[MLX5_NETDEV_INFO_NAME_MAX]; /* [out] */
+	char devlink_port_dev_name[MLX5_NETDEV_INFO_NAME_MAX]; /* [out] */
+	uint32_t devlink_port_index; /* [out] */
 };
 
+static inline bool
+mlx5_netdev_info_has_devlink_port(struct mlx5_netdev_info *info)
+{
+	return (info->flags & MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_BUS_NAME) &&
+	       (info->flags & MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_DEV_NAME) &&
+	       (info->flags & MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_INDEX);
+}
+
 __rte_internal
 int mlx5_nl_init(int protocol, int groups);
 __rte_internal
-- 
2.43.0

