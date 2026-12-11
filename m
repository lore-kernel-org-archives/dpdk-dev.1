Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A35C606A68C
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mHk1tz54
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B79BC427DF;
	Fri, 11 Dec 2026 14:52:06 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011046.outbound.protection.outlook.com [52.101.52.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 5A178427DD
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:52:05 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AQSJtn70c9qvEqyFVWZqXh8EZ05g9ldYDnqBO61L8kkNQOkVSGZF21cr31w31e969KOK2jGS8BJ//gGCcnbm3eI6NiZVmB1E42jRZc6bHSuePqux21H8l0Qq7tGb7gtblv4gwAuJO5dylMcR+RJCFYL02e9spMMTjvU5WNJ++80J2XPzxBccyEWNCnTlRcnIvLvm+Y/gbdguPKEA/XYG+Cow2TG0K9MmkZQ5xovSb6/2Rr0mQdcvLCFLY8fDvSRXSLkWAefmzYK/4mQUm7UXVZcDhFFi6vzMdmLzdM4tYpXFEsZtzrl2/XZ6nmq5R13G+UVSwDxrqWvqTRph6+PBcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YKZMUXOvyqSLU2vyfRcsP5jcCVhbKpmfbuuke6GfJYA=;
 b=kr6kdRHtiKm9Drt4aJ/UlFCDNb8qhUxF5JOBr8DiE1iqazJjFguQcBbG1LycruuMbsummRXWgPfut4rPNId9j8nDSZq6ThIlRRoPOf2pb3QIuiCuePjFSgWfGX8K5/HMkfEmnk+BpqwBkbsqtVejq61UucpSk5Q5C0Cie6oPeizGrJFj7AlU6VBtQb1+XWoTyvsmvLNnNa7JEFTKJigHsUIHSylO01AmYynRtLsi/0YG6lql/l6FPTEQEbQA/hjVsMa1GdFm91i/f8EjEjubDRGoBK42Kx5XgC6Es5HMFG3DE3QWO7v8imR6aD642BhlwZNSsWTN8i47dtyYuBX/NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YKZMUXOvyqSLU2vyfRcsP5jcCVhbKpmfbuuke6GfJYA=;
 b=mHk1tz544UsAwQCxVyYHARmDvvTI220kCpWBSgURjScrqpZ8WoESOgwoKCrcoiR1C3PvYby2CkZypDAZQ3HeUHabnkhTslIsvWMF0TH2qPDVgrWlgQB82fCzfixHw8mtLzlhdjQyyttz4tG5VpjOfWGccGxhCDf29mt9aTWNeTKqzd03IX1rlVWiBFblesJX/2JiD3WZaI04ahPgOgeum0fbiJID2h5Ec6AJKk37rsDYuZE13KUX+OWaiuq1EWWNhSw8rUNPur9gSwe5iGHPT2s3mwuDh7NxQymjPlmKoid2bNpHfKeJtWdbSj+BYykcpf/fRGW7eWCKKMWLtd83tw==
Received: from CH2PR14CA0024.namprd14.prod.outlook.com (2603:10b6:610:60::34)
 by CH1PPF2EB7CF87B.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::60b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:51:55 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:60:cafe::71) by CH2PR14CA0024.outlook.office365.com
 (2603:10b6:610:60::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 13:51:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 11 Dec 2026 13:51:54 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:30 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:28 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
CC: <dev@dpdk.org>
Subject: [RFC 8/8] net/mlx5: support probing port by network interface name
Date: Fri, 11 Dec 2026 14:50:56 +0100
Message-ID: <20261211135056.2698688-9-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|CH1PPF2EB7CF87B:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d34d7c1-56bc-445a-f375-08df578dea91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|11063799006|18002099003|56012099006|6133799003|22082099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003|261026135527099003|10067099003|261022115727099003|261026140227099003|261026121527099003|261026130827099003|261022113327099003|261102130727099003|261009223027099003|261021130227099003|261021133027099003|261021135927099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: dlxiDS+cyk2eVvQdTgj0pX23JfvMYHC482pKaoWyOb4EVShHRsiczh8Xn7d123Nhr3IexlwSVD9aS7Nsu7aHlphOY0IcPEQaQojxS9cBn1bJ5FFR7K4/S4j5wccqtxQJeACfJdXTkuV9IsS+rfaQzYM56XlaNVxqWUACVNGAwe5iC1+IjN2OWCMMeFtc+hsPybsDaLSMS556D6hcCh7f44T9a7FR4odu5YyURe9w3qOtTrLbLLpM14hr5nzRfscjyCUPPYDCwJuYY6A4cLlnEkVRUT9+45owDae6tP4CDnp059ojbl6CcqHxOBV1iKFe7oqcKb1XBdK0BKVo+XtqkSpGOXwGcKsN6MclS9wMtIDraBQLy8WyNN4YSEeGCwcAImyrFgjY7yxsykcwrXzhfZx+yk4xuNYAFtw0HDOTUAcf129pKZoCHSPsUdQZbGCgTOJGuljbgkJSMdhsxjgo2xJDm/JWRYOW+7NfV0Dyj7cbMi1vFgbBg0lb1UzaDHDUALbnXRPczkHhaW8rtbIEZiBAOrNtdVQvdLzZbNHoNIxyyFfINNFCCOD0Gqs5d1hf61552QUS+ymwK0pXiDxiGXzYXVbBrqsGG/K93iIcHNEihW/I1B0LZgPwocZdZSPNRMwkzYGuoUxzrLEMjzcMooI/0wWNhpn4pIHCdGNAm1PW8P3Gjki01LPPcfrZ02t+0uAIfMTvzOKkkeT9RHW0og==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(18002099003)(56012099006)(6133799003)(22082099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026135527099003)(10067099003)(261022115727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261022113327099003)(261102130727099003)(261009223027099003)(261021130227099003)(261021133027099003)(261021135927099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7iQTJlezAjgiVGVlREv4cHghh+0YP+elALaV+ePATEuuLzm3eaGqbLoXIuh9r9ImUv3sxmzVSwJ84JlxTAejjfYiZSNWROVVclEPpQNm5WiRKeFh/iWVOj+aFWNNWAjXk0zFXboOkfWPScGtfBJ9z7ZIStk7XjezVKDfiPv3CvGpdNoVDjuAwimLNrr9UYa/DzG0R+lfnX9f0nyG+AP70RYozcEHCvM8QZ8II0hLwG+jXIOak1fGKDp2dvEyiWO1kXLzKpX9QPEL9t5llPFwJK1XS1zOGjmYMps3iczT7L2tG1qTYPccxUWHix0iCnU/T97TdJgLq+lDeiKO5I/GVHv+LjWiia2jrHUDizJjTVeHaj9+rhv7606pdDOwmjLog98GCGthlHqy14DopEKh8lsJjkgOYLX0nncFjKYB+F/cSkHj2O/OHcT6LDnDolvQ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:54.5869 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d34d7c1-56bc-445a-f375-08df578dea91
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF2EB7CF87B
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

Support the "kernel_ifname" device argument, selecting a single port
to probe by its network interface name.
The port can be an uplink, a representor, an SF or a bonding device.

The device of the network interface is found by the common mlx5
function, registered in ethdev.
On bonding device, ports of all bonded PFs are probed
through the PCI device of the bond owner.

Unlike with the "representor" device argument,
the related uplink port is not probed implicitly.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 doc/guides/nics/mlx5.rst         | 25 ++++++++++++++++
 drivers/net/mlx5/linux/mlx5_os.c | 51 ++++++++++++++++++++++++++++----
 drivers/net/mlx5/mlx5.c          |  8 ++++-
 3 files changed, 78 insertions(+), 6 deletions(-)

diff --git a/doc/guides/nics/mlx5.rst b/doc/guides/nics/mlx5.rst
index 890a2abe25..92159352ba 100644
--- a/doc/guides/nics/mlx5.rst
+++ b/doc/guides/nics/mlx5.rst
@@ -790,6 +790,31 @@ for an additional list of options shared with other mlx5 drivers.
 
     <Primary_PCI_BDF>,representor=pf[0,2]vf[0-2]
 
+- ``kernel_ifname`` parameter [string]
+
+  This parameter can be used to probe a single port,
+  selected by the name of its kernel network interface.
+  The port can be an uplink, a PF, VF or SF representor, an SF or a bonding device.
+  It is supported on Linux only.
+
+  It is a standard parameter of the ``class`` layer, described in
+  :ref:`ethernet_device_standard_device_arguments`.
+  It cannot be combined with the ``representor`` parameter.
+  The driver finds the PCI device or the SF of the network interface.
+  For a bonding device, it is the PCI device of the bond owner.
+  Other driver arguments are given in the ``driver`` layer.
+
+  For instance, to probe the representor with network interface ``pf0vf0``::
+
+    class=eth,kernel_ifname=pf0vf0/driver=mlx5_pci,dv_flow_en=2
+
+  Only the port with the given network interface is probed.
+  Unlike with the ``representor`` parameter, the uplink port is not probed implicitly.
+  When using HW steering (``dv_flow_en=2``), the transfer proxy port
+  must be probed and started before representor ports can be started.
+  More ports of an already probed device can be added with hotplug,
+  for example with testpmd command ``port attach class=eth,kernel_ifname=<name>``.
+
 - ``max_dump_files_num`` parameter [int]
 
   The maximum number of files per PMD entity that may be created for debug information.
diff --git a/drivers/net/mlx5/linux/mlx5_os.c b/drivers/net/mlx5/linux/mlx5_os.c
index 686ccfa66f..9026cddc2a 100644
--- a/drivers/net/mlx5/linux/mlx5_os.c
+++ b/drivers/net/mlx5/linux/mlx5_os.c
@@ -1341,13 +1341,18 @@ mlx5_dev_spawn(struct rte_device *dpdk_dev,
 	int own_domain_id = 0;
 	uint16_t port_id;
 	struct mlx5_port_info vport_info = { .query_flags = 0 };
+	enum rte_eth_representor_type hpf_type;
 	int nl_rdma;
 	int i;
 	struct mlx5_indexed_pool_config icfg[RTE_DIM(default_icfg)];
 
 	memcpy(icfg, default_icfg, sizeof(icfg));
-	/* Determine if this port representor is supposed to be spawned. */
+	/*
+	 * Determine if this port representor is supposed to be spawned.
+	 * Port selected by network interface name is chosen by the caller.
+	 */
 	if (switch_info->representor && dpdk_dev->devargs &&
+	    eth_da->kernel_ifname[0] == '\0' &&
 	    !mlx5_representor_match(spawn, eth_da))
 		return NULL;
 	/* Build device name. */
@@ -1566,8 +1571,10 @@ mlx5_dev_spawn(struct rte_device *dpdk_dev,
 		priv->vport_id = switch_info->representor ?
 				 switch_info->port_name + 1 : -1;
 	}
-	priv->representor_id = mlx5_representor_id_encode(switch_info,
-							  eth_da->type);
+	/* Host PF representor is recognized by VF type, see mlx5_is_hpf(). */
+	hpf_type = eth_da->kernel_ifname[0] != '\0' ?
+		   RTE_ETH_REPRESENTOR_VF : eth_da->type;
+	priv->representor_id = mlx5_representor_id_encode(switch_info, hpf_type);
 	/*
 	 * Look for sibling devices in order to reuse their switch domain
 	 * if any, otherwise allocate one.
@@ -2765,8 +2772,12 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 				case MLX5_PHYS_PORT_NAME_TYPE_PFVF:
 					/* Fallthrough */
 				case MLX5_PHYS_PORT_NAME_TYPE_PFSF:
-					if (list[ns].info.pf_num == bd)
+					if (eth_da.kernel_ifname[0] != '\0') {
+						list[ns].pf_bond = list[ns].info.pf_num;
 						ns++;
+					} else if (list[ns].info.pf_num == bd) {
+						ns++;
+					}
 					break;
 				default:
 					break;
@@ -2944,7 +2955,24 @@ mlx5_os_pci_probe_pf(struct mlx5_common_device *cdev,
 	 * (i.e. master first, then representors from lowest to highest ID).
 	 */
 	qsort(list, ns, sizeof(*list), mlx5_dev_spawn_data_cmp);
-	if (eth_da.type != RTE_ETH_REPRESENTOR_NONE) {
+	if (eth_da.kernel_ifname[0] != '\0') {
+		unsigned int ifindex = if_nametoindex(eth_da.kernel_ifname);
+
+		for (i = 0; i != ns; ++i)
+			if (list[i].ifindex == ifindex)
+				break;
+		if (i == ns) {
+			DRV_LOG(ERR, "network interface %s is not a port of PCI device "
+				PCI_PRI_FMT, eth_da.kernel_ifname,
+				owner_pci.domain, owner_pci.bus,
+				owner_pci.devid, owner_pci.function);
+			rte_errno = ENODEV;
+			ret = -rte_errno;
+			goto exit;
+		}
+		list[0] = list[i];
+		ns = 1;
+	} else if (eth_da.type != RTE_ETH_REPRESENTOR_NONE) {
 		/* Set devargs default values. */
 		if (eth_da.nb_ports == 0 && ns > 0) {
 			if (list[0].pf_bond >= 0 && list[0].info.representor)
@@ -3069,6 +3097,12 @@ mlx5_os_parse_eth_devargs(struct rte_device *dev,
 			return -rte_errno;
 		}
 	}
+	if (rte_eth_devargs_parse_kernel_ifname(dev->devargs, eth_da) < 0) {
+		DRV_LOG(ERR, "failed to parse device arguments: %s",
+			dev->devargs->cls_str);
+		rte_errno = EINVAL;
+		return -rte_errno;
+	}
 	return 0;
 }
 
@@ -3149,6 +3183,13 @@ mlx5_os_auxiliary_probe(struct mlx5_common_device *cdev,
 		return ret;
 	}
 	spawn.ifindex = ret;
+	if (eth_da.kernel_ifname[0] != '\0' &&
+	    if_nametoindex(eth_da.kernel_ifname) != spawn.ifindex) {
+		DRV_LOG(ERR, "network interface %s is not a port of device %s",
+			eth_da.kernel_ifname, dev->name);
+		rte_errno = ENODEV;
+		return -rte_errno;
+	}
 	spawn.cdev = cdev;
 	/* Spawn device. */
 	eth_dev = mlx5_dev_spawn(dev, &spawn, &eth_da, mkvlist);
diff --git a/drivers/net/mlx5/mlx5.c b/drivers/net/mlx5/mlx5.c
index 915ad5816f..bc3bade5de 100644
--- a/drivers/net/mlx5/mlx5.c
+++ b/drivers/net/mlx5/mlx5.c
@@ -3956,6 +3956,10 @@ static struct mlx5_class_driver mlx5_net_driver = {
 	.intr_rmv = 1,
 };
 
+static struct rte_eth_kernel_ifname_resolver mlx5_kernel_ifname_resolver = {
+	.resolve = mlx5_os_kernel_ifname_resolve,
+};
+
 /* Initialize driver log type. */
 RTE_LOG_REGISTER_DEFAULT(mlx5_logtype, NOTICE)
 
@@ -3970,8 +3974,10 @@ RTE_INIT(rte_mlx5_pmd_init)
 	mlx5_set_ptype_table();
 	mlx5_set_cksum_table();
 	mlx5_set_swp_types_table();
-	if (mlx5_glue)
+	if (mlx5_glue) {
 		mlx5_class_driver_register(&mlx5_net_driver);
+		rte_eth_kernel_ifname_resolver_register(&mlx5_kernel_ifname_resolver);
+	}
 }
 
 RTE_PMD_EXPORT_NAME(MLX5_ETH_DRIVER_NAME);
-- 
2.43.0

