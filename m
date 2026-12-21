Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE45606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ghOT06Vi
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E34404018B;
	Mon, 21 Dec 2026 10:09:24 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by mails.dpdk.org (Postfix) with ESMTPS id B834540041
 for <dev@dpdk.org>; Mon, 21 Dec 2026 10:09:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797844164; x=1829380164;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=AB88jSqyPmhRs8bKVFRAYJum0hQZ1+ajmY+xfZzz3O4=;
 b=ghOT06ViGjWBFzDCRsR21eQU9I/0C9bwXYl5t7wqTOTUc6c2aGYZE662
 hUIhAyBjm4d+U2vND+2WFCRqt1L2PZGlEUOeIQP5Q+QRclUqZWK0mKEal
 vsZMun2FY0c34YdAVdkRcoGBwoHQTWQ46q5LX5IcNsCTpx64tnI6vKLEX
 BKDJXL4NBUCJ+QXm9ffLGqFymy91a+zJ48iqdWbMCCWXKxM54MI3C7xRa
 oq8DZOnu7Ql/Cxf/pWpJpMdWlJA2nhhVY2Wd2xdVrpebj6F3UXgS2cKuE
 e0wXfyXq1/7efSSR5Av1GGwR4Yuw4ZxezV9D619wrB8T8kyvqbEjhIqa7 w==;
X-CSE-ConnectionGUID: WawIPv14Ty6V01OFg9JMjA==
X-CSE-MsgGUID: jkLNIK6XS/m0MJX4MIU9nA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="7057350"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7057350"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:09:17 -0800
X-CSE-ConnectionGUID: vJM3dW0NRyyGvlXAfzNuMA==
X-CSE-MsgGUID: 3jwZ6PueSficrTdngEG6rQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19189957"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:09:15 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:09:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:09:15 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:09:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jPl/oH35zYYl/z/vG94j6tTx1v2MwHSTimoofN387vkbZC3pTInCj3flQp7ilq1oF1YgxBI1qS4cxUpKaV/WuFV+7wlyoxNahSFQiwRS7TexV0iE2vfR/+/FGjEBwkAXaItNf2YAxLxw1qtlK3TDzA+0DuiBCnCscGAdnOuqMZPF1Xhj7DAgy6Qogd1+PqY82VCwGhWuusBl40CdjLmWvT3YC19TezbTt+R3iEj24LeZ20MwMfpn2b+0Vu6T1wj3VdprSkSSKmAsx4MtVcIBtVHwpJSA1rW3BI0IXy5NKfit4eKUuhhEGFhfJRWWMxojTN143pAcf/PyPoiB93bd8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AB88jSqyPmhRs8bKVFRAYJum0hQZ1+ajmY+xfZzz3O4=;
 b=v54HeFs5mBPuptI+f7tfbyzeBrQk6GO3SOdL8phyMB7ISL6qMMGsKoLA6UZI+EVRQWc1GHxPnjBm/xgNG1E1FNSFQlgYPofOaP+jVtrzX0Y5r+Qr4u4uLbS+KmlEOBRHR2eL0DU+54BAGl0MUkhHkNTvqjLa2hQpi8AksUbdevy+iLdRx7zAp5dJw41d0EtglB2iwu70OIWT1iTfTwIX8dUA07BMNvBbQMMXI6e1eRxl3nSoVfHIBPcqnscAyqVFTxYAN1WNz08auCKkYc9GRNGmYO6mw9D0zXdY3nKtAroAriKYYf5j71Z+L2GBnErSg71Rd2jHct6BjGLnjWrDwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY1PR11MB8080.namprd11.prod.outlook.com (2603:10b6:a03:528::22)
 by SA3PR11MB992341.namprd11.prod.outlook.com (2603:10b6:806:58b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 21 Dec
 2026 09:09:07 +0000
Received: from BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b]) by BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:09:07 +0000
Date: Mon, 21 Dec 2026 09:09:01 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Girish Kumar <2girishkumar@gmail.com>
CC: <thomas@monjalon.net>, <chenbox@nvidia.com>, <nipun.gupta@amd.com>,
 <shaibran@amazon.com>, <evgenys@amazon.com>, <amitbern@amazon.com>,
 <atrwajee@amazon.com>, <dev@dpdk.org>, <stephen@networkplumber.org>
Subject: Re: [PATCH v4 1/2] kernel/freebsd/nic_uio: add write-combining for
 BAR mmap
Message-ID: <ayjsrcZktEHrGgvK@bricha3-mobl1.ger.corp.intel.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
 <20261217081629.2442-1-2girishkumar@gmail.com>
 <20261217081629.2442-2-2girishkumar@gmail.com>
 <ayQIW35efsTp-rcu@bricha3-mobl1.ger.corp.intel.com>
 <20261219144915.2319-1-2girishkumar@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219144915.2319-1-2girishkumar@gmail.com>
