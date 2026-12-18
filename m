Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D015606A339
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOdsEH35
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2C0EA4062C;
	Fri, 18 Dec 2026 16:37:45 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id DFAEF4060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 16:37:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797608264; x=1829144264;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=r8NhHFTcaB47BKxx//SE4cJvkFJNaemxiursE57KTdM=;
 b=FOdsEH35lH+dXW2g+993BYH9+0o7LxJz8rriEF7N10OkGz49jt+iqdE9
 5EhKrYnaLLTDMRugxwJ52HlozrOMBEvTD57XLQO5mgFpjnf4HEgU2Kfkk
 m+FlgKfrasJPBUm7QSnVbetL/FUCcUaF1Nrt2JUko1Uoui1JwQCYsHa47
 udXX4m0+JffN8M4HoxnCOSIMn2S1pQodWrYSlIaFfagiNdEDhaQnbHuly
 wv0WJ6f0HulFZUC5zMpj7G5qP8I/8liLeiA76onr11GSy4SPGYLdwq35P
 oEY7VMX0nq1HsJeVdXnQLwfgGJAT1fln77zJMmvRsnYyc3/E2lyNj5dwC w==;
X-CSE-ConnectionGUID: j5ZjwurUR9e8G2hJs85ebQ==
X-CSE-MsgGUID: K64iojDVTwCY3F2Vuh7cdw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6798505"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6798505"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:37:41 -0800
X-CSE-ConnectionGUID: KqP9KopOQnq1lpD4ARibOQ==
X-CSE-MsgGUID: /3QQcyPrQvi4o0jeVWq2LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18203886"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:37:40 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:37:39 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 07:37:39 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.71) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:37:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ynYvRF5Hj94gQ72aIkD72LtFdL8jPu6576t13IssiTYC7/4WFL/SWjBBfM+2tDoyAI2BkNfef45ujAW0jTw+DiB8LEe06KWlAXoAPotBSiVAqpb19lCeLupdLMUkiXXNDHHNIDOcsKWPdsvfjH/MPmr1uPSBkohgML2OZsVKhVaRah1FQyESjRudlLKkhrN2DZCfQAxKSg6u3qZoSL/nmjBtpUloL14Wp/Wx7YHFhK4HNEbqRCngR5O53EyLl61hfUT8PfA/ewONOlOAO6FMAaJV/+fFTn6n6FfpbMzw8EniCvTctoXyYpME4cGfCialPEQL+6xac4V7xuc4XpO0tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r8NhHFTcaB47BKxx//SE4cJvkFJNaemxiursE57KTdM=;
 b=bv7s82HgYWPjhA05L98FIj0vLvnHdGIs2nte1qKUZYh79tg3zwWGSozxu5m7lWqJawdesBBHfvnl0yjqLPF08uZxX7RICd5lv6aNHs81ykCJukGAFdg76c9kH0ZZpYjpB7IdTQswhGiqDBdSgwp4eaKnMupXrOuyl6uQ/f6U9gQ4FncWfE8Pd2JcxhJPvHF3OpcGIuoFQAHrsha2qCykqBTjDJLLzsdLpZAtZv72oQabHVMwmqvwloI71ulbkGf8aN28XXtKOC5IqTTMfdk365gFr1kxST1H0ipEIboXQbTLThSlCMIz8MkTiN3oTBa7qA6OokK4ElQFzTMfLBJ0EQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24) by CY8PR11MB7364.namprd11.prod.outlook.com
 (2603:10b6:930:87::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 15:37:36 +0000
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2]) by BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:37:36 +0000
Message-ID: <7334f65e-5ae9-4f7e-9b64-db218c95bb60@intel.com>
Date: Fri, 18 Dec 2026 15:37:33 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/9] examples/ipsec-secgw: destroy flows before
 security sessions
To: Bruce Richardson <bruce.richardson@intel.com>, Anatoly Burakov
 <anatoly.burakov@intel.com>
CC: <dev@dpdk.org>, Akhil Goyal <gakhil@marvell.com>
References: <cover.1797602093.git.anatoly.burakov@intel.com>
 <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
 <ayVExQzeA7EfEYlG@bricha3-mobl1.ger.corp.intel.com>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <ayVExQzeA7EfEYlG@bricha3-mobl1.ger.corp.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0175.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::19) To BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9SPR01MB0003:EE_|CY8PR11MB7364:EE_
