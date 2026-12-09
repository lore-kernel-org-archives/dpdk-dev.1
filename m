Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAF5606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m8DEIPBa
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3496242793;
	Wed,  9 Dec 2026 19:17:01 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 548884028E;
 Wed,  9 Dec 2026 19:16:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796840220; x=1828376220;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=5/0N+eaRUjphWOjHt6oTSkG4O1U2Cw/DOcN5iP+9ZnY=;
 b=m8DEIPBaaiLmQDeewcBg1TrYkpY9fG1a5jOxgd6q/VcxgvZ/68bdCK6R
 ZCyvFcT7fkBw+N96/xp6n/LfEUS3DBKp28I32SUaPxdcO+X3WugsBNVzX
 w+xQTud6GRV4tvKAc1QdzA50KJSPuN+wKpHjwF54kyvC0toHFtvIEnmSA
 cLFmFGQi60cXf9NxQM3y1ifCvd7N3F4poT2+DwS9u3o5q1y0oei8lCi5G
 K6XQ6APkU3eVCeun6SeOFuZnXPFE1vCUbJpjc8TXdc+VbLlxHcEnToFga
 u023BiyuveDQun261xc8wbEnK1zVP4fxzoWpJlXmGRtYfQPKNPxJpKBfg w==;
X-CSE-ConnectionGUID: oClJl3QxTXyN9GtXtGx4EA==
X-CSE-MsgGUID: tBRAKvcVRWaxhWU9MLsUIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5725796"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5725796"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:16:58 -0800
X-CSE-ConnectionGUID: mFWAVOs7RVuYFz9EdoQeUQ==
X-CSE-MsgGUID: mO+pE2aVSBaMphq6zUMyJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6846850"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:16:58 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:16:57 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:16:57 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.12) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:16:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=McIpMFYPlhXK/APcQV+KHWHOXEXz2ZGRexiDOfPaGdV72DkWWL6eGk6bUNnSkkQQ2MTEp5HeA1+dHadTdpzKlddDZDfM+h3+MtcrT77oyz5lClwunBkKPFCDuDtTsGXbUXHEhwLQfXY/CIqpzOS9vFLXRCvCR3LtBqihBpgbvyesXPnApwwDMwp9IkCzc1eX7B+YspT8K7RpYqRb+ARmefize6lE+q8kTEimNwqD/Wkidf1pJVbGy0EGl+M8BGXj/1bZgmG+Ts9VSY2yaygha52f7tcuwOxQ9kw91QY/LqKYaBZtU9S1QgW3IssFLqjdPn4cIPdmz0Ci5RCvi+MvJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5/0N+eaRUjphWOjHt6oTSkG4O1U2Cw/DOcN5iP+9ZnY=;
 b=q0Xp7bpbLdc/QmV5lsN8zM6IiBxodhx2DCkzqK6M6nw/ZbSeja/yk+sNhHV1/3Dq5Q5GMGSz8UHjIFSDNAI7JB3fAnQzq1wDxMt90afKD5thYtpL7tZ40Jibr3z6I7D+rDWbVqBsf5hWYhbqVPi7nuCWq1dsDOk6PyZY7iPP3xt1foUJoKyp6+t1dabZ2VLR/9qEqtjDPESmGPZVPsrG7CYZwq8vvIuSknLvSTLuHYYGyW0IkZQCHTLrrmSl1UJKkuijgsmk3VzYT9fnfdJ5+Pp14IraPkPKqswfXtBoVMQIgKpA/XU56GpAEG9wQvGzKIHNhNTJJTSVZVYswTqs2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB8600.namprd11.prod.outlook.com (2603:10b6:510:30a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:16:53 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:16:52 +0000
Date: Wed, 9 Dec 2026 18:16:47 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 12/12] net/ice: fix null dereference in DCF representor
 VLAN ops
Message-ID: <axmbD8r67ArzRrhP@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <b954333fd30e28f630889759d917b197f3e71cc6.1796712350.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b954333fd30e28f630889759d917b197f3e71cc6.1796712350.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU2PR04CA0020.eurprd04.prod.outlook.com
 (2603:10a6:10:3b::25) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB8600:EE_
