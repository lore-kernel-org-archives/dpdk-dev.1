Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01381606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B6ADsTbd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6170840EE4;
	Tue,  8 Dec 2026 10:48:02 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 4BA5B40431
 for <dev@dpdk.org>; Tue,  8 Dec 2026 10:48:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796723282; x=1828259282;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=1wLxMZ0YYHPZDS8hvcAEXZ+rXzMOhybdI9/mAzjReEI=;
 b=B6ADsTbdkY2THc2+gQ9aKY/W/o90DMTFHL3T2W2jgnbV4mcf9EFanNGs
 FvjY5Sm4lfRo00kxakdI8VbPblkKhjeKufmcRnr1hyMxCAbgbkjFLwCij
 st1lFCKxc9PZi4LJAC5zUN5Qh5stSEMM1L7A1BxxpxqD5nsU5eLQ+y3Dv
 AtMENdiUlVccaCbf3e4Uu2fHyGZ9TLxtsRjL48WXGqD/ZVaSyslzYYe0d
 Gqabr6+TNWV8yk+GK50fFIbiyDZ+mjeUiWagZ1rGSdzy+gPt4IbwK0zGj
 jrWyj9GxkWL9FcB9brQQOxJMI3SOGAmEOyRbT7OUo2HMK9O3b50COQpkh A==;
