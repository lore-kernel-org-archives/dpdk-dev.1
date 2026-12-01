Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EF2606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ST5Sye0c
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8A92840289;
	Tue,  1 Dec 2026 12:34:39 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 9B8F24027A
 for <dev@dpdk.org>; Tue,  1 Dec 2026 12:34:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796124877; x=1827660877;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=/ldRKjvIP8tMnjREf6N++KiqCbHTpc/voTkibdbxwD8=;
 b=ST5Sye0cVJf3r6qFpZOYxFBZGla99FmdIQlI3XinfvAOHRTxmJd1+ybm
 0mXyjAU+MFHascr050qu4s0sznGwbCDKyyzgtOA+GHPwHHMGCpRUoqbnZ
 zqFJCITEatxg3ihuo8/wmCqEOlaFMeXosuqu46avP53WfXoomnVJGW1Ey
 1x+o4nxmtTV3sewna6oPObjfk3NzyNoFmQEySNempV1ulIPXqzzVTvEWZ
 eATixyr/DQg9pgc6J/NAbYkwLyi6eGlsAKuACWq/QtmgbjnSaqJH302UQ
 D9XKxWw/keQcMdn5mlis1E3hbdodHGutXSFi8kFwvcpp581vSMHw3S7KN g==;
X-CSE-ConnectionGUID: kCZGod+bSNiBY/P8sz9zLw==
X-CSE-MsgGUID: eSMIkUBTRx6QvCM/rRzeeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4882018"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4882018"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:34:35 -0800
X-CSE-ConnectionGUID: 7lMRAJkNRjGNOpp1/9XVjg==
X-CSE-MsgGUID: 2LzYjEchR9mxzOlOU3PLzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13059870"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:34:35 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:34:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 03:34:34 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:34:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hZaQoKMz8/I3TBZViSWYZ2L2j2R/I0wvLGtVfS4FPz04mZ6tEGp95rysOGRyO2/YJ2/9dY/AWSoywBUvVcG9/YRGK4Ho4+XJU+g4NgLPaYZWBuHyHbzzHF2sEhtbTPqy6MQrrzVnsjFXDtVrwUdP81qtLL0VDi4ubqEqp0TY4r4A4I573X5SmdsmIJye36dDKVsdDNDCzWpAmGQRv8TAC6Z8yuYC+Y0oPxfPTzcWGnkGWXMckpUH1tf1BCxRG0EAejYznhXka1wfSJOXJKZnR+WGmQ56Yuad/I9dsfzLsK5z8GFoKGYMDbvzw0/ZSWir/bLID0Al49zzB68B2na0mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/ldRKjvIP8tMnjREf6N++KiqCbHTpc/voTkibdbxwD8=;
 b=LpqULvYN/xP0QsAtJxBTEbnbz1ieCvkJNfZKlqHVXJGp/erjhPHpcx0nm5jrjPdBhsBzhcXXrr8n/Y9ShIwqUGjZkMUcBKA9ME1vppXaBiCUZoHV8SDYholZa93jZ+TUxmUM2SE7sNNLEYvw2x31bO7F/2ZtxVX5fHfhoyEKmjSuEaKDxdN27nzBHITDFMiE0sDtmW9EXEqlWaFlzNVFBp5rlSAA3uvCjMi5sUEnAvBtJ9LxxABVdr31/gfmgSvZ3ZY9wSbR018sJU+hHLmjOVPR/IeXAhgfJ2y0GYe25Tha79cEfcgk9WdXC8mimFb1UlKiDFB058ZnyegFVJP9ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SJ0PR11MB5007.namprd11.prod.outlook.com (2603:10b6:a03:2d2::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:34:31 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:34:31 +0000
Date: Tue, 1 Dec 2026 11:34:24 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
CC: <dev@dpdk.org>
Subject: Re: [PATCH v3 04/39] eal: move memory request fields to user config
Message-ID: <aw6wwBlZoCMgPsB_@bricha3-mobl1.ger.corp.intel.com>
References: <20260721094555.2188496-1-bruce.richardson@intel.com>
 <20261126181414.124094-1-bruce.richardson@intel.com>
 <20261126181414.124094-5-bruce.richardson@intel.com>
 <582a1c3a-e592-4e3d-b8a1-915d487be824@yandex.ru>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <582a1c3a-e592-4e3d-b8a1-915d487be824@yandex.ru>
X-ClientProxiedBy: DUZPR01CA0326.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4ba::25) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SJ0PR11MB5007:EE_
X-MS-Office365-Filtering-Correlation-Id: 32cf595e-aa54-4b15-11b8-08df4f9f0f68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|6133799003|261009223027099003|3023799007|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: fi616bJ7ZoNFElkxf1RWHwFqObZuzfJ668ZvlCuYqq8ac5Mva9rbkHHgDNWMN4aZy95DB9iEQJRpThKMX3oAbeBQ1X3ohY1UOyPWHZlEGSTQbiDJAShO9N+g3geaUyT0E3ISJ/Wx34f7UFWD8BTikXPNKlh3KBe7GTVizugZqOuMhLmZJ+OA4ouj+mdGypGVGGATTj5l+FERBGXsdKp7ER6L4m8jruFG6MzjbGSqtV5p6eY0JFoKlKZ8ZJYs2FPQPiO453BqBmwUF9EtIkN/o2e59gL6gwTa6mCKphidHC3XUgaCkU/Ys+zTcojFkj79orM98grW7mocb/TDeSSFfYTBv93+ojJ+plK88g7EYwqYf9LG8ME50GZWI/qw05ryKD67m8370bwLp7DDVX7PBab8FMSScqXeK7SbW0Hd23MqQgscObgf6cCfAfuHJqJe1js+H2X2Ha19clAhzD1HCbA7OvIWMQdsycgdZv9emeQDy2yLptjmBpmCOXFZy8e0hL7b+fo8OsyMZBUf2N4jnTgM1uc0T0VlwtSCtQQvgu5Zk7FEWi6sbE50immT65UA+kjlDmU+85L7UgQjXI26nwUIXBywAuIbfsJ2kr1R45iHkxFWwDiJU7Kc7fyR3T9Lupm4d2WpmJYdAwnzyH+6l/LZKkyS0Dh0AMYUD7wvhS0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(3023799007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iywrzlR5b462OMsTTItjRsJctGmpDkNo8HoTS3tRxN+GV8cBrr1oGF42vX/+?=
 =?us-ascii?Q?7uCnhc2EEwphiT/ATgn0KoVNBHgl2XM4sY8k7zLnKtE0alFVmufV2fCZWODX?=
 =?us-ascii?Q?NOy4pNoHL06mBzkJpn9+ZXhxS8N1LIoXUWhZ6QjPBoUOwFpNh/yqCbvKng6u?=
 =?us-ascii?Q?r34OO6jbgommjKnuFedTbvFQb5o1THFfIspUQc86Z3XEBNId8or+M9bw3VN3?=
 =?us-ascii?Q?Zn0WJIj4w286CP7SxhA+NL0GBGxqWGsK+WXbt5qJolLnEtdOPr21lDJTKvbc?=
 =?us-ascii?Q?T1Z9NEcc+KNkb8zZti9v7pRF8hI4lp70j0Yt7KxYQd/PQimpDdhCUQq3UpMm?=
 =?us-ascii?Q?wjZCfhgDv8MDfZNC8yDg39VT5SP2cKU3i0D4CVeKW/57pBXlq40LLU6sJ1ID?=
 =?us-ascii?Q?LZnjpUZsoyJFwS/N/WObFFXWqJOj/7S+z/2QVFpjqRClcVyZ8Ub/53BGHPaS?=
 =?us-ascii?Q?scuVLOf+l9vbTqwJV3r9u9MbkQuKj/XnDXiPGLZTBrtOn/Ava18chl7PUt3s?=
 =?us-ascii?Q?G3WJzfs++bvzhSBKLGnAvDDNHRZw8y2tOF0aVBjTjjIt7mCYJRJdAOHoUpAt?=
 =?us-ascii?Q?DZK2AmdnWkqvBGxkRMS9+FaYnIJjZPgfzaEL7F1gnbEjyNJ2Qu2r8usYb7wZ?=
 =?us-ascii?Q?+Ds9yGqqS0L6xopZ/NYbDMyONIVkPDAyulF70Xal3XnlazYoY6oOnUWGzmNX?=
 =?us-ascii?Q?8NJKmVKmB5hTSZ06lYeI9Eo+ZE3Wh57KafFsEbtzP+nxgQT4q+mWyDZwrwwk?=
 =?us-ascii?Q?2M/aOZ6540eVHMC07tIO8/H6SmiekrdueUYKcHbCWMoHklcQqbdEFi52QDhj?=
 =?us-ascii?Q?Gt8y57drLNcdIY9IQ0EgnG/Bg2/4Mjj5FDRl+IGbqoIsxVoB8DZV88nyTugz?=
 =?us-ascii?Q?hTl58QCUAs/L2eaD5/1mSVlnVKCdzK7jtRIYVayZZ4ipEPyfraNmppLT9iQY?=
 =?us-ascii?Q?LOEc89cKR1hiD8tDoWQpzwD1U7+MKDsJF7NYsOztjJ58f8g72Fi9FXVq3EuN?=
 =?us-ascii?Q?jBEN2C+1uaWYXkPvmhmtNEQkAJ/N490h4k4HM1s9INp/TZ5q7cEqF5wXx/08?=
 =?us-ascii?Q?ivYE555J8NQj6ReTgjRFqa6FJMS002nYD5Pym5FFDxgAW7QEFUJPTE30WLh6?=
 =?us-ascii?Q?9r6ov3RyCq0reFKriaOUZCBYHXU6eN8EgcD4aYBMjeCeHGNckt7b00U1y9oZ?=
 =?us-ascii?Q?37PjMyIQ6Rp5N0Cc1wc8pE2AQrkR3hIhWwtwQR2mUvK4iqKUrUP240U/vrGs?=
 =?us-ascii?Q?5RLJROtEjjJmJ/6eMJGUNEeRYT4duJk4amMEs88qiIA/pq70xry0d9j1accD?=
 =?us-ascii?Q?G+pcexrHoQpWSE9njBF8WFUItwWNM5JIuMplK+i4C8B4C7hAFcQj8T6obFLo?=
 =?us-ascii?Q?RsYcxoCWZxXJprwyELfwYnL6ycjjwlRIf7qzcqG+9ML8pyTseTEf8I7eWQ/E?=
 =?us-ascii?Q?cepS35kpN44DtDyR+jUhARFYecXluYAxxZKBPEeiSwU7FYfUkLomS6xs+j6I?=
 =?us-ascii?Q?cexbaYCe6EVbQkBgvtzSoM3pEDZLKAYoHGzAKb8s2ICI7euHqXV5tLK/A4jd?=
 =?us-ascii?Q?wFrxu71P2CQBs2ZtIyE5AzEGRlcVNni4GoDGVLCD9lO+fujqecqn47ArXInL?=
 =?us-ascii?Q?It1KLDUWjGCMUUiZthFkmXvs3AlRphzstj5WWod1EfLwOn2Q9eKoLka7O5Ie?=
 =?us-ascii?Q?KuUPEDNpohEfLgwmCZENmrD6Qwk1II1oD0RbB5fJfD5K40ckU9p/Vddb0yNK?=
 =?us-ascii?Q?l4rPPAzTNhyNF51s6jrHZ9eS/pyl2pY=3D?=
X-Exchange-RoutingPolicyChecked: DkLY29Hz8lqYpFy7puTrsymDRxqO0+3kg9WBgqY5w/NqRSFIKdhbCN3f73O3WsV9YAN0Dxcbm9OuLevIyAT0RJX5TzfA6RnKsQ0hNU5RWR8ZdVRH7OTxcYeENwv7OZiPyX8qeOGH74R1PnBDS/PLDjT+YBkXP1++aGulSprdb1rc/WHM1wHAXm1ng73Rn5cQ/M6fkfWze4a0YD0LRaT6yFLAtD2ZX2h5vjodu2hS7emMfO5RNmXhRb2aBNnMi9cyjGqehuOR2hdUn9vn6Qc6wyJ3+Exa/ajZqDbhaSwVodnCxOR8/paqy/46lCkVKEb02exBQzxATP3nHrVU4PJtvw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 32cf595e-aa54-4b15-11b8-08df4f9f0f68
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:34:30.9454 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jBYxliD3PnIziAH6BGyXTEjuuZafzBxjUnfhXVb1tbVDUgXF7PPrqzO5UnyEbiYzrtj31QVT/DEZk0k8eJf5SedaEUr5lT+UFHp/nWQ9hLk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5007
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

On Tue, Dec 01, 2026 at 11:20:02AM +0000, Konstantin Ananyev wrote:
> 
> 
> Hi Bruce,
> 
> > Move the basic memory request information supplied by the user from the
> > internal-config to the user config structure in EAL. For the number of
> > channels or ranks of memory, limit the data size to uint8_t rather than
> > having a full 32-bit value per entry.
> > 
> > Signed-off-by: Bruce Richardson <bruce.richardson@intel.com>
> > ---
> >   lib/eal/common/eal_common_dynmem.c  | 11 ++++---
> >   lib/eal/common/eal_common_memory.c  |  8 ++---
> >   lib/eal/common/eal_common_options.c | 47 ++++++++++++++++++++++-------
> >   lib/eal/common/eal_internal_cfg.h   |  8 ++---
> >   lib/eal/freebsd/eal.c               |  7 +++--
> >   lib/eal/freebsd/eal_memory.c        | 11 ++++---
> >   lib/eal/linux/eal.c                 |  5 +--
> >   lib/eal/linux/eal_memory.c          | 12 ++++----
> >   lib/eal/windows/eal.c               |  5 +--
> >   lib/eal/windows/eal_memory.c        |  3 +-
> >   10 files changed, 74 insertions(+), 43 deletions(-)
> > 
> > diff --git a/lib/eal/common/eal_common_dynmem.c b/lib/eal/common/eal_common_dynmem.c
> > index 063470a28a..4643c13fb0 100644
> > --- a/lib/eal/common/eal_common_dynmem.c
> > +++ b/lib/eal/common/eal_common_dynmem.c
> > @@ -378,7 +378,8 @@ eal_dynmem_calc_num_pages_per_socket(
> >   	uint64_t remaining_mem, cur_mem;
> >   	const struct internal_config *internal_conf =
> >   		eal_get_internal_configuration();
> > -	uint64_t total_mem = internal_conf->memory;
> > +	const struct eal_user_cfg *user_cfg = eal_get_user_configuration();
> > +	uint64_t total_mem = user_cfg->memory;
> >   	if (num_hp_info == 0)
> >   		return -1;
> > @@ -402,12 +403,12 @@ eal_dynmem_calc_num_pages_per_socket(
> >   		 * sockets according to number of cores from CPU mask present
> >   		 * on each socket.
> >   		 */
> > -		total_size = internal_conf->memory;
> > +		total_size = user_cfg->memory;
> >   		for (socket = 0; socket < RTE_MAX_NUMA_NODES && total_size != 0;
> >   				socket++) {
> >   			/* Set memory amount per socket */
> > -			default_size = internal_conf->memory *
> > +			default_size = user_cfg->memory *
> >   				cpu_per_socket[socket] / rte_lcore_count();
> >   			/* Limit to maximum available memory on socket */
> > @@ -438,7 +439,7 @@ eal_dynmem_calc_num_pages_per_socket(
> >   		/* in 32-bit mode, allocate all of the memory only on main
> >   		 * lcore socket
> >   		 */
> > -		total_size = internal_conf->memory;
> > +		total_size = user_cfg->memory;
> >   		for (socket = 0; socket < RTE_MAX_NUMA_NODES && total_size != 0;
> >   				socket++) {
> >   			struct rte_config *cfg = rte_eal_get_configuration();
> > @@ -522,7 +523,7 @@ eal_dynmem_calc_num_pages_per_socket(
> >   	/* if we didn't satisfy total memory requirements */
> >   	if (total_mem > 0) {
> > -		requested = internal_conf->memory / 0x100000;
> > +		requested = user_cfg->memory / 0x100000;
> >   		available = requested - (total_mem / 0x100000);
> >   		EAL_LOG(ERR, "Not enough memory available! Requested: %uMB, available: %uMB",
> >   			requested, available);
> > diff --git a/lib/eal/common/eal_common_memory.c b/lib/eal/common/eal_common_memory.c
> > index 33681e7a37..3caf97963d 100644
> > --- a/lib/eal/common/eal_common_memory.c
> > +++ b/lib/eal/common/eal_common_memory.c
> > @@ -686,15 +686,15 @@ static int
> >   rte_eal_memdevice_init(void)
> >   {
> >   	struct rte_config *config;
> > -	const struct internal_config *internal_conf;
> > +	const struct eal_user_cfg *user_cfg;
> >   	if (rte_eal_process_type() == RTE_PROC_SECONDARY)
> >   		return 0;
> > -	internal_conf = eal_get_internal_configuration();
> > +	user_cfg = eal_get_user_configuration();
> >   	config = rte_eal_get_configuration();
> > -	config->mem_config->nchannel = internal_conf->force_nchannel;
> > -	config->mem_config->nrank = internal_conf->force_nrank;
> > +	config->mem_config->nchannel = user_cfg->force_nchannel;
> > +	config->mem_config->nrank = user_cfg->force_nrank;
> >   	return 0;
> >   }
> > diff --git a/lib/eal/common/eal_common_options.c b/lib/eal/common/eal_common_options.c
> > index b2c0744447..31c58004cc 100644
> > --- a/lib/eal/common/eal_common_options.c
> > +++ b/lib/eal/common/eal_common_options.c
> > @@ -509,11 +509,12 @@ eal_get_hugefile_prefix(void)
> >   void
> >   eal_reset_internal_config(struct internal_config *internal_cfg)
> >   {
> > +	struct eal_user_cfg *user_cfg = eal_get_user_configuration();
> >   	int i;
> > -	internal_cfg->memory = 0;
> > -	internal_cfg->force_nrank = 0;
> > -	internal_cfg->force_nchannel = 0;
> > +	user_cfg->memory = 0;
> > +	user_cfg->force_nrank = 0;
> > +	user_cfg->force_nchannel = 0;
> >   	internal_cfg->hugefile_prefix = NULL;
> >   	internal_cfg->hugepage_dir = NULL;
> >   	internal_cfg->hugepage_file.unlink_before_mapping = false;
> > @@ -2071,6 +2072,7 @@ int
> >   eal_parse_args(void)
> >   {
> >   	struct internal_config *int_cfg = eal_get_internal_configuration();
> > +	struct eal_user_cfg *user_cfg = eal_get_user_configuration();
> >   	struct rte_config *rte_cfg = rte_eal_get_configuration();
> >   	bool remap_lcores = (args.remap_lcore_ids != NULL);
> >   	struct arg_list_elem *arg;
> > @@ -2209,23 +2211,45 @@ eal_parse_args(void)
> >   	/* memory options */
> >   	if (args.memory_size != NULL) {
> > -		int_cfg->memory = atoi(args.memory_size);
> > -		int_cfg->memory *= 1024ULL;
> > -		int_cfg->memory *= 1024ULL;
> > +		char *end = NULL;
> > +		unsigned long long memory_mb;
> > +
> > +		errno = 0;
> > +		memory_mb = strtoull(args.memory_size, &end, 10);
> > +		if (errno != 0 || args.memory_size[0] == '\0' || end[0] != '\0' ||
> > +				memory_mb > SIZE_MAX / (1024ULL * 1024ULL)) {
> > +			EAL_LOG(ERR, "invalid memory size parameter");
> > +			return -1;
> > +		}
> > +		user_cfg->memory = (size_t)memory_mb * 1024ULL * 1024ULL;
> >   	}
> >   	if (args.memory_channels != NULL) {
> > -		int_cfg->force_nchannel = atoi(args.memory_channels);
> > -		if (int_cfg->force_nchannel == 0) {
> > +		char *end = NULL;
> > +		unsigned long nchannel;
> > +
> > +		errno = 0;
> > +		nchannel = strtoul(args.memory_channels, &end, 10);
> > +
> > +		if (errno != 0 || args.memory_channels[0] == '\0' || end[0] != '\0' ||
> > +				nchannel == 0 || nchannel > UINT8_MAX) {
> >   			EAL_LOG(ERR, "invalid memory channel parameter");
> >   			return -1;
> >   		}
> > +		user_cfg->force_nchannel = (uint8_t)nchannel;
> >   	}
> >   	if (args.memory_ranks != NULL) {
> > -		int_cfg->force_nrank = atoi(args.memory_ranks);
> > -		if (int_cfg->force_nrank == 0 || int_cfg->force_nrank > 16) {
> > +		char *end = NULL;
> > +		unsigned long nrank;
> > +
> > +		errno = 0;
> > +		nrank = strtoul(args.memory_ranks, &end, 10);
> > +
> > +		if (errno != 0 || args.memory_ranks[0] == '\0' || end[0] != '\0' ||
> > +				nrank == 0 || nrank > 16) {
> >   			EAL_LOG(ERR, "invalid memory rank parameter");
> >   			return -1;
> >   		}
> > +		user_cfg->force_nrank = (uint8_t)nrank;
> >   	}
> >   	if (args.no_huge) {
> >   		int_cfg->no_hugetlbfs = 1;
> > @@ -2474,6 +2498,7 @@ eal_cleanup_config(struct internal_config *internal_cfg)
> >   int
> >   eal_adjust_config(struct internal_config *internal_cfg)
> >   {
> > +	struct eal_user_cfg *user_cfg = eal_get_user_configuration();
> >   	int i;
> >   	if (internal_cfg->process_type == RTE_PROC_AUTO)
> > @@ -2484,7 +2509,7 @@ eal_adjust_config(struct internal_config *internal_cfg)
> >   	/* if no memory amounts were requested, this will result in 0 and
> >   	 * will be overridden later, right after eal_hugepage_info_init() */
> >   	for (i = 0; i < RTE_MAX_NUMA_NODES; i++)
> > -		internal_cfg->memory += internal_cfg->numa_mem[i];
> > +		user_cfg->memory += internal_cfg->numa_mem[i];
> >   	return 0;
> >   }
> > diff --git a/lib/eal/common/eal_internal_cfg.h b/lib/eal/common/eal_internal_cfg.h
> > index cd24270f02..e56014cf73 100644
> > --- a/lib/eal/common/eal_internal_cfg.h
> > +++ b/lib/eal/common/eal_internal_cfg.h
> > @@ -13,6 +13,7 @@
> >   #include <rte_eal.h>
> >   #include <rte_os_shim.h>
> >   #include <rte_pci_dev_feature_defs.h>
> > +#include <stdint.h>
> >   #include "eal_thread.h"
> > @@ -59,7 +60,9 @@ struct hugepage_file_discipline {
> >    * Immutable after initialization, so no need for atomic types or locks.
> >    */
> >   struct eal_user_cfg {
> > -	uint8_t reserved;
> > +	size_t memory;           /**< amount of asked memory */
> > +	uint8_t force_nchannel;  /**< force number of channels */
> > +	uint8_t force_nrank;     /**< force number of ranks */
> >   };
> >   /**
> > @@ -83,9 +86,6 @@ struct eal_runtime_state {
> >    * internal configuration
> >    */
> >   struct internal_config {
> > -	volatile size_t memory;           /**< amount of asked memory */
> > -	volatile unsigned force_nchannel; /**< force number of channels */
> > -	volatile unsigned force_nrank;    /**< force number of ranks */
> >   	volatile unsigned no_hugetlbfs;   /**< true to disable hugetlbfs */
> Here and in other places I see you removed 'volatile' for quite few fields.
> I also don't think 'volatile' is necessary here, but wonder do you have an
> idea
> why these fields were defined as 'volatile' at first place?
> Just by mistake?

Yes, good question and I don't know the answer. I can't see any reason for
these values to be marked as volatile, which is why it's dropped. At time
of setting up the config of DPDK, DPDK is single threaded, so there is no
inter-thread sync to worry about.
I'm therefore assuming it is a mistake, or just over-caution with values
that might be shared.

> Overall looks like a good cleanup and separation, though I am still reading
> through the patch.
> 
Thanks.
/Bruce
