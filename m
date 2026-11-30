Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C6D606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWLox1HQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5C6B840288;
	Mon, 30 Nov 2026 18:42:56 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by mails.dpdk.org (Postfix) with ESMTPS id C8A1C4026E;
 Mon, 30 Nov 2026 18:42:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796060574; x=1827596574;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=4QkniPsgYapGuFbJ4GFJccxzi1vtHH6FHrshPWTwfz8=;
 b=AWLox1HQ9MNMcPrh3198YM+Ds9482lXdQQtC1kw0U0GwjylISt0/3R4F
 ouSecZzUWWmRQ3bnGh5DdJZG2+6Hxb7lHVu43++xUgXPJb24LcQqNiBRR
 hexzl/taebmQri8hvnGzGdfkEqB5jl8B576cSevM12doCJ21xTzre3qzV
 OoNWP9F3mNbdlfDt0NwSDHQy/pnOVu6gMlIeEndrTXifamxEr38IxrYyu
 oFMiddgY7P5RH1oBebS/Y2g2l8nFiZ3bXJ+WhjfJ+664+c1ShL22ZomHs
 LmdXLrpvN/gxxHoexjgy9j27/OyylO4+jWgyuuJ+XVsXY2LCuq1lxDRZw Q==;
X-CSE-ConnectionGUID: 7CW1TmCCT8eEvb3S1I108A==
X-CSE-MsgGUID: 48KdlvzbSr6tQuJ1yFZnTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4903489"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4903489"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:42:50 -0800
X-CSE-ConnectionGUID: fLkoRs46T1+3lgyuBptysA==
X-CSE-MsgGUID: f0xy0rx2RBigv9+ssxThcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13410914"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:42:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:42:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:42:49 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.69) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:42:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w5u8goNTn+ZdBdGwjQ+ER1Ez5swJLq6isAb/IpXlg/GC3mjAQyNnu3MtWYISCaE67kSoI+YDjJvRHhJCm/0UBP677ykLdkAcEU6tbfyKP4uF1yKS+81fd3O1WXyXvO84hBcXUfyQysrjw1sKpOLAfNDr3vr9sS+p/PTbVAUJe/m56FrBvWfF7Rkxq73+tcjXVS0tMMLmojdToQo3EfP5vOcvlSdAXLKIGTXrZU/FgezpAsoRE9qW/l3Mj7MAe32qhDHgHKsm7omEmsldxGHtyKUChKDkr3uPFKtKPnTihvb1EcqiIx4erYdpjwkCQ678mUoUV5CtO8ywHbitpIVaGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4QkniPsgYapGuFbJ4GFJccxzi1vtHH6FHrshPWTwfz8=;
 b=MjnyU3cikl1a2VbUJAY8McBLD6CHN/zbn+B+JG9xJkV36m4O7zCMrF0ID1KWDDaup7TbAfJXKFFBv2TVmk5NqobAheJIqMldVdHfblERb1poKayHhy8/+YbFx8aa+PJGp0BKS305YuJwgHTHxx87pR3gcVs+YdTM1QJWxtCnI/AjE5jY3dZWuxxWoCNFNgDO+jnE8IB2UypWR60UeJ1DVcnLK3GKdLPrH58E/W15O8OrVu8FV/k4h3Lm7x2RiMif6rDdGBIU6KRxJr7Jhid8AQL7DUcJiS/8pTE7VWuwAK3mA0ZNx//h8P0mL07z4MCPaL5geHjHHKnqVa+HYGtamg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SABPR11MB9939.namprd11.prod.outlook.com (2603:10b6:806:4ee::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:42:46 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:42:46 +0000
