Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668A7606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i2ygBH6v
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D734F4062C;
	Fri, 18 Dec 2026 16:51:49 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 960EE4060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 16:51:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797609109; x=1829145109;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mNiMrNNTmlVKt609iDPzf4Dsza60WFv1MD0HkzKPgR0=;
 b=i2ygBH6vJtKdPEZ4FlEan2ydPqGM+XcInPH3E/cidT041Q+H0terVThu
 nXym4pJw06XE340t8hQRRtAzBVHGOZ5Cx1L/2+wEPcKO/LGmqDrYr1flU
 rcWVSWsOHR4I+AoMwOaRygyXSYODdhiaYYqnaOKqyaIwD0FJa1sWp6W1z
 wT3OAdOtpeEek7cZvgustmXd/rYVUjZYRzgyOhqYqdpj3c+bCk6J/Jq82
 w6l7smDUEI8FOTFBBkMP6UyR44tmCLdkaR65HaIxBgw3vaBB/JSqFUn5r
 QdIRAIsve2kY2hBZPJGZXxM5pgI2zsx8Nsi9n63ZjjGTkw2doqbXk0I/v Q==;
X-CSE-ConnectionGUID: /pg8b6BnQaWoOVK8foPkeA==
X-CSE-MsgGUID: HNhVAupBSza9Q3pjbVFPFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6692644"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6692644"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:51:47 -0800
X-CSE-ConnectionGUID: FRmrO4guSmuBAC2E7fnQ3Q==
X-CSE-MsgGUID: y9URzHKARZq2zJySFifOXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18529778"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:51:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:51:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 07:51:46 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.43) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:51:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ePSzzOdINpZO4VGfc6KWyrSeQe4Z6KpbN14093T11ZVDVvo9ytfeKd14Nm5Hm1uJqfChfMvJbWOGpllp/EfHwo9FBSz9KeJHfE2CUfIHdrcfhqrLTX8hGbFEB6nbmhwC+kSWY6f6b47ghuWrsl+2aJ+HhzQKmROUAEZ+Pz2LkF86bBMGT1+QiWm7zgnA+/ZmNB6kU0x4xN0WEof48G4zQIOMbLUQ/ueMFb29L7lmAwJEAR83/44ATwJaziu2S19FOXv+a8780pLSISGDofabsuxEfgWUdQw9J1aEaP+K7SwfbPZF0lx0q9N7XBQhKIorYk2BJ8l+INTpklOifgBoTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mNiMrNNTmlVKt609iDPzf4Dsza60WFv1MD0HkzKPgR0=;
 b=PpPqFTDg27oq00r9KqLR4Qw9srrCG6/wFC049gVfYIv1P5m+EVy+RxJZ84PLbwEiohKG59ku2l9w7+O/5zfyd/wjXZNw8ZXPr3q4B1PX2Pd7+1orv8hqimQlr2YXXe/1d+MJfS8afgW29g5jQeE2f8qPMO8KHj7Lp7TUm1fJQgZYAf16MZXuIxcpcuazFlE2cQ5tH1auJw3xxGETfTMj6CgPcHuqVHKwDx/5gkeLbD/pQ2zaswZqLbNgpt7aYHKLNTFDqV4RQKkTH/KkzzkufbnEgt8sYQV1vQSM0wkCCwun+QS409Rri69GFt0/9ns/LLfsRWrsVBFW0Dc3BPE4Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24) by IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 15:51:39 +0000
