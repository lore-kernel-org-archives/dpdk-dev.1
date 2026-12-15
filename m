Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2C1606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eGO906sQ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 950F040169;
	Tue, 15 Dec 2026 11:45:35 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 536A7400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 11:45:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797331534; x=1828867534;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=o/wOA1bZYpEboSb4A4YYlU+F3BAOjZh9lGWFKbDEzPQ=;
 b=eGO906sQ9cx3NY30PlNJawukh+IMIUv0hqvykMIOiHZmPBoEeMupijD7
 aHChP8cdd3Ehb30Vm//i/Vu9ZxsNU5VEU+YVeeqqpljcmfRyPr1mke4lE
 dt9TZIzAF7wY786lSBkAM7cW8PFbEKbMNomEJrN/Gvlg1OT3HNKnGAAhE
 241TnmDaGJ7ncKAG/Y2NN595rCWqiRH/YhQNL/c6NTXdzOwcVormTPwIt
 HY4BKbURQhpjkPDXSIj/s2u3Zp+nxGFJasfbJBB8yvu+r/lAoWCc+/NMf
 e9aMUSPNe9ODKgUWVRRNI+zDodz8RMvOBlZ8ihMU0Da8PWjFrtlnoEfRa A==;
X-CSE-ConnectionGUID: dWy+H+b9TwO0G+6xskXLcQ==
X-CSE-MsgGUID: Y3Y1vxuBRYS+pTpFn47b+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6403444"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6403444"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:45:33 -0800
X-CSE-ConnectionGUID: +5vm0NB2QhSpXvWsC2caAQ==
X-CSE-MsgGUID: JJTrdygKQvKspz7qCfVdeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16774222"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:45:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:45:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:45:32 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.46) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:45:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oXNcm1yrMA6tQYYI1Xtwjq5qnh7CeT3HTef10vM4uC5WUUoC5whiwta2jeqFvCXjvwmJuelrZnQUgpxhBkHx8zpwGPMtPnJyXwWjrNqX7mJGQ0MPlqNdPz16Bf2BEXmKZEO/iG5NtyrLJ5Fhus+zTvErDdffnmkqSauDbxo7N3Y1tvx34ccPTxpgVKjUaYk1hdNA4JcJg9lhGWyvjC1+GlZp4alvQSZJAC0Bnge+2rwUVeh7IyLl4Uc8vFYghXXh6so5gFHg+cOZnUR0Ulvs/LGNsTuZxGbI5I8mmD6HoAg3nUnvn7zK6LN/jdFXUM0gwlJr5mXfgYr9DAg4LFxnig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8aQ7x7nAMXTLu1B+CEN4g6d9gMs/1Alzk7Iu/osCzNE=;
 b=sz3r1UeoUYjVoBRgrnPbVVkcbo4EHb1j5hKl3vYcCxqSbl/Qe4kp5IippQ0h5hm7a1a1DJIdK4hM1KWTfONeJ3nLN6+3CrvfNLEUukbP1X4yKfuC+CJPdT5lMDO17r9Lg0t6KbkuEu3GQanVn330YjFT1GQt43HtcZHpAV4BpGP0VDXcxpkXshqw2wo0uPds5DZm8YjrDBnLcK+1tKs34Q8RDZS+m2ZNoBgwfpREiiDdYCfMdd3epwCTnSehWnX4UvN+f6q1N7p6W9OztJIAU6pTa2dWZmo1/g15nMR99jTCDwqPorhylgVlbA5IPsOfvwZNq9uTOh6xUaBHAfRkOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DSWPR11MB9931.namprd11.prod.outlook.com (2603:10b6:8:3a4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:45:24 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 10:45:23 +0000
Date: Tue, 15 Dec 2026 10:45:17 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Morten =?iso-8859-1?Q?Br=F8rup?= <mb@smartsharesystems.com>
CC: fengchengwen <fengchengwen@huawei.com>, Mingyang Wang
 <sugarbliss1206@gmail.com>, <wathsala.vithanage@arm.com>,
 <thomas@monjalon.net>, <dev@dpdk.org>, <david.marchand@redhat.com>,
 <yangxingui@huawei.com>, <olivier.matz@6wind.com>
Subject: Re: [PATCH 1/4] eal: add per-level cache line size macros
Message-ID: <ayEaPcqDXTCT4hxw@bricha3-mobl1.ger.corp.intel.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-2-sugarbliss1206@gmail.com>
 <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65B9D@smartserver.smartshare.dk>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B9D@smartserver.smartshare.dk>
X-ClientProxiedBy: DUZP250CA0023.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:5ba::12) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DSWPR11MB9931:EE_
X-MS-Office365-Filtering-Correlation-Id: 375f2b76-41e3-4c09-df86-08df5a98852d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022115727099003|261022075727099003|261026130827099003|261021130227099003|261021123027099003|261021135927099003|261022113327099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: cP6XDVaklCuLdjGdmfeTEb3w8xpqRScx4jPxnVDDKGfPqHG7VW4h9EMfraGsPSknO3GNdP1UOMOsg5+S6eqOa6o3j8XSuL79aR5yNTY16BW/7hsQQh1yvRQ0GT1YigD+ltKpOMw4FaoMQV5KMkME+x+VnALcAaFxTOL1x48yOHlufGlw6+1Da1j09u1lp9MKWTv2jxp2EVwHBAvEI5S5HpKC2gZuD7yfsKxHsi51hUVGfqXhPSxU5IBt0DW+u/rWTs7OL1RgD0w+cEDuUQBFX3I0WP4Z2coaasx2alkfZm5R3pBFN1HZicYzLnJ3FcJ7G0HsVQOdTZJXVCFY8zxvPEXo1sX3GWwXTGdHigv4mp3icoFFM2p8rEALuBfRXLrAh6/PSxRT1MIBsn3pwXfbXxkCvgHrUR2+5dcuEVmaOrGnc/sriMoIQtUksr7w9a1JT66piiBaNWkeITFpgsX1bDUpp/cFZQCh4CjXS4A66njYm9vF1QPYBAybNvxlas/aayc8JqaT0nlnMygPHZczFk0KmsPYxvflswZUw1URZRcw0zquJ2MP/Tv+ollllIo03auj2SiLoBukGfKhCCF7EL7/xKIT3I4A2rtYfKg752WA1invDux6qrIT/j0fnrmhOdTmk5VSxcXi5HveVfQgo4h7jkm2ZQMHq4oepudfP+4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022075727099003)(261026130827099003)(261021130227099003)(261021123027099003)(261021135927099003)(261022113327099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ybRgK/1AE3zjezQP5Qjfz+W6OkgpBNAgGCE0ERqoPSP1je78qkaMMQW0u5?=
 =?iso-8859-1?Q?awSrh3PEguRNBEvElDtnLLM2QghhVX07fZ0NEyHOpJ4Q1YNMyshfXhhWVm?=
 =?iso-8859-1?Q?qIIUuU24RQj85ub1cTbCJhI+oUx3bG4NlF4GEH2ZHoZh37lwjnGoyZLWeV?=
 =?iso-8859-1?Q?whoCFy8YsE6WPJbEzpBjD8P8t8ewMeWZe9cK5DUvUfg6u7E9zp+QS2kCfr?=
 =?iso-8859-1?Q?lO4k9qKkqZnGI/gbzVho/4epMtpnzWE3TdtpWOauvEB3Tf3gbVNuc9nwlr?=
 =?iso-8859-1?Q?/AL+Df2QKHmaFb6WA6nEQLlrWV8uzwfoLNXq428RqZ0FoWR63WmOvilUHY?=
 =?iso-8859-1?Q?qkI4tV708r/o7oSAEoKv+yo+bHa39bESaup3EAFyVqrliOmaT8kBuJsyrC?=
 =?iso-8859-1?Q?TMkHoIFY+1dbAEBJcheAapYgNFxMCoJiqodgQEWYoVvnOitFO32Yp/sLmF?=
 =?iso-8859-1?Q?aj3F7OwQMTXuDyKQnFfRHHHVAyYjJFk0yf16YkdL25/CMhoZ0mRgKiqGKX?=
 =?iso-8859-1?Q?ziGg8YrzXCvoc4Zq/mMqHrvhK19Ld7il6hhDpFX1wN0RmI6y+RMdWYKqUM?=
 =?iso-8859-1?Q?bQ1vvxy24xmgfYImeXzSpyifDctm8IL1PGpLsPgeYrdixMYKQfoizwO/LF?=
 =?iso-8859-1?Q?5JNWb2WoBLPEjiPwqgSxTXHcAg/wK7jLadR0lraICWZLNlfQiaBHB0pVHC?=
 =?iso-8859-1?Q?VTOHf9lghL6qC8mOUh769E4LPze7BAndg9HjsMOjZQQzpsio5NfCHQZ2tW?=
 =?iso-8859-1?Q?Bkhf9lNBOX69scKo2CksBGZjZqYoCUHBZafyr9Hg7LN48alw3bRA8CGYPS?=
 =?iso-8859-1?Q?CJ1c8BitKn19Fmw8LAUe7uxCytItlgXdnzSKWwNtSElalDcjBqzGgr/bvW?=
 =?iso-8859-1?Q?EWrRTrodrZpvRdYdG+pjsRoIUNN1PSCKJR0SreAOhj4x82XqfDFhyga/YZ?=
 =?iso-8859-1?Q?53zO/ZItK9P07q51VlF22d/5RyWnvTFi9Gz11MdisP162yL+ztCaAIar8t?=
 =?iso-8859-1?Q?w0GJLlEbkatSDy6rp0LFCoZnJp/lUAS7a7CsdXrdwDBn+MrqvH2te61++G?=
 =?iso-8859-1?Q?sD9ol4fIJ+uK9j6onoF/14ccpZ+YrhkPdxrHM0gxpO3QzYPX+vyKaSKJmF?=
 =?iso-8859-1?Q?08sg5oHjzOju9ntOnlnDEwA+9oCTC17mrXXWTB4ydCqx/2thAZaLM9/qnE?=
 =?iso-8859-1?Q?vtNuV4VYAkgUvm657zuS/vqORNkUa56n11TOIhQySmRRCJUN5fTJ5NTUKL?=
 =?iso-8859-1?Q?JR16m14Is5EXyQFMTxy9c92Pr/GAqtgCc1hovQxgTlqoKpuQcR6Gk7Xo2N?=
 =?iso-8859-1?Q?o0TOu+HmM29P0EpQoxYjLE0BJCjfJ9fDanxoqFHhOpHhE5FGvtSXlcS2RI?=
 =?iso-8859-1?Q?vyjbSDsRbGbJl/uvvOriDHwQhfYkF40N7sqiktxMTAB6wPohMXDeHzniGg?=
 =?iso-8859-1?Q?0vOAwCHiGCTHJmZrkIzvMBov/koTdE11rUiQ4/6g9HrKZcdVpktDZ2jfNN?=
 =?iso-8859-1?Q?R+5chcDv2L6T2zvHWMk8Num/jrONLuTDj2BLI4UD9bGOvQbJ3zyctxCu+v?=
 =?iso-8859-1?Q?Qpt7U8QMs/owXT64PJREZ8kyqyrgjEMk5x2SGjplsk+JiUFeVDQge9jg1G?=
 =?iso-8859-1?Q?mZXPpwGOBQFgnr67Gi6oV2O5qXrjqhGTQCAN9aaAdywWkpczkxZMRmjXkg?=
 =?iso-8859-1?Q?kPG07g2zV5W/0Z3U6co6wjoXtVa98S1NSG4uxxaPmovv5p9QRw2wy0XnJm?=
 =?iso-8859-1?Q?a2oHAryDRNFPG8Hx+7Z1eYdz7QzcyrTBcGZrWwBN/9FwfHyLm4d31FLkCK?=
 =?iso-8859-1?Q?2VXfALoKzRwzccZ1lram6fmQWED74+g=3D?=
X-Exchange-RoutingPolicyChecked: EDi3/BaDDr8R4g6E8Oh++41gLfwVZx6SLZFwkNtOVDCgXfolaCqoHRCrVQj8KYQ2tYzUNozoo8RM+uQY55FuWnMRK97Z0aEPTeXzl+ksSE+NCosG5ApkRNSPu/R2biEyM5u1mRkwrV1Dn1jQcbrvk72Alyhkc0FtOyCQ/Vfj+M2cp6cT+38rVujR0dHxHbE2/x0GRlCmyNwwYHI2YxBVoQTi6z0y0/LVaDT0lwdnVocsjLtn1fhkdWlUUnc6g7KAsYm5/FRtIeYOf+xH53MzTtW1d3W1JvTqb3pbWwgmDjm6+J2CSSF4sqWRqEjGaOk3vPTFr9HpkICaOam91cH6RQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 375f2b76-41e3-4c09-df86-08df5a98852d
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:45:22.8051 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4sa4pm0XZpHjXDv1Goe1VJdb71RezvYc1+1jXWO52ZCUMuID4BNx+IiYmoIAtXuqZUn4rJfdY7v4CPhuV4jwks0nO7aDw6G4OVZcBfwIxqY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9931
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:42:55AM +0100, Morten Brørup wrote:
> > > +/* Line sizes for L3, L2 and L1 data prefetches, respectively. */
> > > +#ifndef RTE_CACHE2_LINE_SIZE
> > > +#define RTE_CACHE2_LINE_SIZE RTE_CACHE_LINE_SIZE
> > > +#endif
> > > +#ifndef RTE_CACHE1_LINE_SIZE
> > > +#define RTE_CACHE1_LINE_SIZE RTE_CACHE2_LINE_SIZE
> > > +#endif
> > > +#ifndef RTE_CACHE0_LINE_SIZE
> > > +#define RTE_CACHE0_LINE_SIZE RTE_CACHE1_LINE_SIZE
> > > +#endif
> > 
> > I suggest naming them starting from L1 for consistency with Linux
> > kernel and existing DPDK convention (e.g. L1_CACHE_BYTES in
> > cxgbe_compat.h).
> > 
> > - RTE_CACHE_L1_LINE_SIZE for rte_prefetch0()
> > - RTE_CACHE_L2_LINE_SIZE for rte_prefetch1()
> > - RTE_CACHE_L3_LINE_SIZE for rte_prefetch2()
> 
> I prefer 0, 1, 2, to align with existing DPDK public APIs rte_prefetch0(), rte_prefetch1(), rte_prefetch2().
> 
> Similarly, I proposed RTE_CACHE[N]_LINE_SIZE, like the rte_prefetch[N]() names.
> 
> Using 0-based offsets in some public APIs and 1-based offsets in other would be very confusing.
> Why someone chose 0-based offsets to begin with, I don't know. But now we are stuck with it.
> 
I agree that mixing 0-based and 1-based is weird, but in this case I think
it's still better to name these according to the actual cache names. On all
CPUs I'm aware of, the first cache is the L1 cache, so let's use L1 in the
name, and have the name match the cache-name.

/Bruce
