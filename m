Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AD6606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gC+xkyq8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 269574278F;
	Fri, 11 Dec 2026 16:53:01 +0100 (CET)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012015.outbound.protection.outlook.com
 [40.93.195.15]) by mails.dpdk.org (Postfix) with ESMTPS id E17794279C
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:52:58 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FMFlvw2gb+qrkvrMRBjKeXJs0Zited7T4nrkTIwXV+1btDoLvtD9KhRF9dXu/6G9U2iyRBYnrZrHT71LFUOV4j+rlBYxlA1kc6tqccIdl3hYjSgXW1rbiA8Z9nJasFiI14czppIqWIXjLeIutk7X+wEC8A9AjuZ5R4XqIp/dPJc+0JhrR8baxV7ldpvJSODWRCv12+BEgarEn5HMcIyrfSvZNM+Iw9vTgvQVOJhsdv1IqDASskUUGMLA7mC8dGtfmEv703vch9NfQUjRARgQQRfqFNyeMeUGN3L64tKuic24sOeb8jVOnnOg7gxo80QNxrXSKvra/4mB1wT/7vSWZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mI+pB1DKUXu3femhIft1gJzivmsy5dAMWZeALLjNBpU=;
 b=tMcL/Bv5i4sbmze8CVmSVeN5+dr5CKGQ92hnVMj3huPWLlhNpAv98wjEPDKz69Q9zjZqWpp69tqW+yPRrc9xPhtdYAH6iwOExG16Fucb/VdksaP9/f2Ny6Ub4xLkOcViwvC3v8INMZeVH9km1UMezdBXFIXSkjNr1pUG0Ah34mkhIeKNEcM9OX/TvBNhd5rLA3i2JQzw+fx/uWDOJDz9JaT7G3a9zYTNY0Hp7Z343tmJse0j4O1gm7/0PoPeLKn6au1P3tGvDTpJrd3gXMdKRlYH3d3swaC1BuTFJXaV7H9YuWyORzRDEYqdCmV5+peCroHS24t2BVupgo5zoKwABw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mI+pB1DKUXu3femhIft1gJzivmsy5dAMWZeALLjNBpU=;
 b=gC+xkyq8dlAk95PD8lSlgX/ARw1V5hU2mj7XsszOkX0bZJvx23gU0P4M6VD2EVFEuTn0TAuAhrwHkP6Bx+8pxyn1p+x5OGbl5+sET5m6mhqZ1VnI1SFzKV3dOKKy0k5urieygc0KD22BX9h1KGWiVBWywYhfpuY6p16Q80+q7vufzvK464BzOp3fBQf9s6PogvE8lN+Xc9e7ZwaGmkrd1nIfseABk5Np6FWhdALW7FVzWp06WT+SXKN563R7BlYTn/gu+K10nBQHYFcQ66h30Pkd0wetxXrjq39OIyBrTHl0n+biw3b3xnLeZrV1q8ol+7xyt1Ej4gchnTPl1MlZJA==
Received: from BLAP220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::7)
 by SN7PR12MB7450.namprd12.prod.outlook.com (2603:10b6:806:29a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 15:52:39 +0000
Received: from IA0PEPF00000043.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::63) by BLAP220CA0002.outlook.office365.com
 (2603:10b6:208:32c::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 15:52:38 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:10 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:07 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 03/13] common/mlx5: separate netdev info from switch info
