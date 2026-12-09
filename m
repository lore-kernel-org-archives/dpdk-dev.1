Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BFE606A329
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LYrURfbn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 545C2427A5;
	Wed,  9 Dec 2026 19:18:10 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 6C62C4028E;
 Wed,  9 Dec 2026 19:18:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796840290; x=1828376290;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=JIhWMZKRjrYz2BgKVpMJ9urDq2mhaMp9/A9Ul5HE2Mk=;
 b=LYrURfbn6Y1qpa0e3gxUmejJAFtRlpjySpfUIOzHzWLwWyxl2QPuJWA9
 uj/Nhtjq9jwXnglJ/N6zRA6EcXnzgfXrRV1/INJ273akG4QSa2TXoSDyo
 fLsUSGTD7zUI/WinvXALrMbpRvGxWhY/4RPWbX213uYPwdVN4vB5ag5sq
 PA0i41gIe2Qsvt8ypXpH8sS25qlTDuxkJZLjoV2DcoWY5sCr0NkeIj0vs
 a8ghelvnzeChaGdsHkjdQebeqNEeHBUPbIyB0VOueKNSc39XG02IMwOnW
 sNNtsluqE+wGkHmdH6qvWQVSCBHTzJxTv1AXGx7PhVSIkxN5XQWZQ7Tbg g==;
