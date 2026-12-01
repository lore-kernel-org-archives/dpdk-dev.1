Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723F6606A33C
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 13:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=ZqXgtUsn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 94E2B40289;
	Tue,  1 Dec 2026 14:11:55 +0100 (CET)
Received: from mx0a-00190b01.pphosted.com (mx0a-00190b01.pphosted.com
 [67.231.149.131])
 by mails.dpdk.org (Postfix) with ESMTPS id AD4034027A
 for <dev@dpdk.org>; Tue,  1 Dec 2026 14:11:53 +0100 (CET)
Received: from pps.filterd (m0122332.ppops.net [127.0.0.1])
 by mx0a-00190b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1BKhN03810792; Tue, 1 Dec 2026 13:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=apr2026.eng; bh=d3RRlSEcEBwVGZ/Uqa+Kr2
 oEnusoYn8Jbf5HNiV4sSo=; b=ZqXgtUsnKft9MxJI8i4wdhYOJWmlK9Lo9QKD3n
 ElzuDFBPCW0RHMRotjZpbmWK/QFm7NPgXYuqCfnCmpvWJOgSe2unUZEjSFwnKE+q
 WBxlfm4KCRfRV2HQixIuDCB7DjFLll4P56aMBo/1QQ9/+gwPAQns57rGZywK65rK
 Lc17EuN9dFrN+azDG6T80vcbkMSTdXjwV1nGwJv5BDAdlXzsKcag3y0TRDjU1n36
 VuNe5DJ/PZhstx0vgyz5nbv5s65DcvQc9+eBpLvkAEVpVML9X5I1pLknWR3zUQIj
 acQCb/U4PT7eC/2w7uXjSh/LzXL2UkUGhC7NIs6SZXHmCLvw==
Received: from prod-mail-ppoint8
 (a72-247-45-34.deploy.static.akamaitechnologies.com [72.247.45.34] (may be
 forged))
 by mx0a-00190b01.pphosted.com (PPS) with ESMTPS id 4j7qvmekte-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 13:11:46 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint8.akamai.com [127.0.0.1])
 by prod-mail-ppoint8.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6B1CpPO2002516; Tue, 1 Dec 2026 08:11:45 -0500
Received: from email.msg.corp.akamai.com ([172.27.50.221])
 by prod-mail-ppoint8.akamai.com (PPS) with ESMTPS id 4j7u5ychc2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 08:11:44 -0500 (EST)
Received: from ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) by
 ustx2ex-dag5mb4.msg.corp.akamai.com (172.27.50.221) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 05:11:43 -0800
Received: from ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) by
 ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 05:11:43 -0800
Received: from DM2PR0701CU001.outbound.protection.outlook.com (72.247.45.132)
 by ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) with
 Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 05:11:43 -0800
