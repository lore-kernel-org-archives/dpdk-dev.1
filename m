Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD003606A339
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 09:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zt4/lNA9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EA34A402B8;
	Tue,  1 Dec 2026 10:26:27 +0100 (CET)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012020.outbound.protection.outlook.com [52.101.53.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 9F73840289;
 Tue,  1 Dec 2026 10:26:26 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wjJaUDcuAtc120hG9ToY/05nXYvLcs9gFJZPU0NGRGVSgicFEQ/1GPadACYrCOJhUYAAEIy5s+ucPxVr2AM15P2hO+3srwtOyEPodENFEcZHOA7M/nRNG5agBhdo2NMLFcswgFqO/+66/mKd0t82NY4xlgXzCZsFztLoWLGfu5xQK35cOYrzH+zONCa7ZFYA/MIBFMtb9nfOohZ32Hs6/7Emmbu9bo4B4kpV9/XNla6Pl2UaQxiTHBjq0zDsl0LBGng5saOGNOo1z01kiUuGjfpXvmykiaAwXeeg54aSIVUepUMnNY+qkpyhIksqyR4u+vnuYSlfCUd3nVs/uy8H4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g/L/uG3ynf3xTvEx8liHFqjmwPboR99TxTmCPTjLds0=;
 b=NduEjgtJ38FIXw9694RXxn1K6CaO/vLm9FxVY0LIdFjGJZ7LjCd321MSrjE8VbR9MK0UoxzMP7ioX0cCV4ChETxlNTlJMcnxVfY9Hk4D39UAh0pNEVaaUgAdn9HrhfI+6Zh/OKpLJvI7OALKTlhVE9MkET5jm+8YCyeJ27wsqha7OI5MKVZuzyNiiyO33TQakbJTJzO+bAsfFaPSjdeAJvRr7sUIBZRdc3WxSrbUg+w4lVhDbacichTK2pyHjywVklbIX98FlV1jMzvtt8Ix/1xImLBnHZhFlcCQL0vxPCLVf5pY9TQh0qPRsEhGybvnmrc7tM/sgCVPoymeNZgInw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g/L/uG3ynf3xTvEx8liHFqjmwPboR99TxTmCPTjLds0=;
 b=Zt4/lNA9JEvUKblrK80qtU97zMeI1dEkKfFb0sgw1SyoVzq6Tt/+gVj7Ec6Otqy1NO9U21i0AMdgwqVA6dCoHcU4vNTjl98uAEYDo0NsV+GIW3ttlGqdmdNwGc/4PpC4PKxhn2yO8MJ6ZI0I6Cv8G2ide+RfSwjsErMepgv1iLbep8AGSjunoj3bxYfHIIrHDCOSjBBgTSN2AoZ96Xfqvi+EGrghLwfg6hynvM0GNJLL9+UXCG+2/QIz9LWqa/BzrgiFI+jwiExnY8oBoOPgBHT9Yh+i2B+2dRd8C8j05k3KDMZUcm4RRGjnM4G4h2+eh7oFTJLtiwDeWSEaNxqoOg==
Received: from MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7)
 by PH7PR12MB6659.namprd12.prod.outlook.com (2603:10b6:510:210::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 09:26:21 +0000
Received: from MW6PR12MB7070.namprd12.prod.outlook.com
 ([fe80::4fc6:295e:d915:3efc]) by MW6PR12MB7070.namprd12.prod.outlook.com
 ([fe80::4fc6:295e:d915:3efc%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:26:21 +0000
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: "Daniil Bobryshev (daniil@peresvet.it)" <daniil@peresvet.it>,
 "dev@dpdk.org" <dev@dpdk.org>
CC: "stable@dpdk.org" <stable@dpdk.org>, Slava Ovsiienko
 <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>, Ori Kam
 <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>
Subject: RE: [PATCH] net/mlx5: fix MPRQ title packet flags in vector Rx
Thread-Topic: [PATCH] net/mlx5: fix MPRQ title packet flags in vector Rx
Thread-Index: AQHdeOAze82b7gDfMkKewyPjVzcAkbdH+itA
Date: Tue, 1 Dec 2026 09:26:21 +0000
Message-ID: <MW6PR12MB7070F9F37D0B321FEA721AEFA44D2@MW6PR12MB7070.namprd12.prod.outlook.com>
References: <179517316488.3655.8104203747001839155@peresvet.it>
In-Reply-To: <179517316488.3655.8104203747001839155@peresvet.it>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW6PR12MB7070:EE_|PH7PR12MB6659:EE_
x-ms-office365-filtering-correlation-id: 37163069-fd7f-4f8e-be42-08df4f8d298f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|56012099006|10067099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261026130827099003|261021135927099003|261102123227099003|261021133027099003|261022115727099003|261022105027099003|261022075727099003|261021123027099003|261021130227099003|261022113327099003|261026135527099003|261009223027099003|22082099003|18002099003|11063799006;
x-microsoft-antispam-message-info: sAFSWdpMRPBapcwDmZX9wW1lJHpZBF7xiwDPtcioqWwKyDnL3hZDEK/ZQw9aVEC6Xs4KzPJgpYMLDXeYcpubIHmZX6NzzeeK1hnGQhR3DunkvMnFyfukNST7W8T7TBZiYLYh3Uhf6Bs15Tweyrf8ZbyNuJAh8Ev04DulG2kQv5/gPij5BZbfXKzNiO62kmFlt0n81HpuaM2GCy04huPU8CfpJdXR7Exuyb4N2bBDxT6nNYab7RE3tdte/33dTRxLxLcuzy/1n0f/1+ok9gh5mYHt43T8J24twygjFFqNNOMfsvEt0gWRZo2cvylOq9931MS9eBXymchA1g+B+w/KliRmFGKR/SC5N00ha0Wt8mxh6YbCM0VPb1Bf4oVdx4J+2bWFNkphb+3lCss6u2ZAelQtjsUFewuWjj7e/zBu7u3tO7YuRdgp+jP1I0JOkV3WD3Gfwm40KYjx8lGeCnHT14TCyx6qT9JbrmTfM8DrNyxod4u5HRjH7R2cFnWnPx34Kjmb40DJFF0znCMscxuf0xvzQ/boALGTzhva4Gg6Jmn1a8IXBzt49CAOifh8SflOXT6sQaCV7hZDYuTOxjs9MJntqsMHuFGcZRO1NVbHXB8D2p6S74qznP03Gp4xXS802KR2mRTBVkqPbBIGjMFXlSDH2HHpzzAibhi+RqiLXBVDpmy61LOvgiD4oh1flKJrbwFxfxKC9GB8QRFCDRz9AvK/Dn3iCuQI0fOKGWuIg8M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW6PR12MB7070.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(56012099006)(10067099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026130827099003)(261021135927099003)(261102123227099003)(261021133027099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021130227099003)(261022113327099003)(261026135527099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WmFCSWFkVzBuOVFqQnlYU2J2SVRIVEdRZkVjUlFQSHptcjcwYjZWYURpdmI1?=
 =?utf-8?B?UTB1T2pFMGxEclY1RmRsNG8ycFltZWwzSkNxblR1N2IvSTl0K3VMMlgreVFo?=
 =?utf-8?B?Rzl0VWdWd1NGeE1pMEh1RTQ3NlJCbzNMUTVObGZoN2pSOXZSNnN3WTVVSGV3?=
 =?utf-8?B?NnJTVnJ6Z0txb293aGtWNmFtR3ptcldYWHdORXZlcUhOODFXVkFVOUhHdWlu?=
 =?utf-8?B?b0JxUEVFdzc1MDMvNFJCVU56Q1lJUXhHVTZyNlFldGpXMThYMG9VY1NnOXpz?=
 =?utf-8?B?VisyN1JITitjRTdpQmNCMFJBYkg5QTF4QzNGNU9OazZkWDFFZnFRVytNanRU?=
 =?utf-8?B?MjNaWnFEanhiMXA3N1Nra28vbG1IbmdSOGQwMkRhdnQxNFpSNkhzUEUrQ0Nh?=
 =?utf-8?B?cHZ5clBLQ2xoaUR3ZDVVVUJsUTFKS1V2azZRWVA4VzFRbFIyWTFDYnJIeWcz?=
 =?utf-8?B?YnJZVTVxRmlXcVFSOFFpTU5IWWxwTU1CSmJpbkxyZjIweXd5Q1dpV0d6cjBl?=
 =?utf-8?B?U2VkdGJ2YTNjWC90VnJnb3BNOUNWOWs3Sk1RYzlPM1JIUXRhWTl2VmpJZ2FJ?=
 =?utf-8?B?dnlGVERNSEN2cXB1T0luNXlIUlpUam9iaEFvUGthYndKdzdNYTF4TnNqaTNh?=
 =?utf-8?B?eVNYbHpmcXVKMWJUVk9IK1VIT05YNElpalBXakZMVWRjM0krMGRYTnhZT001?=
 =?utf-8?B?Zkc1Mm41dDY0eDEvWUR6RlE1SUxwTG5qYlBjZUZLZkRvd1BiQ29FdmU2NzFR?=
 =?utf-8?B?UWV6ZVlBMERmT1RhaGZTSURaVmQyZ2hrbHJmN05VMDgwcXJSUk0rNFA2dDFF?=
 =?utf-8?B?SGZOR2hhV1BaSURqMkRmYS9iT0JCblpWRmdXdkxXUzZDNTNWckx4aHdRYmdK?=
 =?utf-8?B?ZFZCK3M3ai9LSzlkL2k2YktyekFMalpuOHJlRTdHZEhqNUwxaXltSzkyVXZ3?=
 =?utf-8?B?MHAzbmsrNGtrbE1HMTNXandNV2luL1ZncEdBMlYzalhYbTF0ZmkrU2hCQndu?=
 =?utf-8?B?Y3BJaHdZbTgreDJrQ0lTcGlyK3F0L1oyU2sza3JpaWp5YVpsR2R1aDViWHBW?=
 =?utf-8?B?UStYaUJReDVJMVNBQ1Q4Vnp5NE1FWm0xVWhZM1Z6VXNVaTdXZHp6dUNzUDVV?=
 =?utf-8?B?Smh6NEpKUFZsQVpsN3Zlc1lDdGVWOWJVM2ptd1hGemRwT2ROem1Zb3ZaVVpt?=
 =?utf-8?B?VWh6QWhPS0Z5Qk43Y251bHcwVlJjaW1ZNlI1bG1ldVhiQ3lZVUJ1UVF0TG1i?=
 =?utf-8?B?TTVMS1loRGlHaStqWmhjWXNBVzJxaEQyNHVlM3czazZ5VnROUytESEV0QUxJ?=
 =?utf-8?B?VTg2b0tLVm5OQXJoZkc0MFREUkZ1NytEWUtZcEVkUkFBakFjUGdPTDIzdzRi?=
 =?utf-8?B?dWl6dGdkZUxlVzg3YkJhNjREbHNFcnAwWm5jMHV2NEV5YnZWbVlQTUxrK21O?=
 =?utf-8?B?bVBOblVwMkcrbU9uL09rVXlpbkY3cTBzSFZMNEdPcSsrTVhld3BnczlRSUFr?=
 =?utf-8?B?SnhEamdGVldzSjNic2lKMjVYUWZqZVhyTzhKdGdQbWZTNGpoM254TTU0b0h5?=
 =?utf-8?B?L1AycUtxa2JkQXdPY3hubWZYWkYxM2Vpa3BpSjBBeWw1THo4TStYajI3ZTVS?=
 =?utf-8?B?N1VKVC93THJ0ajNsTVg1TTlYb1hUczZlaDhaR3RZcVVFMDV1TSt2STA5WFBk?=
 =?utf-8?B?bnEycFFMZ3c3VUhQSWh3bmYzUU5tQ0M0UXNNRjhwemRyYU9QOWJ2b2ZuUXRF?=
 =?utf-8?B?TzFEcXNoN1cwSGJrOWZFbTRaQVBTVXVBOXMwbzNzdFA3OXZweGNsMWs2ek1s?=
 =?utf-8?B?cVBpaksydlNaTDZ0MTdjMDE0bzROMitOUHVjRSsyTzhJYTF0Q1B0cTNDUUhF?=
 =?utf-8?B?a0RhNGU5bnZlMlJ2ZWw0QWtnSUNJNUNQTHNQaFJFUlBCWGpSRW1rOW8ramI3?=
 =?utf-8?B?UE9SWHBhQjRiWGVabkoyYUNwQ1M2SzJDT0kySm5VR0R2VHMxRVdFZHVyeUdi?=
 =?utf-8?B?bjVYaU9RYjRiUXlyVmR4cG5xS0Y0emNuZC9ydmpnN0NlbDZyMmlPQ2wzQ1hC?=
 =?utf-8?B?OGhXUDlmcHA5c2t3Z0sxSmt6aldleDF3T2RCaUdnbHc5QVBzRUFrQk5DdWZR?=
 =?utf-8?B?ZExwVXdvc1dEVjRuRTlrRlJjcVJLU3ZLdFFVOVQvSHZIbmovODk5U1B2T25F?=
 =?utf-8?B?ZHdxTnlKaEdUWW1WelBEZ3ZiMEltMklBdS9ISnlvTlRwZDQwdXJNaWw5cGV0?=
 =?utf-8?B?WE5RMExjMGQvUHJwUFhMWjFDbXB3MEgyTmJjVk9sc2MzcXc5RkNuSXJ4S3Yz?=
 =?utf-8?B?U3ZDNmRXa0NEcVNvNTBoRjlIa1pBQnhDRitXSWY4TkVVeXFPbENIZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW6PR12MB7070.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37163069-fd7f-4f8e-be42-08df4f8d298f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 09:26:21.5870 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oXR9ott+eQLlkawBm7oFGy975X4Of9VPp/Hww2iOw7SX9WFLeWW8j4b0poKOvWDDL9WeRfCwksnSTOoN1ZhbZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6659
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

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBEYW5paWwgQm9icnlzaGV2IChk
YW5paWxAcGVyZXN2ZXQuaXQpIDxkYW5paWxAcGVyZXN2ZXQuaXQ+DQo+IFNlbnQ6IEZyaWRheSwg
Tm92ZW1iZXIgMjAsIDIwMjYgMTI6MTMgUE0NCj4gVG86IGRldkBkcGRrLm9yZw0KPiBDYzogc3Rh
YmxlQGRwZGsub3JnOyBEYXJpdXN6IFNvc25vd3NraSA8ZHNvc25vd3NraUBudmlkaWEuY29tPjsg
U2xhdmENCj4gT3ZzaWllbmtvIDx2aWFjaGVzbGF2b0BudmlkaWEuY29tPjsgQmluZyBaaGFvIDxi
aW5nekBudmlkaWEuY29tPjsgT3JpDQo+IEthbSA8b3Jpa2FAbnZpZGlhLmNvbT47IFN1YW5taW5n
IE1vdSA8c3Vhbm1pbmdtQG52aWRpYS5jb20+OyBNYXRhbg0KPiBBenJhZCA8bWF0YW5AbnZpZGlh
LmNvbT4NCj4gU3ViamVjdDogW1BBVENIXSBuZXQvbWx4NTogZml4IE1QUlEgdGl0bGUgcGFja2V0
IGZsYWdzIGluIHZlY3RvciBSeA0KPiANCj4gRnJvbTogRGFuaWlsIEJvYnJ5c2hldiA8ZGFuaWls
QHBlcmVzdmV0Lml0Pg0KPiANCj4gV2l0aCB0aGUgZW5oYW5jZWQgQ1FFIGNvbXByZXNzaW9uIGxh
eW91dCB0aGUgdmVjdG9yaXplZCBNdWx0aS1QYWNrZXQgUlENCj4gYnVyc3Qga2VlcHMgYSBjb3B5
IG9mIHRoZSB0aXRsZSBwYWNrZXQgaW4gcnhxLT50aXRsZV9wa3QsIGFuZA0KPiByeHFfY3FfZGVj
b21wcmVzc192KCkgc3RvcmVzIGl0cyByZWFybSBkYXRhIGFuZCBvZmZsb2FkIGZsYWdzIChvbmUg
MTYtYnl0ZQ0KPiBzdG9yZSkgaW50byBldmVyeSBwYWNrZXQgb2YgdGhlIGNvbXByZXNzZWQgc2Vz
c2lvbi4NCj4gDQo+IHJ4cV9idXJzdF9tcHJxX3YoKSB0YWtlcyB0aGF0IGNvcHkgYWZ0ZXIgcnhx
X2NvcHlfbXBycV9tYnVmX3YoKS4gQnkgdGhlbg0KPiBtcHJxX2J1Zl90b19wa3QoKSBoYXMgYXR0
YWNoZWQgYSB0aXRsZSBwYWNrZXQgbG9uZ2VyIHRoYW4NCj4gbXBycV9tYXhfbWVtY3B5X2xlbiB0
byBpdHMgc3RyaWRlLCBzbyB0aGUgY29weSBjYXJyaWVzDQo+IFJURV9NQlVGX0ZfRVhURVJOQUwg
KGFuZCBuYl9zZWdzIDIgaWYgYSBoZWFkcm9vbSBvdmVybGFwIHdhcyBjaGFpbmVkKS4NCj4gRXZl
cnkgcGFja2V0IG9mIHRoZSBzZXNzaW9uIGluaGVyaXRzIHRoZSBmbGFnLiBBIHBhY2tldCB0aGF0
IGlzIHRoZW4gYXR0YWNoZWQNCj4gZ2V0cyBhIHZhbGlkIHNoaW5mbywgYnV0IGEgcGFja2V0IHRo
YXQgaXMgY29waWVkIGludG8gaXRzIG93biBidWZmZXIgKHNob3J0DQo+IGZyYW1lcywgb3V0IG9m
IE1QUlEgYnVmZmVycywgZmlsbGVyIENRRXMpIGtlZXBzIFJURV9NQlVGX0ZfRVhURVJOQUwgd2l0
aA0KPiB0aGUgc2hpbmZvIG9mIGEgZnJlc2ggbWJ1ZiAoTlVMTCkgb3IgYSBzdGFsZSBvbmUuIEZy
ZWVpbmcgaXQgY3Jhc2hlcyBpbg0KPiBydGVfbWJ1Zl9leHRfcmVmY250X3VwZGF0ZSgpLCBvciBk
ZWNyZW1lbnRzIHRoZSByZWZlcmVuY2UgY291bnQgb2YgYSBzdHJpZGUNCj4gdGhhdCBpcyBzdGls
bCBpbiB1c2UuDQo+IA0KPiBTZWVuIG9uIENvbm5lY3RYLTYgRHggd2l0aCByeHFfY3FlX2NvbXBf
ZW49MTI5IGFuZCBtcHJxX2VuPTE6IDE1MTQtDQo+IGJ5dGUgdHJhZmZpYyB3aXRoIG9jY2FzaW9u
YWwgNjAtYnl0ZSBBUlAgZnJhbWVzIGJldHdlZW4gdGhlIGxvbmcgb25lcw0KPiBzZWdmYXVsdHMg
d2l0aGluIGEgc2Vjb25kIGluIHJ0ZV9wa3RtYnVmX2ZyZWUoKSBvZiBhIDYwLWJ5dGUgbWJ1ZiB3
aG9zZQ0KPiBidWZfYWRkciBpcyBpdHMgb3duIGRhdGEgcm9vbSBhbmQgd2hvc2Ugb2xfZmxhZ3Mg
YXJlDQo+IDB4MjAwMDAwMDAwMDAwMDE4MiB3aXRoIHNoaW5mbyBOVUxMLiA2NC1ieXRlIHRyYWZm
aWMsIHdoaWNoIGlzIGFsd2F5cw0KPiBjb3BpZWQsIGFuZCB0aGUgYmFzaWMgbGF5b3V0LCB3aGVy
ZSB0aGUgdGl0bGUgaXMgdGFrZW4gYmVmb3JlIHRoZSBzdHJpZGUgYXR0YWNoLA0KPiBkbyBub3Qg
aGl0IGl0Lg0KPiANCj4gTVBSUSBpcyBuZXZlciBlbmFibGVkIGZvciBwb29scyB3aXRoIHBpbm5l
ZCBleHRlcm5hbCBidWZmZXJzLCBzbyBpbiB0aGlzIGJ1cnN0DQo+IFJURV9NQlVGX0ZfRVhURVJO
QUwgY2FuIG9ubHkgY29tZSBmcm9tIHRoZSBzdHJpZGUgYXR0YWNoLg0KPiBDbGVhciBpdCBhbmQg
cmVzZXQgbmJfc2VncyBpbiB0aGUgdGl0bGUgY29weS4gTW92aW5nIHRoZSBjb3B5IGJlZm9yZQ0K
PiByeHFfY29weV9tcHJxX21idWZfdigpIGlzIG5vdCBzaW1wbGVyOiB0aGUgY2hlY2sgdGhhdCBk
ZWNpZGVzIHdoZXRoZXIgdG8NCj4gdGFrZSBpdCByZWFkcyByeHEtPmNxX2NpLCB3aGljaCByeHFf
Y29weV9tcHJxX21idWZfdigpIGFkdmFuY2VzLg0KPiANCj4gRml4ZXM6IGZjM2UxNzk4ZWJhMiAo
Im5ldC9tbHg1OiBzdXBwb3J0IGVuaGFuY2VkIENRRSB6aXBwaW5nIGluIHZlY3RvciBSeA0KPiBi
dXJzdCIpDQo+IENjOiBzdGFibGVAZHBkay5vcmcNCj4gDQo+IFNpZ25lZC1vZmYtYnk6IERhbmlp
bCBCb2JyeXNoZXYgPGRhbmlpbEBwZXJlc3ZldC5pdD4NCg0KQWNrZWQtYnk6IERhcml1c3ogU29z
bm93c2tpIDxkc29zbm93c2tpQG52aWRpYS5jb20+DQo=
