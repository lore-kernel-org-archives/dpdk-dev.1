Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BF9606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=skQ8oK44
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id ED1A840693;
	Fri, 11 Dec 2026 14:51:41 +0100 (CET)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013014.outbound.protection.outlook.com
 [40.93.196.14]) by mails.dpdk.org (Postfix) with ESMTPS id 04CB8402E7
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:51:40 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r9g0BubEbPw52G/tNs99NxQw4eZETYhIGeISuFYtXFXnptg8AmyE9HDgW+UavFDPdl4hPJ02N2LlmoiVqIsaOEk6s9Ca7ryga4aVZAwA8pMBl18+xKfOAca/pMCj1t1C/eRhF5vYavng5e1Fy+Uio7qKfkRrwppjTYPvMPxsEtg8DM5II0VCqHJot2hePq+FbBOjCCYji7Q08LPpNY5vBJFyV0SAr+iS5lr87qv90OU+X+HY2egaAktwvquToKfxnjAme3JmdKuibAqL5Tl0lbiXupbuYQ38e/7znM2wE+0hYxpLQog4DBLlqLtK05rMVr6sHgIverPDe1JRn3GEQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FW+G2NgyAsp+B9bOG5o9DobhyXlZuYKi9dB6ySx90+k=;
 b=erw3mAQ6VPXA713czFj5hUwNeCH8RH578aNQIP+p9pIcWPVOo+DLIBCIrZUy7jLZkPOoA3pip1yBBYGAkIo19ZiPqu7r4xoRQSIsKrIdxgF6FEsHuHflWLeMKCVTaIlRQr2/7Y72pQFaypo+1HErf5wdZyLEquFsjRbp5qJnnKvME551tZfQxORtXLD5Y9wTsocwIa6Jqg8xhTaw/5LqnD6ojMaeYrqlZPWYQhOWNbbt/UPML5LKr4weQ0IPuFNR02mDoh2Tp8Ff+UW3AWnztH0a1Vjhe4nk3wq4EEcSLvrAJrBVY/3XuFRoc6kSjT8TKf6JHC4MuRQwV7lOBj80Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=monjalon.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FW+G2NgyAsp+B9bOG5o9DobhyXlZuYKi9dB6ySx90+k=;
 b=skQ8oK44SbISNy4ceeVpJ3rlHXUb/1v31KBZ7PfpR4NKe/gJKiXog2pcc44bLvj9D2EDclIV0pTV9F9lD1J7P5eQM9ER9cFHe1ar+DHCr90LO+nM1qvypOd4NMd2ZUjaROUfbjhDQ18uqaPKBlmDxrp8SRD3cbMfCeyxt7wvjnvi+gisqj+ftm2LziJWeqXiBc5pdCNpUlHXGpE1RqtSjlBEt0Z/CAmtX7y78cTEzcvk+y6gpBaiwN6P03xQMY5okzRAV+8O8bNaHXxyXG7RQ3m85ep2niq5EXPoxbdyeywBuO3l09rHs4vmZX6kH2OpswRBB1OYyNiUPk6tIh7TCw==
