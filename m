Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87951606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FRoSbyzx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1FABD402DF;
	Wed,  9 Dec 2026 19:08:02 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by mails.dpdk.org (Postfix) with ESMTPS id F08284028E;
 Wed,  9 Dec 2026 19:07:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796839680; x=1828375680;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=mP6AOIoYjSgBWDEvgI+WEQ4K74TGW1IffBvPZB/nhRo=;
 b=FRoSbyzxL3dkhyh7/Tu+YsaWf3c2JJkl91GtW+URF2eJ/y3gIJRnJzOm
 6FDQFaRdoPiaPQX4DRgNhVw98pRT+AZ4Tx8Q+k10aP1l/YceIXwBruaG5
 QHSyrbjGVMFstyg32zg21suZvbZAvHPgGC26sJWa91lNGmA2EZoD7qwgY
 ssXywz34tyU2ptLQiHQPGBCY+8DBr6Lr5z3LYRrl1tLRnUznKKm8zbHVy
 K1Beuz8xyn7QbcXejOvHGlxaBg7IEihMjP3/GhMKawFoisrKlI1A11oj1
 xLyUtzFVHIwfqXDUGzcnjV1UXpYjeZCA83PDpdEpsrqumEQT3fzkDh999 g==;
X-CSE-ConnectionGUID: 50bGbEPETK2dj48MRbNZHw==
X-CSE-MsgGUID: kz/0JXA+RKqgssqflkuI8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5726482"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5726482"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:07:58 -0800
X-CSE-ConnectionGUID: 27HLnRttRmuk3WBEB6EmLA==
X-CSE-MsgGUID: 1u2BONUFTMO9KOJEv7rTyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15948804"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:07:58 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:07:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:07:57 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:07:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DJt5k1SEyvr19LmD+KZRjnYBaj6lY72dpsEVQPKQEMK0fiFBmDWGDCO55AIIM0/hzUQPgVo05OJIgfdQJB1C2rp5fp3FFGJR4/NUUcwZcFgnqYSzU7dRnJuAYZ/Diy7cMa8QHzeP/GgCjaPSPhaizULoTwGg60fePNuxOrkMPQU03nCP6R2n7BMj3Uii7oJypeNlS5wJHdqjTSqj+uT+ubMHlbN0u8CjD/9UZlONRQA2jBmwKp19GkVOHi/eZhnGMS23tDj56Xido9x17bNQHsgKLBXaAJ3Ws4uZuhe8h8J7SU6h6go2CSefuOt20pdibumkmoBFXBdO9iqYFF4AoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mP6AOIoYjSgBWDEvgI+WEQ4K74TGW1IffBvPZB/nhRo=;
 b=wRf5p97eiqG0D59aIqioSiFjZBJje7WbPvjlVtgHjn4KnJEdDcIHPO9X6Q7H/9s5igCFeEUxDYiPwMh0QoDawcydQpkxqhW8QT2BNwDo4ldjes3nTZz+i96MxaVkSd6r+bBaa2Hz76s/z+/QtcCaDdq22juwFel5sIl4mnoWuePnNHQq8wS6AZPxxfFz4dg/q7wD0uQLCG4XTr4Hg9X8Gwnr38n7Wiw8K+cFnxaXr/Wl+UZthyIy7DQnok11nICsSeDMjzBGCv2QB+fcarP9YjU2tt9VeBVuXdwLow17Nu2ObrdqIl4m2ii/tCZsw+eWC3VWkXVYA8Z5rZtiDYDTdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH8PR11MB7117.namprd11.prod.outlook.com (2603:10b6:510:217::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:07:45 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:07:45 +0000
Date: Wed, 9 Dec 2026 18:07:38 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 07/12] net/cpfl: fix null dereference in flow action
 parsing
