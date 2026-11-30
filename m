Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DE1606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PtVfaoex
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4C63D402B2;
	Mon, 30 Nov 2026 10:44:45 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 981BC40288
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:44:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796031883; x=1827567883;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=UOzlh+D/vBOFOomZI/SqrN5x70mrJXr5jUZFHwL3NaU=;
 b=PtVfaoexvlonMdyTiRCaK3P6Uq4dv+f0qTyWLRoq4QWF2vmXrP+tu3rs
 dOyx04QYWdHR0DcT2LytxETba5DW1pT4EczpVGdduxeT4vn6H7ayR3QpI
 QgnjS1S2Zh0lLQkRcO9xURxE6EE/j1vUlJJNS6WJ6g/qsOgYuHUDKOwPz
 Dcb/7gysjXsMxqIn3ey8DgKiFfo5PbNbBt4pw+JWD/GVPPcZ2yDbOkiJb
 fupoo7mniIbI0l8xUPY7vbAgY4GXk8lKHBGZR/O24VE5q3sfexogCMc9P
 6thMGwXNvPUMFI4kTbwNrbFeBTBXzCIbkR3i2YxM6BiIG4NESOf8aibUT g==;
X-CSE-ConnectionGUID: 5dKyVt4nTSaUdu+QkEGKLw==
X-CSE-MsgGUID: ntoRrb0yRbqzp1umoVJGvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4875994"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4875994"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:44:40 -0800
X-CSE-ConnectionGUID: gc9fE7hVRye2LKrsnY85Kg==
X-CSE-MsgGUID: drWI+NMCR/2PchehstPcJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12922103"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:44:40 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:44:39 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:44:39 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:44:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BtJdnUT1Cvz55/4tSZRBjDmksAGJK7RaGbKkh+EnKkht49irRHIgPh4pbX5tVMjkMq4aWJRpiLE/xNk2Gp5+cTSWdEQofNNPftjqSKp5AnfuXtyS1hHF6BTQpbUw2Dzt/V4FzP/WTZgoUdWKscvS/Qh+sDA7MrvIMzP/UAXlX4w4/mS7xqJ1LkIBmWYwrYdHW9fC5ePOyrrG0d/0+iMlL2/1qtENQZFXMUXBdnVqC2xuwcpsVI38JfFH1fxOP2JoUBb0iyRjN6Qh4ppGzJzHBoBxPJ7P4SnfO1oGNlbyOUpq8RlZP4RoS/xslWSNjRBOqBWOZUAJvZdD6Rjcm8w0yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UOzlh+D/vBOFOomZI/SqrN5x70mrJXr5jUZFHwL3NaU=;
 b=FGxHzwXzPjeuPQWl7rzHOxLVVoc26yrkTA2CyvinvRHLru68SSCuFH4kNhngPVQfN8cd0I0h8zVtqNxkUgwIUEhN0juOy1PV/m1ndWQGuTqj2MiD37zxcVAiZ38jmQ+6gB9GjVHcHfAVRpbi8alrGLaJfTSqhT9wjNYpvMmQkY2cUMrqvq3ED+Jwi4+s8xRsb/M4Xy9g4eOOlHEAeSC2EL8qcw8MewqYqBnkNq1Ridpc7UzWWdRkIt69vVjXMOwiwREa7gCbme7F9pD5kIi5Sw+kZOr7EkOkwOQfO6qVe5C3dMhv+2zzpT0RC+jwVlRTkUiG3WZvQHFQy+5sHiZuJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB8479.namprd11.prod.outlook.com (2603:10b6:510:30c::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:44:36 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:44:36 +0000
Date: Mon, 30 Nov 2026 09:44:31 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Abhinandan Gujjar <abhinandan.gujjar@intel.com>, "Jerin
 Jacob" <jerinj@marvell.com>, Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>
Subject: Re: [PATCH 31/37] lib: mark never returning thread functions
Message-ID: <aw1FfzGjp392wZ-y@bricha3-mobl1.ger.corp.intel.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-32-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002752.2342213-32-stephen@networkplumber.org>
X-ClientProxiedBy: DUZPR01CA0264.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::20) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB8479:EE_
X-MS-Office365-Filtering-Correlation-Id: ad4607c0-0423-44bd-c8cb-08df4ec68bd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: IsjhsTNppyIOqqOilYgi0ABgxJvbTdKqbhIeTCSlNqlF9rhygQ2kLFMREMY3Fn78I0iiHXO/pN8T3kHyAVzDv7RQIyEQUYPCLzqZP+/36HIPIcFiHZhAr9NMfSOEVZj7JhgBeaHlzQ7kM2O/4Ubqr+fkwOXJWnOPu2ejtjTRYo8YIFv0TBfKZaWnPerHYpp7FdIHKloR2LsYKevykw6T9mQUV/SHzvoYklgA3QX/y6FeCw+yx8lAi4oiqMyPUxwzWzTln/4cFat9dMyZBVS+kY3+KYYS9rfgWewKsoVGp6b3dhR4+j+Jkpq32YYvg4dYO7o6PKrMVEek0oVqE7gVqjuJN16rbP9WTBulrEY/baQ2EKkirKEDL7i3U3H/CoZzgxcBex5r+7avC1xnaYj4imlP54VLoSXYo6wtdhzDrhB46T5YjkvLCpNVS/QjM0ml3Nul8BMDVQE1wu+GyT01jvMqhPS7/w9xX5y4ZqP6wWEdyFykV8BWaGZrVuqDVcTp+4/+6oie5haz8+jb5xYmiWyr4jYM93o85uo4t6WvgeKCPWLrSt5Bc7t0phmXkYvPwsZiHvJlrdk4Shm/7U0JlPRS070OJNnr+48FWMUnjdjMdjqlSSeri4EwFRoGer5Eu+wI4SnCh0dGyrRWcBBndF1r4VgCV9Bp9J2QJvhFq/k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?696aIvdvySNE5UrMsUiHNKWn58DnT7jQrVtInNKWLk/RORPSMW7h5L1KlMo6?=
 =?us-ascii?Q?veZirmp0q1tLf6qc22cRcqdAXSuD878O6DaYYV5A85o344i7WH2kKCZOpQyt?=
 =?us-ascii?Q?6K3ux3oBjNExTxOw0whDwJyA1aMzVw7yrPs7yuNpjHTjqZTT5V9emRdF2F7c?=
 =?us-ascii?Q?nktxjA68Zx6QoKAE/Ux0uWLFmithgvxR+PdLQxKmgsPTJjmStejR/C8wH1Ua?=
 =?us-ascii?Q?lk6N25ja+zgtQplW8QfMOTjMe/FYpUhp9tu64h+tOLZiVrw5eARNBCQdX341?=
 =?us-ascii?Q?4sOS2miQqLemv5+rlZVHwklA47s+kNygdNnMIz7WGJN/2avvLHZJO8hnyyNM?=
 =?us-ascii?Q?E1r1UttunBQFw+JQeCO+bP2GpLjrNR7vEkHfk6RIxI010Cl7P9RRhsxsV/gj?=
 =?us-ascii?Q?ZIr2D8SyG/5pw9+DOJbVy1rytBBaKJD92rRrpgvCgdpQzbiLyAvgTqS1c27/?=
 =?us-ascii?Q?3wMd6969KMoDCiGtr4+TyJlAeNtPt/RMA9MdUH3ZDZWN3K4o8U1mOMR2hHZN?=
 =?us-ascii?Q?ZPr7CpI6cskyvVOrYgQayW1//6+KvQp5/7gNrKKxWpOgBbvWACAexwSXygGo?=
 =?us-ascii?Q?Puq5g/LzgmFWS/HX5kCbfz9i1dkj/pQqtRjZvazbuPewJmx1C/v65ePi8vuv?=
 =?us-ascii?Q?ZMGQtGgeV+uDkwHkvEFqLo5cqiQMc8SRCBs04OtlBGR5s6tn8klwMR8c6iZ6?=
 =?us-ascii?Q?TY0vGKWLYYDqP0gUxTQEGu/g7Q+bbL1f17EEuVDuh10vXWMT3ubF/sTT9vwQ?=
 =?us-ascii?Q?UhOktrK61rVEXadge+P5BhsLElZ1KBzXdGUKYcQwK9KmapgImY1niBbnUDI1?=
 =?us-ascii?Q?8lJdTWWrjB47LgjXD7YhKMQpqX8GU5pgnC03NVTzX1kHIpwJljt4G7PWQr6p?=
 =?us-ascii?Q?yqTxu4i6Yh/xnCAFRVwJUo6ZDvZE/yp88YN/OoyAuaKAtKAV2Jwil8DwTfKe?=
 =?us-ascii?Q?XTvY4apM+fJFXEjaBNDtWoagZWhNXaOZoPSDmF+cpilfXrzxaxh8nuhKgNcU?=
 =?us-ascii?Q?elxo2hfrSCmNLCPbE/BGRz8a205Ywwdr+ZfILTcoT1+276kJImH+mXLFjYI5?=
 =?us-ascii?Q?uy87bX384nb0sCtGARcS7z0Syrr5wcQVCfLfh5/daZTKV/Dg+2opSY6BQIOD?=
 =?us-ascii?Q?coTT+GVJGUhMdmPaiqh+Y3NeNQu0IhCG7FIrCPi7YGVtHfH/arEPakRh9CF5?=
 =?us-ascii?Q?JQSUeoVCO9d6nlN0ki3+AFyuK+l2IIkf0h9C1TvmZ2P2sX8IeAgjvNM1Uuz1?=
 =?us-ascii?Q?yXEw37WJJvyPCqdb5O2Kc5SxmN5Z9C8rgjKY6Cd6elubFb+92Q8ZwYw8jnvD?=
 =?us-ascii?Q?Oes/hWFtGX+1XqkeVFRSZpsoN1P7s/++/vc7THQ8QNrvRWnq0vxxbaHymcAQ?=
 =?us-ascii?Q?TNQ3ySDeHvu9/I++b7SBQQce0RtCxm+Z9/Tp/lKo9GWDNrr9yPCeUBPIKtiU?=
 =?us-ascii?Q?GNhr83uSYXvVnbC2PbjvRQduFOwO5tMd63f+5ZhDmrN9o1ykWsyxGC9HHFmR?=
 =?us-ascii?Q?tNIs6pmJq3OIOPQTqRI8meb+BZdG+xJdpRfMO4MyezOc2QmuQmiYS5VC1rbc?=
 =?us-ascii?Q?YWSmD7byt+WaKLEyG0nQ+4ZkJMQqxqbgnApKHGGQ8EhNWoR3Xh6hp99vGIJN?=
 =?us-ascii?Q?SKZLtcNVDXpqb5v9S8B7K1VzZzLo72ZTr4MaBbji/oFZV+tsSnHL/TnhNvE5?=
 =?us-ascii?Q?ctzzIo5MI1ow5EQ968HvNKctLB3rtuz4zxJ6JViO9Gznocowaga47eqbvKU1?=
 =?us-ascii?Q?1QR1pZCz7Gay3avBFU3T8ivisBEdoKw=3D?=