Received: from MW4PR03CA0154.namprd03.prod.outlook.com (2603:10b6:303:8d::9)
 by CY1PR12MB9699.namprd12.prod.outlook.com (2603:10b6:930:108::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:51:34 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::83) by MW4PR03CA0154.outlook.office365.com
 (2603:10b6:303:8d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:51:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:15 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:12 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Thomas Monjalon <thomas@monjalon.net>, Andrew Rybchenko
 <andrew.rybchenko@oktetlabs.ru>, Dmitry Kozlyuk <dmitry.kozliuk@gmail.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>,
 Ori Kam <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>
CC: <dev@dpdk.org>
Subject: [RFC PATCH 0/8] probe ports by network interface name
Date: Fri, 11 Dec 2026 14:50:48 +0100
Message-ID: <20261211135056.2698688-1-dsosnowski@nvidia.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|CY1PR12MB9699:EE_
X-MS-Office365-Filtering-Correlation-Id: 2277810b-e636-4345-02fd-08df578dde5d
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|11063799006|6133799003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261021135927099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 5IAAYyDsAJGlKbpSjO9MB3v3zHQ7Xq5l7H8qdt7i1jeaY+FgTvU/ZrrHzvqcK25N2ZnepI7FRdoqQOW8bvepwN7Ohg4Lz96A42ahrN+m+C+g04/zW63GbTsIT2QlOqqKAboKIeNlm9aE1m4uuX5U6B1gbS0svoxj1CXJs7Oe5HUvmiBCnheqBLxMNMMn9JE6YIF2AOo51j3iqmZvUVpOTT3hKGOH5RlpdN7eO+Vbb9udnsmSFjQmQBVW5ogJS7x0mNEs7+i/ybDAu19LsXRh9uejoqMmehIKpgcdCK7v7x004070po2YWyavjdrdDOUCFk376Mm9Ao4DgAqBexOoL2eczcDdrlE4A6/1zx6TT6YLqy5qgVsFgalNwzmCo16TsN1mtIlG/agPkVCng1Vk8/w88dZSFAlEVppRg/V8nt7JLK1c3zaGCMrvpTTxNb9B8jqVV2e1EgLMX/xD90foqBU5Trn3sstf52w7yvJBaVCQqpqHjOGVTSTJV1LsDYq0+vcMqGg6BnGx18u8C+FnyxcvFxEtZuudkJVuOUCwngua65Sa3NpqNsqBKRL92WfPsn1eOawkMohEMZ9aF9UFy9S3HTLmhHQEyoUnVoVVtPxrtTyU+8cxfanzGmCrCEkofiyPXbsCBSWmNIT6XKOa88NG1hEadirv0tO5Iz1H4eWUXYcDuKjCb0QEesWhiDx/XmonbE3yf6xG4YknI4P9Xg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021135927099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YNo6AuQHGT0nuVrPHz5aQvJCO7RK9c5hcLKMf/DAOgnmCUfZ1HAAo+EDzOfcG8TudAWxjnxdj8+pmz1llE2tQG5fP5OXZve40rscVwWeZ+RCcWOMqxhB99DhtWWcDmzKW3LiQc32L4kjPY2cuvdd6f7SRRXRB/RYd4dzgK7w6OopPH0w3k1MVS9HdYjixF/4/2geiIt9yhDZ2uEncHGCHsowmOkeNpdlQ7vMfMXTOuUTAyqMmrM1rH8pVAnVMl2sFqeZV3f0TWZdoloOvOVReX8eUhYUM0OWF0/A3yjzifUh0FrMJ+W8eK1fHHhgIGoXD+4INrSq/AXJn2hVitNLPAxqp9VSXgSVP/aZ0YrE1CYqJmn5AQjxd64sbL4hRImlzgxv1nKXkQyCsFxani9skCUhpCgYRWgDw+/FBGSQ20mbswevfF0AMca/9idAOY1P
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:34.1480 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2277810b-e636-4345-02fd-08df578dde5d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9699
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

Goal of this RFC is to provide a more ergonomic way to probe
ports associated with existing Linux network interface.
This patchset contains a minimal working example for mlx5 driver.
Hopefully this could also benefit other drivers
relying on network interfaces, such as tap or af_packet.

Bifurcated network drivers use existing system interfaces
as a backend for DPDK port, such as Linux netdev or IB devices
in case of mlx5 driver.

On Linux, NVIDIA NICs with embedded switch (E-Switch) expose
additional representor netdevs for each port connected to the switch.
Probing representors requires:

- knowledge of switch topology to properly encode representor,
- knowledge of the primary PCI/auxiliary device for the switch.

First requires users to translate netdev to representor devarg,
to encode PF and VF or SF number, along with possible
PCI controller index in case of representors of external vports.
This is done for example through parsing netdev's phys_port_name
string or relevant devlink port attributes.

Second requires more complex logic in case of mlx5 driver.
For setups with shared E-Switch, such as Multiport E-Switch,
there are multiple PFs connected by a single IB device.
User is required to provide the BDF of the PF bound to the IB device,
which involves traversal of whole netdev to IB port, to IB device
topology.

This series adds the "kernel_ifname" argument
in the class layer of the Ethernet class:

  class=eth,kernel_ifname=<name>[/driver=<driver>,args...]

It selects a single port by its network interface name.
EAL calls a new optional class callback with the class layer.
Without bus layer, ethdev asks the callbacks registered by drivers
for the device of the network interface,
and sets the bus and the name of the device.
The PMD gets the name from the class layer.
EAL does not know the "kernel_ifname" key.

The bus layer cannot be given with "kernel_ifname",
because the driver finds the device.
"kernel_ifname" is not accepted in the device arguments
of the simplified syntax, or in the driver layer.

This patchset specifically forbids usage of "kernel_ifname"
and "representor" together, because resulting probing logic
would become too complex. For example:

  class=eth,kernel_ifname=pf0vf3,representor=vf[0-1]

Opens a question how to implement and define the logic:

- probe union of matched ports
- probe intersection of matched ports
- kernel_ifname names the device,
  representor means representor on the device
  - this also contradicts one of the goals
    which is to use ifname in place of representor

Combining two device arguments leads to more "loose" API.
Combination is rejected to simplify the probing API.

The new class callback is added at the end of struct rte_class,
which is in a public header.
Classes are defined only by DPDK libraries,
so the size change is ignored in the ABI check.
Is it acceptable in 27.03?

Series contains:

- Patch 1 - Small mlx5 fix for error handling on devargs parse.
- Patch 2 - Fix ethdev port iteration with "class=eth,..." devargs
  which have a driver layer.
- Patch 3 - Add rte_if_nametoindex() to avoid platform-dependent code
  at ethdev layer.
- Patch 4 - Add an optional class callback to EAL,
  called by rte_devargs_parse() with the class layer.
  Without bus layer, the class may designate the device.
- Patch 5 - Add "kernel_ifname" class argument to ethdev:
  device lookup through callbacks registered by drivers,
  port iteration, and a helper for PMDs.
- Patch 6 - Allow iteration by device name in all buses which support
  "name" bus parameter. This allows mlx5 SFs to be properly iterated on
  with RTE_ETH_FOREACH_MATCHING_DEV() macro.
- Patch 7 - Add mlx5 common function finding the device
  of a network interface through RDMA netlink.
- Patch 8 - Add mlx5 support for probing ports
  by kernel_ifname device argument.

Dariusz Sosnowski (8):
  net/mlx5: fix error code on devargs parsing failure
  ethdev: fix port iteration with driver layer
  eal: add function to get network interface index
  eal: allow device class to designate device
  ethdev: add network interface name device argument
  ethdev: support port iteration on generic buses
  common/mlx5: find device of network interface
  net/mlx5: support probing port by network interface name

 devtools/libabigail.abignore                  |   7 +
 doc/api/doxy-api-index.md                     |   1 +
 doc/guides/nics/mlx5.rst                      |  25 ++++
 doc/guides/prog_guide/devargs.rst             |   4 +
 doc/guides/prog_guide/ethdev/ethdev.rst       |  12 ++
 .../common/mlx5/linux/mlx5_common_auxiliary.c |   2 +-
 drivers/common/mlx5/linux/mlx5_common_os.c    | 103 ++++++++++++++
 drivers/common/mlx5/mlx5_common.h             |   4 +
 drivers/common/mlx5/mlx5_common_private.h     |   1 +
 drivers/common/mlx5/windows/mlx5_common_os.c  |  16 +++
 drivers/net/mlx5/linux/mlx5_os.c              |  53 ++++++-
 drivers/net/mlx5/mlx5.c                       |   8 +-
 lib/eal/common/eal_common_devargs.c           |   8 ++
 lib/eal/include/meson.build                   |   1 +
 lib/eal/include/rte_class.h                   |  16 +++
 lib/eal/include/rte_devargs.h                 |   4 +
 lib/eal/include/rte_if.h                      |  41 ++++++
 lib/eal/unix/meson.build                      |   1 +
 lib/eal/unix/rte_if.c                         |  22 +++
 lib/eal/windows/meson.build                   |   1 +
 lib/eal/windows/rte_if.c                      |  16 +++
 lib/ethdev/ethdev_driver.h                    |  58 ++++++++
 lib/ethdev/rte_class_eth.c                    | 131 ++++++++++++++++++
 lib/ethdev/rte_ethdev.c                       |  25 ++--
 24 files changed, 545 insertions(+), 15 deletions(-)
 create mode 100644 lib/eal/include/rte_if.h
 create mode 100644 lib/eal/unix/rte_if.c
 create mode 100644 lib/eal/windows/rte_if.c

--
2.43.0

