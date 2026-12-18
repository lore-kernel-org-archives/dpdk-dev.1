Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEFA606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=DsAykFce
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1E2834062C;
	Fri, 18 Dec 2026 11:34:10 +0100 (CET)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012070.outbound.protection.outlook.com [52.101.66.70])
 by mails.dpdk.org (Postfix) with ESMTPS id 4A63C402B6
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:34:08 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jk5UJka5/6kX9Buo765oxm8cl7sk6H0ZYYE9mqKyQr4vNpHILq/YFxWqyuZXO5wtyl38B6gecX/Aq6Fr6Di76OxLq7QpNorIBKtLErHDyxpvc7lhUV5P6c7mTyMWM6Sr756100MEna9YOYJ6Gwxz0xqtFQNunjzBmzqRSYJ9jxGhvc8q72VrJgCMrMmTobYOo09MExA0pUOeVBBLTQYfpESCkuAGUFg/FFDt7cSWVTAVIzjwIBqn5nyU2ugwLVWRZozheiLLdqXhoA2mnM9CtD0DXxM81OlhoEXSFdq/rKtjsxwqCHRfn6wpS9bUMeom0TDB2ucBQfWml+W37OTuzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lC2sbjb4OLX59Q/4gVHtHODi+6uCcnH8fxn4xS5Ezyw=;
 b=MXOu0IS4dz5foNu3wOun66KnOTatgdoyG6RFYwnDdVMIsfLLV5odMO+Eo2If4uCfZBsUs5NMMAKwwfyO9LSS7vtrpcSbnPlHEIu7BS2ROGBRCRG5EsepmgDk75nfVH6MQeo1mo8dkqdmeobHUklxVrCIY7TMCwkJnpQ9GtnvLKJOuLOvtd4PIJctJXIaa6brgbifO1wF5APRN+tk+H8s35h7049h1WJJ7XCD+epJNd+D5+mJKJ4F555icrDy1pvQMdlRROZhTupsUzj121U8uelRnRZpNgEkVIslrNiPkMaYJh+dJej2Fj8QG3DQET7e8uEl4u2kQR3z8yKfJwPKSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lC2sbjb4OLX59Q/4gVHtHODi+6uCcnH8fxn4xS5Ezyw=;
 b=DsAykFce4TDQw2e5efMDDnao3Q6Pj/oPLixnJWlBXyJtvHwLtXb5Zw0oqagFB5zd9ri+tcix5iG543YDqbncmXcR7h+s/jpQE7xmgihCpFAEiSUzE7DNmUsxdT/IvPBG3kQR1s1Xto3UwN8XQgEojbLP9vT081OmIQOkd7b7IdI27hI/FkLv1ZlOWFDXxczmMw/l2E18vOL27YS+LBbOOhK9dRyPZhfN+OhY61dAdiDQGlFRLWRhAp9hOBSJSixKrZmpVEQgYvEHEqIOoVPJTr5JTDSpQAvmPVvUgoAc8lYjkPTsCbuPZtXZD5noAvbsd2URruFcuPRGTbjTBRGI0Q==
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com (2603:10a6:10:243::22)
 by VI2PR04MB10931.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 10:34:05 +0000
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5]) by DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:34:05 +0000
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: Maxime Leroy <maxime@leroys.fr>, Jun Yang <jun.yang@nxp.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 "Sachin Saxena (OSS)" <sachin.saxena@oss.nxp.com>, Stephen Hemminger
 <stephen@networkplumber.org>
Subject: RE: [EXT] Re: [PATCH 44/60] net/dpaa2: cache per-Rx-queue DPNI
 configuration
Thread-Topic: [EXT] Re: [PATCH 44/60] net/dpaa2: cache per-Rx-queue DPNI
 configuration
Thread-Index: AQHdjtn2Zf2NJ7SjgE2p8ZIRAqIOPbdimMUQ
Date: Fri, 18 Dec 2026 10:34:05 +0000
Message-ID: <DB9PR04MB830074CBD9C6D61E9EC5236FE55C2@DB9PR04MB8300.eurprd04.prod.outlook.com>
References: <20261210122942.1609436-45-prashant.gupta_3@nxp.com>
 <20261217125455.1029414-1-maxime@leroys.fr>
