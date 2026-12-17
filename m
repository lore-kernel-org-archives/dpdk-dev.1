Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB0F606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aJ2+TVSj
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 75A41402C0;
	Thu, 17 Dec 2026 12:21:08 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by mails.dpdk.org (Postfix) with ESMTPS id 0E8AB402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:21:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797506468; x=1829042468;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wEyaLa2qAbU9NW2n5mHnt6Pcni14s/rYTh0L1Rb6jMg=;
 b=aJ2+TVSjRwCRDyu2yROkSVwmRi+r8rKj5vfvsPLd9p6oRySE/flGO0p2
 6ajoTuui1au60FlmE+y9drj20CpWgWK7Dw9aSvKNwbjJKG6xzEZulNMa8
 7H4HqLStfTgZ30WnaOej1xISw2UxLZMWbuhti5//7qdRe30UAqJaCjLGW
 9rhQWxppi+dHPl+922JZOZPas8FMa2B1iwLVIZ+gLme5CnrVmEVF00PA5
 iTJ6tdC8cQAjrZwuqH9zCoOWGb3pUYMYEirZawSFKS/26nWYVq4gqHkLa
 oawHkfMnh1r+FqLL8Rr6DJIGft+pw9sbLSuUd+mL6aIz4qXOMh52kgB6z w==;
X-CSE-ConnectionGUID: pHYo5qXSScadeLr7DVF6zQ==
X-CSE-MsgGUID: uoE/qpKOQeaDTCzE5/9FoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6634256"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6634256"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:21:06 -0800
X-CSE-ConnectionGUID: E242ffAMTteAXiSIZgYRhg==
X-CSE-MsgGUID: 1iU76cyOQ6a/fmX2HJPrHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17621642"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:21:05 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:21:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:21:04 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:21:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UcFQrarfLBYgsOydC1TUBpflc9MRfdbcTRcjdG6nkiILVFwldqXCrNNUMxktRYKlqWNWM03I6sv9Io8LfplPNDhdQOEewtmEcWoqMER/cZgkcSBiqTIk+zmF9c9DiTlKymBMfj5vnmLJ5K9YhPCLAgviBvLdQ6OiRuJ0R5fvez680H33p6HjN2scSq+qdxHdgl2k5GDH/uwpl1YAFvzJaetE1to+hPGeXfE/U9UXdxJ/HhCfg9Y8kCGq/NesM4a0PXEQSLCXNlCQB7tHle5MqhWJGtnAhqo9F8PphuGI808fq4nMHUK3cJjNHmgsMBNE6RcXW5e9fOhvxAm9okEuyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wEyaLa2qAbU9NW2n5mHnt6Pcni14s/rYTh0L1Rb6jMg=;
 b=Dl09YjC21RUSkdm7JipHaGkEfb6PZckqhNDK4LJdWwArHHYldd1mlD+pD/YrqoepwpGbjr3aocVF2E/+8+NilgvxPwmJpstv0SmfA7sJaATuSGkKxfl3uHZKjhvYlHC2pXB2HGzETTa4dkiKn6OFnbqxw21taz+UXh/T4+aDJFFgUnrCo4RZp80Jg+LYVR2/jqjoGPbLtGEPgHxAp6/rakEzVuks4n1QcxXu+giVHrm1SftPDrEJYpMFPRDLj7akwK2EPdx32U81vZrTJfzo6n5BAQQnrxJAwxJxmNG/8X73/LWX1hVw+vzNapM4wg3RYEx+hV3DTmOimwQ7KSr+CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24) by MN2PR11MB4616.namprd11.prod.outlook.com
 (2603:10b6:208:26f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 11:20:56 +0000
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2]) by BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:20:56 +0000
Message-ID: <ada5a62d-2e6c-48a5-8c13-4b22e5990c75@intel.com>
Date: Thu, 17 Dec 2026 11:20:52 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Kai Ji <kai.ji@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
 <20261215065845.7bc16254@phoenix.local>
 <f0a69f44-2e12-48f3-8cc8-ec14108f74f8@intel.com>
 <20261216090406.34b96391@phoenix.local>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <20261216090406.34b96391@phoenix.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0076.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::7) To BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9SPR01MB0003:EE_|MN2PR11MB4616:EE_