Message-ID: <axmY6kj6zgbZVij5@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <da6dd187f6a0eff9e6e17ae82b482df847c53291.1796712350.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <da6dd187f6a0eff9e6e17ae82b482df847c53291.1796712350.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0075.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c2::7) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH8PR11MB7117:EE_
X-MS-Office365-Filtering-Correlation-Id: a2bfcab7-6df5-4572-3a73-08df561f52af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261022113327099003|261022105027099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: qOVQvLUNmYbhe+73wiLDpb5diAA2JWWD1/3jIZ0seH7RBwoCVpdYLZU8JaPYhGOP/+i07WreUIcuIIgAzXvC8ijv5VlKmUoU1ni96vGTku86HSGu4buy2LPFqdU1eB2hvXMbAPBUqptneIm5BVPVAuFEISJwqRhFS/QPqHsVmiYRLSw9mcNsGAmrlTkL5xIFPj2Tvur/xwfvJoYvsX8wRaWiNzsa3b12+2osB0AZZgJAIMdaS6w4dKfKW3YHMhUosKCsWLCc0Jt02THNivLESj+cxAelG9PoWTz7lw6w2YcD2OvB2PBUYhQckaKQC88GDlF8f0vcBspBK21PttTgvSEdlE2mdHAdKARdkEF8YlHrNhgxtuIWQT2jferBST2xKSEFph6QXlEG96/n98kq9XdO04UKCYaWrxrjbW7vxHYAY/DIpNhVc6jWXpUtH7/jx1VVgY81o/iV4Dd6r9M8p6VBq7Eq64j5qboqslE3wVVfz21zbbXi/bAUNqTJ1Gh+D3MAN1Ff55q35uIJpDBg2N1ECTqnQ1GpdgqOItv9BSd98fSOecyOCwKzVibYJE70hAtJCy2WAxGkoJD4h3n5d1/BeIAt3dktSgXyMsult7p/zjIPWGV4Fn8ZczUMe78a4MR0VmfRShJzPVCfhSKd/kjHEE9z7oWr0nwbyVloiYQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XgstbFkYFzPFfJuZfHgzs+xYH0st/5r5AWNk+TCo2eI+gCIXie5ZaARflWaP?=
 =?us-ascii?Q?drAoSBWPXk8yOslG4DKmSD+t6/mP+zpkNFTNQmIAVUH650CHYGZ6wMJr5TPC?=
 =?us-ascii?Q?BwjTA3P4X8Zm8XCcLeW2ZYpBnmNw2FBFjoEYSs5RjZfj4Yw+jojWNq1uXr3t?=
 =?us-ascii?Q?vlMacsmHP24sKSU98G9jAcKr0TbR9HsHI+ReT2OPlfb68PkqVqlXBJ/7W9im?=
 =?us-ascii?Q?Up4Fo+877SbfgecywdWZvwFKeSwFN0AtJ06sSpkGEw/mMLv+cuUh+BZzTFL/?=
 =?us-ascii?Q?bDj1KbWGaqkQnXTJPTL4pZBR+G6t9PoY7lFipB5iWZxosHsE6dSOJ17v0Ikn?=
 =?us-ascii?Q?gd7dAkFm33YV2jq/eccktTCklDoNXURV5usNIJmbdSfiaV4KIZJyeR7LulgM?=
 =?us-ascii?Q?2Z06l7yFqrJwLjmXnDXXipdlnGw9D3NnNWaGehYgxX23kNSLNxCAkewecAyl?=
 =?us-ascii?Q?7DXr3O/qgVUEum7fagcK9Wg3L392w2+w8f/3widW9Fu7K3kgTgooxT9J7MZ+?=
 =?us-ascii?Q?4GVVMp9kIBrlZAtC6cBPbCyfy/4RJKGah6JETUa2sHoLbduAHhxhVuJAgpnE?=
 =?us-ascii?Q?z1SNQAI5mZcXNoSEBfrm7jNlXKzL66+zlWuUVGhOblzqE2eSsjLACXuBE/13?=
 =?us-ascii?Q?7glWpMdvfOIZ7glUflYMEyc6mpFpoAr7q4eYVukaY0ihB6HxENWpIM6J/gfW?=
 =?us-ascii?Q?BehpPjmVwOnMou5MM1Ew0GLFv/C/R8wWK3kag1NM/ypy4XhLga+qhaH4p7Vl?=
 =?us-ascii?Q?EuL8mixaBPbeKFDRZTS0ts7mODvDmG6KZf80ST6AoYVdsHY5YHa3mwFT+uTH?=
 =?us-ascii?Q?qNuICQunD8vr8hhMA2M6jESLSTKN6MROvGtNB/zqoCc4cYj3sx4YV8ETSgtQ?=
 =?us-ascii?Q?mItm1lqbJZMKZzkTqPNtvmXGAWTrkU/Uhgbedf4jMVETjs/+QIsN2HTbDy6L?=
 =?us-ascii?Q?EDzVZ6RCOYaFlRrjt0E/sNDnGhPfoJG+EUQh4Bf4xbOC9yogJk3t9Vz2pR5U?=
 =?us-ascii?Q?cBa7EUghLQreNe6+9tDjHEi8vnP2ozI/7+beNl49t0ZI1Rk0c8vDVw77hoOg?=
 =?us-ascii?Q?pxG54KxoWN25CA6svxn9NKaAoZTde+00F3NNv6up3XsNI6wdrf+RBBxbiQ1J?=
 =?us-ascii?Q?wzAACxM+eiwe5QGie042MGMktYFazJt7XYgphrxHJIEo+k8vMXSXdEhHq00N?=
 =?us-ascii?Q?y1s+SpNRgbNnvCCl8OJva6FcdBHTjfv4DK7I9KX8QQzYXGBYM1hEd/fp3MQu?=
 =?us-ascii?Q?0mNo/5fe61BYTYLBG5XLd4QogAFEzAKfhp2nlFWCcqIvz7ZbivpQ+GoHORf4?=
 =?us-ascii?Q?x3H8ggFDzCVhhXy8Jz/6clWsykz/6h2D5xpwqCXU1w7EuGK6oa6taXBAMyXE?=
 =?us-ascii?Q?IFpdDJ81FSH/hjlsmmeAkIRWl73nmTeDXn66XhjXXt5wU2ZufYNjVicFAwHf?=
 =?us-ascii?Q?E8/gPtg5J86PWC9VV/c3OiuSW0Nuhbu6RfmjNDh9QUi40qdYPEDN3M73ARxy?=
 =?us-ascii?Q?q0mE6pEMasaII698K1dUQEZvQ8ipBB4CZsdjj+esDnf/oqh4pgj5aa4/XrvV?=
 =?us-ascii?Q?a61bBWgvp4gONN3lDqeJRQraPS5gYa2zlWeYDcx5JaM9APc9jd8/nTYZ36iM?=
 =?us-ascii?Q?HVAU0zTwoV7lHy11VO15dLej9bKNZPLLFIUOY/yCosml44zznzjQ7I3puUtz?=
 =?us-ascii?Q?Mo+Tf/rAN2EBSILF5gQ8D0ZHjYldSE7cJKxsvLxJXaTScPgV+Uh2WkheFz3e?=
 =?us-ascii?Q?QqpcaFTk1HO56KyXT+b38fOp3dRV4q8=3D?=
