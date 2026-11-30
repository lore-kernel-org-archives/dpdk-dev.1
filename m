Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BDD606A334
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 11:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fmvqfbzx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6E8EC40288;
	Mon, 30 Nov 2026 12:56:39 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 097C340279;
 Mon, 30 Nov 2026 12:56:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796039798; x=1827575798;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=tokpMzcXyv3mJgrQOt8mSar0PNUT8ye/8MCIUsvagT8=;
 b=Fmvqfbzx8KiXqfXhStdbPjUt0UKeL3i9kKcxy6wVz2N9Am9jeUt+spqF
 ZbzpVdH5Ot+m3SkD1jYNhiw+DMiqBvtLNlTByJx1t3wmm2buAv3TXkgAK
 L14TMwje9fQdJCWJLe8PvV92d4zFIX5ipbK1f3hRLA4mFYHcT4u0oxfAT
 DJgdky5GS1OEJhtQeyJuYVt87/euVW7UO/cxFTRf2Qmm53MnHf9iRz+fB
 vTPmiPNj88KHvRbSaWt4JmV9R1xaYfY68QkIJP9g+EG6akXZWLkl4mLQn
 fbDXZfJYFd7p0F9amRtnC3MMZ2knDPnd1BoXmSIWO73Tk52WQZIWllBYj Q==;
