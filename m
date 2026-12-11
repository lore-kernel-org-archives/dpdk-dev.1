Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFDD606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F4yBVxx7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A664E40E01;
	Fri, 11 Dec 2026 16:52:39 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011050.outbound.protection.outlook.com [52.101.52.50])
 by mails.dpdk.org (Postfix) with ESMTPS id 2A6BC40DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:52:38 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rfMMbKbtOp78RQ0VOa0wPC+yP4rjtZ4A42xva/qFwupWsxIM4YTCfrJxJnLMoufHfwEnFKtnxVxFUCrez3J2MBZkvj7x1STjgtuZuvt4CVdDnSEVTHJ8alljCt4k3MlVgF7OsN46JNEyCJl+AWzypHXAzndQ4YjceuIYPZdMAdJ9iBp0afBM0o+8abR5E7SM//dxFHwirn/eMz+MDMFuOc10OmH0IUwZC8CZWpA9BexoDw2Aufxnh9d9QtiXyJl+pFAUOxP7TVvsQ/CQt9R5C4k6+9VvU+YVzOeZtqv30Ikxmtr8azP3sxTxrXc7e4RzLis8ys7Xz3fyjxie2wVVTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1U+XglSwfjmffKAyr2oVPkxnARFA0AYK/oiqWSgeDe4=;
 b=sSC1ncbxlb7kOBjfG4dIi0xadgoOoPj2L+3gJdgRyxd6B1QtNvdY5LK3/8DCJeAV8M09RJssb8lMqMl2H262p/x6I3tG5PM/Lk6Wu9rf7E1BLy6wTbnpiHap3XWDnCZAuCCJfIDkg/lastLeqP1h868IcP/1hJSBjkKoNZ8v2IStiLoS+RmE7J9rBQ/3JMDnssZwpxgKZmWyQIraR0PIb0EWMwc/57Uta1zSFrdDbrRxNnERxw1FNlcbFrFlk8aaWObhkrxmysE88lyN2rgrvPO57uSEWjiip8xWYBIQy5vCrPVQb1KtdgdrySQN/MOl2L3Dtoe2P8aktlpD9kx2rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1U+XglSwfjmffKAyr2oVPkxnARFA0AYK/oiqWSgeDe4=;
 b=F4yBVxx7JYdUI3YUVfmUsuv85WyVSt+faoXhTGoaiae/f//R7tTPUeKpHzPM6iUJsdvVnn1q1CjQl6evRZt7T31pvdq23O0sCAWr+WpdDhzD2B5dYq/lqrSrWCOKRyRgSyO7pGYpCip1CL+fiK5L6786hcsBHCbTKjXqZ4y1F8mhHFJ4GJh6feUtxojMOwpTqZUJhUltyM2po/UBMHj78/agY7YH3uoyJm9e+UMpirgSH2hdsdVvjzlhhdD9aRUVmSvTT5D5UnP/PDPNM1OqCdsub0e0kGqf98ap73jxxnwKQhnNyuou1hTwMLCges3QytU4+iEaziC0wu2AJ1yTJA==
