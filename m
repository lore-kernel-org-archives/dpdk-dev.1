Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86133606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 08:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S+15tK1S
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7C0B240693;
	Fri,  4 Dec 2026 09:18:05 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id CB495402E1
 for <dev@dpdk.org>; Fri,  4 Dec 2026 09:18:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796372284; x=1827908284;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=+6sd85MoVsifnrptUhsVv9x5WOSx1xe9UNP7TtqLy1s=;
 b=S+15tK1SO/Bw+Qt93c1Cx6T8OqSjz/OBYUxsU6bomI6UZMZW99Pfh5RA
 buuFCfVzpKL+OA7/5jTz9kJvXwSx0kjh/mBQhHa0DbqhYrVDQ/iJfKghv
 gerk29NbF63rRvgfs/e9HaZVJL/xN0Y/EaMLAv5SidWG59pT0OiyWOZD8
 7f3R+D0UnVaY/2vZTEOjBuLfmU5OtIw9Yhl+IPo67ZyMAuKmUSj2L+M5m
 i4Mcy91yyrO239/d9lttFZtmnM1nB0btWhtcOPYVdZwRD1pxN5Z1vzZOO
 BYtytZTklSupIZH15kVnMTL79SZG9AHFU5o5WGIAjHNq7k8KlT8EE95B7 Q==;
X-CSE-ConnectionGUID: 0FW4H+ClQVKuKUGmxBJsrw==
X-CSE-MsgGUID: YIc78+hzTiiRXG3JtcK5WQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5356574"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5356574"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:18:03 -0800
X-CSE-ConnectionGUID: XReRH2g1SV+jMOToLINDHQ==
X-CSE-MsgGUID: Z/AeySbeST2vQvPLxCJTjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14087786"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:18:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:18:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 00:18:01 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.16) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:18:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MZRVmzjrXyAndq8cOcuP4Ov0OIOqElbQPvbPRxTVhlED2MX5+YkpsWOwguCuJHUFj7RMdYUWEYuatUyM3iupBaEMu0kw7Ji9Koesv+PeJu0Ab+WOfxmFf+i5AhrBL9AAbKn8YP3bcPh1kXkWmz+0ftTiAY16NZ+y5Mnnm1BEmGhvSossCkyb3YpmeaCtpHVrM5j5I3vayJUZL6wmdWBTVVCkrKm2nY8H8JUsWSXvZUURB/gS8tWf4Qbct7nFrtgLYEaHduijexwNVFixZ6HjTcERnT+o0UxZ6RmaLxiVY2fpsO+bmpVpqDL6DEfVZ+LVk/Cp3DNTlLpsYKSxdz8yYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+6sd85MoVsifnrptUhsVv9x5WOSx1xe9UNP7TtqLy1s=;
 b=U8oA4ibtLVs8mf9MSq5UUURRsM4wIVZ5obmr9OrBix56eUDDcQAqcPsZwTRqM2zVUZ8/4gysYjHOdjKnfzK8ecKkj0S+WNN328BWFft2SNc6dWvUGZ8iv2dWbibMS5oW+/Hfdg2Yby+qkzzrp1wuTQfzuUqbDGVgjfnTYPeyDDPX4xaZWxIHHaGBmCyLuSOAo8lmA7Fly3h1OzzxodTSTiSkfjZUTptLNHIJcoXALocDwF89PsTuKlyzngDj95WuXWsZOD/hI6g2zT9/EvfTsMqIOzvS/Y5I0V0iRXdK13WwDhX6xtVN0TRaGgOBpzPg0678ocjtRxeZKrnhkrea0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11)
 by MN6PR11MB8195.namprd11.prod.outlook.com (2603:10b6:208:47f::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 08:17:59 +0000
Received: from PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954]) by PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954%4]) with mapi id 15.21.0662.001; Fri, 4 Dec 2026
 08:17:59 +0000
