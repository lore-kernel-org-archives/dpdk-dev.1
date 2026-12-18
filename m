Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16622606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F6emVNpv
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 41FA640664;
	Fri, 18 Dec 2026 16:41:53 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 7A0AE4060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 16:41:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797608511; x=1829144511;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=r0Tv0dZiGqvUthMckbThDE5IKx2e7XfKUQ4ZBU+fgN8=;
 b=F6emVNpvSx1CUvAs3qZdZIaZLFZwBrOa+N1pFO3zp1e9OzeFgY+iQ2rU
 q6jnX1UKlG5f5BRYScO2U+KPwMY3Otatn0emjgW1s/VD4rLGcMyfTTpIW
 oezqa7n6TZUp6klZcKn6dQifjGrFFjt2j4aP5DhPjGaP2OD+dEg6Pg5zm
 ntvN8LuInTlUJLx6Fw41StsD/MjpbgE8wxvgsW4pFy2OBsaITmpnl0JAe
 Spfn6whxe2gXTpqQccZqBwtYG5lPtBRXG9Swaa6hVzBz806bTQzRlgmDl
 lhFbyUdqjY42HE++mnfxzo2agbQ2d3jOo2ZSkD9geJT0tC6q6/nhyRNvt w==;
X-CSE-ConnectionGUID: eoJ+PoxbSxet0N46pj7OFg==
X-CSE-MsgGUID: OFxHOJ72SCa4l5yHM4h14A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6788348"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6788348"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:41:50 -0800
X-CSE-ConnectionGUID: EXg64X0eScSwSLN3n/jRZQ==
X-CSE-MsgGUID: 4CQKJu+MR72Ela0Op1Kr7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18122903"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:41:50 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:41:49 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 07:41:49 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.19) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:41:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZZX7D1XaNGx055TBcWXJvqBM2UQrTIm5FIQ0OtN+C38HIjQvsZAOK+CArCE1MhSbaJHevLKAqFQy7mC8lGA3GGgPVnLp1aECt63C1L2JV3i7Mb+zlLpm8Y5sH/DELI9rR5ayfpOr9gE60dOj9tztbD4noR1MVY6LUlYdGNRXM28tTd9bAd9hvtdIfb+o9B2CchQyauI8fJYeFaG16Mt+RIGQRTVlVxkde83TDTTVqesuf/66pY7Jk8CQanxv3+G0dp0jUQFSbSiwUI4QcIYupbar3yqFM9jhdjkU3+waqNTaqLvavI6jdISEqheQkjYh4Ec0zZicCORe59Q+eqr3qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r0Tv0dZiGqvUthMckbThDE5IKx2e7XfKUQ4ZBU+fgN8=;
 b=KOm5fI7oKUxvXnhZ+4ods/AtTOfP/Og9DfDRTjPSJ7gO+eWxpGu2jHQUkTWHJSk2o7e/1gz4DHb9fDlUnCCRT+3pt5Gfk9zbBUrCxotyH5/r1DB37JDBftljfhjpsSrEjTIHzvuoMqDjFLimIzUTRawSmtWT+FkJzGR5+l5/ek/SmwxbkWtk2GRlvwdMJkmUxoGQIWT20kopHMnubUOVI8WaICXK2aZK6/+PR3hqe+ureYLi/IFitfnkva6j0LN/5Amp23P+Y2+62ZBAtWxgjTrVHttAWZSxHXJaIZfXsnlVcY7Y0mCpq5OYCB/8jl8yWQqzI7+teM6B/Px1ygKw/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24) by CY8PR11MB7364.namprd11.prod.outlook.com
 (2603:10b6:930:87::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 15:41:45 +0000
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2]) by BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:41:45 +0000
Message-ID: <b6fedcc2-b2ef-48f1-93b2-14fa887554b5@intel.com>
Date: Fri, 18 Dec 2026 15:41:42 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/9] examples/ipsec-secgw: destroy flows before
 security sessions
To: Anatoly Burakov <anatoly.burakov@intel.com>, <dev@dpdk.org>, Akhil Goyal
 <gakhil@marvell.com>
