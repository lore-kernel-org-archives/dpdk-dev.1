Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFD1606A68A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XS2ZT80W
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 990CD402DF;
	Wed,  9 Dec 2026 19:13:25 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 16EA44028E;
 Wed,  9 Dec 2026 19:13:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796840005; x=1828376005;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=RoYW++yinO4t4diWO7xccyzOIXyLlHNo/4+fdG0eTWE=;
 b=XS2ZT80WxxQszHD3lBLr/q27hXPSiK1SgpVnkEzwnOtuKUQ8ViAQptO3
 PvKOFids4c37850/OM9c6hJlqPWy3lnICeLfAyGwTTAzqDUv7k7Nre2eW
 rhOgUya+/dgUjDKWLPAIoVqOeC+NUmO6JtmuLPgn1W4KX62pE7C2U0nEh
 e4w+FD8pJGSy/IqDad1y2VTGZaLU4bItim9w+56OQSbcOMLksE/z2L6jO
 NUx5eZeWw4pXsI3iXiF/nKo/7FbB71Xdx0lmuXkUmBYkXzje+4ZA0GrFt
 t/RdCYOJVkX1xDdU7f80ylv7cm/K4s79FAgIlrMOmdvhTnsQqvNts2q2i w==;
X-CSE-ConnectionGUID: TCuSKKIYQvyFJ9CBSEw3mw==
X-CSE-MsgGUID: D3l7tSOOS0usCCQV4aMBGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5725272"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5725272"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:13:23 -0800
X-CSE-ConnectionGUID: WwFblzMcQ0KIXSb2etx6EQ==
X-CSE-MsgGUID: +QfFekafTFe34iSkaRU+Og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6845661"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:13:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:13:22 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:13:22 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.31) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:13:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ruvvBV6Esnt5gy1L2H0LMV6WGXLlzn+dfNHi4fQ2h/nIT8fjmdtiLnA0Dv4L8wxtFJbDKSl+yfJ/sYyel00CyTeoSTyAf4W2eaDGEvAwRGboVhiebExOLl16PmaCRPQwPR3/wrKTQKW6k1UjH/3/jzIG52nOQmexVn3SfvMQ39HW7ZHcnLQkq2CeQiYPeV5FirG39pE3xHeCXVFkZrUbReKzFKloK87YIpchA/QJRmmd/YepWdFSGq2Bix2CQDzOEWDtKx0Gr44SqC9BTecfj968VtY+SDTUc/j9C5XFJKhd02Rm5ZseTqbzTyMYKdHrUJknNmgEqPLxN3pOi3M6VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RoYW++yinO4t4diWO7xccyzOIXyLlHNo/4+fdG0eTWE=;
 b=xmA7V0RAh+g1/iE2PNlv3N/jId/8NhIl+yhZeHFwu4HXz9kQInfrbaj3VnXt+/6TqMqj8cisA7iveQYl06buPs4JTjVSGbs+EZBvKLxHyzqlyPvnPRSj1KUjdoz92XaHWR/eVZWU+oUxDTimBtJ4dMTIoj2otTE4Th/68jNueW00ncCFpbLscgedgsDxvPI2iK8e1HKCJJosfdYS4n5f9osBeB+5gxEAhmalcy7jrDYJQ1uWt0+Bvj/Ok2JAb0YphonBf30FuFDJ99Onv/bqRyz0ddwkaFUgcUd4oj1arPXYFtuOCpiG+1Y8gIKuaTs7+TM8wnpkkMxhaoN8ETHvSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB7098.namprd11.prod.outlook.com (2603:10b6:510:20d::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:13:19 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:13:19 +0000
Date: Wed, 9 Dec 2026 18:13:13 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 05/12] net/cpfl: fix resource leak on vCPF control path
 failure
