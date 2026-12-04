Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5140F606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 08:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F2PSopIE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7EFE0402E1;
	Fri,  4 Dec 2026 09:17:29 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 67FFB402DF
 for <dev@dpdk.org>; Fri,  4 Dec 2026 09:17:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796372247; x=1827908247;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ciExExBwgLU2N2/C1/BBs4AuxwQV9NM5YNcuZ/bPKm8=;
 b=F2PSopIE7n5D+2YmHPbZkdP4GobcYaqTmdraTtcvQH8hp6CqtUr53vdL
 R6f+VvgAc/r/w3EtqJrYH4zH8BCeQUVVOCN+v36lCiuYvqd1dUd4HSU2g
 adkW5r+xKUXBstjqOQDohKD5DtHppidBDJRWx4Gx5XK4SOYxPQ+yRSKnp
 q3Y/p+g2sE13+XQKEa0UF7TW0GsqAEZTYpslkLphx27pZXZTnzYL5Ko7s
 x0oAa1G++szVPqIETqPLOWd5DV79PJk+q7sSR8j6rGoBAYNltnBdedGV6
 s99fjUpOY7yBwB9qUk1LFOhEnAdmtEyBk0ujdE0gpP5PYTcwz1mT3dVww g==;
X-CSE-ConnectionGUID: uyznpmn2T1KOZgYPwjtnIA==
X-CSE-MsgGUID: lFgRT+TSTqOMUuMpdkBGSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5261149"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5261149"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:17:23 -0800
X-CSE-ConnectionGUID: YuzuWDKUSMixXBpXIJEeCA==
X-CSE-MsgGUID: lTblPtz0SxOGeEwgk+z89A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15778161"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:17:23 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:17:22 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 00:17:22 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.58) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:17:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gt/OOop2faQXLkqXaaaJXzH8BwQ27p31+u/3OrO66NQ+22karuC2r+absDrxBp+nar+GFHc9W40Ev3OpA92D+zyJmJLepGm8KeR/ObAta9t3EUJdjn4Fp3DvL8CwTXxSYNrVSxAPapk8ldRlvEIMHBLk/dL1kniAmMIjGyN5bShW35mhNgfNEBoprsTpOvBnsLDH3N0R07WD3Glb5mLZg8vFYk1KSQ8otHaDcic+KGp0LC7CvqLqsRe9JjIGF4w6XeFs/l94MD3soN9aaYu1bGxVvDtnk+ZdDRcYakb6WaNOlP+1z5JMKWlwM+o2M9nD0oNq5i59jBY1tUaiXtPw4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ciExExBwgLU2N2/C1/BBs4AuxwQV9NM5YNcuZ/bPKm8=;
 b=q6n5PygsDPCBnzV3fMTzq2esPIDIVpb9umxTyWGvwS0VMoorT8Q2zJa/Twf8d5MSdelIigiWN1CCDrOmfgq+KemkQNsHW4hCJ9g59QPI5M57/r+Kx6plxRJLpqvTT0pN/g09ZEDwPHeBE37un6+CfaJldvdGbLPJUPdRHZMNESYfcYO9Wk0HWQYJrbWll65fLB84B56zlXrVAGVC6NIY35gi7PKBVdgbkyG4B1uzt2UQruz4bKCnuTOqhN30DjRdjlwMIA0Cdzbop6Bxj5NvZIY98dHN3SLRAmiMIIoUGaQolXdmO/rptyPzZpB3Hs0YZiM09ZDPqSE7gNA5L7SS1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7563.namprd11.prod.outlook.com (2603:10b6:510:286::11)
 by MN6PR11MB8195.namprd11.prod.outlook.com (2603:10b6:208:47f::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 08:17:17 +0000
Received: from PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954]) by PH0PR11MB7563.namprd11.prod.outlook.com
 ([fe80::b1d9:cd5f:9d12:e954%4]) with mapi id 15.21.0662.001; Fri, 4 Dec 2026
 08:17:17 +0000
