Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5EB606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nu8TQ/4J
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D691B402DF;
	Wed,  9 Dec 2026 19:17:35 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 609E74028E;
 Wed,  9 Dec 2026 19:17:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796840255; x=1828376255;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Rm5RaeIFoDjQH4c5+5VMrm8zDoabamsIbuhdrmTkFkw=;
 b=Nu8TQ/4JPhGuaHXPLflZP6OuhJ0m1VVIfQhS0hBLHjprKGgjRRGLxTgI
 TXTPTISQLuy5r+CxLgMvV3RLrCyGtw08NMj+g1/Gt3QIIG7q6AAQbBIZJ
 d09rqwAbOJDWfDO/J9VddC8P4YYFqT+A/9OvUajyP7V1bWx/x8Thg+Hun
 0DHMVUmoRAawDD4ThQP537jlcQfv2a9rsXF6TAP415UUkIZnUa8zK0GoF
 uxGCNTwbJhZnIGL482b1p6EXQtvTzinRcumDVs5RE60J/ul5z6+7O5AtQ
 gHjXL0XLLSGSsPVxm85FTvQan/AZh33qHu0iv7dP7yqh2uW/XH7QezGNx w==;
X-CSE-ConnectionGUID: aRmIQH6hQQidKAGa68ZybQ==
X-CSE-MsgGUID: YK+ItDPrRoiGRlJyS8VkVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5716922"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5716922"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:14:50 -0800
X-CSE-ConnectionGUID: 5MJdsxEkTwGmRQan2kZX1w==
X-CSE-MsgGUID: w8HwsizTTsWoYw/Pk2ewfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15241297"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:14:48 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:14:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:14:48 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:14:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fTcYBwYPwkuvlJOhtUF+8Xow6Ci8aRjS7VtibKlgEE8zt+910DYyh1nMqYO03oyrvRhs1jwPK5mBHM9/TLXD7ZuFYjtLJNVSr40VZwk/9UbwmTEapqm8r674vg78XpVIIpl1/tO2Z7XYtJwC6F5Z9TckKFwKMqEePDRNQX3SiOi1TUZ7Idstm5uZXxKVRdBjeQbaumY1fsE6lgVtDX8pV71WWSb1zX342lP0HciCd+xpB5ntLdlw23iFx8fVtF/saR3paVBLWD1pRgR7Nqn9O7vxbbPZlCMZ7KoanYKbohhJlJ8MJauVdY14v/jnwz49VTgiDyXw96Hl3nn5n8kkcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rm5RaeIFoDjQH4c5+5VMrm8zDoabamsIbuhdrmTkFkw=;
 b=wviqNvPxHG567d2kdKah61Fox78hBpkHKWDTTfUBwalGexfrwV4VGPsQqcOyNXcD2uIB00yyZmO3YcMLU7M4NktMtX/MrMpkx08KZTE8BnjLtG/ddVFzAABN48aJ2HtViuVnuqsYex6yByAZituQ1uPVMWzr8b6PTR7c2/FSbdgHWuorHVhWboMTLv74urbnD0q3zCB2soGFPPQnR5qfEeo6B+xkbdfNmD0eslkPbxYJc9QQbaqseVPRw+xB7jAcBLzLPU0H5s9zA4XvPiRcILu0wIOAyzXiePK06pSl3/FO6kiSezOM3vhjjngj58tNAC5weOA54xAw3rcVzuNHvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB8600.namprd11.prod.outlook.com (2603:10b6:510:30a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:14:42 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:14:42 +0000
Date: Wed, 9 Dec 2026 18:14:36 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 02/12] net/cpfl: fix null dereference on PF control path
 failure
Message-ID: <axmajMw4w3A33tBQ@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <5fc6484e2ae1f45f967e223edee72115b8270af9.1796712350.git.anurag.mandal@intel.com>
 <axmUpZexDcO3fEqa@bricha3-mobl1.ger.corp.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axmUpZexDcO3fEqa@bricha3-mobl1.ger.corp.intel.com>
X-ClientProxiedBy: DU2PR04CA0079.eurprd04.prod.outlook.com
 (2603:10a6:10:232::24) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB8600:EE_