X-MS-Office365-Filtering-Correlation-Id: 69beea63-8a7d-4c07-4b0c-08df5c2fd1ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|4143699003|11063799006|5023799004|56012099006|18002099003|22082099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261028144727099003|261021135927099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: vvc+r0595XYPv7X3u84a9JcqYsuKiAWXfgBdtbRMaXfosmiJFFNCStw9KvqxiWPdo/SFQghRzGvm8vBkF446+YMr5OTbKC7RDjHX7c2m9cy4kqtc4Aq1RvX6jVvXst1EXMDs516vz3gZvT9ddVJKhV7+rsCblYN+tZE8ZxSScQmiBL9IgzS6ch8EUg9HtrmU6UryeHzNeU6+7v3QT9hwSJOrXDj5WrcdWw0kbhCMq66uDk6to3HNDt8gIahv0/DAp5loy9D4M3x2WNpSZHmNID3/hVhh52zIUeXWxAeghY8QwZC1rZX3E1hR5AKCke4x+SsAfZVFcwPigTphDnkkxKA4kdmFcB03zdEan+eYPV8iKi0gpdBBL8eYKdkMN6gamDArVSCGjCxCjRwn0N0UmAlwKmHojs3BreU/3L6gSKWrKViJLfV2o/70uFQscyrw5QCWHIhmcqfgbJ5pwxtfGkjfzYY7lDpMDMdUPegSFOLeZQYw3aGsnrAd/+JicnuflJWcJUQB5LuyUKJcwOqHznn7K33X9/5M8UXdJH8Wr3e1nuM1VesDxq4ol7uIUMBT2WNXFlnM3GV02jyzzzEmLc87sSPLawJ/DQjg4MTH6Xe28Ehr3yKJnl5zA8MsWZXmxxLv9Mfev+0QSCVYxTNj72P2aACQP9eUXMi5AR/Bz70=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9SPR01MB0003.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(4143699003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021135927099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eUEzQ3R2UGFKT0ZmeUdBeTFEMzh0dlZ5ODVLejkvYTJoYk1naFI0UEpVQ1hM?=
 =?utf-8?B?bjdpUWpwTnY4Q2MrYTF5b3pkSFpBTGtLNENBa1dCbCtDZG4wSmJJY0ZhTE1K?=
 =?utf-8?B?WERLcGdaeXMvNTFsdU5QRjVid3BqbURENWsxc2dGa0FmZmp1d0dIY1lRSUZ2?=
 =?utf-8?B?TGZNWEVsRWFaMUZLaVRnSzBSVGhiNkdKWHk1UitrdTN0a0JrVFNIMkJ0ajZV?=
 =?utf-8?B?MHk5dzRhU0NXeGhmTU9NYnpGVURCWEZ5ZkpVaUNYYldKMENCK0NWc3E2dmRB?=
 =?utf-8?B?dEhZU0d0Qkd0cjZoYWphM3NxbnA3a3l1dDh6YTRoRW8wd1ZJbC9KTk1WVEV2?=
 =?utf-8?B?ZkZyUGV5U1NlaG9PM3Q2N3pmS05pZkFlRUJtMU5aempkUjJJK0FtZkNJNE1X?=
 =?utf-8?B?Y1E4RjZ3d09BNkdNY3dPMlZDNGxNWFVNYkIzeXBIS09lQXVwVEM5cGNITS9y?=
 =?utf-8?B?WXpTSlVyTXV5OVVyOVFqa2tZUmR5QlQ1d3NCZU5pV3J4WXQ5RnE0bWs1RVli?=
 =?utf-8?B?U2NNbVk5VnBiUWM3MlRRcElqTTM3UFlvZjdna3BUa3FSa1B3NmhCTDdzL3ZC?=
 =?utf-8?B?L3grTVhFMWV5c2pOMVRzeVNqYml5L1QwYTdOK0JtVHlUVnUxRWlidmdQeU0y?=
 =?utf-8?B?Q0djdlk4RDhXQmk4SnlFc1Rzd1czZjEyZUJFV0NDVHJJTk1DaFhNRDUwcFhu?=
 =?utf-8?B?LzZKM2NEdVpkYWFVcS9OZ0pvUE5KR0ZEYjRaMzBRSG55YUJhT0htQ052RTAv?=
 =?utf-8?B?S3N4dkorYkdsYjB5R2pKbjN3U1pHNFlQZ1prUFJOTHA1ZWJnUTlUaE5QZmlx?=
 =?utf-8?B?N1pKNzZKSDJyM0UzWjZHd1dQQjdwTWJPYzdkYnJ2VCtUekUzalRETlNrTFBt?=
 =?utf-8?B?OVVmMnl0U24xVWVEcmpnc2Rkd1JxTnNxaWVCOHdPODFlV1dHZzBheFd5MUtQ?=
 =?utf-8?B?a3cwTGQ5N01KSmhkN05oSjdUVEt6MkJVbFhoeVU0NEN1Ky9mVlV0b3RvQUJx?=
 =?utf-8?B?MW1pS0ZaUkxLZ1hFOXZCR3NOV0Y2ZUNtdnNldk1mUEs2dHNQcmVwVnBCNXhX?=
 =?utf-8?B?YkwvZmtxb3drc3BTbzREbzR2UFZ1MUJWVlBFcU9Pemp4dDVaM3VRYnN4V3Ev?=
 =?utf-8?B?NmtxTWdpQ3plbFpoTG9pbUExb0FCTGRJSFY2TXVqM1FmOHNXZ252VWFhTlZW?=
 =?utf-8?B?SnQ0QlI4ZmVzczNoVVBneTB5V3QxeFNnQnZCOG5MeXRqOXBLaER4OWVBQmIy?=
 =?utf-8?B?OHZScnd3enFHd2Z4MmRQZFI3bjAxZEsyVTMrcWh6d2ZGUU5vWHNsNDF5SkVB?=
 =?utf-8?B?RVV2TFlxU2J4aHZxNCtlLzdOYTI3YlU1TWFhcHVuWk5kQWNRRzlYaGJ6U2hn?=
 =?utf-8?B?NFh4Nk1DeGxCV2lnZmoway9XTkEvM1oxUTRId0R3aG55MmhuZEVONXl6cXdr?=
 =?utf-8?B?WFd2U2NYNkhPREF5MkptOVFqQ2laaWdIM0xXRS9uZHhVTy9WM3hxWVVIWHVv?=
 =?utf-8?B?R0hQK01HNDhmMHFzZjhvZHdtL21TSzRSb2hxLzhqRXBTVjIzMGtiZkJPUGxK?=
 =?utf-8?B?VGR6V1MwV3hZYTZLTzlaNmFXblMrUmNReXh3QWwxcDRPNWdUOFFKRDdFLzQr?=
 =?utf-8?B?SE4vUEVmTGRmM003cnE1Q0NlR1dpc1gxRTZXMHAwY0o3d2J3V251WDBZVy9o?=
 =?utf-8?B?UmY1RjViWFRWL001TDBIRjZpKzlPMlFMbFM1dW1ld2ZjTUhDc0RkRDBlMVVV?=
 =?utf-8?B?TjE3MEF5OC9MemJ3Q1hxTDB2a05JZkdyOVFka2t1clpkUG53aFhmUWtndlJZ?=
 =?utf-8?B?Z0lEVDVpM0lzUkErS0JKMlVSYmtVKzJUUVJINzJkQ0tVbmI4TUpaMDJFYXN0?=
 =?utf-8?B?azFKQlpkMkdlRG8xQ3FnVDdjcjRHSjhHTlFFaVE0N2lMUHBXZU80aEkyeHFw?=
 =?utf-8?B?cjhMQkIxQmxoa1FpY1F1S2hsUExGMFBCeVd1Mmh6RW1Ta0RWcTR2Wm5MeEp3?=
 =?utf-8?B?b3B2Ymw0b1BTeE8vUStKcXc4UUF3bm80akJIOVBFSTBQNjViOXRWQm1tRHox?=
 =?utf-8?B?bDBmc2JaNUlBMkR6cE0zQW43VUovYXNxVlFFRzRtNWlad0RMMHc5aDRMRXln?=
 =?utf-8?B?VEI2ZitIa05xT1cvOGpvVTREdDJVZWdZblZDdlBHVWxIbnVLWitBcTlZZGZi?=
 =?utf-8?B?T1dzSkErTUh3VUxKZEszK2JlOFhoeUVvZkxxNDNnWVFjRjdLTTlCVkFBaWRh?=
 =?utf-8?B?THdodHJhQnAwbkQrQ0diL09rcDhwZGhPbkpSZmlMd09vTWtaUUZnWGRwVDR0?=
 =?utf-8?B?dkJmeEM2dlprM3dBWS9Memc1RjlDQ1BFd0N0Rzk5Z0VIc0cxckdUdz09?=
X-Exchange-RoutingPolicyChecked: h4am6LQVvLFPzpyYEnto8tkeSwLmtAnlvDnqpUj+IWW83qlFZBqrwLWc1nbUoM9JGXFUJ08ky1Mxg7JKljJj56/qawk2OR+9iFUMq406OSmFVz4qeLAWAmv5ldHJmWpN3FPeTb6uDvsqcLrjVT2nikASEas/M9CmAhce9Ha+x1z+GdbQw4lSyI21VIOgTZW2vYceGhCWmYIFfBRGvtehwZCmVI9MbfsYnRmlvVTx06K+0ZVhJgFnXWKYHhaqqKdVKx2z1PMSZAHKyMM73jP8RhFCYgLj+O2I729rixa6X6YORSy9MfTXSSWOPJpbgW98ppua5bdQndMT1WtvfY07Zg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 69beea63-8a7d-4c07-4b0c-08df5c2fd1ba
X-MS-Exchange-CrossTenant-AuthSource: BN9SPR01MB0003.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:20:56.3015 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JZ3o5DGjGFw4E/jtw5Nrh/vUysV631u5B0wJGyD/hd6n+3heEVf2qA4G/LxTVZNCJT/vz9ZsiUrsj6gfZofA1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4616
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-Dec-26 5:04 PM, Stephen Hemminger wrote:
> On Wed, 16 Dec 2026 11:01:43 +0000
> Radu Nicolau <radu.nicolau@intel.com> wrote:
>
>> On 15-Dec-26 2:58 PM, Stephen Hemminger wrote:
>>> On Tue,  8 Dec 2026 12:29:23 +0000
>>> Radu Nicolau <radu.nicolau@intel.com> wrote:
>>>   
>>>> Merge if statement into the switch statement below,
>>>> gaining ~10 cycles per packet.
>>>>
>>>> Using __rte_always_inline gained ~5 cycles on each case.
>>>>
>>>> Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
>>>> ---
>>> You could use flag to see if/why compiler doesn't inline.
>>> Other parts are good. AI analysis below
>> I broke down the patch as run some analysis on the inline changes. We
>> have the reason gcc doesn't inline, and measurements for
>> both set_mb_job_params and post_process_mb_job.
>>
>> gcc (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0
>> Copyright (C) 2023 Free Software Foundation, Inc.
>> This is free software; see the source for copying conditions. There is NO
>> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
>>
>>
>>
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   will not
>> early inline: aesni_mb_dequeue_burst/7321->set_mb_job_params/7304,
>> growth 901 exceeds --param early-inlining-insns
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   not
>> inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304,
>> --param max-inline-insns-single limit reached
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:1959:27: missed:   not
>> inlinable: set_mb_job_params/7304 ->
>> aesni_mb_digest_appended_in_src/7303, --param max-inline-insns-auto
>> limit reached
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   not
>> inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304,
>> --param large-function-growth limit reached
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:   not
>> inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304,
>> --param large-function-growth limit reached
>>
>>
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2900:10: missed:   will not
>> early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310,
>> call is cold and code would grow at least by 195
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2882:9: missed:   will not
>> early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310,
>> call is cold and code would grow at least by 195
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2793:10: missed:   will not
>> early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310,
>> call is cold and code would grow at least by 195
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2900:10: missed:   not
>> inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310,
>> --param max-inline-insns-single limit reached
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2882:9: missed:   not
>> inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310,
>> --param max-inline-insns-single limit reached
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2793:10: missed:   not
>> inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310,
>> --param max-inline-insns-single limit reached
>> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2435:5: missed:   not
>> inlinable: post_process_mb_job/7310 ->
>> aesni_mb_digest_appended_in_src/7303, --param max-inline-insns-auto
>> limit reached
>>
>>
>>
>> ./build/app/dpdk-test-crypto-perf --no-pci -l 15-20  --vdev
>> crypto_aesni_mb -- \
>> --devtype crypto_aesni_mb --ptest throughput --optype cipher-only \
>> --cipher-algo aes-cbc --cipher-op decrypt --cipher-key-sz 16
>> --cipher-iv-sz 16 \
>> --buffer-sz 64 --burst-sz 32 --total-ops 500000000
>>
>>
>> Reference:
>>       lcore id    Buf Size  Burst Size    Enqueued    Dequeued Failed
>> Enq  Failed Deq        MOps        Gbps  Cycles/Buf
>>
>>             18          64          32   500000000   500000000      0
>>          0   12.308145    6.301770      194.99
>>             17          64          32   500000000   500000000      0
>>          0   12.280365    6.287547      195.43
>>             16          64          32   500000000   500000000      0
>>          0   12.281104    6.287925      195.42
>>             20          64          32   500000000   500000000      0
>>          0   12.257753    6.275970      195.79
>>             19          64          32   500000000   500000000      0
>>          0   12.257530    6.275855      195.80
>> Average Cycles/Buf 195.486
>>
>>
>> __rte_always_inline set_mb_job_params
>>       lcore id    Buf Size  Burst Size    Enqueued    Dequeued Failed
>> Enq  Failed Deq        MOps        Gbps  Cycles/Buf
>>
>>             17          64          32   500000000   500000000      0
>>          0   12.873163    6.591059      186.43
>>             18          64          32   500000000   500000000      0
>>          0   12.844483    6.576375      186.85
>>             19          64          32   500000000   500000000      0
>>          0   12.801747    6.554495      187.47
>>             20          64          32   500000000   500000000      0
>>          0   12.696605    6.500662      189.03
>>             16          64          32   500000000   500000000      0
>>          0   12.690235    6.497400      189.12
>> Average Cycles/Buf 187.78 - 7.706 cycles or 3.94% improvement
>>
>>
>> __rte_always_inline set_mb_job_params and post_process_mb_job
>>       lcore id    Buf Size  Burst Size    Enqueued    Dequeued Failed
>> Enq  Failed Deq        MOps        Gbps  Cycles/Buf
>>
>>             18          64          32   500000000   500000000      0
>>          0   13.265975    6.792179      180.91
>>             17          64          32   500000000   500000000      0
>>          0   13.246810    6.782367      181.18
>>             16          64          32   500000000   500000000      0
>>          0   13.224757    6.771075      181.48
>>             20          64          32   500000000   500000000      0
>>          0   13.182590    6.749486      182.06
>>             19          64          32   500000000   500000000      0
>>          0   13.151197    6.733413      182.49
>> Average Cycles/Buf 181.624 - additional 6.156 cycles or 3.28% improvement
>>
>> Total vs Reference: ~14 cycles or 7% improvement
>>
> It looks like Gcc thinks post_prcess__mb_job is a cold function.
>
> AI suggests: Cheaper alternative worth one run: __rte_hot on
> aesni_mb_dequeue_burst() may fix the cold guess without forcing.
Adding __rte_hot on aesni_mb_dequeue_burst resulted in a slight 
regression, maybe in the noise, but clearly not helping.
> Moving the rare paths out of set_mb_job_params() (SGL, digest appended
> in src) would shrink it under the limits so GCC inlines it on its own.
> I haven’t tested either.

 From what I understand the issue is with the calling function getting 
larger than the threshold (large-function-growth limit reached) so 
splitting set_mb_job_params may not help.

set_mb_job_params looks to be needing some optimizations and rework, 
which I plan to do, but until then I think we can use the force inline.

>
> My suggestion would be that the long term doing more of a burst pattern
> would could be the biggest win.
