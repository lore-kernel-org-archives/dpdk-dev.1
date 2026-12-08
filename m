Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2454D606CF8B
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSltQ/th
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EEAC44028D;
	Tue,  8 Dec 2026 17:02:41 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by mails.dpdk.org (Postfix) with ESMTPS id 2F14C4028B;
 Tue,  8 Dec 2026 17:02:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796745760; x=1828281760;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=ihXwHtvwFHBP5UVZohZUNwmD4wL7+Ze0LRv1yAhXlsM=;
 b=BSltQ/thJC6hYMo84guTuiuCW0iZ44lKOFIEFpp6ut++APJ3U5M7MLvR
 lNIzRTYt6SlkHoeVLbXbWOMg29mwDGodNOLAKIKEAbh7/P27knJL6MJaB
 rX8g9cSeqkkt8tyYAEAutmICpy6UFuIZBZNFwCYNjaa92b3gF2yMwpvbs
 QNP/ecdrqjTgYQBLTnZLFDtnc3d1XIB6syHF+2qBlx2V1sqV3beunqyAH
 YfbCMaDpPd077aDuiawsJYtOwV3Wlaf5+4Z/SQB7N4bpugqtyIeSURohe
 8DD5GfKCrOQp/vagisB8q4ETIXJg0MYOI0xFWvxD2/JLJX9x1U8BVtl0P A==;
X-CSE-ConnectionGUID: 66kHqgSDRW61v8EXjEhoeA==
X-CSE-MsgGUID: +seNnkKyQnW+hRAmz/1iYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5559769"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5559769"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:02:35 -0800
X-CSE-ConnectionGUID: wOMzqE1+QJWBkIo9fSgZiw==
X-CSE-MsgGUID: x+J9i92pRFmPhZIvEqVDxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14813117"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:02:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:02:34 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:02:34 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.34) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:02:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UGDfUSAPm/QlPDLpwa6jaQmXcOyXN73a+767cu1HMQ4+e+/jj1cOeqAjlDWATr84+OSy/csqjVPQQmF9W7uy1AzInoXxu0msU23Wk8olIaw3dskue6etnMPNz+SiI3DX7c+WxTd76swf2DrL1K4kNREoxrsy4c3hQlkPX27KXmCgWcjyOwFEvQZFdVtepgnKKmKKwV1pucClOpBvuBBTnk2Gpxj34wmuZjgCrx4IRuj1RVtd7jPjdUv0OOYcztSYYOBePejVSkW3K8xCp9gWbO61HuiP9qFxRmc/XW4kzJe8Ad7yMGX8GzN2h1HWvCv0IXXV0KGJHJ2d7u92juPS5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ihXwHtvwFHBP5UVZohZUNwmD4wL7+Ze0LRv1yAhXlsM=;
 b=AhJTUM8qi8V32fGcJ16v2eYlOqi7RzE/oQTtUhTe58cu8EJAWyXIbp7ZaDpcyg3vOCE++jE5hhBi0tTEkdtV2nEn4XQ6VlScCUbDLBxaBNQniW1TfJEmT6O6CstEEUfQanLrzBTW3l68NRdUqkjmRoBhe690w9akILpMZkiBPvuvx6jkllUWk8obJFRq8BEe9INS+6IWSI255LJl2qDBB8VwdahS9wdeO5Qj8v9ONqbFInSBt3AbGBQr6lBul7x1ZswP6y4MoiOSM8ZpiMN0bhZ3jGQ8JxQc1I8LJdNDxocHlyetD6LZzKhhASLV+LHwOXBN9JkuA21mYFLdOsrgfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DM4PR11MB6213.namprd11.prod.outlook.com (2603:10b6:8:ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:02:24 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:02:23 +0000
Date: Tue, 8 Dec 2026 16:02:18 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH v2 9/9] net/ixgbe: fix VF interrupt callback leak on close
Message-ID: <axgqChiaGiBPbZxT@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796122038.git.anurag.mandal@intel.com>
 <c32d332d4b12182d0596c52ea7bba7987e4447b2.1796122038.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c32d332d4b12182d0596c52ea7bba7987e4447b2.1796122038.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU2PR04CA0153.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::8) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DM4PR11MB6213:EE_
