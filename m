Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909AA606A334
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fQnsgGkN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B12FF40288;
	Mon, 30 Nov 2026 10:11:34 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by mails.dpdk.org (Postfix) with ESMTPS id 1EBA540279;
 Mon, 30 Nov 2026 10:11:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796029894; x=1827565894;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=KfXLcFquKS2yMxPFqcLWU0vY05C4Fh03IzPQiaDU17M=;
 b=fQnsgGkNS1clFugFYtWJ0BrtubraACogH4vjAJEjy51EOe7UriZXVX/V
 b/xr8Jzfw9DxVIa0aJupmRV/H+acwc2OfWh0mFIMcR5KklyFTdKxuG4tx
 6CousHhFPllOLNKvQdAF+oduue57IAlrBEfJE++OYbXYg01EexfjEqV+7
 SS191q/+Z8P7rshSy5mB4Hw2djU0LR4The30NDxGz70owZM6n0lgsPXGY
 Uo8w5XHbHX25NtTPx/5cGMizqCM5HLRd3fNw27xUOBqcn49hRD9Aq3dju
 af4BGiU86XmkM4LRshf+xyrFfFIiVUoHa3T/usZzwJgokuPb994BV6d4X w==;
X-CSE-ConnectionGUID: xB6ArtF6TxiLjx14ONtcVw==
X-CSE-MsgGUID: B8FGXWz8Q/Og+6gMoYBxEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4840072"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4840072"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:11:31 -0800
X-CSE-ConnectionGUID: 40/FcyuaRKuPLdVM6baQJw==
X-CSE-MsgGUID: IM7rYF6DRaehr8UI/wDBvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13207406"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:11:31 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:11:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:11:30 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:11:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YkR92VizymHmyt6t4E9k+M1MtDgObTCJehS+0JxTP9B3NCN51ESibCF4u6bDrBPfy5oUAEvJHjFpEjE2y33wM/PYTgqwyETH3RQNnhAwn3N+gwBtaaUGMLYKMIXgjyqr0BgOcTDB3dCR6SlUNXCK+a+VkTllukJdIH3dwlLPBni/0oqEf+1rQD8YzycCMqHKBvyQnvlpDcxe0cvadDxZhybm0QlIinXPTxJuwwteA2PQDT/byptYTU1PQjtdpRlUMpisPeWbFshXmhY/eZ2JKvxJSrbS2ROjF8FG928T/uVvPmwdt19QzNktxrufuou5DEoBMb+MY6ZWuBH7FGveQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KfXLcFquKS2yMxPFqcLWU0vY05C4Fh03IzPQiaDU17M=;
 b=p6yq1wDajLkm7d+YI6dQA4kkWZ26cDD7CYlSIDFcyK1PIBqzlAsw+CEbvypKOmzDF1NiyRcC66pX9h89hCntnLhVvrAVo9dOXCzfMZdTIG8T4AthpN2IgoZm8+he775TcxYrhai3EqPmBxS1ozwG4q3ovTb594jdZHlpWmbF0J3NV0aCskgH7oN0oSqe2ezbN0Vzodo/QLQizPxnkkWtpB9/J5gJMG/J7sSbbQbO5Cc8HBskipOimJhwRlXC3GTtt+qEh0bvw4JkuhVEtuuqN/+0FjkyaW0T1fNRu9O/3aYgJy+Y2tKdxxzAyFy/UWsbqmx06fip3/YvsmrjitYlqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by MN0PR11MB6279.namprd11.prod.outlook.com (2603:10b6:208:3c1::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:11:21 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:11:21 +0000
Date: Mon, 30 Nov 2026 09:11:16 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Sunyang Wu <sunyang.wu@jaguarmicro.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <david.marchand@redhat.com>, 
 <stephen@networkplumber.org>, <scott.k.mitch1@gmail.com>, <stable@dpdk.org>
Subject: Re: [PATCH v2] eal/linux: ignore ENOENT when unlinking hugepages
Message-ID: <aw09tFsAi5xtX3aF@bricha3-mobl1.ger.corp.intel.com>
References: <20261129165326.41928.5520@jaguarmicro.com>
 <20261129171247.50172-1-sunyang.wu@jaguarmicro.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129171247.50172-1-sunyang.wu@jaguarmicro.com>
X-ClientProxiedBy: DB8PR04CA0015.eurprd04.prod.outlook.com
 (2603:10a6:10:110::25) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|MN0PR11MB6279:EE_
X-MS-Office365-Filtering-Correlation-Id: 3659da15-1af0-400c-d0eb-08df4ec1e67c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: fKgdD8Brle+YfRgOrXsuboMDzM46G3fw6r4C3U9i8z1XmzD+t0sxL4/A/Ir5GxsWUpiKhPvxSvDRVMXoIw2DNtbVaR7LKemAR747s1HKJarLEiXTaP2EIwI9P2dtY1GXwFjcB/3Sx7cQvMqK8VX0NXBUwb3orwDWZUs7uts3cYGeDdABZ/Zq3WB++ehwsHVShx8xwYJOpWWgUpLnODx9MZ6m3bWG+QfKvlwnK3c6oNVho8tjsvIpJL7wTupRsUQCu0QIuE14+iMoHxK2DpPAALzeSwVuDK77F+MX8gAl/SDYAlGRgxEkPi1QBN3NSjKALXUhsn1rVN3FdTqc82GBkQACZAt6iGzjXOl7Qxe/qBBY6rTTQOhSwL3mmbmDkceky0tbaaevmkVSKx7jDVWea1hfNk65utisxQabCsYfEfjFnX9FRDTuGekaGSTg1D8HkJD339iVNH3ZBXRdncUNm+CoWveREw+n7dLxTZYWVBbxaLqQzqq4AtokjEWzP1WXjefmZc3UtLTCV+XYNKMDx7xwVVbYCGml3dvrNLI0BqMpxk48XSuCm5oxc9B2XaG6ww7/gDLUbgQf8OhsEMWEQtong41u4u8WrqWyrSsGUOagr3m3YibilE0uu0+4TwXqhgF0yYfKV7uyU90q9isLNOucwUToWBC3RHjhyylA6A8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ouCq+7vuAJcuG3RzAd9qzJOKI/OCejKQIjKnZmPYhRkyl62IsQP+RvgzsXXV?=
 =?us-ascii?Q?nAYVn5nJE607ShkthyAAWEPaJ+9Sdcd8qGrguecJ3LZVWoGThW3NXM/o+qcW?=
 =?us-ascii?Q?Z2OXozxui65izFkHyvvU+qEMElqqELiGwPPwAlJlLEpxq4a8zd31WrQc1/+r?=
 =?us-ascii?Q?8XL4xXIlhBsAYBNqZ4xCWAhEWmeoZ5zXDsFgMPtb6ybULbGMV4GegB6TUJXh?=
 =?us-ascii?Q?O6Dq358sjEq6Uu3WG0UExdBs5AObbVvWuaO/RvhY59Gsb41456++rrRAZw1C?=
 =?us-ascii?Q?8NYjWL50544W/n4oYFf0opP9k+vgd2CMmrLJZY/8QWel9sAo4EUKmjF8YNy0?=
 =?us-ascii?Q?8KpWPjFXoCnWLpMQkDhjVNCDPoQdDf88oRtxSocdIemkoFT7aUjDX4WY4nfP?=
 =?us-ascii?Q?e9SKr3ORGRAB6Vdx+tK5eJ+ks3x8/wCcejjgfo+XeV6CCFaMon0ft8793SrR?=
 =?us-ascii?Q?nLX7/k49frc3bm3hJozblMHxRrbCZxLLCqm5bfQvaahJ5MRkK8QwFvVSaJup?=
 =?us-ascii?Q?fmntyvqjdKlW78SnPAayxhisNIcOF+2jTOMRj7hIA2bvnQ6nUc0ja/HIYKJP?=
 =?us-ascii?Q?7EDIbs8Amhnt0/Sbk6eTRDBO7Py0RAZFibQ5+Iozt5OUjfTC5iyY+JhoAgLN?=
 =?us-ascii?Q?JBzJe0Qusgi6PXjFJD6K9sAiVIJArE+hdDmQaFAtMX1Rimwtbh1woUNTETvq?=
 =?us-ascii?Q?VVLVmKwf2Gs0fyn+WVmw82uHm/+kt8COfH3D9UhhL67GZXu7ijAJ4TEXkj8b?=
 =?us-ascii?Q?05ZHlHurjE/ha/V8B6HZ2XJ1ezuASV/mcXpXERl46Lu2/4gte3mpH4afWocy?=
 =?us-ascii?Q?v9ycp3K6Qub/M2fFz66/vQsJdtcLMaIGJ7b/jyf88e1tzmMQOyN319FDlZ+4?=
 =?us-ascii?Q?HoHtPbID7BIwbtgUg/PIDj7WvXhI1cmeDXxha9CjQknt0/wBPN7q1uZ+0gSu?=
 =?us-ascii?Q?9pii0NbuAKkN1LnT+X630E1OsbAJ3vtl04B4V4+t+5jdRif9E2Tn9vv9Gxg6?=
 =?us-ascii?Q?+V+64pZrrB2bxpLhzInIdIsXzHGLz9PunvkReS0qzb/dpiMdyCo8tiCRuGlv?=
 =?us-ascii?Q?H/XWGNMxdW0URqOowFRGqaEjdoRVpUuinhji9S58Q1Y1nd/IMzWCYTLeJXP7?=
 =?us-ascii?Q?6s1Wna6yEtnZYpE4x1qs0nKfqtT57JYleU2VH6eo9bXzkGLnw+nO/3VYuTuq?=
 =?us-ascii?Q?FEQCn5jft+mXgIfVI09DdOSrtTHEuga4qVJ39H/m5Xl9XGo9XsnJ2b7ZCsMa?=
 =?us-ascii?Q?LUWhu8sq1M937Ou75Yr/gOkresdNwkHqXfWldhz6Enjq8CDYyQhLMMsLUC8j?=
 =?us-ascii?Q?V1yFurX85kjNRcQthaKeA6vgUliZmzfi5IZrbMzkAyLuJkW0hblJhgs7NK6f?=
 =?us-ascii?Q?HnmBB7MdxmVFnCzOy330zXfZl39yOA9krWkBseB6Bma8Oj6N4Rj+iyv5NOQ8?=
 =?us-ascii?Q?QfsxqR+NZQC7IgB5k5j/Vq8FvfiCLDr/vfeGrJHomgLrda2w+gwoymTaS/Cl?=
 =?us-ascii?Q?R6KjNTLJbn3XmbR44jerc/VKSNu4NX9UF8SXaymW44lA6U1f3Zv317GaQH7O?=
 =?us-ascii?Q?4f4vtfjikPCUVrrkcW4+MeppFHVBvIyETiBHFxXpV5gFuYsm8SfDWeyfHrnZ?=
 =?us-ascii?Q?Kdkfr+SNqWIlY8H3AkI4fQgvIQ8BHF2axBIzReovELVvdvhKfRwxC7+lWtSF?=
 =?us-ascii?Q?I1Nl6bOekKagfV6PvaWnuu6ubdJp0e+ghmc/Dv3+2JcjiXiSrn4NmWUht+5u?=
 =?us-ascii?Q?oQzGXKetXcJt4mkN6kfaRYOti6XiSj4=3D?=
X-Exchange-RoutingPolicyChecked: ZCT1O03KYaAE/KMAsdcD/I8z4GfiLVtOOqlxEScm+go6Dl9LjVg3fdMiV+xk+DJCJkKs5p6yc4jvnbiTZqSONc6SaUeMDC8HZL/ETOtSwvkOzGGl6BZny9Wwnn1iN5gCG4ZkrPAx30OXezR0J3db2fIDA7pOQyJ14cQRcMSL9qDgAhY6qXSd+VZinXYca3CJVsz/YgZDrk3Mc+M5gdcbiSczBBbvsq1l95Sejwz3N1gDXgP9/b+ps9p3UjS8iApAO96Anl59oZ+CkS+4qySD6+cyQqaFuur5+pYIPZvhfOY1iItQH/1DeC8LoiTmwUxulyhJtXULb0yiLxgToPwUzQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3659da15-1af0-400c-d0eb-08df4ec1e67c
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:11:21.3887 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0JinKx5W8gjpvHqTDzMtmOvmWHP/LyOxu6e2cL49v3ds0aI+cmBKhHRxq7RlXp7IHjIq34BMbN7aKS/+Tat2B9SYyTrdMIqVGJjCVifZYMQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6279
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

On Sun, Nov 29, 2026 at 05:12:47PM +0800, Sunyang Wu wrote:
> In --huge-unlink mode, alloc_seg() may attempt to unlink a hugepage
> file that has already been unlinked in a previous step (especially
> during dynamic memory allocation / memseg resize).
> 
> This leads to:
> EAL: alloc_seg(): unlink() failed: No such file or directory
> EAL: attempted to allocate 1 segments, but only 0 were allocated
> 
> Fix this by ignoring ENOENT (No such file or directory) on unlink(),
> as it means the file has already been successfully removed, which
> is the desired outcome for --huge-unlink.
> 
> The change only affects the unlink_before_mapping path and does not
> mask other real errors.
> 
> Fixes: 44dfa8a17109 ("eal/linux: remove support for Linux < 3.17")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Sunyang Wu <sunyang.wu@jaguarmicro.com>
> ---
> v2:
> * Use 12 characters of sha1 in the Fixes tag, as checkpatch expects.
> 
>  lib/eal/linux/eal_memalloc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/eal/linux/eal_memalloc.c b/lib/eal/linux/eal_memalloc.c
> index 8bfcbb1469..3157b9c9f1 100644
> --- a/lib/eal/linux/eal_memalloc.c
> +++ b/lib/eal/linux/eal_memalloc.c
> @@ -551,7 +551,7 @@ alloc_seg(struct rte_memseg *ms, void *addr, int socket_id,
>  		}
>  		if (internal_conf->hugepage_file.unlink_before_mapping &&
>  				!internal_conf->in_memory) {
> -			if (unlink(path)) {
> +			if (unlink(path) && errno != ENOENT) {
>  				EAL_LOG(DEBUG, "%s(): unlink() failed: %s",
>  					__func__, strerror(errno));
>  				goto resized;
> -- 

Seems reasonable.

Acked-by: Bruce Richardson <bruce.richardson@intel.com>

One minor nit not introduced by this patch (and that perhaps can be fixed
on apply) is that for alignment with DPDK styling and clarity, the
"unlink(path)" should be explicitly "unlink(path) != 0"
