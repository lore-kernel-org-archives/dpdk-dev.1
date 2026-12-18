Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC52B606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kh74FvOI
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 55E4E4062C;
	Fri, 18 Dec 2026 18:55:35 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 751724060A;
 Fri, 18 Dec 2026 18:55:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797616533; x=1829152533;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=gwwPQ9UyC0HvpNsEkZ7KJWmce9tH/OwCQoGxmLG5HRQ=;
 b=Kh74FvOI8n1AhcY0GeF56nqb6L1X6aq4WSpGQsPkRC9sTpiO7LK0wd1r
 X+01zu7dTnnf345ThwhrDsnS3M3zWoOWeAdVKyPG1JYXoeSL4/OKKONJo
 3eE9onImkIoDoO8gEVuUQT2lIUIe9iuBT7vt/xKzKdsSg2ahHeSAETsog
 Y3puoZOMdPe+1BmJhPVarOEcR9E7WBcS8ipFaVJ6lAWRWSWZ/KMVsasYi
 bUV7ycT0ZkKSEvOpzYaqHamtDuVOU2JQ6SF2X/Xs2sdpdX5+4IIX4C+Yd
 ecKVcYW3bPg3PWmL/Z7tU9Xzl34wLT8z2nl9ZDm0isZ1Qvjx3WLA2nghr g==;
