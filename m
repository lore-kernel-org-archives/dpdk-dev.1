Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9594D606A320
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jR50/1kr
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1787B40243;
	Wed, 16 Dec 2026 12:01:54 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 5656940221
 for <dev@dpdk.org>; Wed, 16 Dec 2026 12:01:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797418913; x=1828954913;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0Z+Crp2OxTw2fzb+GkW+Ilhn2GNfQYBkAkdptKfP1sY=;
 b=jR50/1krEgazhCosOKVCdtVPnJXXxKFJ+z6K4tFGzNUbSB0kL/5x5pn+
 q2EaZae9Lrh3/3Tc8TD78kH21PC54fx9GN/V2Mr/sjv4dVhhWtGcO8Ro/
 3+9o5toNcBCcMnO38IrlO+nidQZwYt4FwdxO7ugMG70BDRmA8uJmDscRg
 7schdjMVhdokxSA3BYMtq+mm7iU6Pw6Kqpk1jNFIwOS6Xw+iAFfr1KPpx
 qLAyPCKyEf3jwc0ySfsqq+Cg+alB42COO1QvzIRmOyo9aNVitsX7Qw8ci
 Di+ZTCrzzcx1EfZ4qd6mn6yTHQmam6VcpDBjHKfAQXYkErvs8W0iRf7u7 A==;
X-CSE-ConnectionGUID: DqElYOtbQzqQxbYpokpbbQ==
X-CSE-MsgGUID: nNMvW2o4QZetazHy0k8BtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6573559"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6573559"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:01:50 -0800
X-CSE-ConnectionGUID: 3J3C9F5JTKqRAv9QGRVtGg==
X-CSE-MsgGUID: X0pVZvXiQWy41JF1EbGOjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17107629"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:01:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:01:49 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:01:49 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:01:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XOnqXL5cm57q9/XR55SwVV1+qJ515dedX6neQQvBSj4KMBTvmuTzjlbGHhoT6PVmJ1jRZ7GB6Xa7ylVcY75codUe5i9HvY0vGbVErhMKp2mVfHefmQjWhF0JICfMdrh94XuHW//nix9yHaCFldE/qI8zKny4oyrVGklp9K7jeZavQ9CMxMJ8gs+a1gdnQu0UkOAbdP4oGDzExnEXJIKgmp6bSbaJjcD9oiwslNPK0z7tnixEX1XBlCheWc3rbDYY1X/h6cTSl4fNrf5OxhKzYYYaw4x0mIZ5JzpE1o4LKaV/IK7fGI3oClPAtzo/HwFDiz9ZpRvyQyY3ccN/EgYG4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Z+Crp2OxTw2fzb+GkW+Ilhn2GNfQYBkAkdptKfP1sY=;
 b=rjJr1A9CpKs1G4Bipdk841Uz8nawyA2zF6UKC5oqebJFpbvQOzhgvKm3jBmdvKgLYNgazWgkxJVaLh3PaAv1FtyD2SNEHYW0ftW+HjTSN0QB/YrxuwIkJ0cUVv0h8Kdu2gU1RmDQBfs88WWypDewjuAnl85eHVUYkrkTWmW0xtfdbQCB2z9p6P5c7YBwYPTE3L3AU9uQZNATNsL5Faq0Kv54vEEfM5q1dEhkCdI3oCfCYsqWSgSawse5l0se05AP20iCi1nizmcUNWUFpLeoLNT14UfN8u9NNNlQQlLptwIQoO/OlzLl/wkvHsfglEdc4pDb64z7Kinx0SdoN6prUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24) by FT1PR11MB268872.namprd11.prod.outlook.com
 (2603:10b6:170:3c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 11:01:46 +0000
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2]) by BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 11:01:46 +0000
Message-ID: <f0a69f44-2e12-48f3-8cc8-ec14108f74f8@intel.com>
Date: Wed, 16 Dec 2026 11:01:43 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Kai Ji <kai.ji@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
 <20261215065845.7bc16254@phoenix.local>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <20261215065845.7bc16254@phoenix.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0150.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::7) To BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9SPR01MB0003:EE_|FT1PR11MB268872:EE_
