Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A54C606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DSmOenTZ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D54FA40695;
	Tue,  8 Dec 2026 17:15:44 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 932C54028B;
 Tue,  8 Dec 2026 17:15:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796746543; x=1828282543;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=uRSwBJHmmU5BmvUPWsuKxpHOaywLjmwyLfcebDGXHAw=;
 b=DSmOenTZV6j1Ca3Gsj2oWlYE4YTrIdKrDrM+ST8Kmol/GPsHaw/RA3RE
 JLvtBepWJjkE+zfhukB9kIsRObxAB6dTLwuoNd5u6bZ2hlBzG+NTEhI8h
 w9tqDLBo4TCnlxq5c4I06rgIZfWFF4oi2boT9S28RBh3RlXMkR9RGTu29
 xQhKPeUeXhcwyGyQ4rjT1MPyi0c4geBcYQvh7VwA1sMyY16VLoz9JsXKk
 ohx/YTTRJG/ZPIPOqTXHzDTocnOgEMS3TgYuwEaBBv28sXT7QRBMsKeue
 8ZOyXmaxRy6wwOAYQsvCGkxs+uIOcIMAU9RVWx75LQxLqYZb4ABDpZoyE w==;
X-CSE-ConnectionGUID: 8x6mJ0GBT3GXYOvJK5ynpg==
X-CSE-MsgGUID: +bPCS6M1TwWERBLB603lQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5634647"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5634647"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:15:41 -0800
X-CSE-ConnectionGUID: iC9ii4zJSxaTHasTRyI9Ag==
X-CSE-MsgGUID: YQ+1rajxT7SwjsW60pfBEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14785251"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:15:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:15:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:15:40 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.11)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:15:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bfePXXoahZ70UEnwu0ZOvtOhvZGhqsFOODNFblouFokpDEPRAitKnDqa5b2CxBNpJ7SAKHlmxwl865Iv0t7w4KeU+6c8tRnhiCIEelSnNvJpgid6YkgpQP8o+LKAbCYrt3Zx6ZVg8ozSjLHp1Ne4G1Vw/2p03i/rCLBzK6ScI4up7ygnTFf11bK6UKCPgSZyNPf6eggWtRt24sjYgJwdxuttcU/c/rWfKLEwCnNZIC9uLVIQBV+XdiNKXQtrlUo5i00HmJppsuzAUpglEuydPNumzuhrABC0LFesgI2MipxV1xCoY6YTUtkj96D1zyuhmnuQM/wsaumso4MpF1/UBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uRSwBJHmmU5BmvUPWsuKxpHOaywLjmwyLfcebDGXHAw=;
 b=ONNxqfKteo6jOg8+EqslG7lHWbRSKBV/YrcAv77S8wF2u2cfKZx3E+JmwarAYnaFYPBXjyWnOBgd4vfoTeE5826JprFotRpuL5hr9muS9CgmkL+rQjNCqrkgdd0IAmxMiTU6tM09lZGnfFoRw3KZXKkjbrBzZyJ6eHZtyLViKcntilMZuqAmK0cQj26dqtWJokPNz45OUcbE9rfeiMadfwhwHtnJ2Weoo4A1rJ0qXf0aA8ztVFqCmGGBKQIVcNNL8P940yIIp6MnFO2G/8Hf8DiVXdpQS7pcq9zf2aPqmhGKSFktbwf0K383IA0IzBlM7nuVcERG8QjpUJXOuwYOVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by IA1PR11MB6419.namprd11.prod.outlook.com (2603:10b6:208:3a9::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:15:36 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:15:36 +0000
Date: Tue, 8 Dec 2026 16:15:31 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Artem Novikov <naa@amicon.ru>
CC: <dev@dpdk.org>, Wenzhuo Lu <wenzhuo.lu@intel.com>, <stable@dpdk.org>,
 <rrv@amicon.ru>
Subject: Re: [PATCH] net/i40e: remove dead code in TM node parameter check
Message-ID: <axgtIw0xUEYxC6bJ@bricha3-mobl1.ger.corp.intel.com>
References: <20261203151456.1857389-1-naa@amicon.ru>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203151456.1857389-1-naa@amicon.ru>
X-ClientProxiedBy: DUZP191CA0004.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f9::23) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|IA1PR11MB6419:EE_
X-MS-Office365-Filtering-Correlation-Id: 57428955-eddd-481b-7be8-08df55467e07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: moCFLQ2CVy15/cmNtcwu5UeOcvvTBFgQ1fGltHlf/HMrQCxwqbT5niCteUkoC9X/UXt/9D2F77vcaMT4wpSbOf/TwMTQrkacjaQISEZj4aBL+xn8t6KPZ1936n2PLzCIzcAZopRtddqgJi2Qkw1od2XcEZdJzK5fjf1W+AimowGYgyAa9oxcGTtDDlJCWHAEyQHrc79nmogntW0hD0mANU/7iw4qDwhJgtehRxjWHBPWBFFtVPZn7PZvUCE0+CMOIZZ8UrwQ5DOWhQX46DIXsxF9NonHFxM9XoYG8KGlrKkeWcE9oJ4aiVVip1rrXBtxhXN1YEby+yGhS5qubazEjjqtm5okNAwKHIIyrJiz6kMK+3zSFQQ+RNJe33G7ReB4yzhHwXBazbyB1ei7PWGO9bul9XxM/sthONw6rakLn6rGdUfZkLAAGni1YWHtSlkonDcXeZtEuQB5BZD3ih6ji/KrDXG3gHsQr3vBcEeuhfiTtTaFU8p0Q8ltAsYdYIWmSzu+dShqj1g/OG5+A4WTboAgT6NXnAfBuYNJKY42NEOssx3q5gYyyRv6fYWrP8JcwQNQZcJf4FW1xB/halCS52DSnibMzRweExVZoq+SVd517IhrXl+kqVClCAFTybjx07nrjmzdU5D+YmpDPO/sst6qLkRvjAwbgBxou+nqbxY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SMs1Y4zcuABpRGsI1z06tSr1Yplsgene6AIHdMRvaHAIAJARFqu09lVGq8h1?=
 =?us-ascii?Q?KJcOphA0GqStu74pv97gNMf9M4oKZUlAMgHjuDwKBKKNEvZo3vK6td7VFt/h?=
 =?us-ascii?Q?5ce76UT7CbJAoT4WAwIOdDLT9WPiPIZJwaa3lykTT5yOQF1WN7drxe4bdbcT?=
 =?us-ascii?Q?2AdUMCP4u61woCx+d8jzmoKXzZzLwI4K4n0v1IVMlh3kwhQ86uqX+dnwpHG6?=
 =?us-ascii?Q?6AUq0QmdEqAdAbB6v5O9fsPJ4TJ4Ci4fwmrRQ9340OpBulyBHQH6DaS7Uo0v?=
 =?us-ascii?Q?BsxZeErdxFv59udYGYQxx3oHXfMyCI4r2KxVoXwGNH6njrOrMHZ7G9lj+CfJ?=
 =?us-ascii?Q?paF4r1OnKEgv4MdXIKOo/JlKkCInfBVH7pAt45e0JxQZ7YOxjHv/o4AESKIt?=
 =?us-ascii?Q?2SHlw0PNFhK8HE+uMEixuferkfCdGxMEHXNLOEtgdpeHl4xFPnMaxTuYPd3H?=
 =?us-ascii?Q?jD4DdHYWOieUG/qryUlgG3K3hSClSixLG4cZvSma295tmdJfPUBbU7zA1aFL?=
 =?us-ascii?Q?2CzZ65abvrLHgAXA71STkpIZcmMdEiNAILFc9KuR/nQoIGKsHBmjetQvr4Z7?=
 =?us-ascii?Q?8Is4WcZPklOQNUdpZRIf3v0dTNVKHcSukwGnw3FOtTxQYhhVDij7U/iywetW?=
 =?us-ascii?Q?+nVR3Q9dieRmkYRCapimSrcqrjhZreNqj0dQS+cR1urQlYrT8e0V1Caps3h0?=
 =?us-ascii?Q?EQWK7RLsvjzDmGJvxbhIDucqHA5/HBGrqdOHcWHqK5UpstSmNEU/cDPkC+KI?=
 =?us-ascii?Q?aCa9gBsc8Dl9o6t+VuW5FH67NEBX3ynhGYwrZXTVklVIfPPFJt74IVyHYJ2g?=
 =?us-ascii?Q?5GlW8Z/Nkv/EFnUL1ZqV9cML1H2DuiLyAAcHEN2U2Cq2ACLMN3sDNL5qJyu/?=
 =?us-ascii?Q?9m/sjEUhwKhrAzf7ItLiUHPss8rsA8GOPVymyDz6O+ULKRWHLHaZS+PjsBzX?=
 =?us-ascii?Q?8tDyI8xqxBjTVgCNBZUBy7uIzSP70xYU72ns0s0T4A/j8P8QwE+uoObZvTjr?=
 =?us-ascii?Q?J7aygk/yiiRu7hRwuiSBetapMLDtVLnnivBDKW6q4n8ntaRiLO0fNXJxLZfw?=
 =?us-ascii?Q?SWob8J7K1hFOOas8IClaG+YrBJPRPECljcV5l/s9zomAKUYDQgJnvOjywATc?=
 =?us-ascii?Q?gEd7MuCfr04r41pYMhPzPNkdxQR3r0juqkIStttU/+pKZTGHHRB0C7eZCtmd?=
 =?us-ascii?Q?kdT4AsMPduk4pF1jQLWK+DZZSFT9P4AJnEqlDPMYod4OQCX9HaijYIdOMOIt?=
 =?us-ascii?Q?kULBNiWjInTyPmvuk83E38w9dnn+d12HmupoJu2HCjZlhqO7dgjQyvkONf0w?=
 =?us-ascii?Q?d5Uxnt36PnWrD3qWiNXDkMOQO7bjBrSXsWbBU1YXWsfa3IsOSmv9r8egzaGK?=
 =?us-ascii?Q?WLerH8KjGs/jhql+HVjhWzCe1NyYjF2mFTYllR/wYVMZ6p1a/IlYXczPE4aE?=
 =?us-ascii?Q?50+QzC4NZ3DSOaRIer9Yaucusbd87v/ks3fJp3QEhjTGuzq9CdOwtBwyVENh?=
 =?us-ascii?Q?9xNUfOMLgVf3KTaZIzyqWg5iIHSB4Eg1HQDn79WY/NBnwq6OoU8T4vp5/HZf?=
 =?us-ascii?Q?ZMq2pZmRGNcSqCrfqCbaYLLuP0/GY0IGUZ0TmEPMyVzaewZWri4/EV6heqVb?=
 =?us-ascii?Q?sOO5aXlOo65mXN2MA1UNAk8ry8U8RlNyMAWsAxkREz1xiR2nxRSCsSCiwO1g?=
 =?us-ascii?Q?zAhgN9qN0D6zMm4cf9OgV/ddp6TrnZcA2ijbxCPT5fkeUONY+Ah2/pKsTrM+?=
 =?us-ascii?Q?4fWxaRme3cLDqgIDDVXaxMBNbM2yvnM=3D?=