References: <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0181.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::22) To BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9SPR01MB0003:EE_|CY8PR11MB7364:EE_
X-MS-Office365-Filtering-Correlation-Id: 27b8fdba-31c6-485e-b897-08df5d1d6ba0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021135927099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ztGRgjALPCVI8HYA3SJob0cgs2VHb4lQTEz/dNPLR0jzGxc/oob2baeIJiciMIRkp7SJdgDymBv3SVXPIh/szkoUxgW/72EnLy6xSXXIR9Bf1wVeRJ5jZchS//uU5Ne7q/dgEvrQXAeuc0/sPIszcDGa2Au5hA6L1OBe4Gq5k2Ojrt0s7eQ6qxqVa++x7/6Vb1Wkqyy7Ch1HDlkp8Rt9MPef4llcWIx/UjKUHxIZHnlBHiw2lH52AYP9659KBicnIgbBMyT9DY1yHVe3koaBhReBSKD70x0wx8ut9Nh5qT3G/DqoakMfevTKpEuBxvGTG3CPFPwmDvjk+XZMHGWPNfjoTvwJ0Jbig1lOUrX6pIPps1gudR5pNeBaO3YZ3Nfd5+I0F5vTCQhcP3wQPft5zNNnpuXfTS7laTC3DR/X9VLakInuxZ0gS+ST4q76th8FTBSZKgz3zjj9YWwvwxcDnzF5NM+Q/IwaRqGTTFTjYAv8fCATsE5D1V+YTzq8I99LvtBTabybzlXwxJwfib+oH01EcvAw4sLfCpN9e7IKEwQqbvNQiIUKsadc9snB541sLlwrkcCDYldjRm6YSLXZmlxEKNpk41NKCUKK33KRwcLTRXo9LhNvzTw3Yz75g7kcNPR7dNTKNORl/D6kmN0EQSIHqBqVIdgjV9ShIlKVZ8M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9SPR01MB0003.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021135927099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZkUxQXFPd3drZWRFQlliQk1FS1hrRDdDTDE0L0RjL1JBVmh6N2cxZzhpc1Nv?=
 =?utf-8?B?ZS9vSklWU2p1cm9lNVcwK2JNS2pEVnFTZ0dnaXVNMXhYbFR0MlJQcGY2Rm5Z?=
 =?utf-8?B?dHBtLy85UUlYcE1vRm1nczRXVlExMEZmcDVWam9uSjFnbmpRT2N0N280VXU2?=
 =?utf-8?B?bnNCUGh4QmE3ekpZYWZZQmxwa29odCtjakVBUEU2TSs5RStpVTRmOWltdXlH?=
 =?utf-8?B?TWhhUWV4bzVEVTdpWDVFZWVncXBtdUplbWdkV3U0KzJkMTh2cnRMZmNXSk1v?=
 =?utf-8?B?cmFBcWttMFhVWDlwNFdWTWcwY2RuamE3aUU1dEZuV3l5UnpjUFZrZ0wxbjZq?=
 =?utf-8?B?YzdDM2srNmRjb3FQU0QwUWQ0SU4vSGMvRlRPTmI0TmdMdFhOR1huY3MwYXMr?=
 =?utf-8?B?U2FSczhaZ3V6RnNMdERUVDdYT0x5Y0tscW4rN21EUSt6U2hOdW5LMmczMlNs?=
 =?utf-8?B?TE9MSjQ1bFhWUUFJMlk2Z0lzamhOWXhjVUYwSmlFa3JpalR1SEF2TlVmSDBJ?=
 =?utf-8?B?ajZldEppSDVLWW1HcVd3ZURreXVQTVRJWUlnWXRUQlhralpldE1iWGJGL3Fv?=
 =?utf-8?B?NWZPV1l6RGVaYjErZVRwQmdVMDNJeFRSdnVQbXlRRmkwOGJuSmlKRUNDbDB0?=
 =?utf-8?B?b3hEOVpzNGZUd1VRRHJvOXU2ZGgrUVoxS1lLaEtGL0R3QnFCYXRQOTFiRi9k?=
 =?utf-8?B?NWY2REV1WUQxYndVeUdvL3hHMWxJbTVLaGVRQkdmaWMxY0Zwb2l0a1B2ZHZr?=
 =?utf-8?B?bGNDZWY4eUFEdFJPY2QrUnM2LzFjUmtWME9HS0FoNWRQa2xwaGM1bGhlb3h0?=
 =?utf-8?B?aW84c0pFQ1o1QlhRRHA3OWkxMXJMTHRqVlBhaTVDK0UzcnpxL2FkaW5LaU80?=
 =?utf-8?B?MHJXOGpPc1Q1WThCdkozV3FWTFh0N1FKb1R3NmJiS3pRVmYxdFk1VXdycXRJ?=
 =?utf-8?B?UmhWZG1zM2paV0Y1dmUvVlNpOWdzamhvSEh5amxRNHAyd0l4ampoTE85N0xG?=
 =?utf-8?B?L3Q5eVhlRXlkMHJqTXZEaTdGVnBwRHZkQnFiQ2JhdklxNjF0dXR0R3owdW5N?=
 =?utf-8?B?MlpJMHpORGoxejNXMjNKZmRqVmw3VjJpUjMzUXM0d1QreW5pSzIvdldhaGZr?=
 =?utf-8?B?L2U5cGJqRmR5OUg5bUlYSFdMU0JrU1lpSG5LdzU3L2taNENqNllmVjREdjZV?=
 =?utf-8?B?N2lUZHZSN0JSS3BVeGwyTDNwVU5YNGFicHAvNHMwRnZsVDI2T29iK211aTRJ?=
 =?utf-8?B?SlhHd0ZjZFBDcWJmUTk0WDlBWXZLQUFYaXc4UENPcWNUQkNHZHkwZFZMNUdr?=
 =?utf-8?B?Qzhsa21kSFV2Qkw2aWo4aytqM0VMZ0dkYkQ1Sys1cGZFdDhHVVhaWEpDTUpr?=
 =?utf-8?B?LzhDOUVMTUdXeklWMG9Qb0ZidDFjd1N1Y3FPQVFhYnZSUjVDWTN4Y0s0MHlW?=
 =?utf-8?B?UlBNM1NDMEpleHFxSzRNdHp6bDdJaUpDM3dEZ2U2cmVvb25HZklGb1VRUjlI?=
 =?utf-8?B?TVBxM0U0alFVV09WU1RMV1d5aC9qQjRXbXZUNDhCK1JjbG9ZVWtlanNiVVBQ?=
 =?utf-8?B?Wkk3YURxODIxNTZlOHVOZk1wTUpYV0hNakxrVjRudHpWYXlQcE5NSElXTVA3?=
 =?utf-8?B?M0ROUVZvVnpZMEI5V3k4Q1I3TzlnVFpldDFYeUN0bHl4aGl3bjBtTXdMeWlW?=
 =?utf-8?B?UjZqa3o4UzFmQlpJMjhNQmhaWDlPK3dFazZwVDZnMk9jSlRCSTJvYTB4Ui9o?=
 =?utf-8?B?dkJSNXh1cjQwSlFpUDM1alRKMTRwZW1aV2VUYUtiUHNCYlVEWGduT3NhUndp?=
 =?utf-8?B?ZzlYRDA3dmYxS1p1ZHRGWWY1Z09qWm1ZNDc0M09EckxwR1gvK0FsbEVGdUor?=
 =?utf-8?B?RzgwTVRUM2ludmRGbEtMWGVYTnRZVjNHcWVteUVzT0RZSWpLa3dJcndDU3Zz?=
 =?utf-8?B?YU5abEVjTXlvMmZXamhlRXdyOUU3Tm1XMi9KRVNoZlZYWndtcDV3ZXFLSTRq?=
 =?utf-8?B?NFE5d3dlQk1FL2RFNGZzSFBuZmI3S2t6anJhaHdyTDhydXoyNVA5Nno0NEJp?=
 =?utf-8?B?VWtoNGN6R0pvNCtqaSsvSnovS01BKzJrcEhkYU9IOWVQOHI1RUMzR2VvNmZH?=
 =?utf-8?B?VGc0ZVBOWVJ1RytYVUdFbEZMU2tXRWlobnRvb2JWUmh3ZjdiWmlybUtONmRB?=
 =?utf-8?B?VjZuSExvU1NZazNrUmhNV0Vxd2R0QnhSVVNWSG5DY0pkd29NMEFTdStMcy80?=
 =?utf-8?B?VitIeEJZcmpGemlCeGZlcElpdUw2YndhdlJIY01wVlR0WFcxVkRvTnV1OGs1?=
 =?utf-8?B?NVhBS1IwVHhPQ3Z4Qk9yTEhHWG5pS0t4ZzhuM3pQa2JTaEx6THFiUT09?=