X-MS-Office365-Filtering-Correlation-Id: c1f6c407-6814-4e9a-5f02-08df562099a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|10067099003|22082099003|18002099003|261021123027099003|261021121427099003|261026121527099003|56012099006|261102123227099003|261022113327099003|261009223027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: FZ6Xvmkg1sKGTY8xO6+FqSKfiBx1EDOaJbs3+cpjOsl22h2hiCSu0Q+2TrtFJTNHVMjxO+OUboxwG9ftx+fogHP9B/hPKRZWy+6CuCZgl3kUEnqCzaE59hoCv5fGoWOlZyBYa5yFwY7PwX5lfb6VZctf1IkOvGzRS6QNbGC37nv1QigzGqx3BIvsaTGNb9d0d75jc6ODhWemJ3fv3fIyu0+CaIcpX4Ve0cB+pGM9UZEXlW8obwELtPw94Cj1byb0IBor3vaQAPCBjBpKikGWjB8BBjEm6d2HKc8ttUhW9kHDHdIYZdiq6HVSKHdS6KFAmg/94RkKukn9ahmKsxwipOhPf5bllq5pC/EadIPBBYl37IUi84lB1SADn8aM/KKbwJdMJ0hyENhmzevga7UxoqsR+2u6b2lT64OZFid+YvRfvr7cEK9z1krmLPKissqFncTveUAxeuFN/Rb2/mbN5n44DkcTqedWaJ9kG5RtIrXnG1CzYVzd86uYgXBfA6SH+LRzYFpVPG5f7NOT/R+40ejqkoio+hcxU5pYTrk30Nfcisit1ePVQHqCDDCtJxSFcIlRvE7U7gsem+gJEqYpd3CLtLi2UgMIRB+uh0IhbUQiB1AglkWGo9Xwe17oStPAf4t5ae+y0N62sJNq84GtJmPj/7bzDx6gATo741GFLvU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(10067099003)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261026121527099003)(56012099006)(261102123227099003)(261022113327099003)(261009223027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gY9GmmrJKXe1KQmBgiZUZ7hahbP8QiYOdaPOKcrF7t6KQlR62KUwVy5/LIYh?=
 =?us-ascii?Q?o5s56tMV25j32A6tTg4m7CdkPFPn9H0GM0yvXbwOCtjGENpwNv5JCmD08c+x?=
 =?us-ascii?Q?3GwaD53bvDGJN8S0c032W+SDLlIV9ugspTQhOE+trHJ4WkILFNDnYYko3e5X?=
 =?us-ascii?Q?dp/A6G8NvJp5MEuwphTf99Zo1mvRPe414PeW9SIsv8XfeXgfTBnyNmkDA8l+?=
 =?us-ascii?Q?XvrnJ8NbvwuFjIGQIL9SJuoOIAu65TwLQozrffJVKKRYOhZcrezZ5ab5rid1?=
 =?us-ascii?Q?QGSRh9G9avXocKGXJy3aa+eCfZa5CaP7M65g1EwiaYTiUhQTxsL9w6G5kmYk?=
 =?us-ascii?Q?fCEYUHM7VqYunVyQSQLHwOonezU8BtW0DQeuA8aQoPRORK+2msnJrF68RYE3?=
 =?us-ascii?Q?kSXkCy0ooOLjiDqsgdWFsVs/GfjReLc1wo6JUlZxT2m59/iBT+kNvHFNmZxE?=
 =?us-ascii?Q?32Rlo5CiAddR3N1Dln1lXtid6ULzkzUlPfyqYiHhI8qyNft/uBSWvp1Gp3Sh?=
 =?us-ascii?Q?4l0NeN5m33lSczi3pYZAzk3p5ETpS/OcR6wp88vSwLC08I+iHeKn2uAUqEuV?=
 =?us-ascii?Q?72GFSL91X3anSr1AiVhodRVn1D2NCMqHiDRqc1DZJqIDMdC0ohu3inn1jaxT?=
 =?us-ascii?Q?xCgTB90JGS2ai8hkaABDLGh/msagktYWTyq8X9gOmnAWFW6rBLcEFjWlDJks?=
 =?us-ascii?Q?RuFMoQh7BgaFfAQJehKIr8dGGaIYXZsMijKCC4Dsy9PlG2oZSnoOeqxPaG2m?=
 =?us-ascii?Q?r4BP5OUyXPJ44ip8wus0kHYqzcmLACQdpzmMM558LSCz9dyHD6P9GEj0pHUu?=
 =?us-ascii?Q?2A3tYNlRjklBZQfCcWe9bFOUaS4FzZ7HvR+8y0qWPkd77CfUCySAK308o0jM?=
 =?us-ascii?Q?fVRbrgfCMqckTNv7Pzo1ZAvJTeKlNMyFEd74C9QgB0iKpcvAD1k9YPwxhf9j?=
 =?us-ascii?Q?5Gs2BBheZQJ5y2P3P1jXr89Tg+ZTRYE3BkUOxReVdktlkyJUceeGsxShk2y+?=
 =?us-ascii?Q?4ePODNaqcEvUsZjxfpJmPiU9jmobVEAXu4U6jSYeo4CcLT6rDcrA4qy/jt2/?=
 =?us-ascii?Q?oUwitKl1W+AG1VcfX3BOYLgZpAk4nTAoYbHDVOpQJGH4KCFdKkq9+PAeGIWl?=
 =?us-ascii?Q?tbZC+vIuwGVcjCRMWvHnF5qNzvcdYe1HN3C4sqbOXvinuGOOV64EPymTygg5?=
 =?us-ascii?Q?uqw8FVoMHnMJ/Qdd9N9YAHTRck2LbzhC9vGkFfTBf0+VCt/ipGcIWEJYquRz?=
 =?us-ascii?Q?0BfdnC+4/peZqpEUtcQEJfaoar4/dCXxtnjZ9aq4MInj++TJCkq6uGKQvmLm?=
 =?us-ascii?Q?CKX9O6asMOpAdpmqBXd6PL6dTTl6rH0K8KOXj+PUZ1lq0JWJNjhGlmK2gYxs?=
 =?us-ascii?Q?ixuzHRI9yr7F335PPtR6IbBs9C3yKp2YZjhMNxUL2DPOTSXNiRYb4FLk6yam?=
 =?us-ascii?Q?JqHV7kX+UTTul0RjNGVrmFd+JsZ6qNdn0766ngnh2aWY5HsBAdRtG7hCrIph?=
 =?us-ascii?Q?knwXscNJSilHVHhCt+6IpTWBXJzTcJyfw+RkKV3XrZiiurIpb/31XxoHsgW1?=
 =?us-ascii?Q?IO2B1bo2RR3AX9DW3a1wZMgk/Qz6z094+/3NJt9F0YVLBi5kFl437+CD7p+X?=
 =?us-ascii?Q?L0VP2kT/fg98JZOBa/S95IG9RmBFvfEqzpD6DJDIKQs9OhfPpZaTBIuUltlE?=
 =?us-ascii?Q?Q6bmcriShsBsffMWGAKOPIq48Bc8Sc9rw4Iyp9Yoy3UZsOld1Sd8yW4DT4dl?=
 =?us-ascii?Q?VPNv3aZ0vQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: QzNOoxxs5bemceGA4nUzaavoqxVKAI6eDCAgUXEEbQ2m3KgqCEDyJpk+Gqg3W/nu5QXHfN7FqbNmbwMGW7z9j9eVwwfWLZRH3kCqBiCcVLaWr+wFKIRs9B5/D7255hK4J5iuAugQmZVeD8YwfnHp6Eku0XAzORWxVWhe8ur5F/Eb9Lz4LbT5TI8wvHhBvCrzGmyAwq9DQvSS6gb6Jp+6+TFK5NSG+Ixks+v09rlrq51MCYbhMvimeyEOsAntoFmQRs2iNk+UcpXQA1xynId16tFdAnHaC0wiBe15ASGGNKthedV+L2s2rTu+KGDQe30Bf2QzfJTIid51LJSSiGC9XQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c1f6c407-6814-4e9a-5f02-08df562099a0
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:16:52.8501 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 08zXd8f7H0LI7LDiU0C/wKmenG9F6gQOsHO2m05JAmK4piA2+gb9Uttvx0/A+mqJWm5pkqlRoX6f3Ca/HoShFOTkA6k2YUpXQ5FEcZse8eY=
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

On Tue, Dec 08, 2026 at 08:01:47AM +0000, Anurag Mandal wrote:
> Once the DCF port is closed, ice_dcf_vf_repr_hw() returns
> NULL for its VF representors.
> The dev_infos_get callback checks for this, but the
> VLAN offload, PVID and TPID callbacks pass the result
> unchecked to ice_dcf_vlan_offload_ena(), which
> dereferences it.
> Setting the PVID or TPID of a representor after the
> DCF port is closed crashes.
> 
> Treat a released DCF as lacking VLAN offload support, so
> that these callbacks return -ENOTSUP instead.
> 
> Bugzilla ID: 2114
> Fixes: c7e1a1a3bfeb ("net/ice: refactor DCF VLAN handling")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ice/ice_dcf_vf_representor.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/intel/ice/ice_dcf_vf_representor.c b/drivers/net/intel/ice/ice_dcf_vf_representor.c
> index 564ff02fd8..b32f43ef1c 100644
> --- a/drivers/net/intel/ice/ice_dcf_vf_representor.c
> +++ b/drivers/net/intel/ice/ice_dcf_vf_representor.c
> @@ -230,8 +230,10 @@ ice_dcf_vf_repr_dev_info_get(struct rte_eth_dev *dev,
>  static __rte_always_inline bool
>  ice_dcf_vlan_offload_ena(struct ice_dcf_vf_repr *repr)
>  {
> -	return !!(ice_dcf_vf_repr_hw(repr)->vf_res->vf_cap_flags &
> -		  VIRTCHNL_VF_OFFLOAD_VLAN_V2);
> +	struct ice_dcf_hw *dcf_hw = ice_dcf_vf_repr_hw(repr);
> +
> +	return dcf_hw != NULL &&
> +	       (dcf_hw->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_VLAN_V2);
>  }
>  

One small suggestion - if doing new revisions of this set, I would suggest
having it focus only on idpf and cpfl, leaving this one ice fix to exist as
a separate individual patch in its own right.

/Bruce
