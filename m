Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61413606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=je73PT8i
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7EE9D427E1;
	Fri, 11 Dec 2026 16:53:05 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013006.outbound.protection.outlook.com
 [40.93.201.6]) by mails.dpdk.org (Postfix) with ESMTPS id C7CC6427C9
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:53:02 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TtQbYrGbTu0c1ZW/knKThFtuXYgDeRyiRCp81VJJcpcO6+uiJ8iH7NGL/1m4KzelsUtnBjHY+6t3ORKlgGxNYtuVtyyTom6XmlwhvyRyQPc33RAPMoIt5Mz6X2BwfX+Uzl4TKXQPVSV8rd8Losi0PUniI8H5Bq9wOVxaQysFsSiIAsChv1oNMH04dAQ3fJrIbE0RWsNBPcAABkeSaC45WKaOjhHUbVZmnZVBafJ5H6KmX6OwwY7IsSZoz9EKJDbfdJxtXAica37qIfor4MRJLfk8T+UuseGn6ezj5ySKDr8HTvhkMmry++mJBQBY4/fE2P+hxsw9jod38NEMyjqCow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VTie/o6NC31JBiEWVjwK42Uw2b3UOR5ebMyD4nEUg/Q=;
 b=pjVttqC8qsK2+/KS4+eV7MAOU8XVE7WPMjoE14C//cw6X87iC4nGmytTgRvOdEjmOtCdhNtKuoiX1ynEDz2Zk6P81YIZPATt/6GFMrfONumdmTC87bmECUdv/i80px/qr1jWyT97AUq0Wj6yDE4lMeLnfethLplzDUuBzqA02Pl3Qx8XnNYtbKxINvUrNXuBmKWtDrQQi0ZDWIIB8ZR/lQ5th+1O7HHpTyuLGn5bZ8cv0VFr2Poqhw2+rf9pEzU51bYlmPhGgph5oxwrqkBiyACzjqDlUDp1S8Jg/UTSPhCfzS5Mqj5OsDVAsTbSA37dMFi/hpSXVEIfTk2oGfGfjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VTie/o6NC31JBiEWVjwK42Uw2b3UOR5ebMyD4nEUg/Q=;
 b=je73PT8i46ox37+X9kBN+jqL3sj3FR4v+bzRvHPhl8sDM5KGef+uRwiMcf7S7IUVa1dJHQmXfnF3FSAdbPtlo0W+ySAI80GHx+JNIvFtCRUHEb1md1h1I4P7+WP+QWQTgZSm7WgMBIUVsgE1yJ0TqDavrAAVyAA/zXwP0HSZlYnbakpWoMstT+Hk1PgQpNox20VsU0ytT9KZ51GkoDSddaSisDGSWS+ilxSQh6MvaGrGg36Zs2ZLPyProVj4wSPLLKo/nKLttFKeMGppYT0AhQSKy0209S6jKw5mW0TvtGjpyrEgLKh7xtLjTklVTiIJ3ADfx27vFO96qhMDBzyBoA==
Received: from BL8PEPF000000A9.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6e8) by SA6PPFB5FE90D78.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::fc7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 15:52:57 +0000
Received: from IA0PEPF00000044.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::1a7) by BL8PEPF000000A9.outlook.office365.com
 (2603:10b6:20f:fc04::6e8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 15:52:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 IA0PEPF00000044.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:26 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:52:23 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 09/13] common/mlx5: get devlink port by port index