Message-ID: <88aca1f3-d0ae-4765-82cf-51df69625795@intel.com>
Date: Fri, 4 Dec 2026 13:47:52 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 4/6] net/intel/common: add Tx time queue field for iavf
To: Soumyadeep Hore <soumyadeep.hore@intel.com>, <dev@dpdk.org>,
 <bruce.richardson@intel.com>, <aman.deep.singh@intel.com>
CC: <dawid.wesierski@intel.com>, <manoj.kumar.subbarao@intel.com>,
 <vladimir.medvedkin@intel.com>
References: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
 <20261202125739.3662552-5-soumyadeep.hore@intel.com>
Content-Language: en-US
From: "Kumar, Rajesh" <rajesh3.kumar@intel.com>
In-Reply-To: <20261202125739.3662552-5-soumyadeep.hore@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0282.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::15) To PH0PR11MB7563.namprd11.prod.outlook.com
 (2603:10b6:510:286::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7563:EE_|MN6PR11MB8195:EE_
X-MS-Office365-Filtering-Correlation-Id: 26319861-4bba-43c4-9698-08df51df1b98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: cRV0fvnWLgy8cHdetKG2SjrmYJtZjyzP2GMCqQy0YCKwBYBsEC30dmhHQX9YFJcxHX/9SoBchuRyLZZatlSNdHiZbuOGF/FDBt2E77OFrGBkJIxRHoQDw7ZDvTTJ52a8mMKRmhKJqdvymgBs43UgMedMjnjOBS8Q1WIcizxS1f3LuJdtzh/7hIf6GRVVhmqHTGhCTjlqvK01+2EouEdpcCUjx31mzMInqrcpsh2lJMv1DR8UVG04O27QipL9zGiymSvBSarDl1AqS1gJ1o34CgR4OXVd8RWxn3EsgyHylCEDiMDg9vFrEc4Ghn3r1b4Y0vQd1eHuJ7eY9Yj6nCiZ0a/UlmfMixaJHh6ZNLP4JLMnKa8EeY0rgZrbDxLPmcU0X11+zLhyXknwgT0l957UNDk7iTRrrseGV4x7lx883/G0ak0FZq5AJ+5JlnvbPzzdkq1gdQU8eEHiY0Nd0zCVKn2m3BlVkNxRbq4A60gbpHHFEZOSVpvsq2GBUhuIdWLwla7SrMmio01SPw0H+KxYqAjCn4HL8QWYv6mpvRmRebILhYsOj7eC6pBOP1cvxTtD0KhCzvEUqUh+v2mGY1CJgvuIFP0kWXA8CKpcQIT/spY9OVK+gt4MgCM6/Da0KUPA8RTPnm+56H4lzGoSCtaJShMsX1ndNY6mIIiHW5VtM6w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7563.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFc0WVBFWU4weURraGxrZ2V4d0g1WDNmdU9Ka2RVK1IzL21VWDJCelkzenhx?=
 =?utf-8?B?d1Z4ZjRWVFVwYlJ0ekh5NWpTWkN3djhWSjA2TWVwUDFwMDBCUEtPaUFaSHgw?=
 =?utf-8?B?MUdNa0l3anlPb3dQdXAyaVJQVDVlTlVwM1dRNjd6eno1SnRjeGhvQUxDNXZ3?=
 =?utf-8?B?dWs3YmcxbjZxSG9CQWNyblZmeTJqODhzT2l2dkU0UjVJaldxY0hQcGpzMWw4?=
 =?utf-8?B?S0JtZldxbE1KbzRqYVp5ZlN6a2tPcU9SSkM1SkU3MmVCR1p5SUFoVUxpbnFl?=
 =?utf-8?B?NXZqSGlNSWNobTdqaWlDOG9paXZIVTVEZzdJWGwwNHBVY1FuZno2QUNiYzE0?=
 =?utf-8?B?aFlERFZtT2hNSldoOU16c2V3MGF3TjFrRExjSDYzUnJlZExNaENIM0xDU2lE?=
 =?utf-8?B?bkNoVm05ZXlUN0NOWmVpRFdzcVozM2JzZjJaaW55WWRwekZuWkQvR1Q2ZEFp?=
 =?utf-8?B?WG5TaE9zSE03cGdmbU55aEtnRXovSDdQR1FYVlNMU1FRQUpHTThHNVk4SDVN?=
 =?utf-8?B?MUZjV2Q3d2s3UG81Q1hFazZBaWZkeFhBaXpjRTNxR3lPcDVvM3FsN0lrTGUx?=
 =?utf-8?B?emQyVGNnOWpDc3NqbkdpSXEyMTZlcS9CMXVHMGprQkZZWURzcWc0TGRjVVk4?=
 =?utf-8?B?N3g4amZTWHVsTUk0Q1dzU0s5aHIxcDhVVnA3VEo0bk5YZVFDMDNyOWpNd2lk?=
 =?utf-8?B?akVXVmZIMHBqemFFZlY1MHBxYTJEZzVMUVFhWWZoZ05PMW5uUWN6KzVCenMx?=
 =?utf-8?B?eXpkZVlzKzZKZGl6TENSbWMxQUZicjdmQTRqZnZma2x6S1c2SFNzQjBXRUt0?=
 =?utf-8?B?NFFmRXZ2bE51ZWp4S2R3MThob1VTNndvQlNyOW84b09TOHhtaklCYmQ2T1dO?=
 =?utf-8?B?dld3QW94N0E2QUVWQWlYZ3pqTGdyQW50TXkyTkwycFlYQ2hpdFl0VWxaZERj?=
 =?utf-8?B?end0K3VNZi9QTUtLVEZmQUR5K243TkNrVkpOeEhSTnFaMGl4SjA0V3l0Wm1J?=
 =?utf-8?B?NDRFYUFVZ0hUdlFPQmJIWVVjdjdNM3lOWTBSOUdXK04zdkxBa3FudHZORDl3?=
 =?utf-8?B?UVhrU2VycS9QSW83SlZETmNXaERBYmM5RmxiNnNsVnJxUDNmMHJ3SVRwR24z?=
 =?utf-8?B?NzdZdzl4T21veDlYNldPMmJkTTYwUWJxVy84UTNWY3BpaWMrbFhqdnl0UWdo?=
 =?utf-8?B?UXp1RnZTNVk1Q3VXWTRjSzZwTEx5VEJaL0dITmJ1akJGamc1cmdpb3ZCakY4?=
 =?utf-8?B?NC9uSDN0QjhDWlJ0TGxLQjJ2Tm1YUDdLRXpXUVpsd2lESWgySWpkdEpBa3V3?=
 =?utf-8?B?MTZEd2hsNFRvT3V2TkxoMXJiZGNaK0dJa3N4TmVqUVRTUi9rSWExR2llS1Ft?=
 =?utf-8?B?Tis0ZVVJMUE1VFpFY0k0eGplaFd0blg2WnowOHZZTnBUQjZHUWhjdWFaVm9T?=
 =?utf-8?B?Mm5PUEFsWmltemhZb2xDTmNCQUdGTklnTks5WndTcjN0dGMzUHl5aTV4WXZa?=
 =?utf-8?B?ZGZiNG1IeitEMndjdzhsMFpjY3RLU3VnRFdJeVMyYWVLcUNsNFQvc3FrVzNR?=
 =?utf-8?B?YlhUTzZwMGpCSjBzalVvYlFxNFJicHh1WHA4OTlmSU8rcDdFNTlRZHpucU5Q?=
 =?utf-8?B?RzE0SVFrOFFYSHQ4aXhYZGZneWlkR1hLcHQwc2VtMXQ4cnNuYXN6Nkg0L3Vq?=
 =?utf-8?B?aUdmREp4dDhHOFFLa0hIUlRmNXdpeFJ5MmJ4SlVMYnZOZG9KekVKRmw5STVC?=
 =?utf-8?B?eis3K25zRjZPME1rRkVOSUZ4UVB1dUYySkFScHJYcytTM3BTM3F4NnNIbWlm?=
 =?utf-8?B?WTJnSVF5MFhzOTZRL0ovdDNJK25UMTdMQ01zMXFrSWt5QTd2eENyV3g5dFAy?=
 =?utf-8?B?UDkvdXFCS2hhRHZIQU1SMW9LdSt2OTJMajZ5YlFhcVhsQk5jNjN4WWpzWWdj?=
 =?utf-8?B?QXNFUFRVeXQxVjJUcGZZQWg3Q3JnazB4RVVPWDd0U3g4REpWSjZjTnNUZVgz?=
 =?utf-8?B?WjcxTFlWMTRiRVdqQkk2UkVHZVFQZFkwQWtzSVdqVHEvbU1udkhDMUIzUTJr?=
 =?utf-8?B?eFZuREhxVXBIOFBNR0ZUNzhFay94a1dYMWV1V3VYNUQvRTNpQm9CdFZyZWly?=
 =?utf-8?B?UWNwOVpKR09rTy9Rb0JFdG94cXpDdG5sMzJZZktaS3hrYnlFK0s4QXVEUWJz?=
 =?utf-8?B?Vm9FY0Z4VU5mVWpmYWhUMlA0UUdTWldBSjd3NUd4ODVtSGpJK0Fsbk81YnJE?=
 =?utf-8?B?Y0pvZTNYYnV4MkFnL1lCYUxVNHc2dlZzYVZNTzJ6c1B3ZHBUTVh0UWY2YWhE?=
 =?utf-8?B?dWhJaGRSdzEwOTVpVjFQU2xSRngyb1kvaXJrK2NBMXl1OEI5aGQrQT09?=
X-Exchange-RoutingPolicyChecked: TDx8+jLFQO+MCjLe80AcJy8yNONu5sIvY/5Sr2AxWyVjqb51t8RoVui3zdwBsJoX7wYJj6TCNLLbHgmkjMiRifP8ezd4DuEacbmKIoPEdtBl683ODUL+m+5yiUxMVgHvlzgIKswOdKINezor9in7EOfqRtS6RLayQPKD5Vfw5IVukWAh9sEtVaaWpCuJadLfWPhF9KrCmpMD6SZAaNGQdDlnDq0MaXY/UqyXntMhEK2539Osy/7HrSCWMRlkXS74pyOZe7QFrlQmGzgC8bZ2gyM9qks3JIoBDFE4llvdjgngDxD2lna4uK4zoxbylW6xX02NH2Fx60VNSC72doIyeg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 26319861-4bba-43c4-9698-08df51df1b98
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7563.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:17:59.6053 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vq/kS6BDAPtMWSNOmLK1Ihpya04ssLWZezddNbDsuK9axGwpKGGPnAB6zA3c4HFdbGBAI4EIR1y4EYnFn3xP/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR11MB8195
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
> The iavf driver gains Earliest TxTime First (ETF) offload support and
> needs a pointer to its Tx time queue in the shared Tx queue structure.
> Add it to the iavf-specific fields of struct ci_tx_queue.
>
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---
>   drivers/net/intel/common/tx.h | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/intel/common/tx.h b/drivers/net/intel/common/tx.h
> index 00bf90181c..2f47f62ce1 100644
> --- a/drivers/net/intel/common/tx.h
> +++ b/drivers/net/intel/common/tx.h
> @@ -244,6 +244,7 @@ struct ci_tx_queue {
>   			uint8_t vlan_flag;
>   			uint8_t tc;
>   			bool lldp_enabled;
> +			struct iavf_txtime *iavf_tsq; /* Tx Time based queue */
>   		};
>   		struct { /* ixgbe specific values */
>   			const struct ixgbe_txq_ops *ops;
