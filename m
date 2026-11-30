Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C1C606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AdPQK/rC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DEE7F40288;
	Mon, 30 Nov 2026 10:14:34 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by mails.dpdk.org (Postfix) with ESMTPS id 6795F40288
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:14:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030074; x=1827566074;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=sNLYwgC6eVX/O0l9MO1y44qhk6YNtJFVOMWXdMB6G+E=;
 b=AdPQK/rCxGLwvWUsrJVvZBDzbS/WPcunUbEwx+qzm4bXXXP2ED8Rci8L
 SJaCE/2ifDDS7FvGgULXkkSfubDnYrEJpTmwCtOKdkBySWg3329oRifuh
 Zv9FkH7MAeU04Zyiur0mrKbVi84hegjQGapnYsCOLKMRt3BF2LfHNMc9+
 FMzjuEt5gakQKF/a3FiZY2QkJT7+MitYDb4/hzqLDBxeZBD/X6wwOGQPd
 IINE3M9kYGZzwZO5oSeyIRY04DOiCn9/wWI3QJYBleh9vlJS/punSf3eF
 LsdPLTV6cZgk688z5LotW7r8G3+vkZBDfkp/7uxcdKhmXUY9CJN4FEtuK A==;
X-CSE-ConnectionGUID: lvJKc/wuRpaQDM4q7iVTCA==
X-CSE-MsgGUID: ycllh4JfQ16r5tDSBnz57g==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4850074"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4850074"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:14:32 -0800
X-CSE-ConnectionGUID: M7Bi+495SPe4DRlrlM8Hng==
X-CSE-MsgGUID: 0CLe24+0RxCSRZ1UgIY4ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13190115"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:14:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:14:31 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:14:31 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:14:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vSQ2u7vAsJ293O5ZBLr3cHVwby6D90S29JHxgC/uegCeZknsTF+ggWhEx+a6+z/buVyR5Mz0W/C+CXU5cQPykT/dMYtEvlASzY2vCv5PfLdBayx/AkWY8DEt5XzhawxPaKOp/ROmO/JLb6WMIm+HIaHHlx3TE/38MCKBkCg0x7oJYJZ22lnCFmmmDzNHD76jv/qZ58Hvms57mhOZtuHAeCMtgY4tRKjAw/JWht0zC5StM1oGkMCOOErakCv27NtUKdcvXv5gxZaV1/I/jw7PEDjhqvAEuHAwpPmv5zMuXUEiWXA0Jl1ynDboY7eChKZNgULzBtScQBzaNJ73DQJnPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sNLYwgC6eVX/O0l9MO1y44qhk6YNtJFVOMWXdMB6G+E=;
 b=c+NasVd6hWJRDSCeVT44WRtpZe3iSIeqSWWWYhGp7DWjpU/I84Y1Ozri1wVnDw3Dpxib9xZe/w5KmCxyH7Zayjl1VR6zKo4CesONumzI3GzQpSfawZgeecj0ayczlK5THxjb9kn5wVAzK23v6MFXek9J0ama284boQupheYlhXdswi4B5Bpg7Ohi4ShR2S69kVbrwCSDSWNo3xMAGZ56mg7Y78+Tw7Az/vLzpS32n05tke7fZ5NY2BQf7UbPZHHG1Dvxo7RVzeGQ4BklGTjexqTelx4b05j9a3DKFVj26qa8jdhKpgf7+uvejjFb2QSas10keixOfBE8r+OQuOdowA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS3PR11MB9793.namprd11.prod.outlook.com (2603:10b6:8:363::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:14:29 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:14:28 +0000
Date: Mon, 30 Nov 2026 09:14:24 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Anatoly Burakov <anatoly.burakov@intel.com>, "Vladimir
 Medvedkin" <vladimir.medvedkin@intel.com>
Subject: Re: [PATCH 21/37] net/ixgbe: disable unreachable code check
Message-ID: <aw0-cLP7Y2v2pnFa@bricha3-mobl1.ger.corp.intel.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-22-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002752.2342213-22-stephen@networkplumber.org>
X-ClientProxiedBy: DUZPR01CA0130.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::25) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS3PR11MB9793:EE_
X-MS-Office365-Filtering-Correlation-Id: 491d2658-8512-4051-894d-08df4ec25612
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: PTdIqPb23zdXg8rjdY/ufCjKYT7QtJJ0hStwSRi0/M5q9MKq0Fyt6A0EExvtN6mLk4KxMvB9o96bVGJaEcvojcKCu/fybmlfh/2pzXuz2Av2CLtnW97ekF3Is3oSsdSXCAMxjiOJ0PmrrfezWKdHavB80LYfnooovdNRVme+w6G/BgT6OaE/8XhQ2m27E4Ig3BgTByT7cGCN2C437wxt1Y0nudHGzO7j/MnZ0M5IJeKxJklOvRBtqmRP6vGC4X9XedwWM3Mq3rOsvuTvmI7RVjkrsOv/jm79KuyNtjLqbqqsqNg6ZS+cWELSIzsKKzgPpiX+YHY+H/Jakf3/UKLZjDgVVvXwnGO+ztXCLpI7Ss6LHxQEZA2BVubsbDwNGzVo8s9PG9f+rNBXJpGsPYzx4I/zdd5nFNZqmuT3i2nuLTquREt01bo+Yy4HKyWkOaaFIxGUX9wyoufEFOrwLBFvU+8xWEfAvdZeqOxaV9EBbBRIw9mwccZz2Wjegx40HZWL2/FTzEP6ZH0QUjRSMA9n5J/OTD+aWzS45PITi4aW5SGmTUm2/7L2jAgin9IS8iOCF5OV+KKvBdyk7t4VSZIlyx7XoG4lJY0vX9NtNMBJBV5E0P9Nkhe3iWdMT+1l3x4bFW5nZR3tCJj134UQuIt7XQMlwS1aVXCeX0Pks8DrPGY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?y/+offP1fF+QlprewDCbLrloUbkjw6eS3iVZX5haB/EEa6C11YHK1erwv7QW?=
 =?us-ascii?Q?XLcWh2IOkv/pJGBeSKkPXcRC3+iGY2toEQKHJNYHZpBgcrQr12HfXhCCT/QV?=
 =?us-ascii?Q?Wz2E0dOu0GpVfbOd0ftLh+9r6RUUyhTFH63jvxJpvQ/iCbyVzq30G5TcGWPq?=
 =?us-ascii?Q?WLG6WLEZXB+cNfIqsWUpCMofKMufOzf6HYthoXgSzallwNLpXU494qIdarr6?=
 =?us-ascii?Q?DNU/JvyFsBY8HpFqXbvNcoR2OdcDFNiEZjQnBXMiSQuMoZfTaNIahX0X5SY5?=
 =?us-ascii?Q?JZOXef+F9DAt+JAvC6Bp5CrHQXTgH4aZv7jJ5ptN6P8PCE2mGMqsS4Oa1fdt?=
 =?us-ascii?Q?x7CVg8mcPMjdtyYx3Gs1elCTMVWuVmGJpm+gtRezETdopGALYxavmCtEukkR?=
 =?us-ascii?Q?gr3WcakgNU/MoSbiWhFoSMEXqYKKJ7Z6fZBgXhyiXs5iwZfP6/dKg+eeF2b/?=
 =?us-ascii?Q?y6TDQqg/vqI4+Sgam0YXEWz9Id3bk49fUsfgAwH0VtIzmx87XYAuL5vfvBYL?=
 =?us-ascii?Q?y18QT0IwfFFSSRKR1WmYwSx6/LkBkQloZeemyWxN7mlil74MXHKHRnft8Dqj?=
 =?us-ascii?Q?CtDmZ0dWRnmMLMwEwdcdG+CDA691fsELoJovdcVQIVIWWWfLg44WPl8W8JMD?=
 =?us-ascii?Q?sTi7a5b77ngGoCeNZwppQVsKhvJTLSXwpL1HFNO3gav+MJy3lGSPMWr3ldAn?=
 =?us-ascii?Q?G7AAH9C1wGxKK6aQgu2nh4Rc7qf0VlvU1VyWlTtgpZ66SeFSxG2ysw5PcYEq?=
 =?us-ascii?Q?sTu47Yk/Nhgw9pOZ+N1vE48pzumO7A02B1sdR43K9ALGFTBRHqItseBfpFgX?=
 =?us-ascii?Q?x9wRwICsiGYdHAxsdH9xLSdFOBnnGsDw9VbKiQF5PJEoAEgP9/HudLUkh/I5?=
 =?us-ascii?Q?Jjje/jnEzH6z5VSFQAIqZ2HjeDUKm8SDMIS8LJzdj+oWcSIIyukjYeb5HhCf?=
 =?us-ascii?Q?+1xhmNkfbIkR+I1PXd04Sl9OrGw6FmFiD7H35tLYQCzGy2w3qSUQUumvT7M1?=
 =?us-ascii?Q?ejMipAB03XqroXmUs7NNm9zwoQzpoVIhDvht75g3zybAzY49ZSxbUhm695j9?=
 =?us-ascii?Q?xo5A/OZVadBHgO6Vd/vyrpeDH+hwRznzmDfFMHiLEhG1ZC+opXqzdth2d3sw?=
 =?us-ascii?Q?wVNgybABr1u6HTOdQnpAKSYz3o5Jl/ItnutT5dCytp+7URoBLDnS8jXxcp2c?=
 =?us-ascii?Q?hO2/Xbhb0XX3GaTKwv2OKyheutHo8L8/4/QMExIvWmMbWznMwNBrEHc26FqJ?=
 =?us-ascii?Q?rt2cMdjQUm5tfUCJpm2lyiF79FJZLal8vVtgpOPLHaWT5kZT8GY7agHEs4O3?=
 =?us-ascii?Q?ybAksgBYWn8SX63heAZ70hJFOqWy0H5zDSzrO5Oo9q7JImGJ+Hh6wc1PboEH?=
 =?us-ascii?Q?oxb7iyrGl+tW6DR8uC3XVOgXY9oXUXvrV4ych1qG5+jAepSKCbhCu9p3R2pi?=
 =?us-ascii?Q?Z66LFTZ/wsHxUSCpefKvY3ya2pSMwXT6vkNDvWjRZxiYYL7+0gVWOVWZeIOi?=
 =?us-ascii?Q?ELnd61PmClT7LWxGcc+vP5dPQb8D+nk5Ohq3qRjo2s0+fCnY8GBsYuX7wTSM?=
 =?us-ascii?Q?16mscH+uDflE3a/3VEK6lAyInAv3nbXVJ/gHldC7sF5kuXazNDYNcoEA6RIw?=
 =?us-ascii?Q?AURr+o9Nuj2IliJt0FgOrbOQ1nw1LojU6O+eMwpPCnUYwyniZVotp+u6S34d?=
 =?us-ascii?Q?rTjAJS5VdP3IJ84jbH/QzPR59CiXXEBVGN87qskjcx/xmTN9yOwYIJgSuZjp?=
 =?us-ascii?Q?jRHq3FMJD6KF7V/EuTVpMafPWP8tgQc=3D?=
