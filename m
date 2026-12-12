Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B016B606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 13:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O3BQfJn8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0ADD5402D5;
	Sat, 12 Dec 2026 14:32:18 +0100 (CET)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010028.outbound.protection.outlook.com [52.101.85.28])
 by mails.dpdk.org (Postfix) with ESMTPS id 0CED940264
 for <dev@dpdk.org>; Sat, 12 Dec 2026 14:32:16 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MbibD0E+YfW1WxfjUIl7y63R0ZCQqvOP6hxxeptqu9RCW7MwizLk2fxJXuVLuFaCwcyo9cxp5ROb+Y1s3SHFw9ObE/Kth94eHhhm+zmxvdupcPtb5zjJoCNrhhDYND4yMs+CIeQYCtCzdYOw6TqPPpZup+XC9uCl1p0yLU9DDbjEBVi6U6dbrXvib32aPZbN39z8KzAWB5op0Ib0BR9xfIw0sn1TvYbrKBQfqctwrcDpONdhkVSfzyj0GByW4tfl1E5/C3NmcjpKKp1l1kL7BbTjCHcnT6COrLw0+H5y0QAvOmhjN25CmXszlnUAS/rejjk9y2otUGsKK6nEwOmp5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p6QrGwM0FYN6qk8otcP9/MCeS3eZ0FTkYuOqNUc7OBE=;
 b=kmydZ+v/Ai8oQC/5lzTZhdJx5q3lw19jpyd8rvpsij+orbThAziHnlh5boLK8VlfYUWMYzgHYJvfDrk4YjC8f3Yifgsn6RPoKAeyAf+S32qeSttyPK/sxJKZ96cmkFbX3glON+esVzn+gxZpMp2MHN94pcOuxSHluHGx3Fr7ts9ZQRta3duNI6IvX/42u6Ahs2smtv40l2QqjbKlHpbNtAKVKC/3OT1Rkk/xBcwSGYFTAgn60Btr9e7ELKXmcmUJijtHSM13k9ZuYbthNdUlcyDqGqqgqj12DJr7MhC+WplIIMOtowF+UcutdcsAquaOqlGaxyCUD4gULePss84iWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=networkplumber.org
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p6QrGwM0FYN6qk8otcP9/MCeS3eZ0FTkYuOqNUc7OBE=;
 b=O3BQfJn8rpMKaOzqPduN+fGKPjC5/MM3SPh5+QUWZhTMWGayfV4ATWMCbL8DmSc7FqbsgTtYwJfnyUZo07gtbeEfRtd3n6DLX7wzwiC1R5v4B7pMgzOxGGGhJNVTRuvrRV2VUqO8geHBwxFFKgKRYE57aXdeFGjPOaH6u8LuQIE3QFPmb8vJZ0Ex3GmSmW56e0Cy7XO7FzadB8y9F9A2E3xEA7a6VTaQewTKycAEkVciM0aEuGJw8CUqhulIx64jI1TTDliorlZIjbbd8euCEc3hZptDQymUmpGukGsvG/Y2SCik9pSGpyTmW5ZXO62wuGz5HL9wzocb0uWAQ5qrng==
