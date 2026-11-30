Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B80D606A683
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 14:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UVPpkTYI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 841724026E;
	Mon, 30 Nov 2026 15:31:11 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by mails.dpdk.org (Postfix) with ESMTPS id BD6DA40260
 for <dev@dpdk.org>; Mon, 30 Nov 2026 15:31:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796049070; x=1827585070;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=BvM7bOA9fm8dz/WCnOYx8ByOYHnd9Ue1YbrwnkdwFvA=;
 b=UVPpkTYI3NthaP4BmRfesDRmWF8Ny7o2yk30R42AEWXShGpmPcNGiOrU
 HMnScF4lNSwi6Yhzpabh1yyHsX+Cix4z2Y8eav8X97cWrfSgt15Eh3iCL
 xF0tfJlHIqheRy9O+ymIlu+q0nr2Q496PQcLUDJhmD+MVvHUZNEiB+71s
 ANkQqM0r+uwvWsPhii1YpGR+lKorYIIemCorIdirYmp92JY4oYlaXUzxm
 KYEV2Plr3GF+uD8Y8QPhNOSvDkl9u70mDw5veo3fJyDKklhIkdh+NSuhE
 +KUObX58PEjO3/CSn9eFuGBnu+0hRbNIJFC0CZYH29CQ53wjH9gNsNFC/ A==;