X-CSE-ConnectionGUID: beWGb1qzStalfnjzr1iugQ==
X-CSE-MsgGUID: oC5+2oH2RjGG1l5f+3Y32A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6810236"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6810236"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:55:30 -0800
X-CSE-ConnectionGUID: 3oHMAxZ3QTCIfjmyfKK5Ow==
X-CSE-MsgGUID: wKfYcXzpRHuqFSqydxh16Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; d="scan'208";a="18206317"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:55:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 09:55:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 09:55:29 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.53) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 09:55:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vVZcXhqT8hFw2JzrmuPp8kg2RsjooHsVfuXq9TXlw2BuwhaKC/cP1vB0PkZYAibk34T0Drcduxki9Nq7l90R7c0CewhMB399k2er4Vac2qJgzZgpNKkIKSjBFcE9ljTKu62Pr8pGXba891bTgYNRyN5Ci/rzwqVFZTplXZ+bWAc47dOODnMQeuyZvDdvEYgSnMI+lnHb4QRlv/JN+lpkNisGsywunxbi9Gi05Cnhl0LE4KnTJAGYdhZokndAbLTA05UfyCmKTkdOcKjgHumkrkznOGrdan5tqoT6nHD0owkfjzjjYY207mOQj6uPI219FM50RGr6yVWLHNlik8SA4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HokHjmBSsOyb/7WyN+0TQ1ojikMRQydUT3BPzY6cRFc=;
 b=Et93fEYqVdM1smREXzfTAkSoOSeWcIQbQa3CDV6UiWBvF72pglxEXcno42vGxzcB3QnmDXjs3P0TFwUbzhTRWeIjutcW1dgECmuB8Dmzrrsl9w/ff4M/RCmSVmdYrrGJfs1gFBJaLYpjfjRjFsgToYhD7LckZosNQBEfJRXAFJCqXSmGCFWM07jvldeeYZKn+E6DUH3vfNlz+qcgSfMuzyxlDashFz10qU829Ge+r6Sq+5Qbe+qjfEsiJ6MiXu7qPzOoHS59Lk+smJ5m69ste5BtIUStYWziJMuAHzJ+scqBhygxsiPRUxLKmL+Q28yZYB6hq9vztY4MVYiWRfLzhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB6331.namprd11.prod.outlook.com (2603:10b6:510:1fd::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 17:55:25 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 17:55:24 +0000
Date: Fri, 18 Dec 2026 17:55:19 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Georg =?iso-8859-1?Q?M=FCller?= <georgmueller@gmx.net>
CC: Thomas Monjalon <thomas@monjalon.net>, Vladimir Medvedkin
 <vladimir.medvedkin@intel.com>, <dev@dpdk.org>, <stable@dpdk.org>
Subject: Re: [PATCH v2] net/iavf: fix max Rx frame size to respect PF limit
Message-ID: <ayVzh_hmQT3AUEpg@bricha3-mobl1.ger.corp.intel.com>
References: <20261126170503.1365081-1-georgmueller@gmx.net>
 <20261201121632.319219-1-georgmueller@gmx.net>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201121632.319219-1-georgmueller@gmx.net>
X-ClientProxiedBy: DUZPR01CA0254.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::26) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB6331:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bdb74fd-2aa7-4eb1-6c50-08df5d30179c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261022075727099003|261026140227099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: S5IGGAWHREk2a/8RcXBenl7bdGUWBuQegQbypDy3Ri8A3++USHtxkLCqwg7SyI+QkU4vq8Yktt7Og+EUG8yOSv2HXr02cd56lmgMKPNHSaaPQl8SS+/GwEPWhb/Yp/Hk0y/lEcK3n9AyNV6A/PcQaE0f0ia2GZUUhyrvpemrQr2UxIfhQ+bfsY5OD4Y6RGkvWDTbifhzOMdN4IDVzx2xZVIlifowjJyxjI+UY+19O6B1o6PQ6//lT1xGJVCwTERSZrBcwTA9HVeVTDYRkC+nPFrSLwYMFfV+MHB1QWpL/mt1Zpr44/FLUvHzdRUL2ynyj/j7i0/8OemKfjqs+Jgg1Rd8WcWzGv4HaL5+VtLqSosXt+KBd45+i+rKERkD6UyClVeohv9NIrnAwEVWu7xQv6wXgAhqT8IDAabTMxYYeWkbcZWhB4k+XA7uuZ6x6mh2HC7PpmMfZiPbgVT1p7REvh5Lw4eL/5QvaUacLAIoAvwg9w1jBvk5vmkDydiUFzNeg1wqc6SOUCleJUsfkRRstgM6cYGCE4GBehfFUHi6JlfP+/6ChM+NdrZkLYyJ1FpIGXO48DbJi+iFixM3M0ip6IpWvs6aZazVMtcpJs5nnCKn+JnIHAJNN9OIG731F8bQ0BNgWKyTeAgHWHdvkK+9fW1dl1alcCYAFF327K9Pj3E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?zN3wrDq6TzyYFG3pBJZ5BmyxCfzHGS/Sijsax2K1GmFkDmzDN9uRywjWCy?=
 =?iso-8859-1?Q?g7vvkS7JKcSD78i1IdhNd8GMYtKmurIpk10ve06gqFepVMSKhlv5fZljXI?=
 =?iso-8859-1?Q?j9edvTGwcfKF/55wmdIqW0/zwdJ8+oE6qJkOuVpLDpN9Rgc2XclQbwjRUw?=
 =?iso-8859-1?Q?L+E7NFI01FNdGinMSnXqIuW1sUO29K9HJGNLgm5fOVbXVGsR47b+gqo79E?=
 =?iso-8859-1?Q?SJx59lDiLtOkU35JmsvAAH/ncfkKpfZNZ26eQy/Gpuatcic1r+EhEHi7NV?=
 =?iso-8859-1?Q?I1gbs27HJ0xVbBXySNWxpPBbYLuBFtCJyc2cvQvxkO4ZE8n6Lk/t1PttnB?=
 =?iso-8859-1?Q?R2q2vX1vKTZxkcrkNNjOKTX9rYAHmwqbq19m31/6CRcePu3EHwPlu7Le4v?=
 =?iso-8859-1?Q?T/eOPCJY6by0lbtmBaSRbkCnp8yNkpWDKWcaCETivQXrV/4Gw4pQk01dHu?=
 =?iso-8859-1?Q?arvl1t3yOQOZ4UWghu2ftyqo34hX45jUkoJMkPpNgEdQ9svanvdQWsm8xf?=
 =?iso-8859-1?Q?/l7FI33dgKjqg9hGRH8sVrkbgQbcOm66sZvBvlk9Rw5bVV+rM0wyuZtETd?=
 =?iso-8859-1?Q?+BbhDauLruBpQamI/vFP+LOFAkaxbcVZW5qH60AaLkw1HHuPRSJefU9q7Q?=
 =?iso-8859-1?Q?wFGin4bOlyQiYMWQAZyhT8KkFZr0WEIsHfGpfQz9gxXWBoE/E3Jnyy5Spj?=
 =?iso-8859-1?Q?LT3h1ccTMrlBqwzWSvJxrskdh+OGrA2ex2md188BPlB/6nuAWcJxJ7Yv6q?=
 =?iso-8859-1?Q?H1fJN57Hv8Vh4LLW24uqvQdweFrQ7sntINMGrUDSqyJDb3L2CnTMekPAD1?=
 =?iso-8859-1?Q?yNphAbeTrbg6Xj1tR9xuY4CFX6LOS2cbeNUBYB+AYA01H4cUtKhepzSifw?=
 =?iso-8859-1?Q?tA9qp2mIonfXlM/Z8nnoeVGQjTQe2ZdXXlcDh7845jFtTvzFS75KM87SAe?=
 =?iso-8859-1?Q?d6CjsclLTWJ+wm4qHf1tqxLGlNBoqz6HK2VEz/QBmR02Kb3/IhkLrEUqSq?=
 =?iso-8859-1?Q?aVjgRWaKdth9+yuQ/7z5imwq4sCDL6u/DwOyDfDVt0rYLAKrBJDPutUQSx?=
 =?iso-8859-1?Q?RDNhiu8gSNJCsqMVSdLfkBDsU6/XBsE4yLPcBdHm4JoK66JE8d5q3l8ZSt?=
 =?iso-8859-1?Q?sVJxtrMRG8oGbzurxL5X5K6Pv2lFGnLld0O0OGoCwkHZ76uOlfT0wXBcC0?=
 =?iso-8859-1?Q?mGAJffCqyaB2ql/ri09EnTwX7U+cnKZXjE2R5//LUrtwSW2xs/qJAXspre?=
 =?iso-8859-1?Q?gyfGfi3JXHlFs6Aft31ii1/dJDIm8XMAdqz+jp0mFoSOYkf2l2mQ7locBp?=
 =?iso-8859-1?Q?5+k9xy/KQOzirbTcxxAdzwRPUTf2OwKep0suNtY71HOWVjzEo/rOrHXrU1?=
 =?iso-8859-1?Q?ppfbokqTXK7M0Mfdgaut1TflgKSxSpYJiAc6w52uF0SgJtF+KO+E+8/rml?=
 =?iso-8859-1?Q?xD0w1EJG2Iyfqk9HHWeI2nybpPyCCKGkP9qDP/7CLFT82wKjjd+Ua08jU6?=
 =?iso-8859-1?Q?8T+BYZcXvr4/LNMZpNMfAInFArzUMQUAv87vi5I4UcSEM/b6oDXhh+mIFj?=
 =?iso-8859-1?Q?eqbAi6QZRaLtHyZ7zSHPR62qeyImExkW4hL+V4seulN2Nqhq0dG5Noacl4?=
 =?iso-8859-1?Q?oVKNKD/bhKu7k2pdlAjyK7mQDwiQp64eCQQrb11CnzcO1uze9FDNTmgQPO?=
 =?iso-8859-1?Q?AdqQI88tw1lui6Hqmofx3deSP0RDdlQfbU0YlEzTPYWMvlwAWFGQxjKLkx?=
 =?iso-8859-1?Q?AQexrKOw+Yscaa2cPmwvfPQjbuEeMaW867ykEIxMwpDEC4TdJGO+SsCf2F?=
 =?iso-8859-1?Q?X5fOWKJ9o27kvAcSiDcb9DOVh1DZ3sg=3D?=