In-Reply-To: <20261217125455.1029414-1-maxime@leroys.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-18T10:33:35.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: DB9PR04MB8300:EE_|VI2PR04MB10931:EE_
x-ms-publictraffictype: Email
client-request-id: f8cceb4e-a048-4212-b72d-aafc759139ef
request-id: f6f0c8c0-4c82-4cbf-9a49-08df5cf270e8
x-ms-office365-filtering-correlation-id: f6f0c8c0-4c82-4cbf-9a49-08df5cf270e8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|376014|366016|23010399003|6133799003|10067099003|22082099003|18002099003|261009223027099003|261022105027099003|261022113327099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|11063799006|4143699003|56012099006|261021121427099003|38070700021;
x-microsoft-antispam-message-info: EtYwzOlUORirsVCsqL4hW75QIAKiPTcZQdNh5NAvd3q79ONNZj+ovZxtKTtg12+8737YLtOjBM+wYBDpIICsN/o0JFAIqRl94y+oiKlVETPmH2hpOTnUCJ1HIlW9SO4JxYflq/j0PzW3AvXt7k/J2RHLPx7KVCA0h2IIOIcO4GZ5fLzhWKOfDM1zlPYalP7lmG4LP2YejWbC/rLagsrBRzH+k80LRyBjGHFESBWxfF112eEm8QD9H/YOt/3HGpozHylH4W5a4a2JZpzyTxwAjANUDBrVjOAtzwTsJBOkQ7hL77U+sEho03yqgOOU/Smp1TTbqR1fhCuDrB3HUjWGVNcbyo9glrblu39Tdd7IqIB1SzMA4g316laqsA27Ali9oOJer0ouxxDHRClWIC5pI6IJ/Ucj9n1N9ZlqIYtEGb5ho0zMnLGEj9BMmZMpt2rfZXQ+6cvcA3Y6UN28s7ufOGYJur8zVCqgD1v0/RpG0RQczQvZiqDiktTEvIH8wwXJkBDueZftRyOzaja+kKELFlgkc3mjOWD1DiTkE71ZhTHt3qE2IwxyhQUY/J3z9loL9x2urlDcntc+MCbUVNtizJ+T10lHLFBQlrMKUtenRnmh2AYxWfec/K8Fmp+bu4zswVoCqQOZkihyBAvEL1aCRvH2gld+Bt/KH9FfT8VoFcf6Xcu2+wDlG7aCZdfvEJwg7U8nG4pQQohTyI0HCp9owOPWV+jHQgX9uymDbJyd7yY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(6133799003)(10067099003)(22082099003)(18002099003)(261009223027099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bldLTzc1TXU5T1NrNlFDQnoyOCtJSmtRUUJOazFsbUhnaUI1TkloR1BoVnQw?=
 =?utf-8?B?aTFVSk1qN0RmUGlTdGswczMwVUU4OWtTK2d2cEx3Z2ZDc1ZMaW9VZXRlcHE1?=
 =?utf-8?B?aW5NSFlpNVpzZEJ6MjZtUHNBMmVVL0IxV1VjTVJjNnJyZ2RuaHdVS0I4VTRx?=
 =?utf-8?B?cmpmaGNDdlltbVVCekIyTUJ4K1I0S1hza2VpbkF5d0t6YlBvRUpGMW0rMlc1?=
 =?utf-8?B?SmIrYUkraitDSlRybGR3RHo4Vjl1M0xOUjVibk1TSDlMWnNlRk9sb0FnTmlK?=
 =?utf-8?B?ZmtON3A2aS9UUXZPMzJOdnQrUlhkbTVwbzZ4Szd0Y0oyWTNTbkJPcUF5dG5t?=
 =?utf-8?B?R2VZNFVPUVIzZVlRNlhMWU90NUFpRStjekRzUGtaR3dudHVnTUg0QmdtUWRD?=
 =?utf-8?B?dVZlSGcrZVBKdmV6NjgwVjlYSnAvTnZFWWVQV0ZlVHYxTWcxSk1xZWV2eTZj?=
 =?utf-8?B?WGc4RzJxUExBOHlTTVR0ZDVDQWVVWHVydzd5ZEhiZGdFY3ZzejFmd1hXczA0?=
 =?utf-8?B?WC8relRLTm8rN0NYM0VpWkNOcC9rNXZWa3RSYldoL2dtb0J3MDRSczloTU5o?=
 =?utf-8?B?WXhLK05HdlZuYmRDZDhabzJ5V2pud2cvMEVsNlNndHpESVJMMS9VdGNDKytV?=
 =?utf-8?B?SlZ2ejRSd1FPdWFrN3pTbWdiL0dubTNldkNPVm9Md3hMK2RqcTlWUEtreVVz?=
 =?utf-8?B?WTh0alBDUkFmMDhiNG83b0NGVHVVYndFcmxSOTNZUE8rekFDOG0ydUR4TmlR?=
 =?utf-8?B?ZmlFamlXM0tnRlhqYzU2MnB0VHQ4SEVMbnM5QU9tSm1CNi94TTMwbmtWbUxE?=
 =?utf-8?B?dWtLNFJSbmtNd3dub2RKNFVLeE1ZS3FYVUs0SGNsVWZybmhzRWwySElaS1VZ?=
 =?utf-8?B?bmQrdy9vMDB3d3F1U2NTNUVxOEJDcUpSanBsbENsYmZ5Sy94ZVJhbUo0S1hR?=
 =?utf-8?B?VFcrNi9mYTJpMDMvcU80cEdoMDlwbHR0SlZWcDNKMW5GOFViQjZTclRtVmhm?=
 =?utf-8?B?NS9aNlNEd2M1a3oxclpVN2k4K1lVUmdodmMvYmw4dWk0UkUxTHRnSWpWbzFU?=
 =?utf-8?B?bllidnZLMG5wUlpPNFA2bkJ0ZWJHbFN0RmJGL2VXS2UxRSs5RENLRTdzd3JY?=
 =?utf-8?B?RWFGbXJya1YrWlliVXhkNmR6bURId2h6UjVFWGdUVjVZZWxnc3NscW02SmE1?=
 =?utf-8?B?S2FseUdnaEg4K2NnUDFodFlIQkRlN1hTdTJhVUNhTVZiQ1hVdWJJcHRyVERr?=
 =?utf-8?B?NVZva1lyQ09WTmxHUmdVKy9Sei9IeEcyVU9vbnlYcHRIYVMvRkdXcnFYREMz?=
 =?utf-8?B?ZWZYdjZxVzFyanF1TmVrR3RnUkU4N3dkR3IrUmJOZnkvZmZTN0tkd2VzOER2?=
 =?utf-8?B?Q3ZRYjRRbGV4MnF1TFREQUR0ZFFPWnVMNkJ0RVUxaXdlVVNuRFVySkV5c1Vr?=
 =?utf-8?B?RVRjRzBncDk4UHlManE0OXR2emlGMGpXVkRFZXAzL25uVFBHczVHUEJjNjJh?=
 =?utf-8?B?NlBJaklVcklCV3RMUDFoTEdHZ08yZlFQSGVYdHArRHkraHdFOWFGUUlaTlYz?=
 =?utf-8?B?ZzdaMVFUMFhRSy9RVzIreGRGaGRqSnphNDJ0bmRHVjZrNmladHBQb1E2MTFN?=
 =?utf-8?B?VmxKem5HMzFGaG1NZ1FqL3V6citGTmRQcXZmazJlSFlqcWFURHZUSnpqUnpt?=
 =?utf-8?B?WmtpY0FDSjdydWhTcVFjbGpnbXhBanZUQSt4Q0lpQ1hkUnNvUVhSdVZrbS9a?=
 =?utf-8?B?MGg0MXhHdjVIN3I5TEVZVlNoTDgyQm1GeEIxeGZEcTdRaE5pODl0UlZHT0ZW?=
 =?utf-8?B?KzJicHpiTkFqRmNlUytnSXJwZnF5alRibGNORTd0azZHSkVuQTdsbGxpOXlG?=
 =?utf-8?B?Y1RNUzNkaWdkWjZ4SFlCdm5xY2NWTnlSZUtjTkY2ck5jY1lBWnZjWC9VU2ts?=
 =?utf-8?B?S01ONTRVbllHam53MHgrbHVCa2c1cVVqMnFZRG9ENTlXdFRlQjd4T2ZKZ3VX?=
 =?utf-8?B?YXF2dlRRSDUzZjE0bmh5RGNtMWpjODdGVzVYVy9XNkVTQktjWmZQbG9tWnVJ?=
 =?utf-8?B?WWhGa1JacUNFWjdwbHBqQkc2aUxWZ2k2MFdBMlBGczJ1cTFiRTRVNFFUbkhs?=
 =?utf-8?B?Mk5Yc2tJaW5NSmtvVGo3K2ZOaDdXTDNiMElwQWszcUxuMXRLMjlSKzl4WlZ3?=
 =?utf-8?B?TWt1NkRnUUZpRXFJK1BCMWN5QUdpMmVLRDBsdUpubmcyb3FwVjAvanlzSHZL?=
 =?utf-8?B?TFFud0lWTTltditsZksxTkpxZ2VVczZablMzOWxJSUpaNE1wVWN4d3hVNmds?=
 =?utf-8?B?U1ByeWtXaTNJbTkzYTBxcCtTV2dsbXBQNTZCcEhlVUJiUTc2N09LZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8300.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6f0c8c0-4c82-4cbf-9a49-08df5cf270e8
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 10:34:05.5669 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3LJ7YKCZ33wv8RIhll7UaEiNmWLQxjZ1caEfx2+Yj0bQDlMCkusXZVe7aZxeg/8Y5vooaNFpJYNsN2AWhRC7nujgKpN/Z22Ri+5ffgAEylM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10931
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmtzLCBNYXhpbWUuIEFncmVlZC4gSSdsbCBpbml0aWFsaXplIGNmZyBmcm9tIGhhcmR3YXJl
IG9yIHRoZSBjYWNoZWQgcXVldWUgY29uZmlndXJhdGlvbiBiZWZvcmUgaXRzIGZpcnN0IHVzZSBp
biB0aGUgcGF0Y2ggdGhhdCBpbnRyb2R1Y2VzIHRoZSBjYWNoZSwgc28gaXQgZG9lc24ndCBkZXBl
bmQgb24gYSBsYXRlciBwYXRjaC4NCg0KDQpOWFAgQ29uZmlkZW50aWFsDQotLS0tLU9yaWdpbmFs
IE1lc3NhZ2UtLS0tLQ0KRnJvbTogTWF4aW1lIExlcm95IDxtYXhpbWUubGVyb3lzQGdtYWlsLmNv
bT4gT24gQmVoYWxmIE9mIE1heGltZSBMZXJveQ0KU2VudDogMTcgRGVjZW1iZXIgMjAyNiAxODoy
NQ0KVG86IFByYXNoYW50IEd1cHRhIDxwcmFzaGFudC5ndXB0YV8zQG54cC5jb20+OyBKdW4gWWFu
ZyA8anVuLnlhbmdAbnhwLmNvbT4NCkNjOiBkZXZAZHBkay5vcmc7IEhlbWFudCBBZ3Jhd2FsIDxo
ZW1hbnQuYWdyYXdhbEBueHAuY29tPjsgU2FjaGluIFNheGVuYSAoT1NTKSA8c2FjaGluLnNheGVu
YUBvc3MubnhwLmNvbT47IFN0ZXBoZW4gSGVtbWluZ2VyIDxzdGVwaGVuQG5ldHdvcmtwbHVtYmVy
Lm9yZz4NClN1YmplY3Q6IFtFWFRdIFJlOiBbUEFUQ0ggNDQvNjBdIG5ldC9kcGFhMjogY2FjaGUg
cGVyLVJ4LXF1ZXVlIERQTkkgY29uZmlndXJhdGlvbg0KDQpDYXV0aW9uOiBUaGlzIGlzIGFuIGV4
dGVybmFsIGVtYWlsLiBQbGVhc2UgdGFrZSBjYXJlIHdoZW4gY2xpY2tpbmcgbGlua3Mgb3Igb3Bl
bmluZyBhdHRhY2htZW50cy4gV2hlbiBpbiBkb3VidCwgcmVwb3J0IHRoZSBtZXNzYWdlIHVzaW5n
IHRoZSAnUmVwb3J0IHRoaXMgZW1haWwnIGJ1dHRvbg0KDQoNCk9uIFRodSwgMTAgRGVjIDIwMjYs
IFByYXNoYW50IEd1cHRhIHdyb3RlOg0KPiAtLS0gYS9kcml2ZXJzL25ldC9kcGFhMi9kcGFhMl9l
dGhkZXYuYw0KPiArKysgYi9kcml2ZXJzL25ldC9kcGFhMi9kcGFhMl9ldGhkZXYuYw0KPiAtICAg
ICBtZW1zZXQoJmNmZywgMCwgc2l6ZW9mKHN0cnVjdCBkcG5pX3F1ZXVlKSk7DQpbLi4uXQ0KPiAr
ICAgICBpZiAoY2ZnLmNnaWQgPT0gRFBBQTJfSU5WQUxJRF9DR0lEKSB7DQpbLi4uXQ0KPiBAQCAt
MTE2MCw2ICsxMTY2LDE5IEBAIGRwYWEyX2Rldl9yeF9xdWV1ZV9zZXR1cChzdHJ1Y3QgcnRlX2V0
aF9kZXYNCj4gKmRldiwNCj4gKyAgICAgaWYgKCFwcml2LT5yeF9xdWV1ZV9jZmdfdmFsaWRbcnhf
cXVldWVfaWRdKSB7DQo+ICsgICAgICAgICAgICAgLyogUmVsZWFzZSBsZWF2ZXMgZGVzdGluYXRp
b24gYW5kIEZMQyBwcm9ncmFtbWVkIGluIGhhcmR3YXJlLiAqLw0KPiArICAgICAgICAgICAgIHJl
dCA9IGRwbmlfZ2V0X3F1ZXVlKGRwbmksIENNRF9QUklfTE9XLCBwcml2LT50b2tlbiwgRFBOSV9R
VUVVRV9SWCwNCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZHBhYTJfcS0+dGNfaW5k
ZXgsIGRwYWEyX3EtPmZsb3dfaWQsDQo+ICsgJmNmZywgJnFpZCk7DQoNCmRwYWEyX2Rldl9yeF9x
dWV1ZV9zZXR1cCgpIG5vdyB1c2VzIGNmZyBiZWZvcmUgaXQgaXMgc2V0OiB0aGUgbWVtc2V0IGlz
IHJlbW92ZWQsIGFuZCB0aGUgYmxvY2sgdGhhdCBmaWxscyBjZmcgaXMgYWRkZWQgYXQgdGhlIGVu
ZCBvZiB0aGUgZnVuY3Rpb24uIEJ5IHRoZW4sIGNmZyBoYXMgYmVlbiBwYXNzZWQgdG8gZHBuaV9z
ZXRfcXVldWUoKSwgYW5kIGNmZy5jZ2lkIGhhcyBiZWVuIHVzZWQgYXMgYW4gaW5kZXggaW4gY2dp
ZF9pbl91c2VbXS4NCg0KUGF0Y2ggNDUgbW92ZXMgdGhpcyBibG9jayB0byB0aGUgdG9wLCBzbyBv
bmx5IGEgYmlzZWN0IGlzIGFmZmVjdGVkLg0KUGxlYXNlIG1vdmUgaXQgaGVyZS4NCg0KTWF4aW1l
IExlcm95DQo=
