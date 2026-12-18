Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70D1606A33A
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 11:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IqR2BISY
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BAEF04063D;
	Fri, 18 Dec 2026 12:07:37 +0100 (CET)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011051.outbound.protection.outlook.com
 [40.107.130.51])
 by mails.dpdk.org (Postfix) with ESMTPS id 4345F402B6
 for <dev@dpdk.org>; Fri, 18 Dec 2026 12:07:36 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W/KTYMY6JBlCYUE+1kpGiPB61/Tj5dqlYY0GXWXMwa+tPSqn4UJjzqzXtgC3IO3F+UQ7O/xpXJRxCgSCwfDoFCk39XAFZQbLQU/nnSLi0wskIvGXjcY0pPNHjtaKV86GkHR13s76Fd3xmpZiPNqdFuIDksISTp6NWJIeQiGnzmXmTUQJ1nGqMvLOZWoYa67A+O+R7kCG2M+g0OevjAEEbee8C/JfQ5lbZJL6BYv4+MJi8EfP5Yx0JbhT6Pl5MEu8kN+cLS1Q2/wCwA/T8bvJM4UHFTF9jyUIk0hlrCPcS6l+kHhlK2+So0O+kqpEwGHKNxR4LbmC7ZzgAJVy7g2wbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=os6hv04korGgqXV0U1A5YkSLcl77KNNda3QOs6/RgPM=;
 b=UobbihCjd5E/oQM6flRmgJvMRDXZpf9JQ9+qdtjut/b2UbV63Q86Hg1ZJNd7MFkni/pIO3qMylQ72ymIN6spVWrMibpETWrONBQ6FW5fGJnTm0rQzeHDBqUyGbpMwow8WPZD4pq5VeBLNz3DVRWD3XCgxbp1PW/UEZQdlAbjOmNthEQvfJOSfYXP+bRDg2cgsY7xgbhWRSe/tZuoqpssmdIFq0lyxJ/S/9pOaelm6MSmY4JqFu4WkSG6KWr1CgDdnuMGTgW8n84DTXkYL8eR+lvkchaArQDoJH0adhEZq3i0859goxsjBIlqB8ZudRFgFlbiGDvZAVzZr1NYgYKqHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=os6hv04korGgqXV0U1A5YkSLcl77KNNda3QOs6/RgPM=;
 b=IqR2BISYKFLBx3unp+5DNUeNUFgUw+mXNRTQCanAtUkW5gE7WMO8LCrMurbJHTmuJD1Sm44wHf07fpvYrd2fvXYamWH92Sjoz3W3Q3Wu++wgXhV6V/JM8VOLH+ga/xx17uZuVIFhwJwO72O1cVME4jG9TnVmz2bSjlylfdKQj++1f31LJiDYiHGStVAKcAH3AFKudx4UEwJzPpiEMrdoJ1x6cCyAY+u5ZtBUw8fQ/HPCb7h68YUZ5fdsMx/8vkULDBlWBgMGdNa52Nx1wMbpdH7lLowHvMfp14EFNYQxpizIFzSjiBj2gOaJciyvkDYm9OyY6FnsEVYR+DgqcNy/pQ==
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com (2603:10a6:10:243::22)
 by GV2PR04MB11190.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:07:32 +0000
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5]) by DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:07:32 +0000
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: Maxime Leroy <maxime@leroys.fr>, Jun Yang <jun.yang@nxp.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 "Sachin Saxena (OSS)" <sachin.saxena@oss.nxp.com>, Stephen Hemminger
 <stephen@networkplumber.org>, Vincent Jardin <vjardin@free.fr>
Subject: RE: [EXT] Re: [PATCH 48/60] drivers: allow DPAA2 Rx interrupt
 registration before arming
Thread-Topic: [EXT] Re: [PATCH 48/60] drivers: allow DPAA2 Rx interrupt
 registration before arming
Thread-Index: AQHdjtn0hC4vNHXs2Uycns3kc1lFfrdiohaA
Date: Fri, 18 Dec 2026 11:07:32 +0000
Message-ID: <DB9PR04MB830049B67D3F92BFA3A1B930E55C2@DB9PR04MB8300.eurprd04.prod.outlook.com>
References: <20261210122942.1609436-49-prashant.gupta_3@nxp.com>
 <20261217123948.1026460-1-maxime@leroys.fr>
