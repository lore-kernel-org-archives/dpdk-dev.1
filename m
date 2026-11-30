Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD94606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bFoAeykE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 24A6D40288;
	Mon, 30 Nov 2026 10:13:55 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by mails.dpdk.org (Postfix) with ESMTPS id A6BC240279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:13:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030034; x=1827566034;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=KGfYHkLp41Qt6EQCPf8IXqqyyxomyu4OyOA7SFe40pI=;
 b=bFoAeykEz3OE85fKAVA+dweFz/Jot6qliyPGUAbeW7mRJc+TEg/eFges
 TaJAhmNPpCJUbbVBRQNUUpaT+61DCtWh/yq6oD6TNLsvtDlKStE0MmkR2
 RuNSr84mx6kg6OVKEmZrAxbkY0DTO2KOJPSHQmgVyJB3SZr/vykdOB3NV
 SddexPf2zSnyaQVH0cCBcUYrJxRwNXfoLBmuuer/TeixX+5NAkF1zN6jh
 MBwEmy+IW/j/pfHBupzb43mIDe8folE53wKN1sqs7Sfq/l5i77RO9UpKu
 jDoEBt0twXTU7YHLkkrboXLyEvJB55wC9LGKzRXy3JfDSOAa0ub2Qg/ES Q==;
X-CSE-ConnectionGUID: Bi4bs7t3T/KNWl5pMHVQ2w==
X-CSE-MsgGUID: elVBTcirRSyoPDeaMYjynw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4901813"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4901813"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:13:52 -0800
X-CSE-ConnectionGUID: XLtWAgn5Q4qD8iHATSnvmA==
X-CSE-MsgGUID: fm/6ppb8S8GkhLBjOKmMPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12918838"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:13:52 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:13:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:13:51 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.33) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:13:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X0advepdXiYshSGKww6hHRLuALHsth6UedA6nlDUFYuYiHI3gQDZsdsZHF2A8exSIOtclNrrPuABsnU61kI6ZxJRXv4OGTmiHMRAJxr2PeSfzvtJ4lnLW0P65ixBdi547YUBED92IPifpoMaiImpxjZpCYp1htGB+MzKxg7j4/gcAD0TnPsLfu33T1iIpHtyj0a4wBfVlHKlkaZTDR3TMEPAKqnuIeFca9vAQcERGxwr5WEAO8+TnGChBM5xmeBmvhpfgI1dYkFAaBtoIHO4bKDv76SWnKueAuks1Jp+j5p8hX2uQPKrhyEHpdRGwf3Wsn1N44BL/fV3PoevYzcX9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KGfYHkLp41Qt6EQCPf8IXqqyyxomyu4OyOA7SFe40pI=;
 b=ZQF8s7cee9HHGNZR51CfbhH6EgmMaY87ERSbh12Eu8+12A9idqSoi8jx85ediBxfPr2VZSV1ceUzCuoHF0uIpsS69c2Sg+V0eJo8NDLtR63MByxk8+1i1lyjvr9WaN/4xb7KTql7BIS8wwnYl0oZUEO8dTiNaGiSosdMFDdXwYV3i0XOSXCtdJDW3vO4HUlEVaRk+fgDSPIKm1PUr5y1xPNR5J4/MGA+8HOljBWdjSrZ8XkcUjyBE2uzEssxcoaijGzhdMDfo0esxA5j7WmeNLTPhou1I+lCxjS4DwHQ0q3gbT7jyyvZMMCbjytyKKAaIb+6Rh7tqYihoZ+8Puav1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS3PR11MB9793.namprd11.prod.outlook.com (2603:10b6:8:363::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:13:49 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:13:49 +0000
Date: Mon, 30 Nov 2026 09:13:45 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>
Subject: Re: [PATCH 04/37] eal: silence unreachable code in version string
Message-ID: <aw0-SU2H8QezN4eP@bricha3-mobl1.ger.corp.intel.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-5-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002752.2342213-5-stephen@networkplumber.org>
X-ClientProxiedBy: DU7P195CA0019.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:54d::32) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS3PR11MB9793:EE_
X-MS-Office365-Filtering-Correlation-Id: d866cb3e-9a5c-4359-7601-08df4ec23ef2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: iRzX95bAMXSOjD0+c2l8ZIyedWXh0y6PlqOBmrZxCbtF5pGYUBU/WhJtzalrxGQZua2tcuJ/GkI3ShFNGD3JWQT3BSHeQtlCYb5Ee3JBqko4M60c9/N54RGnYs6M94ci2ZbGY0sQx2xR2aFwhRrU8kk52KGEdYKt1bwT6zHqdMFpqlojB6dRS5QTUtuOIrWRLuW/gp8Vdo2VPnwC9gIqWlBmm36a9PzIyEDm0mY2SoqVIgEnAtIj/HEvpKEnVCEz6WdRZ/zu06d8+t1y9XwSwJx3mc2UwxCG4ZALLqIRmmfp3+ewLqGiHOzsRntVLj414k1wuLU+WlWo238POAVtQcs0KcEz7pyaC8pk/GyUmR2eZK0q86jsNH+bWmvMEbKU2UEwgmT2bzH0AF0WfGPTU+HRqO68Vt7D67p+KMK/6ahU21Z+0+CXoHLSz+MPh9mbgh+6AVqb1BiMrCkN/USOIqSj5sz4Jpy/KvqCou7LiCvL7gkGb41Z2nkAUz9DU7Z5JcKbYg/ZVOo74etwp+Mpu9yXaxmEh+T2WemF8RXiooRnFfIxoXWDbNc3JmFgMXECy818kSUeHOUSrZw340glyvzuaFhcLSPkMV30V+/7iBSpdVKS3Ml3VGmZOpFhEGcICgshKSV5S/hBWtUjjA3pkmsHHkOeZwmEXa46cfae1QI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tLaIXmWUiYnShs0gQx5ZTRvtl4zn2mSCKs0rPFiJ8uEUglyixfRVJXBnPIDV?=
 =?us-ascii?Q?2tsfCfhSkA4BWyFF8STZasX1YE2pT6vr+BuO7n6mPij5NAO1aMRCkOpThbsP?=
 =?us-ascii?Q?VYf/HrrLNvZuHBPwqzgFPNwT58Edysn+tFJyHXOQjly0h+BqEVjV5mDVMBDP?=
 =?us-ascii?Q?adO2PXIdXXUNN3ReYS1rl6JSq+DKtdPtMt6GrArs8fNwTQsivMlotmcxLOtr?=
 =?us-ascii?Q?QLBe6Px6IA0Y2L5CqcfW5GW1ewj7urGNTIPaF2wGhlHpg6gEnsm7CcBWE4Ll?=
 =?us-ascii?Q?7abSzTuvtkE7fYpcWdKnYgtvhECRKuKq8EIr48C5lgOQvSkStkKKvgXKsV2y?=
 =?us-ascii?Q?QsSjYvaesmZEPtr6IzDqsJzG6fI65RygbJx3UDStVMuaq91zWJplwPK3CA0O?=
 =?us-ascii?Q?BtJ1hiVJIlWMscdHFjRbUipaQn6aWSqvk6MHB/DvJhl+3SXqQEKnFm+xprDE?=
 =?us-ascii?Q?bfZpMlxheKKRY3YLAIRdf3b4h04n3E6cykh53yRuGzemjCqcjggQM8YZ+bEc?=
 =?us-ascii?Q?kdkar/Zo45H7YlJJoVM2GYaI7k1iltGxQW70iGNtxLZB+sVcYvQeizyZVvTU?=
 =?us-ascii?Q?cvtsuwUzxGi49uDWgFbpzR3GlVbDDD1E/BhfJAlNlvrEM4I1rrFrKjyHzD/m?=
 =?us-ascii?Q?gZvNrn8f01FrmAHIR7wRnA1UV3Ws/RapGFR5pGLxTfZm6c/dHGfMjO4emcVM?=
 =?us-ascii?Q?HmozwIVG1iiMjx6Dh1qQYPOk+IfqSUKQUWg25/M4S3BEkBhNvGOIDkaXv70j?=
 =?us-ascii?Q?2PFRCejj0CGCWrmdWz8sZRJLs75mMd8Eg9cQWzN2fi0Ard/HMM71lXwUpo8D?=
 =?us-ascii?Q?Ykuo6lNScsoSYZkl762LUrJ4V0B2yJxamLdRaknHhXRq+ADNIlNWmxNEMBHe?=
 =?us-ascii?Q?j0P/PxIH6oTmwxCY/t65G+aVoBxIA50l/+8jZq1UO95TJI80+eVxEoGE1U2M?=
 =?us-ascii?Q?w0CSkGnj6HyTurJj6IgWvtXjFgL5Xa6CX5YcZOu7YDv9ew7sZUN2kaCP1hGW?=
 =?us-ascii?Q?SWS8nGpYqyrJdsxPMqMF83QZWEFM2WoxzyDWVCJ2ICXP1gskO3Gwn4jeRCEu?=
 =?us-ascii?Q?l58KhlzH7vFJocA50z7IVSXtOq+CW5rkCy+r0KUKRyo0ODkZZzC2mkATpsEa?=
 =?us-ascii?Q?LO4RtGha8TbwfUlpuhf48kdgtTbOmCBLutQlPzDSpEquJX0UWMARvmcJaTS3?=
 =?us-ascii?Q?BSFJoqjrVubkdPPH9BnFliXZmiNdu8gyLkrRSbMO4mNr70Bms2ti8tLNS6tN?=
 =?us-ascii?Q?vG16c9K0vzbS0+uJyIZH+fn0PMnW58dUvvLEQ3+gKbobd0b479DwCuXUwdQM?=
 =?us-ascii?Q?QeAdEOZJ2ex6G48NeMq55QTsuncTgy8bfv6LBh4fo31Fy72bVG8O1zO4OvYe?=
 =?us-ascii?Q?79q8HjhfX+PVT5RS1XYOtfWiMye4t4uB5k6BWgy6Tx8e161W0uDH5ohGhW2n?=
 =?us-ascii?Q?VPBsbj9FMaraXTQT+U/SQeq2ybBXZ1k0CwAIbIOqTvayH/5cjNsJPgDOGlte?=
 =?us-ascii?Q?1NTeiwYpNclKRCHPG7F2pafduHLcWA5MUZzXc3mU1TuVglUtfPXxq33QtEJg?=
 =?us-ascii?Q?9TDfijyaM49SfIbuy3FOYNVCvxP0mFkITxY771u6zJbIBt79cOG07bTc5WjI?=
 =?us-ascii?Q?3B+2GU3OMqqCKt9x6jIxLlhJEASDoLlTe+3dDshtdDpF+Ez6hrZtFuXj1VCA?=
 =?us-ascii?Q?OF7LRZpdJHrUz2456C4IyLJxAa9V+zK5NZaXrJKmTri0pxT1N02XvX9y8MnN?=
 =?us-ascii?Q?4ktCubvjSaNFM8/40yc9qbsNIpvrcWg=3D?=
