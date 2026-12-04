Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0758C606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 08:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SHJ40p2B
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A98CC402DF;
	Fri,  4 Dec 2026 09:08:51 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 0A8CF402AD
 for <dev@dpdk.org>; Fri,  4 Dec 2026 09:08:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796371730; x=1827907730;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=uE4VbgZXccbDDfQe0011YCV7Bh0oYQ8iSuhOIcZ5vj0=;
 b=SHJ40p2B6+x0UdZ98+9aWM5PS5DRoeZiPfHIDcB0HQa8akOXlj7LgMSU
 ampA8AVCRmdMpL6sBW/GnIIFDy+wtszdJEpT1P9Ipd2oH4ZAnr4iHL++3
 eJUl6TXbxpnWwzKx6UAyKB54Hu0xxIsgJOfzSJaMsu+G26NlVbY3LAKIT
 A0famKx2LWyWmjhDlZIkwx3YnrAB/3RVkGidpDlOh05z6FuEWdsVlTAs/
 +n3Xm/aduNuHam/OD9UWrtXaD0w2TMaZZoHyNDd7Sa2I7B8dsM20s+mOs
 bwi99nG2wl8jEiw06I6E/KFK6SCqQOo/RpJPtUeifBoT8iv+xCpUGALws Q==;
X-CSE-ConnectionGUID: 79v/BO9dSlaUHaQVe5u/Bw==
X-CSE-MsgGUID: K+YKNKAtTu+UT1chNPxrDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5260154"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5260154"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:08:48 -0800
X-CSE-ConnectionGUID: 8j+anTaMT4mBQFKHT4TU+Q==
X-CSE-MsgGUID: Vy2My+BfSHm7EJpKZvHiGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15670954"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:08:47 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:08:46 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 00:08:46 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.12) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:08:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PpzxUB8Jw6Y49eCErNghoemEGTSu9crOEY0KHf8olMlFPJd+FfF/4crwc9HX7YDLeSEc0ImKihYb94zCfiEDv7MkU2mFJmX0gzX5b173XHVrIrQ6qep49J5nMKZ3WjBVrC+VxcDpgh0UQySsSUMPdyPw12STb94oYR27c/S3/XvsqRzoe6WMlLJVYArp1HwZey3jYFKQwXOU+7G/kHo4wYA+NQrUKMzvnp1h8lvVddb38NskMC4ovdT+2SzHKgULNnTDm2EvgEcNDM19kbdFbp2iTm75aO73q/kDq6NoZUAauik0FkLEG00asTggcnuCKX5gYi/AXPDV2XuMJypWpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uE4VbgZXccbDDfQe0011YCV7Bh0oYQ8iSuhOIcZ5vj0=;
 b=LceRNuad78EdpdiOgCry4W0DQNoVyxuj5QKEF9HbED2+Sf3dhqDV7cmddKrqgCNzj+l2R0mu9t1IeQJlcCzwZ+yfEZN8msAqtYhPcA+m/umX6sH9RZY7lNDWs2/tsoVtep9KWR24DlhC+d42+OCNyy+1AFNC7zwdjD08gkVJEtb5JD1+2oMQ0FzuRvepvhBoGrDHsIsJt1SLvgQ2eVB33xoUMI+HOQTh6Cm23Tv6WEmCdBqqA1y7TOGkk5tiJ1ca6Tw3IrjDwxeEBe3MjPp0eS4qCQ7V69KayGun3fPYtT7W5uSKb3YXlsKh09eUXyXC2UkjmCveXwNO8jSv4UhQgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11)
 by DS0PR11MB7310.namprd11.prod.outlook.com (2603:10b6:8:11d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 08:08:43 +0000
Received: from PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954]) by PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954%4]) with mapi id 15.21.0662.001; Fri, 4 Dec 2026
 08:08:43 +0000
Message-ID: <aa3a0bd4-b53f-4706-a1c0-ca35c60507b6@intel.com>
Date: Fri, 4 Dec 2026 13:38:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/6] net/iavf/base: add VF Earliest TxTime First
 offload support
To: Soumyadeep Hore <soumyadeep.hore@intel.com>, <dev@dpdk.org>,
 <bruce.richardson@intel.com>, <aman.deep.singh@intel.com>
CC: <dawid.wesierski@intel.com>, <manoj.kumar.subbarao@intel.com>, "Paul
 Greenwalt" <paul.greenwalt@intel.com>, <vladimir.medvedkin@intel.com>
References: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
 <20261202125739.3662552-2-soumyadeep.hore@intel.com>