X-ClientProxiedBy: DB8PR04CA0030.eurprd04.prod.outlook.com
 (2603:10a6:10:110::40) To BY1PR11MB8080.namprd11.prod.outlook.com
 (2603:10b6:a03:528::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR11MB8080:EE_|SA3PR11MB992341:EE_
X-MS-Office365-Filtering-Correlation-Id: b1e78f59-ae31-4fd7-0db9-08df5f421124
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|1800799024|366016|11063799006|4143699003|56012099006|22082099003|18002099003|10067099003|261021135927099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: sXNRAuqjp5THca7OftLE2F2cwNPSqNTjJVtRkLBYz3kOVjLVwjAvSbWHWbgJPHaC5SUOq0dN++uXvxjnsA5SkrIu/iwVeKdVKKP0DL6epHbZrLXAz0IvicpMmPFqXOWGQmtnFd4ylMyxtCR6XeNcI0fwJgHgi1v1h0QCFlUusWaCXSg32a1xlzI4XM07PMDe7G5v8qN4n4wPfaQXVKRElbeXouAN0WMttyKxQvphJFTA73RVu4Di3vHTTeoDkRIfrPCAH955RvVkR3Anhhpd81LtZc/z7ppRmDtMhgXUIlDI5wn3CGTS3vZIH1R3QevqrW1gLNqjWiYecz7SDxGz91gJpX8z4XvFf95Srv4QLqnZOojBwtOBeP+HBF67xKDzp5HaQ8SikXqCk4PLX1MRrVtqFsljnNNDwwvqYNFruZXEksi0a1r8dnmcookVfNL9nNjTbZrjq+DsVHiJOgNCoXJqi3/+iD4STZ2+ZNujiiQHUmkkHNCG+hPYjD4HX+j8pabFrnZczFa9IUd+lDluhjAdy75bwRgrmB+ZT6Yuqd8SbVsn7h2PbpELpeGqH0CzG3X8xq0phS/rHYxEXFb7Ymzh7Y8XsHyN9Bg2easPvfO9qE1GF56dcvOe2TIVNIFLqTNGhYfvVaGNHRi8FgPLc6eoYJ2adHrMmEfeOSKqYY4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY1PR11MB8080.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(10067099003)(261021135927099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dKP1RNu1flqeuvkjMDPNvIGzge30YV9uIBuk0OgZi6O5S+5H2MYyMuppCbTp?=
 =?us-ascii?Q?DpYxxtK+6qUTvSeT2HZhokHjr88XGIe/+9cZXZIREg30LufPvRUSY855IlIs?=
 =?us-ascii?Q?dXSuA7ujmejOnwo9L56Myw4TWyy9GyOLNlzREoyL7p3roDZOXlfOOrEusCrV?=
 =?us-ascii?Q?/35xU3KKiliXcOo1E4YoldCTxiuKz8ewuxkS+mzAmHqAJxYbeq3zAnxGndum?=
 =?us-ascii?Q?pIeOULHTNg9w+4G/eg9/r8V5CmcAnUdugLc9DB9oZuV+b1pQi7kZxdNnWGll?=
 =?us-ascii?Q?5sDbpysiQP33Kis8yecRAlHyHtdShyGm4Zz7TFRqIhFnZ2r8AisHqXvHHTtE?=
 =?us-ascii?Q?PYjvGG6C5/BTEZ2V+c6c8O9Vhs83Br1IikRxblFjjNGvc3wBvHTJp4i+NdHb?=
 =?us-ascii?Q?ckCbwZ+Crtwc08+hS65Gx/mIEygJvT01e4ToEd6bkhWv0/5D1b4+iIURrBjs?=
 =?us-ascii?Q?5+1q7ZOZCnYMBdf+lU5wY7UH6spkwMCEpu75aHjpVSYeNnd0C8FrNSs+QjFf?=
 =?us-ascii?Q?Gd8lrqamIfA1JnVPFSAHM85oh6G+0xdZYMsFU4J+WSl3K2JnHPvz34tdxSKx?=
 =?us-ascii?Q?WzbPE6MESo5xxiHFAbzzsyiamNa1ww93YW+Sl1v9TVcxKAbmbRkxeFKhB3YN?=
 =?us-ascii?Q?GSyHyUn41QLntH6FIvx1Cb4mJpQsZPSLNS7k24DQW0+q8Ycfw8LZ5ho29b4a?=
 =?us-ascii?Q?pbv0qjNjCssq8FAscYvUANfEMdlkVWgZc3mj5xoQVjnQvagdn+IDbKRiUbjJ?=
 =?us-ascii?Q?6QNjp+Xw/sBDZb4BGp4k72YRHeNiLGiMpi23cTTeUDrtZzvs1X4qvQKTWS7K?=
 =?us-ascii?Q?wYihISo/wqKGmolMX2jjG8/kZifalQw2L7TUzUwUQNgfucKbJZOE5kHvg5+k?=
 =?us-ascii?Q?EF2OBwV/BJSPQNaDjBX59/9WvwU6JApF/3R5/if3JCxo2tkRc8LFjQupYwJy?=
 =?us-ascii?Q?s807Kk1ofJEjRBYYdqWlaLfDF+XJENAllKBWQ3g5k9g9+qYYeydtGC4JU1oo?=
 =?us-ascii?Q?KOODGpkjOwbtxqlzopglQhFZRWsSsoUYW3+e1BbXqgIt/So22LETZ6pBsXP9?=
 =?us-ascii?Q?F+RFPQDNTVOmeUHQNqh6HLykEfrhW36cSg9s3kfM17u1FQOLP2X8YSRfXA2m?=
 =?us-ascii?Q?GtMWhXTJbdT3rO7FcTNEi+bH08aLfVY4oswqhIGyv4R4x6lq9J+KkxxySpv/?=
 =?us-ascii?Q?62cfFwW0Zy2u1M+fiTxRdJLItDLiTESSxlgzUYNuqDBWxfsVOP8HGHOHxis3?=
 =?us-ascii?Q?d+TtHxIq5OP+/DInudgp/WB9fOOmdgbezHY64xUev8YLxedMdnkDhKa48lJ5?=
 =?us-ascii?Q?O44amu1qP7xu2tY+Tfo+f9gPsYC/S41nXqgyqQ2vpCGbVgbBwRCjfh6Wco75?=
 =?us-ascii?Q?jag//nSCvspuy+4X4a/5qRs010WQUuYet+gIF1SXDMiYtsdDl65fdYFMJfKV?=
 =?us-ascii?Q?IR43KNbqElO/JDdGw8warXuLJlxNyEEG/Bw6aquIYjR0GhkV5r3Xcd4RzUza?=
 =?us-ascii?Q?EudeLnyRVNXUS6Er/H2Ns29kP8xS0qc1eNDTtrExqCUQJTpkbhcb7DzqKHKv?=
 =?us-ascii?Q?6ITzEOrwaDMCd2LHXLpNlh+/cmh3Sg3NQgOuStafHlctGbufOq4AsMOFE7OS?=
 =?us-ascii?Q?gX9yHi9BxUJUIxBsBjKAG00z8i9afKl/a4nCPlDAwAr746e4kIfjbYzUbQ3o?=
 =?us-ascii?Q?nSsG+HW0glEQadNgRb7qHEM3ZQyhEvWh2VmIrwgWGlnF+gWv+8GyI00+eUnO?=
 =?us-ascii?Q?gDWDf6LAMQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: SjoiR7NqYRt7fcCzvfzKuy5JsPb0WKgNr4P8lWGcHzvsOaZf7Mz2asPEW3nmgnjEp5VbOddkXx1AVcZ8yXj7bsswYDAe0kOE4ZK8N6pybdVXRQvczbsjDvXcYBQiKCmuzrKcYXpZ1Ly6S5CXSbGAG8HUNpny78ce8iBXeXUtbJ0jqgzsQNodV/O0NeBZ+ns1gRz3FZQ33B7ox0aEysWI6apCPKOL0y1xz379fDoYnaXwT2UqQ9nFGZRgie4k165iDP7HWF6W2P1GULtHs7aCxv/peWI3UGNcvUoMgBs/EuNIN8sv9T33dPQPzCBOsAhW5QhXdYXaIgwmBk33HzIZ2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b1e78f59-ae31-4fd7-0db9-08df5f421124
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8080.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:09:07.2376 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nJa1Vmx3TVL1Y0f+FMUoqfn8Co2/T3reDw894Khj0gLptfdf3hXdv3CvSEiuOwuVG52jtGWEEKx/A8OlNq9LqdmdWWFOOXgVI9TWqMTFA0s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB992341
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 02:49:15PM +0000, Girish Kumar wrote:
> Hi Bruce,
> 
> Thanks for the review. I am taking care of all of your other comments
> for v5 (details inline below). One open question before I send v5:
> FreeBSD's kern_mmap() strips sub-page offset bits, so bit 0 (1 << 0)
> never reaches nic_uio. Between keeping bit 40 and switching to
> PAGE_SIZE << 4 (BAR index 16+, fits in 32 bits), do you have a
> preference?
> 
Thanks for the explanation. No I don't particularly have a preference right
now, that I can think of. Out of interest, is there a particular reason for
bit 40 being the original choice of bit, over say, bit 48 or bit 63, etc?

Thinking more about it, the use of bits to indicate the WC flag does seem a
little like we are abusing the address field, and I worry that it may
complicate things for us in the future. Before we definitely go down this
path are there any other options we could use for a control channel to
switch an mmap to WC? For example, how heavy a lift would it be to have two
/dev nodes per device - one WC, one not - or provide some ioctl or other
mechanism or flag that a driver could use to indicate the mapping type to
the kernel? I had thought that we might perhaps add it to the nic_uio.bdfs
line when mapping to nic_uio, but that doesn't meet the design requirement
of having the option be driver-provided rather than user-provided.

Thoughts?

/Bruce