X-Exchange-RoutingPolicyChecked: Oi1nfU+suOMe+q90l/f+dZiA03yykB0XVvs77LTDhKGJNvIA/Db1oTOsOmdTjC2wOahlvTA3MuceJ7eBEk+1ck8GcnisJjdmL3jQRq33Kcniq4MV7wxYb4SlO4ij548A5PQLnOp2m3kqNj+B6kRKVzHKM86W36SRo8asdl5dbHllu4eSQyUMyXgpm5mVDbq1zZ5KuTmUjEISj3oqeI+6uMWBPI9K0+JLhKKY9QZm8HfLEWYxdNzoC5b8Wmm4ORhax6PrLj3I8vjpgfd4WVeOuJyjUNccWDdDIf4i/DlKaKY71fLWqYhjrAtQU7oqhhRKWK8eRA4O75/uBeau5L1olw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 27b8fdba-31c6-485e-b897-08df5d1d6ba0
X-MS-Exchange-CrossTenant-AuthSource: BN9SPR01MB0003.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:41:45.2984 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bcOXi+PbBGjQSgHiUCJIV5x9ev7Ljm//fEcF4AEm3Br8TRZKB9HQLIzWGTADyuhQWl6ERE8LTTprJpaNoHyDFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7364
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 18-Dec-26 1:55 PM, Anatoly Burakov wrote:
> A flow with a SECURITY action still references its session during
> teardown. Destroy the flow before freeing the session, and keep the
> session if flow destruction fails so the reference remains valid.
>
> Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
> ---
Acked-by: Radu Nicolau <radu.nicolau@intel.com>