X-MS-Office365-Filtering-Correlation-Id: a89dbb22-72de-42fb-2769-08df5b63f9e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|10067099003|261021121427099003|261021135927099003|261028144727099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|5023799004|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Pgfx7Uroo7jSxzwok3lZVc8fBmjtaEQSuiVO+LIUjFLH4xd/qDroKrtqUzQjZao4gXaLg/ExTn3v1EAQPwgbMRqQHV3APyfh+EflNrtfspCStWwx3F838bc6WEnIctVmbQi3Qdz7SQVfgTUMS9OHdt+Uaa3BL44tTeoY2x1YpcGlUBdm94Nu7jTB83to171LOFM3oVPvdM2rP0I1fF+linsB/75Zx1Wpnfyihj2Gwp7us4MXTenWYJ1BVWDZEEzsRxO/Qpl/eyp5IJrkFogNJPi0PL4HBzrcFuaINLEZuRX3ozqjGDagtnx/3wmjrgjo4ud6YkUzTBInUARbhuk7AP8Egs/7BoLRzY0bYsOGGFr+C2NIogZ48M26Y6krGqBMPAqqNsMpxxjPpeBj7o9J39U/RpNHmU7rZfThMWJ/HySqrlJazjWrIwJRNlujOf0hNljRhDmYE8OgE8VTz0KXIrfnT+2moYHN/qEWna8Autm4hrfD02mfwfwBpDrZfrpefUUkxx7/JVn+YDV+8J8Kc2oPJR00XAEUFLl8ePCPTBytAEIgZgBdGsf3KcdJsflQ7Ireqh+l9M0d1LxbqT8JNkZ5STTdR+T028zaRnS3nqZ5bmMSUi+V5pyHLlSGSEWyoAiSU2TJNmxjZNfC2811VVjucXPJamd9ZUaD1UGS/Zw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9SPR01MB0003.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021135927099003)(261028144727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(5023799004)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFBlSzM1a1p0UlhFeVh4N2VKT2hkT2dWQzF5ZDlDN1JHWm5VdW5FK3NlVHNE?=
 =?utf-8?B?Sks0Z1RlUWxBZW5TYWU5K1Q5U3F4clVlME9aL3duREFjZVFOSGtGTFBCRzdy?=
 =?utf-8?B?NjRldUE4eThmQUdQOFlGQWR2a01TbGxrR2h1Nk5hQ0RkcmkrL1RRVnY2OXE1?=
 =?utf-8?B?OFZlZWZVNEV3eEM1ekpqMlJYT1hWaHBpa1ZVZ0VTTkxCVEo2dktzTitXTlQ5?=
 =?utf-8?B?S3BYYm5ZamZaMmFRbTEwVHVZWHVxSGVKK1dXdWlNWGIrdTdIVENiYlNhOGhV?=
 =?utf-8?B?a21ROVVXSG01T3ZpODdOdWlmMFNybysrcEpORGtGKzZFd2oxaWlBdjVHVjhi?=
 =?utf-8?B?aE5Qd1dmaU9YRGRUSzF1MURHd2RSQWV0dkM4LzNvZG81Sjd2QURYWUtQd3hp?=
 =?utf-8?B?eWVPRC80UGZnZS9MQXlaZzhLSnVPdzB4MkpYUncra3IxQWZHeDVJZnd0VktH?=
 =?utf-8?B?eFNwYjkzYk5FSGRxMzNrYkt5cVQ2bFE5ZDU5MVBJQWRUWEQzUElSQ3N0bzl6?=
 =?utf-8?B?cWxNY2VrOWUxaElhcHhPYXBvQ1piemc4L0VpV3VXTmlXU0lSVXdqYmprb3hM?=
 =?utf-8?B?T3hQcHBFWncyNzVIckd2VGdSaVhzNTUzWW5SbUhjcDFnSHBuVDNHei9sbWFI?=
 =?utf-8?B?SG0vT0RvRm9EQlNNeG51NVBlbHhIOElma0ticDNyYzdZSThFbm5Yb3JybWNT?=
 =?utf-8?B?eUdZckhEU3FMMDN6THJTcUYzc1ZVYjdCL0lQeGJjWTIybWZxMysrRlNoWXhN?=
 =?utf-8?B?QUIzL0VzQWhIMWU2S0xXNU80blA2QU9LT3ZyeDk4cjNoaHNEeEI0Q0VESU83?=
 =?utf-8?B?dTM0NHBZZW5oVmNsSVdtcWwzVUtpbnlQVkZSYTdxTFJjRGh0L1hzdHY0enlD?=
 =?utf-8?B?cUdVM2NaOFZwOWRkNXB5WEVBa1huZTA2d3VyL0JKSU45TGdiYWFEa29rckhz?=
 =?utf-8?B?RWRaS0EyNkhpOEFveFd5YkRHT2JNMTFNWnM5bEJpNjIxZW1XbllyY0xKby9M?=
 =?utf-8?B?cmZjMjE2U1BWTFlld016bTdOMmdMMTFiS1R2RERWK1JqWmRaeUovek15cVBr?=
 =?utf-8?B?eDJkZU4xcisySUFjM1hFdDlaYXovSUZYQzNVTWRtNnJMcDJpWUo5c01tVEg5?=
 =?utf-8?B?Tkx5bmF1NFhGd1ZIeDdEYkhVMFVtZmZpeHB0R1QwemwzekorSkc5U3NBcEc0?=
 =?utf-8?B?ayszOXlLRUxCS3FrRTVjRmR5cHJUYm1qMmlmUmR1a0hxelJkTjVWWFRKcTJD?=
 =?utf-8?B?NVhBVUQ2N1Bpa0VTN2FGaEhYb25XalRHZ2Q1M01oT05CZDZ3ZzZkTEgxY3FO?=
 =?utf-8?B?NUVCQmpnd1RnZnAvOWgxNjR5WG5zUyt6TXZiY1NtWVJCcWMzU01sazZlRFdI?=
 =?utf-8?B?WVBWbk5WREdINE9EQkxYZkJwbzZpTjBLajhQNEdldXFqQkdidmlQakxxMFlI?=
 =?utf-8?B?OHdJR1VreDhLUnF3b3pVSStmN0hOcVlLQzVJbFlnaEJjQ1ROdmFtMFpMTFpF?=
 =?utf-8?B?TDFoWXdyMFZYYnVoTjRFaXpVc2pvbHB5UzZ3VThJVDBpTCtteSthcGpjWDVx?=
 =?utf-8?B?V2NxS3BCK3J2WTdaekh2eWh4aXE1cmpDUXFwU3R3bXpLRm8yQzdBR2ZZN04y?=
 =?utf-8?B?S2lnTnY3WnR5M3o1VHRqcDdIUjlSZ2licTI4K1dIN210b1BpVWpSMVFDU2dC?=
 =?utf-8?B?OG9DaVFPQ3NKb3pETWFKN2xjSzJJUzgzaFFiSG15bld0SlJkUjZsSkxpZnNv?=
 =?utf-8?B?dVVEZHBlWVFNdWVIYTJITkg2cDUraDNXR0kwdlVIV0tLVDArZndIKzVEbTNk?=
 =?utf-8?B?NFhTck55dzY3Q2JmMVpqWVF1NFN0ck56VXVvZmZqcHVtMHU2UjBhaENUWThm?=
 =?utf-8?B?UXNZNUl3ak4yNmxxVjBQQk9KdkR2YTJnSmdQS2hrRGVuRWFjaVlzWGdCUEpx?=
 =?utf-8?B?ZEY4TnJtMDZWK1VadkZYcEd3SUEwb3FUVEx3Uy9ESnJCSEgvOW40ZTJXd2pB?=
 =?utf-8?B?VmFSUXNHRy9ORTI0dThWdmZidU5UdFYxaFZxSnh0d0VBWitKeW05L1grUklw?=
 =?utf-8?B?VnJ6WEFOZWsyWjdMWXUrMWprUzJzSXlIc0RLb0FZOTZMWWFRWDNRdG9JcGVE?=
 =?utf-8?B?bzJnZUNjTUlmbUh6RTNJTHlzZW1NaUl0amRRdEFBUTBlVEFJMUJxU1F0UEdC?=
 =?utf-8?B?Y0QrOTBqMnZzb2VmdWxyc2VuMVZGV20yRUZlNWlzQnpoU0Nud0Q5QnI5eW9S?=
 =?utf-8?B?VmFibS92di85cHBmMmxGRlNraTNMYys1eGFRRmRJUUduZ04reU9HNCtkQjg5?=
 =?utf-8?B?RFc2MnIrRkNKeFVLZktxNkpQZmVtelNwSy9QTVFPNEhXaUNtSit2UT09?=
X-Exchange-RoutingPolicyChecked: XC6zi+V0q5peUX3G3zt9JSLApZT1s7+EN7zDWBLEi7jvrnMwJqtxavoKJ+vz/AP0YLiLV2CEf71F8e9Beump8o1G9qWN1atbDDK2T++po2lCvhizYtVxkv/FK6KHAJCCH2aZmIu5l+jJE5y8/rKssj7fzwB/SUYtB8pYsUQxpE2OeEnJo9US8Wv0lPKaz2Dh5vCGfxfktxuhbksWNviyDj1rHxsWBAAyQ91GebDXXW+pdjLZk6ZcPFqiM/QrVqHD1s6hhg6hh6kBD/A3xBIHWacg82dv5RbtCdpfKN6nBD7uHu2L+t6X0kwifnDBrgHhH/7UNdBhnAfCCLrEdddm1A==
X-MS-Exchange-CrossTenant-Network-Message-Id: a89dbb22-72de-42fb-2769-08df5b63f9e8
X-MS-Exchange-CrossTenant-AuthSource: BN9SPR01MB0003.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:01:46.4714 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hc+P0g6Eu7mJcO4JBLuQMVtujQfjCmuTdl3HpzDXRUpbHhpdwGCg8Vc/RFrw7mL7TLBhONl6D5Wp7jOjGk8Pog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB268872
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 15-Dec-26 2:58 PM, Stephen Hemminger wrote:
> On Tue,  8 Dec 2026 12:29:23 +0000
> Radu Nicolau <radu.nicolau@intel.com> wrote:
>
>> Merge if statement into the switch statement below,
>> gaining ~10 cycles per packet.
>>
>> Using __rte_always_inline gained ~5 cycles on each case.
>>
>> Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
>> ---
> You could use flag to see if/why compiler doesn't inline.
> Other parts are good. AI analysis below

I broke down the patch as run some analysis on the inline changes. We 
have the reason gcc doesn't inline, and measurements for 
both set_mb_job_params and post_process_mb_job.

gcc (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0
Copyright (C) 2023 Free Software Foundation, Inc.
This is free software; see the source for copying conditions. There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.



../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   will not 
early inline: aesni_mb_dequeue_burst/7321->set_mb_job_params/7304, 
growth 901 exceeds --param early-inlining-insns
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   not 
inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304, 
--param max-inline-insns-single limit reached
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:1959:27: missed:   not 
inlinable: set_mb_job_params/7304 -> 
aesni_mb_digest_appended_in_src/7303, --param max-inline-insns-auto 
limit reached
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   not 
inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304, 
--param large-function-growth limit reached
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   not 
inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304, 
--param large-function-growth limit reached


../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2900:10: missed:   will not 
early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310, 
call is cold and code would grow at least by 195
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2882:9: missed:   will not 
early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310, 
call is cold and code would grow at least by 195
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2793:10: missed:   will not 
early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310, 
call is cold and code would grow at least by 195
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2900:10: missed:   not 
inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310, 
--param max-inline-insns-single limit reached
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2882:9: missed:   not 
inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310, 
--param max-inline-insns-single limit reached
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2793:10: missed:   not 
inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310, 
--param max-inline-insns-single limit reached
../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2435:5: missed:   not 
inlinable: post_process_mb_job/7310 -> 
aesni_mb_digest_appended_in_src/7303, --param max-inline-insns-auto 
limit reached



./build/app/dpdk-test-crypto-perf --no-pci -l 15-20  --vdev 
crypto_aesni_mb -- \
--devtype crypto_aesni_mb --ptest throughput --optype cipher-only \
--cipher-algo aes-cbc --cipher-op decrypt --cipher-key-sz 16 
--cipher-iv-sz 16 \
--buffer-sz 64 --burst-sz 32 --total-ops 500000000


Reference:
     lcore id    Buf Size  Burst Size    Enqueued    Dequeued Failed 
Enq  Failed Deq        MOps        Gbps  Cycles/Buf

           18          64          32   500000000   500000000      0    
        0   12.308145    6.301770      194.99
           17          64          32   500000000   500000000      0    
        0   12.280365    6.287547      195.43
           16          64          32   500000000   500000000      0    
        0   12.281104    6.287925      195.42
           20          64          32   500000000   500000000      0    
        0   12.257753    6.275970      195.79
           19          64          32   500000000   500000000      0    
        0   12.257530    6.275855      195.80
Average Cycles/Buf 195.486


__rte_always_inline set_mb_job_params
     lcore id    Buf Size  Burst Size    Enqueued    Dequeued Failed 
Enq  Failed Deq        MOps        Gbps  Cycles/Buf

           17          64          32   500000000   500000000      0    
        0   12.873163    6.591059      186.43
           18          64          32   500000000   500000000      0    
        0   12.844483    6.576375      186.85
           19          64          32   500000000   500000000      0    
        0   12.801747    6.554495      187.47
           20          64          32   500000000   500000000      0    
        0   12.696605    6.500662      189.03
           16          64          32   500000000   500000000      0    
        0   12.690235    6.497400      189.12
Average Cycles/Buf 187.78 - 7.706 cycles or 3.94% improvement


__rte_always_inline set_mb_job_params and post_process_mb_job
     lcore id    Buf Size  Burst Size    Enqueued    Dequeued Failed 
Enq  Failed Deq        MOps        Gbps  Cycles/Buf

           18          64          32   500000000   500000000      0    
        0   13.265975    6.792179      180.91
           17          64          32   500000000   500000000      0    
        0   13.246810    6.782367      181.18
           16          64          32   500000000   500000000      0    
        0   13.224757    6.771075      181.48
           20          64          32   500000000   500000000      0    
        0   13.182590    6.749486      182.06
           19          64          32   500000000   500000000      0    
        0   13.151197    6.733413      182.49
Average Cycles/Buf 181.624 - additional 6.156 cycles or 3.28% improvement

Total vs Reference: ~14 cycles or 7% improvement