X-MS-Office365-Filtering-Correlation-Id: 882b9ed2-a7dd-41c6-816e-08df5d1cd73c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 2bYGgfGxav7z9Se2vha2Nob+bb5jrJ/rHs3Fla8jSMwCkyDRwZbAdqPcpt12JQR2nj6m0NGBznjDSK+U4CzQ1HYkGBeeTHvoIavFoE2CZg8kQnRwQ+BdUGZpEMWC47fxDeYb7I2SdbMQhht8rixwlkfyBHhqsZB1162nkNdWHuGi8gBSl2/f/U886ubNNGQuqHj/7DzZR4nO4G5e1vmmcgbyfV+E5QWP6E/tIB5dAQB6Id7u8wTdjR7lGf/ZJiBTY7EZs0C6ppf/31blOySmcz/ZPhYBsNfrOESEU+kH1cD+YrwYH+zdGqKZm/f+pihvtyoi0mjPsvy+QXuRkHt7iHel3G3s9VGIfIjlh5H4U19gQb4KLygngulhvj8wjOFXkIHD/7+37LcZbZYOAreDQ5y/J/0X1fD502CLW7FCzeXfFoaVCjAvrdokFbJFgA8k6lDqTfPlSxKq/SzBOSvUC94feMHDK8J16je0jPQhZlW4NLYTOGP4SyoNkys6xg0Y/3JDsWx4FSFaH8QB1bTFhzVCzj76RtMxIWk9xj4SbKK4zI3IJIY/W5Uzmylh5I86UytzPIDqEC3cGNSKh5m5Rc6kv9A5LxAjo4p6gyt+9/y5vel54gtCvzy7IL6ljTfEAcG3+4E8GSVx0LtDaJbmXXv01tAlAFZYmLlwj4/RA8Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9SPR01MB0003.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZmlRUDQrTTZBYVVnU1VKRmxhaVN1MUMzSDBSOXIrcHBNcmM5UUt3VlNFUTBq?=
 =?utf-8?B?WGJXeFN2REFxSDBISFk2ZHUraS9XeVlndUJUNHNNR0hva0FsVkd1NnQwaENn?=
 =?utf-8?B?QXVmT3RrRnlPNm43Q3JWelVQUFNuWjhuZGhHOTgzZHRPY2IzbU5xMldDSWdT?=
 =?utf-8?B?YVZWT1EwL1JRbGc2eExlRjI3Nks0aFZyaHBkejQySnJRR0JMUDdVL05hb1Ir?=
 =?utf-8?B?MHFNeGdaVGtwZnBrU0g1aVVjaFcvaE91N3ZnZnFPN2dMTEZJWUdUajRTMzdj?=
 =?utf-8?B?ZWszTXdTanF6R1dQcUwveFArM1FlQWJzQmZsaGNwY0xnZlY4T2lTSStvdG9I?=
 =?utf-8?B?NnpkdG56TEhIMFBDT1greU5qa2s1VDVkVngwL2hqVEt1bFhtaU5NNkE2SW5G?=
 =?utf-8?B?ZU5VMVhKYUJQNWdwL1pLZGdmc3NPSjk5eHkxTEFtcndxNzZPTXo4WmxTNXZo?=
 =?utf-8?B?bkVyTUYvNmxYNTVJdHJ1b3VML0Q2WjgzZGptM1dVdG5Gb1c3WDlkUW5SdHRY?=
 =?utf-8?B?bFFXTEJhMGswZWNJeDhiOStIL1VRdFV0Ykp4cjBxUzNrSlllb0U4bVhxQnAy?=
 =?utf-8?B?bldoSldkYzlkWWFCV3VseVNqbnpuQkRRb0xhVFp1L2JpU3VkSmxuQmE3cGYr?=
 =?utf-8?B?R3RVRXU3cTFTRk1UZmRhOE9qVnhEZStyck43K0VldXJQOUVHeGRCR2l3UStU?=
 =?utf-8?B?aklHcDVpNzRRMUxRdTZrcDRHM0Q5d00wS09TZ2crbmNHMXEzUk9MRDFoKzVu?=
 =?utf-8?B?ZzF0dGk2aTZYSVlpU1M1UnBNQWhyS0xGZDJTUTRjMjFqRTdBTzZrazFFY0Fu?=
 =?utf-8?B?MGkrOE4xNWhlSVlBRFZiU2xoTG96dUN3VEw2enpaMDY0QXRuNWcyRWltZVhs?=
 =?utf-8?B?N2l5TkRkNkRKNExmOGdwYUdvL0E2L2NFM2xuelBURHlmcjZaTkJ4bmd5UkZ3?=
 =?utf-8?B?RjBpMW9USml3TWJVU0hmSEpLTm8wWVZ1WWQ3Y1BXQVY1L2RhWXh2emlxemR5?=
 =?utf-8?B?blZ5dTZOWjJZMGY2WVVYT0NaUmRYODlYekVjMU0yZDc0QllGVDVDOTZIc0xk?=
 =?utf-8?B?YmR2eDFyNFJleG9Sd3A3Z1ZwcVBTVnJuaEpiRXl0cDA4R3phUjdhek0yZ1J1?=
 =?utf-8?B?cFdOVDNhQzdZMlNqdVM2ZGFRYng2bThlTzM2YmVzYVlRU2RQNjBJRTJFSkxR?=
 =?utf-8?B?dmhJUVlzNUhMek1JWGpMdURSRmdKWWd0Y0Y4MnNpNTZkcUFUbmx2TnpnT2V0?=
 =?utf-8?B?NHRMMlVER1VvaExpU2dzbERJbkg2NzlvQ3lYVitzY0svbGRFQ3JjaUdtVjEy?=
 =?utf-8?B?Wnh1NmZwZjFxc1BsaVpBb0VnbjBqZ05FQVE0WnVZSE5uWVVCZ29IcEQxN1pj?=
 =?utf-8?B?MFhJZUgxeER1U3kxUzA1cXpvZjZTQk1NRlFBb2pWdU96RXYvQjdWVkRGY0xj?=
 =?utf-8?B?TnF3bUNOcm5aQWkwWTYvOUxCc0MzbEZkQUlUS0hBTE9Iekh0SitvbUtQbjBm?=
 =?utf-8?B?QzFFOVpYdGlodjFjSjhiSlRSLzFuTXdFV3RHeE9lc0w2K0p0bnFGM0k5N1ZN?=
 =?utf-8?B?dGgzMzA3ZHp5VmRPMGxrck81OUwxbkgwTVZwRkRSVi95U01hZm1XU3dyV0w2?=
 =?utf-8?B?R0dsSzBSSnNONGRaVTdWbWc3NC9oWmlwbXVDaXY3dXVnV3JRMUFoakQzQjNS?=
 =?utf-8?B?VGx1MWc1elpwUzlBeGh4bzZaMjdZcVY5a2VreVdPVzhyRlZmamlMQmFDYWY1?=
 =?utf-8?B?bXZzQjgrcnZQRWtxSG0zRjFJYWp1cVZzY1JIVXN3Ujh3R3dPcGdieXAzRkJV?=
 =?utf-8?B?MkxFL3hjNTZjSkRKZ2RKM3lwK28zaFFLaTZWbDE4VXk0N3pROGlMWjdmeUM1?=
 =?utf-8?B?OTh1ZXUxbGlTWVRWWVVkRzRhT3FvTUtmK2RqOGFaZ056ZDBVdm0yd3NLV1Q1?=
 =?utf-8?B?OVhwUllWY3ZUa3l5KzBuT2pheHh3TXltTGRNWEM3ZE1QaklTRjdnaUVyZ0c1?=
 =?utf-8?B?bEM0aEpnRWQ5aWRNU3VORGxUdFBpU05aWjBxSWJNdkUycnBxc3l1ang4KzFZ?=
 =?utf-8?B?OW5BWmRBUTkrWmdnRkJzenhYZm9iMnJuLzJ1K25peXQ0OURkSkNmUkFQd1Zk?=
 =?utf-8?B?OU95Qk1qb0swMVhmNHUyeHgweVlvRjBOdU50K2lwTWoxV0dKOUNLNmhBaFN3?=
 =?utf-8?B?YjB4cWllYWtyWVhYS1NKdUJCUTZPWkdzbURxclJpUndjYVNNeGJMSmdzTUk2?=
 =?utf-8?B?ck55eFBOeDV2TVFLNjRTVWdJNFRJdEw4TC96a1N1ZWlpY0JPRGhDclNWb1lY?=
 =?utf-8?B?TklQNHdXZ0pDNHlvTncwbHRwNWNTVCtHc2pKYVVvcy8vVzZyNGZNdz09?=