Date: Fri, 11 Dec 2026 16:51:37 +0100
Message-ID: <20261211155142.2761810-10-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000044:EE_|SA6PPFB5FE90D78:EE_
X-MS-Office365-Filtering-Correlation-Id: fb5fb5e7-8156-4d62-de5e-08df579ed2fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261009223027099003|6133799003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: CPJrHz7PhTFSAKhp2EhRSyvZrW6lW4zqGfnd0r0wYVE9VBN7uYywBd4uPOSZlndk/bncmaqH4HTVJFp36wCouCnvBvpKnWYPmLyhfDe+sBdQpn7eBFPdD/CTnzSxBnhqGCZBeiSVWEocuIQHokoyCrwzto8kEZvRwLHVcpRA24+NRkL2wz1PsHx8oHPwJx6htrDM5dwoRwhKWWTSIGkV/feJF29kNhRWiYFrlFbtOKDZUGHBCtzpHLVV5YPBbFMslwWycpcozjsPLVdFwTqYqk7Y/j+aslp23tCaK3ja3ezUJl80Z2JppN8U8Yf7e0zvPa7TKxqzxDHEFxD36Praz+Sm+CT0JzdTzQaFkbkXLRJz8ezc2E69JtkaGW9MSUqUMIoavy0HpKxxuq2xDNAj/d2h1N4jOyCrTEo7ByXIaKxktXT6XCERsOWWLxafMhaNBmJmhhiDC/zUXXvrC5okrRPBMmdgw0D8qrPENzYPdWykpthRRy3Avxa7QnYLJWPOhCNVU+T/Ale2JFZ48FVU9vJ0zc9CzXDKYZzqvCP74vUx1DVn+MgdaR5xY9/fIdtvyMLn6dwQg9P+s/jjaypvtaZJWibBQ2cwBUpbjFLxdb9gF4j9dXYTqzMj+6NlNpberV3HphtHWJJDx9n/WMTq8Eq5KGeIfp2TckUdxzQ1WL5eLtKrDWAXI91NkFEYLtXbtV9+E6jJ6jGZD/8PjgKWZQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4xZKPgF/16BIt/VTLb6ThuBD5diEv6feMUMb34h52z4TCdhiGN4qzcJcHKLeErlzxUPqVaB0OFxaKfwERMXq08fZtqaBHYE9J7PuZibfj2q2fKpBS0lhfRRJflH1OomaQVjBMNN0VVtF/DjnCuWUwM3hgn6bPk7EO4yz3/OUXXTPk/M8f3FGmSudAjDm6vJOo6/duQWk0xAykRZEtJJcQk/TQ/WeAvc2U+ycIXA5bqL0ha8E8sr6RggpjvNsnDaFaCXv8kI9S3Q1X9/8u4ZH5ua/kTn0kRVWVfY4azoQb33EW0T9OaMkST5RExWpMluUB0NmgMWlBpJO0qWUx/zS62UiqCkY1VbJ+9vAZ/D/Sxczr1ld4YOk2c9QlzWzsSk/NZaau1UQuZCxzXY1SZ2Qz9bGe29ydWjHnpCHrhd8xYxKDiv3Mht8KQ+omkzsMgy3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:56.4468 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb5fb5e7-8156-4d62-de5e-08df579ed2fd
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000044.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PPFB5FE90D78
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

Add mlx5_nl_devlink_port_info_get() which will query specific devlink
port by its:

- bus name
- device name
- port index

As of now, only port's flavour is parsed.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
Acked-by: Viacheslav Ovsiienko <viacheslavo@nvidia.com>
---
 drivers/common/mlx5/linux/mlx5_nl.c | 91 +++++++++++++++++++++++++++++
 drivers/common/mlx5/linux/mlx5_nl.h | 19 ++++++
 2 files changed, 110 insertions(+)

diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index bcec64cc4f..bb8944256d 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -190,6 +190,8 @@ static RTE_ATOMIC(uint32_t) atomic_sn;
 #define MLX5_NL_SN_GENERATE (rte_atomic_fetch_add_explicit(&atomic_sn, 1, \
 	rte_memory_order_relaxed) + 1)
 
