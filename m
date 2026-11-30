Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EE3606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZK9fGVeP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 780FF40615;
	Mon, 30 Nov 2026 13:02:31 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 4682240279;
 Mon, 30 Nov 2026 13:02:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796040150; x=1827576150;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=kqEkypk3lhF690hmG6V0Wc5bilMSVxJmiKe238iqfNg=;
 b=ZK9fGVePp+qF7yGDCkM0nj+Pcpqhvvv0gZA1TtrP511M4Xw/Nxy3GtcB
 03giEE3nfLUMcZOgZP+bHKwWgkGAcKUYjT1gnd5oI5KzxEi/CqT0hOZeA
 4NgTaSZgqQJmCyav84b+y//4A/3aYoemRCWca9art1aWYStR4WNgwpCKe
 Pldo7DO9DwXq6kiDhf7JIVqL8UsweqF7DS2VAGsd9ur6Tjz0fGvLpP548
 HGsAkdpWb3aMBT0oLZCP/Xf+gJ6D3QfBC7n0APRsiaJO7V1FxuEKbqWu5
 bxDz8/3F7jz827d7jd8FBgEUVcvdIKtcUrZTdI7jeW3BhWOUImxJjzTev w==;
X-CSE-ConnectionGUID: f2XWPkHnRCix/j3C53QceA==
X-CSE-MsgGUID: dEZKHJyHRRCnMMDanmEXmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4887833"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4887833"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:02:28 -0800
X-CSE-ConnectionGUID: qpuB2o41QbuGYyTWkvaxeA==
X-CSE-MsgGUID: apfKF4BCTh6udfLFqxFDwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13262377"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:02:28 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:02:27 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 04:02:27 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.26) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:02:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pTCbHILoy/sUm1dJLxX9l4tmm/lCC9h7cse3zmvy59ym9V+ji2wAZNE45RRLC+Jzfc/dnJq64rRscIRJEQJAyXl+z/Nsj8kSc81YXzm/UeWNIHnDj+uuAE1dhfrrkVuswCw9KNFzDDWPHJ/59CIsE5wCi/fsO9z5/l0YsHosgzW3oE8ZbLQiLSKCMsAm2CfoDm5F5c7+3bD0vNTW5OZEDHTYTMbZpTG4pg0KnvK2X9US4fQiI4o5xeFojV+xdsiOUiiqwmN52B8HBo3L6tSzM1NdTLNB37MruxXpC6bIgfNki1Dyx86J1BIexHzlgWnEpl6TTvY+x96J0IhRi5kfvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kqEkypk3lhF690hmG6V0Wc5bilMSVxJmiKe238iqfNg=;
 b=WTXXzbBkY0OQgyRsr0/P2jYsUjJSmBuzTBi1UiU/qdhaMxvbgi3EvpfV+FDofrdBI8SUF9WVbyMSCFRPDwO1Lgvbn4vhu7iMW/Tmpcgu24bgE4sFGrbu88RDlpvIrymZ69h5GVvb7732dX2PULb95IQpMDw3awAukoqpeiYaAun77aKSxMtOHOqWuSG2H8O72qYi/zpvLcNFmQCFzbN/j6mjV75Fne4aA5z7yMrBqo9U0g0jwqqICDD3Tcc0pgeJ2u24pFy4MJhRrtG8z0qoNg50mza7X83lS8RhaEhrPyVGjpRtBP6Su+jPvirMXF9z7Wxcr3v6TeyT0OvrHRzkOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SA3PR11MB192006.namprd11.prod.outlook.com (2603:10b6:806:52d::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:02:20 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:02:20 +0000
Date: Mon, 30 Nov 2026 12:02:15 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Artem Novikov <naa@amicon.ru>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <stable@dpdk.org>,
 <rrv@amicon.ru>
Subject: Re: [PATCH] net/ice: remove unreachable TM weight mode check
Message-ID: <aw1lxzJJtzB9Bios@bricha3-mobl1.ger.corp.intel.com>
References: <20261116111554.27652-1-naa@amicon.ru>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116111554.27652-1-naa@amicon.ru>
X-ClientProxiedBy: DUZPR01CA0033.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::8) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SA3PR11MB192006:EE_
X-MS-Office365-Filtering-Correlation-Id: e878cdec-2adc-41fa-f708-08df4ed9c995
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: sO4/ULrljjC1Otiw7MR+8KhhvCTIP6G62bNAuo+iOKwYbUFU5BHKa9LGaHXX8KOaGKcJcqcpGP0ecUhIfFAeqhKIoLpqzhiTRYXjFdVuFG0co36DFPbEVpT1lqp+3TXvZ292cZO3DubWgxkMxIK6nPoIqRFqBHzpCULXwqDgNTSfJZW1nJhOeH+UZVUFpKM3oTrP50Z2+iq+0xGbHL2YDpyo0padphlYVIG4DuFtpCKlvIyGL5TFk2urtCo43Fy6JOxFF//EzPebhRG92P9MeYrtsNCESaqOUVXlBNIlduYYnbGm6PAOO2c5l0Ch7nNNDqak/FowKV1+ZQPxcmNLQj0VRo68qOe8vDY/er9FhBygJIphrYssv1jqLZ+uLiE2wcFUrI09Uly/3KNzejNxIl2AA1hWZuCla9QTkpGRKuIGaIQcq4XSUGAR5y3ES5fDkLFM1EhEZkmgL9MaAf0tB5kgL78IZ0MqUgw0u2ZXDY31xbFYg7CygXxHijGPvm6UV7xpMNLAFx6AMTBnlrDLcX7EA/jRFd7BbIYAh0BaAxCKTFfj6NZ27/fNZq/k/kXUYLGFOtiZjNNxPLCciOSQ8D5xyj77C9rExV1UFu2X3thp3dGI86tGoGsFDbIulsGL8Li20ZyK1llOAygPRft7YuTog8no/lEM/sk5RbNHRAQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3crnuovuvj5Hxjrd+abn9VZweLg9yqHhxMosQR0c31DZECNTl2ONgeX4Osut?=
 =?us-ascii?Q?DepcR4vm8w4zYPjIPTOTJKGHirJxaLytjTouwl/fW0PG03E+442354vUXSXq?=
 =?us-ascii?Q?m9C/ItjkQVQyB/He1MaY5niZRlfTWFsjxEwrXe8L7ZdJgOk547A8m3hVOcRQ?=
 =?us-ascii?Q?NsPPpwWwVvElOEo6U3uxEEC8lOqaChYkEXlhhQzVPViy2IKHgW45kSdkE+Sy?=
 =?us-ascii?Q?9EmXrkckNcUoBbjRNx0+9FjI2KoqoTLbxfyySCQyb7kv9uFqXpOLuA0pHYwa?=
 =?us-ascii?Q?MA0QFjrMk10o8SO7IoQg2ssfjpoeugR3pEV7SFItqY6Sm7+dZGTru+coOqDG?=
 =?us-ascii?Q?02NieU7oqZ3vI/uw8A28FQX9IalIzsdkwDq/VeEa35cRwGZ4Zn850ur7yEEy?=
 =?us-ascii?Q?OypRizgINDhVTRE+enQtNg4iLZhMa8O9p6r6X0H6U0GWWz7YQJvBx8Y94HaC?=
 =?us-ascii?Q?Gz7m0WPaNEKDgg9InhK1ilX4IQKBiGQk969lAm3+5Luk1NXOR40DQdAkNHyV?=
 =?us-ascii?Q?1cbq27hZu89vzLxG/XenT2cjzRjpZgoB1EGS7sp6OGcXC7XLoHZzQKisZNMc?=
 =?us-ascii?Q?zFY52sbZPvsqKCAZ+jUqIpUeNeCDlOzL2Xrx1V7/3N80lePYrFoEO4s1zLJM?=
 =?us-ascii?Q?EEdVADKXKu611q/NBNynAawnBBVbZWGiI509dGq+yQyVxDQiG/DAIHrH9UG4?=
 =?us-ascii?Q?vupQSVhMp/xJNuolwN1Ibb+qjXgu0BTGTHh1UZPTXGDiHDICJCJpupD08TRg?=
 =?us-ascii?Q?a5ut2SnQUfwCruW28CkKpHdjGy+FAa1KWtAeOBvOjA18aola6NEZ8Iw2GPe8?=
 =?us-ascii?Q?7V02vk+r1Mc/bYgcv9JVkvcZnD/Um3fEiUJz92qPIlttkqtWWmVFR9PgkMsY?=
 =?us-ascii?Q?KOAan+e8qIojvLWCthplBvcR+QIEBocm3sq6qgUpau9PZb6YnTNZ6L//HjJI?=
 =?us-ascii?Q?UP5758r2+Ygq/yuLBeWjOzZNrbYKJdU2fUNQTveECN+IksG+Cg28UaTfuUZz?=
 =?us-ascii?Q?psY44bR205dOHRei06l7SC+iTFHArb41doXHhJz4ihJUxfOX5sv3x56G81MG?=
 =?us-ascii?Q?2pSkvRh00xIoV2sErEcWX+24pSd04uOUBiuBlTvCAfYacbT9z7P3FBAibxx/?=
 =?us-ascii?Q?zyu2H1mv9QVtFvI/y10bCqr47ioTTD9W1prHCaz87gOxZPBscfUGHtuM3/j7?=
 =?us-ascii?Q?LKp7NjxIziogQ1KfwC7epmglG25BxGakAmI+ywtKlQI9Va3I44gNg675PQh6?=
 =?us-ascii?Q?q7naJ5RG8qzhS1wBLg7SeZFgwhwnamJ7GMYcOSS0ectq+wT/UfEun4TwnpF+?=
 =?us-ascii?Q?ce3IEPWJdv38qbAxVq0mPpl6odql5k+hKmWRgBERx7ji+amfhe3e1xIiJN4+?=
 =?us-ascii?Q?TOnKaqQ0/pb2bKnfWSy0C2IiP3GsTTb/ye1wWnEdYrGB5w6qS5CvzUdseS+i?=
 =?us-ascii?Q?ddzWQyUqOi5XYUHSUhlp1POuTtGrEMvMCTjE8VEBs5Z6JZX75mu4yiUBgdxm?=
 =?us-ascii?Q?dnIVWy7vlSpm3pucc708xKuh/CY2ziTCux3O3DyVSIUHf3dyGW6GXGEq87R2?=
 =?us-ascii?Q?z6FfUEXw78nWVf3AgKIczMuipojT4cGe4oLdeM0MsFdUHViKi3F3OcdCAP6u?=
 =?us-ascii?Q?QYFz0PQftvgMP3NLt7+OfxB2Rcv4za2TX2LGejgNBNmlh6Gf+pOc9CP6N/K9?=
 =?us-ascii?Q?RmYXPiT2Qsh6pP8G7MNuTHs1vlFn8eOmXJkWDuwKPItnDoTmPMJCQbIdaO2b?=
 =?us-ascii?Q?cpPsT8LF1oxFJBc3NwW30LX0HITuUUs=3D?=
