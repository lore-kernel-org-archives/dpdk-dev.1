Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A98E606A336
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 10:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aYjaIUN+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3AFDE402A7;
	Thu,  3 Dec 2026 11:04:11 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 282394028B
 for <dev@dpdk.org>; Thu,  3 Dec 2026 11:04:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796292249; x=1827828249;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Z12nPnK7VmYjLIH87zMojF2X09yzIro+JMvf0q5PATs=;
 b=aYjaIUN+S6ZwVRmTG/nk5mvS4QDa4MJKzK96FRQ2idP9Dq2fvcfNdssM
 z1sA1TVyrALVoPLEIYfghisWj9ZNetwJeCDPhBMFo4uKfxStRCA8bYA5Q
 rVX/HrIso9pcLDwEY5cy3UJB0TfAlMLcJRnl03OJWR0RbQqjuCOCMImha
 yYZfVO1JSFL81IwpQaPtt298op9Zgmrl04VDXCBfocVPazHrAj0CZDViH
 w6tmB2MoOYZ3I3jyK536Z7pvahCoRMEcvXDlGqHCG4UHLYGwZ4ki7FS4V
 1tCcKBIv4ssQJCXxBuNsPFV2fLTSkAivpOBpgDmDudIYNrYDWC9JzNrH/ Q==;