X-Exchange-RoutingPolicyChecked: LvpaJRJdNp7pIEcevy0xbHiDBJsJoPp7+2FSTLQZbs9newQvo/IczKIl+ORjtknIjY1b5UykVcjMr42YsZA8JhzD9dKk6vrK53XXJ+5JF2/9+Wns8jwe5jEHWz73cjSx9JI1YtHp/JmEcJryefCq867oOhrjixOcFDxOpWEn/FNtbuGsOX+rroR20GFg6RXWFmO/GxXQpCtDul8oO2KEGJ25UMzAzhnEm7VlgWVU2vQFJ6SSuzat4epy9QSemkJYzfa8t5w9Z5QA5SCRwj/ZfbYz+ljgfFAYkxiDSEDb6It7exa06syCCIRin2URmZq75w+MkTBRk9HSc5BhjvfOUA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bdb74fd-2aa7-4eb1-6c50-08df5d30179c
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:55:24.8710 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vt6N2qT1lHUFK3gvJKvOouOb0iR9WgzF5dzrQQfa0Z2TcqgcKZ564sRKRr461THCBr6pjHOjRTjnZg+Ib/qoJtfk4PRS2YIa/9OC9idO2Gw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6331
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:16:31PM +0100, Georg Müller wrote:
> Linux PFs report the max frame size of the VF in max_mtu of the VF
> resources, minus 4 bytes for a port VLAN, and reject
> VIRTCHNL_OP_CONFIG_VSI_QUEUES with a larger max_pkt_size. The driver
> always reported 9728 bytes as max Rx packet length instead. With a port
> VLAN on an ice PF and an MTU of 9702, starting the port failed with
> "Failed to execute command VIRTCHNL_OP_CONFIG_VSI_QUEUES".
> 
> Report the PF limit as max_rx_pktlen, so ethdev rejects a larger MTU
> at configuration time, and use it for the Rx queue check. Fall back to
> 9728 if the PF reports 0 or a value out of range.
> 
> Fixes: 69dd4c3d0898 ("net/avf: enable queue and device")
> Cc: stable@dpdk.org
> 
> Suggested-by: Bruce Richardson <bruce.richardson@intel.com>
> Signed-off-by: Georg Müller <georgmueller@gmx.net>
> ---
> v2:
> * report the PF limit as max_rx_pktlen, so that ethdev rejects a larger
>   MTU at configuration time, instead of silently clamping max_pkt_len
>   at port start (suggested by Bruce Richardson)
> * add .mailmap entry
>  
> Tested with a VF in a port VLAN on an Intel E810-C (ice PF).
> 
>  .mailmap                             |  1 +
>  drivers/net/intel/iavf/iavf_ethdev.c | 25 ++++++++++++++++++++++---
>  2 files changed, 23 insertions(+), 3 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