X-MS-Office365-Filtering-Correlation-Id: c946784b-70c9-42ca-7a82-08df5544a59f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021123027099003|261022113327099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: jJ9+QUUuH3JnE5ishXobplzAtAmMfUT+GOADtV70UPzEfSIYzRd91j6JjSDVdL3qWKd1/tQQvI6nc3kRh4UPv1l8007So0EcY8BLtn0oUwylYjQDKxQJYGEd0GeYIjxFhqGvrc8khcyx3pv5QLt7HLIAmW2Wreab1J1GlrAhjMCmkYkdEVwrdYBgruECOn1MNvnpcB6kvchIB1BDW8D3Pelb3GWWVAjn1ILlYIGowuO3KzWjhsjEFf+XbJx+PRhNyzwOKWDYUxiRzmbJjwQ8i9aoGu0gMMiRU57wQi9sIROyCYk/2m/Tkw6gpk+YJjnCgPEey+XKxpxCv25FUgPQ4dGQRtdEO1Hky/VbTIuqaZofxkSxqaGEUGHo/hvpDHGPPGj7iyfbw0cfMLekJbc6HZ1BSZk5w/O/N3a+DO7ocJhIiVdiXmb4c2TNk4U9ZEIiVo5wi6H4gMmaS5Mpz1tIGoIXlS50SqVAvj6JspIQ7CWlZrZe09Zh++5BB7woiTrUL78UZpo021TT/0svQVlzyc6qRWbnmkhikoLgWCCiVcFaHGvdNpChB0G4PdZyMGmxPN0uVvZv8lKGF6QVKDw9C4G7AinwOzl5X3sQuCDiwfx8cuaYZoy2o8EhuEdbC1V2qL4q6GWCEuhLS+vscI1oD9fXlekoelXfkIl/3nb+sxo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261022113327099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6OjCR9oVk9ku1eFIAWUDgrMdUmixCt3/y1aO/3Nr/1GhG7t2FfrByrk5lrx/?=
 =?us-ascii?Q?jtwjiwLRnYpCJlr+i5lB4c4mEWuhfUspmAfaiMM6B2nr46gbhuD8tP50/1e0?=
 =?us-ascii?Q?29qPzI2jTbZEtPQU/qTUB0WfuUiQWM4qog59QPPPI8s9W7mbZTc4v3v+966R?=
 =?us-ascii?Q?qU6bsr6WJ+QTmL2KTyaZca7XDBT1XEQNNzAkHJ+FXyrvPcJBKG+5VmWDd30O?=
 =?us-ascii?Q?WxYlXVlkLxZ+PZf+yloIWr/PA4fXqEjh5A4pu2B2PdykTXMwZt2ZZS41HF1+?=
 =?us-ascii?Q?nKC02iaks12HpzgSV8QlaH542aZwPKb8o0x0dZzj7NbpCWhfxFIvAbKtOcJ4?=
 =?us-ascii?Q?6ufhJnnqyBdSHrdBl54WC9kg8IdBDOmUnmoEfV7dwPi9sGd+RA79h5EKDjq9?=
 =?us-ascii?Q?sSQ9gUjOHyJkDXoo6z68hcAchHb5uAaCmzra9ENjY28I4EtDffNOqtZX6O5i?=
 =?us-ascii?Q?1atmJnHRsNtOsce2oEHSVI0lcqOTaB2S2G9pm7epyCEfzgxR38eRW6s2eS4i?=
 =?us-ascii?Q?UCt61vq+Tto3ovQZv3a4hZx8G7lkerlOBR/qo3xh/cxwUTGeTLoVaMikFm97?=
 =?us-ascii?Q?6gMTJ9CxewI1g2Z+59LTHJ757uc82+veCdk0v8zClyyASXL1fGFYa8cKM29W?=
 =?us-ascii?Q?E6+eq9lEn6VJS5nHiaoOUDqHA7/yYzK5wdAIPApWUKmDbM2Pbjg3zlniQlSt?=
 =?us-ascii?Q?/YwDRzLIuI0fqve4c8HKPvAysj9aCinxjaPlS/9rayWVtohmL3dMn8hAVy3c?=
 =?us-ascii?Q?tfFETuJ9azUaurLG6A7NpF8vAdow+/nD5SCgMCEh3Lf78Duj3H4Xt2I1rqD1?=
 =?us-ascii?Q?MNVorDbdE1TrjheXs2nzOq/wMRaHBCuvtzAvl6yO2+1oo4+TzK2eVQ5U3U7p?=
 =?us-ascii?Q?kc7FyLgye1cdYOmIjL2zF0+n3FyFtHO/MGBbVRdbOGeeBW1C48zdaXWxWXF9?=
 =?us-ascii?Q?3fxA+DZ8e58Q1/MyIMvH9FGHAlxezInBrZoL7cXCLN7Xj5NlLpIgpxW0QuOT?=
 =?us-ascii?Q?fXid1qRjtNf1e8AXX43HKgY22ezjShen1zfZYwkJ6853PyZoBXJyHJjzgmif?=
 =?us-ascii?Q?31WIgFEHn8u7LUihvmzikBnoehbhzrIo3hCnHPuFV2c8ympj0VeMSEgsnmxB?=
 =?us-ascii?Q?oTebXnDRoUWokIOy3G35YBUTGo2rv/8C5PrhhMBlkEg5Y1QpzwyLVj0XNhOv?=
 =?us-ascii?Q?KTaULGEkdTCzih9pejqDCdaZgRN8K9DixrdzJKSvp21PsFzJrIfu6LFKf6nB?=
 =?us-ascii?Q?HXlxxgu8h7ioHHdEEmAoq1xQWaW6jaGMywm6aSjzpAtLCt7rmXx4M/i5RLdt?=
 =?us-ascii?Q?Rf7H7rnj0d5DxN0ueyeRwaQpCnfHvqarKNPNncKBrOdWXB3NXv3AGfJlgxJ/?=
 =?us-ascii?Q?5SBC2R8BlogmSZBAx36ddtFI07cL/yQ+qt4jIWq1JSKNJMWAiKEW73VUveFj?=
 =?us-ascii?Q?Stjo0+wOthO3bNs+PcGP4nhINpyvgk3qwRqtFFFEcJrzDoUYw3/67Ujuchpo?=
 =?us-ascii?Q?X99s1bP3u4527KQSs4mxgcltEob+UDJtnv7I41NBTI5kY6yxDs9GgIPmVLcE?=
 =?us-ascii?Q?2CMOLAGHm6eoN7y5SlFdCJzemXWWuQz6ZsY+E5ZQDBc6GEspLj9r1HP8AUAo?=
 =?us-ascii?Q?QjHwX8Q/AHhd5f5PZPscr/ZmHV3LDUa+miulssAPaztk5KT4j8sRctR2GtE6?=
 =?us-ascii?Q?kMKiixlZQT5oiwTjcLrEsIVpTdooMdtEGAixxTDwtpF95XNlcDpPtLfZyxJP?=
 =?us-ascii?Q?Droo4RrwRg=3D=3D?=
