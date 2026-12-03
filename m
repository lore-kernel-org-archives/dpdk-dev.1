Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A137606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fzmcsbFl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AD13342EAF;
	Thu,  3 Dec 2026 14:19:16 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 3D24E42E90
 for <dev@dpdk.org>; Thu,  3 Dec 2026 14:19:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796303954; x=1827839954;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=dWiTRRyE+az3exB9j90ndJqPbJ+rBZsCAHOTy8EjfmU=;
 b=fzmcsbFl4WhER6v8mQBxHYnkmmMnrlU7hGAsSCOe4pQgqlB2XGyvs6JC
 zdbYTyN+od99fMiGAhy1xPVUukQnkmTG7o+rmfLrVlLZ2dFdfeRtdqqxj
 HutvYuXnHBVuP62I93jJcreAxA9C/AQ/Rl1Oqse62LJywXjSu3bOFAh7E
 WNo4Isjmeh14CMVBgGSm7jclIvx4cAsUmOCUF/tQl3sydaowqacWYwyFV
 Kmq77R1uPceVRG4QTU+t1xMMg0q1eS5t5f6WRT6fTP+uZL1D3zqSJDpNu
 UKUmgyPR1HYcSPjRdS3VLXk/HLfejhViUidPCXMY9Q752nSF//TkxiUOl Q==;
X-CSE-ConnectionGUID: 6pFqWl4fQkCUETmAFQRbpg==
X-CSE-MsgGUID: l5krQA2RT4yEXbIuPG4WDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5199946"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5199946"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:19:12 -0800
X-CSE-ConnectionGUID: wB7wVBuKRl+bAqhkmLX6vA==
X-CSE-MsgGUID: GJxhvOOvQwGXSOZLfOGTUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13646089"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:19:12 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:19:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:19:11 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.55) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:19:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BR1mdxab949rwhcOcKhFm2fdoXvgjZ5jE5/6Jk5tsQN/4xezojWYX4JTfSLTwKxK3lTwaYIitiU6LZpXdZLfHsnT3zo9rMdgiG8lrQu2PT7SLmciA7MIIi3iCmZ0uSq/ah/s99iH8Cn9JVSphuFFhN8QvTx3tyTaV5WkgVAfoEZh4J9amHgI8Q1Mpc/hDMuC18q1AcTAan6eoYSt39zbwHkKzUFuENeI1nIgqIk66gKXEAfw6jgzhdvgC1W2qLFBpGs6l/gY27TbNKCphHkDb1G0ZieA3RPfpDT7uySOT88R3nfoebhjAsJGj9JCUs3/+MNzbveBqYrvoJsavB2xKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dWiTRRyE+az3exB9j90ndJqPbJ+rBZsCAHOTy8EjfmU=;
 b=x4N4PyspEtgzUqHm0O/FckBWoyPqcKTG//En9DlHfIkJIHpAcn0zdhQ0y0XVk3yQ2Dv9nvbx2Wgi1T+vegeFrMTVvUN2Lh71yyOv2cy002AiNuNYryMlFAusVfmx0rpBHWEUvhIxj9pa4p2S+s+kTNKFNchSgSeUO8rUsZ3fB/+9lpqt4ncYJNDnW/JWbXvtkYXQlO3UlEnBBqUrIZN/Xe+HCcR0UySZE7GmDFO5MyScGQ2GZVz1bpVGDAp3bT3q7u1BS3XsyE9oPVzDHQiJ37s4plb5UahCLpvvfB3TnN0CFi3cZaumDoIFlWTDyLkqoF1hi+M3HW/6BfXNdXV8/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM8PR11MB5653.namprd11.prod.outlook.com (2603:10b6:8:25::8) by
 DM3PPF7468F7991.namprd11.prod.outlook.com (2603:10b6:f:fc00::f2d)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 13:19:01 +0000
