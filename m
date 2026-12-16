Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C468C606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 11:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9k4/mCP
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F186D40240;
	Wed, 16 Dec 2026 12:15:20 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 62F3F40221
 for <dev@dpdk.org>; Wed, 16 Dec 2026 12:15:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797419718; x=1828955718;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=vbsqE05JOffOn4JqZPil+oDeqYchgCumfXPGYpbghYw=;
 b=j9k4/mCPByIhSqapiwMuF9EV5KJ/R8nyopZYhdd2ytGLKAhadbLtiXWg
 lVICPQVx0XLtlBKfzOsxvcz6bv1n2Xz16eKjhKG7ZjX62fS7knVwBqTpM
 edYepqe/mbKIkolgSADX48m/tj0Zr8n+rldmUhiy1xFKViNFupjzN8RnD
 NVDMfqgv9V9Xqtd8HWWu4mhMX03HaoZt89f4oNMZKTbBH2GocSV9UWVPy
 47TJId5zpbHmRdPburULpJP7pXgT/oow1loyz7heGODR7NwlXtaiwrPrs
 2UJn7ObAvnLsJHUzigFXQ3uJTcIkatT3uFyGs80LrqsuT4nB1JpM/LjDD A==;
X-CSE-ConnectionGUID: RgYQBtMqStSG1P3WZdi8Uw==
X-CSE-MsgGUID: n8+dZtUKQ7el/9rnXFu5hA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6419176"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6419176"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:15:15 -0800
X-CSE-ConnectionGUID: SJ1U2XDKQQqv0/NSspPW8Q==
X-CSE-MsgGUID: du9cDEIyRcK4gyiXaSJr6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8842463"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:15:16 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:15:13 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:15:13 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:15:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9SSs2FfDTsDusZYn5QdPLxOMJgGXBruCttl6q5GH28Z1zGpojsMTu4tMs0oHB/nnhmB9iPjzCt2efYYxEf5h2g1Rn0Bd3OceRPv9W0cNVwKqNR+BQXI+9LrUyn7x3lQVnm0dRUsRYSF0hFGfsqO49nGStKMoQB7SY1ZfJPOw/64L7iep7e7N9pQ0jZh0HiZCTWWaPKwNqz/9XUBFWvOgq2YdI5JQn3ck5xEpoGmoHm2wUAJ0BQGISDqYh8qQRoqr0eKM9XqEouftf8rDN6VwAZbrA/PhzHQWVCkgL9B9jW6sEsZo1W+KXENAqySe7obNFS6WOvBflPuEkiycXycew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vbsqE05JOffOn4JqZPil+oDeqYchgCumfXPGYpbghYw=;
 b=qTa6tfnbe6NvF8mNSpHMnztMh3G0XQshXGLd72QEKnsX97KaesbcqUqXwGdG2SHr1n876D8XYi+QBLd/Fs5qKn9QGUTj7n5PX8s3A78xfyUT8NoO6elJtphT7G2Kh0cLzPbCP4RGZyAlVirXiQ7RSKMQogR0kCO1cGJrq/I51ebo2jlbkfB67ywSpmcgkPEk8DhCDvHv/63rqPTqQcmEjbJ/y4wEArYBpKGd70pGkgW0+8ePEwFh/C184gpdC3fsXpXjB7M0h+XuwXI2Mas2mI/Sn0Q/YU6wVMCMnrcNxsTWtdWgcq4344JWQxpMR3m1fPIzQrWJySjgoIU641p6TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH8PR11MB7967.namprd11.prod.outlook.com (2603:10b6:510:25e::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:14:41 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 11:14:41 +0000
Date: Wed, 16 Dec 2026 11:14:36 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Kumar Sanghvi <divinekumar@gmail.com>
CC: Thomas Monjalon <thomas@monjalon.net>, <dev@dpdk.org>,
 <ksanghvi@zscaler.com>
Subject: Re: [PATCH] kernel/freebsd: add NUMA domain selection for contigmem
Message-ID: <ayJynG76BVe3e27M@bricha3-mobl1.ger.corp.intel.com>
References: <20261024174117.804304-1-divinekumar@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261024174117.804304-1-divinekumar@gmail.com>
X-ClientProxiedBy: DU2PR04CA0173.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::28) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH8PR11MB7967:EE_
X-MS-Office365-Filtering-Correlation-Id: 92f148ca-e628-45dc-0b7b-08df5b65c7fd
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 2KQAYOAJ50KKFNlluQq74hlGAXFm85SbY4xlOFCUrK7ELSZda9AWVoOd1t86g/UDmiICBCiwz5U6TgMNCIjQ54dNRMkrvupuJIabPLEmMs6hXA605GJ+0PqgIZvRQi+B57N1VQx57yWJNUS0aMkMxxMVF4kq8pZQ04beIb0+WbDKcy0nCBjR9CdOYbFgC7Og3SLQIgYK8qtPPGQA7DVaGukv9EH3RgOS8Zx1VxDxM8wsV8VfLselgj0CCRPJi/779mN0kVTs+k30ttuxwNW3lGI2030E86UoaAGgq4AkEJPpGRtJPUnM3HZjDTTPbLyXvILa7+eb/AL6DGs6LwV7YbseTxG+7yf11jnDTcyRA0WOks1BSw8eymnsIcL2IYbrJJCl81Kg/YfkIq3CAnxS8lW4XBDQGMoqyAsrBktYt8WIu3l2zwRgVU138ovipaDwLdCiODFaECTO/w1dPPDZ9fdXPzuW4pklsR8Cv4I3RFIp3Plpo7g7rdNJjR/8CBy5AjwFNEW29JEyhKsIdhYPjY9MEXJU8+E36rIRN0rubYUAFXt1gi3yppD1KqGXT0fsNHZQws9pI78hHS0KoIRSxpVIHcDG0ZB3KYRiqCqq+NsiyQISBVHjbnBwpKZW0MYo
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cYdNR3H6LttwKpgrN+zXxdrI5RrOyXIK+lUTdUbE+DDPG28MBiPxG+JnKN9M?=
 =?us-ascii?Q?y9yQxW5okobKaHumRZuP3+3TCKVmfH3RmvDbD46uujDdZ7VpZSNGVdL+lv+z?=
 =?us-ascii?Q?Kh6u0Z26k7GkJLayGLP5c2sm27MsahZmrv+wCMP7CdsV1djNSRHCE2QMd38R?=
 =?us-ascii?Q?h31YE1om+yXSZ5HXrQ2o6W9vCswYHCX2XzmjJnPveSJO6T1QPSNHJRNR4THP?=
 =?us-ascii?Q?SDki5ZrtPCNrIzGSV8+IsjWNzN83VEwWJnI0M+lV1bGJOOpezQYP/kpQtbtS?=
 =?us-ascii?Q?EBMNMTMu+HsksUTwxFLWwwwTN098rLUIcCNUZT5lDEweMKCDBO9w80FjffMp?=
 =?us-ascii?Q?w49HXE8ZPhMdwBVo301jFhFk6lqVUiLmMebpt8iY7p4LdJg4swKSI9E27RJF?=
 =?us-ascii?Q?y1Rx/AvcgVm2bVzs94vlvpIKO7WC/tHB493IpnP74I5mmlkaL6x40YrmzFmZ?=
 =?us-ascii?Q?cTzvdl3z+sjeuQ7sHbHzNrHW4c616NMR+9RHTd/PCOchIpSJyItwFFGXTp6g?=
 =?us-ascii?Q?6QIYUAfF4ocAd5yAdoEtE/Il36J4cj0JF4VWYG0kHf/upIBxb5COVlqQCG6u?=
 =?us-ascii?Q?FW8BNSNUitEiim5R5eWgyXsdzqMSP4mD6YRgIPBgUpc1SDfWzZ/YXakJRhUu?=
 =?us-ascii?Q?17UIWH+w9h0a1ejMu23lA/lxmo8v+TftVK+ITKHWQ0nA5QbmP+4BCUg8B8ff?=
 =?us-ascii?Q?imZn0BGNpDf3BYeQNfEEoN3t9D6fKW1yihWIfCZolJzGU6zuwALa7hwuMfdz?=
 =?us-ascii?Q?uf9VLGuLLpLeKniLlTy+4namxOaLpzgKnrYYQf954AHJGn1kv3zLOAGvDOZ1?=
 =?us-ascii?Q?xXmP8qr2CBWCNcM4f6WFbZR04PNJGHNrHJJkImyJk0uCvaihsxqE5aU5309c?=
 =?us-ascii?Q?bWYMNF5yzyjPqQxr+mtK15YdebHW7YZMSkBueE6F1kWClJZnqvl/G0IaV4cX?=
 =?us-ascii?Q?po9V+Gr4AL1mr7UfTvZRjsN6QFKc2w20z9wJIAD8KV2A67XgvbDZHXcLK2kp?=
 =?us-ascii?Q?SvhcqkMO2CRB5HLa52vVxhGtll/OBSxkMye/eTEJlZtisgL+kvPpIX/OuGtc?=
 =?us-ascii?Q?ChWy5yItMoswP6f1Mz2t/OjUf3ZfDXCcNe/g77VG0ujqR1rFFM+WiMPnIRTK?=
 =?us-ascii?Q?Tt2vHXL2OnkY+JSl2J6Euh/YgCB/QgyVrgOg+tusbWApOrnw6KoN6AR3KKXU?=
 =?us-ascii?Q?+zHZ81jteNk0UPzYRqMljV9b4QCtzZxVwayaOB2BiKsCQWePrZePHiZPeBAI?=
 =?us-ascii?Q?w3aIlKsryrMcUCun7Y0unwZ8DFbkmIkHGEmfNmeqWbt1b+lhQwvZXmN7iPFi?=
 =?us-ascii?Q?d8XPhBIFQ7M7jIyp3dM8T7Kd8cqiGgLrp1DWSgAPn6fxEbWrYqGbfqIHrefd?=
 =?us-ascii?Q?kT0L7Zx3U1NmVlRflCuxe7eORYjTvf5ItV+05Rt/Nxe4h+xNdG6UO2gaMJ5Y?=
 =?us-ascii?Q?wb6vRBjnz3ah+K9UuzBr1K7PWuVv4sDHJnIjT5WreHV2ZevlhRqGLm2NbdXh?=
 =?us-ascii?Q?0X55bwfSjiyIMWUSKR87oB9SCJEYOpteGZtvkvT2mi/RXa0WbOqCXNxVfm+N?=
 =?us-ascii?Q?dSReRN+PeD9BZJDFmFuFG8mo7P0pgtll8UftvMpBYQviEbKh/YFfc52tVrtA?=
 =?us-ascii?Q?YpPWqgiaTAfvDndljMg3UoC2C9G1/49sCOG4a1gY6y5uVoCfOx3YyUtMtO/x?=
 =?us-ascii?Q?zTvRB+ym9d2Wrbn7F/ynG6SE9WVXmxykqtqlQvTsMvss/X4WcwQjwd3ypxXd?=
 =?us-ascii?Q?K8287O9/RNZpDhfrYY2jkoPbkSQP0HI=3D?=
