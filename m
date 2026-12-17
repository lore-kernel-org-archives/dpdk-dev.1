Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAA7606B7E9
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aBanMyLy
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0AB72402C4;
	Thu, 17 Dec 2026 17:06:04 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 55870402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 17:06:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797523563; x=1829059563;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=7yqtBZTiWXA7XMmj5iP1XCUWYyCuovUwN8jRTyjlLhI=;
 b=aBanMyLy58enZqoUJx69RoD/CwYvFV7THNcmAbciTX6HY5Ekg2RIn465
 MFk7UJQLyEutuiFehnLYiQjihuQx7ojRAr2uwy96TBu1BIgyG7yz0VOK2
 pFBklaFImvCbnAzId7sH2Uu+8t8cyIOoP2C2WhIIcxjhw4DCfOv4WwPxj
 a/4p2ztZD8nZIaJoRjBUWkZC2tATaOhyxbmbiqUGi4NtUQlz8bfHX5Pc2
 a1jfO8BAdH8AO/iRQ4+7xjysnDteZQl+iPD3oUv7UOcUwvXRp0w5aezKb
 /EU7RyvqBjlxZvi65LxVfyKB+A9YoDHYYybKOXsXUha/AViMslkzu0s/V g==;
X-CSE-ConnectionGUID: yYQkAvCYR8KDj0BYc+r7jg==
X-CSE-MsgGUID: iOdbq1ygT7SoXcTN5aqJAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6549277"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6549277"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:06:01 -0800
X-CSE-ConnectionGUID: VId2hC3VTzy9bybiHY1OcQ==
X-CSE-MsgGUID: rq5GHfSSSuam5jnFsjT2PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19366651"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:06:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:05:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 08:05:59 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:05:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d4J4Hvi7DaFdhuOZpWpY4dtEpfeZT/7dKsDGW9rQgt159sIFfW8u05/Eh6eVzEuxhCYGdK5Z4KnXKYHNXmjQHAuTu/oeJDoWr/kVaUDMJsSbZ1+4UKU7ImLjR5GfVDDPhHBytGHq4fCRL87kRB6KIS9x5Dq/Ylz8sYp07gvg36y2l0zF0iz+x4XrqvrV/sPwFoJzGwcL9v/5ixzLqOu+ooKXd3jyhjabh7ekhzEB2YjWFPFZObyCmQLB+KXx20ZRJe0jPJ1gQvHhfzjYHf47ikLe4zsY821Zh+V1BpJ/AX8XVaz//zP/9J+npBDkzWlsbsVH1qCcRqr8cOIRoKHepQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7yqtBZTiWXA7XMmj5iP1XCUWYyCuovUwN8jRTyjlLhI=;
 b=ktFVYSQ4nj8bfTLkxJOWVr6LlhIORMpeoJ4sdxkbnUwq+HEhgzW3WIC0sEsfCk8ohrDc85YQqxnw/g+oWNzbKY1jhYFWu9u/7m4jGsd0lVMEpJK+ciFoTiJBC8f6c88rDs7v2tQLxPzycDXZVMfV7P+cwgcTkHoMZTNw3sbxXSCfyjGxBlN1cuHG3Odn191YbiLLx8VwBG6xr27ZZJPri7KFLTYCvWhDCHBxog4Dsu21FAUE3kUsDt5eocWWKHPyfh3Tf6JFpAw877i+xLOtrz7sZcbNMplzKWZObT7kyqzCaTdn5Il5XgnartpPy2zVNEq556F1Fi0CMLE6IZZ87g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY1PR11MB8080.namprd11.prod.outlook.com (2603:10b6:a03:528::22)
 by DS7PR11MB6296.namprd11.prod.outlook.com (2603:10b6:8:94::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 16:05:54 +0000
Received: from BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b]) by BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 16:05:54 +0000
Date: Thu, 17 Dec 2026 16:05:47 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Girish Kumar <2girishkumar@gmail.com>
CC: <thomas@monjalon.net>, <chenbox@nvidia.com>, <nipun.gupta@amd.com>,
 <shaibran@amazon.com>, <evgenys@amazon.com>, <amitbern@amazon.com>,
 <atrwajee@amazon.com>, <dev@dpdk.org>, <stephen@networkplumber.org>