X-CSE-ConnectionGUID: eaZy/DKeSSCKgve6YwiTRg==
X-CSE-MsgGUID: WPjmgPrDRCCDE+zbAUiyHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4707622"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4707622"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:55:28 -0800
X-CSE-ConnectionGUID: bhjXdZy7SRu9GWUmz/3U1g==
X-CSE-MsgGUID: LDgdRBhkRmqxmIYbiUu/xQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="14674579"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:55:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:55:03 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 03:55:03 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:55:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UpuayM4KHwwBLdfCgVbpKPpDBpg27+HI5+XPn06jDXrYvVC82yszxnQqQ0Lw9EUl9+QekwhUhHR3JKzs6+st+0CBYkmEi0+NMjJyo0jq26J1j/7rDoyNhkDdZQZaMptIfSFrvP8e0coMlCQShFs22G1dOMeLfWmGWG/qKPn0cGp6IpfGiGWzX4SVbtnN0y8pAyMqPyY16zRFU+IPPmuUIAzVZnwgDNdp/iy6xpogb7Q67QWGhPBs+UxJCLet73ULWj2u3GSvL9LOL0EpNNBW+hUsU1iWmCB38LMjPW+7M21+udXi5nLFQa78hMT0A8Tevf3EnM0iNdwEvu1VY4yFOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tokpMzcXyv3mJgrQOt8mSar0PNUT8ye/8MCIUsvagT8=;
 b=lkIEYRUZEIkResGsVvKnYtxXH1ShC69uIeAD23eGUAaDBRZNm/3l7zeA2VPGEuKQ8Cg/jYx+/JwkcOszlbP5yoc2svMjra4sawjE6DjOn/c6OCRtq1ZISLJOjkHa9XE1xfBGPycAubEmfwm5jD6PsBcnjkUvIo0eV/H3ohVtAqDGjBxFetgIU5JX4W0qbPWfCkti+hlb26Kh5aDyeHL7GBfMFR11swAvtNZKgpKDUyE+1AcqNJSsg2LEoTojDlS5abx5cnngMJ/w6VS1g7qYRITjDsD0iR0+VtdwthAqrFJOAj6IyGvFzK2nfxBitkjOLU64nZuxM/AQGWIsBv7C2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SN7PR11MB8068.namprd11.prod.outlook.com (2603:10b6:806:2e9::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 11:55:01 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:55:00 +0000
Date: Mon, 30 Nov 2026 11:54:55 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Ciara Loftus <ciara.loftus@intel.com>
CC: <dev@dpdk.org>, <stable@dpdk.org>
Subject: Re: [PATCH] net/ixgbe: fix integer overflow in n-tuple filter mask
Message-ID: <aw1kD3HWWdgoqXRR@bricha3-mobl1.ger.corp.intel.com>
References: <20261116111450.9700-1-ciara.loftus@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116111450.9700-1-ciara.loftus@intel.com>
X-ClientProxiedBy: DU7P189CA0009.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::24) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SN7PR11MB8068:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ebbe2d2-9818-40e3-0880-08df4ed8c357
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: YClJEuPCSvJO4rIq01bcar1T6VGKGLr6o5jRsKHMRFh5OFsdvehi0E8+f73ebHo+YsRZmFLxwiPjK9WakQxWSmf0v+i57cyfyk4ocrKVHaLpk0PruQRU0jOOaaJ1ulP+mgJat/ofuNWP8MxdSvCP/BKWrICNiUhAu51T1v30WYvXdrNNl5n4jtPBlydof8ZQvewYugGOz/ED178emtDDnEnU73Pu4PPgQg+dN32cuCUtAy9ptiqPFwZM7ylCn28bCxnQqqTUkDT+uz/zuhzxkz33WbGV4QdCVam2Fp66pX5uiNd8TeUXRpWIy9huuXd+qS/ricniVXwAAxPaIgKyNUTU7RUwuk286zrIeDe+49QzS3sKkB+E76aoMI8tyaqZ3PeaZEMAtL7go4F2abW0JWcF3MP3d9GdTJovOW3ltMmby9rWlPLIVqK6k8p1AjoYN5UsAd3WoLi78Cj91VPsEUl/f9Aqu8MDaqXEe3vm69BhyXUYkwidefy43MOuX/c3/09E+i6kxTQRDG1V6RqLqRdhiRR8F6DWWDAlATQVmyebE5e2+XEl0/J/p4NPG6CIaSpOOOvyMVEYTZZp6xdakkIVdBRhcbOqm1wYr1LhWfiHPtf3J5zSRR7wPRyfd0ejyZBokX69OU9iusYoejRT3OhIfjsdBjymcXf5KyyFxhY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MJOs8Lis+NjWLOuaxVKIB/TyGiBoaMOb4qhvBch3ZktfpwmWb6GVsBSZUXXB?=
 =?us-ascii?Q?vke35qpWkP8X/nOaF8A9m8DjXcxXzKNbmv4arYITHdS3r3tnpANT8mPHp5ub?=
 =?us-ascii?Q?361NJoiYnu/AiYohxYQLdwK4tky+XqVQQ8kaIIZhRXif2ECugpRxxL23NeW1?=
 =?us-ascii?Q?ZcUDPaZdAXLe+Q5B7Gr+NkliSpTckMmCeQsO758Mf8J3/hOreaUZncmTnXCN?=
 =?us-ascii?Q?0XWpMGitDZBzIBgspuVPWMEgzpaHS2PDkfXNtx+Zi3Xk+IMMGLgNs+xj5JYC?=
 =?us-ascii?Q?SZ9awtMAoyzLRI4T48xP/maqLm+1hY9ZGAWUv8swrRb9q4D5Y+lBKtRpgs98?=
 =?us-ascii?Q?naQm+DDTgM2BBseIEmSkIk2/y358IjqIX6WG8BJanu9Bd2duO1nB3Oqd5bRo?=
 =?us-ascii?Q?SNV0lXxQ/boAalJteZn+kOVlgCOFRp78UINj9BtPxOI1aEbD2kbe+0fqHYy+?=
 =?us-ascii?Q?EY36vJsmjwJ2K4Y5sj9jgf0WoqwlO5ApnODn9znTVX/+WU0QIPRAMMp0dUpe?=
 =?us-ascii?Q?KBLvdLNCnK0lgGogf6KDqNmMXsxbdBimP4Zwb1rOKaiC5SscccPh0So3g1eV?=
 =?us-ascii?Q?5NwdjCis4vURj+fYQX8llPZD2Vae30TIKRKjTxlQIoaFBP6EamFAi8EP+85z?=
 =?us-ascii?Q?KqM5KsiDo8iRXLOmNZFpxDEZ5aJU07THwJW6q+Hwet6m2IF75RjcVOm20hGS?=
 =?us-ascii?Q?BWKAYYRtizBrPW1fReIUVkORX+pWvIbeiM9Y7J18IAThzrW2IysmmpVvfA5C?=
 =?us-ascii?Q?RRIXnaNA1Rua/T/ZdIRCwmKJVikowKgsJrCoHhokSen8syEgK/+SHHHpGx4Q?=
 =?us-ascii?Q?0ctkjzG/HG/t+nfB0hM06p/Kj5Q6Y2NYIpJfqrGoj8ZhVNJU9vsOYttdui0P?=
 =?us-ascii?Q?NyUMUzQHhEVEv7lNPk0e/wJjumaiFHuh7gYmu9h4z/Igiq1LXNWOtPMRKteX?=
 =?us-ascii?Q?nTx2pDFMwp3UfsJDypqrg32ZCQzHGFpwLCvhm6HQ9SmTsTIvHw5FBObw3NJa?=
 =?us-ascii?Q?CLyZrqrqTzw+YF5LhCvi85yXARdEB51d1154ds9P7PFFvPsOPWHJfGL3OhZ2?=
 =?us-ascii?Q?5RM62uFLGSkzAtTaMQhJeLSY8zOdq64i12MY1M1nXDnZclyeiy/VDNq5Tilz?=
 =?us-ascii?Q?wL4JSpSieMln2D5RSdHaEGDl9P4whV8Pm9AuzenTN/XlKLXU1Wd9toZ4CcMJ?=
 =?us-ascii?Q?ja4vwGqEf/1TDB5/6c1AaJgM2kv5rMwiG0u0c7g0uoMP+Vq4Lcmmkt3tc9vv?=
 =?us-ascii?Q?wAgTUVeZDdmBCDWpke9Ex4PhMajB5EZqiHwLJQMd3C1ZDRQr2VyOqfKyXRnb?=
 =?us-ascii?Q?O8kmhEoTshBhY2TDb+OYkN7MyT/Gh/TsbwcBM8cfvDf92to5X0vvs4veChL6?=
 =?us-ascii?Q?KK3n3P1uRj09WP2qa5IRGbxm7mIVhoJ7b3WDD8TV7oPT1Apfy5LjsCEE/zv4?=
 =?us-ascii?Q?wCSvMfuqCr+xcZxPepvUbgEF64xhfpKpoIy4YvirUhSMvhpgyddOyE2ggi1Y?=
 =?us-ascii?Q?6u0uksO2nzLO5qp0aeauzr8hCk/P2k9XU5PjYN69hmySM6OnWPyOhs1w/WG1?=
 =?us-ascii?Q?J5nug7rkjBYRBHfJqjesQb9cf3juBaSLpHlKNsEv0VhQBkQoYj90gP+k4kfP?=
 =?us-ascii?Q?VKWPrlk2K2kP4sRmcf371AKuDOn2YpN1qz+bI7RFQQ5LagHTNJfCljJ/mRbj?=
 =?us-ascii?Q?KosqNNaeE5mGop8Nl9y7eV2j8M8NP7Vs6i9Y1zjvSuC5Csy5shm0B3f9Q3V0?=
 =?us-ascii?Q?hFpduN2VgkuMAwM9EMwSKYWFFrM8eMA=3D?=
