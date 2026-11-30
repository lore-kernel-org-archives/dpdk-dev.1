Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE0C606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jmKK0iX4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 993C340288;
	Mon, 30 Nov 2026 10:52:21 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 22BB640279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:52:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796032341; x=1827568341;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3pjobihCpJNGUD1boJs/RWgDDgtl8QqBx5htZWVO/xg=;
 b=jmKK0iX4xe4gllmEVSoS+St1/TL5g/nKFOF5TNcFI5qsN/EjbJEG2wyZ
 xZJA44RCAhB2McHhF9AygnSttveaA19QObUlRcuNB6i7vqOyP4Q5s6VT0
 UVIhZXXrTf6C+whOYsysklaYDampnUAl2TdZHvs0BaPFfg2OL9uQdNvL2
 LFIIpODySj2tJ092gJrYR4xP4Y93zjQYqYSgI+b7bFiXLHvYS7Mh5MznX
 /lPVzDnLIsHSJ7yf+46lCORL7vLQduImwzpvv0xlDB8AK5ODq2ZGRA4Sl
 MVIaJ6EdfzPWF34fOQNtCCo+hp4AwEhddOx52JuBDmfBkzFkpS2LPxj/U g==;
X-CSE-ConnectionGUID: X9wz3fTZQvaYAglo4PBENA==
X-CSE-MsgGUID: KuIYDx6pTS6Wbyq15Dv+dA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4786522"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4786522"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:52:18 -0800
X-CSE-ConnectionGUID: Gx9k5IvMRKKuuMzGKHAtRw==
X-CSE-MsgGUID: 2L4U/dBoQsei57Paqw1J9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13304349"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:52:17 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:52:17 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:52:17 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.50) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:52:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qKdMRyA1OsTromennWfsOLOWqDpA1LMLedTD3YdW0EfsM2fCb5MLYoDk3z7wgtBHfwltgA+2vJ/0y9EV5rYlUqX/oWzkxiHNYurijMQufAd15RKgI+SYEVNuXeAd1Nmt0I3ObkfYsmfcLsYt4oUlPmanjdrI9glIPdQ+EZh1hSwPUYIKRid0+kFo5QKP/mxLI+rnrzWGYaLjK27TCCi7L7GvkFeA5S8NJHzSeugJJKfd2hqh7Q6fpriFvKqVtG+4N9nmbPQFd+UXEqIyn77uMJ5ZMuEDsR2D3yFIHkPgnDw+/u3l54sIeqyfyF6fe8YNZkcNzLK7Y+YkmMyESepahw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3pjobihCpJNGUD1boJs/RWgDDgtl8QqBx5htZWVO/xg=;
 b=g74pg/M5cAWVkO3k51Uj2byL0KeqWLI0FmGyE1YbH64vc3xMjPiVe2b236fFkWEJJC2UzGx+4/59VK6kkQhUl00B7Bt7/0ucXOU9qsxugXXPNmtQ8gH4yAKON92MbFCEGqBR4SWi/pooprcOA5OZS67pYExrIPzwd8rElpT/h0x6J9c1tcB4zifFuBipBuwE7sm/MdWSkekJQEture+/2Dfhwg0SH2zUPxA65RnBF1a76FgTYAagYPdot5530vo/9NqThNH7Jena5nptZq/3R6g8FEGqw4VTq/HvtvkxXGQf+KUqkW5jDbFL3ojA+pYSo9QliQLPzk6suTEfZQ7X7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM8PR11MB5653.namprd11.prod.outlook.com (2603:10b6:8:25::8) by
 DS0PR11MB6448.namprd11.prod.outlook.com (2603:10b6:8:c3::21) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 09:52:13 +0000
Received: from DM8PR11MB5653.namprd11.prod.outlook.com
 ([fe80::74e3:c0eb:29ee:fffa]) by DM8PR11MB5653.namprd11.prod.outlook.com
 ([fe80::74e3:c0eb:29ee:fffa%2]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:52:13 +0000
Message-ID: <ebb47b7e-7575-461a-ae4e-7bb9285093ee@intel.com>
Date: Mon, 30 Nov 2026 09:52:09 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/37] examples/ipsec-secgw: remove unreachable config
 error path