X-Exchange-RoutingPolicyChecked: Xf8XNrVF8UcT485lsk5ZRDJJm8o7dOMBLRCGxMRJ0QkUVlTb/khgh3wmct+IgZNp4hL1dosGW7P3sE2+/179DdTyv2o1lj0ahuW8yPaI1ZSogoSWcpqsmJr6gGDNGxwI+v0xY7huaonsVocSjZRWDP9+5EEohPNqMAn3LHamRAUzWytM7Fzm1b8/VU7xqfgoONldH1c1Mt37w4VT1TPfYhtVHioxqBLN9iSiaW0Gd3M6oWqxj5jOSO6w5875yL1v8X2F6nbE30ZnLu2yTjeLfSOccantCQoFBnPAoxHSjaEeHxC8sMHE71WgXjzdbR54TJD+hthC8rp4BZN6p9kcXw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ad4607c0-0423-44bd-c8cb-08df4ec68bd9
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:44:36.7846 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u6nEcwrgaPjmucvT401mZIzzd5gPlMPNlIRYYCZlw8q4UVBRHoc/+XAG/J/grUN+4PFO6y3pCgcXgExnmzQbcO4SPa+XjNrXOuUxaLwuskw=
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

On Sun, Nov 29, 2026 at 04:27:16PM -0800, Stephen Hemminger wrote:
> rxa_intr_thread() and vhost_user_client_reconnect() loop forever,
> so the return after the loop can never be reached and clang
> reports it with -Wunreachable-code-aggressive.
> 
> Removing the return is not enough: GCC does not notice that the
> loop never exits and warns that a non void function has no return
> statement. Mark both functions __rte_noreturn instead, which is
> what they are, and drop the dead return.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  lib/eventdev/rte_event_eth_rx_adapter.c | 4 +---
>  lib/vhost/socket.c                      | 4 +---
>  2 files changed, 2 insertions(+), 6 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