Subject: Re: [PATCH v4 1/2] kernel/freebsd/nic_uio: add write-combining for
 BAR mmap
Message-ID: <ayQIW35efsTp-rcu@bricha3-mobl1.ger.corp.intel.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
 <20261217081629.2442-1-2girishkumar@gmail.com>
 <20261217081629.2442-2-2girishkumar@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217081629.2442-2-2girishkumar@gmail.com>
X-ClientProxiedBy: DUZPR01CA0191.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::20) To BY1PR11MB8080.namprd11.prod.outlook.com
 (2603:10b6:a03:528::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR11MB8080:EE_|DS7PR11MB6296:EE_
X-MS-Office365-Filtering-Correlation-Id: 40af18f6-16d1-48f3-fe4d-08df5c57a0ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|366016|1800799024|23010399003|376014|5023799004|11063799006|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261021135927099003|261009223027099003|261009221227099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: uX9kRoEI/dDXTcEAdIdLr+aoFgM2min++ST7MRALWzgVEj8L8jdv1zOI1tY14bnizvxJFauV0Nbkkqo6wTOuSMSynJ4DHI8ittys7MLBs7B6yxkC5Thn6UfH0KJPD/BcyV8PcCnzZwTeimFskgO4FIIJFcmN9a5qEQwF1McbUYzAoUIHAWr3k3kgKJD6gTuJvCf4mwNtmYZV40n8FwrU+T6aAUWhzrRUOkd/Br44o5nKTYxWDua/wyiBULvjF2VzvTlYqHGwhxGvTaTxpS8igtDNESQsJ9j7soOSC6xRS12y/DmInx++0/QN3kcSnVFFHkoQINvR6pFTdFsH1OXXVaxhhY/fJB8/3+ghosal8x6sVpLFsnxROdxIwh+tsDV8VQWhm1usnnISBaEOyGmpWoy5XpCasN4CkII+SZKXabMcWNdD7YAqLNJiQi1XlcrcWioTzSnLynyl84GpkQ1SxN2Azxe5sDu0laYhz0KPT9sgkc3gMDgHtQbTgWrJIYMgMNRbixuUTSw4v7Go6UJQCzRqEzhHXm65UBbOixW8aHTwaegjlbdRKh5wyEzBN/4iGVOXG7YLR3pECt/2z4nbQMk7Qxi9j4LXfVG0rsjG0gBhVXilP2Yrru9owdkTFVK01HMf79/vJM0/3oLB8r7TuzK1HY4cbvDSEgds/M4Dazs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY1PR11MB8080.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(376014)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261021135927099003)(261009223027099003)(261009221227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3zypBighHut2HQ52XMt1NOgRSxvSn6+CnEa0TziVZnHodauwO9Ph8Vqaj7Tr?=
 =?us-ascii?Q?HlO4zWl1OlombTguYLwSu0yM+K+wqp9tAr51TuKX2DAE7jrwLtkVnn8/LU9W?=
 =?us-ascii?Q?Fs6T75j0717XwSkEJluE6nh6PTjZZyGHXkUYgY5fADpxmiNqK38n5/DgiTLl?=
 =?us-ascii?Q?zqjYjkOe6Hq1eUMNaBeiwv9h6OcxPEuylz4px4XFeGAGwGIa94PSChf0zKAO?=
 =?us-ascii?Q?qkMpDtNgAMDYm5pJu/euZF5aA53c16l5Ti+eHtJmehraGegAmeKp8L16BBmV?=
 =?us-ascii?Q?m5uvzxCjcmoyNmgm5QEEceePenE1eYr2/+BEjOVlM9I4PKUsU5Nh6zyj+gZa?=
 =?us-ascii?Q?a7kd7af5xOCX8YEeiy1igPTQC7Fo0zeLmeurdsiP8Jf/yDbAfn8s3H1+VVtv?=
 =?us-ascii?Q?vpHUinckwZkZNE2Eao8HYY6brWsivfU57/Fs6Ap8N0VTd3cBb7X9ITPtTjo6?=
 =?us-ascii?Q?wfYJnRdXsYqYD+pxN/h9zxooX9AvfYNIv2jlOedS0AGztDwDpkjhI18G1Odk?=
 =?us-ascii?Q?XxZ5bhcGOYmlcjruxi6s4/xNuQDovyNb2Reh3ZUVirzfDu84lSjxRMF3e6kD?=
 =?us-ascii?Q?c8lcJ6k1BRUEmJNOxPytOW19fytgB++dCS/HtYXpNwJCDjGYjqnxl0j8JAD5?=
 =?us-ascii?Q?ZZ8D8xtQkHoa8qsX/zSififqezb3CQTq8jYilFDVn2DQhdXuZeyUGLFbnhKD?=
 =?us-ascii?Q?D6W68SlAxI7rJcewDtChXOgcLua1p+NnazjCVbVQ8f3qANEhpCif3YO3NntI?=
 =?us-ascii?Q?Eu8gjsoAyVqqfFm92j5tl2Xg7FsIX34ayBcecHGda22QnivmTmbH89LAlGY1?=
 =?us-ascii?Q?U7EP+QA+LFbNr7ujywzwNrstYFVaTZUmY1mVP2BlKFiTcjxu5/C9C62Jxtlz?=
 =?us-ascii?Q?6qlK5hrw7ELZxJLk++QNfptAmkwKGgpH4IMEc6TkEjI75tydWZJgdQ2JaEkZ?=
 =?us-ascii?Q?s9GF61w/hM4484FrlNtUZiY0whsj6i3asCwugRDjQfN0mTQHTIVBDelM3ve8?=
 =?us-ascii?Q?l2ogBupO5dkVQA/QyJoAF80+jXC1aFEtIDuB0T1ffKM7QwSvu+RL0Yt74n/y?=
 =?us-ascii?Q?nPIDVUlypvVchWiJr7T9NWmf5AdNxF3+yZPYPP+Rs03ROMX9AO/whBBqLH4D?=
 =?us-ascii?Q?UPEKGxlFQbM+g+3Mf/Jl3JqZ1uAkt5IIwsrLcMC0LC5l4YLPW0ISEdOl/xJE?=
 =?us-ascii?Q?Gxs4mELcDAVhtXaOz/37rB2JXvVVIfDNOP8xF8TnJXIdhAqxtk0i3IVI0sJM?=
 =?us-ascii?Q?nfwO/Z90Es/NUU7QlWQfScdG7CoVAUPbtPQ/DcuZBB7cRwAD9tLUTHsjvd6p?=
 =?us-ascii?Q?z7t920fU8o1iNLljMeSSY3U5mE3+W9Ytihqpi3jSLIhTyIz+lwAtpWrRbI8c?=
 =?us-ascii?Q?htQEIJtHovga2oxL/0hxYkrYLOdmOLzdhwgMEtno2y3Dm2q30WxYKww8OkXJ?=
 =?us-ascii?Q?BSqzv2HvLG8rmMMWOchqHJtEg6BdsAsEWUWoie7XkWtNnBQsuT6G4xhc8peq?=
 =?us-ascii?Q?W6BpkOQjp+0Lr8pwbX+Ane2XZ98W9So8+e+jKN6FATRVFzOqVOpc9Be/DXB8?=
 =?us-ascii?Q?WiFRscPAm56EuHF7RLx8TEVQxJwF45Ud426DxqSnEeAx3C5qmq1g2mwzMg9y?=
 =?us-ascii?Q?JUQ2I+gsNPCmEysn92R4qHxN0yTO2mhtLiY/zZdxS2lT1Ti4KIThyEFKm8Iz?=
 =?us-ascii?Q?rTnHM5gj8q/HlTFTzDBUWKnHA7q88ar/yG/3XLYfB7YAV6Q2NpozD+uLYPAI?=
 =?us-ascii?Q?GclpU2unuonDQCtOiYMrr6iPGmCRmpc=3D?=
X-Exchange-RoutingPolicyChecked: KkFrRRyDkAxRmmhXyWngSoct7/wAgK+L/SnTb1db56xi67Xyz5eKMVeV0s25CsdCwTHWGRie9pajvWoA8K+2CTZbHJimeAoXJl8jBRog4M1kDgj83EcP9jh90QkGgOvKcbWcAMTUzkg3J4T6l8hB7eS3Z1y6cg029wzgpd3sEK/e8VFmnHOvenEGPsGYgbOvH9r6td2XZxnDDcwJW+AYhvfB1x6CuYoFaHyKFLcsuLC5c5Dwf3yDwm/UxNENwmdi4U8IP/SiKvGrmv3nSe9RbmXKNLXCa3upirdEkrEGrQuoxqytPC/3TnPR/nJBBrz8BRjk2BiyCFTearKKynPXEQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 40af18f6-16d1-48f3-fe4d-08df5c57a0ea
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8080.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:05:54.4500 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uui59yY8YRzDwQju9+5Zy0ESOav0kn+cBukgJjcvm4BAcDNqMKCDFEzkNrJIOULpvyOh4dlmi1DuP0yQLifIlVDMT0KXBKgRK/R0mgbjVXs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6296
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:16:28AM +0000, Girish Kumar wrote:
> AWS ENA Low Latency Queues (LLQ) push Tx descriptors and packet
> headers through a prefetchable memory BAR, which must be mapped
> write-combining (WC) for good performance. FreeBSD ena(4) maps that
> BAR with VM_MEMATTR_WRITE_COMBINING, but nic_uio maps every BAR
> uncached.
> 
> WC is not safe for every device: posted writes may be merged or
> reordered, and nic_uio cannot tell from the PCI registers whether a
> BAR holds push buffers or doorbells. Only the driver knows, which is
> why Linux leaves the decision to the PMD with RTE_PCI_DRV_WC_ACTIVATE.
> 
> Let userspace ask for a WC mapping by setting a flag bit in the mmap
> offset, with helpers in a new nic_uio.h header shared with the FreeBSD
> PCI bus driver. The plain offset, BAR index times PAGE_SIZE, keeps its
> meaning, so existing userspace is unaffected.
> 
> A WC request is granted only for a prefetchable memory BAR, and the
> kernel mapping of the BAR is switched to WC as well, as ena(4) does,
> so that both mappings agree. Otherwise, or when the
> hw.nic_uio.wc_enable loader tunable is 0, mmap fails with EINVAL and
> the caller can fall back to an uncached mapping. Older nic_uio already
> fails such offsets with EINVAL.
> 
> WC is supported on the same architectures as in ena(4): amd64, i386
> and aarch64.
> 
> Signed-off-by: Girish Kumar <2girishkumar@gmail.com>
> ---
>  .mailmap                              |   1 +
>  doc/guides/freebsd_gsg/build_dpdk.rst |   6 ++
>  kernel/freebsd/nic_uio/nic_uio.c      | 136 ++++++++++++++++++++++++--
>  kernel/freebsd/nic_uio/nic_uio.h      |  40 ++++++++
>  4 files changed, 173 insertions(+), 10 deletions(-)
>  create mode 100644 kernel/freebsd/nic_uio/nic_uio.h
> 

Thanks for the patchset. See some feedback inline below.

/Bruce

> diff --git a/.mailmap b/.mailmap
> index a0096fb9..6171ba6e 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -555,6 +555,7 @@ Gerald Rogers <gerald.rogers@intel.com>
>  Gerry Gribbon <ggribbon@nvidia.com>
>  Ghalem Boudour <ghalem.boudour@6wind.com>
>  Gilad Berman <giladb@mellanox.com>
> +Girish Kumar <2girishkumar@gmail.com>
>  Girish Nandibasappa <girish.nandibasappa@amd.com>
>  Gong Deli <gnnnnng@gmail.com>
>  Gordon Noonan <gordon.noonan@intel.com>
> diff --git a/doc/guides/freebsd_gsg/build_dpdk.rst b/doc/guides/freebsd_gsg/build_dpdk.rst
> index 9dafa64e..ab89732f 100644
> --- a/doc/guides/freebsd_gsg/build_dpdk.rst
> +++ b/doc/guides/freebsd_gsg/build_dpdk.rst
> @@ -182,6 +182,12 @@ To load the module during boot place the following into ``/boot/loader.conf``:
>  
>      ``nic_uio_load="YES"`` must appear after the contigmem_load directive, if it exists.
>  
> +On amd64, i386 and aarch64, ``nic_uio`` maps a prefetchable memory BAR
> +with write-combining when DPDK asks for it, i.e. for drivers which need it,
> +such as ENA with Low Latency Queues. No configuration is required.
> +This can be disabled by setting the ``hw.nic_uio.wc_enable`` loader tunable
> +to ``0`` before loading the module, in which case uncached mappings are used.
> +

This sort of detail seems too low-level for a GSG. I think we need to find
somewhere better for it. If the WC flag only really applies to one PMD,
then maybe it should go in the docs for that PMD? Otherwise, we need to
find a section for it in some other guide, e.g. programmers guide EAL
section?

>  By default, the ``nic_uio`` module will take ownership of network ports if they are
>  recognized DPDK devices and are not owned by another module. However, since
>  the FreeBSD kernel includes support, either built-in, or via a separate driver
> diff --git a/kernel/freebsd/nic_uio/nic_uio.c b/kernel/freebsd/nic_uio/nic_uio.c
> index 00438928..ee5d9688 100644
> --- a/kernel/freebsd/nic_uio/nic_uio.c
> +++ b/kernel/freebsd/nic_uio/nic_uio.c
> @@ -14,16 +14,19 @@ __FBSDID("$FreeBSD$");
>  #include <sys/lock.h>
>  #include <sys/rwlock.h>
>  #include <sys/proc.h>
> +#include <sys/sysctl.h>
>  
>  #include <machine/bus.h>
>  #include <dev/pci/pcivar.h> /* For pci_get macros! */
>  #include <dev/pci/pcireg.h> /* The softc holds our per-instance data. */
>  #include <vm/vm.h>
> +#include <vm/pmap.h>
>  #include <vm/uma.h>
>  #include <vm/vm_object.h>
>  #include <vm/vm_page.h>
>  #include <vm/vm_pager.h>
>  
> +#include "nic_uio.h"
>  
>  #define MAX_BARS (PCIR_MAX_BAR_0 + 1)
>  
> @@ -31,6 +34,23 @@ __FBSDID("$FreeBSD$");
>  static device_t detached_devices[MAX_DETACHED_DEVICES] = {};
>  static int num_detached = 0;
>  
> +/* Same architectures as the write-combining support in FreeBSD ena(4). */
> +#if defined(__i386__) || defined(__amd64__) || defined(__aarch64__)
> +#define NIC_UIO_HAVE_WC 1
> +#endif
> +
> +static SYSCTL_NODE(_hw, OID_AUTO, nic_uio, CTLFLAG_RD | CTLFLAG_MPSAFE, 0,
> +	    "nic_uio driver parameters");
> +

As a general rule, we try to avoid using spaces for indentation. Sometimes
they are used to align opening braces, but that doesn't seem to apply here,
so just use double indent please.

> +/*
> + * Kill switch for write-combining BAR mappings requested by userspace
> + * with NIC_UIO_MAP_WC_FLAG. When 0, such requests fail with EINVAL and
> + * DPDK falls back to an uncached mapping.
> + */
> +static int nic_uio_wc_enable = 1;
> +SYSCTL_INT(_hw_nic_uio, OID_AUTO, wc_enable, CTLFLAG_RDTUN,
> +	    &nic_uio_wc_enable, 0, "Allow write-combining BAR mappings");
> +

Minor nit:
Is this setting really necessary? Is it purely for debugging purposes? It's
not a major issue, but if there is little practical benefit to having it, I
would tend to not support it. [Instead, I'd look to have the control of WC
entirely in the drivers. Userspace configurability tends to be easier to
work with than kernel. It would also allow per-device control]

>  struct nic_uio_softc {
>  	device_t        dev_t;
>  	struct cdev     *my_cdev;
> @@ -38,6 +58,7 @@ struct nic_uio_softc {
>  	struct resource *bar_res[MAX_BARS];
>  	u_long           bar_start[MAX_BARS];
>  	u_long           bar_size[MAX_BARS];
> +	bool             bar_wc[MAX_BARS];
>  };
>  
>  /* Function prototypes */
> @@ -87,11 +108,89 @@ DRIVER_MODULE(nic_uio, pci, nic_uio_driver, nic_uio_devclass, nic_uio_modevent,
>  DRIVER_MODULE(nic_uio, pci, nic_uio_driver, nic_uio_modevent, 0);
>  #endif
>  
> +#ifdef NIC_UIO_HAVE_WC
> +/* FreeBSD 16 (1600016) changed the first argument to void *. */
> +static int
> +nic_uio_pmap_change_attr(void *va, vm_size_t len, int mode)
> +{
> +#if __FreeBSD_version >= 1600016
> +	return pmap_change_attr(va, len, mode);
> +#else
> +	return pmap_change_attr((vm_offset_t)va, len, mode);
> +#endif
> +}
> +
> +/*
> + * Once a BAR is switched to write-combining, all its pages are mapped
> + * that way, including by later mappings that did not ask for it, so
> + * user and kernel mappings of the BAR never disagree.
> + */
> +static bool
> +nic_uio_paddr_is_wc(struct nic_uio_softc *sc, vm_ooffset_t paddr)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < MAX_BARS; i++) {
> +		if (!sc->bar_wc[i])
> +			continue;
> +		if (paddr >= (vm_ooffset_t)sc->bar_start[i] &&
> +		    paddr < (vm_ooffset_t)(sc->bar_start[i] +
> +				sc->bar_size[i]))
> +			return true;
> +	}

While correct, I think this would be more readable (and slightly faster) to
drop the "!sc->bar_wc[i]" check, and instead just do:

	if (paddr >= .....)
		return sc->bar_wc[i];

This will return immediately on finding the correct BAR for the address,
rather than iterating through all BARs if none have WC.

> +	return false;
> +}
> +#endif
> +
> +/*
> + * Switch a BAR to write-combining on request of userspace. Only
> + * prefetchable memory BARs are eligible. The kernel mapping of the BAR
> + * is changed too, as ena(4) does, so that user and kernel mappings of
> + * the BAR agree.
> + */
> +static int
> +nic_uio_set_wc(struct nic_uio_softc *sc, unsigned int bar, uint32_t bar_val)
> +{
> +	int error = EINVAL;

ENOTSUP rather than EINVAL??

> +#ifdef NIC_UIO_HAVE_WC
> +	struct resource *res = sc->bar_res[bar];
> +	void *va;
> +
> +	if (sc->bar_wc[bar])
> +		return 0;
> +	if (nic_uio_wc_enable == 0 || PCI_BAR_IO(bar_val) != 0 ||
> +	    (bar_val & PCIM_BAR_MEM_PREFETCH) == 0)
> +		return error;
> +
> +	error = 0;
> +	va = rman_get_virtual(res);
> +	if (va != NULL)
> +		error = nic_uio_pmap_change_attr(va, rman_get_size(res),
> +				VM_MEMATTR_WRITE_COMBINING);
> +	if (error != 0) {
> +		device_printf(sc->dev_t,
> +			"Bar %u: cannot enable write-combining: %d\n",
> +			bar, error);

Just to note that DPDK allows line lengths up to 100 characters, so feel
free to use the extra width to cut down on line breaks. (Not just here, but
throughout the patch)

> +		return error;
> +	}
> +	sc->bar_wc[bar] = true;
> +#else
> +	(void)sc;
> +	(void)bar;
> +	(void)bar_val;
> +#endif
> +	return error;
> +}
> +
>  static int
>  nic_uio_mmap(struct cdev *cdev, vm_ooffset_t offset, vm_paddr_t *paddr,
>  		int prot, vm_memattr_t *memattr)
>  {
>  	*paddr = offset;
> +#ifdef NIC_UIO_HAVE_WC
> +	if (nic_uio_paddr_is_wc(cdev->si_drv1, offset))
> +		*memattr = VM_MEMATTR_WRITE_COMBINING;
> +#endif
>  	return 0;
>  }
>  
> @@ -102,23 +201,33 @@ nic_uio_mmap_single(struct cdev *cdev, vm_ooffset_t *offset, vm_size_t size,
>  	/*
>  	 * The BAR index is encoded in the offset.  Divide the offset by
>  	 *  PAGE_SIZE to get the index of the bar requested by the user
> -	 *  app.
> +	 *  app. NIC_UIO_MAP_WC_FLAG asks for a write-combining mapping,
> +	 *  see nic_uio.h.
>  	 */
> -	unsigned bar = *offset/PAGE_SIZE;
> +	bool wc = NIC_UIO_MAP_IS_WC(*offset);
> +	uint64_t idx = NIC_UIO_MAP_BAR(*offset);
>  	struct nic_uio_softc *sc = cdev->si_drv1;
> +	unsigned int bar;
> +	uint32_t bar_val;
> +	int error;
>  
> -	if (bar >= MAX_BARS)
> +	if (idx >= MAX_BARS)
>  		return EINVAL;
> +	bar = idx;
> +
> +	bar_val = pci_read_config(sc->dev_t, PCIR_BAR(bar), 4);
>  
>  	if (sc->bar_res[bar] == NULL) {
>  		sc->bar_id[bar] = PCIR_BAR(bar);
>  
> -		if (PCI_BAR_IO(pci_read_config(sc->dev_t, sc->bar_id[bar], 4)))
> -			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t, SYS_RES_IOPORT,
> -					&sc->bar_id[bar], RF_ACTIVE);
> +		if (PCI_BAR_IO(bar_val))
> +			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t,
> +					SYS_RES_IOPORT, &sc->bar_id[bar],
> +					RF_ACTIVE);
>  		else
> -			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t, SYS_RES_MEMORY,
> -					&sc->bar_id[bar], RF_ACTIVE);
> +			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t,
> +					SYS_RES_MEMORY, &sc->bar_id[bar],
> +					RF_ACTIVE);
>  	}

