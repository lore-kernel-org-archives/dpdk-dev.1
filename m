Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23FE606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IPRe606g
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AA2814027B;
	Mon, 30 Nov 2026 17:51:58 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by mails.dpdk.org (Postfix) with ESMTPS id 3C3DE40279;
 Mon, 30 Nov 2026 17:51:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796057517; x=1827593517;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=jmgB0nbhNy3vHJ9D5XQz6fXaTXEOSB/54ehOPaxrjDA=;
 b=IPRe606gptbkzjLHGJMkW37fTwrRCq1CspHZZkSwa9n+8pAbcjQo/7tM
 4Rh0Lvafcd679/x2bRpxrM4K5qzHPaqdT5QtT4MDk/XnS5ZcVFRcItZKD
 dLewpwCN4f9oSm3/JkFqO0yKjSRQwHSDC+TJ56hLBY5PWoda64BegMQBi
 f59wiOqeZyoqdctK5j2K7e8vpivvKt5EYTAkGQLSGZBjopJgrttt9jraQ
 84mJM5YyFjMegZzPuT5zYkbs2ZYCPIGTc4eiit7q1NupztlhwdNK63zGU
 ng3I3C3AE2Svf2cIJTg0X1H/vbzuYTOBGL2MiEw/8Xv88s6v756Fz/So1 A==;