Received: from BN8PR04CA0066.namprd04.prod.outlook.com (2603:10b6:408:d4::40)
 by PH7PR12MB7380.namprd12.prod.outlook.com (2603:10b6:510:20f::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 15:52:32 +0000
Received: from IA0PEPF00000042.namprd04.prod.outlook.com
 (2603:10b6:408:d4:cafe::15) by BN8PR04CA0066.outlook.office365.com
 (2603:10b6:408:d4::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:52:31 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:52:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 07:52:01 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:51:59 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>, Raslan Darawsheh <rasland@nvidia.com>
Subject: [PATCH v2 00/13] net/mlx5: support nested E-Switch
Date: Fri, 11 Dec 2026 16:51:28 +0100
Message-ID: <20261211155142.2761810-1-dsosnowski@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261026162709.1292958-1-dsosnowski@nvidia.com>
References: <20261026162709.1292958-1-dsosnowski@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000042:EE_|PH7PR12MB7380:EE_
X-MS-Office365-Filtering-Correlation-Id: 02cf8b41-d70e-47f3-299a-08df579ec413
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|56012099006|11063799006|6133799003|261009223027099003|13003099007|22082099003|18002099003|261022075727099003|261021123027099003|261022105027099003|261102123227099003|10067099003|261026121527099003|261021135927099003|261021121427099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: TDvOxbpfi42EGRcBvASqDWDlQ9dsjOL7WnTIYoMAWs+K4IbTbuO9Yv5ubQ23KEGUdsjefMP2trGxhEfBBVDKkesnpkM2iJMEJngVkHSai3kxfT8nVtW4kVFRIb+eMfwOuSHekXzM6B+iCnM8earOBtfy+b9iIVKy5G+KHZc+UKusatn6FowDn4RMlTgqMgKIYC5v+yrEuMuQD0+Y9SRk6YJGlgT3WyXz+gvEFaNVUkBp4S4D0zBuhZs1rzkMzqnmjbIJLWcgXj4oZFcG5Wq/szekAukhuF+TV0rU1Zsbz+k1Ty/kztt9LFlKJtBsoVY2xZjdFkyQYVGozp/zn8W9+SF8VkbJTeuB/Hf0unkVW3875bfP/67eQEdkkS2Si5oLY6U5jJcp3ZEtU+l6162Qi7j157apKVS1bhLAZW8/GaacOu2nXWKlz4UC2k3nZ/WtWFOS+YCS7vsri8HhFelyulbZvQOpzwYAIh6ZRgMG6MtvEtiVi+L0fd4h5HN+EyFqofsBKCrKsIL2wWsKNrRDRkZo77mmAs5ORIu1Yl5YKBF6RHWrio25b6GlD0hVif/Twsf5T+PkPLA7V8TkyLf0paPHQICZAlL9etWIC0SPM04OJJJ+SYZDFy4nKbZ8SUrCzROOTSipHujATaRmuYjDySA49PUI6ipUw/9Jc16iZy/SVvbC6Rvr6t/RbWIFwvEhkLk4DzQqMPFfYzTlKchxvw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(261009223027099003)(13003099007)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261022105027099003)(261102123227099003)(10067099003)(261026121527099003)(261021135927099003)(261021121427099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MfSoxUweyHRnj7EOPVGqZ5RSfWrmMfNt+yxwphcOUEYWYMfyN+PcfVCbVAWZzLqeqB7vT4lH8PKJyXkecTgeoF6/TWA4BTCALtgJKU6mV4cTmS6J+rJvxUB0Cgs1LQ0M6Rkld/EhCtrPTwpaRUcmqhfK9PNIX5HLBQP6S9bI35aa3XymEb1fCH9RAeFbWgkVr/VViP3PjHTy2j6yA6p/4zOYVRVj/2RRAPeWmqAVtMKDT73zlp37pVffSX+uSWAiAVt9ny8qRMnpMRyV5ZxGAe9NU/HrvOn+iXzWmLVhbq/h1qdcHzZwLdHyaURPL3aMPd4lm5gBPb4CSKn4gSXEE/1JR0NXdXYLYTOaNP/7MTWkFLG//5x+pPNoEtWWk0PFuzRl5W+AbuFh8ct5PKTfFijWfqr/d22NWfWRrhY7Jsg+WkJXUT+IWV8P5crEvZe4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:31.4133 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02cf8b41-d70e-47f3-299a-08df579ec413
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000042.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7380
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NVIDIA NICs and DPUs have an embedded switch (E-Switch)
to which all associated functions (PFs, VFs, SFs) and physical ports
are connected through virtual ports (vports).
When E-Switch is in switchdev mode, it is exposed as a single IB device
with multiple ports, owned by the PF (E-Switch manager).
Uplink and each of the representor netdevs are bound to one of the IB device ports.
mlx5 PMD probes the PF device and spawns ethdev ports
for the uplink and for representors selected through representor devargs.
Type and location of each port in the E-Switch topology
are derived from phys_port_name of the related netdev.

Future FW and Linux kernel releases [1] will introduce nested E-Switch.
Nested E-Switch groups a set of VFs or SFs into a new E-Switch instance.
Its architecture is similar to the regular E-Switch:
there is a single IB device with multiple ports,
owned by one of the grouped functions, which serves as the E-Switch manager
(transfer proxy) of the nested E-Switch.
Remaining grouped functions are bound to other IB device ports
and serve as representors.

However, nested E-Switch differs from the regular one in ways
which break assumptions made by mlx5 PMD:

- Ports of nested E-Switch are netdevs of real VFs/SFs,
  not representor netdevs created on the PF.
  Each of these functions has its own PCI or auxiliary device,
  but the IB device can be opened only through the device of E-Switch manager.
  mlx5 PMD assumes a one-to-one relation between rte_device and mlx5 common device,
  and that all ethdev ports in a single E-Switch are spawned on the same rte_device.
- These netdevs do not have phys_port_name.
  Instead, they are related to devlink ports with VIRTUAL flavour.

Goal of this patchset is to allow mlx5 PMD to probe ports of nested E-Switch.
Each of the grouped VFs/SFs is probed using its own PCI or auxiliary device,
which mlx5 PMD associates with the IB device of the nested E-Switch.
Representor devargs are not required for such ports
and ethdev port name is the name of the probed device.
Probing of ports not related to VIRTUAL devlink ports is unchanged.
Other mlx5 class drivers (compress, crypto, regex, vdpa)
still allow probing only through the IB device owner.

- Patches 1-5 - Rework Netlink helpers in common/mlx5,
  so that they can be used in common driver code, before any ethdev port is spawned.
  IB port number and IB port to ifindex queries no longer require
  the IB port to netdev cache, generic netdev query is separated from switch info query,
  and parent device (bus and device name) of a netdev is queried.
  Also adds a check whether given device is an auxiliary device.
- Patch 6 - When mlx5 common device is created, gathers a list of associated devices.
  For each IB device port, the parent device of related netdev is added to the list.
- Patch 7 - Uses associated devices list to find mlx5 common device for the probed rte_device
  and passes the probed rte_device to mlx5 class drivers.
  Only class drivers which explicitly opt in can be probed
  through a device other than the IB device owner.
- Patches 8-9 - Add Netlink queries for the devlink port related to a netdev
  (through IFLA_DEVLINK_PORT attribute, available since Linux 6.2)
  and for flavour of that devlink port.
- Patch 10 - Adds a common check whether given device is managed by any mlx5 driver.
- Patch 11 - Adds MLX5_ETH_FOREACH_SIBLING macro, which iterates over mlx5 ethdev ports
  sharing the same mlx5 common device. It replaces iteration over ports
  sharing the same rte_device, which is no longer valid for nested E-Switch.
- Patch 12 - Allows probing mlx5 networking driver through associated PCI devices (VFs).
  Ports related to VIRTUAL devlink ports are recognized as nested E-Switch ports:
  port of IB device owner is the E-Switch manager, others are representors.
  Only the port related to the probed device is spawned.
- Patch 13 - Allows probing mlx5 networking driver through associated auxiliary devices (SFs).
  Auxiliary device with multiport IB device is treated as nested E-Switch port.

[1]: https://lore.kernel.org/all/20261120075959.2533702-1-tariqt@nvidia.com/

v2:
- Rebase on top of latest commit in main - ddb3b0c47d17 ("version: 27.03-rc0")
- Added link to patch series on LKML introducing nested E-Switch.

Dariusz Sosnowski (13):
  common/mlx5: rework IB port number query
  common/mlx5: allow ifindex query without cache
  common/mlx5: separate netdev info from switch info
  common/mlx5: query parent device over Netlink
  common/mlx5: add check for auxiliary device
  common/mlx5: gather associated devices
  common/mlx5: always use EAL device for probing
  common/mlx5: query devlink port for netdevs
  common/mlx5: get devlink port by port index
  common/mlx5: add check for managed device
  net/mlx5: add sibling device iteration macro
  net/mlx5: allow associated devices
  net/mlx5: allow multiport auxiliary device probe

 drivers/common/mlx5/linux/meson.build        |   6 +
 drivers/common/mlx5/linux/mlx5_common_os.c   | 164 ++++++
 drivers/common/mlx5/linux/mlx5_common_os.h   |   4 +
 drivers/common/mlx5/linux/mlx5_nl.c          | 578 ++++++++++++++-----
 drivers/common/mlx5/linux/mlx5_nl.h          |  67 ++-
 drivers/common/mlx5/mlx5_common.c            | 108 +++-
 drivers/common/mlx5/mlx5_common.h            |  54 ++
 drivers/common/mlx5/windows/mlx5_common_os.c |  19 +
 drivers/common/mlx5/windows/mlx5_common_os.h |   1 +
 drivers/compress/mlx5/mlx5_compress.c        |   1 +
 drivers/crypto/mlx5/mlx5_crypto.c            |   1 +
 drivers/net/mlx5/linux/mlx5_ethdev_os.c      |  24 +-
 drivers/net/mlx5/linux/mlx5_os.c             | 280 +++++++--
 drivers/net/mlx5/linux/mlx5_os.h             |   2 +-
 drivers/net/mlx5/mlx5.c                      |  81 ++-
 drivers/net/mlx5/mlx5.h                      |   8 +
 drivers/net/mlx5/mlx5_ethdev.c               |  40 +-
 drivers/net/mlx5/mlx5_flow.c                 |  24 +-
 drivers/net/mlx5/mlx5_mac.c                  |   8 +-
 drivers/net/mlx5/mlx5_trigger.c              |  10 +-
 drivers/net/mlx5/windows/mlx5_os.c           |  25 +-
 drivers/regex/mlx5/mlx5_regex.c              |   1 +
 drivers/vdpa/mlx5/mlx5_vdpa.c                |   1 +
 23 files changed, 1221 insertions(+), 286 deletions(-)

--
2.43.0

