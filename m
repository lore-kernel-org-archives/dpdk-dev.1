Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE57606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ba66KbcY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 07CC2402BF;
	Mon, 30 Nov 2026 18:30:53 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by mails.dpdk.org (Postfix) with ESMTPS id EC939402BE;
 Mon, 30 Nov 2026 18:30:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796059851; x=1827595851;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=dNp71IgGsLGVje3BRO4HEJP9ra9xRSEuIyOrit9nwZw=;
 b=Ba66KbcY/G8fgbM9ktcec+tUig3pcxkefZadt9SadpFJ75Iqj4ajomq6
 BSVtwykWg4PvXWSEyiZWbCb31atRZWxV5PcQ1bV31HnqjbBjAL0Q0r7NM
 ++L0OrrtgrIb3RJDcEUoCn0Kd0tqp7AORVLGUYsWiZwnrLwHulw3r/gD4
 sUew5iaUv+BDFudKQlkPO6z53DO5EE4jBEgIv3IZx2QR2R1t1szrdcp12
 reN/0YuZLUnCZPqHJFWU7DcNCd8t1i+d6M5M5Jkzp8/gaaRi7FGLY6qcx
 OHXTZmWjxhEOJGLuik9Vu+H6H+9Dqq8IQ5+TLsKecuLCEapCsO9D+pIM1 A==;
X-CSE-ConnectionGUID: ozyM7ylxQtOnhjrEHGeAHQ==
X-CSE-MsgGUID: 52tl9kr3RDSVZRXTG0lEKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4900946"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4900946"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:30:49 -0800
X-CSE-ConnectionGUID: MuM+3HxDTNiax5IE1sngFg==
X-CSE-MsgGUID: iX2Hn2FjQg2Hpr4cq3uyfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13124998"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:30:49 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:30:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:30:48 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:30:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eDrQ6k5eA3u3MPqCixkwTIJMmmK8aNyGHkJiUDRs1K5uniRz1NijOgGWBYg4VHaMeIWCGZIgtCYDfva1mN3UYQJG8vHQ6JkcL9l+fbnSX1AFETArh6qKO7TKq0XqBEZL7d4+K0oni19yxcVD3m6pTfvBkQXWCbyKH/qq8lPq3aAR049hzqeQoDzhZXXa13/Juiy/4sQPkO4B+yec5865Hq0rBcGtgYHgF+AYGlvgmWkYin08oBnR3cB9q0u4K5OmhLnEO48kTa208BtpocLLX+NbDxKB7wqVw3T4biRPzujcSvcT8EWHpeasqnRT1nBNAxNOsfMKKwLuDPig9AHBfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dNp71IgGsLGVje3BRO4HEJP9ra9xRSEuIyOrit9nwZw=;
 b=nyeWrX5suIvOBHbps2N1Zvxs9YrMvbGWaS+M8ARCLEP1b2NJQnFX+/QGmRu+AWBRjIym98vXgQaPHpsAPBWunONTfGGFqeUgyOuaW02w3Hl/hRCjuKS4v43TdrCD1/xMuI4cGjSrw7eczrryx6CqO6qr0GADZxmKELH+L8ErIOLLSyWCB8mu9JHraf/gyxJ14jZX0BrmXKpOA2aYmNKGk43gwl5IP3F8k1YbW2WoWmzUpp39Ii4R23PK7azcHjsDDAOnX++Bvr9EsMwJgWNK/YZx0t8GLmF80SQrqumPTIog63NcF14kOp6UTKK96Ir/UvYyVvwyCFU83kJXEbEsTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SJ5PPF12B0A4A9B.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::811) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:30:44 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:30:44 +0000
