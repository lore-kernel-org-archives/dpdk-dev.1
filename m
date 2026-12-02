Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC29606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 09:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MpUQxcc/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 585FC402D9;
	Wed,  2 Dec 2026 10:17:07 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 9D08A402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 10:17:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796203026; x=1827739026;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=ucM7efqkCKoN872SNyILxJtgv27VVa6Gfost8ss4Zj8=;
 b=MpUQxcc/0Zfad7dJxMbfr14q8JWxTApIWATEtyBFE8D+zeQ0Qpp1zeUP
 SInu1nNBbNA54z1QWbz96xCITOozP1IauxlcQbFf4SEzmJT400033FgRW
 +2ZeCWGCUzltTGMFvuZspbgCrlHBBSjBRDXXpcB2q/ZeoBDMXNM8dpsLN
 7WZZk6hUJTwfNdFxvyy8BbHJN6zChiezZEohYIj0L3wpT0/rvvB6ICWOK
 1A4i1XdX0rKyUFoZEMn76y/ex0518Ox7MvJXuxGn84cN/KCMsnZTFZkMQ
 NRO2GZtO+r6YomOklHg71uDQ1I6na5ot17DrNYzsawYId+s/9PeRn5BQZ Q==;
X-CSE-ConnectionGUID: KVIyvThPROC2FR/kX07w+w==
X-CSE-MsgGUID: 7dm9dX61RA+Ts/U2UTDsFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5024031"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5024031"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:16:57 -0800
X-CSE-ConnectionGUID: B7r2jOyaSOaiZ63GSYxSiQ==
X-CSE-MsgGUID: +Smx+V0ZRqaPmvv+wUCQ2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13458404"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:16:56 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:16:55 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 01:16:55 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.54) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:16:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f5CEfE0NEjJwnNzrTwbllVk/mSx8mzZwVhKcFnEueEoxJZnGlgS2eqt5Lq6hc8Kjv+/HQ5AClwWztyzwrjLID9t3Qc2dpNgPn0Bta0jdF0ipOe2Oz6Yl76ESrDVdb+OFXK5L6Tnff36w2dzzDUnpdEvrApjvM60YUFuFQ9hXBq+j7uQ1K5A3SlvOfOioOgw6IfFM7yj3Lzs+cWbz/qT7YywitClH78tqKlNpSzcoYEIdiyAkpLpHtSL3DpY+8rF1RgJ9fjvx6njK6Gt4WHu8qQwww/9O6OHq5B4nwTVxksf7r/4Ye0UAyliFXHVc6MkjmyE08p6xh2fl6iOQH5IVCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ucM7efqkCKoN872SNyILxJtgv27VVa6Gfost8ss4Zj8=;
 b=X4Nm7eap1gyHCmQ7r/OVYNK6MgEMWsP6HFyxbsC4gmefeGNbrfajELtWirViUoMfhAAqrVEmxK5l8VTV9e8nPmREqBLTj1y1R5hqG4EspO9supcGUCcaA0rDJrbnByChcpWn2aXQQ43A0DFyXdOj5r1dLMzy9vgnkSnXpv6mOaHqDcExumqK2czaKew8ylbCwr+rVg/P9XAInQ4p1jb0gz8GoysMG+VECJSYWE9sJoD0laLEi3t3auX36PmWOobQ2AWwdhlc0GVHsKyNOOSP0vKANJqTN/k1Ve7JeAu3Id0WLcJxc6HCFZyw6W/oJdbcGonSvlnAVCDqL7FrhN8/Rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by IA1PR11MB6169.namprd11.prod.outlook.com (2603:10b6:208:3eb::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:16:48 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:16:48 +0000
Date: Wed, 2 Dec 2026 09:16:43 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>
Subject: Re: [PATCH v2 1/6] eal: add macros for local variable-length
 structure buffers
Message-ID: <aw_h-3GhuofqCMOh@bricha3-mobl1.ger.corp.intel.com>
References: <20261116160932.1006354-1-bruce.richardson@intel.com>
 <20261201182249.2520829-1-bruce.richardson@intel.com>
 <20261201182249.2520829-2-bruce.richardson@intel.com>
 <20261201113756.7b6d2613@phoenix.local>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201113756.7b6d2613@phoenix.local>
X-ClientProxiedBy: DU2P250CA0025.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::30) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|IA1PR11MB6169:EE_
X-MS-Office365-Filtering-Correlation-Id: a1570352-51c5-4187-6924-08df5054fe44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: GQLiBWyiR/g9m7xeAzUy5QFCNl04i0aNWcQ2jGye9dVnuyG0ApGy/sASzHbC8KTt9wMdKxX7u/Ld/QkIikNDN2FNb26GlTDZJ2R9g8Bt+SMvFKbq+eEpIRVsTZGHt8i1lVkCfeWLeE7hJrTLEaK9MZmo5neIc/ug7kyX43GvlXuRBJHphyyDvdfywwkZ9W710q3mev6Pdqf3OnYzCWvDE9/TZjlR/Dl7WQZAzLQ/8AF+KudgiqT1OYlhM+qo5s6CPmSq8Qra9r5smUDbhxXvBoYq94f0kg/BRTOaop0sze/Av3ME5iE8hLMP/7pyFRKUWLKGKme+c9mvZLN2h2aPCskursp40VqzUKDXnV+kuj4zXU7eamDp4wg0wOpodpKRQ5locwl2OhY/cDcjyoyqJxHOPIRpcdIpv7xiI2y6kthqMh395XpJalVsrsYVFfP4rM+pBxUwcOKgevjGqhJ9F/z88mFE8/4iRGeeqp98NVWBDe6VSHsEpsFTPuBkwNYk+Jmbgvfx6RGLCpwMI4wr4d+qWabbY7cSfPISenLhWxEBb7qZv23au/2LEeeBszhou80ON2ESGKqRu8cvdUxx/w3o8WzmyOBNY8/VbNdInkNfwtf+vBX7kOw/Spvw8Ok29y3hU39YIIRGe24dFKhwsEw9NjuD8/A5zAK39vYX7QA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?J1bGodfOL7TyYrJdBTg85gDeFkoDEMdgEPNaclWuilbfOn/ScQYpygfnQeuW?=
 =?us-ascii?Q?lDjTqao9JDJoCbAGuT1vL8McT/X8JDpNZW2+bKjij4PTRJzTfRYI4RTZlxBr?=
 =?us-ascii?Q?nDzAHJzgNGZ3hbCw3k13SidaSsv7C1dAL06PxoLe+Xk+NOcYgRrirl1IN+IV?=
 =?us-ascii?Q?PDTBG3tXnJbT4WH2+1j+/59ZfVOorBshMk2zycoOrzVM5I8PE/VaMKZglsgy?=
 =?us-ascii?Q?ERFDnxZcEviL9SLLC8ft5pvsiL2LoTp4IWdny/oenkvqfGneJA2XUZGT1oQO?=
 =?us-ascii?Q?FSZNEjp2NBDz53u7nRqXtMiDne0YyGp+i7MVccPbpGbqyQEVZ071esr9PK5p?=
 =?us-ascii?Q?AXx5pURbSWECPfyAxH+ApY9id7FX0lVCCqEuywEfcqKsUgvXOw+hPjKM1RTp?=
 =?us-ascii?Q?0lOpNzu+eInlPoLhbi49ydYMPoViNiQPlkOintXlP/J+R5MIcOz4hWgB9yjm?=
 =?us-ascii?Q?b/03n/F6+xOZbBtjXIxOv70HsLCHLCuVgJDrzkvcvQf7WIyUXV/8RRO54Kig?=
 =?us-ascii?Q?kCxG+X4VellXQn3nS2Q4yIZz48tkH29HCOoWSeH61s7JGqk9nYk9AEeDx353?=
 =?us-ascii?Q?7+guh9dAvaMgPRcBkiTvz3nsSyFVRihHVSDKUNoQPl2dpaf1TZ++PZr1WssJ?=
 =?us-ascii?Q?EVpzwPtQaIxqVKErbLJVMP12i/ZfcagCpa79STYGLxcsoVMQ5lxkV1hMAlfb?=
 =?us-ascii?Q?FFBtTXopZYMhj1y/zCLRraenVs1g/siSH2o0sRU0gwQ1e6SRl+TCfgyoOwCH?=
 =?us-ascii?Q?vrWEd0TqxlivDJypMODSfYWGMSJRNYJFZHRLsbRztolkQG/OW5pDmL1LEYzJ?=
 =?us-ascii?Q?m8QhVF8WwUkTn7M5y54WtAvb8lpGaQ+hG86Y1P+ChKXzPU0auRzbwTck+1C9?=
 =?us-ascii?Q?NsN3OsbV0FGJQ4Wih87dClRP+KBEs1v7TyNUDEZajNf9sS+HwXRs5xJ+1PVu?=
 =?us-ascii?Q?o8OMlixk+4popKeBxuljsCzOCnOKPvAnHDz3D5WQ+mJsgq0Qjr66VgR3eg4u?=
 =?us-ascii?Q?P06MqJOeq++2ly13R12mFfyYXZHNAaVQyoXqNoFDRcgKXeoAVpX8EAewGV9D?=
 =?us-ascii?Q?I+jo6AM8D/F4IEP9G3aCnkB6/6hHeIBRQ6VUp6KA66Gufv45fiVaC9ddy7gT?=
 =?us-ascii?Q?Jbqunga7PulD78yRzgoB0TOuWCFvdbsEnqRpZjZpt5HZH5oWnfLlduOTpLzh?=
 =?us-ascii?Q?dgUaIxK3ddzXZzK1MI84Gal/tJNnQOZ39mPfp1DXwzBCuybUDaxmkHOOifoh?=
 =?us-ascii?Q?0XUNbMb7rCBbRWDklB9iFdUnIVzHmTDEeQP2Za0si9VxpEp7b9kizndh+kDp?=
 =?us-ascii?Q?9CsCv5Dcg/d0QmAJw9Tfw1rFPpqs/933IkMYpau8enYsSk0ZD96kadNEYXZe?=
 =?us-ascii?Q?TZQkGSrZy78mWAkcmULZSF2iVAYi3lXtnTha9Es9prQeUHQ8sxfX869y+43v?=
 =?us-ascii?Q?Gjad6RAJHUPv3kdBanBrQRd3ZPi24mmskWenNsyD/j5gonf9+75+t3trLgl4?=
 =?us-ascii?Q?GQxjfMPhmo5vRuWKMCMNWX6AJ3OJPO6sC6pGO3fLZAZXF+eJu2DAvpq/przP?=
 =?us-ascii?Q?CUuZYLGvmhvtKFlZw96voCZB6bkdzF+mIolv6AGIN98h4kpic3Kt7INXxjmJ?=
 =?us-ascii?Q?Uf+UAKRzcgpCRTXawvP+hOzB1juEWcYfh/VO0HyxL1x5vjz4v9SvA0JpW4Fh?=
 =?us-ascii?Q?GtiMc/U6h1RYCHir2XAfbytMQCIb2NnMFMC6cJCUTxiKhsLdrsevXRNK85aA?=
 =?us-ascii?Q?PEVlYHv6wiro0Z2pCZuJSRe/aNWLjKU=3D?=
