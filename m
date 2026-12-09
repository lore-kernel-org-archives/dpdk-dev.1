Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF1A606A323
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VyXgkHbx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F26CC402DF;
	Wed,  9 Dec 2026 18:49:42 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id B91854028E;
 Wed,  9 Dec 2026 18:49:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796838581; x=1828374581;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=VadHu57ErDncW3xTNK2ldVAGQzQl0G/4lD1ZJ5tyN3Y=;
 b=VyXgkHbx1fIVRmj3kQpq1dXzj5fU0F/rhG2II+yW2P8ickGmHo3glsjZ
 +LnbxZujzIcxdvQ9+V+FM+NmL/FiHdj0o6Fymqsj+EYdp7aMB7q3j1kxN
 DYV9tN8jGn4AUbOtJROTumYB+PhqPZ23ZAxMXSwujkLcoIws8aT9TjBK0
 3QrqUvgZ0Tjt8EbpAaqH1KVxfrQFNv1kMLIdmR/io4c+ZUYzp1BCsNhkn
 qOP58+C+waF2MjpLNvWFP/jswUOGbbE/udkkS/0PjMKLQvyJvnQ5a/dmI
 awnZpRosbvkQR1Jy8KRXtNdJacDgbdBNiLCFgtiMEY/TP9X/gmIhMIZlx g==;
X-CSE-ConnectionGUID: M2F9aSAyTBeYuGtCp3Dc/w==
X-CSE-MsgGUID: k5Z/mnL2T8SWgdNVOSVczA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="325524"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="325524"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:49:35 -0800
X-CSE-ConnectionGUID: PmDwsQ0vQROeHL9xeuCLKQ==
X-CSE-MsgGUID: MR9Q+3MLR26DxN1A80WPNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15495944"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:49:35 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:49:34 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 09:49:34 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:49:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AciXyJ82F8WEtVt2uVLh2zMRiJDKePTq7/SeOzfqJkgAc/42eCduwHKjv13xJ/Ht0nvv76jhde12vL+/4NOk8FFWdkDmiSRITARPRgZKOrFxDCks+iwmHOixLq5HNKxn/SBzyCgWYT89CMRX7wd+7IWIwC6Ey7nsMPfSDGzCPdPlvxXMqmmgQ/3dl1Jam05+7IN7y3phOQAH/6N0lrc7YY2Iks9Y3iIwM8b2g12C2I5IFNFeMSwntu95ZmrXTqf1/cQTv7miJ0whOyWrsBKc0GwIGfdDZJqsKWzUODvQ/Mx1HX075RJsVIKlktT4Bg7gJbM7GmDcyM3E3QGypX/l0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OUjhhheN5gh3/D1O61gFb0Ktn04lP2xdOhxasGkd3/0=;
 b=vUJGVciUSFYJzHprBPladAu+KGeeDDQR/24DmZxGaow7p0KXRqWdb91kWa9jJ2Gu6sFMt/Ihgw8o/lndqiShtrAdcCEGSBIe8jeb1SBbvfjdUo5pxVD8TML0GFGfoJUN9uVIUom2sYhiMaJqf3seRdBlQOsX+5xGFBv9Cyig9QO/azHzo8l6gQ5oeZG80ZIYllxIWWW4ZNytZ6fzDORQ6kKp58SBqBik238ml/1Qc43v2bU/z+3asERaW2K3IZFRszA4TKAVB5VLR/E71+MUdUjhNK4prGnH6ztwnJw0J0s+PAJ/wo+PYU5TaiwuIzvLlS1FURWXX7E3HScqoDtkGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS4PR11MB331194.namprd11.prod.outlook.com (2603:10b6:8:53e::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:49:32 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:49:32 +0000
Date: Wed, 9 Dec 2026 17:49:25 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 02/12] net/cpfl: fix null dereference on PF control path
 failure
