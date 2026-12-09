Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B734E606A339
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 09:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MLwPRMV7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A3CAC4026D;
	Wed,  9 Dec 2026 10:32:09 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id F1CA64013F;
 Wed,  9 Dec 2026 10:32:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796808728; x=1828344728;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=9FuLiiUYQ+DtAXkR9Je0PtlXPoWjkEjewLG9W2jFDMI=;
 b=MLwPRMV7UPsZdgQA99ePgRXbSoIVKTMBbg3+z68lRddenm24zjNTUgln
 aDhs0d3cFNWWZr8BAX8lxeEXNdZ+22h3ubDNSjpKutwxOLfx+80OTkOLI
 3hTCttWozIV6E01UkZ67dXMyGvveQq88MH9PetvvgP4T2tDj2U0bzNfN8
 xmAp/JqdQmf7vvOiODJSs0d/DVeZhgc8Mc2pIKRpPPeHOz4V9uOBWVkns
 Rs1/6/5aT8pjzE+mQtX82/T+SVqsLr7mWgeC+xcpcvs/DA+gRLebDQNLp
 HrfLqUWvx7z+bAd1wFS298IXEU8gjY2YHyK5gp6zpFgyQ5lLnDT/ueURv A==;
X-CSE-ConnectionGUID: vHmNW4akSt2/TaMqncAX6A==
X-CSE-MsgGUID: CForo5GRSUqYBguUQpjRLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5795944"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5795944"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:32:02 -0800
X-CSE-ConnectionGUID: szEwFFLqR9qUmUtgjR6mTQ==
X-CSE-MsgGUID: jhhRGGZRRpqJG4QafT1/7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6717914"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:32:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:32:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 01:32:00 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.47) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:32:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W0mrXDosQl9mi0Q6xc+mjhYQFPknTpEHP8zMlORnt/KGcY2jBJtdRe/mQc0ULHC0PbMnJQFfQ8GeO4Fzkn0yudEqsqkBpEaZ/exA/sjHNQS7rPmG1EYIJXlZafZGzsitqrVeaT+TLOugxtQsebGSISamfdIDEFJAX5tHRMzZ7FUSeC6P7F49+++Bdprq6sMCCg90J5t8Xlpnfw/mJMU+Hf+KVs4j25RCZt/3raTdNHrwlntJvqxkIMO/ON3qKpRfSmBSBx3NWxD0zMTf/PtfFs+O9xaU4dNRwh/Rg+mIYR4Gmb1HdMDjMjtXt7HAvslVX8XoTrU1A1pZVWKtQEJmdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9FuLiiUYQ+DtAXkR9Je0PtlXPoWjkEjewLG9W2jFDMI=;
 b=Dquly16Q74TJWKKXTWA2kbwK/AiEapjHLKymk4gOhZUomf9oqIQWLPFaMe3uBOruUdszXd15SPaCbVB6vtmua36z2LC2qsCELD29KOewpX0gTyfk1ZV1r26KHDEobO7v/DJd9ytyyTJYrWwqIp3wvmI9bgc6Tp1n2vSsZCWa4xYsqK4zoiz1k8wDEHmd8pgvgpEXQ40BMfPITYrun7J8GEVuDdlQBDsRyefZn5ExJT1A9THtS8l/e7IxG2f/itGLrFZjvWghOvmFresaGmMrDy6Hv/6VX+mqvXV7hmt5Vo/kW+RJJZuaxdpATUCiPmPffOaLibLUNGYE4sRPee7RFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS0PR11MB7442.namprd11.prod.outlook.com (2603:10b6:8:14d::22)
 by DS6PR11MB446038.namprd11.prod.outlook.com (2603:10b6:8:468::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:31:57 +0000
Received: from DS0PR11MB7442.namprd11.prod.outlook.com
 ([fe80::cc14:6cc7:5da1:8282]) by DS0PR11MB7442.namprd11.prod.outlook.com
 ([fe80::cc14:6cc7:5da1:8282%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:31:56 +0000
From: "Dumitrescu, Cristian" <cristian.dumitrescu@intel.com>
To: =?utf-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, "stable@dpdk.org" <stable@dpdk.org>, Alexey
 Simakov <bigalex934@gmail.com>
Subject: RE: [PATCH] table: fix overflow in rte_swx_table_selector_create
Thread-Topic: [PATCH] table: fix overflow in rte_swx_table_selector_create
Thread-Index: AQHdc4KLs5xNyus+IUGb1mO+TdvXcrdUivwAgAAOHVA=
Date: Wed, 9 Dec 2026 09:31:56 +0000
Message-ID: <DS0PR11MB7442E653CB5651CC7E1F43E6EB552@DS0PR11MB7442.namprd11.prod.outlook.com>
References: <20261113142559.5730-1-ms.bulatov7@gmail.com>
 <CAEyM3Y2fnjLq+y9KRJXM8v4=frt6hk63uTZyjvW_-PPgdKZ6EA@mail.gmail.com>
In-Reply-To: <CAEyM3Y2fnjLq+y9KRJXM8v4=frt6hk63uTZyjvW_-PPgdKZ6EA@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR11MB7442:EE_|DS6PR11MB446038:EE_
x-ms-office365-filtering-correlation-id: 581db168-9698-4f27-b849-08df55d744a6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|22082099003|18002099003|38070700021|56012099006|261022075727099003|261026121527099003|261021123027099003|261021121427099003|10067099003|261102123227099003;
x-microsoft-antispam-message-info: ccUVxm0wD5KZ3moHCPl/vMQT6EYTvtcQpPl8Ija+a1U58mx6pp5C+Vf2yIBxeGgfGDXUOkcdSi93n0pSC4xbBrE1XCxpiHIuE8mCeA4pfGzXLPRMyKgDi1eckmMV07NdeX5W0bPXk/T8DEjdrFOPXuIAwGPSEMReWdC8wEAQouFDqpnopPTaiTXCloAI8HJ/kUvL225Ulpxe+04f8MAV9Olzwwo/13QrcnCibkhTux58yG6pKNdlyoC5Q9OEafhIGaxX7EZ0x+WXoiQBLKCLXtchvuWO48tx1szNxvqiFqpeC3d3RrGDfSHAuwHCQcinorFX9dfmGOEQUyZqx7S/RL4Gmmz2eEQq4PMOE+iNs+4su1EFs+m+y0uSrDVTZSxHicY+QXKdpcWXX04Vxf/3WKJ/uky2TUX8z7O0m01dYLhXEsKUWGOrQ22R2KHfKPdDQx5qJAyZGSGBf7p6NyJEvOaq247Omw+UA7fPrhOSOlZ8jx4dy4ELSviCYHE52b/NfKckFok9eclj4X3jZHWeDhda6LI+azlK6eSvfCucH/HfXk2qzwV25t3nP6KU6ULGtGZ8tS0/mndoEimT1I+RTZY5blsIX28IzRijjKp3Srmzlye2TrGxpm5w2nD1mODbCrwHyy22CG3jfIVRi4K4DA+bxoJchw/TVu1w1htQagTqMFz0tEANnZWlM6aj0QTDM6z+F2XkFr0OO0XVowQl3mo7DJVKFzsxE682yueCq+c=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7442.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(38070700021)(56012099006)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TDBKZ1ZDRlhaZVJVRXF3VmdZcGloUHVoaW1FV0w4aEJjR0g2aXR1Zkw4Q3o2?=
 =?utf-8?B?Q3BCNHJPdG52QXpDVW9yc0MyUFBSVnRKaHdVaFhYNFpWTmc0dkthZGFIenRh?=
 =?utf-8?B?VE1pWm4rZjBRaldTNWhLdXNFdlJFMWxZQzJ5SDJFQjJudFBseEhrd3ZWVnNS?=
 =?utf-8?B?Sm9DYzhhUnREVzRTeHllbmpwZXRuVzRud3FudnIvSEF2cE1uSFR1SXE3aTlN?=
 =?utf-8?B?dGs0TEIwTkFOTVM3TzdjN1hZRFlnL3pJc0dJdzB4WUVaM3VIa0JyM2RtaVJm?=
 =?utf-8?B?RnlPWTIwMkh1V3JWdnZobXJuSWYrUm5vQzc4NFM2dFZJZUNQRHl4RE9jZXJX?=
 =?utf-8?B?eWRlS1EyZllNSU9QTGN4eStUdDVPc1RQU2dFZ3FDY3I5VS81MEdPY3dsV3ZZ?=
 =?utf-8?B?c1A0ZEFOODVnOHFjSFREN3FjbkpMNjlORE9CWlpMUDRaanRZeHpWM3hIY3NY?=
 =?utf-8?B?aGxsQWFzVlE3UlhVTjVTZkd2dEdobzJwak1sSkNseHBlWUtOL3QrVTZRRDBH?=
 =?utf-8?B?bTdQMEhRL2x0ZFpWWGwyYnQvY1FiRzhmZTMxMlgxSGJ5NEh6NUx1c2w2RDVn?=
 =?utf-8?B?OTVVRjQ2TW51aTRzbzhZUmZDNGhnTjJLbUZrQTkwK1RHTzJUdURFSkJGNThw?=
 =?utf-8?B?Mm1MOFhRN2lodmdUd1ZKS2hXaUpkMWRHOUFYTVR2R21HOU5DbkV5U3lFbFVR?=
 =?utf-8?B?SEpWb21QVG1BQ1Y0Z0Nwa3lNbUR2SGdQSXdIK1Uvd0dYRGo3WnBiTW5lNzQ2?=
 =?utf-8?B?WnZVQ2FGOWtOU0NhSDBsSXhETEE5b2R6RTBVdHFwWFBjWlkwL2o2WWdQT05W?=
 =?utf-8?B?NTgvV0FEcGdvcXozTEU2dWNqMzZMVDRyT242OWVWMnRVUUNRYnR0akQxMEJ3?=
 =?utf-8?B?WEUzNTBhN1FuVE9tWTVJZkVCV2lERnF4ZURNMk1NWDQ3TzVHaVB6azNRTTRr?=
 =?utf-8?B?ZGJ6QVZvWGtLV3Q5UEhlMlduVEorcXJEM2NTdFdJQ29mNG9TOTdoMXlHcElr?=
 =?utf-8?B?TE94eWd1QzhGYUdyV2FBY1AzS3dMZG83ZWxxM3pMTlNGMWppZGJjQTdjYmZo?=
 =?utf-8?B?VTlHRFlFdWcxbjlUYWJmdXV5UmZxSy9ZS1F4ZUwzSk9sVmRKUUJuWUJWU1VY?=
 =?utf-8?B?WXN2bGxLYi9jWWpXNjRzYmRqYm5JMzlVd0ZScnBnZ29ubXR1M1ZaSGZQaS9E?=
 =?utf-8?B?RkxFc3B6RzYzcXMwaXMxZU1iRCtqTzJDMTQ0MC91am5MU0FhN01lZDBkeFhK?=
 =?utf-8?B?SUdHQmtreFJIWkt6ZVBjcVVyYWJxeVZSWUxlWVFqSEJjblgxM2d4Qkhyc0pW?=
 =?utf-8?B?WFEwQ0FIWjRxWjB6Z3Jud0ZoVCtObzY0OHhmRUhhY29UUUpMS2VNNmdoTzNo?=
 =?utf-8?B?OWJHejZtMEdJUUh3ZmU3T0dLaEloa3lpZjR5SFdwODNldktDdkU4VUczMzEz?=
 =?utf-8?B?Sm94TGxEWGIrRmhiYWpTVWx0SVQxMGJjRGZkNllNYWFMd3FEck1jVkhYTGRy?=
 =?utf-8?B?bzdwWXlhTTRmRXlqOXYrS0FJRVlFYnRwVGhTTU5IODhCNnY0L0VkRmR0S280?=
 =?utf-8?B?aHZmQU5jOXc1UEgwS241Z2tsOEpzM1NTSmdlZFFMbk4zQzJscjZIMG9ESllU?=
 =?utf-8?B?SWE0TU9QZWN0bHJZQnQvUWV4N0xJanpINFRmdGYwemlEa2NIZURSakprcFdN?=
 =?utf-8?B?VnFueWNYUjlZNy9FY1UxdzJadWp2VWhRWDVrMStPOURvUWN5c1cvWEppSFo2?=
 =?utf-8?B?RHJmS2JQdStnNCtmY283azhHWGsxUHZGVmxIR3I1UGd5bjlIb3pFUFFIQXNu?=
 =?utf-8?B?N3g0U0pGVU9HQXkvSTRVUkxKek1KMFF2Y0VmQnlSSGdxRFZ4UkE5TE50Ylo0?=
 =?utf-8?B?dFAxblJsREJqZTF4STRaTFBKNmxxQWlmV0tPYVF4UFgwUnQvZG9HVDh2dEhU?=
 =?utf-8?B?RkNQTG9kRStYVkdZWGx4MFRwa2FnVnJSYkp1WC9SOUx6aEU1TU1HTUMvZVhK?=
 =?utf-8?B?d3crYzh3eXNqN0VMcDVWeHJGSUlVVnZqVm43ZlFaRWRSWW5GbmttYXlnZUtY?=
 =?utf-8?B?U0x0M0c3Y0UzL2VLbGNWSFhKWTNqTUZaTDg0V24rN2ZEa3Y2ZktKMjZ3cXl3?=
 =?utf-8?B?L0pkNThlL2NNc240VnQ0WkorNmZmUFVsQVliWVVyVWh6REdsUVlxSTZuMjEz?=
 =?utf-8?B?NkdZYTZKdEt1QnZOUWdISW1xQkFpajFvS1c2REE5a1BraUtiN2kzaWQwM2VR?=
 =?utf-8?B?aEhHUGZUV2xqUmZiSlc1NGg1VU1VVkt3cnJ4WDhjRFVDOGlOZ0tKUVE5cXRB?=
 =?utf-8?B?dEpPRktxVmw2Y2xyb1ZpU3ZieHFpNWwxc2xoT3dCVVo4aStvWDhYbVpWbkRB?=
 =?utf-8?Q?lsC1QiuMwaPoTYsk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: P0XVpOrOl9dJ/BC/5uTrrWRF1lIy0FA4jqn9O+RtKDK/JNTolmhb6n2Vvz8uphSOPyRY47J0Lb3j7stHe4WUbRU7egrXZFRdkE36ld5aAp6TCFouheBWJJP5OF+bARfsBY21FnrIAT+mDK8z/k/rj1VSSIpMCcOHL3YYSCI7e163oTuitlAgHx3WmmauAyYePBLkm0ZikEaZvPchphviSD+cKzUUgq8jaDR6MOwHXN8H4Bxic0R9ZZ/Pc1hGIkvep41/p+E0ei43haR+2+ueVPQKf7I1u/bRnANwgPNdLcFSu5TdvNam5ZiT4SqgqKwcdLQIEhf48e6shUMvuixrXA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7442.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 581db168-9698-4f27-b849-08df55d744a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 09:31:56.7703 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cAs6To2WAwueO2xK2pOwOH1IGy5p22tAFlQBBn7Rxkf1rLiI61GgxDx+mX6ZZxSZrKS2t4mNLFyo35YLoerYjYKV1DGp1uwL6Ojgciwvu3s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB446038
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTog0JzQsNGA0Log0JHRg9C7
0LDRgtC+0LIgPG1zLmJ1bGF0b3Y3QGdtYWlsLmNvbT4NCj4gU2VudDogV2VkbmVzZGF5LCBEZWNl
bWJlciA5LCAyMDI2IDg6NDEgQU0NCj4gVG86IER1bWl0cmVzY3UsIENyaXN0aWFuIDxjcmlzdGlh
bi5kdW1pdHJlc2N1QGludGVsLmNvbT4NCj4gQ2M6IGRldkBkcGRrLm9yZzsgc3RhYmxlQGRwZGsu
b3JnOyBBbGV4ZXkgU2ltYWtvdiA8YmlnYWxleDkzNEBnbWFpbC5jb20+DQo+IFN1YmplY3Q6IFJl
OiBbUEFUQ0hdIHRhYmxlOiBmaXggb3ZlcmZsb3cgaW4gcnRlX3N3eF90YWJsZV9zZWxlY3Rvcl9j
cmVhdGUNCj4gDQo+IEhpLA0KPiBHZW50bGUgcGluZyBvbiB0aGlzIHBhdGNoLiBQbGVhc2UgbGV0
IG1lIGtub3cgaWYgYW55IGNoYW5nZXMgb3IgZnVydGhlcg0KPiBpbmZvcm1hdGlvbiBhcmUgbmVl
ZGVkIChJIHdpbGwgZml4IHRoZSB0YWcgIkZpeGVzIiBpbiB2ZXJzaW9uIDIgb2YgdGhlIHBhdGNo
KS4NCj4gVGhhbmtzLA0KPiBNYXJrLg0KPiANCj4gT24gRnJpLCAxMyBOb3YgMjAyNiBhdCAxNzoy
NiwgQnVsYXRvdiBNYXJrIDxtcy5idWxhdG92N0BnbWFpbC5jb20+IHdyb3RlOg0KPiA+DQo+ID4g
dGFibGVfY3JlYXRlX2NoZWNrKCkgY2hlY2tzIHRoZSBib3VuZHMgb2YgcGFyYW1zLT5uX2dyb3Vw
c19tYXggYW5kDQo+ID4gZ3JvdXBfc2l6ZSBpbmRpdmlkdWFsbHkuIEhvd2V2ZXIsIHRoaXMgZG9l
cyBub3QgZ3VhcmFudGVlIHRoYXQgdGhlaXINCj4gPiBwcm9kdWN0IHdpbGwgbm90IGNhdXNlIGFu
IG92ZXJmbG93Lg0KPiA+DQo+ID4gRml4IHRoaXMgYnkgdXNpbmcgdHlwZSBjYXN0aW5nLg0KPiA+
DQo+ID4gRm91bmQgYnkgTGludXggVmVyaWZpY2F0aW9uIENlbnRlciAobGludXh0ZXN0aW5nLm9y
Zykgd2l0aCBTVkFDRS4NCj4gPg0KPiA+IEZpeGVzOiBmNzU5OGE2MmQxICgidGFibGU6IHN1cHBv
cnQgc2VsZWN0b3IgdGFibGUiKQ0KPiA+IENjOiBzdGFibGVAZHBkay5vcmcNCj4gPg0KPiA+IFNp
Z25lZC1vZmYtYnk6IEFsZXhleSBTaW1ha292IDxiaWdhbGV4OTM0QGdtYWlsLmNvbT4NCj4gPiBT
aWduZWQtb2ZmLWJ5OiBNYXJrIEJ1bGF0b3YgPG1zLmJ1bGF0b3Y3QGdtYWlsLmNvbT4NCj4gPiAt
LS0NCj4gPiAgbGliL3RhYmxlL3J0ZV9zd3hfdGFibGVfc2VsZWN0b3IuYyB8IDIgKy0NCj4gPiAg
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+ID4NCj4gPiBk
aWZmIC0tZ2l0IGEvbGliL3RhYmxlL3J0ZV9zd3hfdGFibGVfc2VsZWN0b3IuYw0KPiBiL2xpYi90
YWJsZS9ydGVfc3d4X3RhYmxlX3NlbGVjdG9yLmMNCj4gPiBpbmRleCBkNDJmNjdmMTU3Li5kOTc2
OTA0YjdkIDEwMDY0NA0KPiA+IC0tLSBhL2xpYi90YWJsZS9ydGVfc3d4X3RhYmxlX3NlbGVjdG9y
LmMNCj4gPiArKysgYi9saWIvdGFibGUvcnRlX3N3eF90YWJsZV9zZWxlY3Rvci5jDQo+ID4gQEAg
LTI4OSw3ICsyODksNyBAQCBydGVfc3d4X3RhYmxlX3NlbGVjdG9yX2NyZWF0ZShzdHJ1Y3QNCj4g
cnRlX3N3eF90YWJsZV9zZWxlY3Rvcl9wYXJhbXMgKnBhcmFtcywNCj4gPg0KPiA+ICAgICAgICAg
LyogR3JvdXAuICovDQo+ID4gICAgICAgICBncm91cF9zaXplID0gcGFyYW1zLT5uX21lbWJlcnNf
cGVyX2dyb3VwX21heCAqIHNpemVvZih1aW50MzJfdCk7DQo+ID4gLSAgICAgICB0LT5ncm91cF90
YWJsZV9zaXplID0gcGFyYW1zLT5uX2dyb3Vwc19tYXggKiBncm91cF9zaXplOw0KPiA+ICsgICAg
ICAgdC0+Z3JvdXBfdGFibGVfc2l6ZSA9ICh1aW50NjRfdClwYXJhbXMtPm5fZ3JvdXBzX21heCAq
IGdyb3VwX3NpemU7DQo+ID4NCj4gPiAgICAgICAgIHQtPmdyb3VwX3RhYmxlID0gZW52X2NhbGxv
Yyh0LT5ncm91cF90YWJsZV9zaXplLCBSVEVfQ0FDSEVfTElORV9TSVpFLA0KPiBudW1hX25vZGUp
Ow0KPiA+ICAgICAgICAgaWYgKCF0LT5ncm91cF90YWJsZSkNCj4gPiAtLQ0KPiA+IDIuMzkuNQ0K
PiA+DQoNCkFja2VkLWJ5OiBDcmlzdGlhbiBEdW1pdHJlc2N1IDxjcmlzdGlhbi5kdW1pdHJlc2N1
QGludGVsLmNvbT4NCg0K
