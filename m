Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AD6606A686
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JMoIXoqC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C87CE42795;
	Fri, 11 Dec 2026 14:51:53 +0100 (CET)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010015.outbound.protection.outlook.com [52.101.56.15])
 by mails.dpdk.org (Postfix) with ESMTPS id BEFEB41157
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:51:51 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ieh64DqBHYVFaT38/kMtK7qDRdsy8hR4alzcZusDZF4A/kiFJS0RJn/cfe6FmIpsiGecoeal4j7c54aBlppgZJGj8MFyc7ZSd1SO3vQx0fDNoXBnaRHKu5bwhVXCPYhiadGkFF08iG4LnRqAT8jpkCf+edgsdj2oqwHwNXP0bpoR5UKiNdN3Ot/dpjuMQtlXXjN8ufdHvGa4yLwx4/uYNS1CIuFSRwcLRPIEvEvSkHt3IWV+9zLS0kZzGAIkoYF70y3eabLtJqq8kazidTBSfKhzeWvt386Wn111rGZLd61Lph0+ECTZjZkotBtq/PVD45DGyQtDPks6F+gMBd6cXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=916SWLrXKUA3ar0Y5+6qBGGIEpZlRV2PKcrZ55Orioo=;
 b=a2PTIXWGw3N7Cra5z33cMT8gzZ416dLoTHXR6n4B3Yh4UqlLi+J1A8F2G8zY6GdGt3K8+hdBBW+AkXz0GDqQ5o07zZYz8fwXz+02AEz/IvIMPA6Ka3tksIVWGjvGnbYILfmrnAOfha9XAHmE/AuTrnT1ba81kZgXywbzQ909+GwUDZYSrSx8DtvBVt3jae97C3vlYS/pq2CfgmseZ4zFSj4p5hh1Ep31c0u00vcqwVO2uEH1iDa82+jvYyHp49aqJ+962iZrBdRYe8X369FkPytJbKbdbvUTHARoBtylZ52zX78Aq8dfbPLUyOVDBzJfHRNe/ruYERvUR4RRQRBR7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=monjalon.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=916SWLrXKUA3ar0Y5+6qBGGIEpZlRV2PKcrZ55Orioo=;
 b=JMoIXoqCbHAqxKGwMoc4bAVwj+B44NI0XGtqrRssRbk4UTQkjA8Yhp9L002FNNr0L9in0YCduDydOn9GXnTygi21u+BAS0RrsapEpC3Tx65icDCoY1dbnHiHkA2nFQbA8dgjg8u48eg+9bEV7ba+Fn4/TTl4V9Fd3sZWdCv9QVFf1g2ZgHoBpeD4OwE+2puJW9m7+ewSoV9N7dXbf1ZhrQxPh7+Mh8JpkaNGc8GbKsWlped8bUa36FOibLvUe8B+2v4Pk4KE8bvG2bS5tGOKXMvwRMDhWpfUqhaadIe7OsVRLxb2ZxUFVJSJOCy9HvOfZ/082yUlUF4BJOZK+wg9xQ==
