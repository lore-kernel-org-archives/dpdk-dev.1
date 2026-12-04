Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEBE606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 08:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEaeodi9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4FFB8402DF;
	Fri,  4 Dec 2026 09:10:08 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id 801C8402AD
 for <dev@dpdk.org>; Fri,  4 Dec 2026 09:10:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796371807; x=1827907807;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cVI5sBnapdpVhbmShZVx1JT/tX+srGI4CnT0qq5MPaE=;
 b=IEaeodi9kOhOb+OlFfFhBv6f+zeTDdnuXqCaP1zs0fsO9d3H4yAjzEGL
 Yc2hZoaZntHwjMotKUCjo2MwYRGGU8/6xgxf0+NZ1bLGZubkbk4gRLsIq
 tSD1m5YUKIPQb7UxtfZjs0z9sUf5XHFiR8cwNXf5qWfrUyeRTNswP8ZMF
 F2qYkANRVC4dkW4x5ry42rduoshptDJSoh/0lXVnIb81wZZAbtuCJ8mWe
 pm8N+xTOjWgfmcd5c5P/oe6LkCzpKll3pvHfXsa6uPQ4Zo6B3wV2zwyEv
 cZJImKqctRiqKzV+t0Q166Y9HLZ27lPzkgh0bcK0rQ9DCtzIJx4Ve6ehl Q==;
X-CSE-ConnectionGUID: DImmXKtvTa+kEHve/C1k0g==
X-CSE-MsgGUID: fUsoMk1sQnmqjOgKS3FXog==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="57837"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="57837"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:10:05 -0800
X-CSE-ConnectionGUID: sFxT1dF/TV29zfzikhMAnQ==
X-CSE-MsgGUID: BJVweDXYR2Gkb4S3K7n4yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14146792"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:10:04 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:10:03 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 00:10:03 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.67) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:10:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZC7KCOgilsqwCEi1mf1xTtCEKNvYS0H++MkHPsC68ttOaAiojv4yuniydAVR0wfZ5OJKoAc+MXXXJ2wUl7QgOJGklpKScIjrroCcq7/1ttsS4NEkHHXMrnySRKaCAsLPYjYuc8xNRqxDeMLy9IrNtJYAMeja3xDJCyrwMczOMk5RRTOQEYDy9daw6W0xS3aIBiAjEtsi52KFDiXqZJXBQWN4NT4Px+XCPJ2D7BzEcyfiqIavPHkSKVQe6Wr4K9LAT/aTn3KdWwlaghnEoyOO2/cnYHf7r+Ff92dsUtOXAGTrU/5nlZ4PgInSCeoxkqeivbrD7tKfMMuk3AweXvoPww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ciExExBwgLU2N2/C1/BBs4AuxwQV9NM5YNcuZ/bPKm8=;
 b=fnv6wBvFCycaG6ZOuAHRl44GRB60ZVhI8PaJ1XDv0eWKoxsH+7Umwb5CQIoMNJ2C7Bekp6hD0WcY6ZqGiQFUPVN3jnX4ARMxBlfkIbz4Xm3cPKgQAoSHq6QsLJGe5SZVwejGHFQfP6eVC9pDspxDkv83zy5MNSUo+70NqEcupe4CAEANalEX4XsKxhyiT2dZJi/FoWMooXeZBEzkTV2V5Hv5AA6EGHshnkQ79MIMWtx4lwoiriAxCOCNBs9FSVh7d3uy/gXvgMNGCF5e2GYjf+/RquMWIlQwWOv6HG0XqzlfjZjX23y1NJKhD8T9CKSY9rhOTdWuRjO0U/dB9XCqJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11)
 by DS0PR11MB7310.namprd11.prod.outlook.com (2603:10b6:8:11d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 08:09:53 +0000
Received: from PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954]) by PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954%4]) with mapi id 15.21.0662.001; Fri, 4 Dec 2026
 08:09:52 +0000
Message-ID: <a320769a-92ca-4e8e-a6d0-593444dff908@intel.com>
Date: Fri, 4 Dec 2026 13:39:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/6] net/iavf/base: add VF Earliest TxTime First
 offload register
To: Soumyadeep Hore <soumyadeep.hore@intel.com>, <dev@dpdk.org>,
 <bruce.richardson@intel.com>, <aman.deep.singh@intel.com>
