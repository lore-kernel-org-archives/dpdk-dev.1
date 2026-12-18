Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38482606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 11:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=GlfHfWG5
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E0E4140631;
	Fri, 18 Dec 2026 12:06:41 +0100 (CET)
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazon11013049.outbound.protection.outlook.com
 [52.101.83.49]) by mails.dpdk.org (Postfix) with ESMTPS id 0D00B402B6
 for <dev@dpdk.org>; Fri, 18 Dec 2026 12:06:40 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gywxf4J1xRMnaXbnAvhzuvwScojiQiL5VwFNbFB3ed0G4CtH2egqFKsw7bt4kXmlV9HrBaWFIftiR4mcf0uJ/GG+VDpzdtCZG6+3KEi1U6w9U3ZqCHi6oVCH5PTgfNfrGof9q8AWQvILhWRJZwzXvPeVOwDU5IgOXuwVrIzMkdi4VJhZAmHu2zu1rMtfMV1ILbiMeI8pZ3ql9Cmc3Y4pJCJtMTWvd4TsWtWiGwct6CPiQgPKD/Yy1ncodLfFtF9NRwwWjz9FFn7jM2kfnD+vP5ACdeNa1m/euHaxH2+tlESrCVM2Ut7W3+VIoP3LjjOFe/OCk414Ey3oK1/RYpWq/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aGXParoA459yqsYBMjZnM0STC9bz5G51WGns4rqCEC0=;
 b=h+6fKmP1PkXrOJ104w0T3OsfvKgT9bEQT2SUYRpNTL4xYF9zbmJncYqsZ0AibjeMIdQGIvao0xZxmuy0KnctjFMXofzNHOzU7nhIiT+8KUmjHu9FF+/hqNthTg02OJq3LAOtuWsTnJuFwc1K2nMsKWV8TqZ4wsup5iZ2AfoORiQfIqkRRdqsSsksoDd5qV1aOXR7wdZkjCcob+hzK3eUrHwzPYxwGk9tff9Npz3L31gMuo4KhIA4pNMwGG3KdyQtpRg8vvGw7runZZsndvqfePOL0dIUu5KSAN4MAnimCit8lxin6X6bBkT+gcvkG7R/aqe/Qkl7kDkIHwAwDgIQOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aGXParoA459yqsYBMjZnM0STC9bz5G51WGns4rqCEC0=;
 b=GlfHfWG5isUkDE/ufGYyv5wxLisxIHxbGyyVba5tMT4p552caQQGW6c354RiR4BLCKBlLhMUygcSOIHG8Awfc1J+uFZt7VW8CGJYogfBn3Owm9jmpRwZpOLtT4r4RYkaQU398IX9TPQp3erfXLIdF/pekHRCH1TAwWq+kbdHt5/faRFTxWpEBKp8JtD5EKMVyDDmdXwBgVaFm6RQpq643Srt7M06z/6Fdc4qOSObxkyLoUA5eNpSNMfFM5VeEo9rcuKFSuw59xyqCGw/YYja6FsaIt4KHGW+1Bz9kFZKb42OBsmxZtfB2hFtsoZL60lVDmG09tGsTrZphIlkz4x0tw==
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com (2603:10a6:10:243::22)
 by GVXPR04MB11020.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:06:35 +0000
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5]) by DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:06:35 +0000
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: Maxime Leroy <maxime@leroys.fr>, Jun Yang <jun.yang@nxp.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 "Sachin Saxena (OSS)" <sachin.saxena@oss.nxp.com>, Stephen Hemminger
 <stephen@networkplumber.org>
Subject: RE: [EXT] Re: [PATCH 53/60] drivers: consolidate DPAA2 Rx dequeue
 paths
Thread-Topic: [EXT] Re: [PATCH 53/60] drivers: consolidate DPAA2 Rx dequeue
 paths
Thread-Index: AQHdjtn2LgCbnuREuUircCTj0jKmk7diodDg
Date: Fri, 18 Dec 2026 11:06:35 +0000
Message-ID: <DB9PR04MB83003BA3EB0E56DA5CCECDFAE55C2@DB9PR04MB8300.eurprd04.prod.outlook.com>
References: <20261210122942.1609436-54-prashant.gupta_3@nxp.com>
 <20261217125443.1029240-1-maxime@leroys.fr>
