Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E00606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JKv1Qzh8
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 441A74060A;
	Fri, 18 Dec 2026 11:32:32 +0100 (CET)
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11011007.outbound.protection.outlook.com [52.101.70.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 3F698402B6
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:32:31 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=khryTDgx7tSt1cturl2IfhEQ7jOGWjdQ559cpueOQa41mEcItRxtTMomw63PgB/jkaDhO9532QFfkGBG+Ajf/FYh9+iDVdoWIwbxIgXFjNFXSkW1spJQMIpY9lESOQXiEMKHKWBD2ss98KPdMi3rE9+dAR7IebGqsUTjfYgJRo+mhHe/d9nOysIw6Ke/kcQLKKJyPf9uT+F8sDUOsIrAqqAg1oWTVo0zAsOOZWNnhL/jnLoLH2l0Erl43fCz/XD03VjH7ERtr3h5LWk7sJzlRq95Qb7VEG1eAaLmb7UqERHImACtV69DDYqG1qn8QtaD1g86KunjVAml9Mouneh5NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+bQyKJozEXsVxAQvfvRDjecaoPvt3DPsHKHxCxNXQZw=;
 b=H3edUk1LfXcVPDLFDcM0TH9tzWOtQY66ZDipGZnKeuClarMWccfM/zMefoJqS9F5Oo0XD25LA3J75fdSzsU/hF5g/EPvVenDqybD3G8dCYBJF2qUpYkaxgYdUs3UpftCEors4t4m2Dh5slxyBnSg9elYhKuPTJaH/ScLyRS8YXKmGfThp3y727hxG56k7Lndc5qLSOujAtMCLoRmgJfl8F1mRtpQmP1RsvxM8cba1f3i8/5ZzWhqhB6S2/2Iy9J1YbMB7O+qEeYy5dLYEbrSm9jUsqPTX57gWV/Y9XF8I9FdgUx3gbmXaCpQQKlcli7FGHejtPZ2rB5bXk4ELsXq4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+bQyKJozEXsVxAQvfvRDjecaoPvt3DPsHKHxCxNXQZw=;
 b=JKv1Qzh86nvwwUlMf912DBsD1+kFlvo3ZB3PgZm3X3B73A41pnGpadGXIthiItQZ6G+vVUPprC3n0ljqRZa8X6xRkhU+xcHYx6rkripiNgJXwhMsoXkq7Gb0JoOXNxTOtKAU+eXSR0lBUkU5sHS2MMcZDiNdE87c5KYefLPq7YzoMO7yBOIWlLprJ8hUgIiJ5PmJZIULOcoTV2xVKtXh6T9tLaNSo0vC2TIn/rzB8ASSnniu0BVh7S5yiHKrXvjEeB6SUO69HqGXWQNwC7b8j7dBTfLkoFeRZBLgEXCE2TID9gsmDrNRL1TrZ1qvBxdeGwQxlSBKEnQjIanuaL/jnw==
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com (2603:10a6:10:243::22)
 by PA4PR04MB7853.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 10:32:29 +0000
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5]) by DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:32:29 +0000
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: Maxime Leroy <maxime@leroys.fr>, Jun Yang <jun.yang@nxp.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 "Sachin Saxena (OSS)" <sachin.saxena@oss.nxp.com>, Stephen Hemminger
 <stephen@networkplumber.org>
Subject: RE: [EXT] Re: [PATCH 05/60] net/dpaa2: support mempools per Rx
 traffic class
Thread-Topic: [EXT] Re: [PATCH 05/60] net/dpaa2: support mempools per Rx
 traffic class
Thread-Index: AQHdjtn3oPgVj14hQ0O3R9PF3js7NbdimE9A
Date: Fri, 18 Dec 2026 10:32:29 +0000
Message-ID: <DB9PR04MB8300263D426094DA5299C0D7E55C2@DB9PR04MB8300.eurprd04.prod.outlook.com>
References: <20261210122942.1609436-6-prashant.gupta_3@nxp.com>
 <20261217114530.1018747-1-maxime@leroys.fr>
