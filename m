Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C1D606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R+rZLaTW
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 67FB4402DF;
	Wed,  9 Dec 2026 19:09:15 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by mails.dpdk.org (Postfix) with ESMTPS id 629494028E;
 Wed,  9 Dec 2026 19:09:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796839753; x=1828375753;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=QtMlaJux35C14qVS3iUu95rJtIEovl22NVz1/thWwGM=;
 b=R+rZLaTWuN2CWEk8kgLn55j3Ovqwkc2p8rf5IqZxSBRD45snVJWiI7gc
 w1N756zDiA0PJBaewOMhJtTpM+ofIHF4+JEWWoOkP6u13wuHlUDzwfi6Y
 1zU7lXqXbeaKGT/rFmR6AQ8eL2WexuftB/uOXMBUls/kZj2zqD1ddYykQ
 BQAAWGh8YeIqZHSvcHcZtS2rJgMsR6OM/2VI0mlK2w4L0x/tRXPqDfKkx
 ZH4B4Gkk0urJevzXvC4NCQCE6a+GJzDfH89xTh87BOTbDd5qsXKQiUKTq
 g/zV0kear41TBX9Qbm8cqKLG/t78zmhAaKjOYZrSxij5AZKjt8WBntoc2 Q==;
X-CSE-ConnectionGUID: z2j97ExDQQmwAY2nCot73w==
X-CSE-MsgGUID: q/1idI29SyOR6JnVXT1N8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5808440"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5808440"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:09:11 -0800
X-CSE-ConnectionGUID: ztUqqTcBTz23McfA5l8Eig==
X-CSE-MsgGUID: jZUDERvQQ+apt/4OgWurfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17084309"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:09:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:09:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:09:11 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.31) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:09:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=THv1QdqTHh3tcobzAy0R+ZrLIA8GMHM5S4tRZU6bfLPfd0SLA+qLvIplEfKHj1YPooOwUE1S92b5J79oi/VuTRFETUVLvBflYuInU2GNdzD7P9WFUes2iT1OqCrEK8uDZy5EV7s6kJWNalSyFK5Bq9Xx0ajPcEveh+aaE4UQm+WpbrCuFLTP9/N5OP9L0UfCfhqZ7E5bW3OFXuo5K95jexkpmxvD6A4DSS+qL4oQa38xayQyfJ1cKVXZt8Z39Jm4bJD5qNLXgKzDMYIFb6mJRiFpXijhWy9W9qBP6nEtr2sFjU3AfKSFhujFKI2S1PTxXccpNJbBb7jYmmCU7wunug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QtMlaJux35C14qVS3iUu95rJtIEovl22NVz1/thWwGM=;
 b=w0VQQKBvhsPfkHabjnkcFpPByY5RrCBRAX8RJb4zYc3XsYNSjjldqdR1iN7tdnmKz9vCGpmqhvLPbcnt3RpLEOsz8yQ9AQk1HXk58I3qKGDlunx4Aq8yrj2bLtP52FQL5jpDj60fDO557uVkPeB+pevMqoCHbRA65YiMDIv52U8h9KA8fMHWj1N4b+ziJ1bqR3q/3rfh5hQ1/WfV3GSepD9iV1BMXBk4CdNgTq/4kqNMxj1Aw99a/6lONFtbt6wLjUfHuu6A1s4AFyCssSpqBJv7bqrtpLug6X+0eQZ+jxmafTS/xpz+6k7e3K4uBVCV6/CK8offJOai5rh3gpjgUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH8PR11MB7117.namprd11.prod.outlook.com (2603:10b6:510:217::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:09:03 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:09:03 +0000
Date: Wed, 9 Dec 2026 18:08:57 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 01/12] net/cpfl: fix memory leak when saving vCPF queue
 chunks