Date: Fri, 11 Dec 2026 16:51:31 +0100
Message-ID: <20261211155142.2761810-4-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000043:EE_|SN7PR12MB7450:EE_
X-MS-Office365-Filtering-Correlation-Id: 555bbbc6-0d23-47a4-daa3-08df579ec848
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|10067099003|261021135927099003|261022113327099003|261022075727099003|261026140227099003|261022115727099003|261026135527099003|261026130827099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261021133027099003|261102123227099003|261009223027099003|261022105027099003|261021130227099003;
X-Microsoft-Antispam-Message-Info: sIOagBFU6w7XS902YbhxTuH5vxqCeOmlRjWFECH8zlQrCRCwAXFdkJPvwAs4irLZE4SoBmrqtaVRxzM/i+M6zk88d8McNZxHUesIwugRUfDKf4czvZFQBNnTpcovT9tMPo2/JVe9YxTocOkD2FLt+GEh3ivqrZzk0a9H7svB+QHyXfdVmxZlJF3jCGx/deupZTJD0hR0+xwkJl//Qm6Rmjl7xtiQFtqQqREmMxiS51B0b5iMPNnBnz3WS1TEwvxt1/0uzTgQ7Pukwqo39Rjpwljl9Cn78IjoCGWiuigOgmiJNV1MLiTNOZcV44/tYPTjXiJ0TDhoWxJk9IUV3h5nb8lGnalHw6YLUeU8QVGOIN5UoDM5rU6LDvwgLHxBQrXY21CiMaimGg+T2pTObmQu+FPoz2H++DvFlKRy8Td99rr8j1uCMxlseQs3k9TDs2e9nMipRHSqFKMR079iSf3xfNQXga2dMdRIhdmohoDQB9l1hvDPzU5qvH9uwSlGBpTCy7p22SdrvUg+2w6JApao68sfLW3qUV1oal1hr9KCxd0EEjI3P8J3EkBH6Otlx5gzv6gLoAN4QD50XcK/aihJ9Xake380jmns0XcLCY5juRaOSCQC4PSZvtZQznalEJtzciUbzDEc4t4SZDsjH3sq5p8YTzyyvMO1iQ7m6bz6sCKElVuLGEQcnWI+mkrlKsfjXBu/hcp9zwQ5/QBD6L3b+A==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(261021135927099003)(261022113327099003)(261022075727099003)(261026140227099003)(261022115727099003)(261026135527099003)(261026130827099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261021133027099003)(261102123227099003)(261009223027099003)(261022105027099003)(261021130227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nDhHDlieIiBwSj3QPr0tKURGiaz0MVbrg0JPXy3jqQAXzpjqzVBFTpu96TH1AimTEDeWs1+oZHoseHDYN3/1y2YQk8aMNVWJRflwinfIQ0t+VFXNr9ZMR3Z2svGmxxmvwgPyVOdgPNDVzDcT/xMSNyUpZik6Nh8/5LPM/H+JVsrnTYoFu8OYB1CVtnlQOm1OkmKQlQ2oTnqNkbO76dXrvCI4wH90Jablvvz37nfA2R8qVXciCZX8Xj2rRG9Xvh3G3BqizN3RfffzHqAiUfKvk8PAfPsHYEmfM2qiQpQFQrDX1ko2ujPMitAnUmVsVDUA2p/02RXtnTwrnqpdms8Wa5t9t5vo2NIM5nWWB0lC5/HBjwFpGDFYIKhtCciCujmrTHuNGogh1frWWoGBi7CNalRvKOy1Bzt5afa5SR6G3BlPvcpcD8wvvPlnCxnrc1yp
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:38.4860 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 555bbbc6-0d23-47a4-daa3-08df579ec848
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000043.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7450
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

mlx5_nl_switch_info() is used to query information
about the Linux netdev relevant for NICs with embedded switch.
It calls and parses data from netlink directly.

Rework this function to allow more generic netlink calls
about Linux netdevs. Netlink call is moved to dedicated
function, mlx5_nl_netdev_info_get(), parametrized by ifindex.
Switch info is then filled in from returned netdev info.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/linux/mlx5_nl.c | 236 +++++++++++++++-------------
 drivers/common/mlx5/linux/mlx5_nl.h |  17 ++
 2 files changed, 143 insertions(+), 110 deletions(-)

diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index f4c342c357..c784c36b49 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -32,8 +32,6 @@
 #define MLX5_SEND_BUF_SIZE 32768
 /* Receive buffer size for the Netlink socket */
 #define MLX5_RECV_BUF_SIZE 32768