Date: Mon, 30 Nov 2026 17:30:39 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 3/8] net/ixgbe: fix Rx mbuf leak on queue start failure
Message-ID: <aw2yv82yRif2M7DO@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <2f00296e0855afda6acab216a576210ff2ebd8ea.1795959867.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2f00296e0855afda6acab216a576210ff2ebd8ea.1795959867.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0117.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::23) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SJ5PPF12B0A4A9B:EE_
X-MS-Office365-Filtering-Correlation-Id: 34eefe37-bf17-49a6-d755-08df4f07a9e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022113327099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: iElhal4LfIobSAZu054FmBOsDrPvfb21ZNXaBG/QL1rLE0hCRhjW4YSjs3Mv9gEBhZ0hbA3nmqI+KT0qiwGQiMwiiUTGs26fW4Lm3eh8qEZBwkknYGexmE5xwy8JefDj3OpqonGHkA7yhSuaRnTVGuKaMhg8Ksw/PA9Ys7harSW4DowWzJmeiPnfNfCX6dtYHG41swmjEwwHdeT2R3ciQ6qxz/22ABgVDg6UZXA3Ne7Y+Z6jS2/rWjL6BG9JNlyfHWicC4lifhZjfPgOEFzwQudlHAVhsaI6mdlxH/9GR/p1b5zYKqRM5eqrsgDvRnmjIsjYUPHrtdSimLgBVf7UBEog8FqY47LT9uifGACBcEnAwsMJmwlBx4oVf9oxqbGfe7dggJ9lHiWXkaYgmvdTKe/56CAvaK+JuXGQiHn5Mn10+AKDG8EtXoroc3Xw0j/3jWyoAyxDOgpDxYBmtwgFalU+e23tncMqfeMXlFzM/2BY+/agvfLLtOGhinRldGgGH5zEXWQSQdLUTqbU2UFGAlwEwPfurGhKjpv5NfixI4OzZThF8v4TOLYcK4sNvzJG0z/j55HLEvzhYAIp99OkUiapQF1zoCaxSi3vJTZmGyAdpSx+uMQslCQPb0f41fWsVZsDXHoWjM/KxBnS0jiXRPfM9hxlVY7Yw1S+kl4GpOI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gdxpBj6iMmbex/UD0jYGFY1r92rojutcEdgRsxDU5p4AVtGsLMo0hwz2FhSr?=
 =?us-ascii?Q?NCVDJ16f93znvtKjvKmzv0/2kvDFPTKEH5T+79vM2BK4UDTcJ+9KJBlCkTCR?=
 =?us-ascii?Q?3MDPjcPYFy5qR8V3gRfHP1PMMAucrMzEp5SFGdHjoDgzp4fCRMdTkTbAL9La?=
 =?us-ascii?Q?IeDA24Qlzf8lYRFKvgne88jnnXwj/CX5ACUI+i8KNYOcFrkU9tdIorT8Vy48?=
 =?us-ascii?Q?vi8PxGU6AdnCXzq8dXLeAQBfWSNYn/mlCdHNqagQk8iq0t3YxqFn0DMgup1a?=
 =?us-ascii?Q?czimdUk5fDqnIsZ0DyQRxXjvzGwLEONpqwR/I9/vU/apXAuoxS1d8KCLkA6R?=
 =?us-ascii?Q?UuA2yAXEh2ef8UXRjBowoS+fvkge0CYO9+4nvOKOR6lX9h+R/7hC8NGU7Xxo?=
 =?us-ascii?Q?IXe0hVgT8XmKRgY8QjfusCiEh/YxqhDk/SwVzycZoY2fWXEF+1Gq1J8BTz5x?=
 =?us-ascii?Q?Y6T5VKkFqQ87hD4s5lEjo+Kpvk7HCifEm8obBjs3q35fbJdMA02GKPtDxBNW?=
 =?us-ascii?Q?lsIvQHTAqSJmSzlxd8x+ljC6XsX1HBi9463oGwWA3wubrb403lYlghoOb9S0?=
 =?us-ascii?Q?wjCk171wlg+Cmj3ht2RPMfq2wGwF8QjfdMkbZlXcPwwrHMmaB671ZoxXEjl1?=
 =?us-ascii?Q?iLY9wxcNNT890+xfhogXscgHUtEjcjJieFgiXJzq0w/JLFXc8iLMgtk/4Foy?=
 =?us-ascii?Q?vcSioNnQ/GxACW1hXpD7D5YpX7HxYQk/egu/MMe1rbdf0YJ9oehO5pvV8cV6?=
 =?us-ascii?Q?BtOstBdrqHmh2Ypkkhwr20J+4X37NGKfhqyrIR35atMIdGPeKNSlwpjMtFmS?=
 =?us-ascii?Q?47mhHLpuH5j+8EO1dtO6qNXzCQAW59Y2FzsbeDYLfiyTp33H4fDkbeaWNLoz?=
 =?us-ascii?Q?Al3qMUZ6vcD+92YJMRYnj/94OGXPmfbUplfAk+lS3lLkVTMap6yqWF2zUknO?=
 =?us-ascii?Q?aSqY71kFqtfoKOhaXRRRwh5BCNA+J6+iQZu2mCuoHkORw3l+1moWVZt/KJqG?=
 =?us-ascii?Q?1dcTRwz5+MT99COW3dEai54m9t7Uj6jc5Ah5XdR3+ePoys5rQndIHj5x7v0J?=
 =?us-ascii?Q?RJTlqXZJEuPo1UZkpLUYVgrfeEaCpOmVF51ex4eANlgdkZU1J619QNcQ+5tu?=
 =?us-ascii?Q?f4ugdhDqOT2/HhchMlb1drtghtnXzB4flz+ecp3VwLWr01VMowmxYqpu+LIY?=
 =?us-ascii?Q?RRzZUANDNeyZWitnlh286RLSsRzIME+f6oae9N6sigkSgDbfEQXNEaSq2E6z?=
 =?us-ascii?Q?CLHrg0FSC1XBI2VpJwZ28FZBjKjoOCTOKsbw0UB2V6s5lrqCVr0WuUiyT6mG?=
 =?us-ascii?Q?1J6m86gL9gGIbjJuA5AbuoWcYV+T5jozZUJZxTsUjZko9cYrZENCBEbjrHOM?=
 =?us-ascii?Q?HkA7w3LmokqYCmpd0GMKIQ87HZocJAFLUaHu1Wil+zDC3YRp35qnqqR8yha2?=
 =?us-ascii?Q?1pbp8Ml8nTGHrePCHUtTLZw13+AECBa5aFR/NwipOznr5zS66CCZaTRepPuU?=
 =?us-ascii?Q?WVHg94FmXit4/9MAP4S+TmKbeCbabp5nu9RnWdk3uF9xgVBRvqK3il39wow3?=
 =?us-ascii?Q?jJGASD+HEQNeD9F8hqjql1VSacM+o/ASbAHeyxqeTerAIcuh28y4dyQAV6Ac?=
 =?us-ascii?Q?j0rxDJZ2xPYn5gfMOEdwQMS6GxiDv/oGYUF1awo7BeB3tcrGT3KMRkL6dxIm?=
 =?us-ascii?Q?+kAULZ6JdWT8J283F+2AdThmy1oGLkEfCL6h7Lkp+sYldHmqfp1ZBYlm9dUl?=
 =?us-ascii?Q?MJn0jr74DuzM/pfWO89IsTacZea+fsY=3D?=