No need to make changes just for the line wrapping, which is fine in
original code. [Apologies if I'm missing something here, but the two legs
of the conditional look unmodified here apart from whitespace].

>  	if (sc->bar_res[bar] == NULL)
>  		return ENXIO;
> @@ -126,8 +235,15 @@ nic_uio_mmap_single(struct cdev *cdev, vm_ooffset_t *offset, vm_size_t size,
>  	sc->bar_start[bar] = rman_get_start(sc->bar_res[bar]);
>  	sc->bar_size[bar] = rman_get_size(sc->bar_res[bar]);
>  
> -	device_printf(sc->dev_t, "Bar %u @ %lx, size %lx\n", bar,
> -			sc->bar_start[bar], sc->bar_size[bar]);
> +	if (wc) {

Is this the only place "wc" is used in the function? If so, just drop the
var and call the macro directly here instead.

> +		error = nic_uio_set_wc(sc, bar, bar_val);
> +		if (error != 0)
> +			return error;
> +	}
> +
> +	device_printf(sc->dev_t, "Bar %u @ %lx, size %lx%s\n", bar,
> +			sc->bar_start[bar], sc->bar_size[bar],
> +			sc->bar_wc[bar] ? " (write-combining)" : "");
>  
>  	*offset = sc->bar_start[bar];
>  	*obj = vm_pager_allocate(OBJT_DEVICE, cdev, size, nprot, *offset,
> diff --git a/kernel/freebsd/nic_uio/nic_uio.h b/kernel/freebsd/nic_uio/nic_uio.h
> new file mode 100644
> index 00000000..522fdb16
> --- /dev/null
> +++ b/kernel/freebsd/nic_uio/nic_uio.h
> @@ -0,0 +1,40 @@
> +/* SPDX-License-Identifier: BSD-3-Clause
> + * Copyright(c) 2026 Girish Kumar <2girishkumar@gmail.com>
> + */
> +
> +#ifndef _NIC_UIO_H_
> +#define _NIC_UIO_H_
> +
> +/*
> + * mmap(2) offset encoding for /dev/nic_uio devices.
> + *
> + * This header is shared by the nic_uio kernel module and the FreeBSD
> + * PCI bus driver (drivers/bus/pci/bsd), and only uses definitions
> + * available both in the kernel and in userspace.
> + *
> + * The BAR index is the mmap offset divided by PAGE_SIZE. Setting
> + * NIC_UIO_MAP_WC_FLAG in the offset asks for a write-combining (WC)
> + * mapping of that BAR. nic_uio grants it only for a prefetchable memory
> + * BAR and fails the mmap with EINVAL otherwise. nic_uio versions that
> + * predate this flag also fail such offsets with EINVAL, so the caller
> + * must then retry with the plain NIC_UIO_MAP_OFFSET().
> + */
> +
> +#include <sys/param.h>	/* PAGE_SIZE */
> +
> +#define NIC_UIO_MAP_WC_SHIFT	40
> +#define NIC_UIO_MAP_WC_FLAG	((uint64_t)1 << NIC_UIO_MAP_WC_SHIFT)

Why not just use 1 i.e. 1 << 0, as the flag? That removes the need for any
masking and casting in the macros, since bit 0 is valid for all int sizes,
not just 64-bit ones, and the division operation just removes the bit
without any masking.

> +
> +/* Offset of an uncached mapping of a BAR, unchanged from older nic_uio. */
> +#define NIC_UIO_MAP_OFFSET(bar)	((uint64_t)(bar) * PAGE_SIZE)
> +
> +/* Offset of a write-combining mapping of a BAR. */
> +#define NIC_UIO_MAP_WC(bar)	(NIC_UIO_MAP_OFFSET(bar) | NIC_UIO_MAP_WC_FLAG)
> +
> +/* Decode an mmap offset. */
> +#define NIC_UIO_MAP_IS_WC(off) \
> +	(((uint64_t)(off) & NIC_UIO_MAP_WC_FLAG) != 0)
> +#define NIC_UIO_MAP_BAR(off) \
> +	(((uint64_t)(off) & ~NIC_UIO_MAP_WC_FLAG) / PAGE_SIZE)
> +
> +#endif /* _NIC_UIO_H_ */
> -- 
> 2.47.3
> 