X-MS-Office365-Filtering-Correlation-Id: 3af33919-9dbb-4ffb-e828-08df56204b90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|10067099003|22082099003|18002099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|56012099006|261102123227099003|261026140227099003|261022113327099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: t9A3dZPm1vQH7mFHNoysLLPlVknyYp/cZcVuyYiK/gastIJcqxsAOkA5kxA4Ls20emQ5ktDhKtrVo1MNZc8QloEfM1oX9z2Kkea9hqlWIj6FD67PxyY2vS4l88WgSS0KQ9x0FG5pU2Nfl81LChuwDMSRpIxMNBmvUYFgt72Up7B+dbdlYWdpoJbW91PXICPMNtepXHKGf3s0+ts2yACcN5jN0JuZSyLN8VpQ+NJKwgXVAp13jfqE1gTFZuUPhdY5Njl1je48E9uYSOs92yQ5PuNQjtDZe8fmv1SbqD9V2wJd4MqtHcLzjAG6+k7cWEnATGaEsJtjqSp7xNDGYfYp3QCs5Ei+crUgqiyFyytD81ylr5GOYNXQ1BWyrvnwYZLyix/K6XDzOmSTqQwD74nPii15IxRDBrzCqrOKjlWjHve0EeJxe1UwdCQYgXpmmUEOFj68fJvXc8dBE6+Yk8GK3Yarv0462lfvm4qzryFeSgOIIB49UmMrxxHFjPOvrJQh0bp3pKtmEZwb//3SOdn4WVSQ9hVSXziItM7HDjN+MO8MnO0elNRZ1Q2szATHfXMPuoeC1cPzBqHCftGC4hardE0tES1CMySmzCCvnVokEuRlw89RkYBVoMqEmr/ALoDx5YAqBOiLL/hSn6yNBF8puuSuzwMI1BveWQl32SJiJF0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(10067099003)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(56012099006)(261102123227099003)(261026140227099003)(261022113327099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/6cd0cmKSBHhGwm1CRsvYa3/ohKh9lW5afXXWcOCjqzvo4VZjla/5buaMIIg?=
 =?us-ascii?Q?DABROFIr0+I4dyVxuEfCFAiivsxRIoy/UTGo05s1o1vXy5pzQxrJzNVwnCc8?=
 =?us-ascii?Q?hb6kl2dBhfJ+6k24zzlKitharRzbLMvTrHDHoaenaQ9IDLnTgCUwy7o/TeYq?=
 =?us-ascii?Q?BhHLioI5AFp3Hhze1VTxN3n13r2zY2wWv4yK0yoRicVh7CuGvOvYFC/qgHff?=
 =?us-ascii?Q?6HgOYSHNOBpuGX5/5CRndDpKx3evttPG+Lf+Ygj0Bm3e5e08nIe5hXgUhX9S?=
 =?us-ascii?Q?/20o1+mTZ3mgbVTSKHo6xe9UvbdTql3m/lkGUKZq2tT8eKXc8ZUtUWDWt3jU?=
 =?us-ascii?Q?0OZS2QefDhSHGZ3t3BcYR9bD4UK4lTxUOl/REpEFD1Y4VW6q/iXAX9U9gaSH?=
 =?us-ascii?Q?j1Hrq2Yif9RhYrRZBKgWGKIdYTHVzZ2h2LwLtezMDCsK0eCFKwEJyiog2DlA?=
 =?us-ascii?Q?4b1zQNlU6R9tFqHHJ4yxhtLcko+XIfeJEzfOxxMRKbLUeJQWpFKJFJDi1ab4?=
 =?us-ascii?Q?5bQmp03Nj2TRr0+JR4Hf1MdsLQ/b4kOS+nRWt49UxQEYDBFm3jeztKLDpFUw?=
 =?us-ascii?Q?P/9o0IP0TM3KbMIdWJ1RfyN52uAuVlGKlNErPijNKWrbW/OEWZA7QAHJg4lP?=
 =?us-ascii?Q?r9G/3si8oIJBBQn4UtuYoABRvrJ4xAeAMGer9gsJ/rlLPv2ZWlBTMZwasyOT?=
 =?us-ascii?Q?hPfvntOpUXh9vkJti+pWas3U5KMc6naMjysbf71dUmmqHj/zdp+JQkS+aSVl?=
 =?us-ascii?Q?+W1YEu2AWsuZB3gwSfAQvbSNwE/qpYc3YW37M/edyX05qsYnopvjhqDrfNcB?=
 =?us-ascii?Q?6276novwYB63AgQ9a/po6ZZPVovg32E5/Aq0l5cktDgkU1yXXpGsNaGgBuR2?=
 =?us-ascii?Q?zbYUffT6v+NsMV1yZgGhTG4n5Ys36WpE4ZDyi4vOmLC1Gw3Gi6KrkxSA3KOj?=
 =?us-ascii?Q?d+kyvpFcZSs74VoMA+Vt0dlSfL8NzGLAELagFW5OFFtbAapXz9ZXzXDkX6hi?=
 =?us-ascii?Q?sFiI+fzBlrWbwUyH5zSMGjqHNtq4fiEeV4e2m7RQx6ngsv8bkbBg+mXIfa2P?=
 =?us-ascii?Q?cs97BY4/hFktG+oFIMpi8+a34cSc4fdl0hhB9F3LNpmpNGfHt0w+dPuC/e9w?=
 =?us-ascii?Q?yCadfiYHcKkgSSMLU8qT9ihvYBiur88R1CUSqwBiUqc5K/6TqMkD6ls2vNrv?=
 =?us-ascii?Q?edn/ser2dcRTME+XXf62jDo/9qNKJRPyvkW7eRDRarJ28Ec4A7kfiWd6oYrZ?=
 =?us-ascii?Q?j8JJJA9rQzsf0a5pbVYgG6aEZE0GwRew3FTW2g5BsQVINXBLIoPZSw5LPL6B?=
 =?us-ascii?Q?GkQJo/0w18NQCb5zOwkVzqksWvRrk5ISSCg0C4P1U3urDrHtrVeKrFcYD+43?=
 =?us-ascii?Q?gQn1bWAvcyrlQlQ0SMeFZ0Y8JVS30f38cxyvv9nAi1GX4Az38szBGNb+n6i9?=
 =?us-ascii?Q?SPjAh+UgUcnw6c8O8oem3JpFV+Cif1ecGA7XioKAFv5HrZd1DPvit1+09IiP?=
 =?us-ascii?Q?pG61Y76qWNTLBC+BoytSFp5VlF2d38juLMQgTJBSyMJ2Ye539iobJhU6MVEL?=
 =?us-ascii?Q?2teMqXFR3CIj62BFdN7c/FMCltVQ6NnsRoifvJ+gesWXbBUeYFYFYuxupXDg?=
 =?us-ascii?Q?5aI66+Oty6vYnoeDkZx+kmEr63L9yqBGhjJA0e+3q4qnkMz5Tp+90qFpfjfa?=
 =?us-ascii?Q?PT/erD78RqdiE4U3Mox9d4+JGyeil+yWrSpixYJvlCw1M2ktLy4NkUKpyTOj?=
 =?us-ascii?Q?Jxb49u06QTjmxAwfnPT8t5HSMnJ9p4I=3D?=
