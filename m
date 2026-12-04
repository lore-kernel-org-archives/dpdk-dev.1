Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD023606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 08:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V50BH597
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 79DD3402DF;
	Fri,  4 Dec 2026 09:09:26 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by mails.dpdk.org (Postfix) with ESMTPS id BEEA2402AD
 for <dev@dpdk.org>; Fri,  4 Dec 2026 09:09:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796371765; x=1827907765;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3t9G4AXQsnL7WcI2raj/ezRDl68teL/xgVUomZbBbF4=;
 b=V50BH5975MbzoHhHzgPI3os+S1ojnCQJoawXEGYy1/r65c0jQhAxyulg
 v8qjHgjqGXvNCyPg5kZedfdKsTAiqe4NISa9mEyvxoUZ5kBFFuQkQhzkm
 rbKzP44j+GgwUEOeER/zoxpSNpYIpKWvRD83tNlKWJZXd7mFqVr3jXDgT
 a8wiByY9UB2wqyUPhqLHg7QUDuU8x9glzou3BY3/SlnFrN36EryzBhqlb
 yIOcwQGvJf/mxtlYjydnXRI1r6FdA6K55mBcYNU4z+2dJJGowxdjLO6vN
 45AzC6XxRkSBwrLUFRp976rMb1IJXHb23qPspa10IGv3OiP6Hf96Kh0lA g==;
X-CSE-ConnectionGUID: Kg6a5MUeSJS36mPidKP3xg==
X-CSE-MsgGUID: KkZrSvpUTNexlN6ZAOxyEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5360447"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5360447"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:09:23 -0800
X-CSE-ConnectionGUID: EcE4vgQPTNS9lvvWBgV7Ug==
X-CSE-MsgGUID: /d0TM60vTHWmb6jiwgA3lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13823581"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:09:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:09:22 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 00:09:22 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.17) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:09:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hj00u1Lk7qGSYDVlBZWtZP9YxFBmQypNlzBgWIUAzT/VBDFvkRXx76j1PG2Fy0inABDGLiopAqi8nSnrjlJftb5JZ3Bc2qSbrbPp64OkB/bEUB+UHoCA5cwTMcf12go2o45F28ybbr69P+r8av4mkTqAanvUcP1tfAs6wi2UOlEfeCqRw9TPYq+IkiS1pQ/P8F74ZgA91u0zAjpkSK89/HuyYkan2h/Zzn14dAR0rOg2nVOs/b3/RbULpo9flVudca/58VRmfFdOh0h/44bhaXJpMamXiQ3JXW4/FD+5ETxl19yaK/6wxCCeuz+zU5f/dW8f99zJMv+eXBp/6Kp0Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3t9G4AXQsnL7WcI2raj/ezRDl68teL/xgVUomZbBbF4=;
 b=LkKaG6tslA3DGOQ6sO3uB8gvmkdwnwb3SrK65WZv+r6j5yt7tg8sMbHaKD6gBwFKuJgra2NzNwS65N7Rw9Sz7LF1jR5ywQFOnlRsl4ecYnjdBMYDtd6nkirPUtLafk0jC+UG5nYiOB0CuU7yKmocA9rWEybdFkOgW87oy88ZPQZVT9brxr8gPtgF1yURjPzvPvW3k2OIApMi/VDEk61Oktt+VmdCBUDGqdf7/QvkHI1L7JIjH+CeXu4D+jyTM+xWFkPX/s1bPjJxai1ayqOwrVYg428T2K+u8nF5/GY5F40LPcVOtCkn9YrtDf4eQBQIDmfy+v43KIobGZrUOQ5Ynw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11)
 by DS0PR11MB7310.namprd11.prod.outlook.com (2603:10b6:8:11d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 08:09:19 +0000
Received: from PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954]) by PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954%4]) with mapi id 15.21.0662.001; Fri, 4 Dec 2026
 08:09:19 +0000
Message-ID: <6e37f6ae-6e34-455a-b7ed-3814b833c7c0@intel.com>
Date: Fri, 4 Dec 2026 13:39:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/6] net/iavf/base: add VF Earliest TxTime First
 offload flag
