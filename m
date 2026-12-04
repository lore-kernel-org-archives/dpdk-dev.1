Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE72606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 08:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aoMMRc1a
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B8379402DF;
	Fri,  4 Dec 2026 09:07:30 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by mails.dpdk.org (Postfix) with ESMTPS id EF877402AD
 for <dev@dpdk.org>; Fri,  4 Dec 2026 09:07:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796371649; x=1827907649;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=UUY8h03qN/Q3lMWxZv5w31KrLB2/ea0hJT9FEK90o+w=;
 b=aoMMRc1asjLYD6zLkROf3cKRigPWZ8H5dtUSDEeDsyfgbL5seI5hAjN+
 LPEKQLrLKiDDMXt2hew3bn7n9RJvBBtlKhQLUlNxoYZwbNKqedhBJM8Lr
 30vooxapcvSydZEkkY7Of8ZxrkEF8eogzRGiFJwe67rZuw+0U95g+d9Ia
 sjbTg4fxlolieVAM5bGKsoJcpPEa/fH8qC4orkfPkgH+XdSn9oeG7IwaL
 vPGebiveAl1OjlUKoZPWOMlJ44ed55ft9Gu5Y3xRDODekjfdOvT35OUdp
 6K3/zwHgz28Rpy0hf2E0k4UtHdupTt0YTJLgS5/OfBD2HsmBFZU/Y4E3b A==;
X-CSE-ConnectionGUID: UQILsAwsSMmcwU1ZpEBqZQ==
X-CSE-MsgGUID: 2Q/ozp5dTxiuaKEnydsnUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5265195"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5265195"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:07:26 -0800
X-CSE-ConnectionGUID: jwpP84bxTCSSiY4rMfp7TA==
X-CSE-MsgGUID: zGCBNdA9Qg+zXBs4DVZ/tQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14593179"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:07:26 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:07:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 00:07:25 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.35) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:07:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ehrY0pJw5GvtMXDkf1uAb1UxDXLzR82SXn+seNlXcZOqJjPsu07wN2i6GwYn2DNiCVHIgL8d8ygNvxodgZTGKBixQaZk1XfUTJauL/S4YIpU9DNWI8y5pC6P3eP+gPL+AxLdcVz1bgC7id4HBlG62Wmq78K1wWM+ALz7ZaeEAY8h7WcYDpDTNrNGT0ymkP/yXhhdsNpJsDPxwM1NeIi3vtNVH61jf2dcvEM6S6fPDXcKB9biqbu8m84gcTtfk1F5TijuJt6qhJA1QXD4+QoEySerGigXBf5hKAOVS1TYHgM4BZpHHuYF0behmroquBiOdF19Ojwod5Rlcrmq3E20tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UUY8h03qN/Q3lMWxZv5w31KrLB2/ea0hJT9FEK90o+w=;
 b=sZeiC4P/5us3N9g416c8jlvBC3J/lef6Ms6WkFtgko6a++HpHBZLsr8tJvZhUQlvIHWCPsnelokXSuRdc6abXIOdne2ZclVedae3gF1NSjT7PL8fykDAESY3ykGh/mrMv93pxeodL4ECkD0TtPxFf9NTjHzUGEXCPgA/QlmRGYNaO16lbDWCiBlrMnFtmTgqKwJLMNNg4IL1obaAJ2znXa+ARb0IWFJyqllwOYdl4devc9BtPlJChpGDpFJ/QXM+o3AOoI1b2fG+dBVBq2yrGaGw+YAtMwW9WvsXL1eibdHndoFSWRdcfwtkWLTfjs2MqtOBoxzLGjOQjwkCePKNUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11)
 by DS0PR11MB7310.namprd11.prod.outlook.com (2603:10b6:8:11d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 08:07:22 +0000
Received: from PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954]) by PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954%4]) with mapi id 15.21.0662.001; Fri, 4 Dec 2026
 08:07:22 +0000
Message-ID: <91baf15d-1faf-49cf-aafa-a6a69e23af30@intel.com>
Date: Fri, 4 Dec 2026 13:37:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 6/6] doc: add iavf Earliest TxTime First offload
To: Soumyadeep Hore <soumyadeep.hore@intel.com>, <dev@dpdk.org>,
 <bruce.richardson@intel.com>, <aman.deep.singh@intel.com>
CC: <dawid.wesierski@intel.com>, <manoj.kumar.subbarao@intel.com>,
 <vladimir.medvedkin@intel.com>
References: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
 <20261202125739.3662552-7-soumyadeep.hore@intel.com>