X-Exchange-RoutingPolicyChecked: JD4ejFM0ogBIl0wjUehNhED8y6Yblzf8+l60IdSUEMy2FykxYT+S0JOxQ3pctlLWS9zSAATjbHFfaNrwVJFAaBPAHDkkgJGh9+3+x7W7dc+DUnnJSW/wWW2Lb+ENd93Cd/Barh9tRoqLhPnA9GjwbvpLzDZEIGheLezKXjaYxG4dhIn1BdTcF6IDewLt2MBeS0T4QuycMeB5XFY9DaVgH01jOaQSxh/SEz5CAAwBoCWOBwERVXZ9CwPLZ+5vovBH4SXh0YcfH0KZ4RIKwHsz9PdHOgAzg3HilUZ+8Tvb1YVXkuSis2TnV2ZltjXkrEKxrEbvMUbheY9fLhP7iuTtrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 491d2658-8512-4051-894d-08df4ec25612
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:14:28.5707 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /gDi8Gaq68KnegfM7tv8yE1SW8K3LmLueeGxtbWK17puBWmdHhC5BxAcOh79GXQs+OLLB1oQL+MTTMwAXqcGllyjZkvx0wctGQYu04fm3AQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9793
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

On Sun, Nov 29, 2026 at 04:27:06PM -0800, Stephen Hemminger wrote:
> There is unreachable code in the base/ files imported from the
> vendor. Disable the check for the base code only, using
> base_cflags, so the driver's own sources are still checked.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  drivers/net/intel/ixgbe/meson.build | 3 +++
>  1 file changed, 3 insertions(+)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