X-Exchange-RoutingPolicyChecked: Vnqkt8MDszmSRKZQMz51E6Opek/IgtBHZH5+R4MWR5eWx5BMVrYRYD43KLhd9aYgfBKP6HNirQbnVAWJDXAvTQOBxlSQQKtLLlKcyFtA5lOSVMH+BcsqBV8WtjIGQbQ4sL16A+VjFlCH/0BbZo2pcsRN7h/MQKLNoCj1wynAnnbks9KpxRhpMLH7oIc2y7iOxwwc2I1Wz43Z4+kd4TmWoESjNzEIMW1DaqL8XKgT5PMlkFS00RazvlYtid25V7MumgPEGu5vZumM76DCIBb90jw6ypa1JxcFGb5P4G1duycGSsYKn/kcTsZ5360i6hJw4pni0otF79JdfyD6ibGbcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d866cb3e-9a5c-4359-7601-08df4ec23ef2
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:13:49.7973 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GCjgXIhXc5Ap+FHK7WkXSL8qfBQ3oIK0y0ZBhtqXB27aIsBL+vICHZ43uCeoOj0InXe6pZDpChqSmCr4edGoy8uArRX3kbjTFzIPwYSbuFU=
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

On Sun, Nov 29, 2026 at 04:26:49PM -0800, Stephen Hemminger wrote:
> rte_version() used "strlen(RTE_VER_SUFFIX) == 0" to detect an empty
> suffix. Clang evaluates strlen of a constant string at compile time
> and then reports the other branch as unreachable code.
> 
> Use sizeof instead, which clang treats as a configuration value and
> does not warn about. Note that sizeof of a string literal includes
> the NUL terminator, so the empty string is sizeof 1 rather than 0.
> 
> Also fix the indentation of the else.
> 
> Bugzilla ID: 2135
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  lib/eal/common/rte_version.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