X-Exchange-RoutingPolicyChecked: mcqG+hyKlsUTYV/cs+wNXGS+s2z3Rvd23LB2BtaPWq1SIEhk9RXH8nIw7Syo7VH7eGt3BHzwfHq5yI9/oCAsb48c7nYhhYW8psjRY2YUmZa5zlpXzG2AOiovWK0hiJCo8W0CG/db4QoPJPTfNZg+z/XtRf7jsZdwtGIxcixdDGCdmNlKYNNcHGixM0EGwaj2V49AsDrM1mQUaHFw8FvXSYr57EWlZs4WttofV2Im9D0ucDwQ8gbmIr/leJVEYId15L/nzDa9xZffDQ5wUli/UUq4Y2GC6Q4Tfqb9KUg4llOzYjLYrWbF62gYmdMjgDxU/3aP0gddmXqVdkkbMBHIRw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c946784b-70c9-42ca-7a82-08df5544a59f
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:02:23.6969 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i7Fo95IDw67RoGQSM1Nh9avyaqj1M/lEAEkipbtQlKFnkzfPEQphMp0NGIMl69sp6rGp9/xXpm+yDxTiwl7WHLh2cBf1XYPsEYyXOyGx+H4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6213
X-OriginatorOrg: intel.com
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:55:20AM +0000, Anurag Mandal wrote:
> ixgbevf_dev_close() unregisters its interrupt callback
> only once.
> If the callback is running at that time,
> rte_intr_callback_unregister() returns -EAGAIN and the
> callback stays registered: its allocation is leaked,
> it keeps a pointer to the closed device, and a reset
> registers a second one.
> The PF close already retries in that case.
> 
> Wait for the running callback to complete before
> unregistering.
> When close is called from the callback itself,
> e.g. by an application resetting or closing the
> port on RTE_ETH_EVENT_INTR_RESET, waiting would
> never end, so defer the removal until the
> callback returns instead.
> 
> Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
> index 003fe32891..231319d02f 100644
> --- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
> +++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
> @@ -5648,8 +5648,16 @@ ixgbevf_dev_close(struct rte_eth_dev *dev)
>  	ixgbevf_remove_mac_addr(dev, 0);
>  
>  	rte_intr_disable(intr_handle);
> -	rte_intr_callback_unregister(intr_handle,
> -				     ixgbevf_dev_interrupt_handler, dev);
> +	if (rte_intr_callback_unregister(intr_handle,
> +			ixgbevf_dev_interrupt_handler, dev) == -EAGAIN) {
> +		/* the handler may be our caller and cannot be waited for */
> +		if (rte_thread_is_intr())
> +			rte_intr_callback_unregister_pending(intr_handle,
> +					ixgbevf_dev_interrupt_handler, dev, NULL);
> +		else
> +			rte_intr_callback_unregister_sync(intr_handle,
> +					ixgbevf_dev_interrupt_handler, dev);
> +	}
>  
>  	return ret;
>  }
AI feedback on this patch:

(net/ixgbe: fix VF interrupt callback leak on close): pending unregister
does not prevent a replacement handler from running after close. The
ixgbe_ethdev.c:5655 calls rte_intr_callback_unregister_pending(intr_handle,
but Linux EAL only marks matching entries. A successful VF reset
ixgbe_ethdev.c:1616 on the same live list. If the application then closes
the stopped VF before returning from that notification, close marks the
replacement pending too. eal_interrupts.c:1031 via
active_cb.cb_fn(active_cb.cb_arg); and only checks pending_delete after the
dispatch loop. The replacement enters ixgbe with an already released port.
Make pending removal suppress callbacks that have not yet started, or defer
VF re-registration or teardown until dispatch completes. Reset alone does
not cover this case.