X-Exchange-RoutingPolicyChecked: mCk3mhE74GxpnoNfg9kCTeLPFu/+dLS+Z9BMPqU+l/pspYR2LMNElllHbSY5Yqz3RPg3BUWhZIJj9tYseWes9ZrqoKLPSYp8TW8w1030YvLi5g8P5yPVn4bn7jXcppbMaPY6AXfU85Bhlv5ZVmTyILMyCrRqvGBOQJO3k+0O5UXU8P9MaIAFwOfyx7phtFWWmlb8alkRoUYyNgCE0p5Nux6/+4wYdVHXhGZw1HxcBAllflVgykiaCkuir674VgLcdC8J2GRZaLlhZ8CUmAcKgsn3B4imRnMUkDxgvcO5XrrCXx9pJtcQHgP75xT1smUJU171VtE3GuI4WBEsetWnKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a1570352-51c5-4187-6924-08df5054fe44
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:16:48.4458 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VNqqI+n1X4vDPpPYDIrCoMMMAxSCW6GQNXPMxgf66ZIYLZyKVHUGkjyzRyd1GRhoYgC/Z2YjPyeWwR1ui7oiV6jwIo8kU2pOScwR8ZmU+Po=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6169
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:37:56AM -0800, Stephen Hemminger wrote:
> On Tue,  1 Dec 2026 18:22:44 +0000
> Bruce Richardson <bruce.richardson@intel.com> wrote:
> 
> > + */
> > +#define RTE_DEFINE_FLEX_BYTES(type, name, size) \
> > +	static_assert((size) >= sizeof(type), "buffer smaller than " RTE_STR(type)); \
> > +	union { \
> > +		uint8_t raw[size]; /* first member, so "{0}" zeroes the whole buffer */ \
> > +		type obj; \
> > +	} name ## _u = {0}; \
> > +	type * const name = &name ## _u.obj
> > +
> 
> Agree with Martin no VLA.

While these could be used with VLAs all use of this in this set is where
size is a compile-time constant, so that we don't have VLAs on stack. I'll
see if I can add a compile time assert to mandate fixed sizes here.
Checking equivalent DEFINE_RAW_FLEX in kernel, I see it similarly mandates
compile-time constant values for the size.

/Bruce