X-CSE-ConnectionGUID: au6gHbnAQKW5yWds6/0jsQ==
X-CSE-MsgGUID: eE0b9YT/RyqF29Ikopz61A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5677548"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5677548"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:47:59 -0800
X-CSE-ConnectionGUID: DdAnFDuzRuOTvBIrzMfNpw==
X-CSE-MsgGUID: YtCSrwcXR3Oa0eTPnfbbjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14879652"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:47:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:47:58 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:47:58 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.66) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:47:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r4i9LHBvq5laQE27E65vcy3VZB+wx1xmwVoXh4YheUSXp5J8uB94oPBt/2B1PegdQOMj+8cLFjDFloEcOw2KOTk3HD0dDJKuo/xTCi61EsuZr2Vrbt3lXtkh6gaFYNNeoKY0wRI0xAjGgf8enza45WI8g51v1S0xdq55hNSUZNCVUo48e6mq5Q6sRv270lyRcdyuVZ7HAFcYUUI4vOH4+4f/VJ635p4YnYMBq2GGHxiIGwdL+VA5tvvGj8zeLvKcsSGuXC3OLcZ2k5ctCChgizB6Iqi4Zp8vgungnnsJOKvvIGlX1IVMGoOE7kJMGL43coFhTUIF/8iajYxF1YMfxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1wLxMZ0YYHPZDS8hvcAEXZ+rXzMOhybdI9/mAzjReEI=;
 b=rs1TNdabcvRKEtR5mFCr0K3FPs8LR79AL/FJmfRFvfxTrGKX7fTmy5ap6n7J4yIApBEiKg8iN6ZQgXqiuLiW6aXo0lKJHq/fm1THWW+tPlABNYhDaNR2UmP1mrtr6sNAQr4STwhlNcjTyZW9lH7ySAXU+AXTdYRypLSFCcBESZ4HLMfVMj9gTI+1tvpPm1x1kvctbs7ElUTkKinrBnFobwag2GQWt9zgpSW6GoyPOTXm5bEwQ/3K2Ndpg8ctr2J1GmAycopDDZRHWyeJGtx4S2Pi053Jikw31FHPrZBBxrYaL8j/jC2D0jih7OYBymmjZp7kRDgc3ekuxTNH5+bQCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB6378.namprd11.prod.outlook.com (2603:10b6:510:1fa::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:47:50 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:47:50 +0000
Date: Tue, 8 Dec 2026 09:47:45 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>
Subject: Re: [PATCH v5 00/68] kvargs: add numeric conversion helpers and use
 them
Message-ID: <axfSQRr4e9sTYclH@bricha3-mobl1.ger.corp.intel.com>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
X-ClientProxiedBy: DU6P191CA0058.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53e::29) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB6378:EE_
X-MS-Office365-Filtering-Correlation-Id: b07ccfbb-d46d-473b-c5d3-08df55105252
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: k1thiz7GsPLxDieYB92ckclnJgx9akLmI5bz34fF/t7zfvJbTdchGyF7o//mcpg6fAbiTMEE53GWNv/dTrNWoJQ5ax16kAd4S1TKbVZbp3QplGZ2AeMEdHOYuACbnjcczV8HFWvaUpVAcLA8MILbi6aSN96pxSxuiIN25EjD2+Cvtp44nXDEkd+weK+EmfCJd5YVZgjJhY6obpXpg1YwcKvQtP0SjyZsYwKHL7691F2uSWzVeZh9o2ETJRubrT/GJSZadYvfGC/KRRyidPNz0AhK8wPsad2/X4GtYOl1sEcsry/2E/mCODAm7S3ojTCeH8GsKp7ZqIEb1Cs8iYzeTz02rRNKBmY2/lTGJvPhdz/QyvrsfkYnlW1y92v3Zfs6BeUdKI89jOAlnfYpbsLtSQmaeEbCDtW6Z7mGOJIBC1X1ErBYRnmi9WlWg1/vRM+Sxa4CD9OlE3zHFXrWkwtf/4gqjk6yDxmAtYrTSF1Q16h9lec8c4Lb0gipHghwRVAO/jrmBD5ZJr2anhm7Ad/R8UWc3bd4NOqsAEKJUUe4ASfXpTfREU15zGvIgmEvit4iuJW62+hg79EjPYiReViMmMrnxc+VoP4RO7HjAm44U6Adfu90ZzPDFNFbIQiE0bknhAKqOR9MTX41XSzcbogxhk3ACaJ1WBMKszAZqcloExg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGd0RFh0WC9vdWdQa1J4ek1BQTl5N0ljOWEzR3JsSE5UZEJkRzE2T3NkTWZR?=
 =?utf-8?B?RDRxVjdTOTlBSFNqWFVuSnI5dmZwcS9ncjBoSTJDcDMzazN2ODlyMFdPTkti?=
 =?utf-8?B?d3ZTNU12WFA0NEdXMUZJeTdkWVRHSnpmV0RYUE9Nd3FiWjFUT0NYTTdhSXVw?=
 =?utf-8?B?WkVXcDVpWWU0UXk2MGFoZjFSL29oMEVhcHIwNklIM295eG82bGxaZ0RRUFVs?=
 =?utf-8?B?eTh6S0tEWWgya2NiR3ppR2h3Y1o0c0IvMmxwa1lZVDN2T09iV1RnNStIbUdF?=
 =?utf-8?B?L01RMDlzV3hQZEJGc2NoWnRZNWdESlRYcHpmcGJWOVlxNnp3RXpZRGFLQldU?=
 =?utf-8?B?emVlOHpxRDNwQXdoM3I0cVVEa05YSzBxNnVpUlh4WGE2NFF3bmFKTUp6QmEv?=
 =?utf-8?B?ems5dm5xa3laeUY3L29MZ0thSmlCWElKWmhwdVE1elFvbnREVlNDY29LWnoz?=
 =?utf-8?B?akFuS1UwemhvK3U5UWsxUklFalJvaXB1bjQrMzR4dElIWnBFN0E5alhCcVJO?=
 =?utf-8?B?UHF5Ym9tTTVBRTJBSjhUaFl4RXk0MG9KWUVLY0tLeExBWkhieXJXeU5naVJW?=
 =?utf-8?B?b1ZMRWVqZUp2eXFmN3p5d3hqZFJaQTE5amlKNFQ4RmVzaXVaNDQycW0rR0xs?=
 =?utf-8?B?QjdYWmFGdmFqRHV3cHlrV2t6WUprbzI1SnZzUmRJUzZsa1prY0tub2tsNlZi?=
 =?utf-8?B?dXE0S0h5N2VIRm1HR0NXdGZVUTBYdnYzeWltZXltMXZJdXhRVjY4WWVFL1hj?=
 =?utf-8?B?dkhhSjBKMUNiWGxDS21TT1kwMEoyaCs3SUVGNTRWaURjSXFMandBNXFaOW1N?=
 =?utf-8?B?dW5rL25HQUhHM2NYOWFqT3pCaHZrcEgvSjdOSU4zdjR6NjRzY0FjcSs3S2xV?=
 =?utf-8?B?RlpWQlBaSWVpK2VHV2JNM0tEeU1sb2QyWXRtQ0tUQ3hZS1k3VWRIdWJNUWdq?=
 =?utf-8?B?d1dNcWR5Sk1HbGJEa1hmYXRhbnc3K0xIM2ZiZmhFWXlISzdIY1FmQkMzUTYz?=
 =?utf-8?B?ME5INjZ3MUVwRWorbDNiUXEzT1FDLzJqNzBNblNXTlhiWG5VUHJGeHRIaUtq?=
 =?utf-8?B?bFFDeStZeGE4V1dhUFZJWU0xREllZ3dpbE9pSUhqL3M0RXowdGJzUktJWk5W?=
 =?utf-8?B?bGVhaXl1eThlTkkrenZYTys4anhqaEp0UDJ3aUlZVXlUTlpFMnJJNXNTUnlJ?=
 =?utf-8?B?S2Z4U01saDFXeGdLbVI0T1hNUThBZjUwQks4aEVmTEVGRStqWmEvSEk0bEpX?=
 =?utf-8?B?eXFLMjdUL25pajhhNmtlQUlyRmtERDZvR1JPclZxcVdacFBFMm1pYWVxeFZj?=
 =?utf-8?B?VDdudDB3WFE3ZmpKWGZQN2xLNE9XKzZyczRyTVFHTmN4M01aK3ZJWHoxVmY3?=
 =?utf-8?B?bmFnOTRUTkZ2b3dKQVdKTkhtbU9jemFvQWd4dksvbll5aUM3bHA4RHAwSWFm?=
 =?utf-8?B?eFNhK1hHTkJWL0U1WHZZbGJEcERhS1pldENpUDgrQWlHbnNrbmhDOENCZ2Yz?=
 =?utf-8?B?WjJTN0hGekhhcXVzazlWcm1yNjl3ZkZ4QXpkYUdzZ0lYdFU2REtRQXI0TWU4?=
 =?utf-8?B?MWliTHY1VDRkWEE5OWY3YTE1d1FkdXVUU2pVSVpPdHphblV4NnQ5NnRxYXh0?=
 =?utf-8?B?b0IyeEk5SVdENTFpSDFjV0JUZTZRUWNtclJMdXU2KzRuak5YMFZTS0lHOVd4?=
 =?utf-8?B?QTV1NE9Qeno3cDlJay9YclgrN3RDaW9jZG1kS2huRXlLNWkvWGdESk56Z1JY?=
 =?utf-8?B?dHpTdVhjakp0ZVJMMDRVWHF5Y1NLMWZRVXhhYVNoTENVTm9LcnlSaTBRL051?=
 =?utf-8?B?QnF2bDN3SHR5Q0dleENITmFWRXVNNFpsQm5jbTZiYndCRXhqNGgrQkNwVGxv?=
 =?utf-8?B?ajZjc1NtclFQU1R1VHlVSk05SGRTUWgxWTZRTzFHdnNER1ZvV09FQ1RVS2Z2?=
 =?utf-8?B?NVJIV0tsOE5zclZNaDJabGdBUTRvcU5ZMUVUdHl3SHFwTkt0M0xPVHIzaFVV?=
 =?utf-8?B?dVV1anVmYW1nbVpMQ0dIU0diamVUV2tzYmIyT09oMnJ3cXhaQ3NqUVBuTmlT?=
 =?utf-8?B?enpUQm5xYjlKS3lkTXZZRG9Ock5nbTFuTEpjRjdFTG1NemtQdFNnZ0lFQnlq?=
 =?utf-8?B?RmxJNVdQNmdoeDFDWmNza1ZzVjVYanhrWXVZYXUyTTVQWHhPRE1LRmtvVXgv?=
 =?utf-8?B?V3IyWFZpT0o4bEI1SjlSbGdEd2VMZEV6U2pzTkNRaW10am1yNjBoZ2xXamlt?=
 =?utf-8?B?NzdyWDJTdXdnTWF4OXo1ck5HRytaQkZtT2pOQjZ5azMvbjNYM08vYXg4MkVr?=
 =?utf-8?B?N3VzdWY2UTJ4bURzMU5sL1VkcHFDMDF5allCaFdtdDFLNWZ2LzVNSkZwRXNw?=
 =?utf-8?Q?TTSXHhGQ0lu7MNmc=3D?=
