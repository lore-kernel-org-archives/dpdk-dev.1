Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7821F606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O2ZEcOIb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3120640288;
	Mon, 30 Nov 2026 10:45:39 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id C111240279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:45:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796031938; x=1827567938;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=yGIs+QBN8XTxa71rfA6x2blDTiOdHewpj7HMHzUxmzg=;
 b=O2ZEcOIbPDGh7sR6BRzgg8i3wwx9zd9AAwgoYlGWE8HTkH3ej5FjHZ2n
 I+5/kig6/hC5QhEOeaqAWnpoz4eZQ37Ft9E3eUDIbaYMdul9nm/u7Dmty
 M4lmbqqZRoccQ6sCwDkKBD/H/NLIDCBEIfbf1VhY+JkAJHzs1fVjG0lA1
 nISkNhry3e7Uhqs7uYfZqrq+5NTxDN1SzYb5xo8q27oBxvNfX6nE2XvX/
 bYCQpgICGbAsMBbcnsoEiDGyExFRgg6y2YRAo+V7A9RXAt0FIM7BY+iNc
 5g3X2hvpgpyAQ69TRgrPLcDqJaDXTENDATVWl5NqktzotcRF6IqP9P2Wo Q==;
X-CSE-ConnectionGUID: DoKgpeAdTSilblxXb8ZMpA==
X-CSE-MsgGUID: N7Zf4mL4SQ2JGTEu53G/yQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4770295"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4770295"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:45:36 -0800
X-CSE-ConnectionGUID: GGm4GyAuQ0G6P2o1aLFO9w==
X-CSE-MsgGUID: +VUMmbxKRXaEANBcB6mAAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13216230"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:45:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:45:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:45:35 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.12)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:45:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fIKOW9wuwlEirXHzQ44mwEBdQNj+aMFnNyZQgYiiXMJI+lgpSJVWdunzC6n7ZE5zL1hMUncCozreqSEOoi2hTqQ/6yICVF49HhA+kkwJ0ofnmHNe+xgF7nzApSaEplM3SuWF8ORlKWb0GK8sp6pMduUEeXrNZyeQ3jje0baVnLEUJxiVGvVNtKB5DNnfaYJoQ/Jqn/a3WtgaQAWQtTmb9RaNrwvfo5HnEZX2XypfLycQ0wyYnV48IAVB3lW9BwpVvLCKme1Yr2dMddjEhP5KScB/MsbbQBN281O5+OE0Vr5M4d464QP2kgBsAUNbOTb9zfZ2JDUpadRneCK0n90q7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yGIs+QBN8XTxa71rfA6x2blDTiOdHewpj7HMHzUxmzg=;
 b=VBYeJcAa1EFUAHWJ1qUlvxegTpwfDXMfPKJ0RvE9nk21HbQUQ1eqhxQ0NMh5aVq0LGCa5I+ZFyqmFaTmMIchU3IvdGteG/U7XTumnOP31Dx4nW1GkdognZ/O0LvbfefRvMQibru06xGWLvN+A3nRCLOQSdVp13vxxqaRALnB5pfKUOPHM0SB9BRaHhbk8I9a+YlHG6+UAPPzWfQFsdWu7TmsARSSPvCln8ninWXsaE/WqQsncwud0irGph/ALBUUu51GvBNzEZV8HhAeX7vhIc5hXR4yDy+s2Spf8TQXK+OXvSr6bYDmMgTBtMDMOVlhBW6cHoc1dHn8HwYFlezxHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB8479.namprd11.prod.outlook.com (2603:10b6:510:30c::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:45:32 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:45:32 +0000
Date: Mon, 30 Nov 2026 09:45:27 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Chas Williams <3chas3@gmail.com>, "Min Hu (Connor)"
 <humin29@huawei.com>, Jingjing Wu <jingjing.wu@intel.com>, Bhagyada Modali
 <bhagyada.modali@amd.com>, Raghavendra Ningoji <raghavendra.ningoji@amd.com>, 
 Maxime Coquelin <maxime.coquelin@redhat.com>, Chenbo Xia <chenbox@nvidia.com>
Subject: Re: [PATCH 34/37] examples: remove unreachable statements
Message-ID: <aw1Ft2m0rsUpo5qn@bricha3-mobl1.ger.corp.intel.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-35-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002752.2342213-35-stephen@networkplumber.org>
X-ClientProxiedBy: DU7P250CA0029.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::18) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB8479:EE_
X-MS-Office365-Filtering-Correlation-Id: 018d803a-16c7-459d-ccc2-08df4ec6acf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: h/gKau1JHd2zAaHPILv327UzWjBYtna4Y+JdSPxK2W73SKN2cFxSd0SQ5XQY1SoMWHHNGks5kZN/Yx0UCW5YN2Ny4NKYobn5bgWY2rs+orEYO7hegJaHATYJ7Qwjdzg0H4XnuAyaLGs7Q+Njm0yIP7mMDIExVXUXlhLGwlRKRF/i6J/zATJEUfm4mfo39w0dcVydGSedOBDv75Mk6PCpizPMELTPVBIm3Dpt71Jw39SBhvK3cZHswMJvWg+UO3QbeaormnOE6hrmdOYeEn1BS4c81P1nrPHjJNsuu/FV36PTGAX6pQoq6nLu8aMMxJrL8ThXCiMRVzGqzHVmc2wuLsgXiLBGaOQV3xfjdyyHjFB5MNCeMkuD5+UagiqZiLFpRCqSjxpQEVbvdEwt9Suj7Xj9fzam6FM51hiE6J89x3/WWCM7F7krto3KYb6k44LNsvqLLufF4gu4AjYTOV4A74g7FW/84HArIqNcixc8qBxzL+o7jQKMSNBR2p4KQ2Gu/1c3XSusDUziI6TtrpyNG0wmktiPrL3/bKOmUuHAt53U5GEpB904z35DBUlvJq0bEJfH/jllDqgLXewkWLlG9F5RU2zmHrqzE49cON+0AeCRxcAuXUxXa66trEmS9X0Wf8xve0qkooytC93gh1xyoiqnTmlYTXM59jQPxNmWBt8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rMxnBvst24VuXYT9qgyDVgXEzSiAf6TG732EC/L6j24FKW3x3GmSuNk/qLDm?=
 =?us-ascii?Q?X45Wc0cPHs3wQDybNjbfiVUySgSljYypR3OWKWuFls5Y2Px/n7JHCJwM11i/?=
 =?us-ascii?Q?K0BJaugrPnmv5EUhiZhNIlecGrRx/6Yf5+/n1XszF8HbtSRyksk0IUJNKFzs?=
 =?us-ascii?Q?NnPhNS9L5ZlWd7Y5BxT9zUhAinsgGRac6KtC33Kff6ukTKGiaGmInNWw6AuL?=
 =?us-ascii?Q?a//ZukgDNZZF7HNO0elltGweX3FCD2tEAFO0idKM0JXRmWE01j5poOf1uINL?=
 =?us-ascii?Q?18ZI8SMoMW/obZREiwZbfuafYXzSGMZWfF15/XsvIfO3F5LdtjtZHH1yDmek?=
 =?us-ascii?Q?ek++L96adskNTc3Ntq+Egbjex+vteb2PDd9JamUHSm63me1jf9LVIVZHEsFE?=
 =?us-ascii?Q?yXioR0LlQDSrDTWONM+GpEVMuY1tDVwZkXQ1hvkduRGxoS99UAmfKKQ4h+eG?=
 =?us-ascii?Q?QVSuO0Q3imSgZrmvajGyRHOWjTclj2rtSlAO5DIM57DFziVxu4a6B6tNByNw?=
 =?us-ascii?Q?xxk5UWjpTi5K6TleVMMrCV0Qo9T58C5KGXX3edvsvAXvVsxU8xDqofbO/Jvf?=
 =?us-ascii?Q?DV1IGkKWAcxqScXsFyUYSiTnw1FHccoJ3+YxRsuduDT8W55yFy/BUFvARgEt?=
 =?us-ascii?Q?OztKuiT9HXlH5X9S+EPU2aqhpC/RrKd8X9uAA1h6+EdxhzirjtAdXt63huCZ?=
 =?us-ascii?Q?xHh5OXp1z7K8CuKikKfvancXHA5nilG/K203w9DSgBR2Z+gn8FDAPIO/khk+?=
 =?us-ascii?Q?6Lmf8qkgJ5/5ICqvWmBWG39WfsEvJUSGtRy2NIHwg1ppb/Abn3aMZeMseu0x?=
 =?us-ascii?Q?WGnjXuVRhzWcVJeVRZYfvKArccy15pAJdzMQBC2MIjUUW5djI3hnBiyqFk2X?=
 =?us-ascii?Q?pXaP9rvyF+LgE3Ez0QehhrVqCcN38yzIWWlF98mUk/Ui3/pN9OdJBQhP1c6M?=
 =?us-ascii?Q?6dGnpVPlupqBdT3kUn69W1Y7cwxwfmCuns04OErTmcUu2oVQsLBHU0ldetK6?=
 =?us-ascii?Q?5RUFlkb6L3xlpLRDBnAcrm9VzhFq3Y+/enhqNw2wF+nvKUo23PqyvTq97We2?=
 =?us-ascii?Q?YYiPmzZwGHGBCqIHy2HqkZTbJZV7EWT33sS6CvXnsESr/EeUNLlfSF8IagTg?=
 =?us-ascii?Q?/H4RTvQFqhy1yFauBpSKvVN7dWXrWfBHg8PfuKEEEZbGNmf6NZiQBToxhB/f?=
 =?us-ascii?Q?GOJCkLRFsCJWsGNAAwYRlEB5eadb7cTi7n6lJ0aUPAU1LYl1Gqt02RR8TT1N?=
 =?us-ascii?Q?lpigkvX4oH/Wg/dFqGNePkTZATe9oMo10oLFzRiZ7IuUKP3Vp/gCVNSS9rcr?=
 =?us-ascii?Q?wO+44zIZBvpL4y236IjJhG/vRYbzcAGGIkAI1kMi7+i4fiE7y07OQLpmFh+X?=
 =?us-ascii?Q?jTKnjVYSp/2TM4KXDQPn+5AxX8QxYcB9aJYY9QVTrAn3CzLj54EGua+PRFMP?=
 =?us-ascii?Q?coUltMcEMOoVzmu4GZumz754NQehCDiYbMqbE8flhOBpkQ6ALlDQni3jYB+i?=
 =?us-ascii?Q?zz9nbZsenKX79qShQgg4PQf4fJOhDPs1giwDHtWiSNjaNzFvMo7EEj2jBcfV?=
 =?us-ascii?Q?Zui8tFbBjipRLKE04jlDzO8UDvP0bAy1Y5kmNNghUlv91RXvMxX35JOpN3s4?=
 =?us-ascii?Q?swS1MmdI3p2VkV5f3yf03mBpQOeyi3vudoqz0SfuGSg7+grdoAMdzwVdedQE?=
 =?us-ascii?Q?X2VTIOHM5kil390IZPlRX4tWPsJXrAzAEdIHH+c7z3fjfprz5Q0oVOjWtSGl?=
 =?us-ascii?Q?94immg2a3qXJNQMlOkFF67R2+nnD8gE=3D?=