X-Exchange-RoutingPolicyChecked: XnBJTA43FAE4Yciwq8AYHmY7J9INPuE7aBBoDYk6alu8KhvPZTUp69nH2fW1uKL93m7hTl6ap+2hCsOLyusWvQBBXehrknE+/HCPaTiZ54kcutPzoJD+p8SbupvenzPdOSpVN+YZ+wMrB4ZnU711aoVeZSLQv05yh6yCbY94ovIRqvkFJsOIHf9QjpLzmi8gn56Bokd+9Oiz6KjXJt6KLv14/r4kNG+MQL6FDFnXjDVWhu+cSEFEndDGOQN74/mYJ/b3bkw2eWMJUwNDOwThfQezYDeibEKsGftG6h0TqOATm9S8FX/At94TROnWZxzVL7vrbOu+z2JmANi+GI2/4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 34eefe37-bf17-49a6-d755-08df4f07a9e4
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:30:44.4845 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fzgzcy8j8tsvwLg6dwpG+SKxBZt/ikP86fECVudgTFxxsX62fzW3mn8ilUQ4465YbW5Qvj9j2UF2BDpv6YpNWoLJd7hydnYt9t36DP7ps8I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF12B0A4A9B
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

On Sun, Nov 29, 2026 at 01:53:08PM +0000, Anurag Mandal wrote:
> ixgbe_alloc_rx_queue_mbufs() returns on the first
> allocation failure and leaves the mbufs already
> allocated in the software ring.
> 
> When called from ixgbe_dev_rx_queue_start(),
> nothing releases them and the queue stays in
> stopped state, so the ethdev layer does not
> call the queue stop callback either.
> The next start attempt overwrites the ring
> entries and leaks those mbufs.
> 
> Free the partially allocated mbufs before
> returning the error.
> 
> Fixes: 029fd06d40fa ("ixgbe: queue start and stop")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_rxtx.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
