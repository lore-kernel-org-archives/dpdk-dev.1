Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9316D606A32F
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KW65NuM1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C95C940288;
	Mon, 30 Nov 2026 11:59:52 +0100 (CET)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013049.outbound.protection.outlook.com
 [40.93.196.49]) by mails.dpdk.org (Postfix) with ESMTPS id 5EF9340279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 11:59:51 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Woaewl3XMC6+WLsLx2sF+T0nbmEYBR7BdZvWLL3sLGyjkNw76GGpN9UILd6P0hsy/DvmPbGLNPZGqd35N8X8XLGQgY7EWMtk3Cg8oESCevnV7K9Az8rJtmbn2Pn+nlBzJ6wcWJJMWCJBVlUD6CvCJqVceflUC8CHTforxE8GNT127ThjLr++czeBTwa0fdBjal6fR20kwCAoUqdEOT63bOZl/nR+HmLbSTC5uBdZ45+z/4J43BxhaSwcGuKWj94equN1Y8IDko370yK6ziOlg515n5ICYsY4uGrgWYSV1mj0m1Iazw+diW41h3J4Hardj1vblbBg+pz8Y8Lc6X/mYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=39ghsAG0OjehlmwiHq4K8P0Yz8o8naDFAVqu1Zq/Ckk=;
 b=gNbeeKXLEF11zhYfgSsRhMLYiWmmCG0+Uj7fdukWkWmiSTLbVRhPewyogbdrOFwzKrEyk+T+FbkdDM3AAAvuKvpRJJ908x3HDLIYW7SEuK/bSLTT81tpXYYEm1xANz5B7GPtnWeaxuqJtgOaCfsqMh0UPkITg6RsGM93RA+gLGWQgKfm/aEzPY8eOYhDakibDjFpCmF/36hLn47+cn5kqYL4Gfp+9KZC3rzPVbpA4OzlWXwunG6ezHGG6j7SNI8szTcXIpPTW1fvmlQzhZXgdzdYQmPpcvJmetj8gacfXt3fNiWTL1NYb+jkvQqRVRRL9nyTWhyiuDyijwjTXb+bNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=39ghsAG0OjehlmwiHq4K8P0Yz8o8naDFAVqu1Zq/Ckk=;
 b=KW65NuM1bSKPR6zCv6/PM11d+eA9OFgIs5k+SXh/tTIW1s+kuN+TbUa8lMeIlfeXPO8S/4OMoPHILJENnm8lXgQvvSxXj5G9GCqk5AMwAmB+kia2XI/G8IcTkwqYwfkC03ZheAj3IDR5hZErgCKI1AjCItIasMwm/fhKVKLv9+qcm8QCrNaHinRJhU1Hdjgic+6e+HLwL2s30pft8W3DWESy03Wxygj915HEKDyXVnkubPO1ZEw7ETQ9semJ8m1MyRngHjyjnyimNRUFaT1LyotNVdTrqZiG3pS39OxhGDsTsYWI/BnGs0R9g9gAnYY9oOF1Gokk4OsouaO/MCck9A==
Received: from PH0PR12MB7077.namprd12.prod.outlook.com (2603:10b6:510:21d::7)
 by BL4PR12MB9536.namprd12.prod.outlook.com (2603:10b6:208:590::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:59:43 +0000
Received: from PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033]) by PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 10:59:43 +0000
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Stephen Hemminger <stephen@networkplumber.org>, "dev@dpdk.org"
 <dev@dpdk.org>
CC: Nithin Dabilpuram <ndabilpuram@marvell.com>, Kiran Kumar K
 <kirankumark@marvell.com>, Sunil Kumar Kori <skori@marvell.com>, Satha Rao
 <skoteshwar@marvell.com>, Harman Kalra <hkalra@marvell.com>, Slava Ovsiienko
 <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>, Ori Kam
 <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>, Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal
 <hemant.agrawal@nxp.com>, Kai Ji <kai.ji@intel.com>, Sachin Saxena
 <sachin.saxena@nxp.com>, =?iso-8859-1?Q?Mattias_R=F6nnblom?=
 <mattias.ronnblom@ericsson.com>, Srikanth Yalavarthi
 <syalavarthi@marvell.com>, Julien Aube <julien_dpdk@jaube.fr>, Rosen Xu
 <rosen.xu@altera.com>, Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: RE: [PATCH 35/37] drivers: remove unreachable statements