CC: <dawid.wesierski@intel.com>, <manoj.kumar.subbarao@intel.com>, "Paul
 Greenwalt" <paul.greenwalt@intel.com>, <vladimir.medvedkin@intel.com>
References: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
 <20261202125739.3662552-4-soumyadeep.hore@intel.com>
Content-Language: en-US
From: "Kumar, Rajesh" <rajesh3.kumar@intel.com>
In-Reply-To: <20261202125739.3662552-4-soumyadeep.hore@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0080.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::7) To PH0PR11MB7563.namprd11.prod.outlook.com
 (2603:10b6:510:286::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7563:EE_|DS0PR11MB7310:EE_
X-MS-Office365-Filtering-Correlation-Id: 34f9409a-cbd8-4e0c-dc0f-08df51ddf969
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: qbKGJURuHHIPvnszszEplhRlT1q7wekWZjRVeoQLOxn6AgB1FI7/h5Uha90jVO2pekEz5nARpFZNm7afj0GqpKlZ/txzL1v6ShdUQpqG7h9lz9cGpvrmUBoKmAirxt7eCUCPQi6U2Q2jrRwVK8OWpzT7e1ba2FuUj+DsYa+D7MNhwsAsmsnCeWkrDTd7HXnkte9MZAFlT5xMDWft/yuND7lAgS8sKzT8jcWK5zuHkOEnq3MX5L74B11U8oewBtMuZWioGGqVL22xdlfSB1rayU8l8EMpkDOI45RONbkGvJYjyBwS9I2d4qT3MEBkLDugsY13tJuj+UfdYzqeoazv2n7rtr/bH24+BmdYB+a2iE9k0R6GYXFQzLa26ay9vnnH9i+rblUStdlWfyTUVU+NRilZtkqPP5EoGIt0SqCgAM0JkKkRNVE48P6QhC1/43muAwNPnEFwQqbOii8WPpcDzw8eCMUrbgNgI/lllaT29LoLiI+4UTz95LunHIrWIhTd+FkLwMUZ8hObdDyLLShNklUI3194aMmK4l7stKNx57kRGu4OemFUMkQ4k9/yfUDxWglozUp9ESlmYvfWJbHqmqiVY0X0l58Bzi04V39/OibKTe01CsjeWktkifYaa2pNIuWDo/b+zx/nPjZKuNpu10kQwIMprmh5/Uki3YkvBkM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7563.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d1JrTGlRSGpNdEw0blRJeTd2cEYxSEFnRStIcjZyYzk2aHcxZ3FNa05PSGZt?=
 =?utf-8?B?dTJQOTl4WlBmdWdOTnQzdXErZ3RmUWpNRVVhZEUzbWE2WStqZkl0QVpNZHFZ?=
 =?utf-8?B?c0pRdHFjamVFSk9FWlVWVEp0RHlveUZQZzdhT2dZOFJ5eXJOYXVMK1R4cFdT?=
 =?utf-8?B?dDE5Z1FOeVMvc2E4aStLMzdTUFhBQlhielltaDRZb2tDNzRnWWc0UWxKc0di?=
 =?utf-8?B?R0lKT2RCSVY2czViYUpLN2NpZWkxbDQrTFdCTm96V0pGUE5EOHErQlJLWUsv?=
 =?utf-8?B?N3Yzcjk4Vm5qL0RjTWF3a3ljdEhOay85ZHFuYURZRFVRVEhsMkpzbzZab1Vw?=
 =?utf-8?B?ZjErZ0EyRTRYWk9hK3gxeHBtSlJPVWJ0UFJpMWJaM0RxQXhTSlk0amNpbnM0?=
 =?utf-8?B?Y2RaRTgvNFcwS2pWZ2d1dTZGQVZDSU9IWnlGSzFyQkxKbzN4VXFiN2tEQnha?=
 =?utf-8?B?d3AzbWJBOWwyVGlJZ052R3o3MDRJYjArV0xweGJick55M3NDci83ZE9wdi9T?=
 =?utf-8?B?TmVMbkpYT0hWV1NaOWFFN2dZU01rRXV3dGZXc212aERkSTNGNXRXUzNmcG96?=
 =?utf-8?B?U09adFpPYjdrUmk4a3NoZjZDQlNUc2l0cDJJWVo4dHR5OW0vMFZ4S01hYXRy?=
 =?utf-8?B?SDgwTjltZW5CWkZEMXZ5Z2h2Q25XcldSS0l1UUg2Vnk4QloxeThvcVdVYTVP?=
 =?utf-8?B?UG45a2dqSHlaenE0TXE1RzdzYytlNW5FbW4vVG1HYWdOTitWeFB4ZGp5bnQx?=
 =?utf-8?B?Z1VObTVSQml2ak9CSVZUVlRpZ05PSXNDU1lsWmQ3UEFwMXpWc3FiQ2JzSnlq?=
 =?utf-8?B?MkUwK0t4Z0lnbG1PMUNvV0t3aFlRd1dKdVE3VDFxTjkrSGlST0p4aDFBdk03?=
 =?utf-8?B?Nnl3eFBhaU40MnhqN3dhdys0QW56UmxpY0VtbGQvMGY5Zk5NeG9jTTRhUUlP?=
 =?utf-8?B?cmRYZndoN08vK3pQemFMNFR4Rlcxd1V3REZEMjE4NUgvb0pPYkswUDhVMmx0?=
 =?utf-8?B?YUd5RjY1Njk3a1MvenhGQVN5NVZnbXdOYnpKd3p1OTVtSUZBTm5acmEwaXZL?=
 =?utf-8?B?di9kazZJMG1NeE9KdmJja0UzZnBaOE1IRUxpVkd0OStub3dpSXFJY1oxSjYz?=
 =?utf-8?B?NEJvVFpOeVhzMDVCZVBNRW94WVEwYmJpWVZ4V3FFcjZWcFh1NTZFRTB4QmxZ?=
 =?utf-8?B?Q0N4WjZXY2pVSGdsNEkvT3F4NTBaeHNFT3hyNFluVEdXWUFtQnNRT3NITU1q?=
 =?utf-8?B?NU9oV2ljR21DRHFRRnFua2NyYUZGWjlDNWczQ3ovMXBIOURyVWdJYUhUVjdm?=
 =?utf-8?B?S2ZlYjdWQTZ6YnlvZ1hUN0Q1a0E3MlVQRG1qYXlYcXhxYUNhc0VLVkZ0QVVh?=
 =?utf-8?B?eWdNSDl0Q0Q0aVVXT1dFcDVDODlQb0h2RlZ1WUM3Kzh1TWowU3FCOU4rZmpT?=
 =?utf-8?B?YTVpL0hCM01IcXhuTjQxUzJYSTFpcTZZK1pHaCtvZFR1NVFqaUcvaTFZZDlk?=
 =?utf-8?B?Zmt2ZWkrQ0ZsOTJxOVg1c0NEK2J2eHVObjJYcjlIQjB6a0lnYkNNUHNKWXFy?=
 =?utf-8?B?cU04c2ZtMmNPMlJkRG4vcS90UmNTamkrQU9yWlVvTzlPQUpnRlVPdENvaHNB?=
 =?utf-8?B?TkQramNlcVJxNGwvWjhmU3V5ZEZCZjRHbk5zcGROc1FpV09aQ2xZclA1R2ZZ?=
 =?utf-8?B?QmJKZFAvRmpwWGo5d09YM2ZWUmNEZ3BRd0E5ZlV1aTA1UWpWZU10NTVOY2ZH?=
 =?utf-8?B?OHdDcGdKYVRYcHRrUXg2MzBFNStROXFSUDhLbTRHN3g2NEJPMHNyMWUzVjdD?=
 =?utf-8?B?Sk1ub2JNVkdlQ2ZsQnYzc1pmSkp4VmZURm5RTU0vN3JOWktjZ2NBdHhaY2xl?=
 =?utf-8?B?ZGhSS3R2ZU92Qi9lYmZ6L0Q0NmhFeDQ0TFdKNDFpZmxrZ2NnMTlRaENoZk1E?=
 =?utf-8?B?OThrL3dhU21qM3ZGRzFNS2g2MXFtSE9YMzVRZkRpcVNEUUk4ZVhTbmZHNkt4?=
 =?utf-8?B?aUF1NXRSRTRvYjEvYjVoVFJTbWhGSEdPbjFGUVRzZitTVXdZdmlOOUtyYk9M?=
 =?utf-8?B?NlQ0QXVleUZ0M3VDNS9EZzRlUm5mMzZaM3BmcUZkNUhaaWd5Y3NKVThCMXda?=
 =?utf-8?B?SkFrUGxXRzJDUHhaeldpSm9BcWVNQUVrYWY0SnRQS3ZSYmI1VVpFSTNDUXRH?=
 =?utf-8?B?UDJ3NisvT2RpQTRCNUltK0swZFJwWTlWUmErL29CQkgxQ3dablhMQkh2Q2NX?=
 =?utf-8?B?cUc4WnpONUY3b2k4MmcwZE5PN25oWE8vRmpIL3hIMm5URE80YjIwZzZkQ1lp?=
 =?utf-8?B?VDdOWlBVYWlDNzVtMlhqbW83TWdibGhiczgraSszNDFmZGJvVGl4Zz09?=
X-Exchange-RoutingPolicyChecked: FvOx7es6ZABSS28U5gywrMmLDRdJ/g8+v9VbBVS2q/DQx3a6x+9YR00D/M0kerSeU8hrI2JG24w7/ox6cRqCmifnquBc9bjd7cf7ZNH0z/VUbPOll/irWIjGB1jX7J1dn/9Zzh8qqA7vhFUdG09slM+jm/0UO3TiYDOB+rFcFJ1Wk0ka7oTHliuJ5c3lIIgMw183eScb/eYD/ag5uI3Ag9te/A/StIGfppRuKGPcAyyMYq6GsvXVxOE1o1LrMpcxmUMJFEF8oN0UjRIXjGNAhL6jeuMEvvNFDwY/4idZbUL+9+osHIpF4Ic3N+Quala7cxUVGpDoG+uUtL7rHoxntw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 34f9409a-cbd8-4e0c-dc0f-08df51ddf969
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7563.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:09:52.7618 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4YBDkSwpMRJkBwCw53QRFwGmD6G3sM6Bpjb3AMVIjFzYN+C5kg+IeZsi/QgORKc0ZdP7GS+PEKo6ZFbfSBUU1Q==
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
> Add the timestamp ring doorbell register IAVF_GLQTX_TXTIME_DBELL_LSB and
> the Tx time stamp descriptor struct iavf_ts_desc.
>
> Signed-off-by: Paul Greenwalt <paul.greenwalt@intel.com>
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---
>   drivers/net/intel/iavf/base/iavf_register.h | 1 +
>   drivers/net/intel/iavf/base/iavf_type.h     | 5 +++++
>   2 files changed, 6 insertions(+)
>
> diff --git a/drivers/net/intel/iavf/base/iavf_register.h b/drivers/net/intel/iavf/base/iavf_register.h
> index 96df411e06..1ca5110c6a 100644
> --- a/drivers/net/intel/iavf/base/iavf_register.h
> +++ b/drivers/net/intel/iavf/base/iavf_register.h
> @@ -83,6 +83,7 @@
>   #define IAVF_VFINT_STAT_CTL01                      0x00005400 /* Reset: CORER */
>   #define IAVF_QRX_TAIL1(_Q)        (0x00002000 + ((_Q) * 4)) /* _i=0...15 */ /* Reset: CORER */
>   #define IAVF_QTX_TAIL1(_Q)        (0x00000000 + ((_Q) * 4)) /* _i=0...15 */ /* Reset: PFR */
> +#define IAVF_GLQTX_TXTIME_DBELL_LSB(_Q) (0x0000D000 + ((_Q) * 8)) /* _Q=0...255 */ /* Reset: PFR */
>   #define IAVF_VFQF_HENA(_i)             (0x0000C400 + ((_i) * 4)) /* _i=0...1 */ /* Reset: CORER */
>   #define IAVF_VFQF_HKEY(_i)         (0x0000CC00 + ((_i) * 4)) /* _i=0...12 */ /* Reset: CORER */
>   #define IAVF_VFQF_HKEY_MAX_INDEX   12
> diff --git a/drivers/net/intel/iavf/base/iavf_type.h b/drivers/net/intel/iavf/base/iavf_type.h
> index b7d7027b9d..1597a49150 100644
> --- a/drivers/net/intel/iavf/base/iavf_type.h
> +++ b/drivers/net/intel/iavf/base/iavf_type.h
> @@ -713,6 +713,11 @@ enum iavf_rx_prog_status_desc_error_bits {
>   #define IAVF_FOUR_BIT_MASK	0xF
>   #define IAVF_EIGHTEEN_BIT_MASK	0x3FFFF
>   
> +/* Tx time stamp descriptor */
> +struct iavf_ts_desc {
> +	__le32 tx_desc_idx_tstamp;
> +};
> +
>   /* TX Descriptor */
>   struct iavf_tx_desc {
>   	__le64 buffer_addr; /* Address of descriptor's data buf */