X-CSE-ConnectionGUID: QgJonfErQ72AHhosTmB45Q==
X-CSE-MsgGUID: tof3Y6q4TcKgDhSwDvkmFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5257151"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5257151"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:03:25 -0800
X-CSE-ConnectionGUID: R833oPjTTWiyytqyzJcivg==
X-CSE-MsgGUID: QCIu3dr3Q5G+OPES1A5MdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13706138"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:03:26 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 02:03:25 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 02:03:25 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 02:03:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oSE2nzllCxtwu1j2xYm9vkchnuRoSDjXlkCZ4+HR6tsHzvw7oHnRyUsYPcymtjAFOuPXgBbLfHru7/rJ+1aeVYCVZVbd5hkjOXP2B7uOBr01W1yHSIiKqXzyN6usTiEN2dGpeLw1ZMGy8KpPctrlrHtXNmirKFomZQNEgtxivSKGbHyKy1JBG3puitQlyaxI46UaKUtVgnqfA01BcYcCtoOhLLkrWiT/EkjUeXqEExf99By2AAupPs7K7AVg0Zf+Hb9r6hg/hPfcCUGDHdqTSTkDKIvu3pyu774VNVxwN0ogyrYeeQCoTHvD2NizOR6kz8W0u4x5vNu0Dzm5luOCgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z12nPnK7VmYjLIH87zMojF2X09yzIro+JMvf0q5PATs=;
 b=la0iW2EFkDjSrVUZFTK8O9N1ehoHCLGO/SxXMSRqGVl2uI5hya+7jZ5Xb2d14Lo40M9NABYy6z2pNjvUskZxDCOz4Wvfk5o54OUysj7rHC2sRuP+acqFbVYzvvitPPnRGn8yjeZ4SQkTYzODwue8WGXE3FGPD51S5WpipiONTtxkVca5uRNmU6s1lJZ8/i3MyzDVYJ9/GQwGzedtyXmsCgFnkRfta9B7qWb6nqyugxcTmwXh4VfOyqLPAlw6B71UGIg2utLpVSF+YiXl2jfijtC+MXK2ieTmtFfjdDnYT6+V8D11VjMKJFitGRt8e/4d5pos1bSpDWmrBUg7CZHZtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM8PR11MB5653.namprd11.prod.outlook.com (2603:10b6:8:25::8) by
 IA1PR11MB6322.namprd11.prod.outlook.com (2603:10b6:208:38a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 10:03:21 +0000
Received: from DM8PR11MB5653.namprd11.prod.outlook.com
 ([fe80::74e3:c0eb:29ee:fffa]) by DM8PR11MB5653.namprd11.prod.outlook.com
 ([fe80::74e3:c0eb:29ee:fffa%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 10:03:20 +0000
Message-ID: <55204a83-2ea0-4e12-82c8-c161596ee072@intel.com>
Date: Thu, 3 Dec 2026 10:03:16 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/4] crypto/ipsec_mb: add support for IPsecMB 3.0
To: Kevin Traynor <ktraynor@redhat.com>, <dev@dpdk.org>, Kai Ji
 <kai.ji@intel.com>
CC: <marcel.d.cornu@intel.com>, Pablo de Lara
 <pablo.de.lara.guarch@intel.com>, David Marchand <david.marchand@redhat.com>, 
 Thomas Monjalon <thomas@monjalon.net>, Luca Boccassi
 <luca.boccassi@gmail.com>
References: <20261015141426.2275568-1-radu.nicolau@intel.com>
 <20261015141426.2275568-2-radu.nicolau@intel.com>
 <761b659c-c186-4a3e-9268-9922195c5d3a@redhat.com>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <761b659c-c186-4a3e-9268-9922195c5d3a@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU6P191CA0023.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:540::17) To DM8PR11MB5653.namprd11.prod.outlook.com
 (2603:10b6:8:25::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM8PR11MB5653:EE_|IA1PR11MB6322:EE_
X-MS-Office365-Filtering-Correlation-Id: 84f7e43d-5ea3-41df-e577-08df5124a8fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|22082099003|18002099003|261021135927099003|56012099006|261026121527099003|261026140227099003|261021123027099003|10067099003|261022075727099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: V0SHV2ymidcpZOqSYfGsTV/H4NX3M+JU1k7R51SqUB+fs1NL3e3XuHSEqx0BICDdKErMOOUcemNNm9eHQowtmKxzQr1erip6Muvj0QfSy7t1tUzEdtfA2p3eUTY3fRiRiNxRoqggwlyz7ftKQgZhkQQervNwugbnkQtbl+9ggtpumUwjBOZ/tSONpoUsKnmHhau1vMok4RbdHARa4wBlfHkzYfEpV3W3IT8bm5F/qoRXtIIqSeLyW5c8szdI1CX6r+jR1v8RQyL0luosiWi86kNoe5iEWaA39SpSrvdtBULGa1FXS2IQaPZHr208qI9D9nMV6Rnz+jH9dweT7SLSxWxSNSKpsbR9hrrGbfS7RUXxibUCuLsCBXalLbwWn7P9aZtoF+joaGpGOk/Mpqndyu9eUnDTk0JG2TOuSUTXSDA5Y8yyfMzIPAOmkAoVkkc2shwFdpSWJSL0syklnFclilhxWnFagEQ29aZgScs4daZrQhCmSKiixlL6NAMh5/Ni5fkbY8lV4pAP0I+8zT4lwJiP1946dFTK7zExcjDshwkO4gFRryzobX2p9m74hYforvlETfh//qFh5eEOaqgvm5wEEF3urDLi/MGXnpYcui5QpKSUcu2EDDuhT/6GkqAzgXItUwRpppXi+hq33CZ4jvzHqCxM3tFrnlNqgN/kTRU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM8PR11MB5653.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021135927099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnlIVmhrUzNqNUdRSENrNmVZRnlVWUxFN2ROVmtyZjdpQ0ZQa0ZVdDFIdGVy?=
 =?utf-8?B?MGJaTnZDZ2tvOEVvYU9URmc4bUc4bWJOdExxQU91Mm5KRWduQXQwTkoyd1pH?=
 =?utf-8?B?Qk81Z2VlQ080QzZBMXlINFErODgxSkc2a3dvS1ZScFVRUDRVaWtROGtVNnFu?=
 =?utf-8?B?NjMzajg5dHlXUE1rRXVvdnNYakxMaXF3bHVEVTZZS1NPZHpRM2pqZENQb0hv?=
 =?utf-8?B?azlXb2ZRQTFCWVd4Yk9EMVUxWWdzK0lQQTgxcXNYaGJYSGJma3ppRmpPckJs?=
 =?utf-8?B?algrZE1kK1BPcCtsbzl0aDNERUJkZjBEbnprdlhLamxhWTZFamMyUzNiMlRP?=
 =?utf-8?B?VkFhZDBWWmlKaWlQWXRrUGxWdlp1czdkOFduejA2SFlpekVhVktFdnNCWUdP?=
 =?utf-8?B?dklDRFRQdzN0TmJHcFpnaXJhTDFDbElTUFdVUWJaQjJSSXpIWllVLzBDbEJy?=
 =?utf-8?B?TmhQK1VXNGxKclJSSERUMGp4cWJwenJEUno1d3RLMTJ5enhJdTdmYjBvdzQw?=
 =?utf-8?B?TG1UMWhlNytlUTNaS1JPQUVUUmg3aFRXbmhIUUM5M1d5QjU3QTFKWjhDT3F5?=
 =?utf-8?B?c09UN3VJZkdlcjNIenRpR1ZVMElINWVlMXBNZVB2V2E4VGo1U2FWa2pPSU5m?=
 =?utf-8?B?dFBQMFdEbFNkVFJueXpucGVYVWxSeHltMFNHdVFONnNpSWQ1Ukt3dFIySlV3?=
 =?utf-8?B?WkVpTHI1MDJHWEtwcEZHeXdLcHZmZkhoOENzUGpGN3lHc29oZEg3Ty9QSXps?=
 =?utf-8?B?QVZzVGFqcXJiRkRnaXd5bDNyTG5jamV1SkpOenlJNTM4TU1jclk4d1JDSkpi?=
 =?utf-8?B?ZzBvUXZVYkc0ZDF0VytIM2IxRFozUDVRazA2NTl2WGdjcXlZMUFCc1B0QzdI?=
 =?utf-8?B?b1AzUUlxd050OVBLejZUSzY5QXNVS3lraUhLYm5QSkMzOWtuOEtZendCV0Y0?=
 =?utf-8?B?czhkT09tdVJ4bXdDWDdGZVB4b094YzRUa09PZ2cxSmk5RFNBcTFqcDdBd2dG?=
 =?utf-8?B?VklTQjZ2L0xZNXhiWU1RRE1lT1dCeTAzRFJkeWkzcEhlK3doSFNxYURaeFpy?=
 =?utf-8?B?dEQvUXlZMFlUbEo1SXBtNElEMzRPK1IxUU1QdVhBckNJbnQvMjRJUFpKUkZp?=
 =?utf-8?B?ZldRaCtqSFIvNkxvOEU3cXczeE5TTWpVYjNHcWdYaEd4YU5tQS95YklYTzIx?=
 =?utf-8?B?aVNUaURPSTgxaU41RkxWN3c1ZGYwRUVsTVV5Wk5Oais3S2lXNEtOVUZVYWY5?=
 =?utf-8?B?WmZsTG04MXFaaElrSnZlNzZ4QmEvSkVLb2NrQnU1YzQ1WUlYMlJJWmM5NE1Q?=
 =?utf-8?B?cWdLR1hpK081Vk5FRkhoMmxvVUFQRVVXWjB1ek1LemlGUlM0TTVUbUlPZHR5?=
 =?utf-8?B?d2lsYkJFZEZINVFpUGREdHFWSEdNN2N5U3RmUVJKZGg4ZTMwU3hSRHRBaEg4?=
 =?utf-8?B?ZUJ0WEZTWUtkbTNETkdFR2lBdk13R1B5YnFQN285dWRuT2RjU3lJUHcxV0pG?=
 =?utf-8?B?clhkVmJSSno3b3dBOFo2aGRRQjhySVRNN25wTUtVcW9GTlpZUmlIczNTZlpR?=
 =?utf-8?B?YXIrbFMwMnFjTElUL2NST3ZaNm91UzMwMGxRaDR6cHNsWXRlSWdrdmk1d2sy?=
 =?utf-8?B?dmZMQ0srVmRiQStLQ1lYaVI5WHpaeUhNN2oxZTExd2Q0aFpLaWhWL3Z6bTUy?=
 =?utf-8?B?WVFidFBBeE84SFkzNTg4ZjRjUnVzSlBsWEpuUXliMGhoSnhDT3VHR29KcW9W?=
 =?utf-8?B?YVVVa3NTbU1HMzJvbWgzcVZURmFBZnZ6RmZkREduVUY1Y2k5V3lxbDhSQVE2?=
 =?utf-8?B?cWs1NkJjZFpVa0prMFA0aEllc1N0UVlKT2dhaEpXT040dFNWQ2U5T2tXVHdO?=
 =?utf-8?B?UWNPNDhzMVJaT3pJZWw0VHNYVGRNT0lIT0dEZXE0OXdHV2x2Vmd6cC9PTXYv?=
 =?utf-8?B?NmQ1NWtuSjk3Nnh0dEF0dU9Nd3BiZGp4TmNFM2tXSnNSQjMzS2ZRd096N05D?=
 =?utf-8?B?RlJuYmJDMFNCa2FCM0JlbFk3eFJxRnNXQjJWZ25sOWJheEpKN1ZNVDR4MUhv?=
 =?utf-8?B?Q2pXQ0g1NnliNFR3M0sxNm4xenExeXJ0SWM1cTBvNFZnZS9NeEpvblhuMjd6?=
 =?utf-8?B?VDJPb1B5YzEvTFZlbVh6YnExV1N1ZkdhUXkrU015WXU2dnVKcVpJRGpwSXg4?=
 =?utf-8?B?ZmJ3cTE4OTdhbWJZRjlEeFJGMTlhOXZONXlqeFZ0S1RMU0R4cVh4d0wyS082?=
 =?utf-8?B?cHl4ei9PUWhCSFZZS2ZrZSsvczJjZ2RvcEFqZHdYT1VSaHp2cERhWUdPUDMv?=
 =?utf-8?B?T0NoTlhMNk5TOUlxeGVzWlZ1ZC9KR3NWN0EyWkZQUm8zWlVJM1RqZz09?=
X-Exchange-RoutingPolicyChecked: F/J4FeRFehSpOegvXgqwnJ9EruqBv8YMyzKpulj91J/28axtT9RymbisUB7bSADbd8Co6WfQWeCeeqzOPkbh1XyQFX+PCkdSI6IC2DdL95D8w6Tt2gmHPyXeUSTLO7iLId+BTy9U0UwuIx3ioC3x079mpD6an2YKO3zzEIalj9KzVgkFeOynQQiYeuwW0C5I6X5kGKT2PxkBP1kA5EJpgFAkVrMgnYNzCexpS93o4rq4uo91k+B+PsRL4eLbHIgaz+ePk8Qa3Qv2u8BNyLa5SfVfUHSaTzx39Eq4r0xwCi9MTutlN+L1pvFAFUL5KufB07suJlM0JHVu4cDhrTvE0g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 84f7e43d-5ea3-41df-e577-08df5124a8fd
X-MS-Exchange-CrossTenant-AuthSource: DM8PR11MB5653.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:03:20.7353 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jnCI0F7pWCTyBRLu3XVR+3dqA8gpmDbQjDxVwARQFpoDFdcevCVVQd8NzGAXkQd0hLeadp7MYL+fihyIkDdd1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6322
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 02-Dec-26 8:19 PM, Kevin Traynor wrote:
> On 10/15/26 15:13, Radu Nicolau wrote:
>> Add support for IPsecMB release 3.0
>>   - removed all _BITLEN enums, all lengths are in bytes
>>   - removed feature flag
>>   - use non const IMB_MGR
>>   - use IMB API instead of function pointers in the GCM PMD
>>   - remove ZUC 256 support
>>
>> Signed-off-by: Radu Nicolau<radu.nicolau@intel.com>
>> Acked-by: Kai Ji<kai.ji@intel.com>
>> ---
>>   doc/guides/cryptodevs/aesni_gcm.rst          |   4 +-
>>   doc/guides/cryptodevs/aesni_mb.rst           |  11 +-
>>   doc/guides/cryptodevs/features/aesni_mb.ini  |   2 +-
>>   doc/guides/rel_notes/release_26_11.rst       |   4 +
>>   drivers/crypto/ipsec_mb/pmd_aesni_gcm.c      | 267 +++++++++++++++----
>>   drivers/crypto/ipsec_mb/pmd_aesni_gcm_priv.h |  31 +--
>>   drivers/crypto/ipsec_mb/pmd_aesni_mb.c       | 107 +++++---
>>   drivers/crypto/ipsec_mb/pmd_aesni_mb_priv.h  |  53 +++-
>>   8 files changed, 356 insertions(+), 123 deletions(-)
>
> Hi Kai/Radu,
>
> I have a question about 25.11 branch. 25.11 branch was released with 
> IPsecMB 2.0 support and we shouldn't remove that support or any features.
>
> However, IPsecMB 3.0 is the latest on any of the supported Fedora 
> versions since F42 was EoL. If IPsecMB 3.0 is installed it causes a 
> build failure e.g. [0] which is not good. If I downgrade IPsecMB to 
> 2.0 or remove it the build works.
>
> If I backport this patch (ignoring it removes functionality) there are 
> still build errors.
>
> So the options for 25.11 would be to:
> 1. add support for IPsecMB 3.0 while maintaining support for IPsecMB
> 2. add version check on IPsecMB and only build ipsec_mb if version 2.0 
> is detected
> 3. document that IPsecMB 2.0 must be used on Fedora and let build 
> break if someone has IPsecMB 3.0 package installed on Fedora
>
> I would be happy with option 1. if it's not too intrusive, or option 
> 2. I don't really like option 3. having a broken build on all 
> supported Fedoras.
>
> What do you think ?
>
> [0] 
> https://github.com/kevintraynor/dpdk-stable/actions/runs/46484286815/job/142080239593#step:12:2399


Hi Kevin,
IPsec MB version 3.0.0 or newer will break any DPDK build for versions 
25.11 or older, on any platform. If you have version 3.0.0 installed you 
need to build DPDK 26.11 or newer, there is no way around it, this is 
because the 3.0.0 release introduced changes that aren't backwards 
compatible.
This behavior is documented in the PMD documentation, where depending on 
DPDK version you have a range of minimum and maximum versions for 
supported IPsec MB library - and for 25.11 that range is 1.4 - 1.5.

Regarding your proposals:
1. It could be done, I have to look into it. Probably not the right 
approach considering that we always had a min-max range of supported 
versions.
2. We currently have a version check only for the min version, maybe we 
should add one for max as well, especially on older LTS releases.
3. Already documented, as per above.

I would recommend 2.

Regards,
Radu
