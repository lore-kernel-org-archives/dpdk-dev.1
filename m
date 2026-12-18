Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A5A606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Hsm9n1j6
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5AD7F40640;
	Fri, 18 Dec 2026 11:34:39 +0100 (CET)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013038.outbound.protection.outlook.com [52.101.72.38])
 by mails.dpdk.org (Postfix) with ESMTPS id C720540645
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:34:37 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xxRC9MbpL0wvKl/eEOGU2ppoo4aWIX3D+vSkWs0b1tFpzk8KfCSxklsKZWtR3tprc/Tf24DIHC0OCFOjjeZd7C+kemiqdXoz6LlAhYRBPNEBk3/2xzae3ZvVMb+KiMFWXqGMTA7yVTjcHgxfEJ0M5MRmQS3I0aDSD3b6vkuuOXnJOvHhCglcxR0RQ73T0LtKxGS1mfNqmj4hodg+hxe5FfEWxljPDn9Xv6crzMlLnvzXizXAWffiy9MM0mZOpM8CBcY1coe+JzxeSTUlfsNWwAk7KMI2PvuOePXXFZ+fS7wZUDoldeHZzm10O3iIufHIMJMG2waPU9EpNbXPKArZNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rpCSHui7mTi1nXKk0I7oF4xnBup/eN42Aa01oXzEqk0=;
 b=LiXe8cndaSP0I/VfvMkBhQYNmqoiBSlBhE+yZWAqiOKH6OKbIzSC/Go8DW63JkvX0NcmCn8gTOvSH3UqzIWId+Axj7sB1f8PVV3W7Ck3rfBDuKy34xPnMkxMwAzpVLnPeUDJDs8nAGZAktzV4eEfoh+dOXAGcGccuGdNKNn/hsB9Yq4bYS+OEOqzLgA5txrisC1JOwzdxGpYvvllgIVTYiIfBeP99By8VmOJPC0C4Z3Cx0Ya6+W/p8sNPWO6DPYKBWqm/Q2TTZWCDv4KilHAAWspFajc7jzP0TnUJ9dOBOuDEU+97ff4U3rJWMD9bH79SVoLlWLXj9iOvOi8P+xbFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rpCSHui7mTi1nXKk0I7oF4xnBup/eN42Aa01oXzEqk0=;
 b=Hsm9n1j6eHe8j9SSSbAZHvJSp/7F0aDOcwm8wZyQxRZHmZ6dkKMfZWlhTR0Rwkoz76RFNdW75CFkCSHDVxbyPWrL54wv0PNJDR1Ben2itHtxSyFGL+F0JzPrmVQZ0k74baU3h2fmNT05xO+IWSgL8fZ5vbRTwfaotxEcv5hEDZEPokYMJCIdNsoi7/xuA9ZkiF4ZSg13uo0SGin74/F7zwBugHEANhgTY4EPeaU18AO3ZK8ewLon3YYioalxSUNMMe+w3h69VHJATc2+j+6CHnQf/NKFHtvcr1o/KmjXuz+JJxxlm7uIqItw7OTOGgTHi7Dvvyc4cK1ie0fSdZfdmQ==
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com (2603:10a6:10:243::22)
 by PAWPR04MB9988.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 10:34:34 +0000
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5]) by DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:34:34 +0000
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: Maxime Leroy <maxime@leroys.fr>, Jun Yang <jun.yang@nxp.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 "Sachin Saxena (OSS)" <sachin.saxena@oss.nxp.com>, Stephen Hemminger
 <stephen@networkplumber.org>
Subject: RE: [EXT] Re: [PATCH 45/60] net/dpaa2: share Rx congestion groups per
 traffic class
Thread-Topic: [EXT] Re: [PATCH 45/60] net/dpaa2: share Rx congestion groups
 per traffic class
Thread-Index: AQHdjtn5G99ZaUeT7kehXwEY1BfJTLdimP+w
Date: Fri, 18 Dec 2026 10:34:34 +0000
Message-ID: <DB9PR04MB830072374355D76C78257531E55C2@DB9PR04MB8300.eurprd04.prod.outlook.com>
References: <20261210122942.1609436-46-prashant.gupta_3@nxp.com>
 <20261217114740.1022268-1-maxime@leroys.fr>