Received: from MW4PR03CA0190.namprd03.prod.outlook.com (2603:10b6:303:b8::15)
 by PH8PR12MB6962.namprd12.prod.outlook.com (2603:10b6:510:1bd::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 13:51:45 +0000
Received: from MWH0EPF000D8950.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::87) by MW4PR03CA0190.outlook.office365.com
 (2603:10b6:303:b8::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:51:45 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:24 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:23 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Thomas Monjalon <thomas@monjalon.net>, Andrew Rybchenko
 <andrew.rybchenko@oktetlabs.ru>
CC: <dev@dpdk.org>
Subject: [RFC 5/8] ethdev: add network interface name device argument
Date: Fri, 11 Dec 2026 14:50:53 +0100
Message-ID: <20261211135056.2698688-6-dsosnowski@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8950:EE_|PH8PR12MB6962:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e35a490-70f6-4686-40da-08df578de50d
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|11063799006|56012099006|6133799003|3023799007|22082099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261102124527099003|261102130727099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|10067099003|18002099003;
X-Microsoft-Antispam-Message-Info: cBIZ8y1l7K7S3nlwfW6w2JAJC6d1chWSBnyYxntYfEvCTI37tBaSJs0goVj+JvKzvMSBaIZQanT+d45sBPpoaPnCermEuvqAdTBl6Up3a3usP32Xmq+Nl7ILs4D4lAneoTcCXgJ3b9qHszhI9eVzCvKPL8a3XDV+aRi2GOy8pN8lRYuy1lMn99Bm89CeU5m98hxDNlhCjSO/NgpyLnIwf13QqfrfGRd4KA6YZpqYbQNerdne3oCzfHT7/ylAmOFhxXVnicnPMdyU4XsmLWnu0xkHnLt+IcnjvHglb1A9EAO3WHWchLmDfsSn7CFyi5bW1Lw35xJRlefguuvQAtfHjFE1AJPh8738CrO2n4C7U5rZ6H00MzVLMWo+PeWxDaRLhixlY0VnhvK/a/VeTcpCzw9vmDc+n9iaDLm2iqP3TIQ1o07bx1uDN9tf1f1C7F6smQM9GbdQdVoiUVNvN3E1oqjVb5T+jq7PdinQFkI/4RgxZpQfxUhfdIhCeBsXe1rmZZN++fQBK5ldZxtjphQ6TRhTZR3DShTk7JH0iLniA5Z221Q2amV39ngWZV/IORoEhdLghoeMQYmx6n7R0Gq1RSp/68q+VJyKgJzUSIncszrr1TehX7gHp4Qey1e9N3i+z6wcZZzOxuq8HoPy4BLv/KL6ay1Xz/2dLFN1xygiZlgpeiw7sT25foaaF1KYf6k6+Z58N1xugNTySdvdBVQf1g==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102124527099003)(261102130727099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(10067099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oYb1y4zuZbyMEbQnZtEfpUntnsVARB36JpfyQu2MFMRVkAajGvjPq961EQ+5yatWzSYOPu+I4IHvBGGDKb1SKZm3sk/o9Vp+ASm03uAzHzko8VFVebfMvUKZK9jOL3bZbXzo3XH6nfljumUVSInDs1Fhvhz/e5HhpJ7xb2Iu/mMtbA36Yyzk5CX/SpLwZQJJlThlgd6w1iiC/A1v1PWzNwrY+42GOL9AXev9+ZFP9e4/vDvHzqufdCbKmPi2KpBl7yxzMnyLc8Jz9cU17DiBX9MHCvHAtm9mzBbLlzU1Rt4EtsKZku5adbnNi3wKV+1tXEoQUGQ2+PLxxUvaBmQbzva1rQTffi0DFQQP6jIW2No0+lkcVSx94l3DJ74aMsmJZiffqKSjqJ0TmQVqBmAqdbTxzlzPw+prpnc+Kdvd3B4KGqdEQCBir5EvhTHUAzfN
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:45.3791 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e35a490-70f6-4686-40da-08df578de50d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8950.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6962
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

Goal of this patch is to allow probing a device
by the name of its kernel network interface,
given as an eth class parameter.

Bifurcated network drivers use existing system interfaces
as a backend for DPDK port, such as Linux netdev.
To probe the port of a given netdev, the user must find
the device of this netdev and the device arguments
which select its port. This can require driver-specific logic.

This patch adds the "kernel_ifname" argument in the eth class layer:

  class=eth,kernel_ifname=<name>[/driver=<drv>,args...]

It selects a single port by its network interface name.
The bus layer cannot be given.
ethdev asks the callbacks registered by drivers
for the bus and the name of the device of the network interface,
so the drivers do all of the necessary device discovery.
PMDs get the name with rte_eth_devargs_parse_kernel_ifname().

The ethdev iterator matches ports by comparing the interface index
reported in device info with the index of the given interface.

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 doc/guides/prog_guide/ethdev/ethdev.rst |  12 +++
 lib/ethdev/ethdev_driver.h              |  58 +++++++++++
 lib/ethdev/rte_class_eth.c              | 131 ++++++++++++++++++++++++
 3 files changed, 201 insertions(+)

diff --git a/doc/guides/prog_guide/ethdev/ethdev.rst b/doc/guides/prog_guide/ethdev/ethdev.rst
index ff2ab69b0f..b2dfcf35e7 100644
--- a/doc/guides/prog_guide/ethdev/ethdev.rst
+++ b/doc/guides/prog_guide/ethdev/ethdev.rst
@@ -511,6 +511,18 @@ and pass common configuration parameters to those ports.
   Note: PMDs may have additional extensions for the representor parameter.
   Consult the relevant PMD documentation for supported devargs.
 
+* Use ``kernel_ifname`` in the ``class`` layer to select a single port
+  by the name of its kernel network interface::
+
+   -a class=eth,kernel_ifname=eth1
+   -a class=eth,kernel_ifname=eth1/driver=<drvname>,<driver_args>
+
+  The PMD finds the device of the network interface,
+  so the ``bus`` layer cannot be given.
+  ``kernel_ifname`` cannot be combined with ``representor``.
+  Interface names containing ``,``, ``[``, ``]`` or ``=`` are not supported.
+  Consult the relevant PMD documentation for support of this argument.
+
 
 Extended Statistics API
 ~~~~~~~~~~~~~~~~~~~~~~~
diff --git a/lib/ethdev/ethdev_driver.h b/lib/ethdev/ethdev_driver.h
index ac6f850a7e..cfd5ba7db4 100644
--- a/lib/ethdev/ethdev_driver.h
+++ b/lib/ethdev/ethdev_driver.h
@@ -2013,6 +2013,9 @@ rte_eth_switch_domain_free(uint16_t domain_id);
 /* When enclosed in parentheses, the PF representor is not required. */
 #define RTE_ETH_DEVARG_REPRESENTOR_IGNORE_PF RTE_BIT32(0)
 
+/* Size of rte_eth_devargs::kernel_ifname, including the terminating NUL. */
+#define RTE_ETH_DEVARG_KERNEL_IFNAME_NAMESIZE 16
+
 /**
  * Generic Ethernet device arguments
  *
@@ -2033,6 +2036,8 @@ struct rte_eth_devargs {
 	uint16_t nb_representor_ports;
 	/** number of ports in representor port field */
 	enum rte_eth_representor_type type; /* type of representor */
+	/** network interface name of the port to enable, empty if none */
+	char kernel_ifname[RTE_ETH_DEVARG_KERNEL_IFNAME_NAMESIZE];
 };
 
 /**
@@ -2102,6 +2107,59 @@ int
 rte_eth_devargs_parse(const char *devargs, struct rte_eth_devargs *eth_devargs,
 		      unsigned int nb_da);
 
+/**
+ * PMD helper function to get the network interface name
+ * from the class layer of device arguments.
+ *
+ * Call it after rte_eth_devargs_parse(), which clears eth_devargs.
+ *
+ * @param devargs
+ *  device arguments
+ * @param eth_devargs
+ *  parsed ethdev specific arguments, in which kernel_ifname is set.
+ *
+ * @return
+ *   Negative errno value on error, 0 on success.
+ */
+__rte_internal
+int
+rte_eth_devargs_parse_kernel_ifname(const struct rte_devargs *devargs,
+				    struct rte_eth_devargs *eth_devargs);
+
+/**
+ * Find the device related to a network interface.
+ *
+ * @param kernel_ifname
+ *   Network interface name.
+ * @param da
+ *   Device arguments, in which the bus and the device name are set on success.
+ *
+ * @return
+ *   0 on success, -ENODEV if the network interface is not related
+ *   to a device of the driver.
+ */
+typedef int (*rte_eth_kernel_ifname_resolve_t)(const char *kernel_ifname,
+					       struct rte_devargs *da);
+
+/**
+ * Driver callback finding the device of a network interface,
+ * for device arguments "class=eth,kernel_ifname=<name>" without bus layer.
+ */
+struct rte_eth_kernel_ifname_resolver {
+	RTE_TAILQ_ENTRY(rte_eth_kernel_ifname_resolver) next;
+	rte_eth_kernel_ifname_resolve_t resolve;
+};
+
+/**
+ * Register a driver callback finding the device of a network interface.
+ *
+ * @param resolver
+ *   Callback structure, which must stay valid.
+ */
+__rte_internal
+void
+rte_eth_kernel_ifname_resolver_register(struct rte_eth_kernel_ifname_resolver *resolver);
+
 
 typedef int (*ethdev_init_t)(struct rte_eth_dev *ethdev, void *init_params);
 typedef int (*ethdev_bus_specific_init)(struct rte_eth_dev *ethdev,
diff --git a/lib/ethdev/rte_class_eth.c b/lib/ethdev/rte_class_eth.c
index a8d01e2595..d6f583fdcb 100644
--- a/lib/ethdev/rte_class_eth.c
+++ b/lib/ethdev/rte_class_eth.c
@@ -5,10 +5,14 @@
 #include <stdlib.h>
 #include <string.h>
 
+#include <eal_export.h>
 #include <rte_class.h>
+#include <rte_devargs.h>
 #include <rte_errno.h>
+#include <rte_if.h>
 #include <rte_kvargs.h>
 #include <rte_log.h>
+#include <rte_string_fns.h>
 
 #include "rte_ethdev.h"
 #include "ethdev_driver.h"
@@ -17,12 +21,14 @@
 enum eth_params {
 	RTE_ETH_PARAM_MAC,
 	RTE_ETH_PARAM_REPRESENTOR,
+	RTE_ETH_PARAM_KERNEL_IFNAME,
 	RTE_ETH_PARAM_MAX,
 };
 
 static const char * const eth_params_keys[] = {
 	[RTE_ETH_PARAM_MAC] = "mac",
 	[RTE_ETH_PARAM_REPRESENTOR] = "representor",
+	[RTE_ETH_PARAM_KERNEL_IFNAME] = "kernel_ifname",
 	[RTE_ETH_PARAM_MAX] = NULL,
 };
 
@@ -111,6 +117,22 @@ eth_representor_cmp(const char *key __rte_unused,
 	return -1; /* no match */
 }
 
+static int
+eth_kernel_ifname_cmp(const char *key __rte_unused,
+		const char *value, void *opaque)
+{
+	const struct rte_eth_dev_data *data = opaque;
+	struct rte_eth_dev_info dev_info;
+	unsigned int ifindex;
+
+	ifindex = rte_if_nametoindex(value);
+	if (ifindex == 0)
+		return -1;
+	if (rte_eth_dev_info_get(data->port_id, &dev_info) != 0)
+		return -1;
+	return dev_info.if_index == ifindex ? 0 : -1;
+}
+
 static int
 eth_dev_match(const struct rte_eth_dev *edev,
 	      const void *_arg)
@@ -136,6 +158,15 @@ eth_dev_match(const struct rte_eth_dev *edev,
 			eth_representor_cmp, (void *)(uintptr_t)edev);
 	if (ret != 0)
 		return -1;
+
+	ret = rte_kvargs_process(kvlist,
+			eth_params_keys[RTE_ETH_PARAM_KERNEL_IFNAME],
+			eth_kernel_ifname_cmp, edev->data);
+	if (ret != 0)
+		return -1;
+	/* kernel_ifname selects a port of any kind, including representors */
+	if (rte_kvargs_count(kvlist, eth_params_keys[RTE_ETH_PARAM_KERNEL_IFNAME]) != 0)
+		return 0;
 	/* search for representor key */
 	for (pair = 0; pair < kvlist->count; pair++) {
 		ret = strcmp(kvlist->pairs[pair].key,
@@ -178,8 +209,108 @@ eth_dev_iterate(const void *start,
 	return edev;
 }
 
+static TAILQ_HEAD(, rte_eth_kernel_ifname_resolver) eth_kernel_ifname_resolvers =
+	TAILQ_HEAD_INITIALIZER(eth_kernel_ifname_resolvers);
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_eth_kernel_ifname_resolver_register)
+void
+rte_eth_kernel_ifname_resolver_register(struct rte_eth_kernel_ifname_resolver *resolver)
+{
+	TAILQ_INSERT_TAIL(&eth_kernel_ifname_resolvers, resolver, next);
+}
+
+/* Return 1 and set kernel_ifname if present, 0 if absent, negative errno if invalid. */
+static int
+eth_kernel_ifname_get(const struct rte_kvargs *kvlist, const char **kernel_ifname)
+{
+	const char *key = eth_params_keys[RTE_ETH_PARAM_KERNEL_IFNAME];
+	unsigned int count;
+	const char *value;
+
+	count = rte_kvargs_count(kvlist, key);
+	if (count == 0)
+		return 0;
+	value = rte_kvargs_get(kvlist, key);
+	if (count > 1 || value == NULL || value[0] == '\0' ||
+	    strlen(value) >= RTE_ETH_DEVARG_KERNEL_IFNAME_NAMESIZE) {
+		RTE_ETHDEV_LOG_LINE(ERR, "Invalid %s argument", key);
+		return -EINVAL;
+	}
+	if (rte_kvargs_count(kvlist, eth_params_keys[RTE_ETH_PARAM_REPRESENTOR]) != 0) {
+		RTE_ETHDEV_LOG_LINE(ERR, "%s cannot be combined with representor", key);
+		return -EINVAL;
+	}
+	*kernel_ifname = value;
+	return 1;
+}
+
+/* Find the device of the network interface given in the class layer. */
+static int
+eth_devargs_parse(struct rte_devargs *da)
+{
+	struct rte_eth_kernel_ifname_resolver *resolver;
+	const char *kernel_ifname;
+	struct rte_kvargs *kvlist;
+	int ret;
+
+	kvlist = rte_kvargs_parse(da->cls_str, NULL);
+	if (kvlist == NULL)
+		return -EINVAL;
+	ret = eth_kernel_ifname_get(kvlist, &kernel_ifname);
+	if (ret <= 0)
+		goto out;
+	if (da->bus != NULL) {
+		RTE_ETHDEV_LOG_LINE(ERR, "kernel_ifname cannot be used with a bus layer");
+		ret = -EINVAL;
+		goto out;
+	}
+	TAILQ_FOREACH(resolver, &eth_kernel_ifname_resolvers, next)
+		if (resolver->resolve(kernel_ifname, da) == 0)
+			break;
+	if (resolver == NULL) {
+		RTE_ETHDEV_LOG_LINE(ERR, "No device found for network interface %s",
+				    kernel_ifname);
+		ret = -ENODEV;
+		goto out;
+	}
+	ret = 0;
+out:
+	rte_kvargs_free(kvlist);
+	return ret;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(rte_eth_devargs_parse_kernel_ifname)
+int
+rte_eth_devargs_parse_kernel_ifname(const struct rte_devargs *devargs,
+				    struct rte_eth_devargs *eth_devargs)
+{
+	const char *kernel_ifname;
+	struct rte_kvargs *kvlist;
+	int ret;
+
+	eth_devargs->kernel_ifname[0] = '\0';
+	if (devargs == NULL || devargs->cls_str == NULL)
+		return 0;
+	kvlist = rte_kvargs_parse(devargs->cls_str, NULL);
+	if (kvlist == NULL)
+		return -EINVAL;
+	ret = eth_kernel_ifname_get(kvlist, &kernel_ifname);
+	if (ret > 0 && eth_devargs->type != RTE_ETH_REPRESENTOR_NONE) {
+		RTE_ETHDEV_LOG_LINE(ERR, "kernel_ifname cannot be combined with representor");
+		ret = -EINVAL;
+	}
+	if (ret > 0) {
+		strlcpy(eth_devargs->kernel_ifname, kernel_ifname,
+			sizeof(eth_devargs->kernel_ifname));
+		ret = 0;
+	}
+	rte_kvargs_free(kvlist);
+	return ret;
+}
+
 static struct rte_class rte_class_eth = {
 	.dev_iterate = eth_dev_iterate,
+	.devargs_parse = eth_devargs_parse,
 };
 
 RTE_REGISTER_CLASS(eth, rte_class_eth);
-- 
2.43.0