Received: from CH3PR17MB6963.namprd17.prod.outlook.com (2603:10b6:610:15e::15)
 by PH0PR17MB4469.namprd17.prod.outlook.com (2603:10b6:510:8::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:11:34 +0000
Received: from CH3PR17MB6963.namprd17.prod.outlook.com
 ([fe80::ece4:1073:97bd:4a29]) by CH3PR17MB6963.namprd17.prod.outlook.com
 ([fe80::ece4:1073:97bd:4a29%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:11:34 +0000
From: "Hudson, Nick" <nhudson@akamai.com>
To: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
CC: "dev@dpdk.org" <dev@dpdk.org>, Wathsala Vithanage
 <wathsala.vithanage@arm.com>, Konstantin Ananyev
 <konstantin.ananyev@huawei.com>, Marat Khalili <qm2k21@gmail.com>
Subject: Re: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
Thread-Topic: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
Thread-Index: AQHdgOiO5iJlS0t5JUOJAfyyCKKRULdIA7eAgAAlZIA=
Date: Tue, 1 Dec 2026 13:11:34 +0000
Message-ID: <75CA7358-FCC8-4B4D-8140-DE41791AFDBF@akamai.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
 <20261130163306.11116-4-nhudson@akamai.com>
 <65025e7b-e69f-4483-93dd-3e689fc03554@yandex.ru>
In-Reply-To: <65025e7b-e69f-4483-93dd-3e689fc03554@yandex.ru>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=akamai.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR17MB6963:EE_|PH0PR17MB4469:EE_
x-ms-office365-filtering-correlation-id: 703f121f-7486-4752-5376-08df4fac9ff1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|6049299003|1800799024|366016|23010399003|376014|10070799003|38070700021|10067099003|56012099006|261021121427099003|261102123227099003|261022075727099003|261026121527099003|4143699003|22082099003|18002099003|4013099003|4053099003|8096899003|3023799007;
x-microsoft-antispam-message-info: /rstOt2AiJxR4mIBBl1KgfzcXKRlC8TsNdKfe/BmiJcgjGsg/ENcpi0MRjnvN836Gt8a16tlBvrkF8E2daC3yXGXFX/p40qsvNBUA6D+7vsZK3p5j7RPS6qcwn5WVVCN4EeG4Vuk7IMSfBGddzVN8/L5h1jSVHzntX5nIIxC9bl0/bYTvThhJDcE8TCV6iJp79ypuJb0SyP6G+DasV+jR2l33u8wsHlEeKhlS+CeRPPJBWDdN+88f0VtGmQpvG9+SyUqmrjDseJZ9yhc5w+JSU7nlbfR59tFdkh9iC8HOhVKIsLiKCNETrd9pC8+dEDr0FBTFCfYuYgXLjm+OBQUZKw0aeHgV6xmyATHoS9D8HTtvya0oUdhVvM+yKjCVUvkMAyh19cHW4+vGpvcnRc0qpC6bmvgjeaJZPTPAgfLtZZuq2xzBQr8vSZ1l/yM+n1rSh00Kglsok8cpwKqlHQOqNsSxY3eZISavb8+5tMTGGZccaRm7xFuhra65zppaUfHzazJKPX4wzarMPqv7BWeZtmICpRUObABqLoAD7yYVDP1rHRTftmFhyh3Ia7jXfsmpikdMqo4+DJ7WS4zRKu1arMjmFnXtDTyZbxfHxdpST+MDAKR7x1PwUF7EvjIWLql4dUzVtI87mSnMqnMs3xRgcLn9+Rljltr8OihDutdLbaJeqd4rQGVDGmLRRGNjcd4yf6z/7ZFR/5pSCUOQDOkD9LIv4ftgFAf2vyCqQkPN20=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR17MB6963.namprd17.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(6049299003)(1800799024)(366016)(23010399003)(376014)(10070799003)(38070700021)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(4143699003)(22082099003)(18002099003)(4013099003)(4053099003)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MmMzd2thWUx2TGJEM3V0SjVMWThqMzF4OTVRMWFCTGZwVUYyQ0lvVnBmcnJx?=
 =?utf-8?B?Z3VFNlVMbVM3MlV3Wm1HdWRSVUJUcUdoN090Q1BraGU1Z1c4OTlJcFFXSU8v?=
 =?utf-8?B?Q3VPOGE2a2phVVl0bXpWMkF1T1l3Ri90UVZ4cHZpZkp0cjBaeThGbUpYS0wr?=
 =?utf-8?B?cEh2dkhoQ3lyVXMxdjR0Ty9Tek1HTXVCcDBQZlI1bjNwRzIyWkZyMzdTN0lr?=
 =?utf-8?B?Vkt3SmFrSVE1Z0s1SkR3MmNhUzlBWjZZcHI5aGM5Q0FJUzNPeEx6NlEyaG1H?=
 =?utf-8?B?Sng4K3BkUmJPWGM2L2ZETGdrcnp0Yk10S3RlRUpnazd1SXZZVURobFhkQWpO?=
 =?utf-8?B?YXZMZEFzQXArdHlCVW5NbUJvN0wwNkVkZ1lleXl5MWo0Uml4MEVYTzFHS1hP?=
 =?utf-8?B?OEhlY2k0cUw1TEZIdURsM0FETThCbFF4ZjQ5b2pmc2NMSE91MWFoaUZqN1lJ?=
 =?utf-8?B?d3RXbnBGckV5TnY5ay9zWG01Q2JONFRadG5pazQwUmpoaHY5RmpLOUFDNWNE?=
 =?utf-8?B?WThtT3VhZ2JkK0tGSkl2NWRWdjNUQ3M2MGt1WVA3Zlc4aUhQZHJWdW1kQlps?=
 =?utf-8?B?aVBkRDVXNDEyVGVTY05IK2VyZ29DV3Q0QUcrWHY0RlJaeUpyemJyVldLSU1x?=
 =?utf-8?B?bUZUU09jRlM2V21Hd240d1hwSTBHcmxidjB0RnlVWkdNYVVvV2FMVGRPWWoz?=
 =?utf-8?B?Z0tUZzcrNmpSM3o3SUZhVkxTK3VaQm5wNVNKNVhHZWJmdGJieXM1WGxPNmZP?=
 =?utf-8?B?bW5qYVZ0Uk1FRE1KVUpMSnVHa1lYYnkwK3JDYmd4Tjh4MGtnbEdjVi9sbXh0?=
 =?utf-8?B?MW5STlhvWWRNQ1JzMWl2RTZFczBmdCsrbmRPYzBGZ3Z5Z3ZqVGxnaVpHQk5H?=
 =?utf-8?B?bnpLQnZlSmVqS3pvalhzYW5JV2RicFJMMGMzL0VxZnhxbklYMmt5eFdCNDdz?=
 =?utf-8?B?Ym50S1BRZ2FqTzN3UUc2UUFLY2cxekx4Y0xyWGdaNFJSYWxMclVXdlJDc2gr?=
 =?utf-8?B?a3JiemVZZWd0WkdDU1lBb29EWDdjUmJEUFUwYTYyWVUwV0liTUhFODFqcnI4?=
 =?utf-8?B?d2NLbmVES0tURHo0NHZqK3pKWUtia3FqcThibDBjRTRrMnk0eHdHVWczL3Er?=
 =?utf-8?B?UkN0YkU2OVQ2VGZVcVFOdHRjeDUweDVLc1F2MGswMW05d1hDdkQ0Ukh1Zytr?=
 =?utf-8?B?cXJjMm9uVnQyUVYxZXVydmp6a3F3SkFTaFpuTXpvVHMwRzlyNEIwQjBtc0RF?=
 =?utf-8?B?aVpjWEV2VEY2REhLOU1YK3A4VGVyTXdTRmx1ZWg2LzNONHE2T3lkSmFUSnow?=
 =?utf-8?B?RXl6d3RjYmluZGdYREFxVkp5akI0ajVRTlJUVG9Xd1JVakQ4RVBmSmxUekFk?=
 =?utf-8?B?RW9qMmdSN21hd2hUdndmcjN0OE1FckYveTR4SWphWVM4QkhmWVFteDFKNWMw?=
 =?utf-8?B?RldOdDVPUG1qa0taQTg0ZklWT0tOY2dlQVM2NVoxL2VwTmNmRDJPR1RNRzZO?=
 =?utf-8?B?MzN4NGJBWmFuRlNjVGpkQ3grMys2UFYzMDFNb1BidEtQeUlxL1hTUWFWcGJp?=
 =?utf-8?B?OEJRaUZvTWFVcmdnSlN1WXdMbGs1cHp4eGZkYUNCVWQ2b1dvMnM0Z1FkcHN4?=
 =?utf-8?B?bVd3UlpITGM2Z0JUdXFiNnRJVThsQ0s4Vkh3QWxWUFRtenVJdUFjZUJRaDlk?=
 =?utf-8?B?YU9ZdjJMYXBndk9lb21qakQyOHNyVENYOTI0aWNLaWxhM1htaGs3NWlwdnl3?=
 =?utf-8?B?cytVQTJ3NmI5VjBUTys4NFNTQ3dvL2d5cDBUczMzWk1YRU1obGR1VjN2ZEpH?=
 =?utf-8?B?VU9zZUV2RTh1cjZzU3JvK1hUdFFaRUlHNHJ1Q0g2Q0hNMWtRTUhrcFdzTGNY?=
 =?utf-8?B?aUhEa1FZQkJkSFFPNGhocy9xaEN0U1ZTaUpjc21ZNkU0dUJEN3g3OGJ5Zlk0?=
 =?utf-8?B?RjdRSVRHR3RSc01wb0c3RUNIbFRra3l0TjByWkx1L3VuemkrQzMyTFNNb0dW?=
 =?utf-8?B?dDlxYkk0UndibmdYRm51aGRBWG5jaU9LNDNmM21IMkNEeFhRUlBhK0gzOW41?=
 =?utf-8?B?eC9HUHA0TGk3cE4za1JESGlRTldsTGJmQU5EVnZtWlVMQ3pIeWRwMHAzY2NT?=
 =?utf-8?B?WlArbkgrQldxeGx3MHN2YnhzSkNIQjkwUjRXM0Z3dVltWCt4ZnlrbmRVYnFL?=
 =?utf-8?B?VjBiWTVOeDM0azBGalU5bVprTzdMRVk5dzF6SFVIeGYvdU1DNG5GZjMrTmpj?=
 =?utf-8?B?OGx4SURSa3ZNQXlqcm5FQ1p5QnhpRHRQNCt2Qk9BQklUNk05WkxSSDRHb21p?=
 =?utf-8?B?RGlTclVkaFhnei82ME9lMVBDMHdmaGJWcVZ3cTRnQU0ra1I5NnhlTXZTakNW?=
 =?utf-8?Q?gzl39OAABQId5ZqwNHoWlCgkG6yPh77Ctde6XO27SBxPK?=
x-ms-exchange-antispam-messagedata-1: +RwWJrmIFQFWjA==
arc-seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QKHfy5pLqgNFYMZPqBbxy16LMwe/Ki9gGjVSn5gWclVMwooAPFhriah1pIOQ2eDn39n2kwS6nt1Fmm5KCplwsGM3phhzfW2DqSRTfsfZOPHuDmP3ANH4QWWuQtCyTsxH5Qc+CdDrfdbBx8OOwPecUj69TX5NdIDYcKTnatY4hRG/8LcdwBqqcMIQ1vncComg9c+S8H7EPUissIi2DAghyPb/DTrRt5jhyXfJeTbZyv51ISWurtJoDwm/7iaZBF0w5svAuqPlR+g5BPCYokgdL353bK+FIhyCFoABQjyPC0J0mrLkAJlBiMLmtJ1NvYJs0Q0tgF89EHrArthp5z7fhg==
arc-message-signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Fc4fLui7of08hRhQbBaull09fqpYJPKqdJPGc2ajqI=;
 b=YJTPGr+TMBWYBiZQH+U8ppaZ4XAX/CTpyemcHKjOz6wUFTOC0Y6bb1RV2SS+aOiD9nBH0O5PQSHBa0w0GwWks/2I3FadpjzDPuVycsw0wFo0tim+Z8PR5nGQVMQ5OcFnp5S2uWKP+zklJeAodRNnUZZlaLzfKvoj3wrggjWz1HzKtsFN7xl4yxm7JKGDwTETsM5en7yFmEaS/D/Lv8T2is+Ek/3W9mNvDHpGjwLeE/jgs5r4tKF+0b5LyY9pVeJSFQymsyyRQZo1GhWYWZGeKJc6gA392dM/TELC7YQyB6tZ0uQK8CnSVk06+1z9Rz0kxSudP2II7RoDhrk6PaPQew==
arc-authentication-results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=akamai.com; dmarc=pass action=none header.from=akamai.com;
 dkim=pass header.d=akamai.com; arc=none
x-exchange-routingpolicychecked: WPETWVaIZrNp+sN2VEnkOpnMPueNkaMBz0VIlKQO2unPg7jy4JRBpLR9fbMFH/1mI7s9q07idJ6ReceK9PVQa4M0hwSQxmFQc9joEP3v+CX9jCKAkfwFlylqtNBf/KoON4icDd+xaAzbroiupzQaY7UgVXh5tGV9OdbYe/5Mn7/Y7IsydVQDVxM5YiiWBUZHLwEMf0BZ1DIaksHYqXf7/r/3FetlTSEGgweUzTiIaCY5kxH6DEALRtM1mqCwxcFgkBzebBe1dQAFDzOhKjHwk+LnYNCYgagyNXclngzwVHyr1jKN7UE/yfpx3eOWT3RhNnMi1yi+SJ3A/v3DdEtYSg==
x-ms-exchange-crosstenant-authas: Internal
x-ms-exchange-crosstenant-authsource: CH3PR17MB6963.namprd17.prod.outlook.com
x-ms-exchange-crosstenant-network-message-id: 703f121f-7486-4752-5376-08df4fac9ff1
x-ms-exchange-crosstenant-originalarrivaltime: 01 Dec 2026 13:11:34.5634 (UTC)
x-ms-exchange-crosstenant-fromentityheader: Hosted
x-ms-exchange-crosstenant-id: 514876bd-5965-4b40-b0c8-e336cf72c743
x-ms-exchange-crosstenant-mailboxtype: HOSTED
x-ms-exchange-crosstenant-userprincipalname: yLnT1otoDbpsnXv3EOSVBi1w1adlimseGAH7Hl5ZGun+DbKHKj6Pi+wPWN8TGAlJQmYSoPXinEV/NNwLBcPPfg==
x-ms-exchange-transport-crosstenantheadersstamped: PH0PR17MB4469
Content-Type: multipart/signed;
 boundary="Apple-Mail=_F75EE1FF-5EEE-446A-AED6-09E50C3BEDF3";
 protocol="application/pkcs7-signature"; micalg=sha-256
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: akamai.com
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2611040000
 definitions=main-2612010051
X-Authority-Analysis: v=2.4 cv=FueQbGrq c=1 sm=1 tr=0 ts=6b0ec793 cx=c_pps
 a=YfDTZII5gR69fLX6qI1EXA==:117 a=YfDTZII5gR69fLX6qI1EXA==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22 a=4OENtXgxWbduB0e82o7S:22
 a=vaJtXVxTAAAA:8 a=5YFu7Cr3vsZ7RyIua_YA:9 a=QEXdDO2ut3YA:10
 a=OKgN_gWHpzwb_qfjG6EA:9 a=AyHmai2979lA5wnW:21 a=_W_S_7VecoQA:10
 a=OVAZET9Gnf2U3V0gpBYA:9 a=ZVk8-NSrHBgA:10 a=30ssDGKg3p0A:10
X-Proofpoint-GUID: mFEuBaT3ZcdBsuwSdYoYGeLhHmIEPs_c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MiBTYWx0ZWRfX7wr3qc5FuoOF
 1i1+GxGRDfRg1qBraLNwN6EXDKuHkBsgZCJ6pCs/KOYJBijjcsYVGevJfE1MMCcSij/r71viuEm
 hDGl4U0jpEe626dDrDnc/e8IGWM3rac=
X-Proofpoint-ORIG-GUID: mFEuBaT3ZcdBsuwSdYoYGeLhHmIEPs_c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MiBTYWx0ZWRfX/+E2NPXU9riE
 xSn5y9jm5a192ftcpV28YPtGL2SPt4WtLvq8dXXoRtvfBp4h1xaqGB6wkKbXutf4nu+aVIygkVu
 yZW6alo2ayUtWDOBtfhauc2MYLiAKh1GPp6YQD/uiIhBvv8vB47yG/KZgYdQgK61S+NEJJlvAgD
 4c820rxsSE142FQF4rVkzncVq4bcP+HDnm6MyGV8SFVQ6eyHfAeT1j2gAEoZmT1PBGUwCGWuD15
 PwFXFGNESE19VZiHDXRUClaSG30v1uzKUvq5HcuO/3gtCYv8hgJbhnWKcf1LgEaalQlPtPorRc8
 ab8XAzGcRHJot3sT9p88YIvD4RrlM+L8mI+9hBXfMmTiMcn+3+gBmgmRTzXszyG7O5AgXOj6Sfu
 U8Ovi/dMS/sn49J2rX6L7ppefBdO8tuRhShU0MVZVOB06VMzQMPXDIalGU2Hda7wh+l299WSRx+
 XPbXkMvNtqLvmiF6wSw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 spamscore=0 clxscore=1011 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611200000 definitions=main-2612010052
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Apple-Mail=_F75EE1FF-5EEE-446A-AED6-09E50C3BEDF3
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_AD2C666D-C1D3-4D19-A3A1-07A0FA62BF89"


--Apple-Mail=_AD2C666D-C1D3-4D19-A3A1-07A0FA62BF89
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On Dec 1, 2026, at 10:57=E2=80=AFAM, Konstantin Ananyev =
<konstantin.v.ananyev@yandex.ru> wrote:
>=20
> Just to understand: so we'll have all other dpdk binaries build =
without RM_FEATURE_ATOMICS,
> i.e. not allowed to use stadd/swapl instructions, but we still want to =
generate bpf binary code
> that would use these instructions, correct?


A generic build already uses LSE atomics at runtime for all <128-bit
operations: the compiler builds the __atomic_* builtins with outlined
helpers (-moutline-atomics, default since GCC 10), which select LSE or
LL/SC based on HWCAP at startup. __ARM_FEATURE_ATOMICS is only defined
when the target guarantees LSE (armv8.1-a and later, or armv8-a+lse),
so an armv8-a generic build never sets it - runtime detection is the
only way such a build can use LSE.

This series just extends that to the two places that bypass the
compiler: the hand-written 128-bit CAS in EAL (patch 2) and the
JIT-generated atomics here, same as the Linux kernel arm64 eBPF JIT
does.

LL/SC loops have no forward-progress guarantee under contention,
which is one of the reasons -moutline-atomics became the default.=

--Apple-Mail=_AD2C666D-C1D3-4D19-A3A1-07A0FA62BF89
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dutf-8"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On Dec 1, 2026, at 10:57=E2=80=AFAM, Konstantin =
Ananyev &lt;konstantin.v.ananyev@yandex.ru&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><span style=3D"caret-color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">Just to understand: so we'll have all other =
dpdk binaries build without RM_FEATURE_ATOMICS,</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration-line: none; =
text-decoration-thickness: auto; text-decoration-style: solid;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">i.e. not allowed to use stadd/swapl =
instructions, but we still want to generate bpf binary code</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration-line: none; =
text-decoration-thickness: auto; text-decoration-style: solid;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">that would use these instructions, =
correct?</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Helvetica; font-size: 12px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: 2; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration-line: none; text-decoration-thickness: auto; =
text-decoration-style: =
solid;"></div></blockquote></div><br><div><div><br></div><div><div>A =
generic build already uses LSE atomics at runtime for all =
&lt;128-bit</div><div>operations: the compiler builds the __atomic_* =
builtins with outlined</div><div>helpers (-moutline-atomics, default =
since GCC 10), which select LSE or</div><div>LL/SC based on HWCAP at =
startup. __ARM_FEATURE_ATOMICS is only defined</div><div>when the target =
guarantees LSE (armv8.1-a and later, or armv8-a+lse),</div><div>so an =
armv8-a generic build never sets it - runtime detection is =
the</div><div>only way such a build can use =
LSE.</div><div><br></div><div>This series just extends that to the two =
places that bypass the</div><div>compiler: the hand-written 128-bit CAS =
in EAL (patch 2) and the</div><div>JIT-generated atomics here, same as =
the Linux kernel arm64 eBPF =
JIT</div><div>does.</div><div><br></div><div>LL/SC loops have no =
forward-progress guarantee under contention,</div><div>which is one of =
the reasons -moutline-atomics became the =
default.</div></div></div></body></html>=

--Apple-Mail=_AD2C666D-C1D3-4D19-A3A1-07A0FA62BF89--

--Apple-Mail=_F75EE1FF-5EEE-446A-AED6-09E50C3BEDF3
Content-Disposition: attachment; filename="smime.p7s"
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCCCZUw
ggShMIIESKADAgECAhMxAAAAIa0XYPGypwcKAAAAAAAhMAoGCCqGSM49BAMCMD8xITAfBgNVBAoT
GEFrYW1haSBUZWNobm9sb2dpZXMgSW5jLjEaMBgGA1UEAxMRQWthbWFpQ29ycFJvb3QtRzEwHhcN
MjQxMTIxMTgzNzUyWhcNMzQxMTIxMTg0NzUyWjA8MSEwHwYDVQQKExhBa2FtYWkgVGVjaG5vbG9n
aWVzIEluYy4xFzAVBgNVBAMTDkFrYW1haUNsaWVudENBMFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcD
QgAEjkdeMHsSTytADJ7eJ+O+5mpBfm9hVC6Cg9Wf+ER8HXid3E68IHjcCTNFSiezqYclAnIalS1I
cl6hRFZiacQkd6OCAyQwggMgMBIGCSsGAQQBgjcVAQQFAgMBAAEwIwYJKwYBBAGCNxUCBBYEFOa0
4dX2BYnqjkbEVEwLgf7BQJ7ZMB0GA1UdDgQWBBS2N+ieDVUAjPmykf1ahsljEXmtXDCBrwYDVR0g
BIGnMIGkMIGhBgsqAwSPTgEJCQgBATCBkTBYBggrBgEFBQcCAjBMHkoAQQBrAGEAbQBhAGkAIABD
AGUAcgB0AGkAZgBpAGMAYQB0AGUAIABQAHIAYQBjAHQAaQBjAGUAIABTAHQAYQB0AGUAbQBlAG4A
dDA1BggrBgEFBQcCARYpaHR0cDovL2FrYW1haWNybC5ha2FtYWkuY29tL0FrYW1haUNQUy5wZGYw
bAYDVR0lBGUwYwYIKwYBBQUHAwIGCCsGAQUFBwMEBgorBgEEAYI3FAICBgorBgEEAYI3CgMEBgor
BgEEAYI3CgMMBggrBgEFBQcDBwYIKwYBBQUHAwkGCSsGAQQBgjcVBQYKKwYBBAGCNxQCATAZBgkr
BgEEAYI3FAIEDB4KAFMAdQBiAEMAQTALBgNVHQ8EBAMCAYYwDwYDVR0TAQH/BAUwAwEB/zAfBgNV
HSMEGDAWgBStAYfq3FmusRM5lU0PV6Akhot7vTCBgAYDVR0fBHkwdzB1oHOgcYYxaHR0cDovL2Fr
YW1haWNybC5ha2FtYWkuY29tL0FrYW1haUNvcnBSb290LUcxLmNybIY8aHR0cDovL2FrYW1haWNy
bC5kZncwMS5jb3JwLmFrYW1haS5jb20vQWthbWFpQ29ycFJvb3QtRzEuY3JsMIHIBggrBgEFBQcB
AQSBuzCBuDA9BggrBgEFBQcwAoYxaHR0cDovL2FrYW1haWNybC5ha2FtYWkuY29tL0FrYW1haUNv
cnBSb290LUcxLmNydDBIBggrBgEFBQcwAoY8aHR0cDovL2FrYW1haWNybC5kZncwMS5jb3JwLmFr
YW1haS5jb20vQWthbWFpQ29ycFJvb3QtRzEuY3J0MC0GCCsGAQUFBzABhiFodHRwOi8vYWthbWFp
b2NzcC5ha2FtYWkuY29tL29jc3AwCgYIKoZIzj0EAwIDRwAwRAIgaUoJ7eBk/qNcBVTJW5NC4NsO
6j4/6zQoKeKgOpeiXQUCIGkbSN83n1mMURZIK92KFRtn2X1nrZ7rcNuAQD5bvH1bMIIE7DCCBJOg
AwIBAgITFwAMU562uWE8DUkR3gABAAxTnjAKBggqhkjOPQQDAjA8MSEwHwYDVQQKExhBa2FtYWkg
VGVjaG5vbG9naWVzIEluYy4xFzAVBgNVBAMTDkFrYW1haUNsaWVudENBMB4XDTI2MTExODE5MjIw
OFoXDTI3MDMxODE5MjIwOFowUDEZMBcGA1UECxMQTWFjQm9vayBQcm8tM1FIVDEQMA4GA1UEAxMH
bmh1ZHNvbjEhMB8GCSqGSIb3DQEJARYSbmh1ZHNvbkBha2FtYWkuY29tMIIBIjANBgkqhkiG9w0B
AQEFAAOCAQ8AMIIBCgKCAQEAwfzihKZpC0toXQWgFzLr3GoekG9bxMIH+hbOQL5oLwhCaLa7Nsmt
Wq81TNc8aqVo9fprmUIBfAw3cO51ZurvOG/2R+f40+KNTaQFckwcyi8iqqVwW7glJcfp1YiwJ7Oc
fPMMRJb17qu0wKwMdDtVBF5SSAFR8ac+RsySL9MT9k2qhS7WKuMnxxud/d2WHCwuSH/bZ9PZ5FPR
mqMbss/I7qi7EgoSr5jGr7clFpnDF8zLXa/UFf4V5bwDNPBCN/uzaF5wXdeFNiUvwZuqZRC6WC0x
xcY3I00OANvVfx28BFi9T8wQOBff9FkFu7AEWAECyJUfoJYrjRKP0QgQOYhXaQIDAQABo4ICkzCC
Ao8wCwYDVR0PBAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMCBggrBgEFBQcDBDAdBgNVHQ4EFgQU
WqsjTXAcFJkHBHUnzgcxUw6qbIkwbAYDVR0RBGUwY6AnBgorBgEEAYI3FAIDoBkMF25odWRzb25A
Y29ycC5ha2FtYWkuY29tgRJuaHVkc29uQGFrYW1haS5jb22CJGY5NjRhNjNhLTkyNzMtNDg1MS05
NDhjLWNiMTY5ZTUyOTBlMjAfBgNVHSMEGDAWgBS2N+ieDVUAjPmykf1ahsljEXmtXDCBgAYDVR0f
BHkwdzB1oHOgcYYxaHR0cDovL2FrYW1haWNybC5ha2FtYWkuY29tL0FrYW1haUNsaWVudENBKDEp
LmNybIY8aHR0cDovL2FrYW1haWNybC5kZncwMS5jb3JwLmFrYW1haS5jb20vQWthbWFpQ2xpZW50
Q0EoMSkuY3JsMIHIBggrBgEFBQcBAQSBuzCBuDA9BggrBgEFBQcwAoYxaHR0cDovL2FrYW1haWNy
bC5ha2FtYWkuY29tL0FrYW1haUNsaWVudENBKDEpLmNydDBIBggrBgEFBQcwAoY8aHR0cDovL2Fr
YW1haWNybC5kZncwMS5jb3JwLmFrYW1haS5jb20vQWthbWFpQ2xpZW50Q0EoMSkuY3J0MC0GCCsG
AQUFBzABhiFodHRwOi8vYWthbWFpb2NzcC5ha2FtYWkuY29tL29jc3AwPAYJKwYBBAGCNxUHBC8w
LQYlKwYBBAGCNxUIgs7lOoe41C2BhYsHouMhhtIPgUmD/MpPh7GUPwIBZAIBCTAnBgkrBgEEAYI3
FQoEGjAYMAoGCCsGAQUFBwMCMAoGCCsGAQUFBwMEMAoGCCqGSM49BAMCA0cAMEQCIFozaJS2Dgmm
boP7HNqwvtLPtgr1QHg8GxDL+3QdTvESAiBsS32fku0bSSKo7nqGqAu2zN7JDnt8MZMo2sykvDI0
xzGCArUwggKxAgEBMFMwPDEhMB8GA1UEChMYQWthbWFpIFRlY2hub2xvZ2llcyBJbmMuMRcwFQYD
VQQDEw5Ba2FtYWlDbGllbnRDQQITFwAMU562uWE8DUkR3gABAAxTnjANBglghkgBZQMEAgEFAKCC
ATMwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjAxMTMxMTIz
WjAvBgkqhkiG9w0BCQQxIgQgwPml2gCnHfWliEED8f64+ofMtCJEzbCiZ4CgHJfKgdUwYgYJKwYB
BAGCNxAEMVUwUzA8MSEwHwYDVQQKExhBa2FtYWkgVGVjaG5vbG9naWVzIEluYy4xFzAVBgNVBAMT
DkFrYW1haUNsaWVudENBAhMXAAxTnra5YTwNSRHeAAEADFOeMGQGCyqGSIb3DQEJEAILMVWgUzA8
MSEwHwYDVQQKExhBa2FtYWkgVGVjaG5vbG9naWVzIEluYy4xFzAVBgNVBAMTDkFrYW1haUNsaWVu
dENBAhMXAAxTnra5YTwNSRHeAAEADFOeMA0GCSqGSIb3DQEBCwUABIIBAAqbN6qRJcFgYxtYupML
1OvfEtyf50Y6SMPvYScYQsOdiusazieCldxiMZqvgtqy7OkssojeUjO+H+7Iy7cpZ0EhQMSv2UCL
+FoZGaEN1mk17ACy3fGeBVj4ZqEU1InNj6xTa+rY9QIg/L7N14XChNO7dWw7qN+cmnZbKEQ3LyU0
CEtIcvycMYxObbu+7LOgC2dOERFGXhgfrvn2JBJgemC1RquWCTm4ck7n0AucB0CeKFW5y8qiw0Y4
wPo8WKTLN6KuggCOHFKsxSuFh+oA53sHFOEeOW0iK/Z4JMPTU/28EPCzgrCrtCRAFDIam5UpS83+
JGFkIehgYQpU3ZazInoAAAAAAAA=

--Apple-Mail=_F75EE1FF-5EEE-446A-AED6-09E50C3BEDF3--