Thread-Topic: [PATCH 35/37] drivers: remove unreachable statements
Thread-Index: AQHdgGG9nUYpJSYrYkux2Uu+1LUSlLdGcvEg
Date: Mon, 30 Nov 2026 10:59:43 +0000
Message-ID: <PH0PR12MB7077638CA8D8F93DE9ADFC24A44E2@PH0PR12MB7077.namprd12.prod.outlook.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-36-stephen@networkplumber.org>
In-Reply-To: <20261130002752.2342213-36-stephen@networkplumber.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR12MB7077:EE_|BL4PR12MB9536:EE_
x-ms-office365-filtering-correlation-id: e6495a67-25f4-404b-7f56-08df4ed10a05
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|23010399003|366016|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|11063799006|261026121527099003|261026140227099003|261021135927099003|261022105027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: Jwct9Y+5j2SQyiW8wp5T2ImY+i73aQHt/tEMZzw/viT7PapWB8nhb4kZKMo0ZF+/SZg9vj5Y2fKy+RaeZceZW88v5Z8YdpaIAVULPTPOyS2d3RP/giH80dcVf9l/rptfi6KV5TO59Zl66nsZvnjNzXclfKodOZLAzzVEfP5f0cYCXamY0YfwIvbbo//Uh8SRQiYhn/T0KJ+mJIoB7+gMjfKIS3/DhyqIBSy69URWUKACmJeUUWMuPm93R+2i9Kul+sj5datSBPbyYgGr/xYLAAmJwrKyXcNA+vuHTeQHfDO1EG2luPTJBhxKxmKak9RL6Nrs/+mlnh+/IM89qT5RVOfWKrRTtKhvqfvSulIgt6/FiLnCF2Bqnnqs+Ymo2lnhNa0rhklwcJy/MmTHEBULd5F+Q4cdcMHlkWtNMB6EXL9xiYEZ+aZO3eDsojwttC0IWq5F2UfbK2vnU2ehlaA87SmkRdiWI2c0GYE0nOkrMvdKSGgN5ZPrC8El40OPQ57BDtkykknUmPwrPv1B1kPJ7hJLHNB2H2TXOwAsdaU01Nk27Jwa4XuQyqNwiJbjqisNzp4acwmsazEY1+IKxJrigO1F6/bmVwQuFdfQgXC5K6j/e5uyKPH1E3w1D5Qf8Vu9HEbv1qT/SeNjPNGk5pwLNoc26womsj1hrjoTyj2DXit5nKanyXoBuvgzsExtbqBUoyEAUJ2dZe3w+mK6h8ua/RSa28TeM4SY21862ou7sZ0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR12MB7077.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261026140227099003)(261021135927099003)(261022105027099003)(261028144727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?VRdwvFlV9gcW5wGBajSqqkWINGlxUOfyq+lga4vwskEwk3O2OepPVyHRwm?=
 =?iso-8859-1?Q?rSJW3jgZI/Ase+vIedR8lvFMrYil734e/8zCUCMK3PfgJRJD3XJ4Xhaz0B?=
 =?iso-8859-1?Q?Oc0/bQMlJts5PW4glnnPbBilT+2FK7o2GhvmZq/mKD7zEVuigy4VSxsjYh?=
 =?iso-8859-1?Q?LtyNtNhvJ1o1z9A9qdH9eEAAogAgcQNxu7d2+/+Bqjf7IOabvPJly+ojGF?=
 =?iso-8859-1?Q?3d06E/3nz33Dxf5PhjWyEd4cmfRrhpVeJn6f9HB3Wf9PhgXDaOOmyZuRSI?=
 =?iso-8859-1?Q?r0hJSaaq7po9aAcP5Evo/Oqeanz5rjTJGArGv/Pq8aK4MyD7t+SE/GecrE?=
 =?iso-8859-1?Q?3CT5ZJXqjrxy8+mroUAXgHnsl2dcCjcA1AAR3AWEeD3LyNax7T3jZegcol?=
 =?iso-8859-1?Q?Rr4fPvkfqm+YL95+OtXLXmOAuM/f1WZzO0tCkSlsP7uE7nwwxPbeqxSg6D?=
 =?iso-8859-1?Q?VqWQ4OLsJjI3PADHcJugHYVCWn9g1n/oTQd0bJBPZvFtaMSwqax/jNrkzP?=
 =?iso-8859-1?Q?+Sm3jL+egASXk3OoqDzptzjj9ky4XMgxXFnqXDNQ5CzBthismuC2HCvr6j?=
 =?iso-8859-1?Q?7wmCdOoc4ze/JjwmNV7fjET/D5YvDMFpc6wBI+8qp9OcWNO8P9Zl1rPphD?=
 =?iso-8859-1?Q?Ck8p+nvjTvp+RdJDJu3wLMt82bPbm8RnQDkyjEjmb3Gb/oTAlHSu2W56A9?=
 =?iso-8859-1?Q?Pusd+BDDlfugG0sshGu12mYscSZfXt/UbAau3CaqA7x5AV4opCA1xJogPI?=
 =?iso-8859-1?Q?TiJdatNOInspZI4KvVwEwx3X8JN65OLdyw/yr1z3QApACCorYewaaxX9rn?=
 =?iso-8859-1?Q?ccywYZeaBtLf+6bUFJHrF5Swu7hw3/eX4yFPZqrVvZ4G8rK1EVopdOIw0W?=
 =?iso-8859-1?Q?iaHiDd4h/CMC5pZlNfxe7vcujoyJZCeKo6zjwS0TmNnMOBTYIz3ciZP5Yj?=
 =?iso-8859-1?Q?f8h2pTy084kmc8jCs09Ef354D97pYabPlrsQpef/tYqQZJMELNIYAROWLw?=
 =?iso-8859-1?Q?fVFcIXitmP4SVQnNfhrBKzrjRWNs/tyononwckvm7nFde+bIWPPdHgEFSf?=
 =?iso-8859-1?Q?+u8XWBYgOXb0Ic9ELy0uxAUuvxk9YFuOqzIblITAW4VJlGGkqgYO5dwCZU?=
 =?iso-8859-1?Q?nZODZO1eLidQFoqnB7nCpIzJZqqMGIeYHmLql6N9/V6NGbOU+dM+4uqZMH?=
 =?iso-8859-1?Q?quidEumHc2OFvUY9ys9+yZXrmcRRcoo7pl62+DjjlIH6q4VA3YM1lv8k4D?=
 =?iso-8859-1?Q?oCUCVhpibbbwXqw0WW7XNmBgpdBjmWycBN/rps/wKEeqkXVhgyNCr44S4o?=
 =?iso-8859-1?Q?d27LaRZt1itbHxbEa91VA/bFSeVt7wgXUsqpvT53+Xnaeew4oU+jeBY2nQ?=
 =?iso-8859-1?Q?N1mu6m9GSYYToEkH86QYOK1nzS0nLnyP6eaPLkh7tWuG74RYoWU06E1IEi?=
 =?iso-8859-1?Q?3i3sU0Z4bpp33dbOvY4RE6CHQS43z9t7gnHZUi2dli5MibzPG4aRu05Bad?=
 =?iso-8859-1?Q?my0zQZeV7bWInJ5gS7mAupcpy1/HazWFRoQ/pOk9kkKM68nn5/FapTSRd2?=
 =?iso-8859-1?Q?fGQtJepom3s7/3Pftq3+FwqBJw/f9kGEmS4J4cLF6lJxKlgYeTM77ob/mE?=
 =?iso-8859-1?Q?PtMmyFKLYhzz5M2A8LtAZFfOyrMCwwePQz4SqmKaAaNZOeirYqisUmLe8Q?=
 =?iso-8859-1?Q?JGSoRRnV/0vJGxsEnrFI1k3DpN6TZcxGF6fidELL3IEnciUSQOb5+qIk6n?=
 =?iso-8859-1?Q?4xg0P1Cv3fZSpl4cAThoNZp/nG5ub4lWcuzdVcLSgs7H1s?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB7077.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6495a67-25f4-404b-7f56-08df4ed10a05
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 10:59:43.2901 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1AIdAX6N4QmeTDnK9tTmJLZgMc4L44186VKHqPCDbdBlo/1z6vjvgnYHBoXfB5ZAI4f74c1+0maYE3jGwkrjaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9536
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Stephen Hemminger <stephen@networkplumber.org>
> Sent: Monday, November 30, 2026 1:27 AM
> To: dev@dpdk.org
> Cc: Stephen Hemminger <stephen@networkplumber.org>; Nithin Dabilpuram
> <ndabilpuram@marvell.com>; Kiran Kumar K <kirankumark@marvell.com>;
> Sunil Kumar Kori <skori@marvell.com>; Satha Rao
> <skoteshwar@marvell.com>; Harman Kalra <hkalra@marvell.com>; Dariusz
> Sosnowski <dsosnowski@nvidia.com>; Slava Ovsiienko
> <viacheslavo@nvidia.com>; Bing Zhao <bingz@nvidia.com>; Ori Kam
> <orika@nvidia.com>; Suanming Mou <suanmingm@nvidia.com>; Matan
> Azrad <matan@nvidia.com>; Gagandeep Singh <g.singh@nxp.com>; Hemant
> Agrawal <hemant.agrawal@nxp.com>; Kai Ji <kai.ji@intel.com>; Sachin
> Saxena <sachin.saxena@nxp.com>; Mattias R=F6nnblom
> <mattias.ronnblom@ericsson.com>; Srikanth Yalavarthi
> <syalavarthi@marvell.com>; Julien Aube <julien_dpdk@jaube.fr>; Rosen Xu
> <rosen.xu@altera.com>; Andrew Rybchenko
> <andrew.rybchenko@oktetlabs.ru>
> Subject: [PATCH 35/37] drivers: remove unreachable statements
>=20
> Clang with -Wunreachable-code-aggressive reports break statements after a
> return or rte_panic(), and returns after a switch where every case return=
s.
>=20
> Remove them. Extra defensive code does not help: with the trailing return
> gone, adding a case that forgets to return becomes a compiler error inste=
ad
> of silently returning zero.
>=20
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>

Acked-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
