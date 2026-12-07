Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD16606A326
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 09:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I8BX01PE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D490C402DA;
	Mon,  7 Dec 2026 10:08:37 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 9ADC5402D6;
 Mon,  7 Dec 2026 10:08:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796634517; x=1828170517;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=V1AtnrfxNZgJDcdwKVMYcZ3tHTYQnHRqTfs09hdPtAo=;
 b=I8BX01PEmcurdeWp/ropO4p+j8ifkNRbHpxPYvTdCs43/jmGkbsLGlpz
 iA37YuHWmq/bqbNtfCwXVJl9B3kHjKsNPLZEST2C1nNhIXt0SIz3Tzx00
 aJIdlAFDliqssN2t4e/UGABRLF8ta6/zp2NNOPDC8iCXyN1fb0g4ZGDsx
 /7WYo7knq92iV3vfWTGi1FFKCdIhpqXLzhoLFnW+C4V+8ls6741Ep+3nI
 frgrJZIVobT+SuTBkDKkS+jpoarSpXW/Y8hGqSss9+0efj4syjzULFob7
 SU+n+8Y78SEDO+yrxUSBuKErp9Z8lfieKPuAlnxagcWKrqKdDu9HNS4ny Q==;
X-CSE-ConnectionGUID: VjvLRi8DR5ei7blGvB62og==
X-CSE-MsgGUID: 2q4idoJ8QwSj3MX9L1jr/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5547804"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5547804"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:08:22 -0800
X-CSE-ConnectionGUID: v/HNJ5kWRQy1+cwwAOt9zw==
X-CSE-MsgGUID: AlUSD80pRsmeSWENmX1cLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14799684"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:08:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:08:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 01:08:19 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.30) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:08:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MlyJWhiRWB6WcYc6QM6V6sls+MLnS4MKMr4rJDffkjH3ncOg3MyiKTHryrj/JnweL7z4C7Jxs5FRMbVD8nDPYS2zd/HPuvOtnumyqRQRodTkANuhPPOWreqD/oNWwNKRiqXvOynLu0Fj2ooLuY1MviIOQhKrGDQF9QY+SwSaytbDJ6VCHRKiFyiGLLjEFtoC3SMVpFkRIvZHzNSAkTJZiTw5XWiU2/MTysdkYjhsogWFJSmZNeGPUOhPoCltCtDBMr7b/ThmwQogUcm1mPrU4ngR4bUJpl6f+AbGJInwhhJCCibn80n7EHPf1iuir/ZrRwoWeKlhO32vJKMypm0dqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V1AtnrfxNZgJDcdwKVMYcZ3tHTYQnHRqTfs09hdPtAo=;
 b=yJUF9DSnNLpAcsO/UK89fXlMypX/4ukj2V0zlHi3H2r8AG7ncfmXtNIY8FGfqM0XY0ujesqlVU8Ikgkd69fcjsIceFZdb67M35TzuUb5ycNFWOoI64xb2QzA/GEj2eL0PA5UG0euLGvALoKt1TAvgkN60VP6u5o6KA2Iupg+Tl+dWZLDJ2AGKuJ9QSm5cDlKZh6EAXMMmr8MhGtq+m3Xhy99+NdW661lBa4WdzyUB3QRo/duBnXvCjuuawKse/mDX9y23df6OG8kusG2wsEoZ4bpW7rmHJuAyNxHFcC5tpDpleQEiE0637tN8N7diK7Zkfbr+SRea3IoyJVsJW0wwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11)
 by DS0PR11MB7460.namprd11.prod.outlook.com (2603:10b6:8:142::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:08:11 +0000
Received: from PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954]) by PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 09:08:10 +0000
Message-ID: <241bf131-8f5d-4916-a784-bb9433827582@intel.com>
Date: Mon, 7 Dec 2026 14:38:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] net/e1000: limit 2.5G inter-packet gap workaround
 to I225
To: Bruce Richardson <bruce.richardson@intel.com>
CC: <dev@dpdk.org>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
References: <20261113084726.4059806-1-rajesh3.kumar@intel.com>
 <20261113084726.4059806-2-rajesh3.kumar@intel.com>
 <aw1aSj50R5IA_jtn@bricha3-mobl1.ger.corp.intel.com>