Received: from DM8PR11MB5653.namprd11.prod.outlook.com
 ([fe80::74e3:c0eb:29ee:fffa]) by DM8PR11MB5653.namprd11.prod.outlook.com
 ([fe80::74e3:c0eb:29ee:fffa%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 13:19:01 +0000
Message-ID: <6dd3ebca-3eb4-485b-b879-61ddd540e4a4@intel.com>
Date: Thu, 3 Dec 2026 13:18:57 +0000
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
 <55204a83-2ea0-4e12-82c8-c161596ee072@intel.com>
 <dca3e74b-f070-4e62-8e0b-5d61ce6ba6fa@redhat.com>
Content-Language: en-US
From: Radu Nicolau <radu.nicolau@intel.com>
In-Reply-To: <dca3e74b-f070-4e62-8e0b-5d61ce6ba6fa@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7PR01CA0024.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::26) To DM8PR11MB5653.namprd11.prod.outlook.com
 (2603:10b6:8:25::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM8PR11MB5653:EE_|DM3PPF7468F7991:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ec2e56b-d24f-4105-85cc-08df513ffeda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261021123027099003|261021135927099003|261022105027099003|10067099003|56012099006|11063799006|261009223027099003|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: YdbQPlPn8EKE4YegxnmQzhnQBDRkepZXvnhnGZlypmMr1CjLeJ0FMw9f+PnvNyXRHN3vtc2GYPZAENeormy7V+EPnWL9WD35vaSgRxNNgxbx/FLpY1WzVtYzIRAvbshrs7C2UDcUqQdkhptOnTbIyd6U1vwee6SJnndwvZHMJVhiU/R3jdLNKdOPsungNOLkB9vO0qPDKTnQHpcukhJrl3N9uNQOsnHQa9stNw+VwukFhxDgHydnxdECUA/wP58XvK6CIZ6HbHWRCmlCLWQ4shrHXHI/pJDm+ux/6APGVdipBBKWqDDK7bhBb6Ts1XbaBXgMU8oltTxWLcoJUYZlj3fScLRjjk90WZCWprdqO8GFGfUcThJT4NgrLOyMFFy3R3lyUKckIjQV/hfCnjzYEYmgU9DWC4nmzaAAv1s4m7oOSMs9rCh7n9x6HGIPKhX107BRoQS6YhG4ybxrFWpm7yAz5eo5a9atgvsPAng8zONdsjvtgB8WjqjE6UTiGRQggbGtUHZKxD0MhDqm4nivUkGzqEIUl4OCV2hBsmRCNSIHEXIuYGDa52uOOFccbu3eChJLV6CE+Nn6IFvAIQ8PcrjY+Ue+yQZoNUniySgWCSDNMCpTWbwxmrukKBNEvdos
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM8PR11MB5653.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261021123027099003)(261021135927099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261009223027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aXkzZEh4Z3BDWDY0WjZaR1hCZkpON25mMldTM0dFNklPSHY3d1lDSUYwNTVV?=
 =?utf-8?B?cE9mSWMwbFVkTmFvS2E2VW1jZG13RTZsZmhwU2VIOVlqL2twOFF6NVB2UFdS?=
 =?utf-8?B?SHRRTW9EUnVWU0RkLzVsZmErZGRyN3ZCOFVOMW05RUREaHJ6YVN2dlNKWE4x?=
 =?utf-8?B?M0w1VXZHcFMvcGJFTnFIbzM2ak5sL3VtamhIRFB5K1NCNUpkWUxnNnFWdnIx?=
 =?utf-8?B?VWpHQUV4U3czUVRINGQraHBCYkN5blhLMG80azZMQldGU1gyanZOVjNFbDRt?=
 =?utf-8?B?eE41Y2ZkMHVmRytuaGt2aVNaVWdNUkpyQzVldmtnMW1kRTFjSjdzKzFTdXht?=
 =?utf-8?B?SmJKSFFOcEhacmRtd1M0cFFuU21uVHZvMkZQbHhocDdJZ1RFdnpiSFlkM0VI?=
 =?utf-8?B?cG9mRytlajFYMjVjenlRR3RaRXRnSlBtN2pZc00vZVdSeU8vcjBUOUYxVnh2?=
 =?utf-8?B?aXNZSEtPeDdKeXJORHRsUjJQQmp2c0JNTHN3YTV1eVlsQ2dGUDVkT3k0dndr?=
 =?utf-8?B?U3pZcE5DM1VSWkNzZGVvWk9zbWl5dUxpd201RFQzWmVIdTFUdG5zOE9wd2gv?=
 =?utf-8?B?akRkV0VNb1RuNXB4RTRnQ2V2MjFpSFRhekE4S2tQUUVkVEROWWhtblIzU09D?=
 =?utf-8?B?RC9yM082YmZGZklLY2xSWER5TXFVQ0E4M0s1d0x4S1BDZjJHbUJZWGpNd1lS?=
 =?utf-8?B?dXIvMmZSUjdmaUdHWVN6RW5wa2FmVFp3Rys4ZDBhVjRrcFFPY1RMTXYwS3p5?=
 =?utf-8?B?QS9iazJLaStFRkZ5R1NyOHZrY3l4MDhOVjV1UG1NdzI4Y0FONktLbFJaSkF1?=
 =?utf-8?B?TFlnbnM1RkJUaGNiSUxoMnNNVXVrMkQ4bmp2ZHc0b21DQllYNE9UYUo2WU80?=
 =?utf-8?B?dW13Z1dITHl2bVRlckhnenFkUDZ1RWU4NFRhNXY4RXdxMHlzdmFsa3FtK2RG?=
 =?utf-8?B?N2pxd0pNS1A4OUs4ek9Idy85cTg1eWdYRzhYaEk3c0wvRC8vdmQxQ2JzbFBy?=
 =?utf-8?B?WFRTQnZDZ2tnVUdzSEtkNmtIbHBmbWVyYy9zZTlKU2dCOXlOb2VpVnhrN0Zn?=
 =?utf-8?B?bVY2eU1kR2Z3djhQaXpCVWd0QlFTZ2NoWC91RTQ3QjFDV3dPZStyNHEyYnU4?=
 =?utf-8?B?WHM4QkhQSVdZS1hneEFXYTRoSTFWTDRYbysvK2VjWUlUeU91eUUwZFVtdnUw?=
 =?utf-8?B?bnFiUE8yV24yNU14VmFtL1k0WVJGUFRtRXlKZVdwK3FFUXFneUZiclc4Qlcz?=
 =?utf-8?B?T0FHVWdheklrMGl4V2hLc1B4YTJCSG15cWhCSFU3Uk5WMmNDVXZ2aytMY3g5?=
 =?utf-8?B?U1RkVFZta1YzZG1DeEFYamdBL01HeFNwai8wcDZic211NDhwYWYwbyt5UG50?=
 =?utf-8?B?Q3pwRXNTc1ArcTNaWWxIbTJvN00rVVd3NG9WZGkzQjJIUFdleVZtN29iMjl5?=
 =?utf-8?B?ZHh3Y2xjYVZ4dUxNcDRpUmxVYXY5SFVaU1hEMFVJalNlWENWTFhBS1JaK3Er?=
 =?utf-8?B?STZlT0tmV2pvN3BYUXEweEFnZFhCNzBUakJTL3Y5Ulp6WCt0WmNXVXlWQW1n?=
 =?utf-8?B?YzNDOS9HYWpnSzJtS3RvN0RpOFFRNzhKQW9XNWM2Nmk3R1RkQStPbnk5UW41?=
 =?utf-8?B?MHFHT2JxOTF4aldHSTdsLy9UUXhxQ3BqWHU5Q21LcEZIakRnMUZ6b2Q1T2JN?=
 =?utf-8?B?ZEQ3UVV3N1EyM05VRVNGd1BwNXVETEowSXJrNFdzcUVnYzYzZ2VCZisxTUhI?=
 =?utf-8?B?aXBFTjd0SVc1VTBGSnR4RHA1UU5DNUIzWGt4SGNUT3VqNnRFUWZCQllnVjFV?=
 =?utf-8?B?MFRtcXoyMEdLc2NjRko0bkdzSW1oY0psU2d5QnRqblk5SUFsWWlOSmhxRE8x?=
 =?utf-8?B?SjdyNDNIUUFwWktqMHMwMVJWM3ppbXdnUjYwK2FYK1ZoWWYzbGN3NU5wc2VG?=
 =?utf-8?B?Z09WL0lNUDdOMEQxRWJmVWU2ZC9QV1lMOEgySGsvZy9nMU9rcVkwZVQvbUk2?=
 =?utf-8?B?WkJSQ2pSalR0TFhRR1JtY2FZOGZSOEFYUDhNTkQzY2xiY1RzYnBaZm1wb0hD?=
 =?utf-8?B?T1RJUktxaTd3eEQ5dzRpb28zb3BjTzRkZDlJUEhQM1dKOHo2dnNRUkJBek56?=
 =?utf-8?B?U2ZlWStyeUtSM0NiV1JDNFFVTytYZTl6bE5yTUxZNmZkTjJUNWQxQWRTdmZQ?=
 =?utf-8?B?Tm9TVThNZjdqZWdHOEFwTGFZSmdGT01Bd3hKbk5CNDdRRWpobmRmekltZTM3?=
 =?utf-8?B?ZFJhMTNCZnZFT3NWeTFIWDgrNk9oMkFvQnBjcTVvc0VMNWlRT2Njck9Qa0Ni?=
 =?utf-8?B?eU1ZVk5sSVdqZUhVNmU4UlJ4ZXBlZFlXQUlEczYxSGswcWdoTnUxQT09?=
X-Exchange-RoutingPolicyChecked: IgYTyezvHjetsNbChwxl/8yImaBeCuPwx+eC3aRxvdW3SBmIOSgYqKgt6tL1qg+UfUYzty+mZ3cEbIIX03iAk1bIkT5QOpyUkikFh159Z2mkUkeMEy45qNJBXL9RbdgPZ11yCig/SuIu4x7R8IX5yCfcTboqTEuC9mduYGvCOfx8RdxAyiTnqiRBrcNAVcxwvXTfLnIRuT55oe+t7zEl62/uRQUA2AdPVxH0RQjs4nErWhNTgQvJYBu5K/9fZXYihfjkr5hTPe3I4Emnjl4xSH1KT7ZP1DcmK2xBfRxFahZLCya1xbVNWKXrwnRksRh052O/5AQtDBdIPp1Clqp1Dw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ec2e56b-d24f-4105-85cc-08df513ffeda
X-MS-Exchange-CrossTenant-AuthSource: DM8PR11MB5653.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:19:01.3031 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mjleHar7u0V6+bRP6pyyaTccNuyPQWwVjEEZ4R3LBKFPiXsm9roz/yfqNTeYJmtr+nbpGcXvwzhZFGT0Y8nGkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF7468F7991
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


On 03-Dec-26 11:23 AM, Kevin Traynor wrote:
> On 12/3/26 10:03, Radu Nicolau wrote:
>>
>> On 02-Dec-26 8:19 PM, Kevin Traynor wrote:
>>> On 10/15/26 15:13, Radu Nicolau wrote:
>>>> Add support for IPsecMB release 3.0
>>>>   - removed all _BITLEN enums, all lengths are in bytes
>>>>   - removed feature flag
>>>>   - use non const IMB_MGR
>>>>   - use IMB API instead of function pointers in the GCM PMD
>>>>   - remove ZUC 256 support
>>>>
>>>> Signed-off-by: Radu Nicolau<radu.nicolau@intel.com>
>>>> Acked-by: Kai Ji<kai.ji@intel.com>
>>>> ---
>>>>   doc/guides/cryptodevs/aesni_gcm.rst          |   4 +-
>>>>   doc/guides/cryptodevs/aesni_mb.rst           |  11 +-
>>>>   doc/guides/cryptodevs/features/aesni_mb.ini  |   2 +-
>>>>   doc/guides/rel_notes/release_26_11.rst       |   4 +
>>>>   drivers/crypto/ipsec_mb/pmd_aesni_gcm.c      | 267 
>>>> +++++++++++++++----
>>>>   drivers/crypto/ipsec_mb/pmd_aesni_gcm_priv.h |  31 +--
>>>>   drivers/crypto/ipsec_mb/pmd_aesni_mb.c       | 107 +++++---
>>>>   drivers/crypto/ipsec_mb/pmd_aesni_mb_priv.h  |  53 +++-
>>>>   8 files changed, 356 insertions(+), 123 deletions(-)
>>>
>>> Hi Kai/Radu,
>>>
>>> I have a question about 25.11 branch. 25.11 branch was released with 
>>> IPsecMB 2.0 support and we shouldn't remove that support or any 
>>> features.
>>>
>>> However, IPsecMB 3.0 is the latest on any of the supported Fedora 
>>> versions since F42 was EoL. If IPsecMB 3.0 is installed it causes a 
>>> build failure e.g. [0] which is not good. If I downgrade IPsecMB to 
>>> 2.0 or remove it the build works.
>>>
>>> If I backport this patch (ignoring it removes functionality) there 
>>> are still build errors.
>>>
>>> So the options for 25.11 would be to:
>>> 1. add support for IPsecMB 3.0 while maintaining support for IPsecMB
>>> 2. add version check on IPsecMB and only build ipsec_mb if version 
>>> 2.0 is detected
>>> 3. document that IPsecMB 2.0 must be used on Fedora and let build 
>>> break if someone has IPsecMB 3.0 package installed on Fedora
>>>
>>> I would be happy with option 1. if it's not too intrusive, or option 
>>> 2. I don't really like option 3. having a broken build on all 
>>> supported Fedoras.
>>>
>>> What do you think ?
>>>
>>> [0] https://github.com/kevintraynor/dpdk-stable/actions/ 
>>> runs/46484286815/job/142080239593#step:12:2399
>>
>>
>> Hi Kevin,
>> IPsec MB version 3.0.0 or newer will break any DPDK build for 
>> versions 25.11 or older, on any platform. If you have version 3.0.0 
>> installed you need to build DPDK 26.11 or newer, there is no way 
>> around it, this is because the 3.0.0 release introduced changes that 
>> aren't backwards compatible.
>> This behavior is documented in the PMD documentation, where depending 
>> on DPDK version you have a range of minimum and maximum versions for 
>> supported IPsec MB library - and for 25.11 that range is 1.4 - 1.5.
>>
>> Regarding your proposals:
>> 1. It could be done, I have to look into it. Probably not the right 
>> approach considering that we always had a min-max range of supported 
>> versions.
>> 2. We currently have a version check only for the min version, maybe 
>> we should add one for max as well, especially on older LTS releases.
>> 3. Already documented, as per above.
>>
>> I would recommend 2.
>>
>
> ok, thanks Radu. I sent a patch for 2. here:
> https://mails.dpdk.org/archives/stable/2026-December/061961.html
I ack-ed the patch.
>
> fyi - there is a similar check in qat with a fallback to openssl, but 
> it is not causing any build issues with IPsec MB 3.0.1, so I didn't 
> update.
Yes, QAT is not affected.
>
>> Regards,
>> Radu
>