X-Exchange-RoutingPolicyChecked: ScEbQmobSC2E/FXeZdR2g3xRUcKJWW3mJCODaiWDloz71V2lUengjeIWJMiEVag4rhms8mz9FajGDu3vRHmi9dVJL9tqXIov5LZheOrxGonXMWxTCeCC1O9iHFkqFx/bRGwRt3RCeOGOZRUQDULKOKR7PzBMZaoa+kKOO9DB9lVtI5HnlR1G3Qx7Hws25i3UwLOBsCt7AG1DzUd0zGVOH4STpAUxXGvyO9FhBGK0rJnlwv3sOKfIFtcyb2XfLmKq+A3rAYQpOT69p3ngxbIH7mbNFVivbuB36V0e84AJuMEx5zulTAYqN6G9onP0ZBcPuCE25T7SQSuPlL/jbcUQZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e878cdec-2adc-41fa-f708-08df4ed9c995
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:02:20.7913 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kj31cx4MgiZSB8SGTZ3rU55bwvfgKucX2ZwHBY03t4zoqvEL/t2nowlLgQySDIqIX2/KWgfMBVZyOSTw7oRB83dsYqhkySet54yNepTlxGQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB192006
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

On Mon, Nov 16, 2026 at 02:15:54PM +0300, Artem Novikov wrote:
> In ice_node_param_check(), non-leaf nodes reject any non-NULL
> wfq_weight_mode pointer and return immediately.
> 
> The later else-if branch checks wfq_weight_mode again, so it can only be
> reached when wfq_weight_mode is NULL. As a result, the condition is always
> false and the "WFP should be byte mode" error path is unreachable.
> 
> Remove the dead branch. No functional change.
> 
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
> 
> Fixes: 8c481c3bb65b ("net/ice: support queue and queue group bandwidth limit")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Artem Novikov <naa@amicon.ru>
> ---
>  drivers/net/intel/ice/ice_tm.c | 6 ------
>  1 file changed, 6 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

Applied to dpdk-next-net-intel.
/Bruce