In-Reply-To: <20261217123948.1026460-1-maxime@leroys.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-18T11:06:56.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: DB9PR04MB8300:EE_|GV2PR04MB11190:EE_
x-ms-publictraffictype: Email
client-request-id: 7cb1583f-b9ef-4e57-ac40-f8e76c83c693
request-id: 1e65244d-7fa9-44c3-1fd8-08df5cf71d4e
x-ms-office365-filtering-correlation-id: 1e65244d-7fa9-44c3-1fd8-08df5cf71d4e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|19092799006|376014|18002099003|22082099003|38070700021|10067099003|261022115727099003|261009223027099003|261102123227099003|261021135927099003|261021123027099003|261021130227099003|261028144727099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261021133027099003|261022113327099003|261022075727099003|261022105027099003|261021121427099003|4143699003|11063799006|5023799004|56012099006|4133799003|41080700001|15866825006;
x-microsoft-antispam-message-info: Jj3/eOCz9UDWCbZnngvFI83Se98zJEZZ6oDMWZ/XCqMVTVJpwNUZl1MIk8hyPLHv+bz2naUvbc3qCitsjvijuDhvJySvobd61jzHnOlZJvJ2H2C8PPNEbOO7b3r6COkjsgY/q3mnzcJlKo/neUGfY1TgCgt90qxvNS0gpepjoDYQdzVNmpb4nwM59tQci6Rzxr+kTUL8qDzbWMQ8Q0QDk0yvL9gMLLraUixwpKrMQiYe+LutG+pGHgQBriuUhyX4HMv7wQoEmbd9uNhSs6sSaZfR0ss1mhcO/3bCLTzPdK+Wc8cjBhlhWQPjPZivzTeCptcFqd+XyItzcw0IeIT0PY7XmgrvN4IpdVkQaigvWN48cla99KK+O8a6uwqkfs3+kGhtm856pMaOpP8IO3p5S2JuqRUquZxAC2qmlUsHMfnXeQed8yZ7DPUoWUQc0NPcClBXcbjUDtH3b8uDiWwlH85RlhrPT222/Qpg3SnKdVub29oobMlsqOq/lz8TJP/kuFXu9NLcL0N1GJo24ayzKHEMdFutujBzKsNxkH79QM6/+TrL5E3Qt9QE0QbpZBaOLkUPPS+QXkUp4YtZOdzmIULrgqhTIBncOZOgSxmbiXTLWPcHpfZON5uh3RkfbZ3Yv12CJ+DyCwfzBbPRBYxfNspkP/otc5fIzcHozDkzobBGPn9scdR/jWIdQAROUNNEdGmk8GeQdveJDCj9P5OIjm2oKKNhKpt2aDooprR2SdNobtTWxX6+a1iLS06G4KsI/xHoxFETPboS21vp4OtZEOGXcnK+Z2JkirOSrMeNcws=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022115727099003)(261009223027099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021130227099003)(261028144727099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261021133027099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021121427099003)(4143699003)(11063799006)(5023799004)(56012099006)(4133799003)(41080700001)(15866825006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Wm5OeXdSVEtmRVJERkEzbWVqSExpVUxmQkNRMUovcVgzdm5ualRpaWt5SFQ1?=
 =?utf-8?B?QURDNUQxSlRCQmZuQ3J2cnN1V2xOYm9OR3o4NDlMYVJMaDZLcC9sS0FXYTU0?=
 =?utf-8?B?Z3JkRHc1NmVTWGpLRkp1ZFBmemlST0ZwSWdEQUl1Mk41R0Z1emUxK1NHdVRI?=
 =?utf-8?B?bndzTnk2em1JSzExdkxnaUc0b1liTWprVXZWUWcyT3RuMUt6ZWg0ckk4RVBR?=
 =?utf-8?B?bXFKRXJHL2R0bmlxajdNQ29DcjZqODdveE9OREU3U1VCdlpoRWlsajBZck1h?=
 =?utf-8?B?ZGFvQXBqSklxdWdZaG9CSy93a0RvaUowbTIzdXBHZ1RXWHEyQVErWm5vUUNq?=
 =?utf-8?B?UnhqaEVWSmVocklXZTYzV2RLaTBtYnVROVZQbkwzZ0M0Uzdka01GYU5VeHJS?=
 =?utf-8?B?WWsvd2RTTUJpTVlWVkJYbU1vKzQ2OVhXeTBQQ2s0cnJCSFY4M2xyMFppY2hW?=
 =?utf-8?B?NnRML285YkNaYjIxQlp5Q0NsSkptWGxNeEtYZW40TGdCaU1KU2Q0NmI3WXUr?=
 =?utf-8?B?MGF2NldKYUxrOEpiTU1zamNHR3pjS1EwdjRzNG9MdkdOMlNIQlJTZGpmbXRz?=
 =?utf-8?B?cmpBMUdUSy91bzZDek9KUVZ1cWQvQks1YzY5aDNSUEI5bEUvUXJXNGVJR3lx?=
 =?utf-8?B?ZW0zSm0vRTArZ2phOTZGTldyTkh1UzF3bUpkVzhsNStNM0xhNGhXT3EvVHFj?=
 =?utf-8?B?TmoxeWpGV0JuVHowZ1BCTlZtZUtEME1SRmpWdDNiUkN6R3BTdjNIbkpaOVpk?=
 =?utf-8?B?RmQ2Q01xTzRjMkRSSGZWZisyM2VCenpVOU43ZU9ZUHc0MWtQZjhjTnl2cFBP?=
 =?utf-8?B?TkNzQ2Q4dXBmcUlMTENnYURRSHJTQUkzMURLV0xjWHIzSzVyamV4TEJMZFlS?=
 =?utf-8?B?dTA0Rzc0TkpLYkswdHBMeHNoVHF0c3p0cVpOZ0hEOHltcmhRTGJVcnRHTUpm?=
 =?utf-8?B?TXRVR25YZnNVS3hic3d3MEY0VjAvNFBITzZtNHI5M1d0UG5GWW9Vb3R0c0l1?=
 =?utf-8?B?cEkyRmVkRmNhMnp1OHNvL0hoMy8xNUlraU84WW80Z2pFY1k5OFRHTTdFankw?=
 =?utf-8?B?UjRIcXVBUG15cGZ4TGdYWjV1NmV1L29KR0FnT1Fjc1BQZ2ZMaGR5aUFveUZl?=
 =?utf-8?B?cisvcjZzNEZlVGNSMFZPWHJQRkVKUkRDQWhTdjJDRHpPN1VuQ2FyeDNiSmlO?=
 =?utf-8?B?a3ZSSEZDRm1Wckw3WkRtT0hTVVZZbUJIRkhJcUVjUk4zZGVjczh5VEZQeUpt?=
 =?utf-8?B?Y3Z0R2ZXaXAxdFZiREIwbkgyNFF4KzVla2JKRVRscERmeU1nZkc1cGZTWCt1?=
 =?utf-8?B?SVRleWJ5dlZ5N0JVS2EyWk5BSmxmbnhDL2NRT25GTTAwTHlsWHNGZTZBYjB6?=
 =?utf-8?B?ZytSYm4wRGZwaytTZHB4ZEo3bS9lZ2ZkL0lKaHhSZEY4ck1ZTklvV2txWlkv?=
 =?utf-8?B?SFNUbU1XRW5hT2dPb0JtSUtQcm5nTUVBVU1CZmRzakxlaGFhbkdGQ1l6QXJG?=
 =?utf-8?B?MVBLSTF1Vm5kaWxwdGtXdG55dWtLS3FmdnNJWUlSdnBZNndsY2pkbnJsOGVu?=
 =?utf-8?B?ckhmbFBtcitqQ1JHMlh2ZHFlL2hBOStQdzVXZkI2VS9EU2ZqOEZ3YVBya2Vm?=
 =?utf-8?B?eE54c3VwVVVqRmxsMlhMR25qaWRmYzV6amFuczk4Q3dYQzZkK2VSSXdyM2Rl?=
 =?utf-8?B?WEI4d2UrcmNsdzROZThxQXBxTGQ5Y1hxN3hPMnVLTUlTcTAwOGJyQm5IRWl1?=
 =?utf-8?B?NHNoZkNIa0grV2dCaURBNE5xeFE3QzlTOXZQckZaYXZON3FxS0ZKLy9KUkNP?=
 =?utf-8?B?YkdYdStJWk5tUzJVdFFaWmRtYTZyc250ckVnTE5GOGkrMksyeTZoR2NrVjlt?=
 =?utf-8?B?S3VVSU4wQVprQ096OThlMGNVYzNTQmxLWHdVY0RjZHZDUkJ1emUyei9aeEt4?=
 =?utf-8?B?Z0VVWmhMTDNMSExSb2hVWEVGbDJCNFQzM1ZpdERYZ3c1Z245UzNGQlBWa0Fj?=
 =?utf-8?B?Qk5ReEoxaUNXVWRibUxtYUVBTGNvb2lOVkprNjJHZmxLVEkzVEZyMTJPT2d5?=
 =?utf-8?B?ZDRzTW5zSXJQa3E5Y0JmSlVHa01HMDNQdHBlRXNXMEh5ZU9USEpiZnB0MUYv?=
 =?utf-8?B?VVI4MjRrVStBR3hKd1gxUlNQQVFFdUNKZ2NYeWd6Qnh5VWJiTmNOYWdHQ2Ny?=
 =?utf-8?B?bDNVV0lhSmVYbHN0VVplYlZRci9uaU9yT0Z6RUdYVnIwOSsyWGV5N3hJa2s5?=
 =?utf-8?B?cWJmam5lVlMyVXpiR21sdWpnRldOamgrN2FHcE5Eb2FrRThYSGdJai92ZURn?=
 =?utf-8?B?cVp5OEhHV1FTdXdPYlZjMHR5YmhuY254bTFZSEhaMGQ2Tkg2YjhsUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8300.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e65244d-7fa9-44c3-1fd8-08df5cf71d4e
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:07:32.7406 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t/D2GlJ/1g2lHP7EgTszKoal1c50ASW+vQJHjWrsvuR1csviGw49CILOvFrD0gngOslUZ6dF3DkmZQawpdwSbPCKM4D5Ev+QDx3ymgXAxXc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11190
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

DQpOWFAgQ29uZmlkZW50aWFsDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206
IE1heGltZSBMZXJveSA8bWF4aW1lLmxlcm95c0BnbWFpbC5jb20+IE9uIEJlaGFsZiBPZiBNYXhp
bWUgTGVyb3kNCj4gU2VudDogMTcgRGVjZW1iZXIgMjAyNiAxODoxMA0KPiBUbzogUHJhc2hhbnQg
R3VwdGEgPHByYXNoYW50Lmd1cHRhXzNAbnhwLmNvbT47IEp1biBZYW5nDQo+IDxqdW4ueWFuZ0Bu
eHAuY29tPg0KPiBDYzogZGV2QGRwZGsub3JnOyBIZW1hbnQgQWdyYXdhbCA8aGVtYW50LmFncmF3
YWxAbnhwLmNvbT47IFNhY2hpbg0KPiBTYXhlbmEgKE9TUykgPHNhY2hpbi5zYXhlbmFAb3NzLm54
cC5jb20+OyBTdGVwaGVuIEhlbW1pbmdlcg0KPiA8c3RlcGhlbkBuZXR3b3JrcGx1bWJlci5vcmc+
OyBWaW5jZW50IEphcmRpbiA8dmphcmRpbkBmcmVlLmZyPg0KPiBTdWJqZWN0OiBbRVhUXSBSZTog
W1BBVENIIDQ4LzYwXSBkcml2ZXJzOiBhbGxvdyBEUEFBMiBSeCBpbnRlcnJ1cHQNCj4gcmVnaXN0
cmF0aW9uIGJlZm9yZSBhcm1pbmcNCj4NCj4gQ2F1dGlvbjogVGhpcyBpcyBhbiBleHRlcm5hbCBl
bWFpbC4gUGxlYXNlIHRha2UgY2FyZSB3aGVuIGNsaWNraW5nIGxpbmtzIG9yDQo+IG9wZW5pbmcg
YXR0YWNobWVudHMuIFdoZW4gaW4gZG91YnQsIHJlcG9ydCB0aGUgbWVzc2FnZSB1c2luZyB0aGUg
J1JlcG9ydA0KPiB0aGlzIGVtYWlsJyBidXR0b24NCj4NCj4NCj4gT24gVGh1LCAxMCBEZWMgMjAy
NiwgUHJhc2hhbnQgR3VwdGEgd3JvdGU6DQo+ID4gUnggaW50ZXJydXB0IGZkcyBhcmUgd2lyZWQg
b25seSB3aGVuIHF1ZXVlcyBhcmUgYXJtZWQsIGxlYXZpbmcgYW4NCj4gPiB1bmJvdW5kIGZkIGlm
IHJlZ2lzdHJhdGlvbiBwcmVjZWRlcyBpbnRlcnJ1cHQgZW5hYmxlLg0KPiA+DQo+ID4gQ3JlYXRl
IHJlZ2lzdHJhdGlvbiBldmVudGZkcyBhdCBxdWV1ZSBzZXR1cCBhbmQgcmVwbGFjZSB0aGVtIG9u
IGFybQ0KPiA+IHdpdGggcXVldWUtb3duZWQgZHVwbGljYXRlcyBvZiB0aGUgd29ya2VyJ3MgRFBJ
TyBldmVudGZkLiBQcmVzZXJ2ZQ0KPiA+IGVwb2xsIHNldHRpbmdzIGFuZCBwZXItbGNvcmUgcG9y
dGFsIHNoYXJpbmcgd2hpbGUgaXNvbGF0aW5nIGZkDQo+ID4gcmVnaXN0cmF0aW9ucyBhY3Jvc3Mg
cXVldWVzIGFuZCBwb3J0cy4NCj4NCj4gSSBrbm93IHRoZSBnb2FsIGlzIG5vdCB0byBpbXBvc2Ug
YW4gb3JkZXIgb24gdGhlIGFwcGxpY2F0aW9uLiBCdXQgdGhlIG9yZGVyIGlzDQo+IHR3byBjYWxs
cyB0byBzd2FwOiBlbmFibGUgZmlyc3QsIHRoZW4gcmVnaXN0ZXIuDQo+DQo+IEkgYWxzbyB3YW50
ZWQgdG8gbWVudGlvbiBteSBsM2Z3ZC1wb3dlciBzZXJpZXMsIHdoaWNoIGFkZHJlc3NlcyB0aGUN
Cj4gYXBwbGljYXRpb24tc2lkZSBldmVudGZkIHJlZ2lzdHJhdGlvbiBvcmRlcmluZyBpc3N1ZSwg
aW4gcGF0Y2ggMy82Og0KPg0KPiBbUEFUQ0ggdjIgMC82XSBleGFtcGxlcy9sM2Z3ZC1wb3dlcjog
Zml4IFJ4IGludGVycnVwdCBtb2RlIGZvciBzaGFyZWQgRkQNCj4gUE1Ecw0KPiBodHRwczovL2V1
cjAxLnNhZmVsaW5rcy5wcm90ZWN0aW9uLm91dGxvb2suY29tLz91cmw9aHR0cHMlM0ElMkYlMkZt
YWlscy4NCj4gZHBkay5vcmclMkZhcmNoaXZlcyUyRmRldiUyRjIwMjYtDQo+IFNlcHRlbWJlciUy
RjM0NTQ3NC5odG1sJmRhdGE9MDUlN0MwMiU3Q3ByYXNoYW50Lmd1cHRhXzMlNDBueHAuYw0KPiBv
bSU3QzBkZjhkYjdiODM1MjRjNzRkMmZjMDhkZjVjM2FkOGZhJTdDNjg2ZWExZDNiYzJiNGM2ZmE5
MmNkDQo+IDk5YzVjMzAxNjM1JTdDMCU3QzAlN0M2MzkzMzE4NjI2NDQ1NDg0NjQlN0NVbmtub3du
JTdDVFdGDQo+IHBiR1pzYjNkOGV5SkZiWEIwZVUxaGNHa2lPblJ5ZFdVc0lsWWlPaUl3TGpBdU1E
QXdNQ0lzSWxBaU9pSlhhVw0KPiA0ek1pSXNJa0ZPSWpvaVRXRnBiQ0lzSWxkVUlqb3lmUSUzRCUz
RCU3QzAlN0MlN0MlN0Mmc2RhdGE9RmFoOUINCj4gcTJPanRzUjBEWHlmTHRBVXpuaUk2WkZZaUR2
RHFKNEl1bEdlU00lM0QmcmVzZXJ2ZWQ9MA0KPg0KPiBUaGUgYXBwbGljYXRpb24gaGFzIHRvIGJl
IGFkYXB0ZWQgYW55d2F5OiB0aGUgZW5hYmxlIHN0aWxsIHJldHVybnMgLUVBR0FJTiBpbg0KPiB0
aGlzIHNlcmllcywgYW5kIGwzZndkLXBvd2VyIGRvZXMgbm90IGNoZWNrIGl0IHRvZGF5LiBQYXRj
aA0KPiAyLzYgb2YgdGhlIHNhbWUgc2VyaWVzIGZpeGVzIHRoYXQuDQo+DQo+IFNvbHZpbmcgdGhl
IG9yZGVyIGluIHRoZSBQTUQgY29zdHMgcmVzb3VyY2VzIGluc3RlYWQuIFRoZSBwZXItcXVldWUg
bW9kZSBvZg0KPiA1NC82MCB0YWtlcyBvbmUgRFBJTyBwZXIgUnggcXVldWUsIGFuZCB0aGUgRFBJ
T3MgYXJlIGxpbWl0ZWQ6DQo+IDEyIHdvcmtlcnMgYW5kIDUgcG9ydHMgb2YgMTIgUnggcXVldWVz
IG5lZWQgNzMgb2YgdGhlbSwgYW5kIEkgY2FuIGNyZWF0ZQ0KPiBvbmx5IDY1IG9uIG91ciBMWDIx
NjBBIGJvYXJkIChJIGRvIG5vdCBrbm93IGlmIGl0IGlzIGEgaGFyZHdhcmUgbGltaXQpLg0KPg0K
PiBXaXRoIHRoZSBhcHBsaWNhdGlvbiByZWdpc3RlcmluZyBhZnRlciB0aGUgZmlyc3QgZW5hYmxl
LCB0aGUgUE1EIGRvZXMgbm90IG5lZWQNCj4gdGhlIGV2ZW50ZmQgY3JlYXRlZCBhdCBxdWV1ZSBz
ZXR1cCwgYW5kIGl0IGhhcyBub3RoaW5nIHRvIHJlcGxhY2UgYXQgdGhlIGZpcnN0DQo+IGVuYWJs
ZS4gU28gaXQgZG9lcyBub3QgbmVlZCB0aGlzOg0KPg0KPiA+IC0tLSBhL2RyaXZlcnMvbmV0L2Rw
YWEyL2RwYWEyX2V0aGRldi5jDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvZHBhYTIvZHBhYTJfZXRo
ZGV2LmMNCj4gPiArICAgICAgICAgICAgIHJldCA9IHJ0ZV9pbnRyX3J4X2N0bChpbnRyLCBlcGZk
LCBSVEVfSU5UUl9FVkVOVF9ERUwsDQo+ID4gKyBvbGRfdmVjLCBOVUxMKTsNCj4gWy4uLl0NCj4g
PiArICAgICAgICAgICAgIHJldCA9IHJ0ZV9pbnRyX3J4X2N0bChpbnRyLCBlcGZkLCBSVEVfSU5U
Ul9FVkVOVF9BREQsDQo+ID4gKyB2ZWMsIGRhdGEpOw0KPg0KPiBIZXJlIHJ4X3F1ZXVlX2ludHJf
ZW5hYmxlKCkgZGVsZXRlcyBhbmQgYWRkcyB0aGUgcmVnaXN0cmF0aW9uIG9mIHRoZQ0KPiBhcHBs
aWNhdGlvbiBpbiBpdHMgZXBvbGwgaW5zdGFuY2UsIGZyb20gdGhlIHN0YXR1cywgZXBmZCBhbmQg
ZGF0YSBvZiB0aGUNCj4gcnRlX2Vwb2xsX2V2ZW50LiBUaGF0IHN0YXRlIGJlbG9uZ3MgdG8gRUFM
IGFuZCB0byB0aGUgYXBwbGljYXRpb24sIG5vdCB0byB0aGUNCj4gUE1ELg0KPg0KPiBUaGUgUE1E
IGRvZXMgbm90IG5lZWQgaXRzIG93biBkdXAgb2YgdGhlIERQSU8gZmQgZWl0aGVyLCB3aXRoIFZp
bmNlbnQncyBFQUwNCj4gc2VyaWVzOg0KPg0KPiBbUEFUQ0ggMC8yXSBpbnRlcnJ1cHRzOiBmaXgg
UnggaW50ZXJydXB0IG9mIGEgcXVldWUgdGhhdCBtb3ZlcyB0byBhbm90aGVyDQo+IHRocmVhZA0K
PiBodHRwczovL2V1cjAxLnNhZmVsaW5rcy5wcm90ZWN0aW9uLm91dGxvb2suY29tLz91cmw9aHR0
cHMlM0ElMkYlMkZtYWlscy4NCj4gZHBkay5vcmclMkZhcmNoaXZlcyUyRmRldiUyRjIwMjYtDQo+
IERlY2VtYmVyJTJGMzUzMjg5Lmh0bWwmZGF0YT0wNSU3QzAyJTdDcHJhc2hhbnQuZ3VwdGFfMyU0
MG54cC5jDQo+IG9tJTdDMGRmOGRiN2I4MzUyNGM3NGQyZmMwOGRmNWMzYWQ4ZmElN0M2ODZlYTFk
M2JjMmI0YzZmYTkyY2QNCj4gOTljNWMzMDE2MzUlN0MwJTdDMCU3QzYzOTMzMTg2MjY0NDU3OTM3
NCU3Q1Vua25vd24lN0NUV0YNCj4gcGJHWnNiM2Q4ZXlKRmJYQjBlVTFoY0draU9uUnlkV1VzSWxZ
aU9pSXdMakF1TURBd01DSXNJbEFpT2lKWGFXDQo+IDR6TWlJc0lrRk9Jam9pVFdGcGJDSXNJbGRV
SWpveWZRJTNEJTNEJTdDMCU3QyU3QyU3QyZzZGF0YT1IVm5PDQo+IDM5eXBjZ2VqVk81ZlZLckpL
YUUlMkZxRmdmM1JTYTRkZTFzJTJCNWhBWWMlM0QmcmVzZXJ2ZWQ9MA0KPg0KPiAiW1BBVENIIDIv
Ml0gaW50ZXJydXB0czoga2VlcCB0aGUgdmVjdG9ycyB0aGF0IHNoYXJlIGFuIEZEIiBnaXZlcyBl
YWNoIHF1ZXVlDQo+IG9mIGEgc2hhcmVkIGZkIGl0cyBvd24gZXBvbGwgZW50cnkuICJbUEFUQ0gg
MS8yXSBpbnRlcnJ1cHRzOg0KPiByZXBvcnQgYSB2ZWN0b3IgaW4gYW5vdGhlciBlcG9sbCBpbnN0
YW5jZSIgaGFuZGxlcyBhIHF1ZXVlIHRoYXQgbW92ZXMgdG8NCj4gYW5vdGhlciB0aHJlYWQuDQo+
DQo+IENvdWxkIHlvdSBkcm9wIHRoaXMgcGF0Y2gsIGFuZCByZXZpZXcgYW5kIHRlc3QgdGhlIHR3
byBzZXJpZXMgb24NCj4gZHBhYTIgaW5zdGVhZD8NCj4NCj4gTWF4aW1lIExlcm95DQoNClRoYW5r
cywgTWF4aW1lLiBBZ3JlZWQgdGhhdCB0aGUgUE1EIHNob3VsZG4ndCByZXdyaXRlIHRoZSBhcHBs
aWNhdGlvbidzIGVwb2xsIHJlZ2lzdHJhdGlvbnMuDQoNClRoZSBldGhkZXYgQVBJIGlzIHBlciBS
eCBxdWV1ZSwgYnV0IHRoZSBGRCBzaG91bGQgZm9sbG93IHRoZSBhY3R1YWwgaW50ZXJydXB0IHNv
dXJjZS4gUXVldWVzIGluIHBlci1sY29yZSBtb2RlIGNhbiBzaGFyZSB0aGUgRFBJTyBmZCwgd2l0
aCBFQUwgbWFuYWdpbmcgdGhlaXIgaW5kZXBlbmRlbnQgZXBvbGwgcmVnaXN0cmF0aW9ucy4gSW4g
ZGVkaWNhdGVkIG1vZGUsIGVhY2ggcXVldWUgY2FuIHVzZSBpdHMgb3duIERQSU8gZmQgZGlyZWN0
bHkuDQoNCkknbGwgcmV2aWV3IGFuZCB0ZXN0IGJvdGggc2VyaWVzIG9uIERQQUEyLCB1c2luZyBz
dWNjZXNzZnVsIGVuYWJsZSBiZWZvcmUgcmVnaXN0cmF0aW9uIGluIGJvdGggbW9kZXMgYW5kIGNv
bnRpbnVpbmcgdG8gcG9sbCBvbiAtRUFHQUlOLg0KT25jZSB2YWxpZGF0ZWQsIEknbGwgZHJvcCB0
aGUgUE1ELXNpZGUgcGxhY2Vob2xkZXIgZXZlbnRmZHMgYW5kIGVwb2xsIHJlLXJlZ2lzdHJhdGlv
biBjb2RlLg0K
