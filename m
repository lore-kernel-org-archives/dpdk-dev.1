Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE7A606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D5SddBfM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E653D40288;
	Mon, 30 Nov 2026 11:48:44 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 6D46840279;
 Mon, 30 Nov 2026 11:48:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796035724; x=1827571724;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=uj9PTgRSesDkKOWJdXGYp+ObRVGl/YM2yPSfMBvyMck=;
 b=D5SddBfM/WZ1NpdSl3L1TcholCJcpHFuXptm69aRV6/2vIdEwSsyenL0
 VfNjTOqprq9tFwW/lWW9yrKGcQDIO7BbNN10vmtHeDt2jA17eUOq+dbzP
 1WQkWf6qV5klZwxohq7GB2d5isTN5JfB8OFn+rBabkT0RETVTBlJmGg7t
 +k43RdOKcowMnqLyKsqNy5SbOb45BVlrOwHrVwRzd8RjoP6jyiFe9jNl0
 i//7G6aTLm8OLhiCg4pTEiTbDhXw+KDWYjFL6UJCDx4GcAV8yLc4iKfpR
 BRCx5GgoWJzVBur1XUEr0kaXwo9BsPRJbPxL0X0+OfI49SVTBhXDITfvD A==;
X-CSE-ConnectionGUID: 6w7aovEzRVOjiWUu0X0CHg==
X-CSE-MsgGUID: MfwB5mBaSaK52mu57ZQBQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4910363"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4910363"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:48:41 -0800
X-CSE-ConnectionGUID: O4Q21Oq6S2aVGD8mMXXRSA==
X-CSE-MsgGUID: 8VtmBH5DSRmiabrtL1fbTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12691847"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:48:41 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:48:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 02:48:40 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:48:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EEdG4yUnLwGb4sAIg4Fluy7c2kXdzLZp6+51/Yv4ptH0e+VRgsDd6BYAewzXG8Ix50DWXAn5SMT+CyrUKOc5p9xDi0MQU46XEfmgX0wVbjZJWjjbb9zfJeHseftTnEffTJ8hIor9n/QohoBYxDjXK2FxkkasgrHIJaypUhfcjBOScD/y9WJrx4IDLGqPoG82HgNdG5gsmJLyf2ypOy9ydt8pz5U6olnSszw1H7fbsYq5Rk2HYgf3o8qw7gWF4Ziiim+Y6bSUaVqMRamWLVl3sKKqXIboDvEeiV3neraFy1I65Lip/kicdtlCOdHP4c1DxxPD7zztKxDX6vD/kr7vBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uj9PTgRSesDkKOWJdXGYp+ObRVGl/YM2yPSfMBvyMck=;
 b=mu/oXuGlTf2APMSwuuDVTQpAPmW8CmcP/G7mNg0wtz4xAm4WiJd3MHLqOo+Zd7V/RM/94A3DM+ktdxM2kroI9RdAwptDlQ5fBcyIGwmraj8saAERJA1DdMhFhgcKJ/Mqq8cqtwYHUA5L8Mnr8tFmWzPUbsMLHzWOHn+4IT6O/gPMn7YsgFSsouHQLndIVKdJfmprfea8BCIoFAxAh0sqjyRLybtQGXnW8ZSXvpsQ6Gt5rs9BxSEwoP+/vQSZ5nSbMXm6vr2t2MngxaPgVpMFz1pPzdJOYQWwsSECn705ym6900YyfgWyViRuNEZIZz4xKFlP60XllT338yUWlcodqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SA2PR11MB5162.namprd11.prod.outlook.com (2603:10b6:806:114::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 10:48:38 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:48:38 +0000
Date: Mon, 30 Nov 2026 10:48:32 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Artem Novikov <naa@amicon.ru>
CC: <vladimir.medvedkin@intel.com>, <dev@dpdk.org>, <rrv@amicon.ru>,
 <radu.nicolau@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH] net/iavf: remove unreachable flow return