X-Exchange-RoutingPolicyChecked: mvyPeMez8+7b00+PqIXxBE3O+YA+UXOl430pSbw4We4A2bxkwGx9sX4iOouh2gZe7Rv4rB4L8cBZ8i/XP5wn7AtIxipRGZBTgLcg0VBmJcP4Jd5gEdR8qxzZ+gvs8NzHxZ95tB4ok4tsP8ZB5o0SkPYLO4LiIYI9cW2z/sv4nAr3b9lLyrHUG0sX3HA/DyjZfCoVEanb5DUY2gShFjCW9xUv5n9CrTkWM1iwLGdo+VIGxlEmpnBuofRIGzKeaIxRKV4Ix0MA9TpiOZgWucSnhfBEqNOI+nZtpITnjwkFWtRJCS/jvy5KwJen5N8T8o4akLdbbWCR7B/ykdoT0T8kgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a2bfcab7-6df5-4572-3a73-08df561f52af
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:07:44.7996 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HvveAK1fApNfY6vYTJnRTLd59HjRad81Khor7IYmnTHgCFO784hjZ8SzMEY4p4BVXJ7Wuf7E4z/vsog2dQL8V60XZNSJOJwuSNTv9vGRsl0=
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

On Tue, Dec 08, 2026 at 08:01:42AM +0000, Anurag Mandal wrote:
> A content field of type "parameter" in a flow parser
> modification rule takes its value from an argument
> of the flow prog action.
> This action is only recorded when the rule key
> contains a prog action, but the JSON loader accepts
> such fields in any rule.
> Creating a flow that matches a rule without a prog
> action in its key then dereferences a null pointer.
> 
> Reject the flow in that case.
> 
> Bugzilla ID: 2114
> Fixes: c10881d3ee74 ("net/cpfl: support flow prog action")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/cpfl/cpfl_flow_parser.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/intel/cpfl/cpfl_flow_parser.c b/drivers/net/intel/cpfl/cpfl_flow_parser.c
> index b1d06725e9..a82007ed16 100644
> --- a/drivers/net/intel/cpfl/cpfl_flow_parser.c
> +++ b/drivers/net/intel/cpfl/cpfl_flow_parser.c
> @@ -1988,6 +1988,9 @@ cpfl_parse_content(struct cpfl_flow_js_mr_content *content,
>  				uint16_t index = content->fields[i].index;
>  				const struct rte_flow_action_prog *act_prog = prog->prog;
>  
> +				/* NULL unless the rule key has a prog action */
> +				if (act_prog == NULL)
> +					return -EINVAL;
>  				for (k = 0; k < act_prog->args_num; k++) {
>  					const char *name = act_prog->args[k].name;
>  
> -- 

AI has some feedback here, that is worth reviewing:

(net/cpfl: fix null dereference in flow action parsing) does not reliably
reject a rule that uses a parameter without a PROG key. The new guard,
cpfl_flow_parser.c:1992, checks whether a pointer exists, not whether it
belongs to the matched rule. The matcher executes cpfl_flow_parser.c:1881
before validating the candidate, and cpfl_flow_parser.c:2076, outside the
candidate loop. If that candidate fails, a later non-PROG rule can consume
its arguments instead of returning -EINVAL. Keep the guard and move the
zero-initialized match state inside the candidate loop.