In-Reply-To: <20261217114740.1022268-1-maxime@leroys.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-18T10:34:24.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: DB9PR04MB8300:EE_|PAWPR04MB9988:EE_
x-ms-publictraffictype: Email
client-request-id: 7abe78bb-dff8-40dd-9e41-c307fed3f2f4
request-id: 66408ee6-e585-4212-a284-08df5cf2820c
x-ms-office365-filtering-correlation-id: 66408ee6-e585-4212-a284-08df5cf2820c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|19092799006|366016|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|38070700021|261022075727099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: RiWcdE81D5ZivNEPvShanLpbgeBFA6oLSAp7OP/tsvDMNYJGYrcHwhfpLn8gWRFYeLKZIhjziKRy3iTjXfSU+nJ0Q47rQIGgFNRipG8pRLj73wmMphchLeLjMkhGNjgCeiaw503KPL0M2me7YJpFVvlONeC6vx1bwmgwXBer++O01sNUmUs6cUCFYjgRUVhoNM/fttXrIR33SrKej0kxuoh7MYeBiFtUL9OOBhdutPrTBBTjk5B0SaEPbaJu+ip0XRbZsg00nq3T7VhNkqKL1eEzXwsoee7WBkxzI/RmMlxNYZg8smVwtmSdM0e8DecwZ0ZDU32VrU7s1mSTRO01BZ8xp47rQOw0NaA1ILmOIbWMMlga5Y9MtUqDpD2YPobxAO9pNv8/eK2yPt8ajy1a98CFYdg1ZKciBvUoZoRcLV1ChrtZ81YRuRpySSCaMKvDdL/vc6tjmA9btL2whGVUoVSb+2LrKItGUGLHhw1Q9dz70pjg9JUgMTOjJQuiTfplys9tKfF9tkc/jTQTVR8dBBLwdw26vHqGlzM6m1sLSGCRlaBgJ/i+iH8dHrNtKRtv4IJe4nDu/CYaNPOPDSxyogumCWljwvL31z3a63dDMJtnF8nTRBuIph2eVYv67T4FTgJ7MRGTZ72YSduQkbnIUxtSBvyrgimdq2uD5DagCKwAONyLv7yL/7V9Dap9+6PgoUzsG4Nn8HB9EwXnWtvsfppanpybgf+Ioq79Qut/8X8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(19092799006)(366016)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(38070700021)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OEdpWHhhYzZ1anlSS3l5RkdsVVA0djJRMjhPZXduQTgzcGtNVEllZHFYQU9R?=
 =?utf-8?B?NjZDOTNBUnFOUWNPVUlvMUwxTVVibFlMcVlIeDRjZUFVTUE1R2c4YnFxTkVt?=
 =?utf-8?B?QXRDeEt6QThzbHdrQURBS05JZExLaloyckxCRzJ1NEUxQ2hWT25rK1hSbmc4?=
 =?utf-8?B?V003Rmwzdnc0SlNtL0M4djZ3ZlRoNTZxUHBCUWdpR3FrbDA5L0RXMnRWRWRu?=
 =?utf-8?B?NWQ3UUlRaVlEVm4yNTBhVWdIQ0hmTnNXOVZmbmExS0lXR29kSlcxWWFNSVVn?=
 =?utf-8?B?V2JzM1dnZzJJWmlOT3d4cUprYWZ3cGVuN1dvR084SEFpclhPZTN3UDBhdXU2?=
 =?utf-8?B?emxVNkc1WVJKOWlDazI1NnNtMlA4M0pGbmRJSzUwaWIrTHZjZFhlZTQrQXlC?=
 =?utf-8?B?Yk1LWU1RRHY2OGMxTm8wVDgvTWVhUytxd0JXa2MrT3g1d1BvVkkxUkR6QkFs?=
 =?utf-8?B?aXRNTlBiLzRpMkhrTmV4cnZPejJ5S1V1c3FjQ0tEUVJ2SU0rTHl3Yitmb1ht?=
 =?utf-8?B?am5GODRUSVVhVXk5K1ZCcnBmUjBIZ3FqVUlxWDYyMjBaR21sMG01V1dCSUJX?=
 =?utf-8?B?MElDWFpmMTAwck16dEZWTzJDMWNsMW1GK0NYRGpEN2dNUytHWXFrT2xjOW96?=
 =?utf-8?B?V1R0VGNzZHJOaE1ZMUVnMER6ZUJTT3d2MU1EaWF0dEVxZVEwODBsYlJEWW8x?=
 =?utf-8?B?Wm9JVEloTVJLM243V3p6ZXVVaERpclRUN2kyak42djdJS3RJVnFBM0JJRk1X?=
 =?utf-8?B?R0R0VzB1R2hmYm1DckdMWm40ZlFaaGFBMUJoY1ZnRTJGcnAzZG4zZFMzUFgw?=
 =?utf-8?B?bmFsTk5iU3pzd05mYWtiWjk3M0pYNWppdCt4RThKSUJXOGVaRzVibEFYTmZN?=
 =?utf-8?B?SDF6QUJBU1MxdkpaY3dnR3ZFb3IvZXdZVkw2cWx1Z0U3bSsrN3ZOUkhGcnZa?=
 =?utf-8?B?NjdUL0VScnBqczJvYktKNGtCQjFtdUJJY1c0OTROc3NsL01lNzJYR1h1cDhi?=
 =?utf-8?B?S1puU1Y5NjE4YSsyZ0Y5VHplSWV4NmlWeXNYQ01lOVdnMnNOcWJnV3dpV21G?=
 =?utf-8?B?eFB1OGJZK0lqU2Q1dVd4RktOVVNqNUVvK3lBZjFlRGNpYUVLRnpvYTZiTzlp?=
 =?utf-8?B?NjJxQXVEeXhKNlFvV0VGb0hob1FpbHh0YWQzdDZUYk92eG5IM29EVWJpcjA2?=
 =?utf-8?B?aU5HZXVvTlYxWElZQjdwUUlxMkY4RjhOcWxiRDhwOWRXTWhTemx4YVdBeVZQ?=
 =?utf-8?B?bzZzLzNyWk44dU52L1pxQklXVTRFNCsvaDg5cTR0WHM3Yzh6MHBmRktSU3NT?=
 =?utf-8?B?QllMbGlSR2dpU2J4bVJJL1dhWWpJcmxKR05odEk3YWZQVG1YY0twWlo3S3dC?=
 =?utf-8?B?RE9vRXpsUFFVMEZrVEpTT2VtQnM3c1MzUnVGOWFvS3FZQ1QrWk1teFZCZ2JI?=
 =?utf-8?B?c0hKYStDNTBUOWRQdUpoU0UxZjVPLzkyRkF6QTVyeTU5L2NwR09GL0ovdzU4?=
 =?utf-8?B?aUN6VEFCRkxTWmxIOWNvbWtiYVdoNkoyRkNNeUxxYWNidEg0WUNkRTVFTWFJ?=
 =?utf-8?B?bnR4WkxpR1g1S21kK0srZ1VWbG1NVG9odWgrdWVGRlYxSktmUENHNDVMQkVH?=
 =?utf-8?B?TkwweWtzUkpJU2I0TWVINWFwLytQMGF4VGFjekpJb1Y5dVF6RHFNdkc1Szdk?=
 =?utf-8?B?d0xvMGNmZnBlY0JBNnk4QnJGOTdrL2NlanRSYVFSRTZJUUNSWFFoRDZwZTFj?=
 =?utf-8?B?MTI0Mk9FdXloUXBQUFlGWmJvOFVkaFEwMHhFUUJjWVdYeUFJN0E1Vk0vKzBw?=
 =?utf-8?B?YjVpOU9LSjRNQit3cDAyaFo0Q2lVUUQrbzQ4c1BnL0luV21VZmkxZkNESGdm?=
 =?utf-8?B?RjBuRHpwR3dsRmFWWWFNMUtjWTJqZm1sQlR2RVkxVjBDMHcwNjhSQlRVTzhZ?=
 =?utf-8?B?Y3FkcmxFdjRaYnltK05pUDk0MllVUTlJdUtJOUtpMHhaYmcxRlRsdktVOCtB?=
 =?utf-8?B?a1VHRVhBN095VVJGWFpKTTJKRktpZHA2QTVBY2RXeU40VHN3eVd1YUVheW1W?=
 =?utf-8?B?OWp5TkNHcVVNZkhON01Yd29CN2RHaWxyeVFySG5YZ2g3RkZCcEsveWRlQ25w?=
 =?utf-8?B?Y2x6c1FUZFViK0dBSUJmVWpaZktIME80eDRQWC8zbm9BTDBUU0s3ZXNQYkVB?=
 =?utf-8?B?V21Qbkh5QUlEQkVYU1UzYVIrUmxHVkVvd1E3azFWS3o0T25EOU9SRjZkQkFX?=
 =?utf-8?B?OHJxVlJZekVIK25vSVluSStVL092RlE3SW8xK05ZNm9STEVIQXBhNWRGR0JC?=
 =?utf-8?B?SlU1alhGcTQzOFlwRzVhMERsM21rRXRDak5jemJENklmSWJIYnVLZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8300.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66408ee6-e585-4212-a284-08df5cf2820c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 10:34:34.3323 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F/WNl6rfpMuREM1zMEgiBtXGZlNDB9PzZ7cNVpcwWNpdZBpMYSEx8SwLmIaxfGg66aW2SIMwgGLNkBbJEVZanf8WUc33IcCx0SCEA9C1Iuw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9988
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

