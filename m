Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587D0606A323
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 11:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e44jO5C0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 93FA14027D;
	Thu, 10 Dec 2026 12:43:32 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by mails.dpdk.org (Postfix) with ESMTPS id 990DC40150
 for <dev@dpdk.org>; Thu, 10 Dec 2026 12:43:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796903011; x=1828439011;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:mime-version;
 bh=OETgzMKxZ2HcdAPAS+XiW/vBO89Iu8jFL35AeBL0cBA=;
 b=e44jO5C0E9belf2WcrYkJf1FVdruOh0h0jNDY8FXUOsx75aI0vq+BTaz
 9b8PsMEfo/KcX1Is4GQ3s+DxHEmA3Q8gM/JQUoWwwLJG0b0+qFLkb/3Ct
 0hs702hgRci+MZrHQnO+SBHnbUfnwjn57pjE+V3QSQ0HFb7q1Hpzz+AFN
 dcReC7dQPkUoKMKFdc3ZcHXUTFzmBuYw5MeclleAN5b54hlmrNADBLkUO
 52JrXnTh+pAyoQPINHRUHWHktINKn5fGq2GSJBm/eucvlgiHY3NW1+q0j
 m0nvNNYFttwingflJXKa3FYdAk9ToYojiRqYwd6IlmcXf4i6oFrmYRQtF g==;
X-CSE-ConnectionGUID: EKnsBTXnQNqWvELLm3occA==
X-CSE-MsgGUID: XLgELeuXSy2Yfoh6c/8WmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5901842"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
 d="png'150?scan'150,208,217,150";a="5901842"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:43:29 -0800