X-CSE-ConnectionGUID: JJtcKMqrQhGubxN7wl4/RQ==
X-CSE-MsgGUID: M11Mku2oSjKFkRlTi6hAfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4885702"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4885702"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:51:54 -0800
X-CSE-ConnectionGUID: PnWeXiCNS7y5cOxvlP1X2Q==
X-CSE-MsgGUID: MSnfcDKYTDa9PfL1mNaFTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13006783"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:51:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:51:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:51:53 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.36) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:51:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K9BaYCDwAWQUpAg50ECbGnZF0QriKsETMEX0CmC26QLpGSY9WM3BYpTnJfPG9+Tfg6J0KQFgq7CTqoRYZiFkNZjlmcPDZ8qtEV/zeviPyFILyQwjLczaiGT5Q5hyXOJgLWtDRheIozE4AKLF24CWprGXxBfl7yJ2j9lbBWGNlmSlGxoSn1fsoUMFK+QZc1iWjAszDR1bK1PQ4jsw3qnsz5XnTGdRgxfMgftIwroUMKlAz+9vqJvG8VnJ1btWDSpSeEhthwH7zCIuOFlTdTIUpxCTzH9Z6+kkadCSTKMen8d9wuEYQav1cM0PJ8UR0UEsKTgduAU3O5Y/BiFngApHig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jmgB0nbhNy3vHJ9D5XQz6fXaTXEOSB/54ehOPaxrjDA=;
 b=Srp6f4YHa6AaRs9AOgADAdBy455qp/N9bdx6J/OhgqXNfN2X47SYRQY9AkTYJQrmbU4PGd9ohmv/jpjZK8Fs7IwFq1CWZzi5oqWPEC9+oc8+x0ZLe0VOCE9L+0bUm/2usfJMlqkr7ogy6vN6bRUykrUVl8JyS4/Er1utW56xx3BXURNws0AmE+Z9FEY4U7G3N+iOJSxtiY5l37QqlnTaVj0bBOmfP+7L0H1l12JUDznX2hBgxV+klUqsH4by7Zgpwd4S0gbtEO3QzNK+FwB1ZM0Zyq12+7IVDPSqgXZe3RXnqfdn9cHe94RyyIDVpUPxjxFPIfc+PBES5GOLf4i1eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SA1PR11MB7040.namprd11.prod.outlook.com (2603:10b6:806:2b7::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:51:44 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:51:44 +0000
Date: Mon, 30 Nov 2026 16:51:38 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 1/8] net/ixgbe: fix Tx mbuf leak on queue stop
Message-ID: <aw2pmmdGW9A1PxrG@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <611993e4018655985cedd37c70c2bc61b1d9669c.1795959867.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <611993e4018655985cedd37c70c2bc61b1d9669c.1795959867.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU7P195CA0029.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:54d::12) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SA1PR11MB7040:EE_
X-MS-Office365-Filtering-Correlation-Id: a51a0449-8f0a-45be-c209-08df4f02370e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022113327099003|261102123227099003|261022075727099003|261022105027099003|261009220027099003|261009221727099003|261009223327099003|261009223027099003|261009221227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: yZOSLtkGv5QRm9cFxNFsB+BwZq2Yb6dmqsqjmonfvz5OX/O+Pk0vJBLYO8dAxWPwopwNwHGBlIRHtRiAFgdtUilNGGNoa5MKdMyZjWkWAP4lKOSm/RwlRHgYr7e/nVEHJOt36tTD5j3eG4x2Nc3aW/i3h7Kbjt+OJtZHkDOMzLXKXetfA4n4V1MUEDdj6HI6da2WUOsEJGT1WZmP7yTBTpi+yP+sa7fbtFjgI02z7GN5BHZrC6FsxlM8E16nvL+oKqXTQ4g0TtY1fvMMwzOj8+5lmPqyrQNlQPtnOjKdwc4LR3e6sYPxT31eCFrXBNlcHkwUyvfIrV0vgoChWselpDRQMentNJ+0G7SuhreqdnRg4j0m6WEjkjE3qSFaS8bYbBr8eGd0vms8wzxGoKsq2S+qk0Yjp/kEPzaKaA09ZS+xmFJn9U64061V0L2DI/pi4NozUOIpMiLuy3CDJGFAXSfHFFCmJzBxeSdsin1JT97VL0XOetlP0+VTOoOSr/DK6+v5wpDoiKlHG+2Kbz+Po91S5l8DBm/aoM+i89sk2HIpSZDhZlT7KMhUnx8ze/GML5A69vzWIoFlZS3qhV3urHTs5LWomkPHdJmwbnsJCmDzSY33aUgnLcRXOCMBSZnKFSubP3Wk6/Xuji/9DKts9wg6zfe5LeyqLu1eLuB0hGo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022113327099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zqFxJOghVQRYpOUQHbeV7OmgBafoQ6S2R1rLOB2qxECOYADjEbRLOBUQsjMf?=
 =?us-ascii?Q?0nnGknt5DCkFsMQuuqyzuYLb0EPFjVOs/x8Q/jttWrVetWwaqicM7gQhX7WA?=
 =?us-ascii?Q?TzPvCEG2a5Zuy2nH3CfOotGcmVlDc7ZYxO9KpZRRWFxFqyF/9hVdrmYYA24g?=
 =?us-ascii?Q?ea7UnhStQFSaZRPmrXXjOF1eIZA8YW6hwHDu1/TyaI10aGcSLC/L/7f+gTy5?=
 =?us-ascii?Q?UwOw3/vJH4B9WIx6OwsXz6iJh62KEsdgohywEZ5T1XZGcJ/JCFQ6lrOEETIc?=
 =?us-ascii?Q?8EJO0FJmuIVr6rM6A+fYWnAQX1t+FjKRw0yoOb1BMZCLJKqMT34xSUqU+e+7?=
 =?us-ascii?Q?bZlMD0GIZKKqOxwq3JOx8ohYAogfDJAS3EWwP4T0pQlZVb7vIpiWwXt82+IK?=
 =?us-ascii?Q?mY/Fj/6SRygBPbg1WQAz+s29qHMOrXlRsGk4LfaovprxUyxGT0CC/tyxu5BP?=
 =?us-ascii?Q?XH7eEJODGvPOKRo52bIBYqO6R75w4i/M1QOt5VGUWGzxiPbib9DE+XFOzvR4?=
 =?us-ascii?Q?I3Aw6AF3RsnLiBhztiGGlH3NA5ROVbQu87jF6SRPRtOh1Oq8Ei0ExfCvAyLi?=
 =?us-ascii?Q?U4nysLh7truDzYs45jc6xrtJc7eHzl/n+aAWboA6WaJqg3XeACK5qViWM8C4?=
 =?us-ascii?Q?kTQLtsgeIoHQZazHZEZzOfYs9DC9a996jcc5oNIUOmfPbSTIqSKvT1b08Cxp?=
 =?us-ascii?Q?gcnEM2/GpaFCK4Zl92x/2GlomHJryvGAT69ilZ6cG2TzYgsyJrnVJSoltV0S?=
 =?us-ascii?Q?XH0Nynstfi4Kmzi/YrQUsmyhhIT4nJiQEF9dePhCEc/1fEGdQeSPof9fzEpy?=
 =?us-ascii?Q?LRp8Pq4jr5HGYp2oLcqkyvPpSD6iHranhA8LCpX/RkywvDMy1VONO34/LDHh?=
 =?us-ascii?Q?EWyfE5/9700kv1+1RmExaiRaxkGocusi3q14Xv02mtO3L4TKstGlT4BemdBB?=
 =?us-ascii?Q?MEe2sCM0beAanO5ZenXBTUCyY70D8KwmpavcRCT9KSPt8FXKmk/caw8hQaoY?=
 =?us-ascii?Q?lHs+U4Xu2bu8Vj2st/CwKbSROnlM4XR+UqiWZDXaTdkaMeVbmD89BqlH1Z9U?=
 =?us-ascii?Q?clnknuiVoH5l67gYGZ8+gXpAwS0sjxE0AbZb6mtvJdTH9TxVSLb1z+hNSsdF?=
 =?us-ascii?Q?7jtHEE34XI9rlzZND+KJuDU3ZnJnp/cMwppQaNQcQBvV3WLtOYNvIp+BG5II?=
 =?us-ascii?Q?tR+oqUs9crhAGNG2ziWKMSCY66/VR2kpdRjRVo3cyUpXFYan39Ffo1nz5y3j?=
 =?us-ascii?Q?fKzbg+SLfyRuOP0cMSDzRPZD9w4PJZGE2ED41PIoPriD58j6fSK35UWTh58R?=
 =?us-ascii?Q?O99rI/21pyzjm6UPYAzqTrk8I2c1mpDu0yRYqPTDnzniLyxL0Vef2zG01goR?=
 =?us-ascii?Q?Hlqv6qlV2gf0Q2+9xuUcETs+aMOkWFYgHoiA3FG4De/ooTDA6jCqtpgkKIkT?=
 =?us-ascii?Q?m4PP4/X4exHhRZmiPVfoWuMH/xUg99TYr4peVhfGu+AdpfkuQTzGRQo2Xr7B?=
 =?us-ascii?Q?+YYiYVqYI7z7I20Y9mRlB1GetWNltV50caDHCfYwAu8aC48W63eJLm84Qsho?=
 =?us-ascii?Q?XnHrsQEVSFM5EgA5K1bdtBimWBZZBomZIMgaJ/kuppM3fTLwULlCRh3SLY+x?=
 =?us-ascii?Q?5Ywq/T9PIhdQKix3fQ7NuK2bUY3EHnyxUUeRYFhP8jcKVsJXRocaDKOWwvll?=
 =?us-ascii?Q?XmEaCZuZPOjMN6HgA+lMoz3gx8BTJmPZXHqzdKVZhDXwxNrB/CQnEXNHTMQO?=
 =?us-ascii?Q?fe/wxO7ui5MSz0bAwlSUQUVjnu6AK4o=3D?=