To: Stephen Hemminger <stephen@networkplumber.org>, <dev@dpdk.org>
CC: Akhil Goyal <gakhil@marvell.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-9-stephen@networkplumber.org>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <20261130002752.2342213-9-stephen@networkplumber.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0158.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::13) To DM8PR11MB5653.namprd11.prod.outlook.com
 (2603:10b6:8:25::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM8PR11MB5653:EE_|DS0PR11MB6448:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fa5b2a9-8511-4c32-2b7c-08df4ec79bd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261022075727099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 2dAr4pWK+9PFSvQsGANInQ668pS3vTcMySUp+IzIkOOBqxyqeZ9vi4UufsYeRZK6ouk24SkfIk7pWDMgspUqNcardMlYa1l14X/kCUMygeV4Y5XP9lP2edWS3QiW0CExebhfdz78t8UzUtARS06t1j8trqSKR0WMw1DLo7ZFW8Rohc8LhIi26/kcHIDiXHnWTHEaaJ88lOfSVEaF0Akl6I8e/iCWnWQp5fPJtCPLgIl5KXPNYPeqkGcWql2F6wiupEeoBdPqDgEgbtdNKEFr4Ie3HtL4RaHS7u/VrZ94AE9LLnzSRM9ShGNrE1w8PLNU7sb7mSGcr44SqmYoZ5IdHaU5QPNhOb2uQAwAUheNiHtLn+PRzbwlYajTLLp4/kUc/Q/9jp6i+t6OGZzByyh3HCv5hjOSyPBvzYvAHvjVXIOdXpsBgPFvQNKUYE1JNqyCaNt8MG0mJ5x1WEK7+pEAd2vW50USam6dKZXDVubffHXPfhvV4VrBt5H+fTyR422gHRpMtTlzO1TFGbRf3TDDG9tW2LXHP5zP3MscI5sCBc1iSkUQFelugej4vl5lwT2mwcQLOwXjZTSOHc1Xf9mLtEMnsDiYrENYYiiGTudl4vyPW75YmvIl7MGbJF2LyQ+7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM8PR11MB5653.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261022075727099003)(261021135927099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THU1NUtOVU11UENKbG1DdU1CcXRWSFAxSkJjRVJzZEdxazFqclFYUmd1bkto?=
 =?utf-8?B?dEtmUVloTHZ0R1YydGFvUDRwYmZiS2tqNlBpZlM2OEtIcU5SMVB5Rm1HOU1s?=
 =?utf-8?B?ZnVNK1lHWmdNUU5pSVR6UFlUcUg5cmx4eDNhczlsTTRjVG95ZXY1cmZYT0cz?=
 =?utf-8?B?TXh1dFplejRTeTBaaXRRd1d4S0FYS2txdk1xU1ZidFpXUUM5REVmZm5DWEFr?=
 =?utf-8?B?MnMxRFI4V2ZCRmRSSVhrOEhQOVdtQkxENlVvZVdVV0Q0Tmdla3J0STlKT3Zy?=
 =?utf-8?B?Q1RMWU1ITUM0cU9UVWEyMHpFakZDV3RteXlqbFFGQlc3Ym1neWRodEs3dGZD?=
 =?utf-8?B?RUJRZlN5SnlNNUNiTzBEem1Db0t5S0hZOFhoTWk3ZmdTbXhhT2tVREo4bERq?=
 =?utf-8?B?cStJWGhKNm1GOS9Sa2kzWkdGSE1LOUsvQzRCUFRQSjNQL0wxMkZ5QVJaVHBL?=
 =?utf-8?B?WkFRQ2hOUFZ6NEdHbVJaVEFXOXRvZmV0ZkRsWVRxbEFKVlE1N3VUZ1lmdUp5?=
 =?utf-8?B?VGNwOHM1RkhlRkJ2ZlV4MU1hUmpHM1lNQnBVRkplYkVFSFYwMHl4MGZRc0RP?=
 =?utf-8?B?NndLeVgyc2NJcUp6b1MrejkzVjJ5eGl0OG40Z1pEbjY4Uzk2RVZ6U2dOQzJj?=
 =?utf-8?B?TFhtM2xPYVQ2VExyUzArS3pIa0pCaEplUzdQQTNlN1VEYldwcGtsSUIwZzFu?=
 =?utf-8?B?bjJyZnRGcmtudlJZam9VOFR5RWxPYlQxcTllSjhDVGd0eXF0WGx3MzU5TDhz?=
 =?utf-8?B?V0pZeVRnWUh4SW1GS1dFbm1uMHErSXhQclNmc0FSQ1U5VWdnZkcySGhrNWJW?=
 =?utf-8?B?QTBDZEp6R3NGNGQxNUN3aEJUbHo5UWlHSWxneUVNYzRBcXRzc2F0akNUWk51?=
 =?utf-8?B?NFRsblhVMGhRUlQxbDBSYkVrajZGYXJNLzNPVFdFS21icnlDQkZmcmRPNTdq?=
 =?utf-8?B?NjFnYzYyamlIKzVCMXNvQVV3V254RFQ2WTBnSldoYXZhM0tmaUJkYXhqY1RI?=
 =?utf-8?B?djJhaDFpMDVlYWduQjNzWUJwb0pJb3lVUEhocDNXUGRac0tXOU9KRUxvYy94?=
 =?utf-8?B?SWRiUkhFSEZuREFSZ05OZlk5Zk9iK25BZnNGVWhySjU0blQ4aG5Tdkh0Nkhj?=
 =?utf-8?B?dnBieXJUS0FqNWNEOUJoTDF4cjd2V1I0YlY1YlBOV25hb1ZqYVVWZGZCSkEx?=
 =?utf-8?B?aUxjTHMxU3l5TUpLUTVBUXlQYTJsM1RYTEpRY013WHVrMkU1Y0JSWFZkbERV?=
 =?utf-8?B?YnNLcVNqNnZneWc5cjQyRU1mWWN2ZjBWK3ZuVnhCWlJSb0NrVGNEWTU1SU52?=
 =?utf-8?B?NGZlRGFFbVlyR0dGYzFzLzhLVjhaN1J1SVJTM2czRU01QUYxRkNEY3R3WFBD?=
 =?utf-8?B?S0NKVDF3YUtyMDJJSlNEZXI5VHlQRWl2QVJjNERBSEw3ZC9ndGJpbkprSEZX?=
 =?utf-8?B?WVZYSmNQdFNmUWdFSGN0WGJDWS9sRjEvcHdac0NpVUFhUlNVRlczcDVGb0Zs?=
 =?utf-8?B?a2sxY0dSZGVqUHBROFBwSDFOWmF1YTJPeXpkeXRnTlVtNmZzVS9wUlpFRzc4?=
 =?utf-8?B?RmF3bkhLQTdrSDJVUTUySUlmMUs5ZENlS2NXanE1ZGNiRGdJdXNWcUN0RVFW?=
 =?utf-8?B?Smw2SDhheEJvN2h5SzUwbllrcWRkMVRGcXZieE5TT2lzc21xMGhCMFg3NEFk?=
 =?utf-8?B?bHBGK2QzQlY4ZGppazlOSG9wY0pzNU1VdDI1SnhqSmNhTUUweVF2czJKd04r?=
 =?utf-8?B?Qkl3MCtuT1d2RUpVeTMzVVUyL2ZpeWJVWnlScGlwVXZhKzdIS1MwU2JnRklU?=
 =?utf-8?B?TlVjVFU5MTlEVWJaK1JvbE9KdGN6bGczaTJZRUdONnYrODFBUUlRWU5lOUYw?=
 =?utf-8?B?TGN2OFZBU0lFR1gvTVBkYjJCb21OaTJCdEdBaWNZQlNnSHV5YmZWTEVXVFdX?=
 =?utf-8?B?Nm9Wb1JKRUhsaUx6TXljRHFLWFVFdU0vQjhoYlZ1REtZRXhQMkM4dWQ1anF0?=
 =?utf-8?B?ZXl3TmZ4RHFLdXZQd3ROYm50QWpBWEdwSGlWMnR4Q3dVTzJzMDNwbU1QU3FW?=
 =?utf-8?B?bW8waTllMzBCQ3VtT0RHd0RxMlhteHlpQWtkQ1NDbE9wbjlDUERPVGZZVU9p?=
 =?utf-8?B?R1N2bUZBT0lBeS93NUJUUGNzQ05Vcm51czB3VWJiZ05pakMrQitFajRNSG14?=
 =?utf-8?B?anlDUkhva2dxUlJaV0JUaWJVSExsdzZZb1JySzRzck9UUS9hc1VmcFgxUDgx?=
 =?utf-8?B?cjZ3aHdsNG9vWVBUOHRxUHBXMUZjZzNKRWhGaVJUUGZqUkcxQytjR1hEYjJC?=
 =?utf-8?B?MXN4MWlaMDdnTURUSnR1TzlNdVVDV3FGRG9FVjlhQ0gvUk9sYlZrUT09?=
X-Exchange-RoutingPolicyChecked: eUyNIIRKmU/8Qr96rQFHPD6U6qjgpB9/CqB2Jrp1sk5BweTU9O10dnBFMsgKIf0QwaXz87dc8cYswdb8koY0IHyYuLNljx2hgF1eRtCquZk9pwL8zaRVJJHDKbwgdEt/J4uATmJYckKU6qnlk8wKIbZtjoCZx9XQZlaRhCiMRrcDE8cLzhwM5jn/5gwSST6iVkoUY0ipzvdJujVHd48F+x+tc8WD4n0ZPNdBXvyDZWmdK490ERt3h9Js3icufBqCIQEPgoiNiDROBV3BXWEn6nq2aptIKDw8q1mlU6UQYSrKF1ASLHG7EFRtgV0omaKVjph3EcHGRNiAPxXNrwj1NA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fa5b2a9-8511-4c32-2b7c-08df4ec79bd8
X-MS-Exchange-CrossTenant-AuthSource: DM8PR11MB5653.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:52:13.2400 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6lovfB6GcoeBvBjqMkKYUqBMyegw6P/Nei762zHj/nPhWMhUMjtt63/0Eq0IwRE+OUfh9Fw2FmHleI3M0VAJ0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6448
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-Nov-26 12:26 AM, Stephen Hemminger wrote:
> Clang reports eight unreachable statements in parse_cfg_file().
> Each error check calls rte_panic() and then does "goto error_exit",
> but rte_panic() does not return, so none of the gotos can be taken
> and the error_exit cleanup block is never entered.
>
> Remove the dead gotos and the orphaned label. Error handling is
> unchanged: rte_panic() still aborts on a bad config file.
>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---

Hi, I already have one for the same issue: 
https://patches.dpdk.org/project/dpdk/patch/20261118130951.3254687-1-radu.nicolau@intel.com/


