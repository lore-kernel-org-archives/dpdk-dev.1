Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D77606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=h6Z4q+Y8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8B1DC402E7;
	Fri, 11 Dec 2026 12:08:44 +0100 (CET)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010040.outbound.protection.outlook.com [52.101.56.40])
 by mails.dpdk.org (Postfix) with ESMTPS id 2BA15402A4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 12:08:43 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dcqryk9fCLF2pTOjzcs7zTS+lgXqU8gnmROqv91gGfdYoiCE/KAcvsymf0bW5wHOUnMhzPI5zf9Jcg7x/L+xWxwSCqK+Go+7c8iVqxmgz6oZuvZhBCuO3Wf/yRVlqP4pPWLzMM76DbkVjoEG8nnxo2xIE71P5ljIIi0+KWryTKWE0aAGR2FGbfSw2mbX5kyArBGtJJWu3bjUW1nv6ToQh2qtzbmGAOebNC0vnUTGV5OJOH8T1d1eO4e2SD1qariPQBvMUJaF7PzRigKfmcIrd2+mskA3IDxetq+3VLMKPVcCqOjd7wHiRGaNYnHmHc6OH9KBx7qFPOgneq51I6qvvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zTu91f3oedqT5EJt+SpfWLS5J2rt2lFQL+f0R8GWsqs=;
 b=cVUwMI5OYoGYLFF910OMWQI7DTcB3wvo0iUxvBuZj2NChUPK2oiWz1HsGnjb++uVFy8VjcsIy9dxwnVZP3OhxufBWayUfPYUd8vGgmzcjBt2r+1mPocxbtLZ/VDugircbJPvoCvxQmZ09ME+nYxRlHg2P56dCvp7IUm5brq05qSX6244uvQw1o3GIi29Odil02BZKn1Ny++q4JSb9WzfJ3VMGn0zD4fh96nanM1hj2GJLC7037/J7BSDEjryUq3WgZUrVCcish5WDHVqa+KD9sSL00k/fRr6exwANZcBOewXNN3PectSXI4YTfaM3FUiM1s3mpALEzLl3DgzW7S0og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zTu91f3oedqT5EJt+SpfWLS5J2rt2lFQL+f0R8GWsqs=;
 b=h6Z4q+Y8l+Xr6N+49PXDsOfkXPF+sUBaWt3c7dNjJIsig45x8um+CCSV6amqZcuplstTO7DJJ6HMTuq+SsLcT5H5CoYdPfDpqq8S1a4gxeHs0HAvTdHnq5ckC8g2zmVm/OId9jHc4tMuwTd0qYVK7d4yAY3MYszF0faPKQA9uWDqGuZxjjbz1F71Bn/3tgrfqDv3eZyFqd85tyPz0F+t03dOkhqPx7W9GPOzYDyxrfIi6HUKtsydbS1k/IHZ6PtsxmZJvt4j99BeaVCsoAU82hnbaaYSRZszRqS8nMXTiP4lfPv874GY6/wQv/jDCJ71FxIM/7nKY0dTg2rY0WXu3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 MW5PR03MB6957.namprd03.prod.outlook.com (2603:10b6:303:1a8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 11:08:32 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:08:32 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: chenbox@nvidia.com, nipun.gupta@amd.com, david.marchand@redhat.com,
 stephen@networkplumber.org, dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH v4] bus/pci: let drivers select the BARs to map
Date: Fri, 11 Dec 2026 16:37:23 +0530
Message-Id: <20261211110723.1563137-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202124353.873889-1-cheryl.bansal@altera.com>
References: <20261202124353.873889-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0051.apcprd02.prod.outlook.com
 (2603:1096:4:196::10) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|MW5PR03MB6957:EE_