X-Exchange-RoutingPolicyChecked: X7wdweq9U/NehZNs5gjn1g5764ibxP+/SaurBDJa/Vv4p/65a4JRQHIXta5sHXXs+q9JD+FBJzYENZMGwI0pyIvF5scpVPnnIbGapRuvwF9wuwbv0Ffl09D2e9Znl6fC/FWIp+CnC92dEAYZLEjhGk9FL4/Q9+ECNdnhOodx8WeNmnMy0ZzJBt+/aj+AyX0ljHSbBE3COOCTC9lG0mLUTsvnP4x23oq7CMjeb8T0lPyu4d3PEDgcv4JHV5poy1IqwMMp+r2boGuyVd8+p3k5qfFRo21xnjfeNG6LKxTc2tTsCyUWqfol8iwqRejNmk5OwnR9wX9xdBy8Ll1X6A38aQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b07ccfbb-d46d-473b-c5d3-08df55105252
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:47:50.0752 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qpKBNg9MEjJ7tLMoWSW9fQHLxThAuphAF8w9YWQ4EVC3Neav5z4F3yO9OD91BTQ9V/to1W6jl0iSUWY4bAMXKOqaBxBRIS7WSAd13gkqMZ0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6378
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 12:49:31PM -0800, Stephen Hemminger wrote:
> Almost every driver parses numeric device arguments with its own
> code, and most get some part of it wrong: atoi() does not detect
> invalid input, errno is checked without being cleared, the end
> pointer is ignored, the value is truncated before it is range
> checked, or base 0 turns a leading zero into octal.
> 
> This series adds range checked converters and ready made
> rte_kvargs_process() handlers to librte_kvargs, then converts the drivers.
> 
> Fixes (patches 1 to 7)
> ----------------------
> 
> These stand alone and are marked for stable. They are first so the
> backport does not need any of the rest of the series.
> 
> Patches 1 and 2 discarded an rte_kvargs_process() result, so a bad
> devarg was silently ignored. Patches 3 to 7 parsed a value through a
> pointer wider than the field it was stored in, which wrote past the
> field and in la12xx and mvtvm corrupted the neighbouring member. Each
> only corrects the width the existing handler stores through; the switch
> to a helper comes later, in that driver's conversion patch.
> 
> Patch 8 is a prerequisite: rte_eth_from_rings() took an unsigned numa
> node, which cannot hold SOCKET_ID_ANY. The parameter becomes int.
> 
> Library (patches 9 to 11)
> -------------------------
> 
>   rte_kvargs_to_uint/to_int/to_hex     convert with an explicit range
> 
>   rte_kvargs_handle_u8/u16/u32/u64     store into a typed variable
>   rte_kvargs_handle_i8/i16/i32/i64
>   rte_kvargs_handle_uint/int/long/ulong/size
> 
>   rte_kvargs_handle_bool               1/y/yes/on/true and negatives,
>                                        bare key means true
>   rte_kvargs_handle_socket_id          -1 (SOCKET_ID_ANY) through
>                                        RTE_MAX_NUMA_NODES - 1
>   rte_kvargs_handle_hex32/hex64        bare hex mask, 0x optional
>   rte_kvargs_handle_urange/irange      caller supplied bounds
> 
> Values are decimal or 0x hexadecimal, no octal, no negative value for
> an unsigned type, no trailing garbage.
> The handlers log key, value, and expected range on failure.
> Unit tests cover all of them.
> 
> The new api's are marked experimental for 27.03.
> 
> EAL (patch 12)
> --------------
> 
> The -m, -n and -r options use atoi(), so "-m foo" is taken as zero and
> "-n 4x" as four, and the -m value is scaled by 1024 * 1024 with no
> overflow check. These use rte_kvargs_to_uint() instead.
> 
> Drivers (patches 13 to 65)
> --------------------------
> 
> 52 drivers converted. Local handlers that only did a range checked
> store are deleted, 42 of them.
> 
> The af_xdp conversion (patch 24) goes further than the rest.
> With some changes to types, like queue and indexes converted
> to uint16_t, the local handlers can be replaced by helpers.
> Likewise boolean flags can be bool instead of int.
> 
> The conversions carry no Fixes: tags. Where a conversion removed a
> real bug, that part was split out into one of patches 3 to 7, so the
> fix can go to stable on its own and the conversion here is a plain
> cleanup over already correct code.
> 
> There are some cases not covered easily by kvargs helpers, where the
> driver parses a list, or does more with the value than store it.
> 
> Range handlers (patches 66 to 68)
> ---------------------------------
> 
> An argument whose range is narrower than its type still needed a local
> handler, about 25 of them, and 22 of those rejected a bad value without
> logging anything. The new handlers take the bounds from the caller, so
> these report like the typed ones do.
> 
> event/sw and net/cnxk are converted, 9 more handlers deleted.
> 
> Behaviour changes
> -----------------
> 
>   - malformed, out of range and wrapped values now fail probe with a
>     message instead of being silently misread
>   - a leading zero is decimal, not octal
>   - boolean arguments accept on/off/yes/no/true/false and reject
>     anything else, including numbers other than 0 and 1
>   - socket IDs are checked at both ends (dlb2 accepted
>     RTE_MAX_NUMA_NODES, turbo_sw and bbdev_null accepted negatives)
>   - the four bare hex masks (ice hw_debug_mask, hns3 dev_caps_mask,
>     cxgbe filtermode/filtermask, ark Pkt_dir) keep their syntax
> 
Some general feedback on the set - which I generally support as a very good
thing. Have you considered looking at "argparse" library alongside
"kvargs", since both do parsing of arg values. Can the argparse library use
some of the common helpers from kvargs to improve its parsing of numeric
values? [Also, double check that kvargs is the best place for this, vs
having a common numeric parsing function in argparse or even EAL itself]

A general AI review of the series also suggests:
"Move patch 66 alongside patches 9–11. Let drivers use the range callback on
their first conversion, instead of introducing wrappers in patches 43 and
50 only to remove them in 68 and 67."

/Bruce