X-Exchange-RoutingPolicyChecked: XR6W1MDWa9AdHk9uTxY89DSysRVWT6qFMRjhmRQ1q6l0LfNx0CIJXaG6eZzzf4z1ywNOGfhJBnAIaDyJNvv0TnlI4jWlqOBuEZ7/E7nshx7JKOwx+/wd1v0uu8IUO7RHV8bv63yuaLhas48IkWLsSBqfNBKntHQFc037hjDvjwmq4YHg+Mnh0O+rCDSwdwglKGwfMayrQ0ChWuTHAAiEENBnpsFCtSwU5dOOiTgUTDgSsPq0H4klxB9GX8ZqVrLgSIN8wEf7SZCYl3vQAaZYiUmgfgkDuumdEJTV77CYPzLQsGOMWwF0kSFSC82wf0yaf4ftjtOvEoJSnJ9OysHlow==
X-MS-Exchange-CrossTenant-Network-Message-Id: 92f148ca-e628-45dc-0b7b-08df5b65c7fd
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:14:41.7479 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: clfssD83Jb4RP4d5CDFBQnA5BF+qWUKtYIlMDG8pLwD8Cj3r0QMYRM5jeyNjqj3vY9g2PmdwT+Fbd+2XLXaaXyn4XFtZcsJFYbV0rNAEEYQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7967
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Oct 24, 2026 at 10:41:17AM -0700, Kumar Sanghvi wrote:
> From: Kumar Sanghvi <ksanghvi@zscaler.com>
> 
> On multi-socket systems, DPDK applications pin their threads to cores
> on the socket local to the NIC, but the FreeBSD EAL reports all lcores
> and all contigmem memory as socket 0, so an application has no way to
> ask for local buffers. Physical placement is decided entirely by
> contigmem, which allocates its buffers at module load with
> contigmalloc(). That uses a round-robin domain policy, so the buffers
> can land on a remote domain, and every DMA transfer and packet copy
> then crosses the inter-socket interconnect.
> 
> Add a hw.contigmem.numa_domain loader tunable. When it is set to a
> domain number, every buffer is allocated from that domain with
> contigmalloc_domainset(DOMAINSET_FIXED()).
> 
> The placement is strict. If the domain cannot provide a buffer, the
> module load fails and the requested domain is reported, rather than
> buffers being silently placed elsewhere. An out-of-range value also
> fails the load. The default, -1, keeps the existing behaviour of
> allocating from any domain.
> 
> The tunable takes effect only at module load and is exposed read-only
> through sysctl. EAL socket reporting is unchanged.
> 
> Usage:
>   kenv hw.contigmem.numa_domain=1
>   kldload contigmem
> 
> Tested on FreeBSD 13.2, dual-socket Intel Xeon Gold 6442Y (Sapphire
> Rapids, 2 x 24 cores) with Intel E810 25G NICs attached to socket 1.
> A DPDK application on socket 1 received packets with a poll-mode
> driver and copied them to three packet-processing applications, also
> on socket 1, driven by httperf TCP traffic (1000 connections, 128 KB
> objects). Measured with Intel PCM (pcm, pcm-memory, pcm-numa) at
> steady state, default round-robin placement vs. all buffers in
> domain 1:
>   - remote memory bandwidth of the poll-mode thread:
>     ~1800 MB/s -> ~0 MB/s
>   - incoming UPI traffic: 2340 MB/s -> 77 MB/s (-97%)
>   - power: 7 W lower (5 W CPU + 2 W DIMM)
> 
> Signed-off-by: Kumar Sanghvi <ksanghvi@zscaler.com>
> ---
>  .mailmap                               |  2 +-
>  doc/guides/freebsd_gsg/build_dpdk.rst  | 23 +++++++++++++++++
>  doc/guides/rel_notes/release_26_11.rst |  5 ++++
>  kernel/freebsd/contigmem/contigmem.c   | 34 +++++++++++++++++++++++---
>  4 files changed, 60 insertions(+), 4 deletions(-)
> 