+static void nl_attr_put(struct nlmsghdr *nlh, int type, const void *data, int alen);
+
 /**
  * Opens a Netlink socket.
  *
@@ -1573,6 +1575,95 @@ mlx5_nl_netdev_info_get(int nl, struct mlx5_netdev_info *info)
 	return ret;
 }
 
+static int
+mlx5_nl_devlink_port_info_get_cb(struct nlmsghdr *nh, void *arg)
+{
+	struct mlx5_devlink_port_info *out = arg;
+	struct mlx5_devlink_port_info info;
+	struct genlmsghdr *genlhdr;
+	struct nlattr *nla;
+	ssize_t len;
+
+	memset(&info, 0, sizeof(info));
+	info.bus_name = out->bus_name;
+	info.dev_name = out->dev_name;
+	info.index = out->index;
+
+	if (nh->nlmsg_len < NLMSG_LENGTH(GENL_HDRLEN))
+		goto error;
+
+	genlhdr = NLMSG_DATA(nh);
+	if (genlhdr->cmd != DEVLINK_CMD_PORT_NEW)
+		goto error;
+
+	nla = RTE_PTR_ADD(genlhdr, GENL_HDRLEN);
+	len = nh->nlmsg_len - NLMSG_LENGTH(GENL_HDRLEN);
+	while (nla_ok(nla, len)) {
+		void *payload = RTE_PTR_ADD(nla, NLA_HDRLEN);
+		size_t payload_len = nla->nla_len - NLA_HDRLEN;
+
+		switch (nla->nla_type & NLA_TYPE_MASK) {
+		case DEVLINK_ATTR_PORT_FLAVOUR:
+			if (payload_len < sizeof(uint16_t))
+				break;
+			info.flavour = *(uint16_t *)payload;
+			info.flags |= MLX5_DEVLINK_PORT_INFO_FLAG_FLAVOUR;
+			break;
+		}
+
+		nla = nla_next(nla, &len);
+	}
+	*out = info;
+	return 0;
+error:
+	rte_errno = EINVAL;
+	return -rte_errno;
+}
+
+static int __rte_unused
+mlx5_nl_devlink_port_info_get(int nl, int family, struct mlx5_devlink_port_info *info)
+{
+	struct nlmsghdr *nlh;
+	struct genlmsghdr *genl;
+	uint8_t *buf;
+	size_t bus_name_len = strlen(info->bus_name) + 1;
+	size_t dev_name_len = strlen(info->dev_name) + 1;
+	size_t buf_size;
+	uint32_t sn = MLX5_NL_SN_GENERATE;
+	int ret;
+
+	buf_size = NLMSG_ALIGN(sizeof(struct nlmsghdr));
+	buf_size += NLMSG_ALIGN(sizeof(struct genlmsghdr));
+	buf_size += NLMSG_ALIGN(sizeof(struct nlattr) + bus_name_len);
+	buf_size += NLMSG_ALIGN(sizeof(struct nlattr) + dev_name_len);
+	buf_size += NLMSG_ALIGN(sizeof(struct nlattr) + sizeof(info->index));
+	buf = calloc(1, buf_size);
+	if (buf == NULL) {
+		rte_errno = ENOMEM;
+		return -rte_errno;
+	}
+
+	nlh = (struct nlmsghdr *)buf;
+	nlh->nlmsg_len = NLMSG_ALIGN(sizeof(struct nlmsghdr));
+	nlh->nlmsg_type = family;
+	nlh->nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
+
+	genl = RTE_PTR_ADD(nlh, nlh->nlmsg_len);
+	genl->cmd = DEVLINK_CMD_PORT_GET;
+	genl->version = DEVLINK_GENL_VERSION;
+	nlh->nlmsg_len += NLMSG_ALIGN(sizeof(struct genlmsghdr));
+
+	nl_attr_put(nlh, DEVLINK_ATTR_BUS_NAME, info->bus_name, bus_name_len);
+	nl_attr_put(nlh, DEVLINK_ATTR_DEV_NAME, info->dev_name, dev_name_len);
+	nl_attr_put(nlh, DEVLINK_ATTR_PORT_INDEX, &info->index, sizeof(info->index));
+
+	ret = mlx5_nl_send(nl, nlh, sn);
+	if (ret >= 0)
+		ret = mlx5_nl_recv(nl, sn, mlx5_nl_devlink_port_info_get_cb, info);
+	free(buf);
+	return ret;
+}
+
 /**
  * Analyze gathered port parameters via Netlink to recognize master
  * and representor devices for E-Switch configuration.
diff --git a/drivers/common/mlx5/linux/mlx5_nl.h b/drivers/common/mlx5/linux/mlx5_nl.h
index ed4b195173..e52c2d6cfb 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.h
+++ b/drivers/common/mlx5/linux/mlx5_nl.h
@@ -95,6 +95,25 @@ mlx5_netdev_info_has_devlink_port(struct mlx5_netdev_info *info)
 	       (info->flags & MLX5_NETDEV_INFO_FLAG_DEVLINK_PORT_INDEX);
 }
 
+#define MLX5_DEVLINK_PORT_INFO_FLAG_FLAVOUR RTE_BIT32(0)
+
+#define MLX5_DEVLINK_PORT_FLAVOUR_PHYSICAL (0)
+#define MLX5_DEVLINK_PORT_FLAVOUR_CPU (1)
+#define MLX5_DEVLINK_PORT_FLAVOUR_DSA (2)
+#define MLX5_DEVLINK_PORT_FLAVOUR_PCI_PF (3)
+#define MLX5_DEVLINK_PORT_FLAVOUR_PCI_VF (4)
+#define MLX5_DEVLINK_PORT_FLAVOUR_VIRTUAL (5)
+#define MLX5_DEVLINK_PORT_FLAVOUR_UNUSED (6)
+#define MLX5_DEVLINK_PORT_FLAVOUR_PCI_SF (7)
+
+struct mlx5_devlink_port_info {
+	const char *bus_name; /* [in] */
+	const char *dev_name; /* [in] */
+	uint32_t index; /* [in] */
+	uint32_t flags; /* [out] */
+	uint16_t flavour; /* [out] */
+};
+
 __rte_internal
 int mlx5_nl_init(int protocol, int groups);
 __rte_internal
-- 
2.43.0

