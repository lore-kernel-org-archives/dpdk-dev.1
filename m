Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2CF606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i0ykLbUr
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3194A427A8;
	Fri, 11 Dec 2026 16:52:43 +0100 (CET)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012001.outbound.protection.outlook.com [52.101.48.1])
 by mails.dpdk.org (Postfix) with ESMTPS id 353304278B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:52:42 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LGWDR+jt1MNamLhYkkJAfFN880aLXxynkXAVuRRqCGq1oBNj1Q0ZjhGMBaCt4qgbXr8PluLffU11pMrWxYg3b3YdMm8ppnZJXd1xlxdFhCwxL0Tt1b8ALC6Qs0FTYlIh1AibYl2qJ65N/TEzc4E7IryL1K7Hh2mmsHBO1Vp2veGBlKbC5RVmUS/t0/E1uh8hhMgs9IcoYEU4UTvHZGp87d/A+px1n8PDNFM0zd8bH3sJn97Zz9hv7IrD3omAwVeFi7VKGNLusaMr2alqPzyImokDotdpDpo2wt0O/qq9HK/B+nLaPhyvWlx/PU6SbaQCShC3MTjZ7i7lVQhQyVE0GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sXaEUwu4afNxHV6maikO8XJuIX+Cp6cXcp29/+Ujw8o=;
 b=JkGNc9f9xc126JLm9hdc68Kh19bsRJSPRhqP5PUO06R+gPELWhN3Px2LqKoW1O5Q2CzRB/rPLKn+puTtfp3yBGxiSndpOGbbw+MSWIQ1+MN9oCaWmRp6ewwFfSmOnHs8PDyCKyNilg4oPEMrLo/WS7kp1S+CcjphetCnipPuk7Pj7hUBt4HSTS4AIKOj2hA75ziPXrxPeiMD7HyNkeG5aEAOeiNRpTON2nNOCN+WvkWfVIz+/ol1DiuQ/u+d7DpmDxDZ0/LaqDSItoY290EAQq8t58TD5QHOqdOhVuJ18Qv7Te1mI/SMQZ3lqedWNyNbImL+R2+2/lDc9mTb9Dvekg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sXaEUwu4afNxHV6maikO8XJuIX+Cp6cXcp29/+Ujw8o=;
 b=i0ykLbUrLYN3D121YjWEDnS3aAAuA2QYPGjb1u6RnGHL2YyqKVruuMFPT42pvIlrCg9jXcDgGLiwbboVZ3cBeNos2p3cuzvKG/PZ+XfS/5S3dglut9m0D20jMuJuEDNEVCk1FWHnoGSgBpDSYIgs2cp+U1SOlO/QWyHP8D2Muv6skqCKUx68XeaV+VFTenyCy6pK0AfSH3/ULQKPY/s3uuhiTsEVMNmyWBPneye0sYFPTKdNUckcirXZEh08cyopS6Oja6qfRhtiKvs3nrQsOPKb1YvRSdIkuKVz0dDvwHT9+taU0+Ec3pjOYQHdwJwWG1xUaCbntqkaak2DRSBWSw==
