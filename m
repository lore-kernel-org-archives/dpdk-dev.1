Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB3F606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YxPSYFkP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 94A00402B2;
	Mon, 30 Nov 2026 18:42:43 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 119CC4026E;
 Mon, 30 Nov 2026 18:42:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796060562; x=1827596562;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=AorHMTB+zM+OoV9EfXleIgJM0M7MXhHeuOHzwlavdac=;
 b=YxPSYFkPpgow9zzy0Rc1+9/vrMMKGshr2PdZ84muEGr3l3644KaHfO7f
 aQM7VlKLcGnqcRULaaUOuZOLRr30CWxNShDZnyBfWFjHcK09xHXTO8Yrl
 JteYSIHmMaz+PezkMuJlfxA4jbyzMMJ0LFG78TqfthtDgRKjAUdf+FWOj
 CHbJswsZb9GPXW0v1KqwG0hOHdd0pubLhjWH2isgNFJYQNiSTN2kRAJV9
 PFD92ljp3TBVhbZrwr3ZNa95jwAyZIiS0W0DAdwPbf7nez6MBvRPBUhKh
 7K7GbvIEaoYRO37Sz6t+HQ69IhYl8UV0koRtUCiaJLWPCEZU9nd+T0Ezm w==;
X-CSE-ConnectionGUID: /2kUA6cPQiKO+3ZfmCZILA==
X-CSE-MsgGUID: WVuE42ZoT2uEKOPj08sPBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4951073"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4951073"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:41:37 -0800
X-CSE-ConnectionGUID: XK42ELaHSNW0McZKESj2eg==
X-CSE-MsgGUID: 09Vi0VFoSNKQ7PPzZD/ZDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13497723"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:41:36 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:41:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:41:35 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.3) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:41:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dZXKZDB3krvw79OOpV1gtmrTaq834XV5fcDkAMxFy3XOExwdOHQqvAlWEo9qTM56cfODQ9C+pYO5KVgLHUSE1n2w2U7QICOva3z/nbbTPakZofQniU8YCHPaLbYw5ws+FWW/vUf1ePmfI7CUxsQk+AY3bo3aLI+/BEn2o+AEuRZva2VNGkggZGeg1xwp9uNvGnvMxUTbU7cjrHn6acw4WtLtGoO4onkfebxFSvhDMaj0klxMK+ZcXGI01jPLnA1gn0UzEdK82nT252mO3+mfo8Vryx+eGjGF7gK0oAmpHqt55NLcRec77F31Q4h33sJthAMbejv8ywf8tkrd7vDOEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AorHMTB+zM+OoV9EfXleIgJM0M7MXhHeuOHzwlavdac=;
 b=kzOAiL9x8y9cved/AyfkwLDQaCVrH8bThm6a7lhZ+wCX/rV6u0tj74htsL1kqJR6WNzZ0/gfEdaF7f/mWTc2+WbS+vb4VvdspkjAJpW/CdLQqlV5VbSaFVdJVRGfVlRxFKnbXAzx2H3QR+ByEmhliT8ZtEFVuanMPP1UoPOEOsBVuOuI8C0M1rFr41rjINPq9tfCu47/vSZwo7K+hRbzRdCW3EhrTxYOiiksz82NBSM2aJGp4XiE27kk4BOVzqgMKk3NUkXcKATN02I9ZPTzHOID4Fp6+aZ6ECAIjtsB0/LmJBP2uFlW+71/FgPFUdOyCu7ax7UVlamSQkIb/AwkCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SABPR11MB9939.namprd11.prod.outlook.com (2603:10b6:806:4ee::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:41:32 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:41:32 +0000
Date: Mon, 30 Nov 2026 17:41:26 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 4/8] net/ixgbe: fix MAC address leak on device reset
Message-ID: <aw21RgRhq9yr4Fc9@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <c03f722c929fdb5a6d1641592ea4b56e1e31ca1e.1795959867.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c03f722c929fdb5a6d1641592ea4b56e1e31ca1e.1795959867.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZP191CA0053.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::21) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SABPR11MB9939:EE_
X-MS-Office365-Filtering-Correlation-Id: baf68682-84d7-47f2-0d05-08df4f092bba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|6133799003|18002099003|261009223027099003|22082099003|261102123227099003|10067099003|56012099006|4143699003|11063799006|261021121427099003|261022105027099003|261022113327099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: KNgVg1UtAaAbn1XZsSO12+8z6j+HqAkAVOvKQZ5CmaPkXEVByFsq5Pkaz16oOKk/zwt2jSyGse3qxzxY/WJCpDSa285GgO/u0SK5JPdn9ZDW8X30iu14GSsmvSvNPTNs0kkPIyP5kzC0AY/iRL4L9JVLb9zfNMHrVi0eeQVJqFg89lW9Decu/XZmDJ57u52L+jWuISfsXWNCQMIKxnOzbrt7MONMEOXXYU1vE2vJMOhPH4e6q8m07iAwbaBZEyH4J0mqHQqE+j6aNTGs6llovh29fvW5KhEercsf0wubgXIiAjdXeSbcRXbR4YnLKcyIkqP+zJPbDJCH9wt0eU7x337z3V9VYtIwVMBZjcINiq16Bwh/fVlphKlvkeLbWBaL4M3uUZDIXfzxS6HxUQicSwDi2q8X8hA9E/267C3oVTAVR6V1zzKQsFzybwpYTklSC06POWdZ5i6m3VdG7DeTAka1LzsjEZRVD0+6a2c60G9LIvDv0XFrPHtcOzZLPrnkLYRVIASYVMBXCzYKkLSbX+myENEj7CoJoAuvuL9dyqu7eG09N/CqoDlkCY/+4npmDXsx1VdnJXfipmT+gSRzQk0RWvSaFrVGYGxcqyPoYdQyTRUIYECHvVp+Xb+dKgCFNaubrqFtZOgQZMN3xRkDUIDPCNjqg5gd5sx71Gdj0i8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(18002099003)(261009223027099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(4143699003)(11063799006)(261021121427099003)(261022105027099003)(261022113327099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?z5fMCzssNg8AWjUOpA7R7wWh44Ui6EE+BZFSZvzKC+EI3rJoAa6jzdP76/dL?=
 =?us-ascii?Q?DXeavRe+FCo/1dFkI8ZXmSCudMoPJUo8zGvvR1F4op8Y4PJmCIYFoVbQdw/I?=
 =?us-ascii?Q?tXe2AZN5FUJ1cX6PME9sUOBzQ7VYqAtf8oUA6k00ZrL8QDw5PnHJMFJIsC5R?=
 =?us-ascii?Q?VDjuzxagz/gpqP+OUG+AlrhM6A2W+Ezf2fSX9UJWdDzhkwWnUEcNXK2L9L4A?=
 =?us-ascii?Q?08X6Glr2d49c2lvbG2LIbvE5To/eutWenUYra2bSiFCecniZA8ri5lw72CLU?=
 =?us-ascii?Q?iSaS2KWAdFavwnXKjXFYBaLpv7Hq+V9T1v5VTh7vb3w93+6bRgoSJoGIHzf3?=
 =?us-ascii?Q?EfCQGh0hKiwLUTax5+A+Oy67xdap373/MJydwiBxS985b18oBxBploFlAnpK?=
 =?us-ascii?Q?TamUF6XKbCwO+dtXVaKj+Cnppt3MTxHKcnocEpkTcogbOG4hS1ZDqhfysMqK?=
 =?us-ascii?Q?JduHsRahZnnpGnCJwcRw3SAwZFm1OQWzLrMjt3Un41TZF2/CyznJ23o7NH4i?=
 =?us-ascii?Q?6tQ1MZAbocc9esbqwF3GZqODvrQb51IOQxt9qBITtT+5xHl6gBpc9YatixDu?=
 =?us-ascii?Q?maXHWbc2RpMk4kR95DxTNGkD7LXerlieL5WTZxPM05wHb6eHbEmiGZdlenRl?=
 =?us-ascii?Q?aNjGAjQsP6GRcte2WecNNH/cZt4DHVEubiao8kZ8EoaTfmN6znpj6GvOzEWu?=
 =?us-ascii?Q?nBrqt50soX9jxZcgZs0FDt2nsxqOOxvZXfzcXGcqgbUW8f7Yv0EyoYTy2K7X?=
 =?us-ascii?Q?3S+U10IgY2pP6kM7xHNkMr/w2h3rRQ8XtDfWxl0yQ+X53B8CklAjXA3QP/KV?=
 =?us-ascii?Q?LvOw91AVQG/skfwh/DR25uLkBAuBnOGpUWmKczyyknqQjwyO6g5UxFyQ4UcA?=
 =?us-ascii?Q?mo5AyaLhVGNNmWmhwRa2sGoTwAf4iyyDkOzlycvbW7s0hNRAhtpWk90LL64A?=
 =?us-ascii?Q?R5h1vm5gdrlbkF44jg/F1NN+OOdbbkTr/BzJAijlTc9biw4eM+GVwMyGLBfW?=
 =?us-ascii?Q?M3n5Ii5dz1xnc22quMr5KtKtCLh0CibfGyvU7CnDA88D8OMgRPXNFYZGPH84?=
 =?us-ascii?Q?IGwe+QatqFbKvdFHA5ixE7YtmC0VxMZ9mzKaWs3XOmsZh0NZ4e1h5BmqO0R/?=
 =?us-ascii?Q?IPo1JYDB6d4Ym2zD0nPY3oYDjdN1eOTOyQCPAubD7aLT+niOl2OALGuOaG6F?=
 =?us-ascii?Q?VBIyDbcgSIHaumn013UcbWJnsnw6lOtcz623XKMB2w6ffD9ANfQeDkcxgCzA?=
 =?us-ascii?Q?Lg8P3jkHy0EH0fBfUw4XPynV5xdRjeebWYUOWQZ4IxXRrM5lZLE+9gNM1Xly?=
 =?us-ascii?Q?jsWkimN+J0B/6vkjsga3iCuTwxzueRxoIEOhLDX8ecYheI7XmKOAE7KoyqIC?=
 =?us-ascii?Q?aZ4sppPNoCSZV+51IARzXxc+BYJmJblLjjMXuO5sRw4VL/wefECiAddjEXa5?=
 =?us-ascii?Q?LJ5LR119PO+c8kHfhcfPrqlg+ocTJRyl8fUrlSUCAlqKYpMqmlnmLjGlCi16?=
 =?us-ascii?Q?Yp4yGlinS0llpVcTXN7WllMa6NMgejNGNXvq+B//Nry5twi9d1+u44USumIg?=
 =?us-ascii?Q?o9lDlcDpEEcXGhWIAyGbzA7CzRgKz7tP96mVdTD2RBQHdU/7cMsG9pOt3Slt?=
 =?us-ascii?Q?Eyp8GxQZRAV3M2tA3MWwy2ocrYc6wHynsxJnmr5BzYRFPOkx59Mx2N5/Mu4v?=
 =?us-ascii?Q?giGbLVJHhguCdZqIdPAYpqhNaqouZgm+ce60wZRXw11JJns+r20QgTCq4FYh?=
 =?us-ascii?Q?yansMKBK8GlYw02xVsyP0h9y0KCDvhk=3D?=
X-Exchange-RoutingPolicyChecked: HTiuimJ3quVL3ogpSYokEBpKnt85ys6QR/R67VBOsiYMtlmZLsseRa9tbfMDu8/lnBIO9HS/Bmoi6vwXcbprL9kf9b3G5hl8E8Dh3VHSwEbrJgyfhCr15Zj8zKOeJJYewiK+e5Am6mBRFWP6LtrTHWTS9ki3eun6KHc1FSjNvscZaNsMrMI3vUrkwFUbFOJAsRcp00TruaVyIKoKDbVYd/lESaNIWGW1FodsidVHyglFnIfG38hGgK1J3dkcy3y7Hlu82DTE8xvUJOcT88t6uIajTd2tbzt/h7G58VG7AXoGX00jFbIoOnezu5C+REGqIRMf9lwysH23MKAhQYmyvA==
X-MS-Exchange-CrossTenant-Network-Message-Id: baf68682-84d7-47f2-0d05-08df4f092bba
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:41:31.9370 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5fB5amXYSf09A6rfW9fnnVOx+JLsJlNm0e4llFc7sDvLno266dYRuqcm+oeAMEajqsK5vHLfTvsF8W9ggLD3MW4Xz56RxxmV0Nd4DA1OYv4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR11MB9939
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

On Sun, Nov 29, 2026 at 01:53:09PM +0000, Anurag Mandal wrote:
> Since the MAC address arrays are freed by
> rte_eth_dev_release_port(), the driver uninit
> functions no longer free them.
> A device reset runs uninit and init without
> releasing the port, and init allocates new arrays
> over the old ones.
> Each PF reset leaks the MAC and hash MAC address
> arrays, and each VF reset leaks the MAC address
> array.
> 
> Free the previous array just before allocating
> its replacement in init.
> Freeing it in the reset callbacks instead would
> leave it NULL when init fails earlier, e.g. when
> a VF reset returns -EAGAIN while the PF is resetting,
> and ixgbevf_dev_close() would then walk a NULL array.
> 
> Fixes: e16adf08e54d ("ethdev: free all common data when releasing port")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