X-Exchange-RoutingPolicyChecked: W1qGx8EDAqZgL5fDtvvF/sUtGnuOU9LdLy1jkkDuzwhRxq0urSmIVGexkWP/bbldof8d2BF56P8rNwWH5fY6qAbUjcF4Y+DOHzyAxokzyFgO/2HmSVDjpFXrt5Pm41sI4iALGp+vgV5tvA0kS04zHrOYbKMWNLTiKo2ccmSXfMMN4wF+uf+qspkVNJOzEf+7G3UEw0jKlQzx4J3/XqdVPmWUFiwQwt5e9kihxCWH1TNLOXbEyLjVdw+iRzJ/xvxnvfyUZXjXIfPSQigBLxKZKCgrT/IK2aB4SX6YqVQ4yaHetkDLT9+y9LsTCj6da1PcL5K00kvbhOZ6qdVzehTDHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a51a0449-8f0a-45be-c209-08df4f02370e
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:51:44.4654 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hGN5rQ9U7xzFShY5M9VSgKEgRw70MWeacJemM8JQKJqn8uFyxNi2VUOU6XjiY10qBhBqesiMvKdulNK4o232Nvnx0zqOplUGHiFr/UvSEQI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7040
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

On Sun, Nov 29, 2026 at 01:53:06PM +0000, Anurag Mandal wrote:
> Since the common scalar Tx path frees mbufs during
> descriptor cleanup, ci_txq_release_all_mbufs() only
> frees the entries between last_desc_cleaned + 1 and
> tx_tail - 1 for non-vector queues, and then clears
> the whole software ring.
> 
> ixgbe pmd does not use the common scalar Tx path.
> Its full-featured Tx function frees an mbuf only
> when the ring slot is reused, and its simple Tx
> function never updates last_desc_cleaned.
> Once the ring has wrapped, completed (full-featured)
> or in-flight (simple) mbufs outside that window are
> dropped without being freed.
> Up to a ring of mbufs is leaked per Tx queue on every
> queue stop, port stop and queue release, which
> exhausts the mempool after repeated stop/start cycles.
> 
> Free every non-NULL software ring entry for the scalar
> paths, as was done earlier.
> The vector path keeps using the common helper.
> 
> Fixes: bfe024981f41 ("net/intel: optimize for fast-free hint")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_rxtx.c | 28 +++++++++++++++++++++++++---
>  1 file changed, 25 insertions(+), 3 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