X-Exchange-RoutingPolicyChecked: aNw9jpePp1QsyNvyDmFSmqL2uqC1ipWYPkWo7cOkbgaWvBHWPBxDfhk1RiXiqTLFvjUII4obkTF+4P0MTkIG+qQDuvXgyBIu86g3FiGBOMh2EaMwuzGXoKC4WutGulPA6gaGgoVdYBXUWEo3swc05gis0kvU3j5cfvyThJ+J3UPnepQ6ScLCM+1eivBziYYlNswyBeCf6EyBnYC8rQL0KEyTaxCOUVe+NCAnsMKwHngVYeeEk2Kdvi5dpUvowlsHCVnHu52ym9Oo6+ZBMJTcPgDnGcG2ZYUiDBU8jFtvFYdT1EFSBF7yzPDWjWEQcTIrCCSxrz51wDjhRUZEgwEsXg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ebbe2d2-9818-40e3-0880-08df4ed8c357
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:55:00.8339 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TQR19d9UmJK1UeZm/G3YmY8UEbnVuKbYTZjwuHXbr4osjW7D59id0i8tF6y4U8HYQMCW0RSGOUeL4ggRsoitdOO3XcloRdUoJ5UXwOYDT3o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8068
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

On Mon, Nov 16, 2026 at 11:14:50AM +0000, Ciara Loftus wrote:
> The uint8_t 5-tuple mask is promoted to a signed int before being
> shifted by IXGBE_FTQF_5TUPLE_MASK_SHIFT (25). The result does not fit in
> 32 bits, which is undefined behaviour for a signed type. In practice it is
> harmless since the bit that is lost does not contain any useful
> information. Regardless it should be fixed instead of relying on the
> undefined behaviour.
> 
> Fix it by casting the mask to uint32_t before the shift. For an unsigned
> type the result keeps only the low 32 bits, so the programmed value is
> unchanged.
> 
> Coverity issue: 507466
> 
> Fixes: 76db0ac63987 ("ixgbe: add filters")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Ciara Loftus <ciara.loftus@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

Applied to dpdk-next-net-intel.
/Bruce
