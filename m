Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462C4606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=iLjXr+8m
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 164B14063A;
	Fri, 18 Dec 2026 11:33:03 +0100 (CET)
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazon11013031.outbound.protection.outlook.com
 [52.101.83.31]) by mails.dpdk.org (Postfix) with ESMTPS id 73EC54063A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:33:02 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cB6FvRXxvs9L2+6yR5wHY8E0xuy6C/I+c+fHVTKFZ2Dg2D9DGHq59XILUAh9SnUGAwahiKlbv+w+/m1P/lTjZ+4jz5OlAyVWNwuPr+XLv6cyxBWZujSvZAb4Fe4emPtYu7RQlJnTi8tzEAb6oZpwcrnvyw8WBiTnzpw7FNO1F7f56DjhpiG97xXWtXWUwhE+cqchRLBn2z2D2DPqD7fP3VQczq9UeoGzwFWDdwxK/egbPI7PS+p+El5dAcpyENmoL3QVerVvFUPEnWucGPH3R1qHZP1496drEN6NFK7pGCgcX0Nmh2x8GAYk0e1RMBTAbMkpXaIpcON5FDz2EVugog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vcHIfCUHURo1i8uCcQjkSn3A+4fEwqSPZh/Y7uv4RcQ=;
 b=TJVIs9JuHA3LTuhTnvS/Zp5rmXOdMrcXN0C60F7cJ5r7dliyttOV7dtM8zmzr9Wc3cLkZYbxIk/lJQ9TfxQrJEK08bA+au7qVDnj4sNmbHGX01Fhw9lkNMQDw3IEkhc2BAS91vgp/0QWMDvQ8/MmCW+8AkNF225jKmy05HidIsBVFHl38gd0ECVljH/WABHlttibUdqStfgCi5jgPvzs0XjdIThhcKLOz2kXlQqILkK7VdygLfXnsvAr1j6w61BZFR9f6JbNPJPYixXlN04j5i7eeIKW7dVqIqkdlhEUMzlxKSNokkGe3uurtJyuDIfpMfaKHtlGbc0Y5ibDZreILg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vcHIfCUHURo1i8uCcQjkSn3A+4fEwqSPZh/Y7uv4RcQ=;
 b=iLjXr+8mTmWzf0RYfuBavvyEi1xmr88nFsotFxS1WEdV5iUi+O4HOW1NLULt0UanDvKroPZY2wXxdk/iZHteDAnOnkdXfCq1fmnEyHevY0Q57bD+TJgyuza64MzHXVZcscD3KfXMh8ytMrlwz1At1CW/YcFmCc31BgpxrSteGqzJRrYZPapfrby6ceZJHgHy+OAPEYc2NlAnY3tdfcVC5mL/2L/14Y+DSyhgtBreSfJEKbshE+s8gC3hkxcojssmFvdDIHxpDR5GP3xrUOymj8JUTx5nCuKoddSmmaFZUu5tKNFeMW3tOBT3/es9QEDUaZc7EXJlf9HhqHu6sIChfQ==
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com (2603:10a6:10:243::22)
 by VI0PR04MB424530.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 10:32:59 +0000