X-CSE-ConnectionGUID: Ut3QZx32SNC1ALVrKFzUkw==
X-CSE-MsgGUID: aSVGcayxT9OQPd2r1PSOmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4787292"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4787292"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:31:08 -0800
X-CSE-ConnectionGUID: uq7yOgDQSPC32oi+uvlkKw==
X-CSE-MsgGUID: maPp1y7bSE6IrFkjzmEVbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13281586"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:31:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:31:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 06:31:07 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:31:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VLPUb3JCzx9YBMnBTdOcNFg23bTQIUF9hrKVle9SOFkN8SNe19GmSJ/+WWYTvRfsvOVS2pNSnKDUp8hAxzkU9nRLZJ989wuYl2hNVnPfYvSXrJUlAGxujU4t5eGEBOMFNf0kUMhTgEO27C6IKOoa4X1JXE25VB64+Y4+sRc61Niq1tbXGJY7kruPZ9eAhioamjxl4SheA/X2LpR2jNWCoO4SiR0GX6wgWunypdPBWF4jQcQ5IzbYvbLBI++Bwl9JErNYVWQNyMVSuKC34rPM9vtEBgo4c+3Wg7NXIOBGyakRwfJgZKyuA52gJWJ0z+x4ck/+yZ7IaN2Ll91F7myJyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BvM7bOA9fm8dz/WCnOYx8ByOYHnd9Ue1YbrwnkdwFvA=;
 b=EDpb2egTwgZv5Tj/riZ1wjLn6u1FSKbREFhwYKIRuxULsMQlZwzjhg9m04W6Pt5CFl6Crcm0zBhx4zI5YXWV6/Pmx5ElzuNYCRDG4UeIiOZxO7tmemhtT0xRXODcveCqi6wagtevXFYgpPR7T1RT/TSeSHiGU35WlMWyiQCimGtKtde0zX12GimazXo8MhKDeDczIUmaGgUcfsrRlYVLnRzqT2p/1Fte6dn29iqlKKqF0f4GZOq38LTWRxaMBje4jA0Pk7pnwbmrUCJKO7OBxVLikvwY6zLSIsmFoFSphohWkj1JdM1Zf1YVaXrBm9plqexXHw7v1QefalgG9l4dQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS4PR11MB669362.namprd11.prod.outlook.com (2603:10b6:8:502::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:30:55 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:30:54 +0000
Date: Mon, 30 Nov 2026 14:30:49 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Soumyadeep Hore <soumyadeep.hore@intel.com>
CC: <dev@dpdk.org>, <rajesh3.kumar@intel.com>, <aman.deep.singh@intel.com>,
 <manoj.kumar.subbarao@intel.com>
Subject: Re: [PATCH v1 1/2] net/ice: fix Rx timestamp and PTP on vector path
Message-ID: <aw2ImZusrjD8x7f2@bricha3-mobl1.ger.corp.intel.com>
References: <20261119051418.2852033-1-soumyadeep.hore@intel.com>
 <20261119051418.2852033-2-soumyadeep.hore@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119051418.2852033-2-soumyadeep.hore@intel.com>
X-ClientProxiedBy: DU7PR01CA0008.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::29) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS4PR11MB669362:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d945cb9-a006-43f4-a6fb-08df4eee8aa9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: /CNB7FCl47OlKlRjGEctqibrZgCRJMPG4SXYU4QBcJ4CptBqOr21n6QU06gwhA8nYfqzuwjCFDOnxKlGaNV6kym0QWS2vN8GzIKB1+QPwGCpHq1NJef78sE2IQoC298KmTs4T8Fv7fE77NWTEfHNEnbG2IPUV7QqqngVrzUVOpDyOx8Ci+hRiECOYxNfkkO6WLvLlh5/1sHqSwVpWDVZhLENooAzDLcX5xTN/TptfHJWpFHVonKy4jiKJk5jr9s9wT5PEJFrE/W8KOvjq7A/NIUA+cmyzPGAL0Mbx8cfrH4Lz+ODR78SI6Y9PoSowxNSl843vGzoBZgOidojdX4FLWex16xdDsxTSQc+fQ+//jXmY+wDI2cfFI3FTYaiKNKRAoLl7AKJX8Z5rKYdGz5PMRnXMZpU/fzAOmI8mSwkRcXsh995Rxilp5qm3Bu0Jeu0IIdJGE0JbuNHGjsgHciIumTlZ6CGfJqXFfeG1LAGnkGkjJ8vBnfIV1YQqEhBHoLOIhnRch9//yuSA94ssO7TCF8wh7+CG2huTabsyjF18bGvvA2MiBZGarSEfKGJZ5dREdZYMvXOh9kTAJh17jrrR8FjTCY3+k5WVjoQV5/XKJbgsk+GJnadVaYhtnhx4VOt6t6hPHBRSCKjeEiu82QzYrwPCRTogKChGTy6C0oryaU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9/JLxvnuuiJjBvfiOflYKBHny6aKIkbptdzIeQQhHK4wLLUyOcdXAcgUONfQ?=
 =?us-ascii?Q?Lh1yLd5mIjhpJTLMV7WCEQki/LGUJ1ODxzc02VZSpZHN9woiXGtc/AlKw/vL?=
 =?us-ascii?Q?cwKNKBhjSAl6BJNv7ePEztLB60EtiJ/eVw82BgIrQcWKKGBmKaxC1GS5OKRK?=
 =?us-ascii?Q?Nb9skaYADSanO49W3XtigQzhEp5TUAMa0et7DKTkqkvl/YUBjLI3+D9pqhrf?=
 =?us-ascii?Q?afdp8DBLd6byAEbARA6Lry5a1iQqfK/7H8BZKdeUmu5NGoUlo3ZNAknvrAzz?=
 =?us-ascii?Q?SDl8D6DLtGBER4soCyIw6vvd66f2JGAwQVwHuNeV6zEezoxD6akhcHDtMxJd?=
 =?us-ascii?Q?HY7W2Az29VjyJOvHM2u1R6uStdm89hbFxQ7lMqwfxeTOCTZlYlBUxveyotR/?=
 =?us-ascii?Q?+KFPYgVchwm/3ei3GFOVE39QNn1P94JL65Lw5iEH6eT9i+NqOtRK1KhPIZMH?=
 =?us-ascii?Q?zvmvmmcSuYbfSeoYx37zaCFDyNbTyB/n8vsYxNQiHV5f+D3gQHXpuusAArBC?=
 =?us-ascii?Q?RuWuECu+lcHwE5f1Z+WX/zPMQdVAJNyycjTRmzEqlii3QjEjLWIcVVQHjaTp?=
 =?us-ascii?Q?SSAR5GPaCeJ0aw8wyW5nSO5fc3zNR8cWjllI0MLQQrIIH3WRBB2xclkSOvlz?=
 =?us-ascii?Q?mwOSbd0QAKQeyro52QEUZWPXUrDXoT4GN9GEZXNqNJrnvEaIRzg4+gsottNB?=
 =?us-ascii?Q?SGv1nZgoeJ350xsEUEJkLcC6VxyrpKlAqnHpq2UaR/CRjeI39otliTAb2NZl?=
 =?us-ascii?Q?Fu+qhLjmlyuW4RdxrKJ2o2r8ScCV9lkM02X+6Znyvq8SygCU6qPJrVnqHOo/?=
 =?us-ascii?Q?HzUqP52TAJvLEDltlkBOLaV6XH46Ufze7FIzfs/FS7vUue6X2DQJxoMMkPwi?=
 =?us-ascii?Q?yaAhc3lwkDcXpXilPqmVEjrzI1nPiiGQUuBXqisFZFwNvn6X4/gqrr3fMscK?=
 =?us-ascii?Q?SshC3b4AG3ackwr21DrPpc9UxsJxkOpKJ/ix44U6vYpM2ZoiEN/em3XVUQGh?=
 =?us-ascii?Q?EJnlo9Uj3xcAyx8NX5q3qZJgranx8ZgQ8SHvEEe0texzuODS2JEc0ZcCEYJY?=
 =?us-ascii?Q?Ss8BIYXD8io2EfHgVRzjElhLsSPbRYQHFaUs3IN/07bohwyCulNAEWRTdcnM?=
 =?us-ascii?Q?ASDDGAj14FmPlYSNUm8xixyfHh8A7LczNcu7hIeGQOwADMXuFCxKitkstKsZ?=
 =?us-ascii?Q?KabQtduS0DHb/Adek7PVdZ8HxFR0lMnBsSaIzQoPD0fFvyX1EO+vCvm2Tb6U?=
 =?us-ascii?Q?m9u8o4MOD2Qf12JiJRXmdMyO5vPlfya2fSBs9amyV/DqS794L53hxPweKcP/?=
 =?us-ascii?Q?QaMI2KfmhX4t7aKKQQ+IRxAY1SSTXQ/TKusuYuc12qWYTLG+cdHbDtUgSW1h?=
 =?us-ascii?Q?xbXyP0/y+oRh9CbO6p0uj5Tz0jB0HVS6QUIBDvOPpLuX9JdNbaHGWzQLHuGM?=
 =?us-ascii?Q?haggk/2fMpFfmPwWSY/aY2AMSOsWCfRejuamwzIcUtJVlUJOtcE32fW7S9SL?=
 =?us-ascii?Q?qnEIvuzdCXu4g4FqsCFaMb3uXtTXOXFSQv3JvAh6+bWhnmj/CLFb+7ZEM5Zp?=
 =?us-ascii?Q?uhYramnxn/CwLJ9ODDQcW5WGqOif8aQCJ1MMXzwNhIpPTJEnC3MPe/rwAHn/?=
 =?us-ascii?Q?TZKEAV+2shUsrMzq7jUi+4B9jE/YxyjDYp4UnOhvpSfG7MfKcTqhf3djjQDq?=
 =?us-ascii?Q?T7bcHg1IYF5CHzRqdqhmVRP73NhtZ7vRk/ShxSHb540XTOOjO1utCAPpjEqQ?=
 =?us-ascii?Q?oWl/Q0dk8ankxfJfW+nNIMGLiJBsqnI=3D?=