-/* Maximal physical port name length. */
-#define MLX5_PHYS_PORT_NAME_MAX 128
 
 /** Parameters of VLAN devices created by driver. */
 #define MLX5_VMWA_VLAN_DEVICE_PFX "evmlx"
@@ -1381,6 +1379,111 @@ mlx5_nl_portnum(int nl, const char *name, struct mlx5_dev_info *dev_info)
 	return mlx5_dev_info_set_portnum(name, dev_info, &data);
 }
 
+static int
+mlx5_nl_netdev_info_cb(struct nlmsghdr *nh, void *arg)
+{
+	struct mlx5_netdev_info *out = arg;
+	struct mlx5_netdev_info info;
+	struct rtattr *ra;
+	int payload_len;
+	int off;
+	int len;
+
+	if (nh->nlmsg_type != RTM_NEWLINK)
+		goto error;
+
+	memset(&info, 0, sizeof(info));
+	info.ifindex = out->ifindex;
+
+	off = NLMSG_LENGTH(sizeof(struct ifinfomsg));
+	len = nh->nlmsg_len - off;
+	for (ra = RTE_PTR_ADD(nh, off);
+	     RTA_OK(ra, len);
+	     ra = RTA_NEXT(ra, len)) {
+		void *payload = RTA_DATA(ra);
+		unsigned int i;
+
+		switch (ra->rta_type) {
+		case IFLA_NUM_VF:
+			if (RTA_PAYLOAD(ra) < sizeof(uint32_t))
+				goto error;
+			info.num_vf = *(uint32_t *)payload;
+			info.flags |= MLX5_NETDEV_INFO_FLAG_NUM_VF;
+			break;
+		case IFLA_PHYS_PORT_NAME:
+			payload_len = RTA_PAYLOAD(ra);
+			/* Some kernels do not pad attributes with zero. */
+			if (payload_len > 0 && payload_len < MLX5_PHYS_PORT_NAME_MAX) {
+				memcpy(info.phys_port_name, payload, payload_len);
+				info.phys_port_name[payload_len] = '\0';
+				info.flags |= MLX5_NETDEV_INFO_FLAG_PHYS_PORT_NAME;
+			}
+			break;
+		case IFLA_PHYS_SWITCH_ID:
+			info.phys_switch_id = 0;
+			for (i = 0; i < RTA_PAYLOAD(ra); ++i) {
+				info.phys_switch_id <<= 8;
+				info.phys_switch_id |= ((uint8_t *)payload)[i];
+			}
+			info.flags |= MLX5_NETDEV_INFO_FLAG_PHYS_SWITCH_ID;
+			break;
+		}
+	}
+	*out = info;
+	return 0;
+error:
+	rte_errno = EINVAL;
+	return -rte_errno;
+}
+
+/**
+ * Query Linux netdev information through netlink.
+ *
+ * Information is queried only for a single interface, selected by ifindex field
+ * in @p info. flags field in @p info will be a bitmap of MLX5_NETDEV_INFO_FLAG_* flags.
+ * Each flag denotes that related field's value was returned by the kernel and can be used.
+ *
+ * @param[in] nl
+ *   Netlink socket file descriptor. Must be opened for NETLINK_ROUTE family.
+ * @param[in,out] info
+ *   Pointer to structure with netdev information.
+ *
+ * @return
+ *   0 on success, a negative errno value otherwise and rte_errno is set.
+ */
+int
+mlx5_nl_netdev_info_get(int nl, struct mlx5_netdev_info *info)
+{
+	struct {
+		struct nlmsghdr nh;
+		struct ifinfomsg info;
+		struct rtattr rta;
+		uint32_t extmask;
+	} req = {
+		.nh = {
+			.nlmsg_len = NLMSG_LENGTH(sizeof(req.info) + RTA_LENGTH(sizeof(uint32_t))),
+			.nlmsg_type = RTM_GETLINK,
+			.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK,
+		},
+		.info = {
+			.ifi_family = AF_UNSPEC,
+			.ifi_index = info->ifindex,
+		},
+		.rta = {
+			.rta_type = IFLA_EXT_MASK,
+			.rta_len = RTA_LENGTH(sizeof(int32_t)),
+		},
+		.extmask = RTE_LE32(1),
+	};
+	uint32_t sn = MLX5_NL_SN_GENERATE;
+	int ret;
+
+	ret = mlx5_nl_send(nl, &req.nh, sn);
+	if (ret >= 0)
+		ret = mlx5_nl_recv(nl, sn, mlx5_nl_netdev_info_cb, info);
+	return ret;
+}
+
 /**
  * Analyze gathered port parameters via Netlink to recognize master
  * and representor devices for E-Switch configuration.
@@ -1434,88 +1537,6 @@ mlx5_nl_check_switch_info(bool num_vf_set,
 	}
 }
 
-/**
- * Process switch information from Netlink message.
- *
- * @param nh
- *   Pointer to Netlink message header.
- * @param arg
- *   Opaque data pointer for this callback.
- *
- * @return
- *   0 on success, a negative errno value otherwise and rte_errno is set.
- */
-static int
-mlx5_nl_switch_info_cb(struct nlmsghdr *nh, void *arg)
-{
-	struct mlx5_switch_info info = {
-		.master = 0,
-		.representor = 0,
-		.name_type = MLX5_PHYS_PORT_NAME_TYPE_NOTSET,
-		.port_name = 0,
-		.switch_id = 0,
-	};
-	size_t off = NLMSG_LENGTH(sizeof(struct ifinfomsg));
-	bool switch_id_set = false;
-	bool num_vf_set = false;
-	int len;
-
-	if (nh->nlmsg_type != RTM_NEWLINK)
-		goto error;
-	while (off < nh->nlmsg_len) {
-		struct rtattr *ra = (void *)((uintptr_t)nh + off);
-		void *payload = RTA_DATA(ra);
-		unsigned int i;
-
-		if (ra->rta_len > nh->nlmsg_len - off)
-			goto error;
-		switch (ra->rta_type) {
-		case IFLA_NUM_VF:
-			num_vf_set = true;
-			break;
-		case IFLA_PHYS_PORT_NAME:
-			len = RTA_PAYLOAD(ra);
-			/* Some kernels do not pad attributes with zero. */
-			if (len > 0 && len < MLX5_PHYS_PORT_NAME_MAX) {
-				char name[MLX5_PHYS_PORT_NAME_MAX];
-
-				/*
-				 * We can't just patch the message with padding
-				 * zero - it might corrupt the following items
-				 * in the message, we have to copy the string
-				 * by attribute length and pad the copied one.
-				 */
-				memcpy(name, payload, len);
-				name[len] = 0;
-				mlx5_translate_port_name(name, &info);
-			} else {
-				info.name_type =
-					MLX5_PHYS_PORT_NAME_TYPE_UNKNOWN;
-			}
-			break;
-		case IFLA_PHYS_SWITCH_ID:
-			info.switch_id = 0;
-			for (i = 0; i < RTA_PAYLOAD(ra); ++i) {
-				info.switch_id <<= 8;
-				info.switch_id |= ((uint8_t *)payload)[i];
-			}
-			switch_id_set = true;
-			break;
-		}
-		off += RTA_ALIGN(ra->rta_len);
-	}
-	if (switch_id_set) {
-		/* We have some E-Switch configuration. */
-		mlx5_nl_check_switch_info(num_vf_set, &info);
-	}
-	MLX5_ASSERT(!(info.master && info.representor));
-	memcpy(arg, &info, sizeof(info));
-	return 0;
-error:
-	rte_errno = EINVAL;
-	return -rte_errno;
-}
-
 /**
  * Get switch information associated with network interface.
  *
@@ -1534,35 +1555,30 @@ int
 mlx5_nl_switch_info(int nl, unsigned int ifindex,
 		    struct mlx5_switch_info *info)
 {
-	struct {
-		struct nlmsghdr nh;
-		struct ifinfomsg info;
-		struct rtattr rta;
-		uint32_t extmask;
-	} req = {
-		.nh = {
-			.nlmsg_len = NLMSG_LENGTH
-					(sizeof(req.info) +
-					 RTA_LENGTH(sizeof(uint32_t))),
-			.nlmsg_type = RTM_GETLINK,
-			.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK,
-		},
-		.info = {
-			.ifi_family = AF_UNSPEC,
-			.ifi_index = ifindex,
-		},
-		.rta = {
-			.rta_type = IFLA_EXT_MASK,
-			.rta_len = RTA_LENGTH(sizeof(int32_t)),
-		},
-		.extmask = RTE_LE32(1),
+	struct mlx5_netdev_info netdev_info = {
+		.ifindex = ifindex,
 	};
-	uint32_t sn = MLX5_NL_SN_GENERATE;
+	bool num_vf_set;
 	int ret;
 
-	ret = mlx5_nl_send(nl, &req.nh, sn);
-	if (ret >= 0)
-		ret = mlx5_nl_recv(nl, sn, mlx5_nl_switch_info_cb, info);
+	ret = mlx5_nl_netdev_info_get(nl, &netdev_info);
+	if (ret < 0)
+		return ret;
+
+	memset(info, 0, sizeof(*info));
+
+	if (netdev_info.flags & MLX5_NETDEV_INFO_FLAG_PHYS_PORT_NAME)
+		mlx5_translate_port_name(netdev_info.phys_port_name, info);
+	else
+		info->name_type = MLX5_PHYS_PORT_NAME_TYPE_NOTSET;
+
+	num_vf_set = !!(netdev_info.flags & MLX5_NETDEV_INFO_FLAG_NUM_VF);
+
+	if (netdev_info.flags & MLX5_NETDEV_INFO_FLAG_PHYS_SWITCH_ID) {
+		info->switch_id = netdev_info.phys_switch_id;
+		mlx5_nl_check_switch_info(num_vf_set, info);
+	}
+
 	if (info->master && info->representor) {
 		DRV_LOG(ERR, "ifindex %u device is recognized as master"
 			     " and as representor", ifindex);
diff --git a/drivers/common/mlx5/linux/mlx5_nl.h b/drivers/common/mlx5/linux/mlx5_nl.h
index d1c0c92e1e..dcc0b755d8 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.h
+++ b/drivers/common/mlx5/linux/mlx5_nl.h
@@ -53,6 +53,21 @@ struct mlx5_nl_port_info {
 #define MLX5_NL_RDMA_NETDEV_ATTACH_EVENT (1)
 #define MLX5_NL_RDMA_NETDEV_DETACH_EVENT (2)
 
+/* Maximal physical port name length. */
+#define MLX5_PHYS_PORT_NAME_MAX 128
+
+#define MLX5_NETDEV_INFO_FLAG_NUM_VF RTE_BIT32(0)
+#define MLX5_NETDEV_INFO_FLAG_PHYS_PORT_NAME RTE_BIT32(1)
+#define MLX5_NETDEV_INFO_FLAG_PHYS_SWITCH_ID RTE_BIT32(2)
+
+struct mlx5_netdev_info {
+	unsigned int ifindex; /* [in] */
+	uint32_t flags; /* [out] */
+	uint32_t num_vf; /* [out] */
+	char phys_port_name[MLX5_PHYS_PORT_NAME_MAX]; /* [out] */
+	uint64_t phys_switch_id; /* [out] */
+};
+
 __rte_internal
 int mlx5_nl_init(int protocol, int groups);
 __rte_internal
@@ -117,4 +132,6 @@ int mlx5_nl_rdma_monitor_cap_get(int nl, uint8_t *cap);
 __rte_internal
 int mlx5_nl_get_mtu_bounds(int nl, unsigned int ifindex, uint16_t *min_mtu, uint16_t *max_mtu);
 
+int mlx5_nl_netdev_info_get(int nl, struct mlx5_netdev_info *info);
+
 #endif /* RTE_PMD_MLX5_NL_H_ */
-- 
2.43.0