In-Reply-To: <20261217125443.1029240-1-maxime@leroys.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-18T11:05:57.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: DB9PR04MB8300:EE_|GVXPR04MB11020:EE_
x-ms-publictraffictype: Email
client-request-id: b4b12866-2559-4337-addb-028680f01c64
request-id: 0a7f5e14-e9bd-4c81-83cf-08df5cf6fb18
x-ms-office365-filtering-correlation-id: 0a7f5e14-e9bd-4c81-83cf-08df5cf6fb18
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|19092799006|22082099003|38070700021|18002099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: xHev7xtMRvkBXeIb/cwC1vJKTtTHE7kTylm5IsjfZhXFz1/YF7gULYNWP+c6p2XfVn59Kyzszn1PdOeU39OnghLb/gDv/ZYJE0YFifENbg4y6AdBRbc7gR8wC1/nRuFQzxWhvbdJYNH9e/g7KwwBrUsqCEwv2iSEqCiwFpYtXMHCGo54Dy+XA+/JxfeulrQTxHWPHHvbwsLzJNoycy+DaOrJY/7JT2I2kzN9P9s3RKG02cQG2nEZJwQ3WtSojD20ghmG3K/1MxWtwGWpUmITY+Cl8Die5VZNFOoq6WdqWOlDT6TEF8eAASXB3EeqOFicl1ulc27A7TEBAzb8LVNkOmaW6swtpUkwQEaHsf0k/ieSurgZQrSuKS8uxaMAG2KGbcoSR09dza5fUa0iKuX3gtCOfoupRgzU0gViilBiiuj1Zqk4z+mD1kR9Vetnt+7hQEYBr+suNz2oSLZoQX2xAg64JtrCoLAXGC4mleFMWbz6TXj69qs1HTHfac73cdYesnVmRJZIlRGb8qOE04mEh6x8/qMAqGFJl533IoCEd/ZzhhPJzPgZuAdUYwvVWDbhOovdQtVQHVGJoZ5TTn9RQx0BzE7L8z9hu1HsInS5azw+kETuSLE09fLrUNwvNX8u3xYcnng4NtDFri3XwXRzObAFGNDwybAlJFu2TGpho/27iI7VWX3kqnP0RS5cJ74O7UUrNrLWr1UmsbO88ngTQy038RODYXvem10l5Zt3tOo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(19092799006)(22082099003)(38070700021)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MGJTOXgwZkZ0dytGdGx1VDBPMDh4aFNOMFJwbUx1dGtRQlZTc1JYTHhLSG1F?=
 =?utf-8?B?WWN5NWlKNHFxUVZCdS9Cekt0K0JWOXVzSTgrVHFYd0pIUjRkaXlDK1J3SlN4?=
 =?utf-8?B?MGNyNU54UW8wQ3JtcWc2bllwa2RvVmV6eDRhS2tpM21hQXV0RzhYNkY5MTZu?=
 =?utf-8?B?QmNITU9sbUtNckgyU2RPWjJMTk1aWWhvRzBEZGdyNkVKUGt0T3lHZ25TVVJG?=
 =?utf-8?B?RmcxbmNoUHZnaXJ5VExHMks3aE5IcUhmUnB4U0V6VXRna2tWOU9URVJGaVFv?=
 =?utf-8?B?UXN2am5iNU5ZRHVsZ0JPY0NBZ2V2T1dnenc3ZHczTTN2eDJkSXVFYWRVd21h?=
 =?utf-8?B?SVRoMGFaWThZQmNBdEdJcEt5ZTd5ejBzT0JkODErTkU3c2NYd1lyZmU3c3JZ?=
 =?utf-8?B?Zm5FYkVXWll6b09yRVhLb2hlYTNOQkNoV0RqdjUrOXlySTh6aDl6aUtIZzQv?=
 =?utf-8?B?TU9kUncrZHBuVlNuRVlOQU9QLyt3eG90VHVNZ202Z1pDaWtScWlXMkhDR1R2?=
 =?utf-8?B?azRtVnFjWk9GUldBVGNjUnJyd3VteFUwalcxYVNDaDlTQWY1NlRzYmtpZjNN?=
 =?utf-8?B?VXhpdkhka3FQaFFNNS9RM2lRUHRpaGR2c1hRckdnV05aRlIyTm1ORi94Q0d5?=
 =?utf-8?B?WE9FMDZzWk43VFVvOC9XZjdhTnVYSWZMMkZqS2J4M1UxcWVMMkFrdzdtUERH?=
 =?utf-8?B?d3BjSzVOdVVhb3ZBMVc2OWZIUnV0VllOb0lRZFNPUXl0MVRCL2JiYk1rUms0?=
 =?utf-8?B?dnpjZ2lUMkxPeVNvWmVrOEdrYjVsbmd5aERVM3Y1RmdwZ3d0aVkrT2R5c2Iv?=
 =?utf-8?B?QVlZVEZiQjUvT2l0aDNaYVdYY3N0MWJja0dCdlVWdGoyRmlWNVZmbms4MDdo?=
 =?utf-8?B?THpVL3BFd05lcFZYbFdwWXlLMitvZjJXYVR2R2FHUW5KUTJ6Y0JXYjI4dXZB?=
 =?utf-8?B?OE9OVXBuc3JRZkxGczd0OGUrTDFTcHE5WFZHN0VZTHNCMGt4RlEzWWdHU1ND?=
 =?utf-8?B?VVJjSVpvRzRYaHVwSE1rcUtvUDdqZlFaQm9kVkt3c0twNkZmZlhiSS8rblM3?=
 =?utf-8?B?UGJWYXE1dSs3RlREL2l0RWtTNlJpOEt3Z1QzV0xNQzRRWFpPSWxVZTZWZmFi?=
 =?utf-8?B?MFZhRHl5RS81UGQyaXFJVjJRajNTYVdvaEZhVm9lRFB0ejFpK1EzSnp2UVUx?=
 =?utf-8?B?dmlhTlBtVUhyMHl3VmRIT09aa2Z5UUFQMjdGT3Axd0RXQytSZTZxbmcxODUr?=
 =?utf-8?B?WHNuRUw2UnNsMEwvNWw0Z3FOdFJWaG9Ja09HMXlBUUZCSTg1Q1UzMml5TkZi?=
 =?utf-8?B?SmNyZk1ZcTFjYzFMM3d6REl5QmY0ZUgxVk5IYmhraFl2TXJpa0ZLenRuQk1m?=
 =?utf-8?B?S0JNTzMxd1J6OVFYaFRtenJLTitTT1ZRa0dzb245bXNNZ1JKR1JrdzUyVWtT?=
 =?utf-8?B?VDd4UXhaaTVKbDRWUk5BWTM0UjZTM04xcUs3TEd0cG94ZWtQRFhGOGJUR0I1?=
 =?utf-8?B?YkJXelZUaEVIQUxCaHhyNldzay9GSXJIOUVZZzV2NDBhNkpQUHYrYmxteEM3?=
 =?utf-8?B?aHNVTk5jVm43a0srdXFaR0g2U1pmaWNrdjZmTlJmN0pST0FTSUNhM0VNNmFX?=
 =?utf-8?B?YnBIK2xXR3MvaHA1ZllzSmljTVgrUTRzdnRlUzBkc1BpUjVHTGxmeTJFb3FR?=
 =?utf-8?B?bUV6UXZUdllDcnFmNkxFdDB2R1JEaGlTc1RGdk5jdStGNUJYYXVSYnV5VUFv?=
 =?utf-8?B?NnpuNEZYOFJ1V3V4MktNVnJJMnlxWDZKYy9na29FK2VhclNSVjBYNXV0Z0F4?=
 =?utf-8?B?bTJKWWJHSWloZTc4T1NKRER2NW1Lc0NVVEg5OGZvTmROVngzdHRjdm1HQkYz?=
 =?utf-8?B?eTJmSlJYeFRVL0VwdS8rYThVNHB4M0NWc1c1dldxSmVpVGtic29QTDk2b3Zz?=
 =?utf-8?B?ZXNzaUpQL0dlUGhOY3owMUN1aWxrUkpNTHpvaDJHV3NwZS80cDVVVm5CNzdR?=
 =?utf-8?B?YndGQU85THZUUjY0QzgzZ0pTN2FJWGJjV25mMmdjaVdsMVdkS0h0S1RGN3lz?=
 =?utf-8?B?TE1CQ0VkcU8rRFdnYW04NUhpTzIrazZJMDZBUEJwSHhqU05wYytGbUZ6Z1NP?=
 =?utf-8?B?ZXliUlRyNXZOVE1udzdMTmJ5dDVEL2pNQk4yelpRaE5XWHcwemNaTHkzWTBR?=
 =?utf-8?B?N1hkZnpleDFScUllVHFqdUg4anM0aVV2bllQU1RVbysyclRoWnNndW1uSmxC?=
 =?utf-8?B?bmQ5a3p0MWFoQ0hyS1VMdDdzeWlJV2h5M29xVFpGdE10d1NzblJkNU5JVHI0?=
 =?utf-8?B?Vm0zN0owY2YwZW1uTU5BQ2JVU2NFYmRLTHVCWUlpWmVKbG5MMzg5Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8300.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a7f5e14-e9bd-4c81-83cf-08df5cf6fb18
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:06:35.3186 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5v4qcc60mvUFaSBOb0h/hIm8k31e5/UqNzWjnq7NsEkTnYQDt+YMOo0CLEQwYJc5jg1L85b5j/9oK8jBstQHpPHTrFv65zo+qSQUCxq+vqs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB11020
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