Received: from PH7PR17CA0018.namprd17.prod.outlook.com (2603:10b6:510:324::9)
 by SA1PR12MB9248.namprd12.prod.outlook.com (2603:10b6:806:3a3::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:52:33 +0000
Received: from BY1PEPF00026958.namprd05.prod.outlook.com
 (2603:10b6:510:324:cafe::6b) by PH7PR17CA0018.outlook.office365.com
 (2603:10b6:510:324::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:52:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF00026958.mail.protection.outlook.com (10.167.244.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:32 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:04 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:02 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 01/13] common/mlx5: rework IB port number query
Date: Fri, 11 Dec 2026 16:51:29 +0100
Message-ID: <20261211155142.2761810-2-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026958:EE_|SA1PR12MB9248:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a0e3c8d-69c0-4f6e-44e6-08df579ec460
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|261026140227099003|10067099003|56012099006|261021123027099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 4M6g/E0xMCrfmGHaxOZTHGabbsCTqgKyh2xomVTQLxw2X+Y6Uhoy5rXXnCT1l95sOQMXzpHemM2mfj5J3vdzyieAaf4v+qX3Z7dGp63HWoKljb4GeJVtkrFEG+q/KWNIeGiNf7ETNgcTydls282fljcDmKGD+WF7/MZ7C1mh6oKVAtg/VdvD4hvr/dTvM3Si9FvVBXYNsxwpKAZQS4YGPTqgGLMEt0QE8r1FZnNyFF6uLLVwRKsfgB0sxSdOJWMDteuQLhgEHDhCsh3HPL6j686aqUFIyEnvOt2jOprGX3hoKjcJen3VmEk78tlvIgkEYnxm7+R26XdlyIsAmK/OWkUzxwznq/6Pxvjf5YVhejkKLGM+TXCxu/DikeTV/KCblmraeRroXXI9x6R7MCppGjq+O+3oY2bih9ZhiYrbXYavq1RR2lvouzg3D7ZzGE8wn1tiQKEUYKD1PU1SpsSESd5/RzOWlZFicf7JYcGsoA1/IeQcfb7InOY9oE+LMf71IlhCxvoBy0nZrP1T8dJfKVQKsg+D8iDcs4I2I1oxJjRmetfSxt80Da1IDC8QH8D6RZi5sI6KEzSZ++y3BVAfpnjFWwdB6e0Ehrle5QzyDRPJPEK4KJUhTQpeksFn7NlzFIHU0nTB4X5QBLUli3Bm3it4AM+GUOlb4a4aI9G+SIFrYIUUmWxH4d+aNZfnox/2k4RfkBrbfp4Fze7aQ0DQ8w==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(261026140227099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +ZxDdJJC101jH5b7CyTAVqYXrWANfUx54n8mxdJXywi0mdGCJPZVUREatuhOUJZkyCArYhOt1f3Y+bhj9SaVe/sX2goZvMwelqOHvj+qu34CqLWtX10bSqh+IVcbp2I/zw4OuN7n7dNytzuH0cXt+DaTzi1hWzaH3Av2zX9pSVScjO4c7M2eatlDLqodsR+riHQdQxkmRNi/41paGekF5o/VaPgDK2ZAp0L2X8fLb6Kl8UnyXzoQhcSpk1GvyI3dLvWxQfMftdaNJKHRjEN7Z7GJ+jNi8VUpyC7zLz1hD205523Hgx/AnzcPh+XkzsRozJRUZ98WzIWQ7m1+9gTIMf+8vWqNLGiHtJiYc6PazHYCbyc9DEtX1NxjEvGWd0auzz1dBAel/vNfIZgqMcwh9wiS+ihUod+qod92LunZXywx7lhOROAIoFsKss1MtZPe
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:32.0618 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a0e3c8d-69c0-4f6e-44e6-08df579ec460
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026958.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9248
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

mlx5_nl_portnum() function currently requires that
IB port to netdev info cache (mlx5_dev_info) is always provided.
Rework this function:

- Allow calling mlx5_nl_portnum() without cache.
- Extract cache fetch/update logic into separate functions.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/linux/mlx5_nl.c | 79 ++++++++++++++++++++---------
 1 file changed, 54 insertions(+), 25 deletions(-)

diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index cc33a9231f..c0afbc1d74 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -1275,15 +1275,60 @@ mlx5_nl_port_state(int nl, const char *name, uint32_t pindex, struct mlx5_dev_in
 	return (int)data.state;
 }
 
+static unsigned int
+mlx5_dev_info_get_portnum(const char *ibname, struct mlx5_dev_info *dev_info)
+{
+	if (dev_info == NULL ||
+	    !dev_info->probe_opt ||
+	    dev_info->port_num == 0 ||
+	    strcmp(ibname, dev_info->ibname) != 0)
+		return 0;
+
+	return dev_info->port_num;
+}
+
+static unsigned int
+mlx5_dev_info_set_portnum(const char *ibname,
+			  struct mlx5_dev_info *dev_info,
+			  const struct mlx5_nl_port_info *data)
+{
+	size_t size;
+
+	/* If cache is not available or probe optimization is not enabled, just return portnum. */
+	if (dev_info == NULL || !dev_info->probe_opt)
+		return data->portnum;
+
+	MLX5_ASSERT(data->flags & MLX5_NL_CMD_GET_IB_NAME);
+	MLX5_ASSERT(data->flags & MLX5_NL_CMD_GET_IB_INDEX);
+	MLX5_ASSERT(data->flags & MLX5_NL_CMD_GET_PORT_INDEX);
+	MLX5_ASSERT(strlen(dev_info->ibname) == 0);
+
+	dev_info->port_num = data->portnum;
+	dev_info->ibindex = data->ibindex;
+	snprintf(dev_info->ibname, MLX5_FS_NAME_MAX, "%s", ibname);
+	if (data->portnum > 1) {
+		size = (data->portnum + 1) * sizeof(struct mlx5_port_nl_info);
+		dev_info->port_info = mlx5_malloc(MLX5_MEM_ZERO | MLX5_MEM_RTE, size,
+						  RTE_CACHE_LINE_SIZE,
+						  SOCKET_ID_ANY);
+		if (dev_info->port_info == NULL) {
+			memset(dev_info, 0, sizeof(*dev_info));
+			rte_errno = ENOMEM;
+			return 0;
+		}
+	}
+	return data->portnum;
+}
+
 /**
  * Get the number of physical ports of given IB device.
  *
- * @param nl
+ * @param[in] nl
  *   Netlink socket of the RDMA kind (NETLINK_RDMA).
  * @param[in] name
  *   IB device name.
- * @param[in] dev_info
- *   Cached mlx5 device info.
+ * @param[in,out] dev_info
+ *   Cached mlx5 device info. If NULL, netlink query is done and caching is skipped.
  *
  * @return
  *   A valid (nonzero) number of ports on success, 0 otherwise
@@ -1306,11 +1351,12 @@ mlx5_nl_portnum(int nl, const char *name, struct mlx5_dev_info *dev_info)
 		.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK | NLM_F_DUMP,
 	};
 	uint32_t sn = MLX5_NL_SN_GENERATE;
-	int ret, size;
+	unsigned int portnum;
+	int ret;
 
-	if (dev_info->probe_opt && dev_info->port_num &&
-	    !strcmp(name, dev_info->ibname))
-		return dev_info->port_num;
+	portnum = mlx5_dev_info_get_portnum(name, dev_info);
+	if (portnum > 0)
+		return portnum;
 
 	ret = mlx5_nl_send(nl, &req, sn);
 	if (ret < 0)
@@ -1328,24 +1374,7 @@ mlx5_nl_portnum(int nl, const char *name, struct mlx5_dev_info *dev_info)
 		rte_errno = EINVAL;
 		return 0;
 	}
-	if (!dev_info->probe_opt)
-		return data.portnum;
-	MLX5_ASSERT(!strlen(dev_info->ibname));
-	dev_info->port_num = data.portnum;
-	dev_info->ibindex = data.ibindex;
-	snprintf(dev_info->ibname, MLX5_FS_NAME_MAX, "%s", name);
-	if (data.portnum > 1) {
-		size = (data.portnum + 1) * sizeof(struct mlx5_port_nl_info);
-		dev_info->port_info = mlx5_malloc(MLX5_MEM_ZERO | MLX5_MEM_RTE, size,
-						  RTE_CACHE_LINE_SIZE,
-						  SOCKET_ID_ANY);
-		if (dev_info->port_info == NULL) {
-			memset(dev_info, 0, sizeof(*dev_info));
-			rte_errno = ENOMEM;
-			return 0;
-		}
-	}
-	return data.portnum;
+	return mlx5_dev_info_set_portnum(name, dev_info, &data);
 }
 
 /**
-- 
2.43.0