> diff --git a/.mailmap b/.mailmap
> index a0096fb97a..09015b13d3 100644

<snip>

> @@ -797,11 +816,11 @@ iavf_init_rxq(struct rte_eth_dev *dev, struct ci_rx_queue *rxq)
>  
>  	/* Check if maximum packet length is set correctly.  */
>  	if (max_pkt_len <= RTE_ETHER_MIN_LEN ||
> -	    max_pkt_len > IAVF_FRAME_SIZE_MAX) {
> +	    max_pkt_len > max_frame_size) {
>  		PMD_DRV_LOG(ERR, "maximum packet length must be "
>  			    "larger than %u and smaller than %u",
>  			    (uint32_t)IAVF_ETH_MAX_LEN,

Semi-related to this fix, the constant used here in the error message is
wrong, the check is against RTE_ETHER_MIN_LEN and the error message should
match that.
Will fix on apply.

> -			    (uint32_t)IAVF_FRAME_SIZE_MAX);
> +			    max_frame_size);
>  		return -EINVAL;
>  	}
>  
> @@ -1193,7 +1212,7 @@ iavf_dev_info_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
>  	dev_info->max_rx_queues = max_queue_pairs;
>  	dev_info->max_tx_queues = max_queue_pairs;
>  	dev_info->min_rx_bufsize = IAVF_BUF_SIZE_MIN;
> -	dev_info->max_rx_pktlen = IAVF_FRAME_SIZE_MAX;
> +	dev_info->max_rx_pktlen = iavf_get_max_frame_size(vf);
>  	dev_info->max_mtu = dev_info->max_rx_pktlen - IAVF_ETH_OVERHEAD;
>  	dev_info->min_mtu = RTE_ETHER_MIN_MTU;
>  	dev_info->hash_key_size = vf->vf_res->rss_key_size;
> -- 
> 2.56.1
> 
Patch applied to dpdk-next-net-intel.
Thanks,
/Bruce