DQoNCg0KTlhQIENvbmZpZGVudGlhbA0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBG
cm9tOiBNYXhpbWUgTGVyb3kgPG1heGltZS5sZXJveXNAZ21haWwuY29tPiBPbiBCZWhhbGYgT2Yg
TWF4aW1lIExlcm95DQo+IFNlbnQ6IDE3IERlY2VtYmVyIDIwMjYgMTg6MjUNCj4gVG86IFByYXNo
YW50IEd1cHRhIDxwcmFzaGFudC5ndXB0YV8zQG54cC5jb20+OyBKdW4gWWFuZw0KPiA8anVuLnlh
bmdAbnhwLmNvbT4NCj4gQ2M6IGRldkBkcGRrLm9yZzsgSGVtYW50IEFncmF3YWwgPGhlbWFudC5h
Z3Jhd2FsQG54cC5jb20+OyBTYWNoaW4NCj4gU2F4ZW5hIChPU1MpIDxzYWNoaW4uc2F4ZW5hQG9z
cy5ueHAuY29tPjsgU3RlcGhlbiBIZW1taW5nZXINCj4gPHN0ZXBoZW5AbmV0d29ya3BsdW1iZXIu
b3JnPg0KPiBTdWJqZWN0OiBbRVhUXSBSZTogW1BBVENIIDUzLzYwXSBkcml2ZXJzOiBjb25zb2xp
ZGF0ZSBEUEFBMiBSeCBkZXF1ZXVlDQo+IHBhdGhzDQo+DQo+IENhdXRpb246IFRoaXMgaXMgYW4g
ZXh0ZXJuYWwgZW1haWwuIFBsZWFzZSB0YWtlIGNhcmUgd2hlbiBjbGlja2luZyBsaW5rcyBvcg0K
PiBvcGVuaW5nIGF0dGFjaG1lbnRzLiBXaGVuIGluIGRvdWJ0LCByZXBvcnQgdGhlIG1lc3NhZ2Ug
dXNpbmcgdGhlICdSZXBvcnQNCj4gdGhpcyBlbWFpbCcgYnV0dG9uDQo+DQo+DQo+IE9uIFRodSwg
MTAgRGVjIDIwMjYsIFByYXNoYW50IEd1cHRhIHdyb3RlOg0KPiA+IC0tLSBhL2RyaXZlcnMvbmV0
L2RwYWEyL2RwYWEyX3J4dHguYw0KPiA+ICsrKyBiL2RyaXZlcnMvbmV0L2RwYWEyL2RwYWEyX3J4
dHguYw0KPiA+IC0gICAgIC8qIHRoZSBlcnJvci1xdWV1ZSBkcmFpbiBydW5zIG9uIHRoZSByZWd1
bGFyIHBvcnRhbA0KPiAoRFBBQTJfUEVSX0xDT1JFX1BPUlRBTCk7DQo+ID4gLSAgICAgICogdGhl
IGNoYW5uZWwvaW50ZXJydXB0IHBhdGggb3ducyB0aGUgZXRocnggcG9ydGFsLCBzbyBza2lwIGl0
IHRoZXJlDQo+ID4gLSAgICAgICovDQo+ID4gLSAgICAgaWYgKCFieV9jaGFubmVsICYmIHVubGlr
ZWx5KHByaXYtPmZsYWdzICYNCj4gRFBBQTJfUlhfRVJST1JfUVVFVUVfRkxBRykpDQo+ID4gLSAg
ICAgICAgICAgICBkcGFhMl9kZXZfcnhfZXJyX3BrdHNfZHVtcChwcml2LT5yeF9lcnJfdnEpOw0K
PiBbLi4uXQ0KPiA+ICsgICAgIGlmICh1bmxpa2VseShwcml2LT5mbGFncyAmIERQQUEyX1JYX0VS
Uk9SX1FVRVVFX0ZMQUcpKQ0KPiA+ICsgICAgICAgICAgICAgZHBhYTJfZGV2X3J4X2Vycl9wa3Rz
X2R1bXAocHJpdi0+cnhfZXJyX3ZxKTsNCj4NCj4gVGhpcyBndWFyZCBjb21lcyBmcm9tIHRoZSAy
Ni4wNyBSeCBpbnRlcnJ1cHQgY29kZS4gdjUtUzMgMDEvMTQgYWxyZWFkeQ0KPiByZW1vdmVkIGl0
IGZyb20gdGhlIHByZWZldGNoIGJ1cnN0LiBUaGlzIHBhdGNoIHJlbW92ZXMgaXQgZnJvbSBib3Ro
IFJ4IGJ1cnN0cywNCj4gYW5kIHRoZSBjb21taXQgbG9nIGRvZXMgbm90IG1lbnRpb24gaXQuDQo+
DQo+IGRwYWEyLnJzdCBzdGlsbCBzYXlzIHRoZSBvcHBvc2l0ZSBvZiB0aGUgY29kZS4gSW4gIlJ4
IHF1ZXVlIGludGVycnVwdHMiLCBpdCBzYXlzDQo+IHRoYXQgdGhlIFJ4IGVycm9yIHF1ZXVlIGlz
IG5vdCBkcmFpbmVkIHdoaWxlIGEgcXVldWUgcnVucyBpbiBpbnRlcnJ1cHQgbW9kZS4NCj4NCj4g
UGxlYXNlIHJlc3RvcmUgdGhlIGd1YXJkIGluIGRwYWEyX2Rldl9yeCgpIGFuZCBkcGFhMl9kZXZf
cHJlZmV0Y2hfcngoKSwgb3INCj4gZXhwbGFpbiB3aHkgaXQgaGFzIHRvIGdvIGFuZCBmaXggdGhl
IGd1aWRlLg0KPg0KPiBNYXhpbWUgTGVyb3kNCg0KVGhhbmtzLCBNYXhpbWUuIEFncmVlZCB0aGF0
IHRoZSBkZXF1ZXVlIGNvbnNvbGlkYXRpb24gc2hvdWxkIHByZXNlcnZlIHRoZSBleGlzdGluZyBi
ZWhhdmlvciBoZXJlLiBJJ2xsIHJlc3RvcmUgdGhlIGNoYW5uZWwtbW9kZSBndWFyZCBpbiBib3Ro
IFJ4IGJ1cnN0IHBhdGhzIHNvIHRoYXQgcmVndWxhciBwb2xsaW5nIHN0aWxsIGRyYWlucyB0aGUg
ZXJyb3IgcXVldWUsIHdoaWxlIGludGVycnVwdC1tb2RlIHF1ZXVlcyBza2lwIGl0IGFzIGRvY3Vt
ZW50ZWQuDQo=
