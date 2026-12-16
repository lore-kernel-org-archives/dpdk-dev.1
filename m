Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD2B606A6A1
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IxS0HYp0
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7A96D40245;
	Wed, 16 Dec 2026 21:15:10 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 81CD040240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 21:15:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797452109; x=1828988109;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=aQMAOqlh5Y9oeh3/ZfrERh8ZQFBe9cuZ1EzxcXNXQuU=;
 b=IxS0HYp0XI3dFPpEa+isLGPfxgujII85eW9yxIiU2Dgo8oKzwVnjrC0V
 wEgC2cxcHrTCxE0jp6R7+My4cU2+oKjB93/sYgaMQXFX27pB4SbJYiZ6u
 UVP5O5VP/PMy3YyFgnqfpGX0nfKvfWYqBX0DImI/9XN6j281scFP7XkV2
 yNwj8+QN3xFeM2COZHh9xhiTQ1gIp7BnuA2dl6Gk9vlLiTf2oyDkQXRwf
 NqrYTWolIY/Y7THhoCh1tgL6DIcXaqWiwJQKF5BK1N7czKvaAxseNgmNr
 u84xS37cppX5DPmNf2NLMbbYNtIpM6SKPMHkkdtKnEWsgMJ785WSVqakI A==;
X-CSE-ConnectionGUID: h6tfZQllS+azKGN4dKmPRg==
X-CSE-MsgGUID: INqA3Y/0QHyy7RlSPe29Cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6560001"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6560001"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 12:14:15 -0800
X-CSE-ConnectionGUID: n1Jg3j7wRweFTWEU4BPEMg==
X-CSE-MsgGUID: vDqNee6xQaWDWWMME8mO5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17612281"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 12:14:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 12:14:13 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 12:14:13 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.70) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 12:14:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gjmV0uRE5VqK9/cQDt+lad8OdIo3upQsmYsgxIiap/pFrZxU7f5Atm2NoEA/m+iJSZ/WY6nYLQqz4Uo9tbLrDMFSsdXcctLN7PoOMXRCYWi6b6qqAIohIEDCCMHXbjseo+ewKN0zzLuf+d6C4E8yrmtj99AfhO6659WOA9HvIckoAr4HvI9dElUy6rZ3w0i0rqp04ijudKQaN1H1sfhqSNzQ0Fs2YJQDI7Dp5QNG60RdqDh9sNDoZCkOSFjs+jr2UEO8xiVV9nEiC7a/gnykn+qg5bT1FA0QF1denQGaYwMFyu+41wFHDxdbDzrHm9F81KICGRYb5RO2N1BBA6Rckg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aQMAOqlh5Y9oeh3/ZfrERh8ZQFBe9cuZ1EzxcXNXQuU=;
 b=Q4rEQLSHZNI/XRjiwAt+XBQ8PtN0+tA4vVaEG+B8fPCvUJip58zKAIUzsoyrSWOUXKBGIl8W5/xmn5SamI7aBJYpvW8RdnLnoAANCfcoZWzLXWzTrh6fYrMFIiYRR4F4Vc+quuY3SRkoWsYGQwJz6RSvDvpe12IuS2tE8uYrhcqu7EX9+YmhnKxxB6DFsZg2aBWYv7NQ/aDf5T+o3smjEtLkSwG8vT205H7lu1U5Pwg91n3PxMOwCb5cxpRzWqASZ7fcyhl9XLkhlFixnTI3mCakoYUwDXVuNW9k/OmOyuMHaswTL7GZOAMwf/B8LsAVwfGcOshDFliuOOz4JxCIgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by CO1PR11MB4818.namprd11.prod.outlook.com (2603:10b6:303:93::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 20:14:09 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 20:14:09 +0000
Date: Wed, 16 Dec 2026 20:14:04 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Kevin Bowling <kevin.bowling@kev009.com>
CC: <dev@dpdk.org>, Thomas Monjalon <thomas@monjalon.net>, Harman Kalra
 <hkalra@marvell.com>, Anatoly Burakov <anatoly.burakov@intel.com>, Chenbo Xia
 <chenbox@nvidia.com>, Nipun Gupta <nipun.gupta@amd.com>
Subject: Re: [PATCH RESEND 0/3] FreeBSD: add MSI-X control interrupts to
 nic_uio
Message-ID: <ayLxDAplKXT1LioN@bricha3-mobl1.ger.corp.intel.com>
References: <20261101232154.94354-1-kevin.bowling@kev009.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101232154.94354-1-kevin.bowling@kev009.com>
X-ClientProxiedBy: DUZPR01CA0223.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::10) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|CO1PR11MB4818:EE_
X-MS-Office365-Filtering-Correlation-Id: 5755285d-2546-4967-d5bd-08df5bb12487
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261021130227099003|10067099003|261021123027099003|261026121527099003|261021135927099003|261021121427099003|261022075727099003|261026140227099003|261022113327099003|261022115727099003|261026130827099003|261028144727099003|261102123227099003|261022105027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: YfRHCSbXTjSqNXisvxxq82WJ1Jd1fELpU8CDYfEbrn1OhkVOe5jhrIZn6zl8gLb2LkoNdDA1buDzv5pzGQHnQSmiWhYT64NaYAEWmwHe9R0EWwXkqAD7gbmdpe4jeTvWitv5RoZkyJiGjpGhmxpzR1SK4M4SiJkTjiQ3s6LULBjXe1vPTeU0jNaCQGvX2e4ceg+g7g9E3A+zcvdgy1NTSPWXjxOeqcPon1Sj0Yxx5sXYSQZJ120Ewfif6JEEPzEJijLrPKv4cuLQUswfxFhI5s7efVj0CVcIT5mYpgKAtgngM4oVyMIRG3vVG60UR/uAhidZjt2zWzuHpKvBFL/QVcif476wMBJwNYH+HY4sgb7dpIZWFRY22DBNoEkAgiym3eO2rmHy7+3AsK2YfveflJlvto8Ug0xaDwSMVcMHGqjciGcWMzFJp1dRgDl4crkzxg2OUFREAp6H8pBfxx1WPOA/jbYbKHi5KYWUsIb8auavNObDHKHf7PWD3y21k0ZHZeC9t/DVToDSZ9Z8qKiiiMnC7WbWu4ZDX1m2LC+1h7TpqHFLHj8SMPmJ2PM5DsNDqABlpsgz4R7tTTT2Jxsby6cxwf7ykchG5L+tnGuMGGjBTLjABqwW5E6FQWGyktHMofkbzpSSuIWgiFh/Is5vbHPrw7/n9sCXsLrQaFNlzGA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261021130227099003)(10067099003)(261021123027099003)(261026121527099003)(261021135927099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022113327099003)(261022115727099003)(261026130827099003)(261028144727099003)(261102123227099003)(261022105027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NeuLmh6xL2K69sjWZ1PrcxyALPtk+7hD1mulsrq4ihYL9qqOC6ov/LSrzcE7?=
 =?us-ascii?Q?wVOIN3XDm/HofJyeM+SSQk2TK+aTEQJIb4ruywfXcNOd3oRvYGocJTwvTUhl?=
 =?us-ascii?Q?9p9V/nZPYBTJMN7oeTFqquQv5eEid0iTfWNtoN2jkIfCFk0ndHcHhQ+9YQqu?=
 =?us-ascii?Q?lUozZk81Pyqfob1jBOzht3QdO3GcxFvS2EZrlG1m2BEfYe3z7rIBykolNNKy?=
 =?us-ascii?Q?2esJ7g1zfCqm8Pnw+fJZlD7v0aBuJ7nL0NPJHdzQVdj25wY/J3oeETvAl9vK?=
 =?us-ascii?Q?iUUvXWItcvElE9t+mYcb2faqw6eiS+NzzCjDvQTdUm5dtsRTkyVC9Vl2xk3D?=
 =?us-ascii?Q?hHPDyt2ZVAgNwJRO7zCtT9ej31KTkPUfejVRawtW2NgBoayxqdBBMnKz8HOA?=
 =?us-ascii?Q?A+xvBD4qnn+dIzTBWcA3n+hvmH/ToFQIRZL+0zhOLfgRfRvI1NWllG28vx6t?=
 =?us-ascii?Q?FJLCqIvFw58aDbt8p6QmzOxxg/+g5mLibmUwkB0G1cSCf2NW5tgyGNtAwX/k?=
 =?us-ascii?Q?df9LvmQ3K0bJ3JgEI3aR2/xMUJ++2jh1njR++myxd6F2ltbxYo1eZYEeqrIW?=
 =?us-ascii?Q?V8uxOMSI1qid5j6AiVGb+ITxxhFVwBC8XMTwDcwFbC0j2BEzXzCmvLFhLKmc?=
 =?us-ascii?Q?KBmeTKdSUdykgBWxW0l1aNAWFcK7IWeR6Ll1yL/aVQFuTIyiJZYg31/4BOYU?=
 =?us-ascii?Q?nDtpsh1jEmLMOmWSI0KvsfSMxiT38C33AvDIMJaNcJx6NLR8HcEgE8KCbpKB?=
 =?us-ascii?Q?SMncNHlStTbgIuMD9HrovEpfE2eDDLPpeVadn18T2aS9NxaXZugFYG+la6bp?=
 =?us-ascii?Q?KCWGn1nYLHnpD3YXeYCS/hEXb2UStZ0FGVwHY7yKvHCnIMfCS7vWKvvkmOwp?=
 =?us-ascii?Q?OgD4/55WwDyyg/PZGC9gchMuV+kfD9MF1CgXfFuNpNYrisTNbqu9s/jt4dMZ?=
 =?us-ascii?Q?+HPUfnzXgakGnI5sVOZjb9ufFDovpJQ+gVOd0oGhyv9uAMyMHa6AbCrazC41?=
 =?us-ascii?Q?8MYrjM5OlzJmFMDyR/10ul3UpXEUB4Lth4kHFq8vUH8aUgzObSdpOUkc8q1v?=
 =?us-ascii?Q?cvIi1azCq4Hllg/yosihIwCT6LhNZlo19uvEfeE5oRkYUjErIO/YSYj7JM/z?=
 =?us-ascii?Q?npKugXEb9+FszNcKa5jYsKFN9Sf0YCqp7i/XC9hRDapBOTLT6ERbyOxzrYLT?=
 =?us-ascii?Q?qa5BktFced0i3wHCQ/YVSLs2S+nyat3kuPWze7s78z2YA+JaxUHsTaWhfzS4?=
 =?us-ascii?Q?6xpvJjK994AyllSlkUCmcP4ha98JEVKDAJETEB0VPznP6XwjlokKIV81sszC?=
 =?us-ascii?Q?U2Ks+AbOoKlIofeIHA+DQtS+ob4E4tHGZda7Rq3laxS3Kd8Uhim21Ii3NUZV?=
 =?us-ascii?Q?ATAOPaF0e9ONpcqwvIfPzMpafthqs55iqlrH3KlOxTMlcvlzlOE+vHxpfxcz?=
 =?us-ascii?Q?9ksZTdL/PPT8DKByi8zE1vjR5ZzwDkqy1xQ+Ps7l7BkfFUtejBbTfDzsR1cJ?=
 =?us-ascii?Q?4xGihDqL1cZVOmuLuWEDpVUFlhm7A1a7Jov4/fyhb9krOfl7xYHVo9Eo5RPe?=
 =?us-ascii?Q?Dj59jE9gRUnIgMaq97uRxTrSuGkd1PVXxufyGxV/4setLs7BVXvQ9HoEzsNJ?=
 =?us-ascii?Q?b7IzoIF6idMaSUpaFoRcRcqd17IqjUx60vArQTq6mmufTLbbW96TYyfMtKYI?=
 =?us-ascii?Q?Wmh7LzadHv+z3W6ctR4gLI07auGQlJy/A1CqH4NNv/8ceue5oVSDzyDwaFBG?=
 =?us-ascii?Q?zUVT/2VTBhbVsehH55QACusumPLYogI=3D?=
X-Exchange-RoutingPolicyChecked: SrBpXvT/5g/x8wyXBwhEJ3uuK7ZUsnaEIdepMrHmojVgJFh9mnqdaohhjGXjmeaE+bNrjZgPshkmk1QMouKR0GVycjBDVIllex4H2T8hgemEW/9ZPd7AjjzZ1DTGa9zBXt0bReHbokiYELl4qRXsf7RSXo1SeV1YFSLjLk0entFYASvCFg2XQ/7tovBW0R8K8Ywp3ooU5pUw5yQ/htlKFsfhgAjkc+CNXIstWeR4xxZIyhiO7kYybE7x/9U+KU9rW8RcP+BP2rxt947omYJDs+kNrCv+83xS5nrw9MkGfl5EccFu4PNqsTn86PvrA3y7zSUjrb2XsICWHdWXLPpcBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5755285d-2546-4967-d5bd-08df5bb12487
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:14:09.2555 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lZhfq0VUQIWFKZBL/wAYjVX+KlTBocqwwdooVfNKp48TuCdmOBMbMbqi5gRicZwJANS0ZqLxkoM+XTon3ffuLwmbf8p6wVawUGkHXVCL248=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4818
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 01, 2026 at 04:21:50PM -0700, Kevin Bowling wrote:
> Resending unchanged after subscribing to the mailing lists.
> 
> FreeBSD nic_uio currently supplies BAR mappings without interrupt
> delivery. This series adds an optional single-vector MSI-X interface and
> connects it to the FreeBSD kqueue dispatcher for AdminQ and link events.
> 
> The first patch fixes a pre-existing dispatch cleanup bug and is suitable
> for stable backport. The second implements the module interface with
> serialized IRQ/resource lifetime, writable-only control ioctls, and bus
> mastering tied to writable open file descriptions. The third integrates
> the interface with EAL. Both EAL and hardware lifecycle tests are included.
> 
> The series is based directly on main at c981dcfe134e. Older applications
> retain BAR-only operation; older modules remain usable with PMDs that
> support polling fallback. The separate iavf polling fix in PR #125 was
> present in the hardware-tested application but is not part of this series:
> https://github.com/DPDK/dpdk/pull/125
> 
> The polling fix was sent first in a separate thread:
> Message-ID: <20261101232140.94324-1-kevin.bowling@kev009.com>
> 
> Validation includes Clang 21/GCC 14 static and shared EAL, PCI and iavf
> builds with -Werror; normal and INVARIANTS/WITNESS module builds; and the
> FreeBSD interrupt and alarm tests. E810 VF hardware tests on FreeBSD
> 16-CURRENT cover 300 software interrupts, 60 masked/pending deliveries,
> ownership and descriptor lifetime, and three active-traffic SIGKILL cases
> including both primary/secondary exit orders. Bus mastering is checked
> after the final writer exits; reopening needs no external PCI reset.
> Follow-up current-DPDK runs deliver exactly 4,512 frames across 45 queue
> restarts and 21 device resets. Older polling-application runs deliver
> exactly 2,688 frames across 36 queue restarts.
> 
> Checkpatch has no errors. Its eight negative-errno warnings concern
> positive errno returns required by FreeBSD cdev methods. Full-tree builds
> encounter an existing contigmem SYSCTL_NODE_CHILDREN API mismatch; focused
> builds pass. Optional Clang C11 atomics encounter existing EAL type errors;
> validation uses the default non-stdatomic configuration.
> 
> Scope is one control-event vector, not per-queue Rx, MSI or INTx. There is
> no IOMMU isolation or guarantee of draining transactions already issued
> before PCI bus mastering is cleared. Hardware coverage is E810/FreeBSD
> 16-CURRENT.
> 
> GitHub review and CI:
> https://github.com/DPDK/dpdk/pull/126
> 
> Kevin Bowling (3):
>   eal/freebsd: fix active interrupt source cleanup
>   kernel/freebsd: add single-vector MSI-X support
>   eal/freebsd: support UIO MSI-X interrupts
> 

Thanks for the patches. This seems a good addition to FreeBSD support in
DPDK, and closes an important delta vs our Linux support. I've made a
number of per-patch comments, and passed on information from AI reviews on
each patch individually.

At a high level, though, my main concern would be around the testing
changes in this set. Rather than have a new test_interrupts file for
FreeBSD and a separate testing script, I would prefer to see more of the
interrupt tests for Linux adjusted to run on BSD. I'd also like to see any
new tests that are added for new scenarios make compatible with both
operating systems. If we need separate per-OS tests, then we may have a
problem with the abstractions in our implementation that makes it difficult
for cross-platform apps to use the APIs.

/Bruce