Message-ID: <axmUpZexDcO3fEqa@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <5fc6484e2ae1f45f967e223edee72115b8270af9.1796712350.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5fc6484e2ae1f45f967e223edee72115b8270af9.1796712350.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZP195CA0013.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::33) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS4PR11MB331194:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cda2dfe-fb6f-406b-ada5-08df561cc741
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|261102123227099003|56012099006|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261022113327099003|261009223027099003|261026121527099003|261028144727099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: GYB3ZcG25dtxx0I73dVz8bpdBHYTXuMh2vCOVHK1Rf1kMxFq1tM2K3uldiY9/D86ixAVNBH5BBLhZeOZbIyI/XgjGnAbtV+rJV/eWoJcmkSQKgT2ru/E+ILzqRXZYGp78898mT5daB2gzZ/ItgXrdiJspI54Dh4jqkL946elMWfpO1SnX6V07Vrbc7I4G/OXSun7DrWa7kldwt3LsLwz8Pa1BKBj3GhgWkcGEzjSGAChbYuk9zxqzCu+symWZ/wCO/HkfICTAOICdrs6fpo93yrp4nFHKNULhDC6bGdUVV6+6/IAh2Elb0MMXijP/iscckN27ZJ1sEgBt5YjkcgdZwwyCDfLG/H+Xp+TS0+JGukYs5m270DJP+XCYkDcvbNT5k3MxvlfvC+9aNv6ZcycjVy/jmuQ8Wq751/sV+MygnPSs6wPlqrUHBz6hmmSpRaczYtLweU4b5sV3qyBnYz2N7W5hXA9Wp/v3oky2zhdNng84pzxb0mQ8guAXHDZdMVbvW/W5edzUS81qdTYB0Q2JyjRU4OqZVDvpr3qEwErDzty9IvL7drhlic36NOdW88E2TdluOzn825wjyogJgSLnRdsgog4u15WEH/jFBjn1B9CJHoqNeqzsdqZnVzneWZAw6HY5zeW44E2KG09QduvOs4P9qOwwWuMNfYzGbnExf4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261102123227099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261022113327099003)(261009223027099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?F+OGZ8T7XlXyZizrAKgiUPsFqawepODF8rmIWyQW+OMOrJS5YFMwLdogYu2z?=
 =?us-ascii?Q?yQ54KnraCZOBndDH3ne8bbmAbi6QcA1Khwl5+arpzSoqSl4T1TOBo/5K6/JX?=
 =?us-ascii?Q?lyCkBNAw1Rbbvfuoh3oQ24XbA+UmDhc8v2SIL3h4ozhrgv4wUzFiY9d+KVbX?=
 =?us-ascii?Q?xT7EiPqaDM9Hb9n6pm+zyZO7cnbDQ7c5WJ/DgL64MZGhQ0dPjNFYN/gYNx0Z?=
 =?us-ascii?Q?c6jPiB0v1VJxZHOnVvJ32CS+NVskCskh93cHF5OrZcjXqONFdaRzlEnF9gt3?=
 =?us-ascii?Q?KZN00tXpqxJ8wovB2qASksx+hDYT4bjBt7cEOn1xxPzWZa83myuDBS7G+jg1?=
 =?us-ascii?Q?ZSVROyvZbvkuzMMoDVFrOGk31JFioTOoIUUD2GbPC1/5rncY479IWE1Xe4Ke?=
 =?us-ascii?Q?cmYpm0sVE3gT61wuwfJeTr9fxWq5UMsmlpAKsQekMEVn49oHLIBjtPqcOizW?=
 =?us-ascii?Q?EQJms57Qq3YNZT2FrRiAhbHvUgSO0/dIozufHAH9wTxXt61KfOZmlubVch2m?=
 =?us-ascii?Q?fBjRIqqWe8REtI11UtumaLQR+ZDatiutFJ+ib60DfzejYLr8RdmS1TIdaWkm?=
 =?us-ascii?Q?gHzitkxUoWc8TlIyafgGShTiGWbCOqbanPHC8SLH4bqd4ea55EQtMMVUScDA?=
 =?us-ascii?Q?valBrXovAqB7uRx5/zFW0SO96UFwAvVPrIUxC7jfX26XNTtR6hFtbqUj+rfi?=
 =?us-ascii?Q?yxbYAr47KCGhWdrqdSrhIaXL7EQotpAUF5UhbTA9RyDprYIOuMLSxeEkueCW?=
 =?us-ascii?Q?e+t4d0eIAabvAYILkcy7elidsiF0ePsrNr5QksVRjroVt8YPZL4zXkFzYTUL?=
 =?us-ascii?Q?A6vjQrAOQpDooZVQqsfG3lLToGKCaz2y9fZix2h3WvQNtIlc+1dWXnrV+BAf?=
 =?us-ascii?Q?37OoTFKDLHuC9gHkSYruF5JsdCesZnLPIXQIz85/CQ+dlf03r0ENtTu/wHvg?=
 =?us-ascii?Q?Bj21DeO+RHZHOnaqO72Q5Uux4I04L3WqQYrkuUc2Ipmbls6pxUnk+bdvzyAI?=
 =?us-ascii?Q?Ey8NaPKRZxQDhHLrHZy8z9I/GTeYWPAOMSVWilS7/rxWqzsPPYC6yCVKwSD+?=
 =?us-ascii?Q?J4G6PfimMYi8JYUu8XbmPINSqHFyfu+nIdfQ6YQTEIdIehWIUBk5CnJ4cQgw?=
 =?us-ascii?Q?3aCuqzKM/ZE6+t5xn3Jfn9SazPddmF78O0zhioCa4gE38aSLG86JOJYJvPWk?=
 =?us-ascii?Q?csKesDBLytPmiwPTg+6NggSqicXUzooSyKc3Fb4jHsIH4vQQqHRPZcRl6zmK?=
 =?us-ascii?Q?hPg1+rjSocA0++abFFcl8qbcHpyMvvDqaX+X8VY4ZkHpGm+bTdlU2QjmR+8V?=
 =?us-ascii?Q?e7kGwbZQlo8RrVfQk8P4WyZLiFEnFnJP7KtvdtHRvstR3mWC/dlr18N38Kdm?=
 =?us-ascii?Q?ML+WPYRcwBpZYMD1Hq2kIbohD9o1E7n0io0TQapZyLge5u1npQUSOXRloiWi?=
 =?us-ascii?Q?m35S4aLAGu8bSdGSCeFmcz9L9xx2cGuFIZnRxhFJ7aVyXZM9Z7FvHauptOho?=
 =?us-ascii?Q?Ra+usyLFwTQaize1zmP2jDQbWZnRH0WBxvkpFrqXTI8GG2FYCkbrhe4gNV/i?=
 =?us-ascii?Q?PBAU8AK3t3PxTaiG3OUzwqhqEDUy5UZzCFIEny/exdKBbCbWM7qIpHDdcw52?=
 =?us-ascii?Q?TvMk5w4NF6ywYO0t/JOI7hNGhaoxY65Ylm9so2sAnKvweZ70Mkc+w/3JKaB0?=
 =?us-ascii?Q?5MMJ+1vfCR6L8IakXUM7H6VYUHV6J7tyiVaxamrUKsbQYApu0swxd9FiysNz?=
 =?us-ascii?Q?lDhbdM2D3u48HCUJPyJOJQJ8XEZqI28=3D?=
X-Exchange-RoutingPolicyChecked: a5relI0MinSaV2IVL1JTAxqGveLWKlTiq6FvgXcid4cI+cppz8OOBfVUN6nxwEiVuHg05V2SF6cdWpc1cnxAL8+FcjjD7eCrZt8a7Gs83HtIu+oBhqo1nIe+pbsakXmxDokOd4Gt2zlKn7yXDRPQ0jAaJU+cqyZSlHTXvgdePbKNl48ERgJb1Wfxhr5WJXs7Ha6O9oZzpyZgLd21+5toeZGtsmQaqr/wbUOWMNb/4h00o3dnqLIMwPTtr9lsCa2snQsOW8dUVc7BTsGxf7RcgWb9ceUNq/ZeMN7gf63sxScoB/C3eZ/CfdwUVH3I+YJwqfMwSdasg+AtEd8EhKju0A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cda2dfe-fb6f-406b-ada5-08df561cc741
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:49:31.4873 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3PhLrdSg+WYyIQosQsHqP4r53p6BA/Rdi1yHo2UuPNLoEl/AZGmWlGRx4GJKlyt5qXWn5YuH7JGM04UFR8FNxV0aJQu57on/jaM/ruJaQaw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB331194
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

On Tue, Dec 08, 2026 at 08:01:37AM +0000, Anurag Mandal wrote:
> When the control path setup fails on a PF,
> e.g. when the config queues cannot be allocated,
> the error path destroys the control vport and
> then falls through to vcpf_del_queues(), which is
> for vCPF only.
> On a PF, the add queues response that this
> function reads was never saved, so it dereferences
> a null pointer.
> 
> Return after destroying the control vport on a PF,
> as is done when closing the control path.
> 
> Bugzilla ID: 2114
> Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/cpfl/cpfl_ethdev.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
> index 4fee29011d..2b6bd612d4 100644
> --- a/drivers/net/intel/cpfl/cpfl_ethdev.c
> +++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
> @@ -2455,8 +2455,10 @@ cpfl_ctrl_path_open(struct cpfl_adapter_ext *adapter)
>  	cpfl_remove_cfgqs(adapter);
>  err_cfgq_setup:
>  err_init_ctrl_vport:
> -	if (!idpf_is_vf_device(&adapter->base.hw))
> +	if (!idpf_is_vf_device(&adapter->base.hw)) {
>  		idpf_vc_vport_destroy(&adapter->ctrl_vport.base);
> +		return ret;
> +	}
>  err_del_cfg:
>  	vcpf_del_queues(adapter);
>  
General query here - is this the best way to handle this error condition.
Would a better fix be to correctly handle the possibility of NULL inside
the vcpf_del_queues call?