Received: from BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2]) by BN9SPR01MB0003.namprd11.prod.outlook.com
 ([fe80::1f0f:df8:65c2:5ac2%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:51:39 +0000
Message-ID: <c4a183ea-44c0-448e-965b-dc7d9a008168@intel.com>
Date: Fri, 18 Dec 2026 15:51:36 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/9] examples/ipsec-secgw: destroy flows before
 security sessions
To: Bruce Richardson <bruce.richardson@intel.com>
CC: Anatoly Burakov <anatoly.burakov@intel.com>, <dev@dpdk.org>, Akhil Goyal
 <gakhil@marvell.com>
References: <cover.1797602093.git.anatoly.burakov@intel.com>
 <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
 <ayVExQzeA7EfEYlG@bricha3-mobl1.ger.corp.intel.com>
 <7334f65e-5ae9-4f7e-9b64-db218c95bb60@intel.com>
 <ayVULg6NtzsSkjnb@bricha3-mobl1.ger.corp.intel.com>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <ayVULg6NtzsSkjnb@bricha3-mobl1.ger.corp.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0262.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::27) To BN9SPR01MB0003.namprd11.prod.outlook.com
 (2603:10b6:408:104::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9SPR01MB0003:EE_|IA1PR11MB6195:EE_
X-MS-Office365-Filtering-Correlation-Id: 47f4562b-1c1e-49be-e490-08df5d1ecdba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|56012099006|22082099003|18002099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +UFsfsV9bZ943TGkZFD3nz4w9rKi8O94YDbTaygXCLn1GV9bn3OaQqrPzcPBjvvsrVqu2ckr9fPzS8GPAktUukuXIR/GkLJgQ9GpV7oVNFRm0iwYFrQ1cU8H4zKZZQjrrqtHFsVHzBtoi6CtqDizq+AO1j0zK8Fs0RjYaBBseyx4DSoM3vmWDBws6t6ZVciULfvF2hmgCZeLkYS71OWPIA758IKGedecHAdJUZZCxzsTz9J8Ivv4yTc9gwiIXEmDUQrORwRbHItw6K5HoxAxL76VX/QyDLkdMb5ZyenVxHCLqn2ziSRWQ5Z2XQTrbYrbo8I8XsvVcTmTaQI0P5nEvxS+oAkoRk1ynwWY9xEsZ9T9VCfyG7qfqKoL9XBFql6LRXfkJxw/lPg50A+v5S3S/9UD2SXJK7G/jQarIaAJBFCwmxcOLRLp55pB9Yi1BOijdXQ4VZ9dV57VBI/1wGJAnz/brvgxDs6JbyfjhB10egZpasmaK6kOm3pQWKKf4jDT8qVdQqLXELSW4w7AOYAmVrhPIZpww4qOxvVF6wOz/Ax0bc12QnhTUn2jEeFGcX4t/W4h9TWat0SygMuFFTqwiPInLHnDq4a+QPbYjjuY5qBYzrVFVwkBz5T3n9qo5RLKT1bim7u8Izz8GxTfZ0zbOP35fWiuFxu792qK9eLQqgc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9SPR01MB0003.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NnVaenZ5bFAzeGdQcFBmUUtuNzlvQnhuN05wSGNta1RrNlphS1pKWHhlS3Fz?=
 =?utf-8?B?bUtUYmN4Z3RoVHdKK1FoUXNFTWhPMlY4c2pCZGZJQTNUMnRIWTBiV2tocDJ1?=
 =?utf-8?B?N1B5YkhvS0FRRWJIYkwwOHdkWHU1WmR2bE9YUDZ0TTE4eVQrWHVLMGVXMGlD?=
 =?utf-8?B?b1IzMFI1eFphQnlPOHB5VkF2YUorbXZ2clB2VjNQaGpCYnlOTGdCQm91VVA0?=
 =?utf-8?B?cmVHNXg0ZVB1WEhrd2FIb0FkblBJNnY1eTh4SEdvSjM1OThVOFF5bFlMUTBP?=
 =?utf-8?B?eXBLUFFBc0tXVmFybkRnV2NNVlA4LytoZlZETnVSTkpmOE02aWV0bjcwdk56?=
 =?utf-8?B?UXZYRzJKMDRGNE1UeXFrMkJmTThGZmtUMVdmaFpIb0JQWUhiWmJmQnJVV3RO?=
 =?utf-8?B?OW5lYU9VZkpoVVJoM1FEOGJUVDZ6a1hoRk5UeHhtd1h4aHd6V2dXMS8xZVZ2?=
 =?utf-8?B?RURPaGdLVmx4RmUzTDFnZzBLNk5NeEpuOTdwUlNMektMZjFLUjZqVkFNWGxK?=
 =?utf-8?B?akN2anNnT3ZGYU9CZ3ZRN0doQnp0dUNqS1ZmMWdNZDBtUFBXVk5wR0k3OHpZ?=
 =?utf-8?B?NnJhQ0xxYVk5R01VdUhvNXZrYjBtZ1B6THNzL2VmZnBndGVwcm5rcWRVeGlj?=
 =?utf-8?B?QWJNU2xBYm0vRmVEcEJPRzFuTWhiNzBwMG1ERWhpWmdHNm5rcUtIL05VOFVX?=
 =?utf-8?B?bEpRSnovQmlKZWZZQ0pjNSttN0o2czRDM3lpekZDTDNRdWR3S2MyZDBEOE9s?=
 =?utf-8?B?ZmMyRmM0UzRwYnpqUnQvaWFnNm96clhGaW83c0YxMldvUmpjaDVlTnZsTmpX?=
 =?utf-8?B?Y2ttblhxcy9wSURlcEcxMEp4WWVVK2g4dndSMjJ4eDFvUS9VcjV3SlJGcE1w?=
 =?utf-8?B?eVdPZXJ4Ris3TitudDhaY3R0SWV3T0VuS3hmUnZ3TjUxUjR2c3lmaUJRRVhH?=
 =?utf-8?B?Wm1FczFJWEpZOHc4VTVjbElrelphNWRzekdzc09KVEZoR21kRmdEb01TTlJZ?=
 =?utf-8?B?d1VIeEtzQ09BZGNDbXdDOVVEd0NXVFBIV0ZPeVZmYytsK1R1VVdNTGpBbVQy?=
 =?utf-8?B?bTk2SlNVT0JWTnhjMDg4d3B0WGRGWVlhejAvR3hlQTZjSm5OQnJhMFo0Qldw?=
 =?utf-8?B?eENyVlo5a3YrTFRLOHkrZW5RWFZ3VVFzVGVYeGRQZGkvK01WU2h3QmNNVmFw?=
 =?utf-8?B?dVJUY2xZdnNtbk1yc1BJODd6VnVDOEdPakM2ODR4Ri8ramNJWDRibkQ0WDFF?=
 =?utf-8?B?ZW9KTk1IaS8rRjV1Y1liTSthVDFDZlJ5alYzNjFVS1lwNTZjVVRhMXQ2aU5p?=
 =?utf-8?B?ZWNuNXprZmx4L1NnT2gxRElYSHdYYjBTdGdIL1FzN3ZqZnpHbkI2Z3dhNWhI?=
 =?utf-8?B?cGhSSFR2OTcrbDVOays2eDZjZmpPeVVWcDUvMXRwaERZMUtGRlM1NE5USXpG?=
 =?utf-8?B?bEJDaTZmZ1pYSnN5TllpcXkxZjErKy9mNG9JNXJMbHczclQrSUtGY2ZvMGFo?=
 =?utf-8?B?MGdQeVdUa1NOaEgzMHZ6cEFmMFZ5Ty9aQTZ5Nnc0VVdJRVZZeE8zeS9QUTlt?=
 =?utf-8?B?QmJ3YjF4M01XY2pOK0VCT01aRjdtRWg1T3hGTVFpbHVjb0cyRHJmejlqVTFD?=
 =?utf-8?B?dWIrem5OSFptZFFiZVlJdWlUSFh0VmF0c2ZrWWxkaDZETFBubU1HRlZmbEJY?=
 =?utf-8?B?blMyUzhVTmFtRk0vbEsxVU5kY2xkdVFYMVdxWHd2TmhGZUdQQkhWd2ZEK0Zv?=
 =?utf-8?B?d0FrWTZwdnBkaFZpT2MwOC9Ea3BMQlphN3c3UlU5dHQzcnpqOG5PY2lYMGtJ?=
 =?utf-8?B?bTdQQXhGYnlJUmhpZi9jTmIrYmNZUVJPNWZkTHN6QkREd3lwemVYQTBneFY4?=
 =?utf-8?B?ekFKVDhsYjlvbGsvbzhHY3hyQk51V094QTNsMUhYWHdQRnZBRkFJT1VRUUlk?=
 =?utf-8?B?NWFDSTdvZGp5Wm02M0trelZWeDk5L1dFSDFHOEg5NGRBU2tpYjRTVWhlb1Zy?=
 =?utf-8?B?NDdHd3RHb3JFbDM1bmcreTNiVEk2dlZvWTZCaUpiRXQzdTF6N1FxNVNtdzUx?=
 =?utf-8?B?Vks1MlZSRTlBWkVXMnZlNnM2YTNjUWUrUVZlTmZqeUNWcGY1UW5Pc0h3Y1Mr?=
 =?utf-8?B?VDhlNGNCZGo5cHRJcGEzODB5YmFpYUNrWlZjQktLRUhUalZyaXRkK1VRSUo4?=
 =?utf-8?B?OVhZUkNLd2tpbmFNRHFzT0hvR2pJK1ROanRFRVE0QlBXdHBIRkRnVDNxTWpS?=
 =?utf-8?B?WWtNbVk0b0xyYStTMkRNV0pOR2JPeFNMd2thZEMzM0FTbDBmbkQzV1VZSU1t?=
 =?utf-8?B?V3RxZWlIUllqZ0JMcC9NL3J3dmVIVC81TVE0Z001dXh4azZaTk1DUT09?=
X-Exchange-RoutingPolicyChecked: Zi7zChMRWJ2elHjKWX2YVJx6Ju/rpSFuxWlFP3JSQ3whqs3oNnA63aeRaeGmQSSsMY1uLuRkJPEkJuLy6Kt3hj5qADEhS8+wa4jT0nH5Tw2FVghXJh2P2mXwzSOaP9vjELXpGFa+WXXwAbNY8fnywYvdyJmq8V7T+FvWkacggEQ4380zj6g+PLwtu8Yl65lEI0oPlCkvi7IBZ0FVCzVGk9de+cCEP0hIS1uiEtyeVvmbvPtcSlVTyJKOijo1gWkuUM4CtUJZYrhm3PI/x+7G5ECLEldc7vt8KzY7iKZvfDt5eVl8TzyqinSCit909QCZsVhShskp7cIxsKsU/Oweqg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 47f4562b-1c1e-49be-e490-08df5d1ecdba
X-MS-Exchange-CrossTenant-AuthSource: BN9SPR01MB0003.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:51:39.3378 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6NzvXWByLH/76hvj5vdcS8QGwCbKJ0RSVedPRM/5UD+Qxas3/ZjBgf0Yk+GwlTQxhelbewFOJ+kyVapZD1pwdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6195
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


On 18-Dec-26 3:41 PM, Bruce Richardson wrote:
> On Fri, Dec 18, 2026 at 03:37:33PM +0000, Radu Nicolau wrote:
>> On 18-Dec-26 2:35 PM, Bruce Richardson wrote:
>>> On Fri, Dec 18, 2026 at 01:55:55PM +0000, Anatoly Burakov wrote:
>>>> A flow with a SECURITY action still references its session during
>>>> teardown. Destroy the flow before freeing the session, and keep the
>>>> session if flow destruction fails so the reference remains valid.
>>>>
>>>> Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
>>>> ---
>>>>    examples/ipsec-secgw/ipsec-secgw.c | 13 +++++++++++++
>>>>    1 file changed, 13 insertions(+)
>>>>
>>> Is there any way this can be enforced in the libraries? While we can fix it
>>> in our application, we can't guarantee that end-user apps won't make the
>>> same mistake.
>> I don't think we can, IIRC flows and security sessions don't necessarily
>> have a 1:1 relationship, and they are created and destroyed independently.
> Should we/could we add a flow-reference-counter to sessions so that a
> session can know if it's being used by rte_flow rules? That should allow us
> to report an issue with trying to delete a referenced flow, while also not
> mandating a 1:1 relationship.
Yes, I think we can.
