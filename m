Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D278E606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 15:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IydnNHVB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 517CB4064A;
	Tue,  8 Dec 2026 16:30:30 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011017.outbound.protection.outlook.com [52.101.52.17])
 by mails.dpdk.org (Postfix) with ESMTPS id 145D44028B;
 Tue,  8 Dec 2026 16:30:28 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iKBoup4erte86yrqMZ7R92krhwsXvEjD+7zuRviHKvQTDrtvGMFaFUeOJRKBfLg5jrWh+wktjlZPyKlRLnNzQpJseftjrP9gKWDezcA3Sfsewpu6PrGScS2Au61aM6nwiC8PKMl19gdENGpAeXJW1Zp0Bke+I2RQxaV1xJDOpcsvi5y9M/fdLhiYu8ZWxxl37IRYI69VPBxEQugXjdGckHZnyDGo+pQ3KZJFtUCgbiCPDkDDyPktbr95kLQbsat31sO9SJg9Wozig7r93Z2gkYLkL17UZrXb8nP2jswybxreEZIwbWbytUbkIvtApQ+oV7lKnMvl92bD+/8fKWSqDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6g9MMMnn4fB5b6+/SChnDM7jK2nH+/r0JfwKQRidWRY=;
 b=Nl5Qy9lvRE65YSN/EZWCzHS0/BranPj4zUZgjEEn02Qtzs7UaKWFC7eNdnoFmkn+3pUyI8eFkckcLOk4sEOLYAA4HeZO7CMm5Y3QB7kN1Z6rWK7TET4UBlCbURQZ7fF4xHd2ytvevmlzy1aWwQ0S5ImfrX8cXx9/JTIoXyFTu8Gv3JDa98v+XoDbM+zO25ilHeAG4MtPNfVdSkNTTr8/anMem9iDOFcSevSdqSiCKsQRojFr7RFwCfBvzr7lBDoBNORRtcWgNf6dVE/ucN1KUNlzUucp4p7K/3x0IZgGdxVxA4A3DP80dU70SERdeEHfKq/bpsUeRflr2TjZv1ArOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6g9MMMnn4fB5b6+/SChnDM7jK2nH+/r0JfwKQRidWRY=;
 b=IydnNHVBRosnRu5oNiAzSlQA3C/6dyXl274MvqsJ6cvXmHhaOPx1UvB5bkuyqLgGPXgmk2DtrIuwJbucmp9QxQDUue9apeAdN+QLkJ8ANZdtXfWiOwWlsu71v2ZJpo9pXqmnZr1Vf0X/zBmfonUGGnTcnpbqUBXyx93Ii9O6x6sPkzh1aINyh35w7xYXzrfZ+WNueTOfRMu6Tg9fAyD0BQuce8XnMUpt5NWUvJu4Mjg3fg/zC6zudLjylw53lFCoSJjsyzwY5yDNzHR+1SgNJ+WC3smOkLDiqoHcRPrqrlch4g6ffjIjvB8bNHRV9VY370OLRul72FDjlZhiQg4rBA==
Received: from PH0PR12MB7077.namprd12.prod.outlook.com (2603:10b6:510:21d::7)
 by SA3PR12MB8021.namprd12.prod.outlook.com (2603:10b6:806:305::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 8 Dec
 2026 15:29:09 +0000
Received: from PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033]) by PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:29:09 +0000
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Stephen Hemminger <stephen@networkplumber.org>, "dev@dpdk.org"
 <dev@dpdk.org>
CC: "stable@dpdk.org" <stable@dpdk.org>, Slava Ovsiienko
 <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>, Ori Kam
 <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>, "Jiawei(Jonny) Wang" <jiaweiw@nvidia.com>