In-Reply-To: <20261217114530.1018747-1-maxime@leroys.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-18T10:31:56.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: DB9PR04MB8300:EE_|PA4PR04MB7853:EE_
x-ms-publictraffictype: Email
client-request-id: e39636fb-85af-41da-8a2d-f838819f8208
request-id: fb5bb8a7-f6ac-4f59-b936-08df5cf237b3
x-ms-office365-filtering-correlation-id: fb5bb8a7-f6ac-4f59-b936-08df5cf237b3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|19092799006|23010399003|366016|11063799006|4143699003|6133799003|261021121427099003|261009223027099003|38070700021|22082099003|18002099003|56012099006|261026121527099003|261022105027099003|261026140227099003|261102123227099003|261022075727099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: 2wM96StSE5DtUGKW0L6T1ZIMP7v+n5r6iT5bY97R7+k1Mgt/VM20BMgKpsOegcFpyTMCX2wtApyEGyCMcEGqckkc0RykkKqAG9nLCpM9GAMdUjduThOSbsVNKqQJQ8VsfxcP/lasi24SP7f5wdBYwLncvxVQ+HsJjAODCEpdMeAfXWuOsRVkWzZYo8K1Rv6zp4/ugkLfRk4p+NIoJt0YGL0WslfFrSNdiTQmlvLjT6cW0KAviKQX+JvvJ2r/NwN7J3Rsk9tFQXl0kYOLgnhNTMMkgzaPsrm0MEG+j4J0rYhWWuP9H1TLM+eO09WAFebn0z9xggBKYljVE1DEqxQJI5AMVQ8B37lR6mp/NjsenRP81iawAU4BJqsC61SQL4iNlCk3CGI0Vd/+QJ/fSmKrIjjo1AI705ZY+sVHjKKzKQXeEnCNhpDaY6gCnXYII80HaTHnnluSmQlgV2MEyPeO9YM981oefe+3UdkwrQlUqzh3Ms7mxDfayZoujqtyMmcKdsTte2/wq2VwxBpGJSEMfNvOcFsDvFMExNvIYVGwf/VmhPLCVTZ4FdP0eJoPknFW2DvSup8CkDUBuikCjHsdcNkFFxTbOP+85x9RSnGaxIRMBVd32kTlJcSIF8hzAtK86LbvmLTvJv7tXT/RXBi0yz48G5rrNzmRrYHobGZPVKjqYKANL3XJyd9vgx0SItr6dkeZ9Y3QcwlmLyZsa6h7kg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(19092799006)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(261021121427099003)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022105027099003)(261026140227099003)(261102123227099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TlMxQVVUYkxZbzhQdkhxN3NnM3E0M1ZyT0JPeTU5SGJUaktrazN4V05QOXJP?=
 =?utf-8?B?NmVZclJVM0paemRaUUh3SUNjRUk1SFh1OUthQlZRU1ZOVDZPbEZuSlZJSCtn?=
 =?utf-8?B?bFJ5NzRTeHJHY2t5UTFEcE5UT3ZremlqTUdISnVOOTlsbWY1Z2xzRnFOVWpU?=
 =?utf-8?B?THNkVjNLUmNWZWxTMUpNWVZiNHlnRWZpZk54YTZBY3VneXRrb2JDQmJKQk9E?=
 =?utf-8?B?T3AxZWdLYlBWSnhzQ2RjZUZLcWIyd2dDZ2xRNmVEUTgzZUplS1hiWFU5M3Fr?=
 =?utf-8?B?QmgvVWJSSndjUTZzOExNVmtGbGlaVnVIYm1tRlZwQ29ybXgzdWpqbWF2Zmc3?=
 =?utf-8?B?eUk5Y2RTdHl2Y0Yya3BSMC9TTFYvVjJ2L0x4OU55TzNaS3E1bHhXRWJIV21q?=
 =?utf-8?B?aHRMVEt1YnQxalh1RS9idXZCYnZaYk5LeU84L3FjZ0hsK0tYRUVEUlU2NnB2?=
 =?utf-8?B?cjZOb2JTejI4NjNzVHlhejNMUmpvWVcxU3JJVEpNcnJ2MmZBNE5UaHJORWVY?=
 =?utf-8?B?Vll6cS8zSWZxbm02dkd1elkrTU1MOENZYlVtUnhGbTl4aUQ1Z2RUOFcwSmFu?=
 =?utf-8?B?QWhRYU5GV1Q5RlRrRWVUeFY4dUpzQldacXBFeklKVS9ha0hRQ2srTmZqOTVy?=
 =?utf-8?B?NnNwa3VneXdyR3ZudUo2Nmg5L0s5bmM3SVl4ZE9DS0Z5UE5EUjM5d0plUlg2?=
 =?utf-8?B?ZjNkZWhpc1FXckZvOUg4RWtRUlR3SVRvL292UUFzUlJ2RkVaV1hJZXJxOUxk?=
 =?utf-8?B?NStDd1UvaTRtY3k0TGVPNjBHYVNtRll3TkwvRXFIZkZZenY5WUs4bm5zaEdJ?=
 =?utf-8?B?S3Q3aXlCSldtNEpCRlFGZjJ5SHloelVvc3p3bTF3TGdZd3BEcmpFOThnV1p1?=
 =?utf-8?B?ZEl6TmxmTjlNZGNNQldXK3IrT0lnK2EzakZvU0MxN29HY0pvWjZHS1VMcHlt?=
 =?utf-8?B?emowNGl5eHdsSEJrSVJyeHJqTDlXcjh4T3dGMUNHSFFnMjIxK1FIbzdlbWhG?=
 =?utf-8?B?Mk8zaWxiVitGNkk0cW1aaG1XYmw5b1RFSXhTSGVtMldIcERkRVBFa0NRVlUr?=
 =?utf-8?B?aHFENGZCT01LRlkvUnROTUZjU2xwNGlmblZMc2lwdmdGeUJneis2L2RML0RU?=
 =?utf-8?B?R2ZSS1lnbmM4MUE5QXFsbjc0R0lOK1V6blZGTzgzR1VjMFpwaWE2TXJEODE0?=
 =?utf-8?B?UHZjZDIvTk0vSWRiekJCbkR0bGNXVlh1OHJqamc4cVowY1NWaXJWSUIyYkx2?=
 =?utf-8?B?VjJSWHRmNmZkK1hNbGJvbFVhL3VxRk9FQTI5NGJUaUQ5cy9WTUFXaDRZTkNl?=
 =?utf-8?B?c1RpaWU3RUdMRnFTc0x6Wjd0bmU5MmVidDJORHdQSW4wbGRqK2VuVkNlalVV?=
 =?utf-8?B?MHZzcWRud1JTMld5Nlg4ck4xT2MzbndtclVjdkNNUXVTa2Q0djdtdHI1K2ZV?=
 =?utf-8?B?T09aQ1lGYXBEQ2o2R3RwMytpN0k0YlVUajR0OUlueU1tUjRNcVNteTlvS05m?=
 =?utf-8?B?Qm9pQzFhS2FlVU5aMzhKR0cvajc1NzBZVnJsL2VRbm5LVkM5Tk5QNzJON3pK?=
 =?utf-8?B?N2l4RTQydkFDaWkwOXNQWlhJRXdWUStpbmQ3OW00aVJqQS9rYzhxTy9mU0x5?=
 =?utf-8?B?V2JZZ2d5WW5vdEIycGp6dUFkMWR2UGxreUliRHhIRCtrcllSejB5dWFIQ251?=
 =?utf-8?B?aGFkWUJjTFlDQzZiUmV6SFZMZTVySGNJR2oxYUtnZk5CYW4xOVhwMjFFaXIw?=
 =?utf-8?B?MWYvTDJwTnNxNjF6NmZ1UmdzM1l1VzdkaGcxVXF3RmVhQU5DdmJOTEdoUXBI?=
 =?utf-8?B?YWVxRmNaZlNPVVFHaUwvcG1qbG0vQnVEaUg5VW5QdmwzN0prV2FxVUhuZzBo?=
 =?utf-8?B?YnUxWjBRMXNZU3c1UzlYdENhSG9EdVhUdjJpY3lEZWQydEREYm84SytWUzc0?=
 =?utf-8?B?UUxNNFoxZ3IvRndlQkJJMld4NHRrUWR6Nm5BeUtXa0VsaEZHejVTNDc2VDIy?=
 =?utf-8?B?Y3dobis4Z1UwTFdaSkNsVm1ZaDZ5SURQRkJYazV0dm9CV1BQQ2RRV0FOOTd2?=
 =?utf-8?B?Yno4YzNnTW5CYURBQWp5UGlrOHdtbnhBSWxLYmRHWkM5RGgvajdnaHhVNTJV?=
 =?utf-8?B?NDh3VkUrc2RodG1JeUVDbW9NQkZtY1VCRWpHN0dwWG8zM2RyWjQrenFwOVZz?=
 =?utf-8?B?WVlGM1ZCV3ZsWlB2VStYYmxmM2VJT204MGZsTittai81bjJ1TGFBcGo4Mkpt?=
 =?utf-8?B?ZURhSExrN3IrcDAxOFpHRWE3K3RxRU9kK0NXNXBDRENwMUJvN3pZT1VpS0M0?=
 =?utf-8?B?VHMzT0pzMTFZc0hyS3ZJd1hsTFJnTmlXQmpMeWF5VEdxQmxkQU03UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8300.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb5bb8a7-f6ac-4f59-b936-08df5cf237b3
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 10:32:29.6016 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e/z7bf1drgP7FNX0O4eQYgKwPJwX9axJ1654ETOajtge5AhkQUxLK2pRjp2To90pYWOk12YeJd7e7OTzaUSnASa60kdRqK2CgBZ3N9VqYLU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7853
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SSdsbCByZW1vdmUgdGhlIGNyb3NzLXF1ZXVlIG1lbXBvb2wgY2hlY2sgZnJvbSBSeCBxdWV1ZSBz
ZXR1cCBpbiB0aGUgbmV4dCByZXZpc2lvbiBhbmQga2VlcCB0aGUgcGVyLVRDIHZhbGlkYXRpb24g
YXQgcG9ydCBzdGFydC4NCg0KDQpOWFAgQ29uZmlkZW50aWFsDQotLS0tLU9yaWdpbmFsIE1lc3Nh
Z2UtLS0tLQ0KRnJvbTogTWF4aW1lIExlcm95IDxtYXhpbWUubGVyb3lzQGdtYWlsLmNvbT4gT24g
QmVoYWxmIE9mIE1heGltZSBMZXJveQ0KU2VudDogMTcgRGVjZW1iZXIgMjAyNiAxNzoxNg0KVG86
IFByYXNoYW50IEd1cHRhIDxwcmFzaGFudC5ndXB0YV8zQG54cC5jb20+OyBKdW4gWWFuZyA8anVu
LnlhbmdAbnhwLmNvbT4NCkNjOiBkZXZAZHBkay5vcmc7IEhlbWFudCBBZ3Jhd2FsIDxoZW1hbnQu
YWdyYXdhbEBueHAuY29tPjsgU2FjaGluIFNheGVuYSAoT1NTKSA8c2FjaGluLnNheGVuYUBvc3Mu
bnhwLmNvbT47IFN0ZXBoZW4gSGVtbWluZ2VyIDxzdGVwaGVuQG5ldHdvcmtwbHVtYmVyLm9yZz4N
ClN1YmplY3Q6IFtFWFRdIFJlOiBbUEFUQ0ggMDUvNjBdIG5ldC9kcGFhMjogc3VwcG9ydCBtZW1w
b29scyBwZXIgUnggdHJhZmZpYyBjbGFzcw0KDQpDYXV0aW9uOiBUaGlzIGlzIGFuIGV4dGVybmFs
IGVtYWlsLiBQbGVhc2UgdGFrZSBjYXJlIHdoZW4gY2xpY2tpbmcgbGlua3Mgb3Igb3BlbmluZyBh
dHRhY2htZW50cy4gV2hlbiBpbiBkb3VidCwgcmVwb3J0IHRoZSBtZXNzYWdlIHVzaW5nIHRoZSAn
UmVwb3J0IHRoaXMgZW1haWwnIGJ1dHRvbg0KDQoNCk9uIFRodSwgMTAgRGVjIDIwMjYsIFByYXNo
YW50IEd1cHRhIHdyb3RlOg0KPiAtLS0gYS9kcml2ZXJzL25ldC9kcGFhMi9kcGFhMl9ldGhkZXYu
Yw0KPiArKysgYi9kcml2ZXJzL25ldC9kcGFhMi9kcGFhMl9ldGhkZXYuYw0KPiArICAgICBmb3Ig
KHF1ZXVlX2lkID0gMDsgcXVldWVfaWQgPCBkZXYtPmRhdGEtPm5iX3J4X3F1ZXVlczsgcXVldWVf
aWQrKykgew0KPiArICAgICAgICAgICAgIG90aGVyX3EgPSBkZXYtPmRhdGEtPnJ4X3F1ZXVlc1tx
dWV1ZV9pZF07DQo+ICsgICAgICAgICAgICAgaWYgKHF1ZXVlX2lkID09IHJ4X3F1ZXVlX2lkIHx8
ICFvdGhlcl9xIHx8DQo+ICsgICAgICAgICAgICAgICAgICAgICBvdGhlcl9xLT50Y19pbmRleCAh
PSBkcGFhMl9xLT50Y19pbmRleCkNCj4gKyAgICAgICAgICAgICAgICAgICAgIGNvbnRpbnVlOw0K
PiArICAgICAgICAgICAgIGlmIChvdGhlcl9xLT5tYl9wb29sICE9IG1iX3Bvb2wpIHsNCj4gKyAg
ICAgICAgICAgICAgICAgICAgIERQQUEyX1BNRF9FUlIoIlJ4IHF1ZXVlcyAldSBhbmQgJXUgaW4g
VEMgJXUgbXVzdCB1c2UgdGhlIHNhbWUgbWVtcG9vbCIsDQo+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHJ4X3F1ZXVlX2lkLCBxdWV1ZV9pZCwgZHBhYTJfcS0+dGNfaW5kZXgpOw0KPiAr
ICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1FSU5WQUw7DQoNClRoaXMgYnJlYWtzIHRoZSBy
ZWNvbmZpZ3VyYXRpb24gb2YgYSBzdG9wcGVkIHBvcnQgd2l0aCBhIG5ldyBtZW1wb29sLg0KDQpy
dGVfZXRoX3J4X3F1ZXVlX3NldHVwKCkgcmVsZWFzZXMgb25seSB0aGUgcXVldWUgaXQgc2V0cyB1
cC4gU28gd2hlbiBxdWV1ZSAwIGlzIHNldCB1cCB3aXRoIHRoZSBuZXcgcG9vbCwgcXVldWVzIDEu
Lm4gYXJlIHN0aWxsIGluDQpkZXYtPmRhdGEtPnJ4X3F1ZXVlc1tdIHdpdGggdGhlIG9sZCBwb29s
LCBhbmQgdGhlIHNldHVwIG9mIHF1ZXVlIDANCnJldHVybnMgLUVJTlZBTC4gQSBwb3J0IHdpdGgg
dHdvIG9yIG1vcmUgUnggcXVldWVzIGluIGEgVEMgY2FuIG5vIGxvbmdlciBjaGFuZ2UgaXRzIHBv
b2wuIEl0IHdvcmtlZCBiZWZvcmUgdGhpcyBwYXRjaC4NCg0KZ3JvdXQgZG9lcyB0aGlzOiB3aGVu
IGEgcG9ydCBnZXRzIG1vcmUgUnggcXVldWVzIG9yIGJpZ2dlciByaW5ncyBhbmQgaXRzIHBvb2wg
aGFzIG5vIHJvb20gbGVmdCwgaXQgdGFrZXMgYW5vdGhlciBwb29sIGFuZCBzZXRzIHVwIGFsbCB0
aGUgcXVldWVzIGFnYWluLg0KDQpkcGFhMl9kZXZfc2V0X3J4X3Bvb2xzKCkgZG9lcyB0aGUgc2Ft
ZSBjaGVjayBpbiBkZXZfc3RhcnQsIG9uY2UgYWxsIHF1ZXVlcyBoYXZlIGJlZW4gc2V0IHVwIGFn
YWluLCBzbyBhIHJlYWwgbWlzbWF0Y2ggaXMgc3RpbGwgcmVqZWN0ZWQuDQpQbGVhc2UgZHJvcCB0
aGUgY2hlY2sgaGVyZTogYXQgdGhpcyBwb2ludCB0aGUgb3RoZXIgcXVldWVzIHN0aWxsIGhhdmUg
dGhlaXIgb2xkIHBvb2wuDQoNCk1heGltZSBMZXJveQ0K
