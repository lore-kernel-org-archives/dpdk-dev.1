Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9D5606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K9eeH05L
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9D826427CF;
	Fri, 11 Dec 2026 14:51:54 +0100 (CET)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010021.outbound.protection.outlook.com [52.101.61.21])
 by mails.dpdk.org (Postfix) with ESMTPS id 9A5DB41157
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:51:52 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kVFdNWh8biVOmfGC1rIZIbqFIZKtBgQ99I22ruq7RT6HqGxweEfU6h9XPat8fdzpVhHuOPkHOSmaZJy0C1gCUV0C+ZAw1YujTvgi8Nodi6vhzijmKkcvyVp6c8hJU9/UV5MghX89On9eQEnLaYb+C7IQxOwUbAsE8l93WEUD01uffGMUu2gDQUnHaYih2lSjw3tEbZ7FZuyt4gMyU8BdhhleXEjC2cAKP4YB6IAsua8mwH6JB8ByuH1qCCp/re4bRY4EK1MS7pVN4R6FDXFZDMUNhxjvJr3ddvfY3ByZYTs9iXpymfF4hsYnUUhuOgMAzEEsh8jgC6V1IiWko9Y6IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kg844nHqc8OLxiYK0webDC1CXAitXfCLdisOcyfhVUg=;
 b=JsRC/2RwKXCSb2QHVa5e4qn/mZsfJWqfWGYrvbR5ZcztCBfJIeqOVKXoTg2KwHqUPkina+QGtyQrBxgkIw5mBa0Wok1mR9rs6x3rYM66FlBA4VDX3JVDUMk2RWa9h7Haxea5zaFNor1efRN6v/RTQgtfe7OuIgUXiWt19Qr5qNVVSM1V0UXXGcTmMnIhR7Sfovc7Fk8yT8jEiXdRfXMmLu7xd/4VYtXg7+sT/ifsWc7qtV0Tpwrs8/jbV53xx+4+LUJcdssZ33YWEasWy7gr8tUJvCMgKlL5/EAIAooyULBrE052Mx9gB0bLaX8kNLGEiOs34Pw5gWYzgw6CxvRMKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=monjalon.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kg844nHqc8OLxiYK0webDC1CXAitXfCLdisOcyfhVUg=;
 b=K9eeH05LwuPcNq4qaOwpQdaS4479PlAwIA32iVyWokzqrmGzaCAYAxbOAut+yGjaQa/86iXmhx0YFq9+Ltck8I36SPS6FgHzwuqEaGp9DZyHsdPD9FJEA1zVXolKhaMvPHRy4P4Aq8bIdKSbt7w+6Q9Ms5xswQXcyoxXBE5zyXA3fpwMxZ6lvJD5oBrXzpRExIdFaH7Wx5dMGp/KC38gouC5qxXXons4jJ5STphySNl/3NeJtqyBx9iU1pLDZmXNDKSWUywQ7LrcYivimzfAFJnNmbwRMIBIH871rczkZY0TZ2bd31kPTGCHPQbwFhd56w+bHiN1dqimdocrAf6VnQ==