X-CSE-ConnectionGUID: uXIcSImdR1KLbecxU1MuLw==
X-CSE-MsgGUID: LMiQ0kyySNeHkYBQX1KSOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
 d="png'150?scan'150,208,217,150";a="15360486"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:43:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:43:28 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:43:28 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.28) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:43:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q8H96w0VLuiWcpmkgidPTgVIWeHh7UTrqiU9EbK0K9ZvHZM3wO1qM4EBLsfmhyHk+NVhLeqeJer8BepUeV07uBuQmq4Dw3IoJsMpzEvimSPR8aIZfmGaqID7zMI8/cdgkRzmdME1AnCONBgSRxbDeus98CcbPl9DAW7wvwAEN79MisHInTPVh5g+8Qo4aqytKAkV/yY4W1NK6QvDeaG3fhiyJSdMw4s/I7FRrYzsshla5Qi+Fyf1b0kKnJ7jRzVB8TFYnYIcLpePRxEOdtyIVor3CN8y+phvfMCI3+xwKPB6BQl92epMleb6lG4l5Dlqb8PBrsOaT6gR1BhmNrWNWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OETgzMKxZ2HcdAPAS+XiW/vBO89Iu8jFL35AeBL0cBA=;
 b=PCq9T+pHi8hrgFrPyOJxaLByRomcjfKlxSh4YIlxOsry4HlA22BHKGJB3FL/jJ3HhhZFcH184obbvX842Ge6AH4CpYlTlP3gYbMrlTI+iW2vTBZozDTE0YyALn6FOM4/GTCuZ88Q3ER8WWJL/Rs/szFI6HmJDE2Jsy7wwYU4U6xj9pRAp/UuIGrqSzm8gfFFy4vSG9tRzcyqFNHkIRCYQ4zhgJB1l2nRbAjgHzTRe8VOyyLwcVVuVLWtlQgEWcS0fIpPY27VnkdDqaPzWv5fv7GFRdiv/sPFZfQEGmshhm5uVrUr52BkEy0/n352+LlPHtjLDQJPlb9Q/focGy3geA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LV2PR11MB6045.namprd11.prod.outlook.com (2603:10b6:408:17b::20)
 by SACPR11MB967231.namprd11.prod.outlook.com (2603:10b6:806:548::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:43:25 +0000
Received: from LV2PR11MB6045.namprd11.prod.outlook.com
 ([fe80::1f72:3d49:b6ba:91ae]) by LV2PR11MB6045.namprd11.prod.outlook.com
 ([fe80::1f72:3d49:b6ba:91ae%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:43:25 +0000
From: "Ji, Kai" <kai.ji@intel.com>
To: "P, Johnathen" <Johnathen.P@amd.com>, "dev@dpdk.org" <dev@dpdk.org>
CC: "gakhil@marvell.com" <gakhil@marvell.com>, "Kantecki, Tomasz"
 <tomasz.kantecki@intel.com>
Subject: Re: [PERF] crypto/aesni_mb: throughput regression with IPsec-MB 3.0
Thread-Topic: [PERF] crypto/aesni_mb: throughput regression with IPsec-MB 3.0
Thread-Index: Ad2CR2kmWqzE6jbRSva/mQbuO9IRAgGIMLWwAAyHPDU=
Date: Thu, 10 Dec 2026 11:43:25 +0000
Message-ID: <LV2PR11MB6045811579F15C6F6B9E479081542@LV2PR11MB6045.namprd11.prod.outlook.com>
References: <MW4PR12MB721322EA2FF251D79342EF81F64C2@MW4PR12MB7213.namprd12.prod.outlook.com>
 <LV8PR12MB91815163AEA604E14F6094FDF6542@LV8PR12MB9181.namprd12.prod.outlook.com>
In-Reply-To: <LV8PR12MB91815163AEA604E14F6094FDF6542@LV8PR12MB9181.namprd12.prod.outlook.com>
Accept-Language: en-GB, en-US, en-IE
Content-Language: en-GB
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-02T10:23:27.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR11MB6045:EE_|SACPR11MB967231:EE_
x-ms-office365-filtering-correlation-id: ac8cb121-462b-4ba8-b449-08df56b2cd47
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|6049299003|23010399003|376014|42112799006|1800799024|22082099003|18002099003|261102123227099003|38070700021|260925021311599003|56012099006|260925021911599003|260925022911599003|10067099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261021135927099003|261026121527099003|261009223027099003|11063799006|4143699003|6133799003|13003099007|4053099003|4013099003|8096899003|3023799007;
x-microsoft-antispam-message-info: +iDaEA7Rdu69GkgP4TLIFUpm/sr7y9D1TsYqqklorF12TOZKjI8rL8lRpg7cvupamUcmI/sU1wuS/h8dRVDr3739Nd63tr4wbob8B1LDke/Wa+AmextX85P+HdSPtR+lllDfTs9C5xFBn281ukIh3557XkAwIXM681Wv+H+FKuH9mEtwFq2BkGZSzpmw7KfInOp+aS/t+Wixg+JA3vFQTsJC5lLtjPhWpP2Rm4ROFevvJaNOYi5mBaoYHAPxEGQqdsx8aCCeM4+Rm6O2fOqNimcLy+nHYx9H7LcWbqTjplNmdGerJwoOTMv4ARgjmel82ikrcH+HUhbAYzKUpt1bJJDTcM0PuV8jB/MI3dEM7/A3AuxO5eHIcjdHbNvlBV8iQDnqDeABNthB5yQ6/346YVcik752mqgNqFv/O9s7QDllQvbxrIVs4tmhU2nu1Cl9EILOdfHaNkOgUQbh2oPuNxqer0KhFFVbh1HB9lzlGL6hDWr1Bkltkq629B0r1C3ojcQP+kVHqTzNFZbu3dexMzWz/X/0CIxhGxcrcQHtUHewzldMOL/10LoYtZCdA+bVVj1ICLB7wmnW/ySiPqMk1ouDxSpmMDwJNktIPNpxNMaTk4+OJ0GU6A8W8h5PfrcIY1Os5y4QxB6tdoISoU3lIiK2kqY0AmdJ4o9jjO+NJZrepy7mzLlq/nt/1VQYG6Za
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6045.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(6049299003)(23010399003)(376014)(42112799006)(1800799024)(22082099003)(18002099003)(261102123227099003)(38070700021)(260925021311599003)(56012099006)(260925021911599003)(260925022911599003)(10067099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021135927099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(13003099007)(4053099003)(4013099003)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?a+0dSknUJvVnh96ycY9t71cmN/lrsHo4PVGYTCVxccv1RQSfQhXzdhU1L0?=
 =?iso-8859-1?Q?dlUvfZqCwhQHhnLBgi9rYH7jlhR7WMRInd/meidSGwgWboCltQRw1Nsiu2?=
 =?iso-8859-1?Q?qv+4jcNJRv5Lt9TGAzqy4rZF1OA7L33YeBVDoudO65uzY1z/ql8ckCf3C+?=
 =?iso-8859-1?Q?BdsvtVDI6od4ng5dMfmkqvenhQpPn1TaX3mZMqItEgcOkugVdXE/Z+aqG/?=
 =?iso-8859-1?Q?FMgcZWsg9LpT30FdtH5u0gh/tCT9/lDDLrmUAdsUR2ywg4j9jYTFkHBQpn?=
 =?iso-8859-1?Q?wixnr6RlAe3Ts5sF1tTkVhvV9wlwslA2mZkAS/4ov2Y627JrF21YsLImNl?=
 =?iso-8859-1?Q?yiYzvyLmv0x/0GMlYfOaIu832eNBRZ7Xfg3VTsjV1kzn7j7KwV6UinjRVC?=
 =?iso-8859-1?Q?v7owU0xh0i9h6u2k/GA0K6KR+e9euxi6Ph1pMYO9caysRKXWCA/mwOVJdh?=
 =?iso-8859-1?Q?/Ybo486M52SRsZc4+nJX7tH6x30wd79Ij7xq2FCaDTQZ9jdjo7aih2OLIK?=
 =?iso-8859-1?Q?5jtkE3yq/KCmds3HDZZU4ncdT3EFjefBCcWhIgiGv9CwJEFVeEXSbMJIbk?=
 =?iso-8859-1?Q?HSFJYQWyfVJNMN38N0j2V/G1MyEHeWRMy5CMp4+82xbYpmlZA86kMjvdkV?=
 =?iso-8859-1?Q?v3RFlHG3YuucyJ13ol6NIHUKkQdId9xdsVkap/JFGObZnvzuw8iz6icOKo?=
 =?iso-8859-1?Q?UAQZUhX1IaUhFnCCD95Bl6kn/3OTBW/ThsDCTVmd3TEwrWNP7hxwJ9994l?=
 =?iso-8859-1?Q?Tmfrzh4Hck9AvCCCx4FbcR2HzarGTo5oL7EgpKjtUMDM1Il6fWbWbHqiLv?=
 =?iso-8859-1?Q?IbTgw8Ljv9e25dAs2/s0GeN3+4UiPqCAwCX/nLW4zW/M6ZjxPUuanU6jV7?=
 =?iso-8859-1?Q?+L3MgA4MT7sP6oHmN7f+cPo9mWjcutCPD3mJuhUDT+9XU5QxEm01UGxzn8?=
 =?iso-8859-1?Q?XoS32oXdPuq51PjL3IG8DT/wT9ixwnnavQA+pVEEdelwyOXit3gx2g4tXi?=
 =?iso-8859-1?Q?wJzSM/fTVPr50e2R0UOlvK6C69KfTXUlTaOW/Ji2OEaau+guD0y1x9IG0q?=
 =?iso-8859-1?Q?v3osPUw0D73t6keADoZWwcBWXrnbkg3qOAAIAT8bzccifHjltqopV9gvMt?=
 =?iso-8859-1?Q?whS53137WAtKYiTBaFUIZFP1B8ENQN6e9EdeyC9mZwBt37iDDFSrcqQN0K?=
 =?iso-8859-1?Q?fMhFA+vjjd3Uznd7sVxUGSUQOXUUTwzWdmOZtGh2SD2geFHPRgWPgu2tH8?=
 =?iso-8859-1?Q?aTdEnk3/rAh/WXG9KZEltOhQuOVKFJITLO3A63Uq8ulmr3Md6GowTagMLy?=
 =?iso-8859-1?Q?yQnInY1fAX+RBqPkLlaJ/pSe7vHg8s+UzG1v/sSsi/G6LcHDGTHzB+ARG1?=
 =?iso-8859-1?Q?KUEB0iutpZ5/3ROVVTHprKh//YoQh47k2HNoHENpzYE0V42nBWIjLnpkZB?=
 =?iso-8859-1?Q?tq5kNWMOtpZaPwAEWMYjafvluvQT7Njf3hOu7royS8NAyH7wUuNnEuFoIJ?=
 =?iso-8859-1?Q?qpYaoSSLrXwm1P9ui+jcOvABvxPkM3lqqSwpNrz0NoPS4Hs0H6D2/Az04c?=
 =?iso-8859-1?Q?WoLfPhQypo6oR+YOz92/JupAxSpGka/KzIIhy3NBmUeGQoYdlP08axJkhT?=
 =?iso-8859-1?Q?qt7467djqOUwSGPn4dXprjBBiLxB9czWVNdP0L0dgMgZyUBuA05ChJi8FG?=
 =?iso-8859-1?Q?xmb3hmIYeOS+UvRYpQSKP/PQs41yjpkaNsdLn6UuTBnti5TgOlnEUvhp0x?=
 =?iso-8859-1?Q?hE/T4v3mLwxPHLOvSMAVY0JNcX2ix+RSVnDqv8udgnOQHx4DdnyUfFrpva?=
 =?iso-8859-1?Q?YM4djDgzqA=3D=3D?=
Content-Type: multipart/related;
 boundary="_004_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_";
 type="multipart/alternative"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IsqBO9O4kJmwtyg+QNMFv1dIsfX3EpPLz1d7qFfinHHVdemJ43rxHZ61xNdUYW+BjdLewOQnM8pBJFihnMqeXOtgttXr/0hGnQuI8RArjX6Rpw3QrryfG5wywPh+gq+hwAq3MYCJjZGUDz5lfxpt3FLxoHqhFdiuv3vElH7O4dRHgL94ABzk88WkmBtEl9/tEPwmbI24VCrECoD5hvvjYWqE9k16LUJDTbBZKEFN/FeVXUuJiL476AoM9VHjy0W58nJ2FnqTVAJS5H/QP5fPLR5SK8eQqwcyW3GdFWnt5tjZs0i0Lewxf9GlK+Sscf/KSvwncJ+tCXnAWYLQOiNZnQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6045.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac8cb121-462b-4ba8-b449-08df56b2cd47
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:43:25.7997 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Qgpv59nn8lqQRQ1vN4GrUAgXGfcUiFxCnFHrIDvLUjl4fzE7rnZYkvzyFd0CtvPEoJQzrjhu+FPM63w/MhsvPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR11MB967231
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DC_PNG_UNO_LARGO,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_004_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_
Content-Type: multipart/alternative;
	boundary="_000_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_"

--_000_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Johnathen,

Thank you for sharing your findings and for raising this issue with the mai=
ntainers.

We are aware of the performance regression observed with IPsec-MB 3.0 in th=
e DPDK crypto_aesni_mb PMD and have been able to reproduce it in our lab.

The regression is associated with changes introduced in the IPsec-MB 3.0 re=
lease. Additional function calls were introduced primarily to reduce the li=
brary's binary size. Unfortunately, the associated overhead has introduce t=
he regression impact on small-buffer workloads, such as 64-byte requests.

Some optimizations are planned for IPsec-MB 3.1, expected Q1 2027, which sh=
ould help  improve performance. However, we anticipate that some regression=
 will remain throughout the 3.x series. Our aim is to minimize the impact a=
s much as possible, although this improvement remains to be validated.

Separately, Radu has submitted a DPDK patch that is currently under review =
in Patchwork.
https://patchwork.dpdk.org/project/dpdk/patch/20261208122927.140035-1-radu.=
nicolau@intel.com/
It optimizes a conditional branch and is expected to save approximately 10 =
CPU cycles. Since this is a DPDK PMD-level optimization rather than an IPse=
c-MB library change, it should benefit configurations using both IPsec-MB 2=
.x and 3.0


In the meantime, if the regression has a significant impact on your deploym=
ent, we recommend considering stay in IPsec-MB 2.x rather than 3.0, provide=
d that the newer library features are not required.

We will follow up when IPsec-MB 3.1 becomes available, review the updated p=
erformance results, and assess whether further optimization is needed. Than=
k you again for the detailed report and profiling observations.

Best regards,

Kai



________________________________
From: P, Johnathen <Johnathen.P@amd.com>
Sent: Thursday, December 10, 2026 05:38
To: dev@dpdk.org <dev@dpdk.org>
Cc: Ji, Kai <kai.ji@intel.com>; gakhil@marvell.com <gakhil@marvell.com>
Subject: RE: [PERF] crypto/aesni_mb: throughput regression with IPsec-MB 3.=
0


AMD General


Hi,



Adding the relevant Crypto/IPsec-MB maintainers for visibility on the perfo=
rmance regression reported below.



The investigation is being tracked in DPDK Bugzilla #2166<https://bugs.dpdk=
.org/show_bug.cgi?id=3D2166>.



We would appreciate your feedback.





Thanks & Regards,

Johnathen.P

Project Manager

Ph:+91 8056224784

[AMD logo]

Johnathen.P@amd.com<mailto:Johnathen.P@amd.com>





From: P, Johnathen
Sent: Wednesday, December 2, 2026 7:29 PM
To: 'dev@dpdk.org' <dev@dpdk.org>
Subject: [PERF] crypto/aesni_mb: throughput regression with IPsec-MB 3.0



Hello,



During performance validation of DPDK 26.11-RC3, we observed a reproducible=
 throughput regression in the crypto_aesni_mb PMD when it is built against =
Intel IPsec Multi-Buffer 3.0.



The issue was reproduced on both AMD EPYC and Intel Xeon platforms. This in=
dicates that the behaviour is not specific to one CPU vendor or platform.



Summary



  *   DPDK 26.11 with IPsec-MB 2.0/2.0.1 performs close to our established =
baseline.
  *   With the DPDK version and test configuration held constant, changing =
to IPsec-MB 3.0 results in lower throughput.
  *   The regression is most visible at small buffer sizes, especially 64 b=
ytes.
  *   The impact reduces as the buffer size increases.
  *   The behaviour is reproducible across multiple runs and several AES-CB=
C and AES-CTR workloads.
  *   We did not observe failed enqueue or dequeue operations or functional=
 failures.



In the representative 64-byte cases examined, the throughput reduction was =
approximately 4% to 7%, depending on the processor and workload. Some confi=
gurations in the broader validation matrix showed larger deviations.



Initial profiling indicates that most of the additional cost is in the DPDK=
 PMD dequeue job-setup path, particularly around set_mb_job_params(). The I=
Psec-MB crypto execution itself accounts for a smaller part of the measured=
 increase.



We have not yet determined whether the appropriate fix belongs in the DPDK =
PMD implementation, the IPsec-MB 3.0 integration interface, compiler-sensit=
ive code organization, or a combination of these.



Interim recommendation



Users who depend on crypto_aesni_mb performance, particularly for small-buf=
fer AES workloads, may want to evaluate IPsec-MB 3.0 against their workload=
s before upgrading. Where IPsec-MB 3.0 functionality is not required, retai=
ning IPsec-MB 2.0/2.0.1 may be a temporary workaround.



We can provide the exact reproduction commands, software revisions, compile=
r configuration, and representative performance and profiling data to the r=
elevant maintainers.



A DPDK Bugzilla issue has been opened to track the investigation and suppor=
ting results: Bug 2166<https://bugs.dpdk.org/show_bug.cgi?id=3D2166>.



Has anyone else observed similar behavior with DPDK 26.11 and IPsec-MB 3.0?



Thanks & Regards,

Johnathen.P

Project Manager

Ph:+91 8056224784

[AMD logo]

Johnathen.P@amd.com<mailto:Johnathen.P@amd.com>





--_000_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Hi Johnathen,</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Thank you for sharing your findings and for raising this issue with the mai=
ntainers.</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
We are aware of the performance regression observed with IPsec-MB 3.0 in th=
e DPDK crypto_aesni_mb PMD and have been able to reproduce it in our lab.</=
div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
The regression is associated with changes introduced in the IPsec-MB 3.0 re=
lease. Additional function calls were introduced primarily to reduce the li=
brary's binary size. Unfortunately, the associated overhead has introduce t=
he regression impact on small-buffer
 workloads, such as 64-byte requests.</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Some optimizations are planned for IPsec-MB 3.1, expected Q1 2027, which sh=
ould help&nbsp; improve performance. However, we anticipate that some regre=
ssion will remain throughout the 3.x series. Our aim is to minimize the imp=
act as much as possible, although this
 improvement remains to be validated.&nbsp;</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Separately, Radu has submitted a DPDK patch that is currently under review =
in Patchwork.</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<a href=3D"https://patchwork.dpdk.org/project/dpdk/patch/20261208122927.140=
035-1-radu.nicolau@intel.com/" id=3D"OWA34d3dff8-d8c4-6b40-6b52-30578ec37c2=
f" class=3D"OWAAutoLink">https://patchwork.dpdk.org/project/dpdk/patch/2026=
1208122927.140035-1-radu.nicolau@intel.com/</a></div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: 20px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
It optimizes a conditional branch and is expected to save approximately 10 =
CPU cycles. Since this is a DPDK PMD-level optimization rather than an IPse=
c-MB library change, it should benefit configurations using both IPsec-MB 2=
.x and 3.0</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
In the meantime, if the regression has a significant impact on your deploym=
ent, we recommend considering stay in IPsec-MB 2.x rather than 3.0, provide=
d that the newer library features are not required.</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
We will follow up when IPsec-MB 3.1 becomes available, review the updated p=
erformance results, and assess whether further optimization is needed. Than=
k you again for the detailed report and profiling observations.</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Best regards,</div>
<div class=3D"elementToProof" style=3D"direction: ltr; line-height: normal;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
Kai</div>
<div class=3D"elementToProof" style=3D"font-family: &quot;IntelOne Text&quo=
t;; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> P, Johnathen &lt;Johnathen.P@amd.com&gt;<br>
<b>Sent:</b> Thursday, December 10, 2026 05:38<br>
<b>To:</b> dev@dpdk.org &lt;dev@dpdk.org&gt;<br>
<b>Cc:</b> Ji, Kai &lt;kai.ji@intel.com&gt;; gakhil@marvell.com &lt;gakhil@=
marvell.com&gt;<br>
<b>Subject:</b> RE: [PERF] crypto/aesni_mb: throughput regression with IPse=
c-MB 3.0
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<p style=3D"margin: 5pt; font-family: Calibri; font-size: 10pt; color: rgb(=
0, 0, 255);">
AMD General</p>
<div><br>
</div>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
Hi,</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
Adding the relevant Crypto/IPsec-MB maintainers for visibility on the perfo=
rmance regression reported below.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
The investigation is being tracked in
<span style=3D"color: rgb(70, 120, 134);"><a href=3D"https://bugs.dpdk.org/=
show_bug.cgi?id=3D2166" id=3D"OWA409e3227-e64c-b8c6-09d6-300e4f818977" clas=
s=3D"OWAAutoLink" data-auth=3D"NotApplicable" style=3D"color: rgb(70, 120, =
134); margin-top: 0px; margin-bottom: 0px;"><u>DPDK
 Bugzilla #2166</u></a></span>.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
We would appreciate your feedback.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: rgb(36, 36, 36);"><=
b>Thanks &amp; Regards,</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: black;"><b>Johnathe=
n.P</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: rgb(36, 36, 36);"><=
b>Project Manager</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: rgb(36, 36, 36);"><=
b>Ph:+91 8056224784</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: black;"><img alt=3D=
"AMD logo" id=3D"x_Picture_x0020_1406476466" width=3D"65" height=3D"36" sty=
le=3D"width: 0.6833in; height: 0.375in; margin-top: 0px; margin-bottom: 0px=
;" size=3D"11532" data-outlook-trace=3D"F:1|T:1" src=3D"cid:image001.png@01=
DD8896.BE332E00"></span></p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
<span style=3D"font-family: Calibri, sans-serif; color: rgb(70, 120, 134);"=
><a href=3D"mailto:Johnathen.P@amd.com" id=3D"OWA645480d8-4266-ccc0-b901-c8=
00eedfa98a" class=3D"OWAAutoLink" style=3D"color: rgb(70, 120, 134); margin=
-top: 0px; margin-bottom: 0px;"><b><u>Johnathen.P@amd.com</u></b></a></span=
></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif;">&nbsp;</span></p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<div style=3D"padding: 3pt 0in 0in; border-top: 1pt solid rgb(225, 225, 225=
);">
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
<span style=3D"font-family: Calibri, sans-serif; font-size: 11pt;"><b>From:=
</b> P, Johnathen<br>
<b>Sent:</b> Wednesday, December 2, 2026 7:29 PM<br>
<b>To:</b> 'dev@dpdk.org' &lt;dev@dpdk.org&gt;<br>
<b>Subject:</b> [PERF] crypto/aesni_mb: throughput regression with IPsec-MB=
 3.0</span></p>
</div>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
Hello,</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
During performance validation of DPDK 26.11-RC3, we observed a reproducible=
 throughput regression in the crypto_aesni_mb PMD when it is built against =
Intel IPsec Multi-Buffer 3.0.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
The issue was reproduced on both AMD EPYC and Intel Xeon platforms. This in=
dicates that the behaviour is not specific to one CPU vendor or platform.</=
p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
<b>&nbsp;</b></p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
<b>Summary</b></p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
<b>&nbsp;</b></p>
<ul style=3D"margin-top: 0in; margin-bottom: 0in;">
<li style=3D"font-family: Aptos, sans-serif; font-size: 12pt; margin: 0in;"=
>DPDK 26.11 with IPsec-MB 2.0/2.0.1 performs close to our established basel=
ine.</li><li style=3D"font-family: Aptos, sans-serif; font-size: 12pt; marg=
in: 0in;">With the DPDK version and test configuration held constant, chang=
ing to IPsec-MB 3.0 results in lower throughput.</li><li style=3D"font-fami=
ly: Aptos, sans-serif; font-size: 12pt; margin: 0in;">The regression is mos=
t visible at small buffer sizes, especially 64 bytes.&nbsp;</li><li style=
=3D"font-family: Aptos, sans-serif; font-size: 12pt; margin: 0in;">The impa=
ct reduces as the buffer size increases.</li><li style=3D"font-family: Apto=
s, sans-serif; font-size: 12pt; margin: 0in;">The behaviour is reproducible=
 across multiple runs and several AES-CBC and AES-CTR workloads.</li><li st=
yle=3D"font-family: Aptos, sans-serif; font-size: 12pt; margin: 0in;">We di=
d not observe failed enqueue or dequeue operations or functional failures.<=
/li></ul>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
In the representative 64-byte cases examined, the throughput reduction was =
approximately 4% to 7%, depending on the processor and workload. Some confi=
gurations in the broader validation
 matrix showed larger deviations.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
Initial profiling indicates that most of the additional cost is in the DPDK=
 PMD dequeue job-setup path, particularly around set_mb_job_params(). The I=
Psec-MB crypto execution itself accounts
 for a smaller part of the measured increase.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
We have not yet determined whether the appropriate fix belongs in the DPDK =
PMD implementation, the IPsec-MB 3.0 integration interface, compiler-sensit=
ive code organization, or a combination
 of these.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
<b>Interim recommendation</b></p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
Users who depend on crypto_aesni_mb performance, particularly for small-buf=
fer AES workloads, may want to evaluate IPsec-MB 3.0 against their workload=
s before upgrading. Where IPsec-MB
 3.0 functionality is not required, retaining IPsec-MB 2.0/2.0.1 may be a t=
emporary workaround.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
We can provide the exact reproduction commands, software revisions, compile=
r configuration, and representative performance and profiling data to the r=
elevant maintainers.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
A DPDK Bugzilla issue has been opened to track the investigation and suppor=
ting results:
<span style=3D"color: rgb(70, 120, 134);"><a href=3D"https://bugs.dpdk.org/=
show_bug.cgi?id=3D2166" id=3D"OWAf8a08327-590f-efa2-0ad2-7d8ca5a5888c" clas=
s=3D"OWAAutoLink" title=3D"https://bugs.dpdk.org/show_bug.cgi?id=3D2166" da=
ta-auth=3D"NotApplicable" style=3D"color: rgb(70, 120, 134); margin-top: 0p=
x; margin-bottom: 0px;"><u>Bug
 2166</u></a></span>.</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
Has anyone else observed similar behavior with DPDK 26.11 and IPsec-MB 3.0?=
</p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: rgb(36, 36, 36);"><=
b>Thanks &amp; Regards,</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: black;"><b>Johnathe=
n.P</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: rgb(36, 36, 36);"><=
b>Project Manager</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: rgb(36, 36, 36);"><=
b>Ph:+91 8056224784</b></span></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif; color: black;"><img alt=3D=
"AMD logo" id=3D"x_Picture_x0020_1" width=3D"65" height=3D"36" style=3D"wid=
th: 0.6833in; height: 0.375in; margin-top: 0px; margin-bottom: 0px;" size=
=3D"11532" data-outlook-trace=3D"F:1|T:1" src=3D"cid:image001.png@01DD8896.=
BE332E00"></span></p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
<span style=3D"font-family: Calibri, sans-serif; color: rgb(70, 120, 134);"=
><a href=3D"mailto:Johnathen.P@amd.com" id=3D"OWA59280820-d069-6438-dfe4-64=
3a96f164a8" class=3D"OWAAutoLink" style=3D"color: rgb(70, 120, 134); margin=
-top: 0px; margin-bottom: 0px;"><b><u>Johnathen.P@amd.com</u></b></a></span=
></p>
<p style=3D"background-color: white; margin: 0in; font-family: Aptos, sans-=
serif; font-size: 12pt;">
<span style=3D"font-family: Calibri, sans-serif;">&nbsp;</span></p>
<p style=3D"margin: 0in; font-family: Aptos, sans-serif; font-size: 12pt;">=
&nbsp;</p>
</body>
</html>

--_000_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_--

--_004_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_
Content-Type: image/png; name="image001.png"
Content-Description: image001.png
Content-Disposition: inline; filename="image001.png"; size=11284;
	creation-date="Thu, 10 Dec 2026 05:38:13 GMT";
	modification-date="Thu, 10 Dec 2026 11:33:32 GMT"
Content-ID: <image001.png@01DD8896.BE332E00>
Content-Transfer-Encoding: base64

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

--_004_LV2PR11MB6045811579F15C6F6B9E479081542LV2PR11MB6045namp_--