Date: Mon, 30 Nov 2026 17:42:41 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 6/8] net/ixgbe: fix security context leak on init failure
Message-ID: <aw21ke-BOniIGEE9@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <9d39694ba9b1d66872f1152f789b5975616d5cab.1795959867.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9d39694ba9b1d66872f1152f789b5975616d5cab.1795959867.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0127.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::13) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SABPR11MB9939:EE_
X-MS-Office365-Filtering-Correlation-Id: 86d2a649-b678-4ecf-f844-08df4f09581b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|261009223027099003|22082099003|261102123227099003|10067099003|56012099006|4143699003|261026121527099003|11063799006|261021121427099003|261022105027099003|261022113327099003|261021123027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: WjS0Cw8/6a2FZbWkQDTqjtD0GrTzZKPeEEQ6Xm9BvGGxws8V1zPwK3pO9JCV5dvsjCtELY3z+niPLajLgm3Tm545dvkcF+D8L1KqGRgZUpfcRqO5VKAfafmbe7tpyqLMOhzEpqBUPfmAmC71FYeeaGfEfgFkuAFoDQ7rus4iTO8cI7XwnLwbPBdkubiDHXqdFtKvkhTFleYdOT6vSb3uVpleQwA8OwGRMXv27LB6k+Kda+FX5cmGxaql6a4XJWrUkifkK4yRVypRv3R2rX9hWsshYU+NaxGEg85Wp3CyrmUm3fr/eZPR7Ht1vWn2i2m77SUjr3dLYX+H/dHzc/qPLG5XePSw30NBKu8xvIw/uuRd75BEm/1pPvvEyrX2rcerSSTVvotpSx94Vzu6efmzsMMc0/u3lXKcPRlOdTrPLVqTW6zvxjgJG1ZtWWZfbgiUkbJmqCBPssSvIaDcCX1SQKkXqomi6iPxnTms+0ckpAdUeH+JbRqcQEEdrt2fPG4n6ETQFxwaZrRUI7ul57nOT9LSKCG460XihP+8dsaFc8aaQP9cLj/HrOlYzozx3Q8SQLZgsc75s3m/5Zp1M1B3FOLjLJFdOif33tbRynEvLhWhQ1ohbs+IRQ08QWNr9LKSplzggSKtFzmcen7J1CmzK/SAQcjzbYmRnxI92Wfmsaw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(261009223027099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(4143699003)(261026121527099003)(11063799006)(261021121427099003)(261022105027099003)(261022113327099003)(261021123027099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LnHcstv+Orxplnd/k6kBq2SWVQTInwhv4nggfENkEl8ADE4HHiaUq/JLm1w6?=
 =?us-ascii?Q?DFt8+UH0XEZAk6GuZXGXnIfi3D2h9o1GgtrkpBdD9N2fGvN3x/lXppiOYJwy?=
 =?us-ascii?Q?2SxPYKqHBrtr24UzXzs4muP/e+81bvULDFC/oU05pv/xe1qp2lbZbPVmgn72?=
 =?us-ascii?Q?AWthQkiCayYCeyfh7RQ81h6st5ch3ZWyMke3wLkipCOMXpf3bC3SruSyJGy6?=
 =?us-ascii?Q?GNSmWaSuYnWknUupKm+oXLQRidvd/sqCqjyV3y+XjX6ILM5RvoC074A8WY7x?=
 =?us-ascii?Q?8u7DphgrA4fZ98pey/XndgkM22SwC8DAsAgF5Tb46gG1G6BhX3OkoXeR6otw?=
 =?us-ascii?Q?a2oBGT5vFOSTtEmS3Ol1CsyMdwaiHb9xVMNxCGElecAGfmKgVRkmdvtvKLx2?=
 =?us-ascii?Q?qonUoIwaixumbnr6Zo8uxIeVGkI5rOKIFpfGzpQGg+uD5FHvjzE94TW2F2h3?=
 =?us-ascii?Q?0BkHVaYekGsLv7Ix5APyHQW9/4vtd8J6BKoHLeV2nE5JjWAZquY55Smzh+MA?=
 =?us-ascii?Q?W/iKdxJM4AM1ZlcDkG+6sL8jxVZgr19ykjrKvJfKzXUMuhxw0y9mapYcltdY?=
 =?us-ascii?Q?OuGxU037sgYK4ZeOzCF0InxVQenGdPZxbhkNyVZV2ua2KO+BOWHXbIgZZ9j9?=
 =?us-ascii?Q?UFrdJjArvlhbpYd3Vzwcrcwfe3Q3aLSk8hKsXbs/cLbd1/d5eFbx1UZqKPs7?=
 =?us-ascii?Q?hptIFEmbBl4ydH3fqTo5TPeOtRcJxMwUZS5eU4A1VgasHIuSv2RfPZ4nDX/1?=
 =?us-ascii?Q?bQzHugFGllmMlSeNbFolvFc5yZzS0GZDAhH8S4Fd5kvn1wUsWUhd9MaK2Leu?=
 =?us-ascii?Q?/ElYkv/mvCh5tNwsxi0ikn/IIFJaA9S4J39Gwd09oG+DJA8kIuUr2NttmxBv?=
 =?us-ascii?Q?qePA1+C4W6e3JEw5eq3WYNCt0B+US+w3xiR5+5+tMn1zdx7b9qsh+xyeNMM8?=
 =?us-ascii?Q?VZAddPb9ub2oSnBDQcnNHTintAfIRSJX9Ez2XjhOXCruvGjT4XT+L9Wce2s6?=
 =?us-ascii?Q?x7ktW7euHaEiZvBSJ7Wjr3YxFi5nxsVpAHCGaEKHqLxFy16Yb98i1yUTg8eF?=
 =?us-ascii?Q?reJQKA/JV6GXuDmsSMfL09Fn8uktzmGCbBRci1GWEV8L8x4YBkaUXMJW0/l1?=
 =?us-ascii?Q?adwCWxWOD2xlA0moJNeS2OLhaljIf9RshfMGSmPmj7AvfZ93OceG8i3dn3XR?=
 =?us-ascii?Q?Bh77BzPG6h/8CJjsvbLXvHVrU8Tqzj59JZwS2dEhp0Rns3LD/XtYI+VBfaXx?=
 =?us-ascii?Q?bNu502nib1KzbVcB2HY2yeZY9grVJJx7wwCjPMsgmW0DB5jay2Bnw77a6JqA?=
 =?us-ascii?Q?oHY5PWH92TpBY/MWc5l+U1e7PvoEUTI7cyzsAgXlNMR+WeV6IluWUZFDWvX8?=
 =?us-ascii?Q?/9j8gbyMQaAoaZy6DZF0dYl8LIM4CDrCljaZrNZeJMfbCxo59ojxBhk4Z1X7?=
 =?us-ascii?Q?AQJ8kqkGCKfCED6FJBHgM2w6atGamVjWrRaA0fU+aug7OvBwtfueGb8LKSCU?=
 =?us-ascii?Q?uoVD4G0HOnegvBzEkDakGAl5sGZuT00OtzCMaaXmvuS5q/TvTCzbfPH9PtAc?=
 =?us-ascii?Q?odEWXvV7JSKFUzOOKlu3zcu0EcuLISqiwvezEBnt2+vreVmM8gsdyVR+IXtf?=
 =?us-ascii?Q?dS+Mv3Hr3sUqUiwdxT6aMgskYaPoRZYlWNNkQ+MyKA9CR8mDsrNtr54G/Vjf?=
 =?us-ascii?Q?c0N1WeXzaPzHQdzaMTjgRkqz/TCutASepsvLjjRSpsvUymBDPh6LE0PJaqo0?=
 =?us-ascii?Q?hJXHLZaxBuX4szmMplMbTzp3baRj6zI=3D?=
X-Exchange-RoutingPolicyChecked: LJFLXb+6V/Vk09M8ErAZwy1XV3pmfJ6YPgFc/UgIjsiS1bW7walrf5bSAG8ZqX3X6soab5+HtLidSYSTGwGK5VJTgvlLXaoHszsw7lJQSt9SX3/JFBErpA7Xyufn3OG84lzFtvFPz0Cxrt5Gg45ASu7SyNNUNlPGrrWE8lfuv1SBpwQtuzDweKtldCzKXc6NQSUXS1boM9i2LiOvFa17ao215Mehvo7lI93oaFbjmqyJy7xPm7UNPlRrUQBmhTb0j/Q3m87uuF7qhsulhmYUMtT8dUvvM/2A48/zwsY7tzZOkiOv3gVssjc0wcSHhTszKqdpN4Urvoiac6aWWMRTtw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 86d2a649-b678-4ecf-f844-08df4f09581b
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:42:46.2474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pxmUozJQdAihS6KkisvkP4r+ZewTB5g+YglsY1dcR1sVTiMiyUcq7u3jpL5y+beoR9zhCP0flc39RILV/399FD82uIJDhpToa6zaKtRdlNM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR11MB9939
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 01:53:11PM +0000, Anurag Mandal wrote:
> ixgbe_ipsec_ctx_create() stores the newly allocated
> security context in the device before registering the
> security dynamic mbuf field.
> If that registration fails, eth_ixgbe_dev_init()
> returns without freeing the context, and
> rte_eth_dev_release_port() does not free it either.
> 
> Go through the existing error path, which frees the context.
> 
> Fixes: 614af7548968 ("security: switch metadata to dynamic mbuf field")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