Message-ID: <cdeb872d-d2b8-4660-ad72-2f020f2fe595@intel.com>
Date: Fri, 4 Dec 2026 13:47:08 +0530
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
X-ClientProxiedBy: MA0PR01CA0041.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::15) To PH0PR11MB7563.namprd11.prod.outlook.com
 (2603:10b6:510:286::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7563:EE_|MN6PR11MB8195:EE_
X-MS-Office365-Filtering-Correlation-Id: a1643a25-7fba-493c-c620-08df51df0282
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|261026121527099003|56012099006|261028144727099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: SNwRpqxNzYLAt+lKhljFdrUaWKwyZJnDLLC6Hu/Nn6yygwO8V1IDmwfXZO96I89v0KE4vNvqwaOJNQOpVvnpIUZRosVhJj2GSA5cydP9682Otce4ALDLoPk4bkWvcJ8Sq7GsvmDIQyi/ku+Epx/g8O4EM2DOEezgqTNuuwRC+UWYd/NMEb8K1R60swjJ+N9Jg+pQJ/zZMMNiIDfamsa5zHNA+R2mVewWp4yaTpyi48mKMoxkbVYCbZBW1rjk+eK7b3TeHACDSKfibRTssODBk+LUbG3ZYIn1HNOSBQERJPWU+Hy90SnsYc2sd5OQWvX6HUI6ydPwZ1qQxrZ/zkgsKYdpRvu/TBPbgGCad3J8Ozb/RJ822wWM6zKjKzmh3I3cC8hg4B4m7+T43lsT013HHW0HOe8YzWQA7hvn0AkY6/cEFIRinFRSNGHtjkPx/8cwBCoXhR9hCS+bBNCaNwxt/TKPvRmnT8XeZWWmAMFYz7zWLCG6W3JBvrQ21QYhfiMWYK6mh0sRe3KMZmDOVq5EtFJ9Jhoq+kjBaYjWHZfBFDs1E3bplRkfGMuRy34V7KeFFsyTBEBhNxvOAJ928of2al2hoQcPr+/2wQTkhhFYzP/pq6nGaAWzsfkk3BSm16levP1db2v0+mmiyZWSIsxUc4plWtanYQplxRREXccWhKw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7563.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q24yaUo4M1pOZVFld1BsWXlmdTV1NnRVK3pCM2h1cUIvMkZWOEdTK0wxN0JY?=
 =?utf-8?B?M2NJWDdRRkRJWTgzV0p2QW5hN2JqWHg4SDhna0w2UUt3U0JIb3Z6NUlEWURM?=
 =?utf-8?B?bFBkSDdRWTBqS2FPc0todHVYNThYZ01PUWdsTEh0Vm43ZFV5c2RSWGE1ZlhU?=
 =?utf-8?B?dlJsbm05LzRqL1ovK3hhSDFuTlZEb1VCUERGQitOUE5QWFFnQWxtSUkrQXQw?=
 =?utf-8?B?ZDJRZFBCZkFSQmR1WnQ0K3dmaU82Q3p0UEluMGRld2Z5UVkxamUxZFN4OUpi?=
 =?utf-8?B?NlFtR25jMi9jQTJtWG40MzlTcC92U1RsWG4ySWwvTFR2VEpCSE84eXBhUVcw?=
 =?utf-8?B?TXo1Q2N0RGNNQjFyb0JXSzBqayt4S2FvTXlRbTRUVG92Rit0Vmg5bmxVU3Rr?=
 =?utf-8?B?NUkxSGxsbU5YQ0g0dW5vRG5sS2N0cFdpc2tXa1pBT3M5cGhoOXkzUU91YVR5?=
 =?utf-8?B?NzNPWkJnVkZwMDVRc2xtcEJJRzdGWmRnSmtNN203N3NmcmJVQ2loZTF3ZzNY?=
 =?utf-8?B?cG85OEU1ZWVWbTRVQWFUYm1XZTZFazljMEdxR21MTnV6REIwSDZ4YTk5a3Fr?=
 =?utf-8?B?b0xsZHJGN25jVndzWjJOS21tZXhGei9qMFpRYnFWb2ZqQW43U1NvU3Z2R1dh?=
 =?utf-8?B?VmNlL3NDbEZnSXZZSDVvaWkxYUpyTFNXTkJONloxRzhmN2V1blY1VGZIbEI5?=
 =?utf-8?B?cm5CNmNrZnk1K0w0UTdubTlsSUFYcWNhUHkzcDVCVmE3M2t6K3hoaGN6czkw?=
 =?utf-8?B?S2ErWnFsdHAvUllwMmxxOTF3ekJHUGVKcFR3OHR1RWRyNnhEeWJKZkVDU0lX?=
 =?utf-8?B?MlhlUUM3SmRETWVJZFZNOVFYYmpCa1g5NHpoUFIvNmN1Y3VHVmU5d2ZwSWpM?=
 =?utf-8?B?QWdKU2JZOEhCWWJ5bkExS3l1Wnp2bU56WGtYK09PNzJNTlpTQ3FWa3ZiMFVv?=
 =?utf-8?B?K2gza0gvQ3RSWFZkSTB6KzhPK2F6a3lFbnNId1pSV3pkeDN2VUVMcmxIWWFr?=
 =?utf-8?B?b1RaNkFTRUp5dUNYV1h1MEx5NzR0Zi9Bb3FBV291TUtvZVRhRDljUmx0UzBJ?=
 =?utf-8?B?ZHM5dDRUL3E3S0U2Y1d0N3pvVC9saDNobHVxUm9EeE10cXdJSWlsWTVKaUxW?=
 =?utf-8?B?TlpsaWFULzlqaEloeVlhbGF2WWJ6MFFsb1k5VVJhcFRkRjRtVnVmQnVKUVd5?=
 =?utf-8?B?clBEVVg3NWE4VHFYU3dWVmJSQ3ZSMnJ6dEhrMmg4S3ExQUxDYTBUeUJPWHNk?=
 =?utf-8?B?SkJRbnFNL0N0RmR1eWkwV05IVU1QWHJQWjdHbU44R3VqanlmYWVST2pWT2hC?=
 =?utf-8?B?bzhmTWwyUmJ1N3J2TjRUQ1dnRWpiUHQ2ZnZ6M3dacWpwbHo2cGo4Vmgra1pz?=
 =?utf-8?B?VEM5Z1VGUXlVSzB1a2h1V1VFM1FaeFZ2WEJ1SFBtRkN4U1ZOZXZvNjZ4Snc0?=
 =?utf-8?B?S1paRW0rOHYwODZwS01TRGVvUE45OFcwMjZLYk5UdnQyS3VNQUcyVjdVcDRM?=
 =?utf-8?B?cG5RNkdydkwveStNNzBreHJuZWdjSDB2bHd6cHo5MzBJd3I4RGxDZEN3MGVo?=
 =?utf-8?B?Yjg5VTJ2RDBLcmdwNW1yMzdtNGVPQzRhNFJoRis3NXREa2ltZ2ZhOHJxeDZz?=
 =?utf-8?B?OXBYSnJoMzZTQlVBTTVCYmtsekhxL2RsdDNwUUNacEtjZTB6TkljYkYrSjdv?=
 =?utf-8?B?SWdsdkVQN09kN1dkVUZ4S0FrQm9DcEJPbHFybnQwOVdRNGhuY1NnS1FYeWpK?=
 =?utf-8?B?eExMWk1NdVI1b0x4V3BZTmZFUjd6QVYrWEJScTkzdDBNVUwzSlZWdVI5R0Uy?=
 =?utf-8?B?R3JVQS9odGNTRmRTc01aYkh4dEN4VFNOTUM5ZHhMNEVYMFdQVXBIcmdhMU5v?=
 =?utf-8?B?M1g0SytSNStHVk1IT0lHajBWRVVZS0ZRWURIQVZ2dlRxakRLcVNTbmhaUy90?=
 =?utf-8?B?dEdLcUlGN3h2OFRFaHBqMSszYy80bVJ0Z2hOenF4YmFlcTVxcU1JM3NVdzRu?=
 =?utf-8?B?NkQwMW1WZElKdm1XMlVsRW1YTEI4QnpscFZlSVlBTnd5czl5UE8vakZlYTMx?=
 =?utf-8?B?WENRRWh5T3hYUndkSE5rY1FyNVdkZlJZazliWktlT2RITFY0VDBJMUZHdnVo?=
 =?utf-8?B?QXpYSkpzZGtESUVsa0lTVHkxZk9TN0pxdmVTMWpMWnpkbzFiVjJDWkNzdHBZ?=
 =?utf-8?B?eTE1dGdQcDlnNDBVYnhjcnRiUGM1QTZueWlkTmVERmd1eHl6RkVtZ1l4ODBq?=
 =?utf-8?B?R3Q2Zmp3K1p2K1BWdDZCRjNPdnI0NEJZSi9QeTBpVDNKcmN2a3BZalNDQ0Zi?=
 =?utf-8?B?UUc5UVBsWURzQWZCalExY1FIYld6THQxSm82RWk1dTBkVFBIajFTQT09?=
X-Exchange-RoutingPolicyChecked: j58U78FMXdoti2If/lXAP8F8ZFd+v8OyGa9Et+DsFQgcLQ2gYskXzzGg3T2T2CmfR/Qby9cppAZ2kQPoWTGT+FDqT24uGmyhUiVz1SV0Kn7HID5cfJW7W1J2ahzdLdqq1Ci7n8d5Wq4XNoJSUC0rNXqCG/IW6zIu6HmtHYQnhBOBx+bu4DgjXR59mKstVBUnGlKRsA7VYT6J7qAcbWNp47+5/wv2WCLqnAO10KpooEynah05IqbM6o6TT8aaEfCYoy1cAPqr6mv+ycCv5yjHzRRhSINtFqSUrMXIWPgtbrs8fgd3SPBJcajFwpW0IErhcJfRAkeNDCwQRs3oVbJPIw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a1643a25-7fba-493c-c620-08df51df0282
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7563.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:17:17.3055 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IxxXzwyU47XAb5yElg/ElAH/BjHVkKLN7kqVoV0MWoMQy6qUeculdmyYUq0JzJLtu/1OTBdY3bg+nNi6dejzTQ==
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