Thanks for the patch, and agree that NUMA awareness in contigmem is
something that is needed. [Note that there was a previous suggested patch
to add this too [1], but it was never followed up sadly]

My initial feedback on this particular patch is that I am concerned that it
may lead us further down a road where backward compatibility becomes an
issue, when we likely will need to expand on the support in future. In
particular, the assumption with the implementation here is that we only
want a single set of contigmem allocations from one numa node.  While that
makes sense right now in DPDK, I am currently working on a patchset for
FreeBSD to add in multi-instance support for DPDK. If we consider
multi-instance and NUMA together, we need a setup where we can allocate
memory for one process on one NUMA domain, and memory for other processes
on a different NUMA domain.

Therefore, I think when adding NUMA support to contigmem we need a more
complete solution. I think rather than just one parameter giving the domain
for allocation, we need to add support for allocating a number of buffers
per domain. For example, as well as supporting "hw.contigmem.num_buffers",
we should also support setting "hw.contigmem.num_bufs_domX" per numa
domain.

That would likely in turn lead to more settings being reported out to DPDK,
such as the memory domain per buffer - or perhaps alternatively multiple
contigmem nodes, one per domain (backward compatibilty being a possible
concern here).

What do you think?

/Bruce

[1] https://patches.dpdk.org/project/dpdk/patch/20250506174941.1141140-1-jfree@FreeBSD.org/