Subject: RE: [PATCH] net/mlx5: reduce log level of sampler unavailable message
Thread-Topic: [PATCH] net/mlx5: reduce log level of sampler unavailable message
Thread-Index: AQHdha9J+sJOdBkZLUC7VkjqiFPJKrdTRjzg
Date: Tue, 8 Dec 2026 15:29:09 +0000
Message-ID: <PH0PR12MB707738B21BB39A2CAA4C9B16A4562@PH0PR12MB7077.namprd12.prod.outlook.com>
References: <20261206182609.2659720-1-stephen@networkplumber.org>
In-Reply-To: <20261206182609.2659720-1-stephen@networkplumber.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR12MB7077:EE_|SA3PR12MB8021:EE_
x-ms-office365-filtering-correlation-id: ac187a0b-5db6-4f7d-7acc-08df55400115
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|3023799007|22082099003|18002099003|56012099006|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|10067099003|38070700021;
x-microsoft-antispam-message-info: h6nwTr6PoJlDHuoFeTsoHE8pdq5hm+DBL6ZmYT+xf3Yj4VfdPx3SakIL2t6fd8U/QPjoWI1TD9QfW64OfBIBPwsrNhEQz09bhq9cFslsrqKR9nxtUIuWqfUBPNVHT8lmMzXaqQRxiCyigfNyEqUNopm1JU8viUIxj2CmakkPrDNlkgSkNnnUI/9LXEaiGlaKjc8KhxJGwCyOAqXUo0KcbgnBgCMVXZhQkKHLXS+TqD+MnGtbc/XXGvt+C4jshAWI0ZKuMMMjrSmJ9n1h7gYAMD+34/6ir7eQxMP30dlbcra+Wqiro9Au268/gaYPkZVqKtL+RxwrMaSd2l9ACu+syOxki6bQSxPAMOlzQm4Pfuqe+QLwBkNQx17t/EvB3ssQEnovo2fCaiDsmu83F77QTh0bMxDYpxR1A8JwK/ley8N2/b5BOcjAWVuSaNQjvUwXHom8l2COgpeiSJjlt3OsJwoZwjT2KHuCbFecRnnOqUOH1eGlzIE/qnwN2jghhNv5yLv8pGjbbh9NCuK5tvTRYiaQarbZcLTTOCFF7uWDcclxJZZbc8/LSnea0fyAeTbc6wXD/c2jIbO0BdoT4ceWLmopN/X8zqpDbHLDLtSF7SS6+cJdvEXMrC1cr6lX4oaCyprxiCvKGMtkEcxan5pPbT+Ye23b+EcvaJIVXartZQ3tXwJndyMrQFklm4FMIv+z0Kzme/5B20yQCEF56ehEqVFrmpo3j2Ybs5CqsvMRUaE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR12MB7077.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(3023799007)(22082099003)(18002099003)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5zgdYV5w7OLV7Asv48rqhuDHwOOFwUp2VO37ALElTskOucW7LAybL+Q2d88S?=
 =?us-ascii?Q?UkboQfwwA9TXQnVNlrzxEwLFiulyIbWvJz6vAsgY1Th395uxdroVpPfrybnc?=
 =?us-ascii?Q?NUv6DGiQ/BEjhyreUyejjjPDzDfo78+MKPTfAKTomqr7nC9VTCFaBQSR3Isk?=
 =?us-ascii?Q?QuyuwepnfzUjMPU4JbyV69eahsyu1JUxj45fM3dD9wcWAy2dNj4ZYvBu00yw?=
 =?us-ascii?Q?3B2o9FRU4cWYoOIe7yPy176uim0r43K4US2sgU+LGEa7yMfj7rJAX7q1skZK?=
 =?us-ascii?Q?bzjsd6GPExvvbtokdOyLYUheho/hgkF4wJUduIHoP5ZhYPKmmszImmAaoBrO?=
 =?us-ascii?Q?IIIBHY92nRxH9LOXOpmF5YpW9gGg9zSgw43EMo5JPwrnJLWZ3LVA8qiQYvse?=
 =?us-ascii?Q?Jb18wXWfeFvlBzYUG4aZKPURMLGxHbd1Gjq541tRHKhZ6kKpD2S/CKhFS3Jj?=
 =?us-ascii?Q?H1XBFUZ9zCQ57OVEYS+o4447Oms7Qu0BLBvE8Hf3uwRSLEPt8otSAfACiQg5?=
 =?us-ascii?Q?UmzpbCA+MiGRJp0QKgIlgKgi0Cvms5QBbb/Rg8pdQmg2j7cOojwtmJnyKFfO?=
 =?us-ascii?Q?o49T8R0ZCMEUX9/e1Sgp7Frm5uoJ/pa/C44b/mAuWyx7Kd60T+m2mDuPlQWK?=
 =?us-ascii?Q?9yeo2iSsxAESJ2yjkFaYMAoGUmVPy1WQ7xmaJRRMkfKE6RVNHj/afj8XHU4s?=
 =?us-ascii?Q?ZwHltva4ZVVSFNskDcLCuMw3G6IrszBGRLy6qaRMX+B6ufcMNGECtOqA9vUP?=
 =?us-ascii?Q?cuqMNHRQ3FLsJV0xLniZHqCWooW0s4YLRNt88MZkf/DmGZ+XHQjQy5qJd26E?=
 =?us-ascii?Q?6uOm5vaqwUOadwsPAnofBBCCUf/jU+Xf1C4e22OnGSc/5eyZijesPQbCvtvr?=
 =?us-ascii?Q?Na7+CcE8F9Gnv3H5ZXrNYZipiKDljeTZL0le6pGOxYSz979OpKKgj4KQiBYs?=
 =?us-ascii?Q?mIDgfg3tgp9a2+oHxQefca1EFLANHkSu1yEMliaF1ipqg4VZzy1EitMtJmpS?=
 =?us-ascii?Q?e89eYyox79xDIhf4Czm2Ok2RwujNyJ4WFEvgFgbwRja+crPXV0GU/oIHhm80?=
 =?us-ascii?Q?fS520TBQif/lh/Irp/Uq4YeojQCAGfvO2uhTeToqfu7IcjQGB0csKPcwKIjq?=
 =?us-ascii?Q?NvrwbIcBO7gM1tmopVZL+EVps5RTctkjE39hsBJfqvrii/FwKlprnVW329ZK?=
 =?us-ascii?Q?FTLDf8x7GDpYhyboNzlvx1gd+tBVgR+Z8sjt+w7/DbMb0wWA34pCVXF6cBme?=
 =?us-ascii?Q?L3bT7TQm74416kiYLQqTYY5c7c8H6AZg8JXVoFBaiFtD5SZkxhpj/zItRb1H?=
 =?us-ascii?Q?WP5mBM1XoYBohVcd5ntAiqyxUK1z0Reo4r2GpERkJ2qeJyA8TCdx89eticLe?=
 =?us-ascii?Q?jfJxFG9UlZM2RXy6OOsH4BHhDqMAwRM4hwh7aIsK37Ckls86URCq1Rn8UUSL?=
 =?us-ascii?Q?BWnWtcVl9r8zcOw1aypKEO2/qUFr6h48OXyzewi2RQldT65foh3T/dQ255nA?=
 =?us-ascii?Q?Xof9kA+Usle8brhX2xxTOwE7JgwnLNDZ2hdQTLwIHBmtuslv484nI+O3b9Bb?=
 =?us-ascii?Q?tRWh/Wv9fZhgoL7w+3w1nACqyHINS34kxQQyZt1rIiL9XgcFPnaaSyFcI/2R?=
 =?us-ascii?Q?8F0iKbnhJbc3XVinpwHjT19grpG+h6CI+IdbiRuUPzCH7Sh5gXkGQtkxoYlY?=
 =?us-ascii?Q?9YFZGrwlAizV4xZoofkdhMKNdRo3iSrb6ncK+7kWM7BMS+fVHfOnYykVgI0H?=
 =?us-ascii?Q?SG8y+iPlqA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB7077.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac187a0b-5db6-4f7d-7acc-08df55400115
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:29:09.4082 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: j7UWag9+tGRKQei1H7+L6N9Mgof7PNeIV5q7L3LrN7g83qPeUp2rUMgkbj5umujlaX4SKHYNR6GDpNYXVNmUbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8021
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Stephen Hemminger <stephen@networkplumber.org>
> Sent: Sunday, December 6, 2026 7:26 PM
> To: dev@dpdk.org
> Cc: Stephen Hemminger <stephen@networkplumber.org>; stable@dpdk.org;
> Dariusz Sosnowski <dsosnowski@nvidia.com>; Slava Ovsiienko
> <viacheslavo@nvidia.com>; Bing Zhao <bingz@nvidia.com>; Ori Kam
> <orika@nvidia.com>; Suanming Mou <suanmingm@nvidia.com>; Matan
> Azrad <matan@nvidia.com>; Jiawei(Jonny) Wang <jiaweiw@nvidia.com>
> Subject: [PATCH] net/mlx5: reduce log level of sampler unavailable messag=
e
>=20
> Noticed a odd warning message in test output that was unrelated to the
> problem I was investigating.
> The sampler is an optional feature and many devices (such as VF's in
> github/Azure) do not support it.
> Printing a warning at every startup is noise, and the message is misleadi=
ng
> since the check is for the flow table sampler capability, not a register.
>=20
> Change it to DEBUG level and fix the wording.
>=20
> Fixes: 96b1f0273c91 ("net/mlx5: validate sample action")
> Cc: stable@dpdk.org
>=20
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>

Acked-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