X-CSE-ConnectionGUID: NLnl7c3ySJSTOxDq7cOsNg==
X-CSE-MsgGUID: Y/JLBhTlQ7SRvIpNRNJxwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5717124"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5717124"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:16:03 -0800
X-CSE-ConnectionGUID: nTYEPH2+RlKxPEbkDptH+w==
X-CSE-MsgGUID: Ff9T/bJ0StGHlbJnumPZVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15241854"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:16:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:16:01 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:16:01 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.67) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:16:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NlZuoOhCWPw4lJB+rvGKM+bh9525g2mh9q0HGw7hUtZ4ewifxBtqizjrgBwcCvqfUlTNsW0Ez6IkNkXNdH22vGXmPOHuN7xnB2GEo8KtVV49U+XTsZdyLe9+XkKlP0Wz38QDhajb7bMwCSP67DJAb2hgFcb8MvFFMYFwFx5QdBE0ypa2AqUta1Np234Yf3DZhyytywppHgTS28vgMtliyPddVPY1ywD8A4HIOd8ZLo4dfiF081ET10MQJ5OKO3ePXrwZOLHAOwrhpoLc7tleo6QWRVZp+UPVMsHN5n9YH+i1UnLPfhGOdG7x/Byvibpr/A444+F5lNQX9iZZQ5vtpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JIhWMZKRjrYz2BgKVpMJ9urDq2mhaMp9/A9Ul5HE2Mk=;
 b=TjWESY3/pNwSqkbAtjOAq7UX597aK9hhyUnacM4DLZVGa0aOs44g5QNrJKryRdhynh4nAOs/ScCXXDE80yPyShHvUPfCX7B7UsANS2ooX4gS4D0eurE28VrbeQEho6HTUkdHBH1+7gkn0f3MHZ2+pBJc+GqYqNfa65+AfcusIL1rROhqqkV0HbW1ZNYZpXOQ6HlAagZhN8KWhm+RIEChLTBWqjLXKOiSlBV5J6DD0PooFYB7X2FszMw4lkNKJ12hpofP9gnX+Xq4u9qknMcPm/CdRcpdVjIgOS8vIrkYgf8uaE6nUOs9z0J5xi0+qZPA9WGo+ZXPWXda/yd4/sRtXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB8600.namprd11.prod.outlook.com (2603:10b6:510:30a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:15:51 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:15:50 +0000
Date: Wed, 9 Dec 2026 18:15:44 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 11/12] net/ice/base: fix memory leak in XLT key builder
Message-ID: <axma0FCADmm3Ctzv@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <22236ad5191804b1fad1ef255749b0818ee68703.1796712350.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <22236ad5191804b1fad1ef255749b0818ee68703.1796712350.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU2PR04CA0158.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::13) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB8600:EE_
X-MS-Office365-Filtering-Correlation-Id: 670ee010-cc77-462a-ec25-08df56207447
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|10067099003|22082099003|18002099003|261028144727099003|261021121427099003|261026121527099003|56012099006|261102123227099003|261026140227099003|261022113327099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 8Qlg2jvsv+B/Lntwiv8p4On+lzWF4Vg/ChQske4McHBSK7kgGOPft9uY7ffEIHFm+2Vhq9jjTUMQHkAfNT8Uhl7Yz3Fj1x9NeGbTfRHvUEBYsUh7knBDrgsVUAon2xe7zgQ23Wx4cyR+8tylBZvFgePCdF4i17KwjVXdduaEieAV+VQf+nb3qYm0QYcbgjhuXUZ/EdOlU+FF2M23RqgB5zn520la4B9lCUvCGbkC0fJhts9fexeBvjAmY6k7ukmb10pLBwglX4GsySdF2z/3YVzPe5OyVmCVgUfWTt5UGIglt0IALXcbkhLHlcpm+Jky0Xy9MKw4iGaS2qDIu34ik+RVuwHnzTzwIpGfYSQMvBbsKvVyAOZ2dEIFIM0jzW7Hf9C+nrXML7a5CGsk7ItuGXgvwr34tkORaHDh+rkn7rQRVTGn0nExJUPvTMMQNJj8eWMAlKMoosoNG1yVmvskt4CIQvdGca95yNURDoAOtS98E/+PrzYFYfzJQnjLvqIqXogQfp427nKLBzsyVpwbTy9sqhgFB1Y3sAWZczaLRpWyg2AFQUo+kgCVIP63DlaasZwApHdqOE0I1z/sab69Vxsd5rEmnN5as6Xdd3N6nPd9dOzIxpn0u4qyRmopxajqHD8eT23ZWkIZuEwzU0m7SoM+vajwEGR7uhb+xjy9Bno=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(10067099003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261026121527099003)(56012099006)(261102123227099003)(261026140227099003)(261022113327099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JuhS/H82jVl3LuNq9/do3E99jn65Z7q3Gi1imeJ3+fHJvGjptnnavRMM5by7?=
 =?us-ascii?Q?O80d2uJYN87EtxfWYUAi/+He3YDOXHOL+3gSIsOVgXQqX1Masq/EKQ1Z3BoT?=
 =?us-ascii?Q?/GAchFQZhMZ3DME3C8v92Q7LBM2OlZZzPhj6vao+kIjjlX2JbZeJMTxSAqtJ?=
 =?us-ascii?Q?+92W6cTG0/7vL07lmQ+mM0JNRLfCDfVtZLewP66EGMUxNPsfjKYqG9pCQ4sr?=
 =?us-ascii?Q?Z/6oUG6GeHiCPig1bHtMKl1r6aQmGOSFBE2cWiIqimIkL2J43bVI0DfFhgHj?=
 =?us-ascii?Q?g+a670EKfAAV+/KmgsdVsFh8zLRRRjupJjIyBVObXLHyIQjpv+5enqL07dFM?=
 =?us-ascii?Q?6SOwvLiAiv/A/blT0uDKRVcUT1LeKW0Apijy6plIWZT7IGMeN3RrPuEfMxQD?=
 =?us-ascii?Q?/JyhCrOIkDHtJwDlq02pr+lPlFCAijWw24kIFDI3hRJ+0e6nZcPZ8qErOMnU?=
 =?us-ascii?Q?Cm2s66FY60H4XlTNkMWCoGU8RiG7gKpQ/D3wyN4+9+9DyMO8KuSBbaZHVhHc?=
 =?us-ascii?Q?s4ZBNrCNlKnbe5Bu4NvYwCnNEp2nqETPenIYYeoMgnLjFIh6HZdRLKn2IvDS?=
 =?us-ascii?Q?sNNq3jBzyPt9QaOliZ26NAziVTtXSh33fAcByo413DCFxbWsUkXIYgNNbbJ1?=
 =?us-ascii?Q?Hoe1SuI1RyquQldeqz9OnprPt/jVmyb4LWQf4eRzyQkTg+5qb0Q+EiZS9J3e?=
 =?us-ascii?Q?5mM8qC0I1du0zHcnp/C+Y/EPcYFSnwteOmDa9kVBNXvo1GwSsnyorBCXGTDL?=
 =?us-ascii?Q?4a0KeTkfLLyU1kJb/pII/EqhOlDJzA1D5teapfimXQTbNIkgqLyYKhjeLYA2?=
 =?us-ascii?Q?wYi1XpXfxESNZVfJTHx67RPVxpjN5w++utevoADqDIeU9xKfVoo4bYkWzbSf?=
 =?us-ascii?Q?Zcvp/UB3qv8AgLBU3UmSzlcmoncoYwzl7oW7W1i7Om3JB8f4AxGEHwxwhoZL?=
 =?us-ascii?Q?yX9g8FSPCkreiGfoTeUavweybPOQUCcjbj4toDv3V2zvCGybJ8MjCf/bCI9S?=
 =?us-ascii?Q?PKfQKY2ArL8tBoH2iVOIIYHpyt52x6GD0Kixvd+LRZo6OLZGf1x3ZWORin4s?=
 =?us-ascii?Q?bGoi/36GTjb76sXDwexvEeY+bUe31FfYKRUKUfcAVcNkz3etOsJB3iQVxI9c?=
 =?us-ascii?Q?dYBP4FSdwncZR/cy3CeZgy2bc04FCDIN1qjKYfiVuXN66Fmg7LYM5+3PLT5K?=
 =?us-ascii?Q?sEjWJ/VgF0eiIZDW4Lts4E//gxHmjQefJWodLq2aeS3Jja+HxEjuTa5c4sH0?=
 =?us-ascii?Q?ngajf3EDNhrTKdK7g9Fxnq+uRldb3P3TEoTC0a+IdQ58MhlN7aaBF9XmkxgV?=
 =?us-ascii?Q?Glhw6rOQHRJ7sGrDnKw5SRvZHPXT45PmalH5ExAV1GwMn6ydYkQO1RyipB9q?=
 =?us-ascii?Q?8S02eGMixenwnhdB5prJrqL5U0jLGXC4GFIPj7vOTmLGCF6zb5TFKQFd7F9W?=
 =?us-ascii?Q?VcYYKjQtKKCp+NddYtSFMC+HCa+X1/ge03ypGAZK1jLchIqpryTMn68gXLGk?=
 =?us-ascii?Q?5IN9Ke9ckEmDyjzzR40SzaRjFKWV6zQHUZcTiIecDXAt1aTmSeIMQ89L4U+m?=
 =?us-ascii?Q?Ofv6+dllL2kpBFu9JIi4A4Og5SGMUsPZmLEExddfEZRxveKy7q5ZQWu2KjaH?=
 =?us-ascii?Q?JdN/+bpFPrKAHYgi839LIvNPu1bdYlk/ytfibzvBUoJGpm7jlLo5PV3DY4gW?=
 =?us-ascii?Q?1sGfP+UK3aPagoO+OwGtknFMuriPsZUNUMpqPpXZ836fWvmXkvzdR/ZNf8GV?=
 =?us-ascii?Q?Pls+1mbNxLZa6AtT0X76U7VPfUdAOzw=3D?=
X-Exchange-RoutingPolicyChecked: kNAFO8NmFb1MwKHp7zbJq3c2QjvMrel33C+pwfKfEcG7cR4VrznbnzfsZFLtYLAjEoGdGXUa0dtaoFvRRcLYcYkQWjE5dUcGYRzvyaLYXZ5TsXD5NBq2KD10kKb3Zl3otUS7r1uee0w2Ey842Ou26RfL9RF63sJtkxGkBwmfrsPTjltfZWbEeNSkP05lQCkJxrK8abujKoFwP5o2gropu3x0OOrGfoFNY5bXzJjKJt5woP9y6UjF4xSLVaq0rDx+UiF/JHpL5nk9twCSXkw47YBC4NcpWcr6EUUHOTyHEkPZZwwcOBPDWctd6BjCDQ7JxSko3m6qDE1Q1UhnwF6qUg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 670ee010-cc77-462a-ec25-08df56207447
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:15:50.0948 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SKpto4NXRWvSLs/7v/SFdgGll25EdkfA/kVPetMht900zbrpxcZs21cXVUqJUufjgdZ1Mqcayc11iPld6MGzhvrVmV6osEbBQ5ivFAaXfBw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8600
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

On Tue, Dec 08, 2026 at 08:01:46AM +0000, Anurag Mandal wrote:
> When the package has no section of the requested
> type, _xlt_kb_get() returns NULL without freeing
> the key builder it has allocated.
> 
> Free it before returning.
> 
> Bugzilla ID: 2114
> Fixes: 0cbacf60dce7 ("net/ice/base: init XLT key builder for parser")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ice/base/ice_xlt_kb.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/intel/ice/base/ice_xlt_kb.c b/drivers/net/intel/ice/base/ice_xlt_kb.c
> index 0d5a510384..bea05c8e4d 100644
> --- a/drivers/net/intel/ice/base/ice_xlt_kb.c
> +++ b/drivers/net/intel/ice/base/ice_xlt_kb.c
> @@ -144,6 +144,7 @@ static struct ice_xlt_kb *_xlt_kb_get(struct ice_hw *hw, u32 sect_type)
>  	if (!data) {
>  		ice_debug(hw, ICE_DBG_PARSER, "failed to find section type %d.\n",
>  			  sect_type);
> +		ice_free(hw, kb);
>  		return NULL;
>  	}
>  
This fix would be better done through a base code update. Please drop from
any new revisions of this set.

/Bruce