X-Exchange-RoutingPolicyChecked: Xdu7pKbC/Ec3k/YFuFcNmEX1RswYx8WihfkWXvssp8pGtKb33m9FQvFXNQamW9UNwefuLTVFXXAirMeadwNfLM3oR40Z04kEIu4xLmiPFIZIFcBy3ZiNPSi7TSEYfcw6jgkcp4CqYPPmb7pcLaAmvCwQ4GaQRx/7kBPP7oA2mBqvFxU0JvwVsR4xqLZU80IJ7pTp3+RZ3Sip65BoVyaqlTpBS72soy4zBMgPEcTLyzMR7niFmMUX4Cs9gAOqUEHtIfI88Ji0bjurTbA+VtHcAhAk6cKQwXpV0YKl5E171N6DR2HHbZAB6T0ukK/iGMHeXalR5QaArmDZWiXgMvrzvg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57428955-eddd-481b-7be8-08df55467e07
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:15:36.2115 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X35OxD6dJaP40O99noyoGYtpepf14SZmCS4BRRD9K1esHjaXbAOZ353IV6O+EqoIVbX9ma65Twqg9eLwqN4ao4IV6t6P5l+wDiTIuQBk7w8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6419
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

On Thu, Dec 03, 2026 at 06:14:56PM +0300, Artem Novikov wrote:
> The non-leaf node parameter validation rejects any non-NULL
> wfq_weight_mode pointer because WFQ is not supported.
> 
> A later branch checks the same pointer again before dereferencing it.
> This branch cannot be reached because every non-NULL pointer has
> already caused the function to return.
> 
> Remove the unreachable check. This does not change the accepted input
> or error handling.
> 
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
> 
> Fixes: 03a249b62bbd ("net/i40e: support adding TM node")
> Cc: stable@dpdk.org
> Signed-off-by: Artem Novikov <naa@amicon.ru>
> ---
>  drivers/net/intel/i40e/i40e_tm.c | 6 ------
>  1 file changed, 6 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

Applied to dpdk-next-net-intel.
/Bruce