X-MS-Office365-Filtering-Correlation-Id: 17c8581a-82be-4181-590c-08df577717d8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|55112099003|261021135927099003|10067099003|56012099006|261022075727099003|261026140227099003|261009223027099003|261102130727099003|261102123227099003|261009221227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: AVasIzoxs2b1RwseFumwnripX7zoYg3onu1yhqkDD1Uks0eW4bw1ZflGqMZX2x/E/yYotm7/7/s80810mHWHEpUUD3WsHWLGYA4HfrKlWtpuBLucfuhZOB7/Ps40NdPxh8LIJU6st+9M8QrMGDJs0Q6ivN/igRM0SMdqIA9rlPNXOQmUIxNROa+dIbModBZUfyoLA/cvGH9NNSMxwp70SUwdYxY8Ck/ywO0hCfZvfgxDPNQhHcnoQZ0I9Rcr5qMz2ZnZWUeUqjgtdNahMuyuvJB8SqjU2bdyhhZZap2u4mkFOhFE8IwSXB7s5TaZoEXva8wlObzFQpJMxlFp5WmcyDjQlAcMRc2pIOy/FvFIyxY7clMFTG8KlUXd6TVLuxVDM7Q+DBvfXSjY73tj+QLLQzBaxzsiCqZWH7QWlLKEiEWfxJB/rpG7xJGMyj+LuBC/aMvPNV7QkilukF4y67W9MmxgVZx4PqiKd1YYL0ZGiKc0Jf2W7J1VUcnDMUJxBi1XLuyQoyW4xbS8dUwVZNsg1JiU5cx3WjHdwjeKy2i+xpUpXlCLv5XezFrVJ7i5xKjYosXALoCRaqYf6jWI/Z3w1uwYYanHjVr9GSqABDgvx5l/h4PBrwjznmus9DobdNFZ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(55112099003)(261021135927099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261009223027099003)(261102130727099003)(261102123227099003)(261009221227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5OPxeRv4lV1BLuVJfTaDOJ0OfhuDVKJyWm7Y30/aS1gAIOlc8QUjbfy6aaqN?=
 =?us-ascii?Q?cE+moDD73ScoYGODU1GA0JysMupQGDCv+M3jxjv9KwDhSiFXK/siD7CekPCD?=
 =?us-ascii?Q?aCPwrh3iEZC6uvY754sBPRWNnK4JfZfKJZAwWC8/at1lustVoFnQZadlRwyU?=
 =?us-ascii?Q?46xDEZ4zgetye9T2tufBriM0vnDZdvZOq+Pnl83Fq87BsbYoYS6wrSCjk75m?=
 =?us-ascii?Q?IoUjMB/5yRJYQLC1wCKtiW4ZDuHkJuOraJLVdCK5r5+vicmuj/yQtrjdqmFu?=
 =?us-ascii?Q?FoITDyYYiUQAIzO6c7m/lmwhpixa3hVGfQw/UJkydVXeoqjSdwSMcP3lyaLq?=
 =?us-ascii?Q?ZKc62CIJfV0hnK1EPP07gUpYDBwil0rdIBk6N+m0gaKObdk7+c8fo2vzu6Wx?=
 =?us-ascii?Q?CDw3X+6mYD/3h7+bjhDyH7bjcEHnU43HV+guyLvZYgLwtq+uDXu8bBRNm7CX?=
 =?us-ascii?Q?Ej0wWul1ewMDp0uwUcW/r0uuaEQ0Qde6pFQZ7ZZtX2URly2kJwfUUCP8vLX4?=
 =?us-ascii?Q?2q0piSOKd5o1zN+AMlyp3QlTRjuPgNPH0HX0UvL2BU6V0ETecnQdwBS7rQ8t?=
 =?us-ascii?Q?wNwu/OBY/5na2MRow478zzwA8TYf0wlLfxtDKtlUWLybTckyHHgUgGRY0e4C?=
 =?us-ascii?Q?FzEfTKfCi6qggTJzACz8XHxcRol+pDFHwDu5Jsh5ACB1fWviAlm8FZS8A9w0?=
 =?us-ascii?Q?IqliNInFqkRHe2t7XjK5RVtCoPd/iCH09dBFKgcE0hCwrkVMNofBWbDu0y9j?=
 =?us-ascii?Q?yPPiLrwnIIN1Q7Ktd4tqn80OE3Ma/ib1jNMLki5E9Q7qYpHFjW4TGkvsAO9+?=
 =?us-ascii?Q?U33HQsQJ12mqlZAqSCGMin1Ksi8PC1beg24NxEWJcpkQtPX0MKc8DcWVzemv?=
 =?us-ascii?Q?bkdFrl8LKpbpu0/tw12bHQ3KIrcNfhOfSJxT5Nihn3LdcicBRMp4U8QUmGrj?=
 =?us-ascii?Q?U80REsI/oGbs4T+YDlaiP0wISWgLH/QCBrqx6+iUoY/K3ppIqUPldq035tag?=
 =?us-ascii?Q?pjrtJVuPJVGlDEzUySgFIPPJ4KFTGjB8IPaZkOf7ovbSGuLaInQESeueBkyc?=
 =?us-ascii?Q?9NCL39K3/AXQv3efCqMouWflKCib9461sWLnolsB+yaIHTx+XIhqv/BhuHaH?=
 =?us-ascii?Q?NKQNAacQxbOg53mw7WE7fHNs0jPIv7BiBBZtDD8tUyPDmmhVO3wZxzdrdt4y?=
 =?us-ascii?Q?rbsUzmdPBb/h5jGoORGwF+h8QZ002DLdwC6Q+lkEp5nLv+oSu7aoNcN+AK3I?=
 =?us-ascii?Q?KtHe5k1YEmG95TPp7U+foHVJcBiG3EneFn+OE3TPvHM+K+qBp8LqI8DHBHwl?=
 =?us-ascii?Q?OBHlJWB/CTAxoxpJmKtlUSTmqfwmiuZd+tR3geSyT8N/YmJ65aVqdgW/d+LJ?=
 =?us-ascii?Q?LLRWp8b/GdTnITWly6lJRnIaQHeITsyemcAWAMhH/VnOTenVFmAZolznZa4g?=
 =?us-ascii?Q?Anz7n+h1oOfZ6zG0zp1ldEGjGPUgbpTeLamHZwKfaa/KYleddEPgJhW93Ts2?=
 =?us-ascii?Q?KAyiEfN9rXpGVhW2Tvom/fexti2prObeDDXkSZ/dojygFuyHR8EtP948vZwo?=
 =?us-ascii?Q?XNjZNZQ38xV90w5C8RFo1qAw+70Qphbf+2QcbTPK3dniZAvyXQek4YmRNwyX?=
 =?us-ascii?Q?h0RA8yxR6veJeX4nKJFArKYXY9bNwj99mM0EiXkd71UGEjsc6dKsJ9uaBbFA?=
 =?us-ascii?Q?uD1zyWmhayAbz8fa77GhId7u4fpb+EoCLboQRXrKJ+UbXilmOPfdeIXaOeJZ?=
 =?us-ascii?Q?adE1a+sF0w=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17c8581a-82be-4181-590c-08df577717d8
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:08:32.4524 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u2wLabiAvfhPTlDYSW6tAr8kvlmU3nW5FBZ/NmpjPK3Ek72eOIc62QhSWPHkrB6+rFkX+Exu2AwtQ+2nxkGbFfoaq/TjmSHzVTAytegJamI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR03MB6957
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Different devices need different BARs mapped. An MCDMA device
uses BAR0 for config and, on some devices, BAR2 for PIO. The bus
maps every valid BAR, so the driver cannot select that set. Each
unused BAR still gets an mmap, which reserves virtual address space
in the process for a region the driver never reads or writes.

Add an optional get_bar_mask() callback to struct rte_pci_driver.
For a driver that sets RTE_PCI_DRV_NEED_MAPPING, the bus calls it
once in the primary process and passes the mask to the map operation
of the kernel driver. Bit N selects BAR N. A driver without the
callback gets every BAR, as before. A mask that is zero or has a bit
above BAR5 fails the probe with -EINVAL. Windows does not call the
callback, because netuio maps the BARs during the bus scan.

UIO and VFIO map slots stay indexed by BAR number, so a secondary
process maps the same BARs as the primary even when some are skipped.

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---

The Altera MCDMA driver is the submitted RFC below. It maps every BAR
today and will provide get_bar_mask() once this patch is accepted:
https://patches.dpdk.org/project/dpdk/list/?series=39993

Depends-on: patch-173824 ("bus/pci: factor kernel-driver dispatch into ops table")

v4:
* Rebase on David Marchand's ops table patch.
* Replace rte_pci_map_device_bars() with a get_bar_mask() callback in
  the PCI driver definition. The bus calls it once, in the primary
  process, and passes the mask to the map operation. The mask is no
  longer stored in the device.
* Use PCI_BAR_MASK_ALL instead of a zero mask, drop pci_get_bar_mask().
* UIO remap only checks that the BAR has an address.
* Do not call get_bar_mask() on Windows, where the mask is not used.
  The mask check runs only for map operations that use it.
* Move the MCDMA paragraph below this line.

v3:
* Document the return value: 0, -EINVAL for a mask above BAR5,
  negative on mapping failure, and positive if no supported kernel
  driver is found.
* On Windows the mask is recorded only. Netuio maps the BARs at probe.
* Drop the unused errno.h and rte_kvargs.h includes.

v2:
* Drop the PCI bus devarg. A driver calls rte_pci_map_device_bars()
  from probe() and does not set RTE_PCI_DRV_NEED_MAPPING.
  A failed map is the driver's probe error.
* Rebased on v26.11. For 27.03.

 drivers/bus/pci/bus_pci_driver.h | 17 +++++++++
 drivers/bus/pci/linux/pci_vfio.c | 13 +++++--
 drivers/bus/pci/pci_common.c     | 48 ++++++++++++++++++++++----
 drivers/bus/pci/pci_common_uio.c | 59 ++++++++++++++++----------------
 drivers/bus/pci/private.h        |  9 +++--
 drivers/bus/pci/windows/pci.c    |  3 +-
 6 files changed, 108 insertions(+), 41 deletions(-)

diff --git a/drivers/bus/pci/bus_pci_driver.h b/drivers/bus/pci/bus_pci_driver.h
index c04ebddf59..c5265386b1 100644
--- a/drivers/bus/pci/bus_pci_driver.h
+++ b/drivers/bus/pci/bus_pci_driver.h
@@ -113,6 +113,22 @@ typedef int (pci_dma_map_t)(struct rte_pci_device *dev, void *addr,
 typedef int (pci_dma_unmap_t)(struct rte_pci_device *dev, void *addr,
 			      uint64_t iova, size_t len);
 
+/**
+ * Select the BARs the bus maps for a device.
+ *
+ * Called once, in the primary process, before the bus maps a device whose
+ * driver sets RTE_PCI_DRV_NEED_MAPPING. A secondary process maps the BARs
+ * the primary mapped. Not called on Windows, where netuio maps the BARs
+ * during the bus scan and the mask is not used.
+ *
+ * @param dev
+ *   Pointer to the PCI device.
+ * @return
+ *   Bitmask of BARs to map, bit N selects BAR N (0-5). A zero mask, or a
+ *   bit above BAR5, makes the probe fail with -EINVAL.
+ */
+typedef uint8_t (pci_bar_mask_t)(const struct rte_pci_device *dev);
+
 /**
  * A structure describing a PCI driver.
  */
@@ -124,6 +140,7 @@ struct rte_pci_driver {
 	pci_dma_unmap_t *dma_unmap;	   /**< device dma unmap function. */
 	const struct rte_pci_id *id_table; /**< ID table, NULL terminated. */
 	uint32_t drv_flags;                /**< Flags RTE_PCI_DRV_*. */
+	pci_bar_mask_t *get_bar_mask;      /**< Optional, BARs to map. NULL maps all. */
 };
 
 /** Device needs PCI BAR mapping (done with either IGB_UIO or VFIO) */
diff --git a/drivers/bus/pci/linux/pci_vfio.c b/drivers/bus/pci/linux/pci_vfio.c
index bc3b5cd031..1815b297c7 100644
--- a/drivers/bus/pci/linux/pci_vfio.c
+++ b/drivers/bus/pci/linux/pci_vfio.c
@@ -726,7 +726,7 @@ pci_vfio_fill_regions(struct rte_pci_device *dev, int vfio_dev_fd,
 }
 
 static int
-pci_vfio_map_resource_primary(struct rte_pci_device *dev)
+pci_vfio_map_resource_primary(struct rte_pci_device *dev, uint8_t bar_mask)
 {
 	struct rte_pci_device_internal *pdev = RTE_PCI_DEVICE_INTERNAL(dev);
 	struct vfio_device_info device_info = { .argsz = sizeof(device_info) };
@@ -824,6 +824,12 @@ pci_vfio_map_resource_primary(struct rte_pci_device *dev)
 		pdev->region[i].size = reg->size;
 		pdev->region[i].offset = reg->offset;
 
+		/* skip BARs the driver did not select */
+		if ((bar_mask & (1U << i)) == 0) {
+			free(reg);
+			continue;
+		}
+
 		/* chk for io port region */
 		ret = pci_vfio_is_ioport_bar(dev, vfio_dev_fd, i);
 		if (ret < 0) {
@@ -1016,14 +1022,14 @@ pci_vfio_map_resource_secondary(struct rte_pci_device *dev)
  * primary and secondary processes follow almost exactly the same path
  */
 static int
-pci_vfio_map_resource(struct rte_pci_device *dev)
+pci_vfio_map_resource(struct rte_pci_device *dev, uint8_t bar_mask)
 {
 	/* try mapping the NIC resources using VFIO if it exists */
 	if (!pci_vfio_is_enabled())
 		return -1;
 
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
-		return pci_vfio_map_resource_primary(dev);
+		return pci_vfio_map_resource_primary(dev, bar_mask);
 	else
 		return pci_vfio_map_resource_secondary(dev);
 }
@@ -1175,6 +1181,7 @@ pci_vfio_unmap_resource(struct rte_pci_device *dev)
 
 const struct pci_driver_ops pci_vfio_ops = {
 	.map = pci_vfio_map_resource,
+	.uses_bar_mask = true,
 	.unmap = pci_vfio_unmap_resource,
 };
 
diff --git a/drivers/bus/pci/pci_common.c b/drivers/bus/pci/pci_common.c
index d561c1a0eb..c8e2665a2c 100644
--- a/drivers/bus/pci/pci_common.c
+++ b/drivers/bus/pci/pci_common.c
@@ -141,10 +141,9 @@ pci_unmap_resource(void *requested_addr, size_t size)
 		PCI_LOG(DEBUG, "  PCI memory unmapped at %p", requested_addr);
 }
 
-/* Map pci device */
-RTE_EXPORT_SYMBOL(rte_pci_map_device)
-int
-rte_pci_map_device(struct rte_pci_device *dev)
+/* Map the BARs of a pci device selected by bar_mask */
+static int
+pci_map_device(struct rte_pci_device *dev, uint8_t bar_mask)
 {
 	const struct pci_driver_ops *ops = pci_driver_ops_get(dev);
 
@@ -156,7 +155,40 @@ rte_pci_map_device(struct rte_pci_device *dev)
 	if (ops->map == NULL)
 		return 0;
 
-	return ops->map(dev);
+	return ops->map(dev, bar_mask);
+}
+
+/*
+ * Get the BARs a driver selects for a pci device. The driver is asked only
+ * when the kernel driver's ops use the mask (uses_bar_mask), and only in the
+ * primary process. A secondary process maps what the primary mapped.
+ */
+static int
+pci_select_bars(struct rte_pci_device *dev, const struct rte_pci_driver *drv,
+		uint8_t *bar_mask)
+{
+	const struct pci_driver_ops *ops = pci_driver_ops_get(dev);
+
+	*bar_mask = PCI_BAR_MASK_ALL;
+	if (ops == NULL || !ops->uses_bar_mask || drv->get_bar_mask == NULL ||
+			rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return 0;
+
+	*bar_mask = drv->get_bar_mask(dev);
+	if (*bar_mask == 0 || *bar_mask > PCI_BAR_MASK_ALL) {
+		PCI_LOG(ERR, "Invalid BAR mask 0x%x for %s",
+			(unsigned int)*bar_mask, dev->device.name);
+		return -EINVAL;
+	}
+	return 0;
+}
+
+/* Map pci device */
+RTE_EXPORT_SYMBOL(rte_pci_map_device)
+int
+rte_pci_map_device(struct rte_pci_device *dev)
+{
+	return pci_map_device(dev, PCI_BAR_MASK_ALL);
 }
 
 /* Unmap pci device */
@@ -272,7 +304,11 @@ pci_probe_device(struct rte_driver *drv, struct rte_device *dev)
 		}
 
 		if (pci_drv->drv_flags & RTE_PCI_DRV_NEED_MAPPING) {
-			ret = rte_pci_map_device(pci_dev);
+			uint8_t bar_mask;
+
+			ret = pci_select_bars(pci_dev, pci_drv, &bar_mask);
+			if (ret == 0)
+				ret = pci_map_device(pci_dev, bar_mask);
 			if (ret != 0) {
 				rte_intr_instance_free(pci_dev->vfio_req_intr_handle);
 				pci_dev->vfio_req_intr_handle = NULL;
diff --git a/drivers/bus/pci/pci_common_uio.c b/drivers/bus/pci/pci_common_uio.c
index 20625783b8..8b1e853404 100644
--- a/drivers/bus/pci/pci_common_uio.c
+++ b/drivers/bus/pci/pci_common_uio.c
@@ -27,7 +27,7 @@ EAL_REGISTER_TAILQ(rte_uio_tailq)
 static int
 pci_uio_map_secondary(struct rte_pci_device *dev)
 {
-	int fd, i = 0, j, res_idx;
+	int fd, j, res_idx;
 	struct mapped_pci_resource *uio_res;
 	struct mapped_pci_res_list *uio_res_list =
 			RTE_TAILQ_CAST(rte_uio_tailq.head, mapped_pci_res_list);
@@ -38,51 +38,47 @@ pci_uio_map_secondary(struct rte_pci_device *dev)
 		if (rte_pci_addr_cmp(&uio_res->pci_addr, &dev->addr))
 			continue;
 
-		/* Map all BARs */
+		/* Map the BARs the primary process mapped */
 		for (res_idx = 0; res_idx != PCI_MAX_RESOURCE; res_idx++) {
-			/* skip empty BAR */
-			if (dev->mem_resource[res_idx].phys_addr == 0)
-				continue;
+			struct pci_map *map = &uio_res->maps[res_idx];
 
-			if (i >= uio_res->nb_maps)
-				return -1;
+			/* skip BAR not mapped by the primary process */
+			if (map->addr == NULL)
+				continue;
 
 			/*
 			 * open devname, to mmap it
 			 */
-			fd = open(uio_res->maps[i].path, O_RDWR);
+			fd = open(map->path, O_RDWR);
 			if (fd < 0) {
 				PCI_LOG(ERR, "Cannot open %s: %s",
-					uio_res->maps[i].path, strerror(errno));
+					map->path, strerror(errno));
 				return -1;
 			}
 
-			void *mapaddr = pci_map_resource(uio_res->maps[i].addr,
-					fd, (off_t)uio_res->maps[i].offset,
-					(size_t)uio_res->maps[i].size,
+			void *mapaddr = pci_map_resource(map->addr,
+					fd, (off_t)map->offset,
+					(size_t)map->size,
 					RTE_MAP_FORCE_ADDRESS_NOREPLACE);
 
 			/* fd is not needed in secondary process, close it */
 			close(fd);
-			if (mapaddr != uio_res->maps[i].addr) {
+			if (mapaddr != map->addr) {
 				PCI_LOG(ERR, "Cannot mmap device resource file %s to address: %p",
-					uio_res->maps[i].path,
-					uio_res->maps[i].addr);
+					map->path, map->addr);
 				if (mapaddr != NULL) {
 					/* unmap addrs correctly mapped */
-					for (j = 0; j < i; j++)
+					for (j = 0; j < res_idx; j++)
 						pci_unmap_resource(
 							uio_res->maps[j].addr,
 							(size_t)uio_res->maps[j].size);
 					/* unmap addr wrongly mapped */
 					pci_unmap_resource(mapaddr,
-						(size_t)uio_res->maps[i].size);
+						(size_t)map->size);
 				}
 				return -1;
 			}
 			dev->mem_resource[res_idx].addr = mapaddr;
-
-			i++;
 		}
 		return 0;
 	}
@@ -93,9 +89,9 @@ pci_uio_map_secondary(struct rte_pci_device *dev)
 
 /* map the PCI resource of a PCI device in virtual memory */
 static int
-pci_uio_map_resource(struct rte_pci_device *dev)
+pci_uio_map_resource(struct rte_pci_device *dev, uint8_t bar_mask)
 {
-	int i, map_idx = 0, ret;
+	int i, ret;
 	uint64_t phaddr;
 	struct mapped_pci_resource *uio_res = NULL;
 	struct mapped_pci_res_list *uio_res_list =
@@ -110,28 +106,32 @@ pci_uio_map_resource(struct rte_pci_device *dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return pci_uio_map_secondary(dev);
 
-	/* Map all BARs */
+	/* Map the selected BARs, maps[] is indexed by BAR number */
 	for (i = 0; i != PCI_MAX_RESOURCE; i++) {
+		/* skip BARs the driver did not select */
+		if ((bar_mask & (1U << i)) == 0)
+			continue;
+
 		/* skip empty BAR */
 		phaddr = dev->mem_resource[i].phys_addr;
 		if (phaddr == 0)
 			continue;
 
 		ret = pci_uio_map_resource_by_index(dev, i,
-				uio_res, map_idx);
+				uio_res, i);
 		if (ret)
 			goto error;
-
-		map_idx++;
 	}
 
-	uio_res->nb_maps = map_idx;
+	uio_res->nb_maps = PCI_MAX_RESOURCE;
 
 	TAILQ_INSERT_TAIL(uio_res_list, uio_res, next);
 
 	return 0;
 error:
-	for (i = 0; i < map_idx; i++) {
+	for (i = 0; i < PCI_MAX_RESOURCE; i++) {
+		if (uio_res->maps[i].addr == NULL)
+			continue;
 		pci_unmap_resource(uio_res->maps[i].addr,
 				(size_t)uio_res->maps[i].size);
 		rte_free(uio_res->maps[i].path);
@@ -168,8 +168,8 @@ pci_uio_remap_resource(struct rte_pci_device *dev)
 
 	/* Remap all BARs */
 	for (i = 0; i != PCI_MAX_RESOURCE; i++) {
-		/* skip empty BAR */
-		if (dev->mem_resource[i].phys_addr == 0)
+		/* skip BAR that was not mapped */
+		if (dev->mem_resource[i].addr == NULL)
 			continue;
 		map_address = mmap(dev->mem_resource[i].addr,
 				(size_t)dev->mem_resource[i].len,
@@ -240,5 +240,6 @@ pci_uio_unmap_resource(struct rte_pci_device *dev)
 
 const struct pci_driver_ops pci_uio_ops = {
 	.map = pci_uio_map_resource,
+	.uses_bar_mask = true,
 	.unmap = pci_uio_unmap_resource,
 };
diff --git a/drivers/bus/pci/private.h b/drivers/bus/pci/private.h
index 5bd9040bc8..532562a72d 100644
--- a/drivers/bus/pci/private.h
+++ b/drivers/bus/pci/private.h
@@ -103,13 +103,18 @@ struct mapped_pci_resource {
 /** mapped pci device list */
 TAILQ_HEAD(mapped_pci_res_list, mapped_pci_resource);
 
+/** Mask selecting every BAR. */
+#define PCI_BAR_MASK_ALL ((1U << PCI_MAX_RESOURCE) - 1)
+
 /**
  * Operations to access a PCI device through the kernel driver it is bound to (VFIO, UIO, netuio).
  * A NULL member means the operation is a no-op for this mechanism.
  */
 struct pci_driver_ops {
-	/** Map the device resources in virtual memory. */
-	int (*map)(struct rte_pci_device *dev);
+	/** Map the BARs selected by bar_mask (bit N is BAR N) in virtual memory. */
+	int (*map)(struct rte_pci_device *dev, uint8_t bar_mask);
+	/** Whether map() uses bar_mask. If not, the driver's get_bar_mask() is not called. */
+	bool uses_bar_mask;
 	/** Unmap the device resources. */
 	void (*unmap)(struct rte_pci_device *dev);
 };
diff --git a/drivers/bus/pci/windows/pci.c b/drivers/bus/pci/windows/pci.c
index c54bde758c..9fdb222034 100644
--- a/drivers/bus/pci/windows/pci.c
+++ b/drivers/bus/pci/windows/pci.c
@@ -38,7 +38,8 @@ DEFINE_DEVPROPKEY(DEVPKEY_Device_Numa_Node, 0x540b947e, 0x8b40, 0x45bc,
  */
 
 static int
-pci_unsupported_map(struct rte_pci_device *dev __rte_unused)
+pci_unsupported_map(struct rte_pci_device *dev __rte_unused,
+		uint8_t bar_mask __rte_unused)
 {
 	/* Only devices bound to netuio can be mapped. */
 	return -1;
-- 
2.43.0