Content-Language: en-US
From: "Kumar, Rajesh" <rajesh3.kumar@intel.com>
In-Reply-To: <20261202125739.3662552-7-soumyadeep.hore@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0265.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::10) To PH0PR11MB7563.namprd11.prod.outlook.com
 (2603:10b6:510:286::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7563:EE_|DS0PR11MB7310:EE_
X-MS-Office365-Filtering-Correlation-Id: c904bbb4-af79-4b53-4b7c-08df51dd9fc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|261021135927099003|10067099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: 9xK39TkMUb3rki+ucj+XNg97kMNqihptKdht8xVOWGXiDOkB11OVNV/cIsAzbd8Gr82g6zcfFOtxmvPT0yHzwzK3ygXs/yn3iGH2BkRw4Uf5Qt/z8+Xvp++xEkSJ6BwfSIii/6Dj64eyYlgvxijKR3huEilZO83R4Xo9VqadAMqtRq9epVy+4j9BtUrf/MT4IMJ444/JqMPXGyhnYjNILe7lYIhsoHljwq0mJhgs6PfLlerUhNo3QeFUy60+yETGj96Qr4uqzYqDSQzU/Fv6Q/6aGDFVYoS6qUz6si7uP3QHleVfIc8GPibFKMlfLePG4ZdFW5DDMZIVULjxHMd2KzZmV2E5xjw783b9h0ie1nZuP1WaNxNCKeWOSSZUYlY/9ENYSLwjMC2eTeh4WfWsLO3rSfI/DpbVcrDkOMsJpKhQdv4Yn1UraXxRrmC9BFEn6ytdp5KsJxeRvslRO/Q1woSb6ND8lvAjoiVrGrrxi68fzPzyt9jUGuI2yNVft+oP190w/ZBi8koqtK6qz/U0tFAzU4rSd9CIaxavZRWBMOMJDzeMcSMjvvsRj/T0b+3k0Eo+OjFQXQtfdcrQv7oG1nuKW848TjodfJJLTTf8KHs1R5FOAyZ4NvLJ6iiiowgTbCXtx7qtPJ9J1Z/cBFA5E3AnSqf1uuQu+RaHknkGdcY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7563.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021135927099003)(10067099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SFZaaW9aVzlUODdablE5MDBhWFRwSzFQRExDb1V4SFhZaWs1eEVJTUJXMSsv?=
 =?utf-8?B?T0ZYSXRWZEc2bEtaZnpNUzg5ano3Z2JCNHl0bFVSNkJCcWVEeXMwTjYyTFdD?=
 =?utf-8?B?K0pKb3JaSDlxVHZ5YnpFTzZIL1RHM3QveHpGcDhkRzRYajlSUmlnTk5WOFIv?=
 =?utf-8?B?ZTJ6L3dCVFZvd0h3T2F3QmFmREtQc3gydmhGMEtmUXd0Z2lEOHlsUlM3NCs1?=
 =?utf-8?B?Q2tHY3hKYjRTM0ZoNkFwNWdmQkc3TXpKa04xR0RqQUY2Q3lnZUhyVlhKeTc0?=
 =?utf-8?B?elloWUlNbmZtZS9TT292bU92b1BoaVFMVWVub09WeFA2UXF6eDJSVld0d05x?=
 =?utf-8?B?Q2ZoRTVnTFN4dGNsRVp3eWJtUGpGc2Fpa2xXOUdLemk3ZFdDVHBSUUx3eE4x?=
 =?utf-8?B?cmNadzExTFcrZEJmQW9sR2JyYWszSTdic1ZoS2NsY3NGU3NsOWVxSG9XZ3Fn?=
 =?utf-8?B?aVBGcFo5RndrRWV5L1lsODNsMXdNOFBaeU1OdXB2S1lqWmkydkF3Wno1bmFm?=
 =?utf-8?B?S1VrZ1l6amUrWHNKSUJhR1IzMkU2bWJTRm1uVU1ZWU9ZQVdmcjgxZmZoUDdQ?=
 =?utf-8?B?SEJSVjBUKzMxaS9Ma2lHbjBuVnBzSzR0eXNOOVQvNFFDdjhYays4UTdOZEJZ?=
 =?utf-8?B?bXkyYjUxYmNncUg4TURoOEZLWnVzZWdQSWV0MmdIQUJjYlkyWk9sdjBPaTFL?=
 =?utf-8?B?RHNjQ1NhcGw4dWZ5WitocTdWQnNpMUVvZXg2R3FpWHdxZ0Z6b25xR3Y0QVM4?=
 =?utf-8?B?aHZFMzZoWERid3gzYzJtb05qSmRSZlVCTUxDb2RQTnhHalQxV2g1ZWdOaUFN?=
 =?utf-8?B?aXdYNmdmNDhoVTBLMExGMXlhZnM1Sm9uQjhFamhWMEdJZDhDcWUxK1hlOURr?=
 =?utf-8?B?dG5wTElCc3JMOFd6SlpGZmlma1p0MDFYcm1Mblh3R2h3MEJHeDUxdWVFWmd5?=
 =?utf-8?B?azk4eUVjOEc5bU4yMHk4RDRTeWVpSFl0cFR6ZjdtczVBYXcxaFV4NFRFaHBj?=
 =?utf-8?B?VFAzUW9HaEg0NzgrUDRrM2ZZcDI4TmdJcnFJblJpRzNXdy94ajE3V1hLbGVP?=
 =?utf-8?B?NXBPSEVzcUx0bWlVTkZMQlhBYXJjT3M3NEQwWFB2bDhZUkhyVzY3UzFtdnRX?=
 =?utf-8?B?Y2FaUC9jaXFmb1pMcXpQMnNQS3kyNDZCSGgvY21mRkIrZXdYWlovcW9QS290?=
 =?utf-8?B?bDcwVm1oMzhzY0FaTnRodkZjaWJKejI0YitHbEQ2WjI4LzVGbk1LcWlMMXI2?=
 =?utf-8?B?VDY4ZE5VMlVkcHZHeVltTlp0T0NlYzJzcXhlR2l2S0pIcWE3QmFrby9wdWhh?=
 =?utf-8?B?TnY5N3ZzUE5BVUVvREw2MDA3UnJ3UkVHcW5oSVJaMm5tMU9zeEUxR3NKODlI?=
 =?utf-8?B?ZEh1UEZURHMyOHZIYXBsRkt0M0lzYkprejhjU1N0bmRZN1ErVHMzTkNQTk03?=
 =?utf-8?B?bHEyTjJyNXFFLzJPQWV6U3Uxa2UxQ0VycVM5Ui9NcjdYQWpKb0N5bGZGVzFa?=
 =?utf-8?B?SS84VVZVZksvRDBScnlYMmNzTXFlcFQwbWp4WGpablVtRFh5UkNOaWZTcFNN?=
 =?utf-8?B?MUVlTVNkN3ZCMlFFZEUzTEN2R3AwbmVKaitENUI2U3E0M0w0dENvQjZUR0sx?=
 =?utf-8?B?L3pTM1VQcmViU01kRDFocjB3WFpZbUdaN00xeDhRUVo2SDBNK1MzKzArRXZi?=
 =?utf-8?B?WnpZQkdDcFVtT3ArRE5kMU9LWThzMmUvYkxGTm4zc3Q2NkpldXZHaEloUG1L?=
 =?utf-8?B?aE1QR25VS3pEZ3gwZWd0ZFlyelg1RlVjeWJJR1JmUmRqT1hnTm10M2xZQUQv?=
 =?utf-8?B?RERSa20vMnZlWWNRcXZPZXY3K1VCNnhOUllBNHRkVEp4bGN5dm5SNkQ0R0tm?=
 =?utf-8?B?TWFrSVJFV0JueE9xcVdNb093VDNaRHhwdTlFZ1FWeHd2SlhadllxWkI0c3dP?=
 =?utf-8?B?a2VoYitNSW1zRzZQQ09sNjEwa1BsTjR3YVcxVmR1VlN4b1Nialo1Uzl4M1RY?=
 =?utf-8?B?RUpQL3RaaTlUUkM4ZXFCeWRTd1VlTFl0WSs2cFNwYTNrWXNYNUhWNVdkeGhH?=
 =?utf-8?B?Q0I0bi9Fa2hPNU13N1Z3c3ZQNlRwS1dYaVp1bHFWMER0Y3NTTE5SQkd4WHZy?=
 =?utf-8?B?ZnRmVzdKRWxVNGxWTXQ1Uy9JMHBzMFJON25rNDRqaUVYUHBzVlZvYStrZUky?=
 =?utf-8?B?emlLN0RSUjZFK01WYTkrR1JRL2FWVm94TVVOUUpkdjZZWVdUTjQ4UUNVUm50?=
 =?utf-8?B?bmJIRzY1b2MzUENGbnhUTUtGNTQ5WUNDc05lZThURTc0OGt4UWVEQlhWdEdj?=
 =?utf-8?B?R0ZJSVN0ZCttdEZHTlhkaEF0UmVJSFBIbEtmSlpSRkFsWXk1K0FZZz09?=
X-Exchange-RoutingPolicyChecked: hT0t8W9NpB/6ehvHoT1Fd9RSuOtejFFGgtULYwcFeWZbPLI+QS/nOdIYfh2P7jmkQup8qzLHUmfJzrHBIqqvajbdJ3Gth/hvqtNRz2nMTs91uPVNV4l8QwUDBIF5Q7fcBGZTCkJGkRqxakc//Gp+XUdo3vJtIiR1qgMPmAVduiOIFP9qfSy4ugN5LI3pSaoBGZFxXshcConYd1wGUaf0voXmSIDTqNzhyTM9KApc+iFW+GSm08iUXhLXTBPhLaUN7XEYEXwklmOlhbVDxALPk8Sx/24EcOQA33SZr/4dd+Scw3OwkBLuxJoOfnfbxBoVBr24Phx/JJkszYDywaoq4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: c904bbb4-af79-4b53-4b7c-08df51dd9fc5
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7563.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:07:22.3518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 736BB5t5qxQl46tD/6qB4LCwHXjQa0SG4wdndwIEzRYlHStAXCz4gnVX0Bqz3B3u8Fq1HLbmykNK70Y1S/gr0g==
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
> Document the Earliest TxTime First (ETF) offload, also known as Tx packet
> pacing, in the Intel VF guide and add a release note entry.
>
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---
>   doc/guides/nics/intel_vf.rst           | 35 ++++++++++++++++++++++++++
>   doc/guides/rel_notes/release_27_03.rst |  6 +++++
>   2 files changed, 41 insertions(+)
>
> diff --git a/doc/guides/nics/intel_vf.rst b/doc/guides/nics/intel_vf.rst
> index 51e1f49607..f3946becc8 100644
> --- a/doc/guides/nics/intel_vf.rst
> +++ b/doc/guides/nics/intel_vf.rst
> @@ -681,6 +681,41 @@ Inline IPsec Support
>       documentation.
>   
>   
> +Tx Packet Pacing
> +----------------
> +
> +Earliest TxTime First (ETF), also known as Tx packet pacing, allows the
> +application to request a per-packet transmit time, with hardware enforcing
> +the scheduled transmit time. This feature is currently supported only on
> +E830 adapters, and the PF must advertise the ``VIRTCHNL_VF_OFFLOAD_TXTIME``
> +capability.
> +
> +The offload is enabled per Tx queue through the
> +``RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP`` offload flag. When enabled, a
> +timestamp ring is allocated alongside the Tx descriptor ring, and the
> +per-packet transmit time is taken from the dynamic mbuf Tx timestamp field
> +(registered with ``rte_mbuf_dyn_tx_timestamp_register()``). The DPDK library
> +must be built with PTP support enabled.
> +
> +For example, to deliver timestamps internally in ``testpmd`` the initial
> +time is fetched using ``rte_eth_read_clock()`` and the ``set txtimes``
> +command provides the inter-burst and intra-burst time intervals in
> +nanoseconds::
> +
> +    dpdk-testpmd -a 0000:xx:xx.x -- -i --tx-offloads=0x200000
> +    set fwd txonly
> +    set txtimes <inter_burst>,<intra_burst>
> +    start
> +
> +The hardware can schedule a packet at most about 33 ms ahead.
> +Packets with a launch time more than 30 ms in the future
> +are sent 30 ms after they are queued,
> +and packets without a launch time are sent immediately.
> +The VF estimates the device time from the last PHC read,
> +so applications should read the clock with ``rte_eth_read_clock()``
> +before scheduling packets.
> +
> +
>   Diagnostic Utilities
>   --------------------
>   
> diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
> index a91813faca..d933fcea9f 100644
> --- a/doc/guides/rel_notes/release_27_03.rst
> +++ b/doc/guides/rel_notes/release_27_03.rst
> @@ -55,6 +55,12 @@ New Features
>        Also, make sure to start the actual text at the margin.
>        =======================================================
>   
> +* **Updated Intel iavf driver.**
> +
> +  * Added Earliest TxTime First (ETF) offload, also known as Tx packet pacing,
> +    advertised as ``RTE_ETH_TX_OFFLOAD_SEND_ON_TIMESTAMP`` and available on
> +    E830 adapters.
> +
>   
>   Removed Items
>   -------------