Received: from MW4PR03CA0206.namprd03.prod.outlook.com (2603:10b6:303:b8::31)
 by LV2PR12MB5821.namprd12.prod.outlook.com (2603:10b6:408:17a::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:51:47 +0000
Received: from MWH0EPF000D8950.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::5d) by MW4PR03CA0206.outlook.office365.com
 (2603:10b6:303:b8::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 13:51:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MWH0EPF000D8950.mail.protection.outlook.com (10.167.249.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:46 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:26 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:24 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Thomas Monjalon <thomas@monjalon.net>, Andrew Rybchenko
 <andrew.rybchenko@oktetlabs.ru>
CC: <dev@dpdk.org>
Subject: [RFC 6/8] ethdev: support port iteration on generic buses
Date: Fri, 11 Dec 2026 14:50:54 +0100
Message-ID: <20261211135056.2698688-7-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8950:EE_|LV2PR12MB5821:EE_
X-MS-Office365-Filtering-Correlation-Id: e532b4fd-2965-436d-411a-08df578de5c2
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|10067099003|18002099003|261102123227099003|261022105027099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info: xpmrfyEHEhxpgVd+uAxJbWUTSsC8FX26qG0eriNOpBMIalMR0iufSkpcWn+VHCAhncAFsLF2kCE48B4o2mV+Wj+a0sNbeoxS237Tyc03QRqLDoTT5cuZq+FhPc8lRyi/60Imlmj5Y5wIR67UKnGbVz4FvhGQX/eLhWcwgTrhJn9b2s0vkXBvHmc5ECNmnFpfbNcbvNukSLNHe9wo7HuScv/eDqGzgZpeJSppa4a0cUSL70FG89/8qkxqA9Cvhho5lMiUiggVKbTQtooTdmKpaLvbDy1MbxoVoTeiqD1qqVAeTKzxmKz+qV/KIndPzDvF/vjruiRC4mWsNBrXyg7ZsZNyAR3cGV17XbDXIaLFgEOFKP1kocvZeFUKEViK9n4wZBkfaj6QmqWZW6i5oTpUYX1ClsFG+ZCAhmMGiUOtRiscGRtNYrUzfbXckZcv9DV7cqgmCaxmmQmA7iS5YMv/nCy/pWsXRPtwTQWXb2pV76xavYlu4wUy7A9mHMZ2QQfwc9t2EfQZ62f3gq2nzuwD19A86XO5i6Z5pE0rSbra7LL07R+48qm/lmmmVXPnqnb9E5B8Dt2mXSlfLCnGbWFHnDn46jHA8Hdga61QBg9W+qobW3EhqBKuMBRdJihbKgUmgaUU5YS/4K2iYgHkVq2FtCleOfaHROGY2dtQmD33tXTIvnYxkkixfovMgiYmqKF2DnPuighsAIbhmuXuyjSCRw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(10067099003)(18002099003)(261102123227099003)(261022105027099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: K8eiX0gF+5PaXKkaKZn8GKk55TQfH0Fygo+MP5110Ia/NBifFHBgQtBy2eyJ3iKMO2KOKMkGR/82zfJOHEbsI5I0NJTgyslX5jPKZenKf4ptnYrUbyt41SbNwoMECu6yNwK9QJ+DPs4iWVWURdc3vW23JqsFIQM3Tx39tjjOpkXClaD8voLNK65Ndm6dOg0c7RuC21+2AGUqGymh/9cWUa3Qw5+tTp59WC1hqljHhXR5XARiNq8p68NgSn7szlYyYW9JuJtMfktBNMfyWpVw3CPjZmRQgKB+2P/o/XwXQ+4LGJb6TonepKq90+/dH3tIBt5eZTGY/bAnfXKz6E3JUyZWKX8My0JHSbVDMlSy6IwIgkjGjnowYIZfpoYGfwNym3/pNnDFnZUMlGHEQtyF6BHS9d94xXLCYlqkaOX7e1tG88a+luRDwMGJyHJ0asWt
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:46.5701 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e532b4fd-2965-436d-411a-08df578de5c2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8950.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5821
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

rte_eth_iterator_init() converts the legacy devargs syntax
only for the PCI, vdev, fslmc and dpaa buses.
Ports of devices on other buses, like auxiliary, cannot be iterated,
so for example testpmd does not set up ports of an attached
auxiliary device.

Use the "name" key for all buses relying on
rte_bus_generic_dev_iterate().

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 lib/ethdev/rte_ethdev.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 21a87379cb..190f2b5609 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -253,12 +253,10 @@ rte_eth_iterator_init(struct rte_dev_iterator *iter, const char *devargs_str)
 	}
 
 	/* Convert bus args to new syntax for use with new API dev_iterate. */
-	if ((strcmp(iter->bus->name, "vdev") == 0) ||
-		(strcmp(iter->bus->name, "fslmc") == 0) ||
-		(strcmp(iter->bus->name, "dpaa_bus") == 0)) {
-		bus_param_key = "name";
-	} else if (strcmp(iter->bus->name, "pci") == 0) {
+	if (strcmp(iter->bus->name, "pci") == 0) {
 		bus_param_key = "addr";
+	} else if (iter->bus->dev_iterate == rte_bus_generic_dev_iterate) {
+		bus_param_key = "name";
 	} else {
 		ret = -ENOTSUP;
 		goto error;
-- 
2.43.0