Received: from CY5PR15CA0183.namprd15.prod.outlook.com (2603:10b6:930:81::29)
 by CH2PR12MB4168.namprd12.prod.outlook.com (2603:10b6:610:a8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 12 Dec
 2026 13:32:06 +0000
Received: from PH2PEPF00048918.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::9) by CY5PR15CA0183.outlook.office365.com
 (2603:10b6:930:81::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sat,
 12 Dec 2026 13:32:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH2PEPF00048918.mail.protection.outlook.com (10.167.243.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sat, 12 Dec 2026 13:32:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 12 Dec
 2026 05:31:52 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 12 Dec
 2026 05:31:51 -0800
Date: Sat, 12 Dec 2026 14:31:43 +0100
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: Thomas Monjalon <thomas@monjalon.net>, Andrew Rybchenko
 <andrew.rybchenko@oktetlabs.ru>, Dmitry Kozlyuk <dmitry.kozliuk@gmail.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>,
 Ori Kam <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>, <dev@dpdk.org>
Subject: Re: [RFC PATCH 0/8] probe ports by network interface name
Message-ID: <zrytz3egzpddy2wsvcrimh3rifzb7m5huyv4euaqxbwclca5ub@q6sovrwuzzha>
References: <20261211135056.2698688-1-dsosnowski@nvidia.com>
 <20261211092958.05b6dd9a@phoenix.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261211092958.05b6dd9a@phoenix.local>
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048918:EE_|CH2PR12MB4168:EE_
X-MS-Office365-Filtering-Correlation-Id: 53df32c3-9ccb-4182-f085-08df585450c5
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|5023799004|11063799006|4143699003|6133799003|13003099007|18002099003|22082099003|261028144727099003|261026121527099003|261026130827099003|261026140227099003|261021121427099003|261021123027099003|261021130227099003|261022105027099003|261009223027099003|261022113327099003|261022075727099003|261021135927099003|261022115727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: kL6fVH7kBXTnGDjLZWplyG8iQMUWwyMS2mSfmEnkxl+hD/MFGl1J261WyDnOaqBnhFdJC4lAbSjYk8Ez1dNZelVDUOx0znQxuDbhUI7havlyMEQquNn0P4AdqdsYQySAWpdTJdHN/wiHBScr8leVklmJkfcslExODniV45U/ZEV86EHrRU3cHml+dikbhyajZQF8+PrqZi35+XWmcB/CXveA6GL2V5FL+6R0yc+x8CYZtdrJqOjneJS0QnBO+tTHDUxTTE7nfeg5S9URSJ6TwjIF9z6sA3N6b2y/3vNvOl8I/aLNUkNtrkUYwPDt/G7sbqALz6YAFYP8n7f5nOL6uwqus+pdvCrSuV+h2XlJqOCH1MTbJOSDQYYejH5XS2iuJnfFc4h64hPa2rmIwN7ih1huN+ZKaSHssjKvmKiu8qlVGR2+pDo7RUXlrICe0gJ+03wG4pimyDRhgZDYqZ7FbXHs1e4s+I37Y/qk1urFYu0yPskltk6yA2b3fgFTUphr6mN27/KFd7oHphUzhQWmHgOrBwOeEQCb655JIJA/mO5Ll9glJiHzgAcAqXSKDXFx/+/hZQdVGRPB14OSQ0CB2/Fm/ggilvZbVdDodPEZIaVbOa4DuHuan21wCKKRchvFARatyuTWTdQnwi9JJ0cTqlbOV0NlWukZA9Z8P2IEW5GHO+JbzXlxoIW/DIxb6Wy3JC0TgYM6KUO9zWIZ6+24fg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(5023799004)(11063799006)(4143699003)(6133799003)(13003099007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026130827099003)(261026140227099003)(261021121427099003)(261021123027099003)(261021130227099003)(261022105027099003)(261009223027099003)(261022113327099003)(261022075727099003)(261021135927099003)(261022115727099003)(261102130727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: c883UVfendDyviK7wefu8D6hTzFy9VWShyBwDebG7HjeKn6G5Ral0zr4eE1BYDqkFTX+LczfJCdWc8h7CNnb476Us6jstBrHDiIH5bWIUUIsnwOz+hrQpPPq3GNRBeBCIzPJRJ3fg9rA/ZgUO2v8/qtu0agIxv5M7jgs8W+FkuGZw6X4JY0848IUb2gyzyjt90mQmyuNg0x2KFZELPG4aBf7ww/rmuNf2FbTTKVMxxArr5OFFOWGMfxGKXmM1RraBKPW7JuwIohGEeUWWNr2X9Hy4sERnvcZUi0H4aERsfQSUVTDLWUGdc6o0Yv07WrVXKDjoSV3KWO1Q5Zm2Bcexv/6C4j4E9m6VlFsJ6TOreWkDepLj3yv0riM2ZIQD/07txAGPHNFx0LWUwnfarb6ATEHf71TjEro5mArncqcd3AGMSO7lEyoYZ25h7KCnZG5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 13:32:06.4604 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 53df32c3-9ccb-4182-f085-08df585450c5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: PH2PEPF00048918.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4168
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stephen,

Thank you for the review. My answers are inline.

On Fri, Dec 11, 2026 at 09:29:58AM -0800, Stephen Hemminger wrote:
> On Fri, 11 Dec 2026 14:50:48 +0100
> Dariusz Sosnowski <dsosnowski@nvidia.com> wrote:
> 
> > Goal of this RFC is to provide a more ergonomic way to probe
> > ports associated with existing Linux network interface.
> > This patchset contains a minimal working example for mlx5 driver.
> > Hopefully this could also benefit other drivers
> > relying on network interfaces, such as tap or af_packet.
> > 
> > Bifurcated network drivers use existing system interfaces
> > as a backend for DPDK port, such as Linux netdev or IB devices
> > in case of mlx5 driver.
> > 
> > On Linux, NVIDIA NICs with embedded switch (E-Switch) expose
> > additional representor netdevs for each port connected to the switch.
> > Probing representors requires:
> > 
> > - knowledge of switch topology to properly encode representor,
> > - knowledge of the primary PCI/auxiliary device for the switch.
> > 
> > First requires users to translate netdev to representor devarg,
> > to encode PF and VF or SF number, along with possible
> > PCI controller index in case of representors of external vports.
> > This is done for example through parsing netdev's phys_port_name
> > string or relevant devlink port attributes.
> > 
> > Second requires more complex logic in case of mlx5 driver.
> > For setups with shared E-Switch, such as Multiport E-Switch,
> > there are multiple PFs connected by a single IB device.
> > User is required to provide the BDF of the PF bound to the IB device,
> > which involves traversal of whole netdev to IB port, to IB device
> > topology.
> > 
> > This series adds the "kernel_ifname" argument
> > in the class layer of the Ethernet class:
> > 
> >   class=eth,kernel_ifname=<name>[/driver=<driver>,args...]
> > 
> > It selects a single port by its network interface name.
> > EAL calls a new optional class callback with the class layer.
> > Without bus layer, ethdev asks the callbacks registered by drivers
> > for the device of the network interface,
> > and sets the bus and the name of the device.
> > The PMD gets the name from the class layer.
> > EAL does not know the "kernel_ifname" key.
> > 
> > The bus layer cannot be given with "kernel_ifname",
> > because the driver finds the device.
> > "kernel_ifname" is not accepted in the device arguments
> > of the simplified syntax, or in the driver layer.
> > 
> > This patchset specifically forbids usage of "kernel_ifname"
> > and "representor" together, because resulting probing logic
> > would become too complex. For example:
> > 
> >   class=eth,kernel_ifname=pf0vf3,representor=vf[0-1]
> > 
> > Opens a question how to implement and define the logic:
> > 
> > - probe union of matched ports
> > - probe intersection of matched ports
> > - kernel_ifname names the device,
> >   representor means representor on the device
> >   - this also contradicts one of the goals
> >     which is to use ifname in place of representor
> > 
> > Combining two device arguments leads to more "loose" API.
> > Combination is rejected to simplify the probing API.
> > 
> > The new class callback is added at the end of struct rte_class,
> > which is in a public header.
> > Classes are defined only by DPDK libraries,
> > so the size change is ignored in the ABI check.
> > Is it acceptable in 27.03?
> > 
> > Series contains:
> > 
> > - Patch 1 - Small mlx5 fix for error handling on devargs parse.
> > - Patch 2 - Fix ethdev port iteration with "class=eth,..." devargs
> >   which have a driver layer.
> > - Patch 3 - Add rte_if_nametoindex() to avoid platform-dependent code
> >   at ethdev layer.
> > - Patch 4 - Add an optional class callback to EAL,
> >   called by rte_devargs_parse() with the class layer.
> >   Without bus layer, the class may designate the device.
> > - Patch 5 - Add "kernel_ifname" class argument to ethdev:
> >   device lookup through callbacks registered by drivers,
> >   port iteration, and a helper for PMDs.
> > - Patch 6 - Allow iteration by device name in all buses which support
> >   "name" bus parameter. This allows mlx5 SFs to be properly iterated on
> >   with RTE_ETH_FOREACH_MATCHING_DEV() macro.
> > - Patch 7 - Add mlx5 common function finding the device
> >   of a network interface through RDMA netlink.
> > - Patch 8 - Add mlx5 support for probing ports
> >   by kernel_ifname device argument.
> > 
> > Dariusz Sosnowski (8):
> >   net/mlx5: fix error code on devargs parsing failure
> >   ethdev: fix port iteration with driver layer
> >   eal: add function to get network interface index
> >   eal: allow device class to designate device
> >   ethdev: add network interface name device argument
> >   ethdev: support port iteration on generic buses
> >   common/mlx5: find device of network interface
> >   net/mlx5: support probing port by network interface name
> > 
> >  devtools/libabigail.abignore                  |   7 +
> >  doc/api/doxy-api-index.md                     |   1 +
> >  doc/guides/nics/mlx5.rst                      |  25 ++++
> >  doc/guides/prog_guide/devargs.rst             |   4 +
> >  doc/guides/prog_guide/ethdev/ethdev.rst       |  12 ++
> >  .../common/mlx5/linux/mlx5_common_auxiliary.c |   2 +-
> >  drivers/common/mlx5/linux/mlx5_common_os.c    | 103 ++++++++++++++
> >  drivers/common/mlx5/mlx5_common.h             |   4 +
> >  drivers/common/mlx5/mlx5_common_private.h     |   1 +
> >  drivers/common/mlx5/windows/mlx5_common_os.c  |  16 +++
> >  drivers/net/mlx5/linux/mlx5_os.c              |  53 ++++++-
> >  drivers/net/mlx5/mlx5.c                       |   8 +-
> >  lib/eal/common/eal_common_devargs.c           |   8 ++
> >  lib/eal/include/meson.build                   |   1 +
> >  lib/eal/include/rte_class.h                   |  16 +++
> >  lib/eal/include/rte_devargs.h                 |   4 +
> >  lib/eal/include/rte_if.h                      |  41 ++++++
> >  lib/eal/unix/meson.build                      |   1 +
> >  lib/eal/unix/rte_if.c                         |  22 +++
> >  lib/eal/windows/meson.build                   |   1 +
> >  lib/eal/windows/rte_if.c                      |  16 +++
> >  lib/ethdev/ethdev_driver.h                    |  58 ++++++++
> >  lib/ethdev/rte_class_eth.c                    | 131 ++++++++++++++++++
> >  lib/ethdev/rte_ethdev.c                       |  25 ++--
> >  24 files changed, 545 insertions(+), 15 deletions(-)
> >  create mode 100644 lib/eal/include/rte_if.h
> >  create mode 100644 lib/eal/unix/rte_if.c
> >  create mode 100644 lib/eal/windows/rte_if.c
> > 
> > --
> > 2.43.0
> >
> 
> You don't need to add rte_if_nametoindex(). Instead use the common pattern
> of introducing needed wrappers in Windows OS shim. Doing it that way
> keeps EAL smaller.

Providing the wrappers in OS shim was something I looked into initially.
I decided to go with the wrapper because of the following:

- if_nametoindex() has different semantics on Windows than Linux/FreeBSD
    - According to Windows docs, when this function fails
      it is not possible to determine an error code,
      so no good error can be reported.
    - Documentation lists ConvertInterface* APIs as preferred.
    - https://learn.microsoft.com/en-us/windows/win32/api/netioapi/nf-netioapi-if_nametoindex
- Adding this function shim requires:
    - Including <net/if.h> in ethdev library code
      which pulls in a lot of unnecessary (for now) definitions and declarations,
      where only if_nametoindex is needed here.
    - Adding net/if.h file to lib/eal/windows/include.
      This will include iphlpapi.h header.
      Linking additional library (iphlpapi) to EAL/ethdev will be needed.

If the above is acceptable, I'll move to OS shim solution.
Also, this might not be needed if we move to kernel_ifindex (see below).

> Also ifnames are not a stable thing, they can change
> while application is running.

Agreed that it might cause some problems.
Documented assumption here was that port is probed after network interface
reached its final name because of udev, but users might change the names manually after that point.

Alternative is to move to kernel_ifindex.

What do you think about replacing kernel_ifname with kernel_ifindex?
This would delegate the translation of the name to the application:

  class=eth,kernel_ifindex=<index>[/driver=<driver>,args...]

> 
> 
> The AI review came up with some things.
> 
> Review: [RFC 0/8] probe port by kernel network interface name
> Dariusz Sosnowski, 11 Dec 2026
> 
> Applied cleanly to main (27.03-rc0). EAL, ethdev, bus and net/null
> build with -Dwerror=true on Linux after patch 8. common/mlx5 and
> net/mlx5 were not compiled (no rdma-core in the build environment).
> 
> Series summary
> --------------
> 
> The direction is reasonable: the key lives in the eth class layer,
> the resolver hook is generic in ethdev, and only the bond case
> really needs driver knowledge (RDMA netlink). Four things need
> rework before this goes past RFC:
> 
> - Patch 4 changes the layout of struct rte_class, which is in an
>   installed header and registered through the stable
>   rte_class_register(). 27.03 is not an ABI window.
> - Patch 3 adds a public EAL API that is not needed; a Windows
>   header shim for if_nametoindex() is enough.
> - The interface name is resolved again at every step (resolver,
>   probe, each iterator match) instead of once; only the ifindex is
>   stable while the application runs.
> - Two -a options resolving to the same device are silently
>   collapsed to one, and the bond path in patch 8 can spawn the
>   same representor twice under different port names.
> 
> 
> Patch 3/8 eal: add function to get network interface index
> -----------------------------------------------------------
> 
> Warning:
> 
> A new public header and experimental API is too much for a
> one-line wrapper. The only caller, eth_kernel_ifname_cmp(), checks
> for 0 and never looks at rte_errno, so the wrapper adds nothing.
> 
> Drop this patch. Windows has if_nametoindex() with the POSIX
> signature in iphlpapi, so a header shim alongside the existing
> dirent.h and sys/queue.h shims is enough:
> 
>   /* lib/eal/windows/include/net/if.h */
>   #ifndef _NET_IF_H_
>   #define _NET_IF_H_
> 
>   #include <rte_windows.h>
>   #include <iphlpapi.h>
> 
>   #ifndef IF_NAMESIZE
>   #define IF_NAMESIZE 16
>   #endif
> 
>   #endif
> 
> Add iphlpapi to the EAL Windows ext_deps next to ws2_32. Keep it
> as its own header rather than in rte_os_shim.h, so iphlpapi is not
> pulled into every user of the shim. ethdev then includes
> <net/if.h> and calls if_nametoindex() directly.

Discussed above regarding rte_if_nametoindex().

> 
> 
> Patch 4/8 eal: allow device class to designate device
> ------------------------------------------------------
> 
> Warning:
> 
> struct rte_class is in rte_class.h, which is in the public headers
> list, and rte_class_register() is exported as a stable symbol. An
> out-of-tree class built against the old header has no
> devargs_parse member; rte_devargs_parse() then reads past the end
> of that object and calls whatever is there. The abignore entry
> justifies this with "classes are defined only by DPDK libraries",
> which the API does not enforce.
> 
> Either wait for the 27.11 ABI window, or keep the struct unchanged
> and add a separate registration, for example:
> 
>   __rte_experimental
>   int rte_class_devargs_parse_register(struct rte_class *cls,
>                                        rte_class_devargs_parse_t fn);
> 
> with the callback table kept privately in eal_common_class.c.

It'll be updated in v2 - Internal rte_class_devargs_parse_register()
will be added, similar to how ethdev implements it in this
patchset to avoid ABI change.
No need for __rte_experimental, since it can be internal API.

> 
> Info:
> 
> The bus hook runs inside rte_devargs_layers_parse() but the new
> class hook runs only in rte_devargs_parse(). rte_dev_iterator_init()
> calls rte_devargs_layers_parse() directly and never sees the class
> designation. Fine for this series, but the asymmetry should be
> stated in the rte_class_devargs_parse_t doc comment.

Ok, v2 will document that.

> 
> 
> Patch 5/8 ethdev: add network interface name device argument
> -------------------------------------------------------------
> 
> Warning:
> 
> The interface name is a user-changeable label, and the series
> keeps it as the reference long after probe. The name is not
> interpreted anywhere (good), but it is turned into an ifindex
> independently at each step:
> 
>   - eth_devargs_parse() -> resolver -> if_nametoindex() in
>     mlx5_kernel_ifname_dev_name()
>   - mlx5_os_pci_probe_pf() / mlx5_os_auxiliary_probe(),
>     if_nametoindex() again
>   - eth_kernel_ifname_cmp(), if_nametoindex() for every port on
>     every iteration step
> 
> Only the ifindex is stable while the application runs. Names are
> not: at boot, udev rules and NetworkManager rename interfaces while
> the application may already be starting. Each lookup can see a
> different name space:
> 
>   - before the rename, the configured name does not exist yet and
>     probe fails with "No device found"
>   - worse, the configured name may be a transient kernel name
>     (eth1) that at that moment belongs to a different netdev, so
>     the wrong port is probed
>   - between probe and the testpmd attach iteration, the port can be
>     renamed and is no longer found
>   - a secondary process re-parsing the same devargs string through
>     hotplug_mp later resolves a different device or none
> 
> Resolve the name once, in eth_devargs_parse(), and carry the
> ifindex from there on:
> 
>   - resolver callback takes the ifindex:
>       typedef int (*rte_eth_kernel_ifname_resolve_t)(
>               unsigned int ifindex, struct rte_devargs *da);
>   - struct rte_eth_devargs holds "unsigned int kernel_ifindex"
>     instead of the char[16] name, and the mlx5 probe paths compare
>     list[i].ifindex / spawn.ifindex against it directly
>   - rte_eth_iterator_init() resolves kernel_ifname once and rewrites
>     the class string to an ifindex key, so eth_dev_match() compares
>     dev_info.if_index against a number and never touches the name
> 
> The name should only appear in log messages after that point.
> 
> Resolving once fixes everything after probe, but not the boot race
> at the lookup itself; that is inherent to selecting by name. The
> documentation in ethdev.rst and mlx5.rst must say so: the
> application has to start after interface naming has settled (for
> systemd, order the unit after the udev and NetworkManager units
> that rename the interface), and transient kernel names must not be
> used.

Discussed above - using kernel_ifindex as an alternative.

> 
> Devargs from the EAL command line are matched to devices with
> rte_bus_find_devargs(), which returns the first entry with the
> same bus and name. Both of these resolve to the same PCI device:
> 
>   -a class=eth,kernel_ifname=pf0vf0 -a class=eth,kernel_ifname=pf0vf1
> 
> The second entry is never used and pf0vf1 is silently not probed.
> The same happens when mixed with a legacy
> "-a <BDF>,representor=vf1". The representor syntax can express a
> list; kernel_ifname cannot, so users will hit this immediately.
> At minimum reject it: in rte_devargs_add(), fail when an entry with
> the same bus and name is already in devargs_list. Better, allow a
> list value (kernel_ifname=[pf0vf0,pf0vf1]) and resolve each name,
> requiring they designate the same device.

Agreed, will adjust in v2:

- A list value: kernel_ifname=[pf0vf0,pf0vf1]
  (or kernel_ifindex=[12,13]). All entries must designate
  the same device. The PMD probes all listed ports, and fails
  if one of them is not a port of the device.
- rte_devargs_add() fails if an entry for the same device exists,
  and one of the two entries got its device from the class layer.
  A -b with such an entry fails too.

> 
> Info:
> 
> eth_kernel_ifname_cmp() matches any port whose dev_info.if_index
> equals the interface. af_xdp and tap also report the netdev they
> are attached to, so "class=eth,kernel_ifname=eth1" in testpmd
> port attach will also set up an af_xdp port bound to eth1. Restrict
> the iterator match to ports whose rte_device is the one the
> resolver designated, or document it.

Agreed. In v2, rte_eth_iterator_init() will call rte_devargs_parse()
for a "class=eth,..." string. If the class designates a device,
the iterator matches only the ports of this device.

> 
> rte_eth_devargs_parse_kernel_ifname() must be called after
> rte_eth_devargs_parse() because the latter clears eth_devargs.
> That ordering dependency is easy to get wrong in the next PMD;
> consider folding it into a single helper taking struct rte_devargs.
> 
> A generic Linux fallback resolver in ethdev, reading the
> /sys/class/net/<name>/device link (PCI function or auxiliary SF),
> would cover PF, VF, SF and representor netdevs of any driver.
> Only the mlx5 bond case needs the RDMA netlink walk in patch 7.
> Without it the new class key works for one vendor only.

Regarding fallback resolver, I prefer not to add it:

- Most PMDs do not read the new key. With a generic fallback,
  such a PMD would probe the device with its default ports
  and ignore the key, with no error. Now, only a driver which
  supports the key registers a callback, so the user gets
  an error.
- For a NIC which is not bifurcated, the network interface exists
  only while the kernel driver owns the device. Then the DPDK PMD
  cannot probe it.
- It is Linux-only code in ethdev.

Alternatively, it could be an opt-in default resolver, so any PMD relying
on Linux network interfaces would inherit implementation from ethdev.

> 
> Release notes entry for the new class argument is missing.

v2 will cover release notes.

> 
> 
> Patch 6/8 ethdev: support port iteration on generic buses
> ----------------------------------------------------------
> 
> Info:
> 
> The commit message describes a bug (ports of an attached auxiliary
> device are not set up by testpmd) present since the auxiliary bus
> was added. Add a Fixes: tag and Cc: stable@dpdk.org, like patch 2.

v2 will add the tags.

> 
> 
> Patch 8/8 net/mlx5: support probing port by network interface name
> -------------------------------------------------------------------
> 
> Warning:
> 
> In the bond branch of mlx5_os_pci_probe_pf(), kernel_ifname now
> accepts PFVF/PFSF/PFHPF ports of every bonded PF under the owner
> PCI device, with pf_bond = pf_num. build_port_name() prefixes the
> port name with dpdk_dev->name, so a PF1 representor probed this way
> is named "<PF0 BDF>_mlx5_bond_0_...pf1vf0", while probing PF1 with
> representor=pf1vf0 names it "<PF1 BDF>_mlx5_bond_0_...pf1vf0".
> The already-spawned check in mlx5_dev_spawn() is by name only, so
> the same vport can end up as two ethdev ports. Either keep the
> spawn under the PCI function that owns the PF (resolve to that
> function in patch 7 rather than the bond owner), or make
> build_port_name() use the PF's own address for bond representors.

The new key gives the PCI device of the bond IB device,
which is the bond owner (PF0). So a PF1 representor gets the name
"<PF0 BDF>_mlx5_bond_0_representor_c0pf1vf0". This is the same name
as with the syntax documented in mlx5.rst:

  <Primary_PCI_BDF>,representor=pf[0,1]vf[0-2]

So the already-spawned check works between these two forms.
The duplicate that you describe exists already without this
series, between "<PF0 BDF>,representor=pf1vf0" and
"<PF1 BDF>,representor=pf1vf0":
mlx5_device_bond_pci_match() accepts both.
It can be fixed separately in mlx5.

> 
> Info:
> 
> mlx5_os_parse_eth_devargs() sets rte_errno = EINVAL for every
> parse failure; the helpers return a negative errno, use it:
> 
>   ret = rte_eth_devargs_parse_kernel_ifname(dev->devargs, eth_da);
>   if (ret < 0) {
>           ...
>           rte_errno = -ret;
>           return ret;
>   }
> 
> Same applies to the two sites fixed in patch 1.

Will adjust in v2.

Best regards,
Dariusz Sosnowski