Content-Language: en-US
From: "Kumar, Rajesh" <rajesh3.kumar@intel.com>
In-Reply-To: <20261202125739.3662552-2-soumyadeep.hore@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0263.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::11) To PH0PR11MB7563.namprd11.prod.outlook.com
 (2603:10b6:510:286::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7563:EE_|DS0PR11MB7310:EE_
X-MS-Office365-Filtering-Correlation-Id: c763f972-4c90-4a46-4970-08df51ddd01d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003|261021123027099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: GBfdR/VgA2013T95eGc3Gfh8EEuyhksDqFN1CFU2M8qAjtBSfGEOg5bLqdQ9sz1/l29joxe7kbAlpTsR8Bny3BXWkcyegIhZyn0T0/vzDuqAA8gDQM5+ZIPu/6ATwxNvojcW5sOub3CuMVPJD/W4ykrarnAXSUiJU3yORwlF4lF9P4E4zesPLmtX/c/DLUKV4fRPTjjxZxSDeLmzbHRFSz4i0R1PZP8b0HUujlNj5Tu1BC3Az2gZArAOv3++480a2SnHiZA/AWkdDVNKvZ77J5mh0WgzsucK+tBP0VTwt8yxarfokTKC83SXIuMH/K/IBe9xh/V6klOtbm+57SA3HsDJi2shmV3ZPzR3HdvH9Ptgk7bovq6sQ687JjSpSLIuxQX+8ftyelLYHYaQnlDLg31hi2ED7qRW457mkyEH90re+ptNVaJ8U7mBBj+zoABPqAl+rBAQrD9R0VfWa866uFcEcYDxvorT40DMfdA91jBwHUHkuiY5o2L1QnxjfZ72O4dLhTX7PrQWsC826ZgyN3OTEshzOY5kXFNDwjLQM4Prm0TdTUhk0QOr12e6gE5gqj5LMs0F9FKiY4v26ugx0PmWM5bukfTaL7BnVYqr0KYY+dkSDYBlQ8jf+y0li7wPBCq9QbxrHvODNydlT4S/vlIj0f5x6dic73gmTYkj2RI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7563.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022105027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0dTU1crQ0QrWUFYdTVaWDhtKzhJWDJybmxOSitEdzNkVWFYRW5MNWdMNXhT?=
 =?utf-8?B?UHlnNHA3L09JTEx2bzFvTXRQbnJRMVpUcjNxeVdReDl0b3lwN2ZMQ0o1S3JB?=
 =?utf-8?B?V0hjQW1JQU9VQ0RKUEtZTUpDRCt0VXN2VmpqOGxyWmtGbzNtbS9aWEFPNFAx?=
 =?utf-8?B?bHZjU3pnWlFpSGNQeGdTUXdybWhEQkJRWm8va2JKNjhwaUJnUStoU1J4QUlr?=
 =?utf-8?B?OXpsYkthVm9GU1Jpc0traXM1NkZRQXY5eU0ycWJJM3VCZldGUXNqVnJ3Nkls?=
 =?utf-8?B?aEhOSGtSR1MxbVlIQlNDY3J6djhqQURMSkNKcnhEZUxteXpPR0VHU2lmNDYy?=
 =?utf-8?B?cEpIbmxZKzVpMENIU3pmZ05uSnhGaDk4VlF0U0s1UTlFb1pXL0FEaUVyNUp4?=
 =?utf-8?B?NXQzVXpaN2JLOUFYc011Uy9MOVFsT1dSd0cydUt1aVNHcFpCN3NabDdhVU4y?=
 =?utf-8?B?MUp4eHE0MnVVaGFuSEdqbE8vbDdRL0lBZjFhbGtFVjZRTkhCZHdPTSt4Qmll?=
 =?utf-8?B?ZWpKNkdvTGR6Ujlla0VvcHZBMWFQdDRBMWRYTTRGaUMvK2RmK3F1Qk1oUitE?=
 =?utf-8?B?MWQyc2l6SmJtWnRtSW9FamN6aGVNckM5bk9HaDBQallrUEZoOE1yaVN1bzVH?=
 =?utf-8?B?QURjT2FiVkY0a28xNW9Qamw5emYxQmpnYUVsZmFZTEY3QlF4ZThZOUpTek1C?=
 =?utf-8?B?TnZRYU9wRldwR2x3azgxL2ZlM3FxZW5BL3JYSG1Db1l3N2gxdUwxTFJjR0E4?=
 =?utf-8?B?aDdLaENDNmUyallSZDZtODVyV0JvSGtBTDlTMklNT0trNVF2R2Q1SjVpYmJ6?=
 =?utf-8?B?R2xSUVV3SDgvcW43SmNvcG1TQzJWbWVKblArbWtZZ0RwNnhzRnM0RlR4czVi?=
 =?utf-8?B?elVqU29Dd0N0dnJFczZXOXp0akw3UHoyeHAwSHhQdkNCNXdvMm5JL3JxYmc2?=
 =?utf-8?B?SW91UWlPLy9ZVCtMQndUNlhaY0ovRDRXQlVCK1kybnZqUHJIYmdnVTlTVGFD?=
 =?utf-8?B?UzNQSVRwMnE2RTIzbnpFaldjK2kzemt3bENsMHBqeXZrRnM0ZlBpek1uakFw?=
 =?utf-8?B?MHBxblZ5QldnV3JGOTBROUwwTC91VnR6VDdLTTM1aksreG4vUkp2dnRieFlm?=
 =?utf-8?B?cDVUa000OW9xbG5rL3VDaGhDVFhkdFN6NVdKdW5nU2FEeGw5dUFmemFWcC9w?=
 =?utf-8?B?NzkwQzlKYUlURUtVOFNxOWM0R2hsekJPbDVyZTNpUW5GNGVXSUp4ZkZFWUt4?=
 =?utf-8?B?VjhYUkliaVZuZUczQjZ1NnBFditpR3Z6c2dTdVBKNmpRdmhFbEN0N1JNT3U1?=
 =?utf-8?B?dkNvUGxRNFpDVXFHMnhpTmlaUlZEWkZnY0VUd1VTaE4rUGxibFlkRlNwMkph?=
 =?utf-8?B?aFVGV0swOHJKMFhOeElJdkdKVHh4aTN0bjRKVktHVTNVdUdMVE5ybjdQQXhr?=
 =?utf-8?B?QzVHd3craW90R0EvOENzdjhpdXAxYVRXUHhwS1ROOS9SKzZaTW5aV29jNUdP?=
 =?utf-8?B?L2JOSmJqMTFxeUxGMWk3M2pFSHlzOTNyR2p2bHBuY0k5K0lLNlpPYzE5Y3ZW?=
 =?utf-8?B?RHNVT3ZzRWNoUndXdy9oVFMzN1dVYVBzanUxN0JjRGk5TWdyQ05CeUZQNUM2?=
 =?utf-8?B?YldiM1VtTFNHQkRMYUxyZng5emVJOWRjSjdaOWUrK0hiZ0ZOVm9ycVplVGdG?=
 =?utf-8?B?aCt4TUpqRjZORnl0QXRnUU5va3E0NVdLeGRNM01zZk9BMFVRcm44VFZ0Um5z?=
 =?utf-8?B?TzZaNGZPYkw5SEJmK2hsNlRQaUFPM3YrTzFtais3OU4wT2ZHRzFkUzY1eThm?=
 =?utf-8?B?ZUY5ZEkwQmc0Z1RiUGErYmdwNVFMOVRGOVVFeWNOY3ZYem1GZWhQN3U1N3FU?=
 =?utf-8?B?TDJ5YlA5cVQweFdaWUhoSjVLL3drN2xNZ0IzcDV2K2ZSMVV5MHZicm9KdlFU?=
 =?utf-8?B?ZnRxenJNYlA0cUhSYlFudXE2N3g0TjY1ZExUTDl2M2pGT2NtNFJNQXBLKzNI?=
 =?utf-8?B?SG5TREdvL0V3Q3V2WG5jZ0VUaXY0cTFYTWpNSmtJK3d6eTgwL2RUQ052bnNq?=
 =?utf-8?B?ejJBZEhBSGFCTVU4YStYeHBjTzVkZlRyOHN5VFM4cWQ5YXFZSXlVRGVsNDVI?=
 =?utf-8?B?bXdwZmtTQmpueE1oVEY0aGpYRGQ2ajVaellsUjl1WVBYS2d4TUVDL0RweGp6?=
 =?utf-8?B?RXI4ejh5MXN0ZkJOY2s4WmE5M1JsaDdBb1dVdGthOG9uNVlqRWlycXppZTNL?=
 =?utf-8?B?VHFVUFhSOW1Uc3pwd2JBZVFUSmorMHFnZ214d1FNa0F1ZnZVSTBWY1JGbm9T?=
 =?utf-8?B?UTJoQVVtVXdrUWh2ZytCK21GWElxU3hvdmROM1ZUNFpkMHZhdVdsUT09?=
X-Exchange-RoutingPolicyChecked: nQGLIDHqPr8xgv+iX5vYhEVSUU+bRZerbewiFbaBMgsIPf9lUte/6AKXS72iU1HidkxEGKr4d/0jJyTZfMGH/zScx6t0vcDbq9p2a8NgKwSm1Pg6DAV08vpriL6zU6/rV2lO0M4KkW+Wy+Dmoi02XXoLOEgSYrATzVeY290fai2SbhfKpXorXS8FtfQfHgxnE5+lim1DF2Q9GnR5afwuAAy6dqRJqbjPRRmWyXMB0xZ2ox4OItdC8qVLhH8+W8rD4Wti+2kd0Fizv4rZwFOtFHR0yhbNeCGD/FbzdewIdcmxTFbvhFgEabyF+H2ZIasmh1PZcru0ajVn/jkzc7uS3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: c763f972-4c90-4a46-4970-08df51ddd01d
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7563.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:08:43.5150 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6zlj+XzsXeFMnfjRkOF3/44Wk19rS3Vf8rhMdGYmmW0kIl0v1RZegAFIqZy+tuvxNSSrjpJi8L9gUReYj4LSjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7310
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked-By: Rajesh Kumar <rajesh3.kumar@intel.com>

On 02-12-2026 06:27 pm, Soumyadeep Hore wrote:
> From: Paul Greenwalt <paul.greenwalt@intel.com>
>
> Virtual Function (VF) Earliest TxTime First (ETF) hardware offload
> support is available on E830 hardware.
>
> Changes made to support VF ETF:
>
> - VIRTCHNL_MAX_TXTIME_FETCH_TX_DESC accounts for the additional timestamp
>    descriptors required when wrapping around the timestamp ring. This
>    addresses a known hardware requirement when wrapping around the
>    timestamp ring that can produce a malicious driver detection event.
> - struct virtchnl_txq_info and struct virtchnl_vsi_queue_config_info have
>    been updated to use a deprecated union for the ETF TxTime stamp.
>
> Signed-off-by: Paul Greenwalt <paul.greenwalt@intel.com>
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---
>   drivers/net/intel/iavf/base/virtchnl.h | 30 +++++++++++++++++++++++---
>   1 file changed, 27 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/intel/iavf/base/virtchnl.h b/drivers/net/intel/iavf/base/virtchnl.h
> index c0d52ddd32..513e4b5d52 100644
> --- a/drivers/net/intel/iavf/base/virtchnl.h
> +++ b/drivers/net/intel/iavf/base/virtchnl.h
> @@ -531,13 +531,36 @@ struct virtchnl_txq_info {
>   	u16 vsi_id;
>   	u16 queue_id;
>   	u16 ring_len;		/* number of descriptors, multiple of 8 */
> -	u16 headwb_enabled; /* deprecated with AVF 1.0 */
> +	union {
> +		u16 headwb_enabled; /* deprecated with AVF 1.0 */
> +		u16 flags;	/* see virtchnl_txq_info_flags */
> +	};
>   	u64 dma_ring_addr;
> -	u64 dma_headwb_addr; /* deprecated with AVF 1.0 */
> +	union {
> +		u64 dma_headwb_addr; /* deprecated with AVF 1.0 */
> +		u64 dma_txtime_addr; /* address of the txtime buffer */
> +	};
>   };
>   
>   VIRTCHNL_CHECK_STRUCT_LEN(24, virtchnl_txq_info);
>   
> +/* virtchnl_txq_info_flags - definition of bits in the flags field of the
> + *			     virtchnl_txq_info structure.
> + *
> + * @VIRTCHNL_TXQ_FLAG_TXTIME_ENABLED: request to enable TXTIME offload
> + *
> + * Other flag bits are currently reserved and they may be extended in the
> + * future.
> + */
> +enum virtchnl_txq_info_flags {
> +	VIRTCHNL_TXQ_FLAG_TXTIME_ENABLED = BIT(0),
> +};
> +
> +/* Additional timestamp descriptors are required when wrapping around the
> + * timestamp ring, to avoid a malicious driver detection (MDD) event.
> + */
> +#define VIRTCHNL_MAX_TXTIME_FETCH_TX_DESC 16
> +
>   /* RX descriptor IDs (range from 0 to 63) */
>   enum virtchnl_rx_desc_ids {
>   	VIRTCHNL_RXDID_0_16B_BASE		= 0,
> @@ -658,7 +681,8 @@ VIRTCHNL_CHECK_STRUCT_LEN(64, virtchnl_queue_pair_info);
>   struct virtchnl_vsi_queue_config_info {
>   	u16 vsi_id;
>   	u16 num_queue_pairs;
> -	u32 pad;
> +	u16 txtime_txqs; /* bitmap of TX queues with txtime enabled */
> +	u16 pad;
>   	struct virtchnl_queue_pair_info qpair[1];
>   };
>   