X-Exchange-RoutingPolicyChecked: oywZkkswZ3EdeOmEPy7VNGVxE8vSuUmct+4bOVReaRH0j+T/kGsF1NwnVS3mz46qaXnl78zllZ1H82hLQT8iwBUxSp7KtcsfhPhEzy8CJKYbYkGCyR7d7irMbrFELFTb0inwComgDWPkCB4V26FafQrrlJ2lW+vDUQx4qnLdvzhuc2NfO61uH6iCB8Rm2aCvFgPYZB5Fc30vqLJD5Y8Oz1GjPnzg/bzuDfHc+hzWU+mPvTgKGk1ElJbJiCDv3iGhY/472+5Z23qFmk1sPWqge+WCsd+zxcnZyawPyG7bpln0/cL2oChqe5ISwUzPRa75172Te+IwFWPV/HF+B2De8A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d945cb9-a006-43f4-a6fb-08df4eee8aa9
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:30:54.7759 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vb9SZbXfbGfzf7XLKAHLwFOFiRvZuMqHFwTrQosrKtUr15rHJmjRyf0wfq/qD3wqY8y7AqOReIFNRXculW/HVdnrGV0BKB7UrnV1U3XQ0tc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB669362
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 10:43:59AM +0530, Soumyadeep Hore wrote:
> Enabling Rx timestamp offload on the AVX2/AVX512 vector paths
> introduced several issues:
> 
> - PTP packets were no longer flagged. Applications that start the
>   port with Rx timestamp offload and enable timesync afterwards
>   (e.g. ptpclient) get a vector Rx path, which never set
>   RTE_MBUF_F_RX_IEEE1588_PTP, mbuf timesync or the queue time_high.
>   ptpclient therefore dropped all PTP frames and printed no T1-T4.
> - The dynamic timestamp flag was merged through a 32-bit SIMD lane,
>   so it was lost when the registered flag bit is 32 or higher.
> - For scattered packets the first segment kept the timestamp of the
>   first descriptor, as reassembly does not copy the dynfield, and
>   non-EOP descriptors were fed into the rollover tracking.
> - The 32b to 64b conversion ran before the burst was trimmed for
>   alignment, updating the state with a packet not yet returned.
> 
> Move the post-loop processing into a common helper which runs after
> the trim, sets the timestamp flag on ol_flags, converts only EOP
> descriptors and stores the result on the first segment, and flags
> PTP packets like the scalar path. time_high is updated only for PTP
> packets so the timesync read returns the PTP packet timestamp.
> 
> Fixes: 332eb4ec8ff0 ("net/ice: support Rx timestamp offload on vector path")
> 
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---
>  drivers/net/intel/ice/ice_rxtx_vec_avx2.c   | 57 +++----------------
>  drivers/net/intel/ice/ice_rxtx_vec_avx512.c | 57 +++----------------
>  drivers/net/intel/ice/ice_rxtx_vec_common.h | 61 +++++++++++++++++++++
>  3 files changed, 79 insertions(+), 96 deletions(-)
> 
Now that 26.11 has been released, I think this patch needs a rebase and
update to add back in the timestamp offload flags that were removed for
26.11 by [1].

I would also strongly recommend splitting the patchset into two individual
patches that can be applied separately. This patch, patch 1, goes into the
net-intel tree, while patch 2, or any other patches targetting applications
or examples, needs to go into the main tree. Therefore, they are best
tracked separately for delegation purposes.

Thanks,
/Bruce

[1] https://github.com/DPDK/dpdk/commit/f6ce07ea9aad8e38b7aae08c2400245004da7c35