Message-ID: <axmZOcG408K_VjFy@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <a6a7c601b037c54ba48165b9fbddbd15d2499863.1796712350.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a6a7c601b037c54ba48165b9fbddbd15d2499863.1796712350.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0113.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::6) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH8PR11MB7117:EE_
X-MS-Office365-Filtering-Correlation-Id: c01c73f4-0146-46f0-4429-08df561f81c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261022115727099003|261026140227099003|261026130827099003|261022113327099003|261026135527099003|261021133027099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261021130227099003|261021121427099003|261021135927099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: IQfXcsXVvH2rGGl13ISov6fXreLMQtRuJ4BxhpEfi7KPZOVTMV6vkzENnrnAOy9FO5ymiQpZP6zwOCoUUVhN0poHenJpLaImRu/swmNe649wlmoMr/ALi1MOh0o0Z7/nuwJHFKfAPLI+K0DNGs3GlvSJFjFJo2Q6am2HnxNnlCQ/zBbQ5Vt1E8d+no2cAlCS9H/fykpLnzQKReu7Rr27o43a0mdqlQPlQ3ypY0adD553uqO2l8EEDwvZbUYbLT2Xp/CcnyXHjdFy7MHUpq71F1xx5Yxfo93iNjYqwDtNzpd0Rnp2DieyMf0JRK0lvE5mVSGiGg66FiBEzOU3GeMkB6XiKFsjSYPs3Ai6scGZ/mZMXvn6RJwsU6AXqlWZO+WEAsfX0Wrey2MjRdp0VzTkbHVDpHWCZOTz8VaSYQ9mTycJfvRXdo8rbQqTDDo4wgCQioxi7S5WzHNfh0K0hZ3eq43b+4sy71mbaanpFNIkwm2FYlGKe0Ti7dVp5V3Dl5kITIZUH4/lOWbSmGbnNJyHiKzY+XwrMRPFklAOzj57SVXd39DyIbTErQE/eLedjkAE3gwjTYag9DmgBtwVCo/pIRP4s90Nm/LTObZyApVDoa07P0/W3HuvCu4Rav2eNH5oCbDwA2qZt761eX06l6EAs1KEiHzXDKrcHa62X2aiImw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261022115727099003)(261026140227099003)(261026130827099003)(261022113327099003)(261026135527099003)(261021133027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021130227099003)(261021121427099003)(261021135927099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?w49m/53zkdG69GxaZnTxurrVGUjc+4R6XN9zrhZiYi6sYvIZ5Uc6tcrNvg6Z?=
 =?us-ascii?Q?9pik+2YnpRkfxu1o1IMURKUPIdJwGeKL3URp10lOQRiUf6C2JrKJvqaQgcxE?=
 =?us-ascii?Q?7+/LbLaQusJeEHt2mktAZnOqYtVGX99ACZjGUA37jedKwaHAtFvkfZd6TwdI?=
 =?us-ascii?Q?ZapjPaWLgh6DAnKSb+IiZu2PkIx2UB83hvsODe8Yr4KTJMRVpQr5kSPRRbJU?=
 =?us-ascii?Q?lrboBVdzXoewqWTmDCtZnjJVCQCgtolpL/wTqoc2EfA1J5PoCf7jNDBoIK31?=
 =?us-ascii?Q?GnuewCEel1+fCaxvCkq884/IS2DucYRknDFWKRVH/RHcfTkgbDhAgdfmp2Nk?=
 =?us-ascii?Q?fV2IUa9CFkNurnjyU5Yke2bpb8nQwHQyWXlWJ8GYlsRvAT3tnHqv+j/XApgp?=
 =?us-ascii?Q?iIQKUXdGlgcDELksMmBLMuGt6I3HijGziFC/27CdhA0y6iQnnlSwiHGZWlMI?=
 =?us-ascii?Q?rpXfWuaLdSbJs6U7sNTdzvxxVcLk/BcJajmJvKxeVP//12Zazz4kjmjsV5A4?=
 =?us-ascii?Q?MBek3Qm3GWhTxfJsFwxWdzZhrJQPu+ZpE7+/riIW/7cq2QF/y4xaurD+FQwk?=
 =?us-ascii?Q?Onv7VrMA1O9GnJKa9LLh40uLnS8eXJzg5jq4AZpxJPYI2TWnGPZaScSp7BMR?=
 =?us-ascii?Q?RK8TP7maHQMOifEmfz7SBjvIZ8tdnB28vADo4VOgEZ+W8TI/BtjmZs9+cBl7?=
 =?us-ascii?Q?xcd7h0dG5ugHCCY1eIS/E/AgbbC6D1d576OBw4GH7aCMOxY3o1KbW9N0oDN2?=
 =?us-ascii?Q?Kn3a87aN/5Tm8zGtLzJHopWgr9L/kG39cTs2lwP2kcghTESqanC5y0KAvG/i?=
 =?us-ascii?Q?5VK8beXGfDL4/zQXUwzwCGITf30p4E0J7DMXUdBhmPmTDSIRE4FttWgZP/Xt?=
 =?us-ascii?Q?gzD3FgD5PBckswLa4X7RFZqrFODySdDmra7klRfW9DrMG5pIdI942MBynw30?=
 =?us-ascii?Q?WbVoycW8g3mVM7pwrWFfc2iehgyxHM1MlzbzuEcYKt5V0M+0zk4UiKDD+Mio?=
 =?us-ascii?Q?60h1Gjvk4VsRxmd3rOLb4q7+zTEX4wty4aOTfC31EzCr3UzoacCHgwG7QnLt?=
 =?us-ascii?Q?9+mE4KiqAfgxA4eXpluXuLFSigy9OjP/0qBwQ+cOzFMqfZSeGfpeSOFpe815?=
 =?us-ascii?Q?o4Mmtldpf0aHGVtaaaHBccYUbklNHQkJTTAic3yUamyLBSXyUu8duuJjLJ5W?=
 =?us-ascii?Q?BAku5oSyTI05OCKdVBMbHSIMk2oK1Y51yETyuOl8jCXjXUgcFujkYkuYygYt?=
 =?us-ascii?Q?ZA2GM3yID4ockOklr28ddvtDgtUj0ytEktrjvIet/7DKnb9Gj0UNVXLPElHm?=
 =?us-ascii?Q?09m/9EJ1YQa+odqPjpb4OxDDgCzpDzOgG3qb13CvXRlnaUSLCoH0j9q/bt/h?=
 =?us-ascii?Q?CtcJ/Qdn3LqYhf10J1f0aDJErtusDqv/QpD+eB20Ygyye0ZzXlfFWufEh7eJ?=
 =?us-ascii?Q?Z0BGajUY5E4llWj75SD7BqCmXKNGxhOQyDWEEjSTRet/9UVK5YhD/CdN4Isw?=
 =?us-ascii?Q?zQM8dq6PS63f/C8pF1ymWweMlODd1xBC5p84o30V/GlcyhF4vHO7NVHMjtXr?=
 =?us-ascii?Q?McLUKsn5n/YOLWMVz+x7MT83X7y597S9kQKzxPWbCzG1OYCgGs2qlyUoqWqq?=
 =?us-ascii?Q?CUDsRkKMBZiPb+LeeBwb4jrzb0M5E62oHKG2d5Va9ILt9JNQDHMQQG010ht7?=
 =?us-ascii?Q?bpwpnVVAvVKwn2HUBIkpR/xtpQjasJ9fIRGlJBAJPo0qmIWgIxj1KdUiLGPk?=
 =?us-ascii?Q?7bJud3OCHx7XyjP9a1TAlIyjtW+HUb0=3D?=
X-Exchange-RoutingPolicyChecked: GL0crGKlp3/gyWGcy1PifXtRnbbKqlnWkWWuhnUaKdD9HE2uIEahGEFNiPSYjLV+yUg4A2mq3FGYrildJLpOYO6GySyPmpVawVto2nWEmEFUaVIv3l6WpywLNPV+yevG2b963e9+igFuKFwHxAMIxFVkINZD/T7jEi2hxB5gmL/U3ClYqtMUDCk7IFGF1dAjV2fsH5Ht6Jxpq1iPYrVg5ck9E8O7sGWGpfOhbAwyj0ZUjI/ge4a7skK0Hk3EG6EQeEpSHh5TLvHvztOEYxEs2RrjQG01uYTbE1hvNlRSoQ9eNaZ1hMjXyl1WnuJxeJwO76gXqlLe3EckVpXS+993Rw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c01c73f4-0146-46f0-4429-08df561f81c2
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:09:03.3446 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0V1MyYnyvfMWxxMCAiG1VfJ0c+CCzNmiPJy+RLRJsJJKfzjgN1A03WvojdefuyZ4HIWU9ZIGHgn+9MgiRrszXTr4E3Q2l573LTeX2X6Z/QU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7117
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

On Tue, Dec 08, 2026 at 08:01:36AM +0000, Anurag Mandal wrote:
> vcpf_save_chunk_in_cfgq() allocates the config queue
> array, then a copy of the add queues response.
> If the second allocation fails, the function returns
> without freeing the array, which is only stored in
> the adapter at the end of the function.
> 
> Free the array on that error path.
> 
> Bugzilla ID: 2114
> Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/cpfl/cpfl_ethdev.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
> index fd84d9b21e..4fee29011d 100644
> --- a/drivers/net/intel/cpfl/cpfl_ethdev.c
> +++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
> @@ -2209,6 +2209,7 @@ int vcpf_save_chunk_in_cfgq(struct cpfl_adapter_ext *adapter)
>  	adapter->cfgq_in.cfgq_add = rte_zmalloc("config_queues", struct_size, 0);
>  	if (!adapter->cfgq_in.cfgq_add) {
>  		PMD_DRV_LOG(ERR, "Failed to allocate memory for add_q");
> +		rte_free(cfgq);
>  		return -ENOMEM;
>  	}
>  	memcpy(adapter->cfgq_in.cfgq_add, add_q, struct_size);
> -- 
AI review suggestion:

(net/cpfl: fix memory leak when saving vCPF queue chunks): the local free
is correct, but device-queue rollback is still missing (pre-existing).
After ADD_QUEUES succeeds, the caller executes cpfl_ethdev.c:2426 if saving
the chunks fails. The cleaner follow-up is to keep addq_recv_info immutable
and use it to construct DEL_QUEUES, eliminating the second heap copy and
permitting rollback even when the first allocation fails. Do not just alias
the two buffers: the current save routine rewrites chunk types, while
deletion uses the original mailbox queue types.
