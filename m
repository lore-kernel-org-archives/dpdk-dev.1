Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07C0606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bbr/pb6y
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 718734027B;
	Mon, 30 Nov 2026 18:43:02 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 1BC6E4027B;
 Mon, 30 Nov 2026 18:42:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796060580; x=1827596580;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=mGyUqvqpiFnyN4ziDO2+QcoTTpQdsGp6dLLpOqkn+cg=;
 b=bbr/pb6yvneOdoShVPwdQED1ILmk7lvGC+1koGImM4DvUnWWRXJtKLPK
 RzNcac3NUumt4DD8SM1sOvf2NjKtjlhRjO5MEduYK8l7xvIBsBDesZP7U
 Nz5HURI0HPpslRqR+Gc6gght8YNf+PQ3jQj80USAw1DgqkIOnaUvbTbaP
 HVun+egrzvPuE0SkUoM/p2QQXAk92gDWgvBsrMMTLeIQ6C1RHLmID3dkY
 jsj+MLpDZT6W97NUAMHZj6VpJ6MBW8lu1B4PpKfafOfLNo82kIyGxA8Tc
 EwzZW+I6XkDSc1OrrdU8iRmf7iZsrG9eKa2evxIc9Jz+sjjpce5N+ehcj Q==;
X-CSE-ConnectionGUID: SwoL7QLmQIa/Y4rfhuFrzQ==
X-CSE-MsgGUID: iXl/BcvjRJO+UQYwtA5obg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4951269"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4951269"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:42:28 -0800
X-CSE-ConnectionGUID: dxfCfD+ATfKcyy9tO2wRTg==
X-CSE-MsgGUID: MhpASRruS1m/pUboXrFiQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13497942"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:42:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:42:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:42:26 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.1) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:42:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kJHpm+jUvuWFObCN1ZcBktNDJRfr5q8OIFMZ+XBnqkWReqoJI58HbbL5OPxyx+AG8xU6IcqgXjmc/cRRp85APcNQWD0ZKrBfm/lp9dkJ8mGtwVkEBxQ6t6i8+Y8AA6xBu4qUDQNckmuCWTmsgsZ5wa1cHlktgLUAk4M6RDDXs5luRIEC0DGjZDUKolq0Sus3W5MwWlsnKd+rK0oGE1ICO/IyG18W0wTQP4+QlZJ32gwyDeWkurQRShYlAZ74D4/2vRbwX020APiY/UwAgU+U+a4+EfkE9BWLTNCdMFHQsViCPtVlxsdokAtbftPsKly4e7C4qeGxiaWebyRFpS/ovg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mGyUqvqpiFnyN4ziDO2+QcoTTpQdsGp6dLLpOqkn+cg=;
 b=AG0P1eqVMSEEHZmXzBjMfOSf5KA4/i3nZPwVmUtHcj9+lRaWmEtUsRV5Y9WwgY9sOwm6yB8/E4OAijGvd1p8i0u+t4tu/iFYq5oeMcO2VTMMzTy3WJsX0NpxIctutr1IN1EQ3JhBbgR0rF6r7UpOIKrHtNOpovPbvATuNf9SPKTArdoDJgCnrDtGo/Q0v3wvZyu182tq3DnIBN3BIJYdtm/hxGgAJ5fZw3gm+Z57G5yG1SrJg9rg5JhhZGB6/M7yQPq3OtiA0XtPZmu0ZtkuSAVlsopkbf08tIXgHfnWPqZLVlAUSq9H/21EhHHMtGs1L6kjsGD1vZJIPw1s67HBnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SABPR11MB9939.namprd11.prod.outlook.com (2603:10b6:806:4ee::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:42:25 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:42:24 +0000
Date: Mon, 30 Nov 2026 17:42:19 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 5/8] net/ixgbe: fix VF representor port leak
Message-ID: <aw21e2IvdUukdMsB@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <9536a12916a0826543ae9b631a6783728268dfc8.1795959867.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9536a12916a0826543ae9b631a6783728268dfc8.1795959867.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0331.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::24) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SABPR11MB9939:EE_
X-MS-Office365-Filtering-Correlation-Id: 8778055f-5d73-4622-6170-08df4f094b4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|261009223027099003|22082099003|261102123227099003|10067099003|56012099006|4143699003|11063799006|261021121427099003|261022105027099003|261022113327099003|261021123027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Ape8BaAgNs2Yd6tQbe87Z/g9lWyDwGUqJhbSoXWMqJpogJVX9ygqF+Jc8q1hB7ikPFYW/PwJCifAnj1XScOtEoI/p5m829rYTnDZXtROyMm91IQ3yO579wFRZ7hp/SjkZuWWG8e97VkbCjDwpPqtQlE91oMx8TpEioDYTn1HZYi3ghy50YUChstTVLnlSAUXHD/WBAKqJUaVVJyTwpEIsF5oKa20nfUgjgiRlMpSNtPorlIufv/+AvTxRVi8/4+GBWUIyhYtcIUDjiReIoQn7kpo+VmrU04kG5vti4Ow+hh2eWJFig9HSYbPin5hG1grFXlXZ0SX7XcvUApbYdCAoPZ1g+xKcotbS2jkqmPletpP+D43E/XUbukT73hrMXJII4NHvcfl5GieRTNOfkTve3IJOhzP1p2HFi83quDRRdwmu5eOZ//cp0FfG3e1I+10Df2hPcLVeQ1nP2tLQLWJa55Vjg8LzTQ9N1lwAIDKoOwHQzeTN0YtVRhukYFylp9pV4YeFQhwZbxURc+K7kZ4mZU+eQ57O3UUdFc6Y4HBb50c3L0pq7PvWmn8snNNtIzLNoMlPDB4VeXrnH68/cvkpCJeF0+UtvzZeUMqSqmT2My/U3tctm4Wi1bOf30kFFU0yvljEXgu3hc6HUluJoIWZHTXP6EqXAi6iGtETAYL+iU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(261009223027099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(4143699003)(11063799006)(261021121427099003)(261022105027099003)(261022113327099003)(261021123027099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ff44AkqK3pyGrFrCffghS44HdejjTY5tDdQZ4S6BhwnW4ej5BDhrbHXobJVZ?=
 =?us-ascii?Q?Wi6CjbLll1YGK3Oi+aViszy7g1QVVGYHh4Y6xWO+s01qfjgeX7pd1/6lSyL9?=
 =?us-ascii?Q?JmwoSGQA415RCUFQl6i2xU3wg8wl6/37EgqiSSMxXABjl4UmdI4+Pb5No6WR?=
 =?us-ascii?Q?YHnorkkuyzfBDOC0/05fNNtGsSNJEU8EWXNLxqlyfirle2jBbhFyLFNiXAYc?=
 =?us-ascii?Q?8yFcpPKaPXOMg6Q+eGcoST2ckBFYEWnBCV1wM+DHYvdm8OgDFKWgTWfH8bYQ?=
 =?us-ascii?Q?lbWdFTWGEogGkFtRo30APC+0dmUD/4CM6d5BCi1nxwGPd4jSL9XvaQjWjRq8?=
 =?us-ascii?Q?8PuUKl+x7eWMVr5yOz8CN5mPCcgSji4KHlBpFVTXiocdjqktCt9AcjXxyamc?=
 =?us-ascii?Q?1gTiX76vMjhXaQHp6dikq0OzdI/hiBC0gWGPgAFTr+xWL3gXkuC89uhcProT?=
 =?us-ascii?Q?hszGlugCdX0/UEZuXUfw31B51IYwMttWav0unbsmXJdJgpVD6aHcXs88882y?=
 =?us-ascii?Q?/Jt5CL05HnkMJbwRzmm5UaRkS2i9ctMJ+iXBuJZ7tYi/RfEQ7oTRrq0CJ1Ul?=
 =?us-ascii?Q?AjNyy/8yzyiFeN/i7OiPcbzTugK8lL5s5F0WiaqlH7yT1N6OFDiKQcgZKECj?=
 =?us-ascii?Q?fUULZuXqk7KnZ+lemgmbBXBBOyY2zN/VSvyDb3kBP9hzGgvf6z+EJhxLZmu6?=
 =?us-ascii?Q?U+KoLTqrssoRW04ASFwq2NLLigdzETz5kQLp/2HruM8LqRXHBz8+o78LOZ4a?=
 =?us-ascii?Q?EayNvB9r1hjuxL7QzRVhL/PXERSJ64ffK8em1zyxVsVAxs3GYve2cV62iHvb?=
 =?us-ascii?Q?1vV55gQl8wKzGBG8FkSVXByVoxd5Y0vM0YZudpb+07bryQG2BzEQezg0OZhG?=
 =?us-ascii?Q?jL0s5eF4ehKDFZHhOK37HG1ioxeVsqfH0B+JVfAQYo+o0uJxezgKnCagXXAm?=
 =?us-ascii?Q?srNFiJNiK2+Anp6ddwhdOGnafDvD31JxOwR0TFcLg3ec2+Tada/42Ne0y68U?=
 =?us-ascii?Q?AW48TAn6rRzzAx9M8hYm20jtVWdEcnUuvF7Iexgpujdi8mo1lv0wCXSf9bD8?=
 =?us-ascii?Q?beZPejS75ZqbQtbX/zXoQepvAg3/Cinavu43YP8n5Ll7zN/ezObNvqo3Ojbm?=
 =?us-ascii?Q?qw7LbID1n5x0FgT0UiguUKWPEvmvjrz/XVaxxfDtQYqY82vICVVgSbl6hVEr?=
 =?us-ascii?Q?1OJC/dEZVXgXGQr4PQcH5jdNuFGo06uwheOt+tsxi/RtQbkHTHpA59/9oMxI?=
 =?us-ascii?Q?FdTnINbgMZgszXCF3YD2urnwWUN5B85J2v0t+cF/QwrqLayLRGuGozMFUDOe?=
 =?us-ascii?Q?XIMRp8ZmswVxzPLiQ0yGsKCpJgw8opKyyuYWfuEeHAqdnudjg1gCt1u0ecNr?=
 =?us-ascii?Q?OCJgL27wlN+ZQ536cUPCE2ini6t2KdPPwUPDPmk+YLmhOuvld2gn544whw87?=
 =?us-ascii?Q?PvdK5BEKUtbgyrfSryj7Pei4lX8MnE47sOSsnFKuu5HBHj34f0frJ+HtSey5?=
 =?us-ascii?Q?7vODoWQ+xbunPQLBA4w6PpPDP7ayKEp62E7UUvTR4DR51mHRs3jrq2uhswk/?=
 =?us-ascii?Q?PPtWO/RB7qo8km4gV6x6Wpz1Lt6peIq+5rwFEE+Pa9T6+mET01IEissDoKd8?=
 =?us-ascii?Q?vyT1bDFqF3dQ+KfT/alTJg+XL82KOzyzvrg37WZtuz8A0bRKTSkWzqQOn3lk?=
 =?us-ascii?Q?XOnTCcSmyZY69NZiEwI8Ch+778FTTaf1eCzFvIZZCrDUvGBFLNwsmwiv+wcB?=
 =?us-ascii?Q?GZvLo6lzFFciHaEbcHUX2PswsXQuiS8=3D?=