X-Exchange-RoutingPolicyChecked: OV0+FRddgNJegxbmcDlHSaLzqJxXMtuLlzwSpe+tvulDBdo3fzEhV6KrEMJWAUoHRQbJ4HUKHBZwjoGKsloU3RsuBRRj35ZF+KneLuYzQ/Ts9NK/b8zL3cXPuf0szn9GwM4OKZ4HQb1sdwPZMHPpOeRrYlwUWub6e2POa/1UCNRF8m8e3kzPv+8UXsqApHjsmXhPEZLQVUKYqNrlwtwK1JI/qTfLc9dde9E1g4GouILksm6r4GA7pU29p9E86vFVHFjhCt8NdqxYBQ6rEpFCdb33RV1pJQ6HsXHgWETRYdgq711uk/g2xw41HA7XIwp+HD8J7SqwE0tBMVoiEbq2oA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 018d803a-16c7-459d-ccc2-08df4ec6acf9
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:45:32.3360 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KQiBySu/eDrSupKQ8EHOVytmDO01m4dNER+yGfGzE/2pb8N0r1fhujnJl8ggWARcDMnEeP8ZX4XKmRJeJOqQyvd+4e6GXiDuP/4ENvB9mIQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8479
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

On Sun, Nov 29, 2026 at 04:27:19PM -0800, Stephen Hemminger wrote:
> Clang with -Wunreachable-code-aggressive reports break and return
> statements after rte_exit(), which does not return.
> 
> Remove them.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  examples/bond/main.c           | 1 -
>  examples/l2fwd-jobstats/main.c | 2 --
>  examples/l3fwd/main.c          | 4 ----
>  examples/ntb/ntb_fwd.c         | 1 -
>  examples/vhost/main.c          | 4 +---
>  5 files changed, 1 insertion(+), 11 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