To: Soumyadeep Hore <soumyadeep.hore@intel.com>, <dev@dpdk.org>,
 <bruce.richardson@intel.com>, <aman.deep.singh@intel.com>
CC: <dawid.wesierski@intel.com>, <manoj.kumar.subbarao@intel.com>, "Paul
 Greenwalt" <paul.greenwalt@intel.com>, <vladimir.medvedkin@intel.com>
References: <20261202125739.3662552-1-soumyadeep.hore@intel.com>
 <20261202125739.3662552-3-soumyadeep.hore@intel.com>
Content-Language: en-US
From: "Kumar, Rajesh" <rajesh3.kumar@intel.com>
In-Reply-To: <20261202125739.3662552-3-soumyadeep.hore@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0091.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d4::13) To PH0PR11MB7563.namprd11.prod.outlook.com
 (2603:10b6:510:286::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7563:EE_|DS0PR11MB7310:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ed783da-0a5e-410e-bcab-08df51dde5bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|3023799007|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: fWLJa+vY4kNk8d30TuditRUhchELEaIa4ohUxrN0+v+6BHh9dOtaLBycQC857BiaILjJ2zTU78N7KSUX0MyxiTmxLwKigRQ9QG81koh/3sNJ6dTTI+LCcM7vibYajlZ8nyYOvRApvBEtR958bs590ajJnXOK1GD0/dzT/c7LVTEkwmkpkbFYNLtSM1EUVayz/1gCl1BSZnrfSwjxLSdA610E6ohgd1bRCcWr1s9wFc3KPIFhwGhL1Q37G1bMLtbZgesQdiYJMw2k8oqgkwK/f4Kdsp8784RXHIYX98qW5uAvlAe+vrbFmlHwjLZwQXSEc8CjA0WrE69Of2Bh18mz04XhJnSvcBu3NeFXRa8cOK2eFm0yhjiO9iOEBZ8j/Q8xPH49bZnheHN/ClAr1AuAGDg/qKzXIxqDQhxUwlmGUXeh3DaJdiHJWorpbx6Sq8VIb6mRrkMCzigmKjcOBL4OXlQfRZpxuAWXh4xClICqQgNQAEZ2FArQHgVvvZ9zspUJOTEUwd6e8RRnsQz3g3n06ibhSgc5qdXtAKyrEQ+UVaLi2lcualAf2cLM5A9kAn+irWl2UeNoNlXyRhInvAEGUPUO//JyBxml+jA9k2mG81zrHq27obtOeV2GSLtCVdE/iHddqaI44u0TDjx7eRWq+UchsZGmf7bvsu0yFbNq2Ug=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7563.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(3023799007)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXNINWJ6K3A0U3llVFpuTVd1b3R3MlVsSzFzbHVZMXA3c242VGJKK3hSaVpB?=
 =?utf-8?B?ejUzUzJZZTc4dGszRFBqWFBMUWlvMThDaXVGSXhMaEV2K0dLRitOTVF0RklQ?=
 =?utf-8?B?ZlROOG5LNVdzN2FWbkdKbFRDYVdTWi81cW1iU3lZdjBRL3haaFc3azI2VE1a?=
 =?utf-8?B?Sk0rNDBtbFZkTVoyMmM1b2lDbndOK3BuNmE0ZVZGZERHMWpDOFJiSmp4eTJ3?=
 =?utf-8?B?dEgvSGxLRkREZ1c5eFFRak9HY3ppQ0U5K2k4MmFxdFdnOTR2bDlFUkJZTXU4?=
 =?utf-8?B?cUw3SGxCMmdaQUJHaUxLaW1pb1RLeXhKVUtBMFhmRlMyZEVmTnh5Y3Z0K1dk?=
 =?utf-8?B?a2YxMUtHUGJvT2JzTTBscW1USEs5MFZnVk1uTFh2ZEFLSzd5Y3E2MXVEVDcw?=
 =?utf-8?B?K1pZZE9NU1lpUzdSZEpEYm10Wktsd3ZnUm1oNzhKbkdKZzVubS9YODl5M2R3?=
 =?utf-8?B?bUxtY0RnL05QMDdXRWNZVG5qcUlYbHFhMjYwZ0xlVkJlb0lVbE9uaXU2L2pW?=
 =?utf-8?B?NWtkTWpKQk9yQUU0ejhHOTdLSUlWeHRpUGQyeVh6dzZnZlp0cTdIbjBQM1Jn?=
 =?utf-8?B?WDhkVnFPQlk4cmdKVU0rRjdEWFA1TkkrejlKWmoxU2hDekpiZERoTjJIK1Ra?=
 =?utf-8?B?MFlJc2JjSlhjZzNiWHJRbjJCaXJIUldZNldhbVZhTWlzOWNSK0VuUjhEMkJB?=
 =?utf-8?B?SnE3WEJyb3h1dDNabEI0MHIyQ0F1RzZIbG8vNnBBYnBneWExdW9mcDFvSnkx?=
 =?utf-8?B?TXU1Vm5BYWFvSGF0VGRrR1NobnNpU2YzTk1qZktIUU5SMGhUN2ovK1J6Uk9j?=
 =?utf-8?B?eTR2eXNhV1ZkcENwRmpxd0dSTHFEbmpac2VaeExYUnNQNUQvMG5Weis3VFQx?=
 =?utf-8?B?Mlp0WFhmVnRjK0IyUHFkcEZCeHZ6eXg4NThwK0ZPTWo5dFovTW13dnJNSm5n?=
 =?utf-8?B?SzVLVGRJUjVRMjg0ZDlmTFdDNjUvczZ5bGpNdXVJNnRYNmxxeWNScUQybHZu?=
 =?utf-8?B?UmE0TDdyUGVTNEVPaVlZa0sxYmtlMEc1c3BvTzRocFc4amxaZ0hEKzVBRGph?=
 =?utf-8?B?eklnYWYzdEMwWUhCY2pIWndXQzJuOUI2S2VGQnBncW1peXhsSEhYNGwxT0lE?=
 =?utf-8?B?TEdMam1pZVgvY25MSUFYUHdQNkMwTDJ4QjdTUzJ5REFNWHNWZ2ZESy9YNGU4?=
 =?utf-8?B?LzFYcFl0YllES2QwRjIzYjhVV2xmbWY5aVN4NE1MNnk3YzZBY3RCaWlqdEwv?=
 =?utf-8?B?TmQ3QmdNWW9relR5ZWJJalJoUXUvQWI1eTNyTzE0WWZCZDgyYVVLWUlESERB?=
 =?utf-8?B?YlFZM3lTN1NvYW9CSGVTeHBmRzBzZkhqUjJzTi8wZDJDNkM4WHpxcjVRNVp0?=
 =?utf-8?B?OTh6TTNWRFMxUVYvTXVaODJ4WllXSTV5S3hJcm5sY0pwNVdWaWlBVEZhNnFU?=
 =?utf-8?B?L2dlZmJBekpIeWVNZmRjbCtxVWpMTUtiSStnMUt1ZmJBL2NhTkpFN1JiajNW?=
 =?utf-8?B?Q0VBOXNYWC9TOGNUdFN6akRhT2hlOEdJbHdZNjNRKzZPYVhaaDJweFU2Y2xj?=
 =?utf-8?B?WWFlQkdPNzR4TnlDdm1XeWd3blBSdmJtZ1BFbzliajlaalNMSlYxRkJVMXBt?=
 =?utf-8?B?RlRUWVFoZjhOaDk4VkVvOXBtcmlKZjVSa01XMkVNdTc5a2VoY0ZLeTRGSWI4?=
 =?utf-8?B?YktRcDliSzJJUEFML1N4VkhWb2hKcnV2eFRSUzRibmlOOG9ENU15blRCQ0hp?=
 =?utf-8?B?TU0yQlZ1MGkrL0M2dFNoSnhNSFNYcVp2NTMrOXVFN0dBdW9XeDdhUzQ3bTVk?=
 =?utf-8?B?Njg2Q0tLSVhxSkNjczV0QUVZSE1xaGVrU3pUcllBRVN2aHhKc2laS084VmRX?=
 =?utf-8?B?WlVWVDVqbVRMT3N1UmEvUHpQVmRWLzFJQmYwUThNVzU2MkJBcG13WHFsOHYr?=
 =?utf-8?B?cnV5UmdlR1diOGtSaEp4T0RxSHZXcWZDN2pGNllEaGl5WURFYncrNHlaTFI0?=
 =?utf-8?B?UlFDOXhHV2I5N2dxc1IweHVWYXJXM04zb2VNc1QxS3FpeWZJVjBoSk5QMFU3?=
 =?utf-8?B?amp2bEY5VDZlRzNYVGYxSlJ0dWJmNlVQa3B4Mk5OczNDSlJid3FSNkdDQlVt?=
 =?utf-8?B?WWFZNmJza2UvR0dadExsOVRoamJQbTE2SUdkK1RmRytiL3VMTUtwUGgwZWtm?=
 =?utf-8?B?K1BDc0tBdkRsTkZRNzJHOTM1bmxTMFNKN21qTlMySEpsakd0My92OUp0cDND?=
 =?utf-8?B?OUM5aGpBNmlVbjVYaW5Ga2k3Vm9kUy9JMTRrVUIrUC9vSHFRNU5lQllLdi9r?=
 =?utf-8?B?cWp0SkZBQktoRmhjSFNyenQrTkNacVJsZ2Z3YldNSmJhNW9ueERaUT09?=
X-Exchange-RoutingPolicyChecked: AUKFKqzoV75VJZtTLyN3ExltOm3OrmZ2IpitUL9G0aSP5vxYB7Szx5n9XyIcd3FHPS9uny4uMDKNY7Um8F9z+sWfQCi6Xh2bOW6WGFz2sSq7sc5GjPh50VquZtJaAPFHn8VFUQippF/evgn7RHNCyoD8DYttbNN9yTi7cOJKeG3yNGdygYawQ/jv5k+dCQFSvJnFk442oCI/k50g+ev4o38Qd3qdkZoaImiVyKkxTduO7155cfvZ/N1v/zTYVbrZ+ByXns1E1nxnhsVCOZg6Q7m6qqdfE5TftnIjd996BJRhxwxgxdNmvAMSvPEdBV91s1LatdwcdT91PGC1kXZD3g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ed783da-0a5e-410e-bcab-08df51dde5bb
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7563.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:09:19.6473 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ra9IajU8m5dSdbZQHYzv850rEL8UJDN0++tuxuuQGW2y0xFc7O73ld7kaJyCp8usEXZsgnz/wFK+m+z2qRDQzQ==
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
> Add the VF capability flag VIRTCHNL_VF_OFFLOAD_TXTIME to negotiate VF ETF
> support between the PF and VF driver.
>
> As the flag is beyond bit 31 of the legacy vf_cap_flags field, it is
> negotiated through the extended capability message VIRTCHNL_OP_GET_VF_CAPS2
> (struct virtchnl_vf_caps2), which is gated by the VIRTCHNL_VF_CAPS2 flag
> in vf_cap_flags.
>
> Signed-off-by: Paul Greenwalt <paul.greenwalt@intel.com>
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---
>   drivers/net/intel/iavf/base/virtchnl.h | 30 ++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
>
> diff --git a/drivers/net/intel/iavf/base/virtchnl.h b/drivers/net/intel/iavf/base/virtchnl.h
> index 513e4b5d52..f3f1965f00 100644
> --- a/drivers/net/intel/iavf/base/virtchnl.h
> +++ b/drivers/net/intel/iavf/base/virtchnl.h
> @@ -195,6 +195,7 @@ enum virtchnl_ops {
>   	VIRTCHNL_OP_HQOS_ELEMS_DEL = 133,
>   	VIRTCHNL_OP_HQOS_ELEMS_MOVE = 134,
>   	VIRTCHNL_OP_HQOS_ELEMS_CONF = 135,
> +	VIRTCHNL_OP_GET_VF_CAPS2 = 136,
>   	VIRTCHNL_OP_MAX,
>   };
>   
> @@ -361,6 +362,8 @@ static inline const char *virtchnl_op_str(enum virtchnl_ops v_opcode)
>   		return "VIRTCHNL_OP_HQOS_ELEMS_MOVE";
>   	case VIRTCHNL_OP_HQOS_ELEMS_CONF:
>   		return "VIRTCHNL_OP_HQOS_ELEMS_CONF";
> +	case VIRTCHNL_OP_GET_VF_CAPS2:
> +		return "VIRTCHNL_OP_GET_VF_CAPS2";
>   	case VIRTCHNL_OP_MAX:
>   		return "VIRTCHNL_OP_MAX";
>   	default:
> @@ -471,6 +474,10 @@ VIRTCHNL_CHECK_STRUCT_LEN(16, virtchnl_vsi_resource);
>   #define VIRTCHNL_VF_OFFLOAD_L2			BIT(0)
>   #define VIRTCHNL_VF_OFFLOAD_IWARP		BIT(1)
>   #define VIRTCHNL_VF_OFFLOAD_RSVD		BIT(2)
> +/* If set in vf_cap_flags, the VF and PF support the extended capability
> + * negotiation via VIRTCHNL_OP_GET_VF_CAPS2 (shares bit 2 with RSVD).
> + */
> +#define VIRTCHNL_VF_CAPS2			BIT(2)
>   #define VIRTCHNL_VF_OFFLOAD_RSS_AQ		BIT(3)
>   #define VIRTCHNL_VF_OFFLOAD_RSS_REG		BIT(4)
>   #define VIRTCHNL_VF_OFFLOAD_WB_ON_ITR		BIT(5)
> @@ -501,6 +508,14 @@ VIRTCHNL_CHECK_STRUCT_LEN(16, virtchnl_vsi_resource);
>   #define VIRTCHNL_VF_CAP_DCF			BIT(30)
>   #define VIRTCHNL_VF_CAP_PTP			BIT(31)
>   
> +/* Extended VF capability flags negotiated via VIRTCHNL_OP_GET_VF_CAPS2.
> + * These are bit positions in the extended capability bitmap (which includes
> + * the original 32 bits at the same positions), not bits within the 32-bit
> + * vf_cap_flags field. Flags greater than 31 are only available via caps2.
> + */
> +#define VIRTCHNL_VF_OFFLOAD_TXTIME		32
> +#define VIRTCHNL_VF_CAPS_MAX			33
> +
>   #define VF_BASE_MODE_OFFLOADS (VIRTCHNL_VF_OFFLOAD_L2 | \
>   			       VIRTCHNL_VF_OFFLOAD_VLAN | \
>   			       VIRTCHNL_VF_OFFLOAD_RSS_PF)
> @@ -520,6 +535,21 @@ struct virtchnl_vf_resource {
>   
>   VIRTCHNL_CHECK_STRUCT_LEN(36, virtchnl_vf_resource);
>   
> +/* VIRTCHNL_OP_GET_VF_CAPS2
> + * Generic extended capability flags. The VF sends this message to negotiate an
> + * extended set of capability flags if VIRTCHNL_VF_CAPS2 is set in
> + * virtchnl_vf_resource::vf_cap_flags. On send, the VF sets what capabilities it
> + * requests; on reply, the PF indicates what has been enabled for the VF. The
> + * bitmap includes the original 32 vf_cap_flags bits at the same positions, plus
> + * flags that do not fit there (e.g. VIRTCHNL_VF_OFFLOAD_TXTIME).
> + */
> +struct virtchnl_vf_caps2 {
> +	u32 flags_len;
> +	u32 vf_cap_flags[];
> +};
> +
> +VIRTCHNL_CHECK_STRUCT_LEN(4, virtchnl_vf_caps2);
> +
>   /* VIRTCHNL_OP_CONFIG_TX_QUEUE
>    * VF sends this message to set up parameters for one TX queue.
>    * External data buffer contains one instance of virtchnl_txq_info.