> diff --git a/.mailmap b/.mailmap
> index 6d9e262cfb..e1c99d2ba7 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -915,7 +915,7 @@ Krzysztof Witek <krzysztof.witek@6wind.com>
>  Kuan Xu <kuanx.xu@intel.com>
>  Kuba Kozak <kubax.kozak@intel.com>
>  Kumar Amber <kumar.amber@intel.com>
> -Kumar Sanghvi <kumaras@chelsio.com>
> +Kumar Sanghvi <ksanghvi@zscaler.com> <kumaras@chelsio.com>
>  Kumara Parameshwaran <kumaraparamesh92@gmail.com> <kparameshwar@vmware.com>
>  Kyle Larose <klarose@sandvine.com>
>  Kyo Liu <kyo.liu@nebula-matrix.com>
> diff --git a/doc/guides/freebsd_gsg/build_dpdk.rst b/doc/guides/freebsd_gsg/build_dpdk.rst
> index 9dafa64e84..509e06a6ac 100644
> --- a/doc/guides/freebsd_gsg/build_dpdk.rst
> +++ b/doc/guides/freebsd_gsg/build_dpdk.rst
> @@ -107,6 +107,29 @@ Mapped buffers can be included in core dump using the following tunable::
>     Buffers typically hold data processed by the application,
>     like network packets, which may contain sensitive information.
>  
> +On multi-socket systems, the buffers can be allocated from a specific
> +NUMA domain using the following tunable::
> +
> +   hw.contigmem.numa_domain=d
> +
> +Where d is a domain number from 0 to ``vm.ndomains`` - 1.
> +Placing the buffers in the domain local to the NIC and to the cores
> +running the DPDK application avoids cross-socket memory traffic.
> +The default, -1, allocates buffers from any domain.
> +The placement is strict: the module fails to load
> +if the requested domain cannot provide all buffers
> +or if the value is out of range.
> +The tunable takes effect only when the module is loaded.
> +The NUMA domain of a device can be found using
> +``sysctl dev.<driver>.<unit>.%domain``,
> +for example ``sysctl dev.ice.0.%domain``.
> +
> +.. note::
> +
> +   The FreeBSD EAL reports all lcores and all contigmem memory as socket 0.
> +   This tunable changes only the physical placement of the buffers;
> +   applications should keep requesting memory from socket 0 or ``SOCKET_ID_ANY``.
> +
>  The kernel environment variables can also be specified during boot by placing the
>  following in ``/boot/loader.conf``:
>  
> diff --git a/doc/guides/rel_notes/release_26_11.rst b/doc/guides/rel_notes/release_26_11.rst
> index be758a0c02..9e66c6907f 100644
> --- a/doc/guides/rel_notes/release_26_11.rst
> +++ b/doc/guides/rel_notes/release_26_11.rst
> @@ -55,6 +55,11 @@ New Features
>       Also, make sure to start the actual text at the margin.
>       =======================================================
>  
> +* **Added NUMA domain selection to the FreeBSD contigmem module.**
> +
> +  Added the ``hw.contigmem.numa_domain`` tunable
> +  to allocate contigmem buffers from a chosen NUMA domain.
> +
>  * **Added division round up macro.**
>  
>    Added the ``RTE_DIV_ROUND_UP`` macro in ``rte_common.h``
> diff --git a/kernel/freebsd/contigmem/contigmem.c b/kernel/freebsd/contigmem/contigmem.c
> index cb9298c9c6..441ce51644 100644
> --- a/kernel/freebsd/contigmem/contigmem.c
> +++ b/kernel/freebsd/contigmem/contigmem.c
> @@ -20,6 +20,7 @@ __FBSDID("$FreeBSD$");
>  #include <sys/sysctl.h>
>  #include <sys/vmmeter.h>
>  #include <sys/eventhandler.h>
> +#include <sys/domainset.h>
>  
>  #include <machine/bus.h>
>  
> @@ -59,10 +60,14 @@ static struct contigmem_buffer contigmem_buffers[RTE_CONTIGMEM_MAX_NUM_BUFS];
>  static struct cdev     *contigmem_cdev = NULL;
>  static int              contigmem_refcnt;
>  
> +/* -1 = any domain (default) */
> +static int contigmem_numa_domain = -1;
> +
>  TUNABLE_INT("hw.contigmem.num_buffers", &contigmem_num_buffers);
>  TUNABLE_QUAD("hw.contigmem.buffer_size", &contigmem_buffer_size);
>  TUNABLE_QUAD("hw.contigmem.buffer_size_MB", &contigmem_buffer_size_MB);
>  TUNABLE_BOOL("hw.contigmem.coredump_enable", &contigmem_coredump_enable);
> +TUNABLE_INT("hw.contigmem.numa_domain", &contigmem_numa_domain);
>  
>  static SYSCTL_NODE(_hw, OID_AUTO, contigmem, CTLFLAG_RD, 0, "contigmem");
>  
> @@ -77,6 +82,9 @@ SYSCTL_INT(_hw_contigmem, OID_AUTO, num_references, CTLFLAG_RD,
>  	&contigmem_refcnt, 0, "Number of references to contigmem");
>  SYSCTL_BOOL(_hw_contigmem, OID_AUTO, coredump_enable, CTLFLAG_RD,
>  	&contigmem_coredump_enable, 0, "Include mapped buffers in core dump");
> +SYSCTL_INT(_hw_contigmem, OID_AUTO, numa_domain, CTLFLAG_RD,
> +	&contigmem_numa_domain, 0,
> +	"NUMA domain for buffer allocation (-1 = any domain)");
>  
>  static SYSCTL_NODE(_hw_contigmem, OID_AUTO, physaddr, CTLFLAG_RD, 0,
>  	"physaddr");
> @@ -150,11 +158,31 @@ contigmem_load(void)
>  		goto error;
>  	}
>  
> +	if (contigmem_numa_domain < -1 ||
> +			contigmem_numa_domain >= vm_ndomains) {
> +		printf("contigmem: invalid numa_domain %d (valid: -1 to %d)\n",
> +				contigmem_numa_domain, vm_ndomains - 1);
> +		error = EINVAL;
> +		goto error;
> +	}
> +
>  	for (i = 0; i < contigmem_num_buffers; i++) {
> -		addr = contigmalloc(contigmem_buffer_size, M_CONTIGMEM, M_ZERO,
> -			0, BUS_SPACE_MAXADDR, contigmem_buffer_size, 0);
> +		if (contigmem_numa_domain >= 0)
> +			addr = contigmalloc_domainset(contigmem_buffer_size,
> +				M_CONTIGMEM,
> +				DOMAINSET_FIXED(contigmem_numa_domain),
> +				M_ZERO, 0, BUS_SPACE_MAXADDR,
> +				contigmem_buffer_size, 0);
> +		else
> +			addr = contigmalloc(contigmem_buffer_size, M_CONTIGMEM,
> +				M_ZERO, 0, BUS_SPACE_MAXADDR,
> +				contigmem_buffer_size, 0);
>  		if (addr == NULL) {
> -			printf("contigmalloc failed for buffer %d\n", i);
> +			if (contigmem_numa_domain >= 0)
> +				printf("contigmem: buffer %d: no contiguous memory in NUMA domain %d\n",
> +						i, contigmem_numa_domain);
> +			else
> +				printf("contigmalloc failed for buffer %d\n", i);
>  			error = ENOMEM;
>  			goto error;
>  		}
> -- 
> 2.50.1 (Apple Git-155)
> 