VGhhbmtzLCBNYXhpbWUuIEFncmVlZCB0aGF0IHF1ZXVlIGlzb2xhdGlvbiBzaG91bGQgYmUgdGhl
IGRlZmF1bHQuDQpXZSdsbCB1c2UgYSBkZWRpY2F0ZWQgY29uZ2VzdGlvbiBncm91cCBwZXIgUngg
cXVldWUgd2hlbiBlbm91Z2ggQ0dJRHMgYXJlIGF2YWlsYWJsZS4NCg0KV2UnZCBhbHNvIGxpa2Ug
dG8ga2VlcCBhbiBleHBsaWNpdCBwZXItVEMgbW9kZSBmb3IgZGVwbG95bWVudHMgd2hlcmUgdGhl
IGJhY2tsb2cgbGltaXQgYXBwbGllcyB0byB0aGUgdHJhZmZpYyBjbGFzcyBhcyBhIHdob2xlLCBy
YXRoZXIgdGhhbiB0byBpbmRpdmlkdWFsIHF1ZXVlcy4gVGhpcyBsZXRzIGEgYnVzeSBxdWV1ZSB1
c2UgY2FwYWNpdHkgbGVmdCBpZGxlIGJ5IGl0cyBwZWVycyB3aGlsZSBzdGlsbCBlbmZvcmNpbmcg
YSBzaW5nbGUgbGltaXQgb24gdGhlIFRDJ3MgdG90YWwgYmFja2xvZy4NCg0KVGhlIHRyYWRlLW9m
ZiBpcyB0aGF0IG9uZSBxdWV1ZSBjYW4gZXhoYXVzdCB0aGF0IGJ1ZGdldCBhbmQgY2F1c2UgZHJv
cHMgb24gaXRzIHBlZXJzLiBUaGF0J3Mgd2h5IHBlci1UQyBzaGFyaW5nIHNob3VsZCBiZSBvcHQt
aW4sIG5vdCBhbiBhdXRvbWF0aWMgZmFsbGJhY2sgd2hlbiBDR0lEcyBydW4gb3V0Lg0KDQoNCk5Y
UCBDb25maWRlbnRpYWwNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBNYXhpbWUg
TGVyb3kgPG1heGltZS5sZXJveXNAZ21haWwuY29tPiBPbiBCZWhhbGYgT2YgTWF4aW1lIExlcm95
DQpTZW50OiAxNyBEZWNlbWJlciAyMDI2IDE3OjE4DQpUbzogUHJhc2hhbnQgR3VwdGEgPHByYXNo
YW50Lmd1cHRhXzNAbnhwLmNvbT47IEp1biBZYW5nIDxqdW4ueWFuZ0BueHAuY29tPg0KQ2M6IGRl
dkBkcGRrLm9yZzsgSGVtYW50IEFncmF3YWwgPGhlbWFudC5hZ3Jhd2FsQG54cC5jb20+OyBTYWNo
aW4gU2F4ZW5hIChPU1MpIDxzYWNoaW4uc2F4ZW5hQG9zcy5ueHAuY29tPjsgU3RlcGhlbiBIZW1t
aW5nZXIgPHN0ZXBoZW5AbmV0d29ya3BsdW1iZXIub3JnPg0KU3ViamVjdDogW0VYVF0gUmU6IFtQ
QVRDSCA0NS82MF0gbmV0L2RwYWEyOiBzaGFyZSBSeCBjb25nZXN0aW9uIGdyb3VwcyBwZXIgdHJh
ZmZpYyBjbGFzcw0KDQpDYXV0aW9uOiBUaGlzIGlzIGFuIGV4dGVybmFsIGVtYWlsLiBQbGVhc2Ug
dGFrZSBjYXJlIHdoZW4gY2xpY2tpbmcgbGlua3Mgb3Igb3BlbmluZyBhdHRhY2htZW50cy4gV2hl
biBpbiBkb3VidCwgcmVwb3J0IHRoZSBtZXNzYWdlIHVzaW5nIHRoZSAnUmVwb3J0IHRoaXMgZW1h
aWwnIGJ1dHRvbg0KDQoNCk9uIFRodSwgMTAgRGVjIDIwMjYsIFByYXNoYW50IEd1cHRhIHdyb3Rl
Og0KPiAtLS0gYS9kcml2ZXJzL25ldC9kcGFhMi9kcGFhMl9ldGhkZXYuYw0KPiArKysgYi9kcml2
ZXJzL25ldC9kcGFhMi9kcGFhMl9ldGhkZXYuYw0KPiAtICAgICBpZiAoY2ZnLmNnaWQgPT0gRFBB
QTJfSU5WQUxJRF9DR0lEKSB7DQo+IC0gICAgICAgICAgICAgLyogY2hlY2sgaWYgYSBwcml2YXRl
IGNnciBhdmFpbGFibGUuICovDQo+IC0gICAgICAgICAgICAgZm9yIChpID0gMDsgaSA8IHByaXYt
Pm1heF9jZ3M7IGkrKykgew0KPiAtICAgICAgICAgICAgICAgICAgICAgaWYgKCFwcml2LT5jZ2lk
X2luX3VzZVtpXSkgew0KPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjZmcuY2dpZCA9
IGk7DQo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJyZWFrOw0KPiAtICAgICAgICAg
ICAgICAgICAgICAgfQ0KPiAtICAgICAgICAgICAgIH0NCj4gKyAgICAgaWYgKGRwYWEyX3EtPnRj
X2luZGV4IDwgcHJpdi0+bWF4X2NncyAmJiBkcGFhMl9xLT50Y19pbmRleCA8IE1BWF9UQ1MpIHsN
Cj4gKyAgICAgICAgICAgICBjZmcuY2dpZCA9IGRwYWEyX3EtPnRjX2luZGV4Ow0KDQpFYWNoIHF1
ZXVlIGhhZCBpdHMgb3duIGNvbmdlc3Rpb24gZ3JvdXAgd2l0aCBhIHRocmVzaG9sZCBvZiBuYl9y
eF9kZXNjIGZyYW1lcy4gTm93IGFsbCB0aGUgcXVldWVzIG9mIGEgVEMgc2hhcmUgb25lIGdyb3Vw
IGFuZCBvbmUgdGhyZXNob2xkLCB0aGUgc3VtIG9mIG5iX3J4X2Rlc2MuDQoNClRoaXMgcmVtb3Zl
cyB0aGUgaXNvbGF0aW9uIGJldHdlZW4gcXVldWVzLiBXaXRoIDEyIFJ4IHF1ZXVlcyBvZiA1MTIg
ZGVzY3JpcHRvcnMsIG9uZSBvdmVybG9hZGVkIHF1ZXVlIGNhbiBob2xkIHRoZSA2MTQ0IGZyYW1l
cyBhbG9uZS4gVGhlIGhhcmR3YXJlIHRoZW4gZHJvcHMgdGhlIGZyYW1lcyBmb3IgdGhlIDExIG90
aGVyIHF1ZXVlcyB0b28sIGV2ZW4gd2hlbiB0aGV5IGFyZSBlbXB0eS4gRm9yIGEgcm91dGVyLCBh
IGhlYXZ5IGZsb3cgb24gb25lIGNvcmUgY2FuIG1ha2UgdXMgbG9zZSBCR1Agb3IgQVJQIHJlY2Vp
dmVkIG9uIGFub3RoZXIgb25lLg0KDQpUaGUgY29tbWl0IGxvZyBkb2VzIG5vdCBzYXkgd2hhdCBw
cm9ibGVtIHRoaXMgc29sdmVzLiBQbGVhc2Uga2VlcCBvbmUgZ3JvdXAgcGVyIHF1ZXVlIHdoZW4g
dGhlIERQTkkgaGFzIGVub3VnaCBvZiB0aGVtIChvdXJzIGhhdmUgbnVtX2NncyA9IDI0IGZvciAx
MiBxdWV1ZXMpLCBhbmQgc2hhcmUgYSBncm91cCBvbmx5IHdoZW4gaXQgaGFzIG5vdC4NCg0KTWF4
aW1lIExlcm95DQo=