Content-Language: en-US
From: "Kumar, Rajesh" <rajesh3.kumar@intel.com>
In-Reply-To: <aw1aSj50R5IA_jtn@bricha3-mobl1.ger.corp.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0267.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::16) To PH0PR11MB7563.namprd11.prod.outlook.com
 (2603:10b6:510:286::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7563:EE_|DS0PR11MB7460:EE_
X-MS-Office365-Filtering-Correlation-Id: d18032cc-85d4-416d-9d1a-08df54419d8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: FOeSb+QRQ5aVeBnxZ9XPXvjcRN+H57j7IBvw7uDlTCdFIox9IWszf/xeVL71rHJ8VewM1UE8C3nb1pee1rVUGyjsfu1qSNVdnN9sV3dv6V5/811H7CuIHvvIsWimV2kHgNfxEXPIc8AxEMmcTBeO/PpBWVxGWHjktbr5U3sVJZqUN5CJ9JvmbRUIKtYQff8FKqs1Cm/s9V54cpiiB83ZDiuR77PxGn50A00R6/s5gMAjuC0GNjMgOKds4eJ/Z0YQnjf5OhYJikhk34mi25jiszv7F6hDn3+ZdPoSLPral6e2U5HC6RIaUHgw7p3WBj12FA4A4qxsHC7v1bAEW7yrsWCFBuBOjUVIPATPGFBFxt2dm+Id5Az/UtTSw/3C678VognNOM57AaaGzqhHOKh4UWYD3soxLi68BXjEoqrA85dnnaQbu34H3PFJr71eyEhlTsizSyPDJUf3AtcBQTuvorkUVzVHrc/12zRRwaatQvbfNF8WNU+0cZMYjYGjcky7CAyJR4S4YynUb1GHG1Y0i9ki3tIAawZovfMXHrnAsKxIAdim670AUmXM3goDWBLkcUT3znAkfCWnxugkWMNgGs8wuHouX58g77SqwgipYh6pbaLU7b/qdDsNGneoU1IZ29gtFA1HdEjSFfbG5jlOCUs50RPJyI7E97RWs+0UF0Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7563.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dW5GL0hZWUtEMEhiU2RydWJLRlE2V01VVS9XTlQvTjdFUzlraGZIQmVMK29T?=
 =?utf-8?B?UWlDWTVEZTg3dmEydmNjVERhVmFnSU1JeFk5Mk0vT3ozbEdyTEZrZnZEV1I5?=
 =?utf-8?B?c2cvOU1rLzc4YWwwUXorQkZrbVdUNldXTWdsUWl0QXdrT2VyZ1h3Q2dEVXg2?=
 =?utf-8?B?YmE4dGNGL0F0MStXZ0FBZ1ppZ04zdnRHNm9MV1VKTjJuYkxrN3BlU3kyS01j?=
 =?utf-8?B?S29OVzdQUmp2dmNSSVJ3YXdnNHMrQ0lvRit2RldzeEJocXEydUttRDlHUVRu?=
 =?utf-8?B?MUFEMUFJTWpUc1ZXaVI4TWJHdU9Sb1RwOW55TzZNam9MRE5idjZULy9CNkNE?=
 =?utf-8?B?akdTeWtMKzl4dlFZKzMrVUd2ZHdKSE5kSlZzMUkzc1hBcmJCbjRGem04UHll?=
 =?utf-8?B?RUhvZmMydlErSzJoOHlkVWZSY0E1L0w2MTZtenc2dWpQMWJyNlhQY3B2aTE5?=
 =?utf-8?B?TEVPdVVITyt6UUpCeUNyczRjOUxaQzYvUW94TjdGbmhSMCtiMHZhWDgzNCtt?=
 =?utf-8?B?YUtGRWlGTThpa3RhQTFud090TytXNmZLeXQyWGNzMGpycE1xZmN1L2tDbXRV?=
 =?utf-8?B?UUlzckNNSktVeFdXcU9GTDVZdC9CUHdVQytnd2Qxa3NpNy9TUCtGYzlUN0xk?=
 =?utf-8?B?eVo1cmZUeXRyWDlpKzN0MjArSm53NTFpcVpPd1dQdnEvZzVvL3UxNnJxNzBM?=
 =?utf-8?B?REpKSzlGSUN1MEl3NW9Wbi91SGNVVXQwNzBxUVZ0d2RKY0NQN1EvWnBvbHlK?=
 =?utf-8?B?QS91L1dYR2EwSExsQ2U1YUR1V1ZBWW8xS1Z0aXNUQ09zcis3YjY0NzI2aWRC?=
 =?utf-8?B?bEM3VTdGRjA2THZScGZyODZHbGdhTVNlQ3dsdU52Z2pUTk5HVUdCME1rSHk1?=
 =?utf-8?B?SlVYSENXY2R1Z0ZhQjBXdUMvTXdZTGcrZlA4L0JCM0JOSGZUNmhDcWpqb29w?=
 =?utf-8?B?NjdsREN1VW0yYUx4WFdNVmQrUEU2Ry9rSU00U3ZZdlUzbXlFaGhHeUJmaElJ?=
 =?utf-8?B?NklpbFl3QTVNdE5JUTM4eUZsWlpQekZCbnpNOTI4bE9YNUxWdFVIcm9xNCtz?=
 =?utf-8?B?U2ZQLzJGOFhURnlHY2RrSHlFMm1lei9vRWsrOXJoNS9uZ1MwUzEwaktyZ3hU?=
 =?utf-8?B?b2FWYmJKZUQrR0wvVWx5NzIvUUpTZERoSGhWQU84Uzd4aXBpRFl6OElzSGxG?=
 =?utf-8?B?V21zQjBOUE1oWUdOZ3ZkZWVyYlZBVFFLcnZmZXNrRElPOEhRZUsraTdkdGkr?=
 =?utf-8?B?aEprYUZSUkEwREVPTXF6VWsyYlBoTDgreHRaMFY0UUVCejVKUzgvMkt4RzV5?=
 =?utf-8?B?VnF4eXdOVTVPWFZmV0tlcXJZWTZNYlVZTFVwZ0hvMHoweXdpTTBsTDllZ241?=
 =?utf-8?B?ZnJSVHI5c012V3ViUzV5cnM3SDJkb1Q2dEdPRkNMY3hLTEMxbm1aeE4zV3Vt?=
 =?utf-8?B?dXBsL0pWUU1WU2dvMnMzVUNMZ2d5R3dnUE1HQWxxUXVWa1g2WGdxaUN5VHY3?=
 =?utf-8?B?UzM3N05nQjFrR0FNMFdab1BwR3pZMk5ybEhYZitUNmg5WEFJbnhMaVFONDY0?=
 =?utf-8?B?OGVtb1hVN0xSdUdKZFF3VWhZdTdCU2NCVlJCK28yck9jUmdxeEZUcXpGMTN3?=
 =?utf-8?B?TFJRdzFFeGxKTEg4MjNMZU01Z1lZek5mSFRMSFdTVUZSSkRrZC9XUlRyNCtn?=
 =?utf-8?B?QjZFakYyd0RLdmo2blFmcFI1LytEUlBsSTJXcUVJbXMyRi9IQ2IzeDFOb3dl?=
 =?utf-8?B?SndBV0kyVi96Q09OeWtBWkZId2JZQXVDSE54OXZzalFZa0pYZ3ZsOFBjem9C?=
 =?utf-8?B?ZFV6RlI0b3dncitqd3k1eE1nQkVjdWhDR3Y3d2VtbUJncXE2dHRGKzU2ZjJI?=
 =?utf-8?B?UEVqZ3ZBNFo0MHRiTjljWk9OK20yUEg2YUlTNkJ4ZDBuWW80Qy9WVHpHc1F6?=
 =?utf-8?B?YW1KWjdKT3l3aVFTUVY4YkRyTStpbEFGY1d3WDljVkVydmdkWWgzSC9vZHVF?=
 =?utf-8?B?bWtHaG94WE9rUWt4cjZhZnZ6aUNhRTI5WU1UaDVNaDJjZXNGSkp0b09PNktO?=
 =?utf-8?B?Skoyd0E0QWpwN3Y2cGpoZHJRY1UzSzk4UjduZ3A3YmJyU0Z4KzRyaWZkU2hi?=
 =?utf-8?B?MWF6RGpzTC90NFdVdEpRdTh1RW9CYnNlZGwwMElyWEEybkJUbjd3dGR0N2pE?=
 =?utf-8?B?aGgyT0lFZlNkMTVLOVhGckJOUzdSeG9Pc25HRFpNSWRHcTg1T3V6R3RiaHNH?=
 =?utf-8?B?VTgvcWFZN2xvckg4bzduYVRYTG96dHQ1VElTZjZtaUpDeTcxWHRWY1RqbWEy?=
 =?utf-8?B?UTN2SnBPc2Q5YW1BMlBOeW84TUxZVEc0K1ZvVFArbmwydDQvME10UT09?=
X-Exchange-RoutingPolicyChecked: frHL39Clixlue7HyE0sjVbzIQNwBLPIaUp1ooKiUadx3AR8ZvRr3ZfsIkKXdWraVTgRB0eC8qDa/03hRg03/87ffXFvk1ygrBDI1VnH8CPkdxkcYUUbt+Y9ksrH7mHAjg0cw/QIxi4rZ6Mth8HFX3v9pXaBn4XWC09fMKjMQKavRHrCP12XLe/eVx4NW+L4WEm5r12yXeLHPgfHUUUHGeizCfjaTTJRJZGYYK9jAB5sJvXVsjQTm7jXdXYZ7FJhjKpZ0sqtZ+EUM8MGn7mQzetsuEvCClyXo28iEXh8RXI5ywEEk25SsEJP5R/CBYuSkMqBriS1QEGSK2s4+01bfIg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d18032cc-85d4-416d-9d1a-08df54419d8c
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7563.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:08:10.6947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g26Ifcjst0zlH9fJ3IQiHSFlEnjw2OZZofHnrMz4kRCReNR7r6rswzPDZVsv+65m0iR0FYjIwwkGO1M+2HpUSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7460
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-11-2026 04:43 pm, Bruce Richardson wrote:
> On Fri, Nov 13, 2026 at 02:17:26PM +0530, Rajesh Kumar wrote:
>> eth_igc_link_update() unconditionally programs TIPG.IPGT to 0x0b
>> (15-byte inter-packet gap) whenever the link comes up at 2.5 Gb/s.
>>
>> This is a workaround for an I225 erratum: when two I225 controllers are
>> connected back-to-back at 2.5 Gb/s, the receiving MAC can drop packets
>> that arrive with an inter-packet gap smaller than 8 bytes. Widening the
>> transmit IPG from the 12-byte default to 15 bytes keeps the link partner
>> above that threshold. The wider gap costs roughly 0.2% of transmit rate
>> with small frames.
>>
>> The erratum is specific to early I225 steppings. Applying the workaround
>> to every 2.5G-capable device also penalises I226 and later I225
>> steppings, which do not need it, for no benefit.
>>
>> Gate the workaround on the I225 device IDs and on revision_id below the
>> first fixed stepping, and restore the default gap at other speeds.
>>
>> Fixes: 4f09bc55ac3d ("net/igc: implement device base operations")
>> Cc: stable@dpdk.org
>>
>> Signed-off-by: Rajesh Kumar <rajesh3.kumar@intel.com>
>> ---
>>   drivers/net/intel/e1000/igc_ethdev.c | 39 +++++++++++++++++++++++++---
>>   1 file changed, 36 insertions(+), 3 deletions(-)
>>
> Code looks generally ok to me, but AI review highlights that revision_id
> does not seem to be set for i225 devices so we can't check on it. I
> verified using a grep of the e1000 code directory, and revision_id is
> indeed only set in e1000_init_mac_params_ich8lan()  function, which is not
> part of i225 initialization.

Thanks for catching this Bruce!

Added a code to populate revision_id in initialization sequence of I225

>
> /Bruce