X-Exchange-RoutingPolicyChecked: PqDyqOgJDsU3utksgA+U8FmUA90Qu1h9HBjR6+wiFmrdFruCtGzxoNOoZdwqI7123fCpbnkiOXhFE6qobfdjoP9wI8gLhJqfgOvN/TPnzEA9MpkPUj1zOfvZba4Xq8+EK29Gmc3i8attar7Ue39DLeFQdMOwjsmyriPfQX54UpGQfzsc6Pdx60FoBm16tBayQqKmqUDtFyt0xt+ijLnS9BTvAPNPZcLs/BJoj3bF0wjrUxx257+53nDOaJydnuUqQ5wdG4lpGoEY38d42491K0YyvYuoGlUizBJe7R/xMJ7/iC+mpFDFdj+w+JZ1I81pIS4F6I0Rtjtk1InmBL3uZA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 882b9ed2-a7dd-41c6-816e-08df5d1cd73c
X-MS-Exchange-CrossTenant-AuthSource: BN9SPR01MB0003.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:37:36.3997 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X80nknvFDdCU4Vdr/rO5CUmXKq2xUE5fL7cEW7kTpMjHkPEC+7PppRUzjETK5F7pKL9PfdVo92bRV6GsjZW0rA==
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 18-Dec-26 2:35 PM, Bruce Richardson wrote:
> On Fri, Dec 18, 2026 at 01:55:55PM +0000, Anatoly Burakov wrote:
>> A flow with a SECURITY action still references its session during
>> teardown. Destroy the flow before freeing the session, and keep the
>> session if flow destruction fails so the reference remains valid.
>>
>> Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
>> ---
>>   examples/ipsec-secgw/ipsec-secgw.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
> Is there any way this can be enforced in the libraries? While we can fix it
> in our application, we can't guarantee that end-user apps won't make the
> same mistake.
I don't think we can, IIRC flows and security sessions don't necessarily 
have a 1:1 relationship, and they are created and destroyed independently.