X-Exchange-RoutingPolicyChecked: JAwQ5TfRLpnXbg0zClwJsiowh8fO92xg3phDnfyujetGy/HORomO7G2PCbRSksWjFzT4i3fD84uldazNtELAicd0HhTAmyFVeEww+W6qYXXegZhfidtqUujhNV7hWJ0huN80nEni+0dzFPLb4uRLqjfN/woIJxCXskcLPGFwTSmXqgjOC++rhC3fxhTws4yVmpeRpOewldht+AnmHCW1k18l5MUtjWSLZV5OtpPUG3OYO73mHHhiTtU4kAP8agFh+ReS2If+gb3G9sPWlsCMhrjhmv0y+uaNkGSGpwGXivlvobBQGHY7c8catj/APDbIThDFZ5r8AlBK3v8T4Xw2aQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3af33919-9dbb-4ffb-e828-08df56204b90
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:14:41.9541 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PftQTXGE88+LzMa7zhSOKtYMAaPioOPqHDyxvnX6cgn/rh8LllT4QaKg3T5l2bdhM+qowwGjkiQsUJ0LyIj6ZkbKEwFNpN4wBJnq1R4yBaQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8600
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:49:25PM +0000, Bruce Richardson wrote:
> On Tue, Dec 08, 2026 at 08:01:37AM +0000, Anurag Mandal wrote:
> > When the control path setup fails on a PF,
> > e.g. when the config queues cannot be allocated,
> > the error path destroys the control vport and
> > then falls through to vcpf_del_queues(), which is
> > for vCPF only.
> > On a PF, the add queues response that this
> > function reads was never saved, so it dereferences
> > a null pointer.
> > 
> > Return after destroying the control vport on a PF,
> > as is done when closing the control path.
> > 
> > Bugzilla ID: 2114
> > Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
> > Cc: stable@dpdk.org
> > 
> > Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> > ---
> >  drivers/net/intel/cpfl/cpfl_ethdev.c | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
> > index 4fee29011d..2b6bd612d4 100644
> > --- a/drivers/net/intel/cpfl/cpfl_ethdev.c
> > +++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
> > @@ -2455,8 +2455,10 @@ cpfl_ctrl_path_open(struct cpfl_adapter_ext *adapter)
> >  	cpfl_remove_cfgqs(adapter);
> >  err_cfgq_setup:
> >  err_init_ctrl_vport:
> > -	if (!idpf_is_vf_device(&adapter->base.hw))
> > +	if (!idpf_is_vf_device(&adapter->base.hw)) {
> >  		idpf_vc_vport_destroy(&adapter->ctrl_vport.base);
> > +		return ret;
> > +	}
> >  err_del_cfg:
> >  	vcpf_del_queues(adapter);
> >  
> General query here - is this the best way to handle this error condition.
> Would a better fix be to correctly handle the possibility of NULL inside
> the vcpf_del_queues call?

AI suggests an alternative path again:

(net/cpfl: fix null dereference on PF control path failure): the PF early
return works, but one cleanup branch would be clearer. In
cpfl_ethdev.c:2457, send config-setup failures to a common label, select
either vport destruction or vCPF queue deletion there, then return the
original ret once. That mirrors normal close and removes the label that
currently jumps past the device-type check.
