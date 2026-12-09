Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FABA606A338
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 09:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gZJi6D5D
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B82EE4026D;
	Wed,  9 Dec 2026 10:58:06 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by mails.dpdk.org (Postfix) with ESMTPS id 9C12E4013F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 10:58:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796810286; x=1828346286;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=9xEjUgykKneVHJfzZD841XE2Xxc+gk4xm3+HuLPkgXg=;
 b=gZJi6D5DWB5N9Xt8SExK4h9aMwHXlI0zTW0R1CnqD3cwhFPNmz5//Pt1
 QkTLi7VEG0hTJvIs3pMfprhHdKVxcsHOLyWp+ni+7EZIO2A8JO3FMe5gl
 CmX8dhwoB5A7UFEAV4f56FWEzzF1nvMkhtuq2/LDcisz3K5dM3nUt4Lgq
 6RsL4A7wh19uskH7xX7VQRuI5VhNIcdSTX42Rk8PaK3zQhgGIxKobKa0n
 H7l90Qulut6smTSt5boFO07M6yO+uJhwNAoJsGQKGUJAvtHRyURcq7kSB
 NSyQWUn5O6MFnzC1YKxO3hXLbxLm3NYoOvpul/XJWRuEKunjWgmjL4ADR A==;
X-CSE-ConnectionGUID: VtvsfJF/Tk6e2872JB3AnQ==
X-CSE-MsgGUID: JPqO3M8bTLWXega+zaVzuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5697746"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5697746"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:58:03 -0800
X-CSE-ConnectionGUID: D47U2g6NRliKJbZUM18yiQ==
X-CSE-MsgGUID: weMifMfTT0KX+G8lwWJ4cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15829010"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:58:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:58:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 01:58:02 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.28) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:58:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bTN45PuCSnUrIp4rc5woJGparEZIzi68s2hYNV/aSi+Bhfg/TCQDJJ7dtUHLFebre/23zvEtV3Bfz81NcCVz/Hmq/D01e6F55NCd2b8AuRiVHwoUoUgA29oUSXBPC6bXmr568yfnnlgpoggIJfPI6J0yVFDcWkZes+cpRd2hqdo2AbojVaCZ0BO2uDhxnlJGDSpsQ/ipAJMezvHra+hJhM6yU+xbh4WVvU4ulCJlCHpGNXghPubNUgpO4OY8EYv0EzKGxjiuCrSRvI7xvPOsZM1HcwRIC1Li7D29aOBbHcWyluvb1Yi+vJNsM1TynyskwV+P5nMfw7m03OHX0F55MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9xEjUgykKneVHJfzZD841XE2Xxc+gk4xm3+HuLPkgXg=;
 b=YY6xOA/9NlDfx/twIck1qKfzw9JjSmEOw63Ebad2cORNrdoGbSjOjxP4+YuxJ19oDl6EFqm1wI6z3SmhQmGCky2SBRKVeD1wznVF/QV5fQjZ6CF36nk6IJw8QkO9DUrkCogCZSK0ye4E3wIe8k+0p3AnXOZCByQPOijekTlgrXresdZBC+DBJ1f6uVnwyXd4xnJcGAWYANwn/c9YD9JCpv3VEUmD/Fm9SYfyD+mfaZ6sbmOVGo4i0gWXn0g5nirLi8YzihJr/r8de8Kv2HYyJXF7d4QAfFA8BED+kMbWtoHTZbXeMeF53GWtofo3vK9xiZjai5lRF/ozMG3WF9vjOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5661.namprd11.prod.outlook.com (2603:10b6:a03:3b9::5)
 by DM4PR11MB5993.namprd11.prod.outlook.com (2603:10b6:8:5c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:57:54 +0000
Received: from SJ0PR11MB5661.namprd11.prod.outlook.com
 ([fe80::1aec:2e09:893c:ebc8]) by SJ0PR11MB5661.namprd11.prod.outlook.com
 ([fe80::1aec:2e09:893c:ebc8%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:57:54 +0000
Message-ID: <91f9d540-9071-4ef4-86c9-71686e28cf7b@intel.com>
Date: Wed, 9 Dec 2026 09:57:50 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Kai Ji <kai.ji@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
 <20261208083143.33c66427@phoenix.local>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <20261208083143.33c66427@phoenix.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2P251CA0016.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:10:230::18) To SJ0PR11MB5661.namprd11.prod.outlook.com
 (2603:10b6:a03:3b9::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5661:EE_|DM4PR11MB5993:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c0b65ca-8f3e-4ec3-dbd8-08df55dae500
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021135927099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: OAtHwp/RjBmoKmptt+U6hTlKry60yQOYoOzjG9cqp1rjp0j6ypflsBOZSE4oOObLb72xjOWv9TcxaTLQHnomkKxb58I/OemJ/cTLi4QBx+Y3J3V2vJGRmK0ZmZmdYRhv/zxIKe1i5YXRiybdFffGwAwyEbi3QV8cPTLiGjEAxuBPjIbqxqjevrkaEz3NwKrZQD82lrKVQxNRBBllHeyiE2A6L3Tm65ivNrGJiVNUk0JE56bhQcOPjWAUEuO0HKh+FD8VcGTQrdVSLQ1BTbG3yjUv47W4586r0sPlTvfcJEUuAj1uWu/ZXsaPRcFZRz7TQyFgLoGD2vWWpt12+QHRYQbi1YLin50hT1rvL/1jzuIdZD4zNGkr4J0al8wbUnA9HnMdZqEXR5lAOJgZAziDIaGLOA1wOyx4g4yr4Q3ZmdiLOziOAUCCo1qcX0XZIt9dSBndpn54TTNOeVo3vdjljTDNIdAi6n9eG9ZQ7W9mFMNcJQatY7XUubbLv9+zumgYgSbXuvubq/QByf12JmRRnYrXikZDmjAwqqF8WBFVVr2HYczaWNGHvqiCUQ2awAYdTnZ+riPLuRBdzRQpU/x+NLdUvR0eZZhLa0RV57ha/v3q8PS5hYkOTIUvofIraoF5hZNYv+GnvrYq8QNPBb6loLuZrzdZpEMKJ8AIvLdz4dQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5661.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021135927099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cUk4ODFZWm5UK3ZCQWtHQVpJM1R3VTJIQm4zbnEzOGNacHBELy8vTnMrNUhS?=
 =?utf-8?B?U21ndFUwZGFoQ2VCWnNBUXNIWldIa3lKYThJbk92eldFRFlHVk55c09ySnU4?=
 =?utf-8?B?aUx6WG9MZWhyMDVCZi9La0ZJcFc2RHljcUxydWpqYXRtc3krQjlYZDFEZXFM?=
 =?utf-8?B?UEppRmlXMnI1UWVYa3ZxUm14V25PcUhZRW8rM3FQeXVRV20rdmFSVWN6eUg1?=
 =?utf-8?B?T3JNQWYxMnQxS2J2U2lCckFmRGxoeHBWcG1sR0xVSXdhamY4d0FpenZFN1RP?=
 =?utf-8?B?ZkU4NGNTZmFJdUpWV251SXBmUXQwNGtyaWQzTklRYXNYQWZHNERmRE1DV1Fn?=
 =?utf-8?B?aWJSZTRkaXF6RVlVNjBlc2c2UG5rcTlPcVlXZHp2cHpmQUczWmx0TVV1cFls?=
 =?utf-8?B?ZGhydWRFVm0vRjVCS3pwT2JpcDhGNzE5N1NjQWRxY0xWdjZtd2hxSlhnTmhW?=
 =?utf-8?B?c1ZreTdJSWRURFAvWDZVczBJTzN5aWY5dzFzVkNiMFVmNnB6SGxweVkzQ1Bs?=
 =?utf-8?B?ZWpSWlY4MXBDRWRyc1haRHhwOFFNRHF2K1N3aFp5cnZMZDNacERMWUhpM2g5?=
 =?utf-8?B?TlBsYzFUV2REcmsyN2RSallwem13NFZERWJwWFVQSXYwL0pRWE1VMmlNUXoy?=
 =?utf-8?B?Z0Q4bTRqaElWemtPeTcyMzgwV2tocG9RS204VmlVamtVNmROZGRrKzB2TlU3?=
 =?utf-8?B?VkpHcmVxeVhPNlBDRk51VXJ1Ly9DSnh5U29ScGUvV0gyNWZHS2cxb2l5MkVw?=
 =?utf-8?B?bWtnYmp1MlRqRGpmQWlWSngrNU1NRkZObjlBcWhubW9sZjBpYVg0ZzJZVk5n?=
 =?utf-8?B?eXpKaXJYSnlqdUI0akxkL0ZsQ05DaUx4cWxRK24rTXpOeG0wbWkwQklCWkVy?=
 =?utf-8?B?RGh1U3BLK3FWN25ZOWRVbFRZblM0cGFRd0U0Wno5M2VXUU13QnhObmdSNzcz?=
 =?utf-8?B?bW9GVCtRd0Q3VGZhWERteDlsQUJmdzlnN3Y2TS9sK3NDcjF0SWZDc25mcHlF?=
 =?utf-8?B?WGQ2cFQ2ZmNzd0s5TVJ0U1BvZkxKL2N6alR2YXZpT3ltRjAxeHRraFNpVWpZ?=
 =?utf-8?B?enBlUGhRTFlOWTZrUXRxU2hLTDlBcEFxWStZaHg2RVFab0pQTTlLVjJiOVBZ?=
 =?utf-8?B?RWtBTGxndldPRk9MeE83S0hLc1ArZmhGZ3FYSHJHcjNoOVRRUXFyL0FCdUxt?=
 =?utf-8?B?NzU2NXMyWS9FL04rNmVvMkd0b0loS2dyNE1iQnE5b21vZkdISnNkNTMvSnFl?=
 =?utf-8?B?WHFqR2xRQlBURW1XVzNCd0tjUW1rdDFmQjVwQWhXT0FqS2hQTGJlUlp0eEJR?=
 =?utf-8?B?cEIwdzh2QmhkeHQyalJoVGgyUUluZVJLcU55SG9hNkVzempBdXg1WWt5MGxW?=
 =?utf-8?B?L0tKYXVabkljM28vUE9mNndjakRoQ2lRRjRjQUJvZUJYNHZ1LzY4QmhqS0FL?=
 =?utf-8?B?VmRWa1JQb2d2YzdYVFdzRnRJWDFBdU94TU5tMy9qT1YycStkek94YXB5Nkw2?=
 =?utf-8?B?c1hHNk9GTW5IaVc3QnBZb2dadm9wQ1E2NklZVUhvbUJZbGJWY0F4N3E0R1pB?=
 =?utf-8?B?QjZ5ejZvQmU1Wk1UT3Q3RnEva0RYRDhEZWdkZnNxV25PN2ptYmo4cVg5dC9Q?=
 =?utf-8?B?WGdEeWpNb2JWK1lkdXV5QmgyM1NEazFqZHZkcElOWVFUMkhFb2pvODcvZ0Nm?=
 =?utf-8?B?UDRRb3hLalBQamVJYWpselJjS01RUW5iV2Z1YlVMeFFjREgzMmoxR1RlYndq?=
 =?utf-8?B?dkFWV2h0bGc1aXk0NFNYa01GaTBYNjRVV0dpSXZ6YWFaMytoZ2FFL1lGdDJo?=
 =?utf-8?B?M1lVUnpYUVFaWkJFWFNYMUxsRTV6ZC92c0xFNWE2T2FzNms0amVmOGw5dWRu?=
 =?utf-8?B?NWQzVXUyNjNpN1o4U0xjdTh6T2J5M2R2b3ZvUjlUcm1Ddk1ZYVhLYnhoKzI4?=
 =?utf-8?B?YTBmNmpPRFVpN2FrVUp3Q2xDKytxR0JQbURRUE9HTWFzNnhoMjFXbWVUZERP?=
 =?utf-8?B?ZmV3dDNHMnZuWkZBbWcvejJPUjNjSHh2SkczT3g4eFp1RHVlU2hWbC9MVHh3?=
 =?utf-8?B?U0xsczg5MGxKZXZhbDlqR0pySGhjY0kveDhSdmwxb0tkaUliUUp0UlB0Y1BV?=
 =?utf-8?B?UmxmZEVlNms4bXAwaTV3QTFDMURrQ056OUx0OVNPRnJpdWx5d01veDFIQWFy?=
 =?utf-8?B?TFhjTVVjQ2oyRUxPRlQxSHYwK1BVQWpvNkQ2TStsT3FWTU0zbmhqWlJyd040?=
 =?utf-8?B?SlAxZW1sV1BIdmRKWTVOSy9meTBTQWJ0c3FUUktvNmw2QVYvSWpYaVhOME5U?=
 =?utf-8?B?UzJ3a3BtMHFEdzJuWXQydGM4V2JPa1lFS1pRWVoyVStaQVcrK0J2dz09?=
X-Exchange-RoutingPolicyChecked: XSCxdROx6aULHvPtwPS9j40PA2ARHxSwJr1fKn2waiCnFCsnRBzO1XAsoiC9UgyRE5Dhn74iORK9HcuIsKSTHIo1AjE2YKZBWZnJfwEnydZC0LXUVl4IEwIZcGteCaTHicYIZ2LKqdlrJ/PpGN1tcnkMZbtskUpS6dRtBibSOAkkFNVJxS89QxgISDKruhxwLH1PPjl083I3y2uRzHYimD8g2t6i8o8r9qakhzu7eu+3lvGKvADgR6VfXbC4x/WbGaJxR/MU+2jZZUf6KYy8Sc0HIabigDENatVNoEgWSDORXe7jseJ+HbC/aDFfeXB9vu03S0hP0uAoWb7TsEuHiA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c0b65ca-8f3e-4ec3-dbd8-08df55dae500
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5661.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:57:54.7337 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GyLGwnv0pHehO3PQru+8WOWDP6wiVynSN0i/MSiRFo1oylf9BR2tG8OOJJVnGUlDwdlpkMdSSpw3/oekBKuAgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5993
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 08-Dec-26 4:31 PM, Stephen Hemminger wrote:
> On Tue,  8 Dec 2026 12:29:23 +0000
> Radu Nicolau <radu.nicolau@intel.com> wrote:
>
>> Merge if statement into the switch statement below,
>> gaining ~10 cycles per packet.
>>
>> Using __rte_always_inline gained ~5 cycles on each case.
>>
>> Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
> The DPDK has bad habit of using always inline.
> This can make performance worse, not better.
>
> Maybe marking actual data path with __rte_hot would get
> same impact

I tried removing __rte_always_inline and adding __rte_hot, I'm losing 
~10 cycles.