X-Exchange-RoutingPolicyChecked: ocRCKwg9HO7ffS6aAuj2RlUyEnVg77OUuB4+bo10NOV0sfq4/+c8xpXDmga1PKvFXrNUATXAsCi2uJiZySSx9PYPnP0OyQAimxCnLI9pBD58B03eIgXIjrQjUNOfWdtFHmah7VkcGuwviglBg9ml2sV6ano1lmFDqIZ1t0uIOWJPsPzmsjdQbCmRMRpTHX84AZnx5ZUbgH7pmkpHDCY1E2UyVjWvRnbybZcHwOoK1wVlj2U220SyorO72qZR0MbQ+oVU297KQJjiHh+mJF7X0oPe10lwAO8Vf90E4GgFMqrSzCrbN41YE8dsPLQewamXMGrU700LH7M9nzq5Qb80FQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8778055f-5d73-4622-6170-08df4f094b4c
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:42:24.8500 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x7NrneVYkWNkKBN7Z3piH3fO648VFlm2PYiHoCQRm73NWyYeZe2NV7W9zfmKSjrIHYSzmHYp5BmrpFgA/dSiWeDkduy4KfdG0v3e3I0b3HU=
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

On Sun, Nov 29, 2026 at 01:53:10PM +0000, Anurag Mandal wrote:
> VF representor ports are never released.
> 
> They have no close callback, so rte_eth_dev_close()
> returns -ENOTSUP before releasing the port.
> On device removal, eth_ixgbe_pci_remove() looks up
> the port by the PCI device name, which always finds
> the PF, so the representor branch is dead code.
> Each representor leaks its port and private data,
> and its MAC address pointer is left pointing into the
> per-VF data of the PF, which is freed when the PF is
> closed.
> 
> Add a close callback for representors, and release them
> before the PF on device removal.
> As close may also be called from a secondary process,
> only clear the shared MAC address pointer in the primary.
> 
> Fixes: cf80ba6e2038 ("net/ixgbe: add support for representor ports")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c         | 17 ++++++++---------
>  drivers/net/intel/ixgbe/ixgbe_vf_representor.c |  5 ++++-
>  2 files changed, 12 insertions(+), 10 deletions(-)
> 
Some AI feedback on this patch, worth checking out.

PCI removal ignores a failed child destroy and proceeds to remove the PF.
The new ixgbe_ethdev.c:1722 discards the return value. ethdev_driver.c:387
can fail, yet PCI removal returns the PF removal result. That can report
successful removal while a representor remains registered. Check the return
and stop before removing the PF if a child could not be destroyed