Message-ID: <axmaOXoovjag3pJh@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <c5b203f73d917452962f1b1972d884c13682fdb5.1796712350.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c5b203f73d917452962f1b1972d884c13682fdb5.1796712350.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU7P191CA0026.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:54e::6) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB7098:EE_
X-MS-Office365-Filtering-Correlation-Id: 6257bfae-19a6-45dd-ea07-08df56201a41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261022105027099003|261022113327099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: MNx4oVlp0mKGfFouUPxBXrw806HkXyhPUfYnTCyo2W1ifF9aQ2QnobKOR91PImHugcr5r2U2ELC06ks3JgQMollJMBGttVW/IILu/OCES7PupW+4U1/KN9PP8vmAGv5NwkY5XE0O6w49vPNQx495aqBep3IOlVD5sqIy3a3tcCuNEanNhBzqgJJ/Av7tI2y0popE1vvFFNBZFmFWXbCBWa8C4NeUyGf8DUD9yN9lDWzyst3lzNsuoLLokGpC4T0y9NYrgo6mWl4GX9mFbSesqdMhbgCXcNBnzjGHRPL9WKprx/zjvH0cyzRmgc9pp0qjnEyb2eekaPBFKXmFildrmeOuW+c1wtqUcyIJsw84dZy3Dke0W1pEvjW8L/WwhZqWBHkKUHANN625LRRdppwUy8Enuh/jDxgaTlYQi8DEX4aXsU1tmiTCVuW4EZXMpNfyXPOqQSlk6N+EwdP9gf0k4OHjV4/EJi9a0BTh9mmbiTcXD5lK6vpEF1PbILhGzA2XB94HxcjlAssa6AK8N/BKrjKifs0g/mXlw9wepdxTmMBveuVTc/KyAms/NOnuyUOY//MbHfbngCmg1m4+5+5LygCjUhzlT+oLU9dGySa0uXyyRDomAj+gmm0euww1LExHlN4syH9DeQ8s9uV3FdX9X0xInAagpkZpfiEt2fBD2SA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261022105027099003)(261022113327099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TShlgIK4zLsiUwt03VV9CIA9UXGIE4SzVFYLVAnezbObab1FaSRaxZlXAB8t?=
 =?us-ascii?Q?s23qY/oUykDfW0RaB8hOkvw1ivMe4/tEXRez4HPq9sBVmTh6ehotjkIHnMpb?=
 =?us-ascii?Q?swqLoLIfZAOXcXvOgroZW0aX6ppyMV0bj/K+Csanxs11Rz+Ba6MdMCUrVbD2?=
 =?us-ascii?Q?jC2JSvYr/ebeH187ENTAFBt37DzSaUqXIuHK2dxa4aKb1LHtbhenPFEfMqOY?=
 =?us-ascii?Q?nP1EBU0DzCDmsg+YxY/kSl64yWb8/zZs9ZXUICtn4xUXd4GuOx3Ypys7Y+4c?=
 =?us-ascii?Q?YUfoQqm3RMiavHFWK9BA/zl3PV5POaDw7Cqw7UjdDlvCAp2FpLXH2IsG847f?=
 =?us-ascii?Q?aebPDcZC8bx69u+neKfgSVRrMTf1/hvJ1kJ31yzpK4UqGJ1sq7EVNa5fCgRd?=
 =?us-ascii?Q?URmzeUYk3ahVwRf8mSqPAoBVTkB68voKS252vQXJXhOpCvzkCDWZXmGzorL1?=
 =?us-ascii?Q?Y0dZg4AAEXOukV1XODCjP22GV8nyWtRqz2EMtgprLGPsaCmiATVkj+U9drbC?=
 =?us-ascii?Q?Dqj4KGp19FOO00RMA12nRsUJpr7whg8QiUneeYFSBSUdsoypPQ34OqXsizX8?=
 =?us-ascii?Q?It4vs6xwarLtw4ohczyPZ/4kcOz1EGseddt+8lfAs0vPxdBRFXbt/y/Gok1q?=
 =?us-ascii?Q?Uv8dDzjedZDX4q2WQUJawtMHs8StL0AsNACuqlbQvt2w+pimNsSUHKebC/Dc?=
 =?us-ascii?Q?YcKIHM8qasRPAnnhG+f4iXHIBI5epttzU2FnqCRwvXlZLnWYV1XGP598HucF?=
 =?us-ascii?Q?M2l8QvrNpu25cMVfs1NVK//mR3ETLfDdsCS0J2o5WzmGy7RrL0xfNdE367OL?=
 =?us-ascii?Q?vlj0au/cuQbB4Qz3pS6xnij14zVC8kzQNbP8Jaor/YR8FdwB2AFhLUwZtOB2?=
 =?us-ascii?Q?X6qckcB/ThHEILKuh4lPNMZeYtegd+7jA5VNODVBz5l7o7xlsZLHDOULWLRY?=
 =?us-ascii?Q?RiETswcMkjyHBcUYyJzx30SLaJ9cKjCWacKXDhgVlqI6cY7h7jHEwhKI83cS?=
 =?us-ascii?Q?/9W4M1y1SEIhdBUaWRsYTDtT8VNs0TeWghpweTBywgg5Yuh7Jrz+6fPsEn0m?=
 =?us-ascii?Q?1nke7BG4ltYGSVx8H4zTcIUSQL4CNZ9oKfXXW63moMdDwT+1yh2H34C3v2Vy?=
 =?us-ascii?Q?KswNbNqBKbDEfDR4xRhRdcWkZAWIEGu2o9L6+32isrzl00WtF2/UivbP3a6t?=
 =?us-ascii?Q?ATWhw+c1X2nG3Tn93E824uwGTd2aVPT1n76ud5+6PDIgm4sJ5wn1435pgq2J?=
 =?us-ascii?Q?IxXubyP4k7n793OUDp5+E9YmXpTuS98aGN9tmSi7mtKEwCWfEDexeszKt1iy?=
 =?us-ascii?Q?p4GXNKZ8SZqsTeNXtueKz8AcI0hUfLna8UR3s+JneMY1dpsVxWrxw/1Z80BG?=
 =?us-ascii?Q?qO6bmW3Mvb2cYUZ8Ga9KQ9CBjPBBytOaGrIFGZr3V4ML1N5XARS2cZocZBhK?=
 =?us-ascii?Q?2ipXmt5LORvrIvhHuvG6m2voVOHVx26Vc47jviC0rAiJ2FXd8sasv1yucOIT?=
 =?us-ascii?Q?Zneo8jpv+P5FSUXTt0vtK4uY4MqLayei/DrEzg49l5k9sA4ci7mW8zFe1CTk?=
 =?us-ascii?Q?9aSrneBtAJpTsfVfu90XcIg+6Sz1CXyWY31zNdvJrXBi5U8SrH0WouqlfcAQ?=
 =?us-ascii?Q?zvKpLANFtewThucZq3bqjbAMx8NaONu1FTtU+hHpgU3Z9xCDdSQlQ3hwblJo?=
 =?us-ascii?Q?+TbTqNoIAXjtykzzzx8ttvE+LmZMuW3o30Mxk1ciWvi3I6jjMZ9w89DoXQLA?=
 =?us-ascii?Q?gVLrFuev6C1RPhIfxQquJQZZD1A95xs=3D?=