Received: from DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5]) by DB9PR04MB8300.eurprd04.prod.outlook.com
 ([fe80::4d28:1b92:8249:e9e5%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:32:59 +0000
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: Maxime Leroy <maxime@leroys.fr>, Jun Yang <jun.yang@nxp.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 "Sachin Saxena (OSS)" <sachin.saxena@oss.nxp.com>, Stephen Hemminger
 <stephen@networkplumber.org>
Subject: RE: [EXT] Re: [PATCH 22/60] drivers: provide shared FSLMC DPRTC
 services
Thread-Topic: [EXT] Re: [PATCH 22/60] drivers: provide shared FSLMC DPRTC
 services
Thread-Index: AQHdjtn5IEWZanqf3k26XVdngLgPnbdimIWQ
Date: Fri, 18 Dec 2026 10:32:59 +0000
Message-ID: <DB9PR04MB8300F28B6AA89266FEBB0F30E55C2@DB9PR04MB8300.eurprd04.prod.outlook.com>
References: <20261210122942.1609436-23-prashant.gupta_3@nxp.com>
 <20261217125449.1029285-1-maxime@leroys.fr>
In-Reply-To: <20261217125449.1029285-1-maxime@leroys.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-18T10:32:42.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: DB9PR04MB8300:EE_|VI0PR04MB424530:EE_
x-ms-publictraffictype: Email
client-request-id: c056946f-5b89-41a0-81f5-2b901403b1fe
request-id: bef71dec-7590-45c2-71dc-08df5cf2493e
x-ms-office365-filtering-correlation-id: bef71dec-7590-45c2-71dc-08df5cf2493e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|19092799006|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: gAQC1GifGqSPCPRpVJEJR/zZDTJdiw6YlbxxNKWwNT1BvrCWE3zCzSPqVKVDKkuse/5rBJCehJg9kturxYD3dU/OyrzhzBtTbdNYxDnNl5BNf3fvDP3W3Q7Sn7akbKO4hSfW1YV7aqa8K8YtCoKMO3mbnGKpcwHTrtS+mkmDO2rgiqSA4UgGlidtXNhDoza6gj3XRJONjXqDkUENjv5ssJy5wc1YqlPk866POyiIw5AJvqMaDqc+/MMz7/pfdEFhGa95281yn11yCBfDaU5lMdehrYbEQw5F7KRIu+Cc5qMhGC1dE19ZoOv2g/HEwGmOx65h7RpWVnHZgGAQfHi+nFLE27TGWsU2je8GxXQal1WCdvQC/RgHE3/nyKOf7pkFsyg83uIL+OAWSADWtZa4ry4ON0jNV8r1nrgnuMpf6TuoFcPN2LvC1jLO2voYeIkW3QkC+YsFxYZ/GG06Oc8+oZlL1T4blYXoV4KUFyWPgDMmewoa6W0f4a+nYvqTWvPJIX91AvSTHI5E/JBHZsN3YKgoHFi4a2HhsS94FaQU5i4ATT3FloA5hjof5Scml0N4xfjgGqXY6kpKYgUmzP8aowZEsh6R27SjToXlEN1zchaEj5qqMnfedTM+uzyadmB/hOtjQh95PckontgqwHdLOWbLo/j7+03ZTYXcIHTe7SnKYf0inz/EoyKEbDVfOQKf5zDi8GjbnLZ0MCYvPJ94LTsF8j3BOHDVGfwhzRFg7So=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VnkwcjRZU0V2SmFhSi9ZU2hBeHhSZHdBOE5UOUdtWWVLRGt0VTJaYkpTdFRu?=
 =?utf-8?B?NEJ5Mm9Ed1N6YXQ2ZDFINWxNeWtPcXF3YTNRUFd3MUxHT0FuSVNpaVNTNmdI?=
 =?utf-8?B?eUpkZHBtOTA0UDRoUGhjeXF2UDdkQU01clV3aXdqbjhjRkxVcGlFdHk2bVVq?=
 =?utf-8?B?N2dDbDFuNHlTK1grOURiUVN5Uk5rSStqUVlUMGFUYTlIQXVRaGZQemIrQkFs?=
 =?utf-8?B?V1FvWVhPTXptSjJtMnJnV3hhQ09heGFuRkF3cHlzUzBQTDUyT1J0c2RVWmJ3?=
 =?utf-8?B?UVc0aWd5c3ZOTXVmZ214WTdhc21vdWgvWDZUMDVEcnVoZHlaSUgwTGZES0M3?=
 =?utf-8?B?TzFxQmM3dnN2R1FZS0VXNGkzNFNCb05CV0JjN1RWN3NMUHI3UkI3ZFk3NDJR?=
 =?utf-8?B?bW9QRU91VFV2c3RXaWVNaHY4NnB3ZEJORUlzbjY2YXMvYitFSkFYZW93MGFk?=
 =?utf-8?B?OEdzU2xNMzJxR0VhT01nckpaaEtrRzZxeVQ5cUtSd0sybURaWW1FV3ZRYzlP?=
 =?utf-8?B?YThyZ0FNNEoreVdROFBzSHNiSUdZcGdOSG9NbUhMdWdLcXlmaHhtc0gvcDhW?=
 =?utf-8?B?SC9xUW85Z2dtUDlQYkpLRTAvekc3cTc5M2toVlJkUFRxLzNhTGNYcHpYUmxU?=
 =?utf-8?B?ZUIvaXdqU1RqbjBDK29UVStJemErcGhkbGxkMCtWMTl0UUlvbk4vdUsyQ09j?=
 =?utf-8?B?RGZGQXFMOWp2M3NJRXRIcnI0QzdHRGZGKzZiTXlVQ2FQdVpIb1dCZFNQdmFF?=
 =?utf-8?B?czYvRUNWTGZSRGJkNkxPR1diRXY4c3l4MklkQzlCNmJCNFFTQ0hzYzgxRFdX?=
 =?utf-8?B?SSt2VWorS3lwOEs5eWVVRFY4aE1MZ2UwbVE1YS96WlFpdlFsMmtoQ25QckFx?=
 =?utf-8?B?c0d4YStwaGpFc1JYRW4rQm1oOWdDZ1VzYU9MUFlPb1VONnRNTGtPMnZzN0xj?=
 =?utf-8?B?WldubTNIWHhwbjZINFpIelZrb3dKR3YyQ3ZCUEFTeFRCY2o2WS9lKytYN3Q3?=
 =?utf-8?B?Qnh3aklWSnpQOHpiR28yVjl2R05UUHRlSllXOWo5cnB5ZkRqbW1GbWZIQWlp?=
 =?utf-8?B?Skl1NStjNnlOc3BnYXMzUDlRTUFMNWovalk3QWIydDlJZUZScDk3Nzc0NFdz?=
 =?utf-8?B?eHI0aWVvVm9aRkJsT1lNZ1BkTzY5NWFLUVphZ3JEaS9zZDJJL1pFTGFFbE9T?=
 =?utf-8?B?dGw3SDBSR0FndUt6bXNNV3hZbzBFUDV1RXlPcTd3M3dRWjgyNDVUc0FQSGVG?=
 =?utf-8?B?N0xISG9RcHhESzNSY0QvVU1FRHIxUTUvUTRENXR0U3lKeWFhSnJMNmRqVVN0?=
 =?utf-8?B?VTRWNE14blNKelNqWnZKVmw4TU5QbG41czZsY25HODJCdktwVmdyNEhwR0xV?=
 =?utf-8?B?TWFJRHFLZVp2Umt6SG1PdTdzRTd0T1lmSi9hQ2RaNFpHRlgydTF3Y2RURnlQ?=
 =?utf-8?B?SnhXeERYVG5aQnd5OVVucDU0dmFyL3NaMHZRTWpSS2lYcE8wOGsvS0VUNUFD?=
 =?utf-8?B?OHJwaHIyN0x1UXAxdkZSVjM5UFFnRVhDak9NeG1uV2RrS2thT1ZpcDczSjlF?=
 =?utf-8?B?ZjNqT0hOeXZFOEY3cTRXQ3c0SW5qL01DdGlObE44Rlc5emo1WjQzYWE0K0Za?=
 =?utf-8?B?azFVc3ZkeE5Wem1SQXlhdlhQMjZpQWRiNFUvWGFpay9QMkVncVhzQjRlR2pi?=
 =?utf-8?B?ZVlTV3RtNm5PM0laMFVQOXY4cnJLS2hla2hXYkdiaVVrbFp2OUt5K3QvS2xy?=
 =?utf-8?B?cTVhdWFPWFl1V0ZnSHpZMHR0M3A0Q2U3aE02MEcrbE9vcHdlU1FCOWVOc09N?=
 =?utf-8?B?SXpDRHpZQmVaazMwN0FLNmhzaDA5VGFlL3Bxai9sMlhDTjlPZVpXTWd2THpy?=
 =?utf-8?B?cTFIV1lpS1loc3NESjE1NTNKMGVtUmtBOWdhQUt6RXlFNXdOZUJhbFR4OHJj?=
 =?utf-8?B?WXhIY0xwNUtieFVhOWQ5MCtlZHh2eEtaWVltUndGZUZ3N1pVQXU2ZFhkdWJR?=
 =?utf-8?B?cmxUelhFU1YyenVGakRmYjNtWVBOb1FKbWVoY2JHQ0MwVWhwbnVqc3ZYRkY4?=
 =?utf-8?B?RGl4czhqczBkbmRXTXhpdkZ1cWhuS2JQWXBDaUw2YWF1WG5ueS9hK0V1MkVQ?=
 =?utf-8?B?Yk9lbVQwbTFxVjhMaWlybnRzUUR0em5sQnVGNGk0R3B4Qnp5c0VLeC9sY3BT?=
 =?utf-8?B?UlhDSDNqdmkvT0R6N0RIR25CeG00RGRJVEowM3VyYmFWYklyUjdvQmxDNUow?=
 =?utf-8?B?UUhaL1dUU2U2MkZRd1d3YVpGbTV2V1k2a1NBbUF4dkVhNzdSdysySU43Ym9D?=
 =?utf-8?B?T01QVDh2NC9CUWtVYnFWQno0bHAwZjVaQjZKWThRbkowZFhVR2l1UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8300.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bef71dec-7590-45c2-71dc-08df5cf2493e
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 10:32:59.0231 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gmIDogUlEGm5IaJnPL94dexRdZKINfr3GWGGPz/6IcBVK8S2DSRj7s9E1wqLHh21TbgwclOgdneDs8QpCOudcFhVkH6iJ4SO8vUudR+ijWg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB424530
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

QWdyZWVkLiBJJ2xsIG1vdmUgdGhlIERQUlRDIHJlc2VydmF0aW9uIHRvIGFmdGVyIGNvbnRyb2wg
ZGV2aWNlIGluaXRpYWxpemF0aW9uIGFuZCBiZWZvcmUgdGhlIGdlbmVyaWMgYnVzIHByb2JlIGlu
IHRoZSBuZXh0IHJldmlzaW9uLCBzbyB0aGUgRFBOSSBkcml2ZXIgZ2V0cyB0aGUgUlRDIGhhbmRs
ZSBhdCBwcm9iZSB0aW1lLg0KDQoNCk5YUCBDb25maWRlbnRpYWwNCi0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQpGcm9tOiBNYXhpbWUgTGVyb3kgPG1heGltZS5sZXJveXNAZ21haWwuY29tPiBP
biBCZWhhbGYgT2YgTWF4aW1lIExlcm95DQpTZW50OiAxNyBEZWNlbWJlciAyMDI2IDE4OjI1DQpU
bzogUHJhc2hhbnQgR3VwdGEgPHByYXNoYW50Lmd1cHRhXzNAbnhwLmNvbT47IEp1biBZYW5nIDxq
dW4ueWFuZ0BueHAuY29tPg0KQ2M6IGRldkBkcGRrLm9yZzsgSGVtYW50IEFncmF3YWwgPGhlbWFu
dC5hZ3Jhd2FsQG54cC5jb20+OyBTYWNoaW4gU2F4ZW5hIChPU1MpIDxzYWNoaW4uc2F4ZW5hQG9z
cy5ueHAuY29tPjsgU3RlcGhlbiBIZW1taW5nZXIgPHN0ZXBoZW5AbmV0d29ya3BsdW1iZXIub3Jn
Pg0KU3ViamVjdDogW0VYVF0gUmU6IFtQQVRDSCAyMi82MF0gZHJpdmVyczogcHJvdmlkZSBzaGFy
ZWQgRlNMTUMgRFBSVEMgc2VydmljZXMNCg0KQ2F1dGlvbjogVGhpcyBpcyBhbiBleHRlcm5hbCBl
bWFpbC4gUGxlYXNlIHRha2UgY2FyZSB3aGVuIGNsaWNraW5nIGxpbmtzIG9yIG9wZW5pbmcgYXR0
YWNobWVudHMuIFdoZW4gaW4gZG91YnQsIHJlcG9ydCB0aGUgbWVzc2FnZSB1c2luZyB0aGUgJ1Jl
cG9ydCB0aGlzIGVtYWlsJyBidXR0b24NCg0KDQpPbiBUaHUsIDEwIERlYyAyMDI2LCBQcmFzaGFu
dCBHdXB0YSB3cm90ZToNCj4gLS0tIGEvZHJpdmVycy9idXMvZnNsbWMvZnNsbWNfYnVzLmMNCj4g
KysrIGIvZHJpdmVycy9idXMvZnNsbWMvZnNsbWNfYnVzLmMNCj4gQEAgLTY4OSw2ICs2ODksOSBA
QCBmc2xtY19maWx0ZXJfY29udHJvbF9kZXZpY2VzKHZvaWQpDQo+ICsgICAgIGlmIChydGVfZWFs
X3Byb2Nlc3NfdHlwZSgpID09IFJURV9QUk9DX1BSSU1BUlkpDQo+ICsgICAgICAgICAgICAgZnNs
bWNfYnVzX2luZm8ucnRjX2hhbmRsZSA9IGRwYWEyX2FsbG9jX2RwcnRjX2RldigpOw0KDQpUaGlz
IGFsbG9jYXRpb24gY29tZXMgdG9vIGVhcmx5LCBzbyBydGNfaGFuZGxlIGlzIGFsd2F5cyBOVUxM
Lg0KDQpkcGFhMl9hbGxvY19kcHJ0Y19kZXYoKSB0YWtlcyBhIERQUlRDIGZyb20gZHBydGNfZGV2
X2xpc3QuIFRoYXQgbGlzdCBpcyBmaWxsZWQgYnkgZHBhYTJfY3JlYXRlX2RwcnRjX2RldmljZSgp
LCB3aGljaCBpcyBjYWxsZWQgZnJvbSBmc2xtY19idXNfcHJvY2Vzc19jdHJsZGV2cygpLg0KDQpC
dXQgZnNsbWNfYnVzX3Byb2JlKCkgY2FsbHMgZnNsbWNfZmlsdGVyX2NvbnRyb2xfZGV2aWNlcygp
IGZpcnN0LCBhbmQNCmZzbG1jX2J1c19wcm9jZXNzX2N0cmxkZXZzKCkgYWZ0ZXIgaXQuIFNvIHRo
ZSBsaXN0IGlzIHN0aWxsIGVtcHR5IGhlcmUuDQoNCldpdGggYSBOVUxMIHJ0Y19oYW5kbGUsIHRo
ZSB0aW1lc3luYyByZWFkX3RpbWUsIHdyaXRlX3RpbWUgYW5kIGFkanVzdF90aW1lIGNhbGxiYWNr
cyByZXR1cm4gLUVOT0RFVjogUFRQIGNhbm5vdCByZWFkIG9yIHNldCB0aGUgY2xvY2sgYW55bW9y
ZS4NCg0KUGxlYXNlIGFsbG9jYXRlIGl0IGFmdGVyIGZzbG1jX2J1c19wcm9jZXNzX2N0cmxkZXZz
KCkuDQoNCk1heGltZSBMZXJveQ0K