Message-ID: <aw1UgBsIHLkHCOAv@bricha3-mobl1.ger.corp.intel.com>
References: <20261112114100.167839-1-naa@amicon.ru>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112114100.167839-1-naa@amicon.ru>
X-ClientProxiedBy: DU7P251CA0018.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:10:551::9) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SA2PR11MB5162:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d6d67e8-b9fd-4469-fd3e-08df4ecf7d6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|22082099003|18002099003|56012099006|11063799006|261009223027099003|261102123227099003|261021123027099003|261021135927099003|261026140227099003|261022105027099003|261022075727099003|10067099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: F1pCpAHvbz+CbllW466UZCNLznUkdXrkI860ROyIY5ZYIYg3ygFCXnpuRL4pkODvb6iCPXQnCo6+joiD2ftdoMDJZ/ihJmtxvgrcdZq6m1NLd3jO89FmP4Lj7trLPNLGX4/ARfay0zz/vFHUFib1I5gMwkeHOBIKuSDJnSy/oFM9BpccShGVYSVStXEM0sMV666DqIJiDn8VuBzdSs+EL7rWUA4CvH5fcCCIXbcpoXdMLHXvRD2qlwGE0UY6Gyl+bISVQe3m7WrP86JXIUAmO3/sNNt6jX1bTkY9G7iJQEAROkIHREYy9Bw8/wMcd6VjbvuHGAQ8GNr5l1LA/12n5Qq7J0NqZt6e5tuF1cPzP1s/C14X5sU5iXq733QfHmS1mFaZ2e1ID7SLf7r0hIt3uZCSMXg6nY69qmpnPwt9PRiVhKBxNZ27YAakpfR0Hk2Qlz4d++DaQ1XBzD9XoD568esgPKim71DmbSujq3hdLpdAQzoh1GVGGVozgU5FfykuQTo+k4jNAQyYd0EY9tMOl6fBiVM378IPS7gIJvi57803UVzAgljFRSq9pcZbtFib+96cwGJlOrca4QqcgZlSSc15ESthHSv4GUNsdLIUPslCK5l3N0psZnqsbU1D2ZplZ7Kehjcohz/km/NFEZL4ynuJzLXqTBY8HOyCt0idYZk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(22082099003)(18002099003)(56012099006)(11063799006)(261009223027099003)(261102123227099003)(261021123027099003)(261021135927099003)(261026140227099003)(261022105027099003)(261022075727099003)(10067099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?70Tn7y6RvWdHlEGwVySAlP+xGNx5tJDeIOFw5/gzfSVuT5R8PW6to5q2kVRR?=
 =?us-ascii?Q?1AbvPfAG93kLK+J0QtYIEGPq2U226Fdo3SWAhBNHjWPRSGo3wp3M4bw1tyZ/?=
 =?us-ascii?Q?mtzireLIwc2rofj/7FwmCf6hHJXmAbuaczokoPX9Ae2xoUSjouFjA3mJwQMJ?=
 =?us-ascii?Q?ULgqIR7Lem8Dr4fQwFd0Oavslak0sxMnFlFWW7axhqzAnAEKH3/02Eq+EPgk?=
 =?us-ascii?Q?oCXR6TzV3zmAeGOVWqnbPd/tiS1M4RcDAMu2ZSuDZ7AvnIH3c3R7O3RpZyvq?=
 =?us-ascii?Q?I9dJ+a4xW7GrmBpVS1CSRo5ezOAUUVPnatwGjW/28+u9vpHxYXyGj17ksAky?=
 =?us-ascii?Q?wY0azrk1BZOQ/zRp49thGid6/mqGL8niKHoRd6YN/NNxkUqM6vuG8KHY57XB?=
 =?us-ascii?Q?5Bk9RpPq1hJV084jvV9JS1+7KsQJ/joMFk7vk+KT1Kndx4rtfx9ORsJOLI7N?=
 =?us-ascii?Q?yPpdZGRClq1kl2Ne3xlLrGlceN+zRyFjS6oK6Ky3ICLCPhPFzot6QGGTrwl0?=
 =?us-ascii?Q?vuHCEvA+mt1Q8QvOnjNU3JSbxUqb4gsRGSIYuV4gHnmqyoSe73ttghe9A9G2?=
 =?us-ascii?Q?N5zIDbq1+sVLQ/7gsWlczkMANlzaOdvLJn4um1PUcflDzSnZ8czSPlyVEFYq?=
 =?us-ascii?Q?DPicKx7SZqXjGlq1BUBZDJUYgo//sqtXVPIMg47TJSJSAZ7UURxgeI+6236s?=
 =?us-ascii?Q?EnLUNU7S3zExcn88C4mlNmOKSE5Ut5beUwXD2TbBTIVuwdzgI8bvBQPBiAT5?=
 =?us-ascii?Q?DS1KDY4VH4WcjV8OZGhSPQ+ZfZ5cNYTIj1byxzRMx4rjp7Xq9GzAUIWE01bZ?=
 =?us-ascii?Q?t9k+OHNB25PrLAyqtIXEDDHu1RPm4fIGYo8ne5bZhA3lkW9Y7835kVhnA8eR?=
 =?us-ascii?Q?/Ekp8E2MLukF8brSncxeY5HYLd6ioVSBrwztu7tGPHQgBHvBii66Ubi2b5pH?=
 =?us-ascii?Q?LcDgmi4e3Aj/ZnaaJQgv/2rG4/blAz2p7QLBRptCQoBq7atdO54H8DyCU95V?=
 =?us-ascii?Q?U0dMt9WedsEQvF+wETAqcpGZUty08ypJ4DRDCpXmSYReRiF6fmx+nQ9jvndJ?=
 =?us-ascii?Q?OAjHOx4berexY2uJYf5ejCHkoWpksfqY5Z+dVK7ri990wsHbR8WxvI08t1w2?=
 =?us-ascii?Q?IIL24qFcho/uhHS1n3jYcj3dLdK1a00EcYhvp6+PD/xHVrI+QDzQDnnZcKdR?=
 =?us-ascii?Q?j+YOhobDSr5Gw+jukRkMeUpSuTkY3aUC5TPj/PjKqM5ed2RWqUXkd9gmIsOU?=
 =?us-ascii?Q?GDrBR7uh4RBTg43BsAAe97fhISuwRL5JQ1LZ+PPipzcj2Xcbl+5aFkQ6+ZIo?=
 =?us-ascii?Q?PdZvYROzo7apdyQ5KLxzO5qGRVotWHWlw9+b5pyW7YFUr8VKFowBbuHivuA9?=
 =?us-ascii?Q?WiBAaRy+Wfii9ZGSTe1cAKgxjk+y7K6VziTeMahysULgNJLiXpi1dqxm/Oxx?=
 =?us-ascii?Q?RUxw5a1W4Ps/+8E40GNS8fxB800Lw+IEe1BxQx7vKng4+UIZuvpVElgrryKq?=
 =?us-ascii?Q?nJYOjzqJ9DXSA3YHvOj9b7giRZUfdnCfRQGv2gMnChI2kk1HMCgcA8wl6cZg?=
 =?us-ascii?Q?xqxBc843q1g5fma1bzahMLE2Ke+jJYLsy8eTK36Yf6d75OIvh6RLMrkLczaz?=
 =?us-ascii?Q?W81VvxNW9r4pwYNm/NSaxCY2DOhkEwQh0wFuIcYYU3RJdjQ+QGcY1H/eRd7q?=
 =?us-ascii?Q?KM4Usm7iYDnSfkDdt/T74ovzaUCbpcG2TLl+wF5uXSsr8/rEevoq3svuILVo?=
 =?us-ascii?Q?w82zKlaaCUzj9V1y7mnkS125MQz9pig=3D?=
X-Exchange-RoutingPolicyChecked: fbQPjEIMGusim0FCKxxJ409S3/blQpWPXJ2otfYHmG0/MJ4dvHU3VNyX9tEjgkBG6Lj/x8Nkl1NV9Z1UPxU9NfvXl8sNkprvfp13UEVyV4nMOUNKBjwGcxF2uZuvWlgzmZUk7yK5ggUx4kUizjjMra+cCT+gnAl8XD3MMt0A9sTKRqoBN9Af4ir8C+EpmtrT4ticHAvIiTby4IfOtkJTq+D0Kn5PAO9CFXFUD5UNt6Yit+vtw6GbdNgiUG0syYZt+2FeSO+ceBUaqGVr6Mf6rEqpkgUDgh+EV36ofczs7VSHnM/CkjxYqGAAwNCp1KbuKMMQAbkzBqIIM5WvHE78nw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d6d67e8-b9fd-4469-fd3e-08df4ecf7d6d
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:48:38.1856 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zmXScf8pu5zyfYUFQSLCNzYADhM4TOtc7XBgpFUGCDJ7rryDubUr37srJtOHt6gf2WEXxFFMlBgF1ExkJrNaIN0CQ4d6OSsCL0IRHPpIp5s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5162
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

On Thu, Nov 12, 2026 at 02:41:00PM +0300, Artem Novikov wrote:
> After checking the RSS, distribution and IPsec crypto parser lists,
> iavf_flow_process_filter() returns success as soon as it finds an
> engine. If all three searches fail, *engine is NULL, so the final
> return 0 is unreachable and the preceding NULL check is redundant.
> 
> Report the error unconditionally after the searches and remove the
> unreachable success return. No functional change.
> 
> Fixes: 6bc987ecb860 ("net/iavf: support IPsec inline crypto")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Artem Novikov <naa@amicon.ru>
> ---
> Cc: Radu Nicolau <radu.nicolau@intel.com>
> 
>  drivers/net/intel/iavf/iavf_generic_flow.c | 12 ++++--------
>  1 file changed, 4 insertions(+), 8 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

Applied to dpdk-next-net-intel.