X-Exchange-RoutingPolicyChecked: lsU61Q+RaUxau48YGK0d0yffCQh998wp6I4yRi29EEOsQNAIKIu6ZK9DGmSlyfgvLVzRPI/LhGnxUeKIAZu0ou5aUN5WXhWCU04Vbun4FZVmODR2C2d7wR51jEAtKcnwMoksP98xJ65NtlhAzAppwXunCs2lhRnSlvnWOFbvEWbadiFI0tGyb09+vdpeI/H2WeAUQKOyO07efla44yPXJ6608mJoNHWkeVleHAa3Af6M0oGjgDM3Fl+ADcNjg2o/tsj1F9OsYmNaCCikqK3pdziwg5QhePifi/IKR28ws0PfMd9zUW7ym1hnsaWqMf/zQReHrF10Q/jBETM0qqmw0g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6257bfae-19a6-45dd-ea07-08df56201a41
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:13:19.2022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TBzbKW/54j9TgmZnB/v3p/PUOxpd049qx8p9AhL1wq3UxZ7KL8dVgVGyiZCyoZFFouIiTeRTDxc5PYsmC/rHHtqlz3fUAs/TOnDEoNcacKE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7098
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:01:40AM +0000, Anurag Mandal wrote:
> When the control path setup fails on a vCPF,
> cpfl_adapter_ext_init() returns without
> releasing  what it has set up: the vport
> array, the representor allowlist, the vport
> map and the base adapter.
> The device alarm also stays armed, so its
> handler keeps polling the mailbox of a
> device that failed to probe.
> 
> Take the same error path as on a PF.
> Also take it when setting the config queue
> details fails, although this cannot happen
> currently.
> 
> Bugzilla ID: 2114
> Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/cpfl/cpfl_ethdev.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
> index 77ecb5c801..81719048b9 100644
> --- a/drivers/net/intel/cpfl/cpfl_ethdev.c
> +++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
> @@ -2678,17 +2678,15 @@ cpfl_adapter_ext_init(struct rte_pci_device *pci_dev, struct cpfl_adapter_ext *a
>  	ret = set_config_queue_details(adapter, pci_addr);
>  	if (ret) {
>  		PMD_INIT_LOG(ERR, "Failed to set the config queue details");
> -		return -1;
> +		ret = -1;
> +		goto err_create_ctrl_vport;
>  	}
>  

AI review suggests an alternative fix here, since set_config_queue_details
always returns 0:

(net/cpfl: fix resource leak on vCPF control path failure): the unwind is
right; the queue-details error branch is unnecessary. cpfl_ethdev.c:2602
only assigns counts and ends with return 0;. Making it void removes the
unreachable error path and leaves the substantive fix as one goto
err_create_ctrl_vport on control-path failure.

>  	if (pci_addr->function == VCPF_FID || pci_addr->function == CPFL_FID) {
>  		ret = cpfl_ctrl_path_open(adapter);
>  		if (ret) {
>  			PMD_INIT_LOG(ERR, "Failed to setup control path");
> -			if (pci_addr->function == CPFL_FID)
> -				goto err_create_ctrl_vport;
> -			else
> -				return ret;
> +			goto err_create_ctrl_vport;
>  		}
>  
>  	}
> -- 
> 2.25.1
> 
