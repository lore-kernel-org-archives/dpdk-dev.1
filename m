Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F13606A322
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 09:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=c8KVrT8c
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6CC55402DA;
	Mon,  7 Dec 2026 10:38:53 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id E1513402D6
 for <dev@dpdk.org>; Mon,  7 Dec 2026 10:38:51 +0100 (CET)
Received: from pps.filterd (m0409411.ppops.net [127.0.0.1])
 by m0409411.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6B6NqnNk4087157; Mon, 7 Dec 2026 09:38:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=apr2026.eng; bh=0X9T/dZBymghxTSlbSyr63
 xTswY2nJXyHWMX4Pi6EyY=; b=c8KVrT8cDRMuSmStWHCKzKx+RdtZ4OaJT8/l8j
 7oFh0wRBSVBOktMNPhwGlNGsdJ8llhkeqKX+6Y1NP+Npg85kI9TkCTA70rCmCMYS
 Yuzncj/TBoSvXhYBF898AzY5QpbFwMVccddvkCWHRE7ssMUxyfT11y5W0+uMfhsU
 XEAxpxRxkPIdQv9025etnI0lAjd7USqkxen250vpFgEv41RXrZsaHk2KyA+6856M
 rn3hts58Y2HA24zCpbQdeGY3UnUamR5OO59tfQRy4M9pva763jzawN/qF8NZOkVJ
 0iM7n6w0tta3C5mjLQS8e5JwmxzswzMRoTPyqFw4DzfD3Img==
Received: from prod-mail-ppoint8
 (a72-247-45-34.deploy.static.akamaitechnologies.com [72.247.45.34] (may be
 forged))
 by m0409411.ppops.net-00190b01. (PPS) with ESMTPS id 4jcvu4sfvr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 09:38:46 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint8.akamai.com [127.0.0.1])
 by prod-mail-ppoint8.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6B79SEh7025866; Mon, 7 Dec 2026 04:38:46 -0500
Received: from email.msg.corp.akamai.com ([172.27.50.220])
 by prod-mail-ppoint8.akamai.com (PPS) with ESMTPS id 4jcetxu6aa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 04:38:44 -0500 (EST)
Received: from ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) by
 ustx2ex-dag5mb3.msg.corp.akamai.com (172.27.50.220) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 01:38:44 -0800
Received: from ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) by
 ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 01:38:44 -0800
Received: from DM2PR04CU003.outbound.protection.outlook.com (72.247.45.132) by
 ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) with Microsoft
 SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56 via Frontend Transport; Mon, 7 Dec 2026 01:38:44 -0800
Received: from CH3PR17MB6963.namprd17.prod.outlook.com (2603:10b6:610:15e::15)
 by BLAPR17MB4210.namprd17.prod.outlook.com (2603:10b6:208:278::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:38:43 +0000
Received: from CH3PR17MB6963.namprd17.prod.outlook.com
 ([fe80::ece4:1073:97bd:4a29]) by CH3PR17MB6963.namprd17.prod.outlook.com
 ([fe80::ece4:1073:97bd:4a29%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:38:43 +0000
From: "Hudson, Nick" <nhudson@akamai.com>
To: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
CC: "dev@dpdk.org" <dev@dpdk.org>, Wathsala Vithanage
 <wathsala.vithanage@arm.com>, Konstantin Ananyev
 <konstantin.ananyev@huawei.com>, Marat Khalili <qm2k21@gmail.com>
Subject: Re: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
Thread-Topic: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
Thread-Index: AQHdgOiO5iJlS0t5JUOJAfyyCKKRULdIA7eAgAAlZICAB9XegIAAEsmAgAFJ3gA=
Date: Mon, 7 Dec 2026 09:38:42 +0000
Message-ID: <C1162BBF-D1C7-4012-8A9A-2C30A0B48947@akamai.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
 <20261130163306.11116-4-nhudson@akamai.com>
 <65025e7b-e69f-4483-93dd-3e689fc03554@yandex.ru>
 <75CA7358-FCC8-4B4D-8140-DE41791AFDBF@akamai.com>
 <029ce379-5c9f-4419-ae13-52b3ce90e463@yandex.ru>
 <3d2148b9-39b7-455d-aa6e-f9062fd7d05e@yandex.ru>
In-Reply-To: <3d2148b9-39b7-455d-aa6e-f9062fd7d05e@yandex.ru>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=akamai.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR17MB6963:EE_|BLAPR17MB4210:EE_
x-ms-office365-filtering-correlation-id: 9e180f78-5de5-4324-81cf-08df5445e1f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|6049299003|376014|366016|23010399003|1800799024|10070799003|5023799004|4143699003|6133799003|8096899003|3023799007|4053099003|4013099003|38070700021|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022113327099003|261022105027099003;
x-microsoft-antispam-message-info: wI/XrYe7a3wB18X3lCmhDmFe3KW/jGu5fddF40cFMpAM9zTKEJt52VRBHJMhLxpkvPkc5cvuTwSzkl3gUsH+J1pTbPMoKsQmbuxu4cJv53SxEQTeoWcdAhPD4gK83NfKH0iF/2JzBTxnizl4pZhDuatuWbKg6Zp3aPpu3qvL6Q1Lf+hiDKwLi4xlel0aqnOdcTf4mR2Qql1cD8QgxfLeryjxBcVkP+OmfCjKTgtr1ki8chO8zk2t8ZTuCJhDfKztxDB6VUAImhMLziYzuOm5g4VDWxBKL4SXo9/YKCPlmARkwKN/jnBlU7QkTiLHnI/uJXjcTS594oTJr0NM2stOTN3B0lQzhw/XDTD8tZT7BCQDc2fsGKMc6EmOiB1vnUxl1ojESq8tYv3AoShb/obDlq/YVQbowr/Kp4QJSe2FhF1JGcjUgBhXl8SW+XzOLz4yvsxnJ1g47nVNq/We/ppbWjOtdJ08Y5C8d2rKh0Y2y8U3ohXsrm6Ax0lJ1GMkWv/wtIt+Dl8z2wuRvuKaVHnc6fLzMn75yh81q+gpzaCR0QDro7cM8ZB7WEjZ1gR2c7mrU2pLVwCVaKoC2w+0ifCJazK0Us5u8kVEHusZjdyTkkH7wcrAu5dpXJ0eT34rBSZpcvIRV3g/QCiaHFbfcQ6x/X3/gwCKV5FQAm/osqYs57YeiqV4BmIs6Zp0bq/I+IUbktlaIH3E8YHXe0D7c1l8MjXBuGj9e2VQ/GHH0nvQpsw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR17MB6963.namprd17.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(6049299003)(376014)(366016)(23010399003)(1800799024)(10070799003)(5023799004)(4143699003)(6133799003)(8096899003)(3023799007)(4053099003)(4013099003)(38070700021)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022113327099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OGowekdvMXBXK0NQWmU3QW54cE5BTjdMOUZackhYbkhnZkxqNTdUV3NleWJn?=
 =?utf-8?B?ODgrcGdqQWZvMlp5aHpPcGFLL0NjOE1CanJxMDFYN1FVa3BsYVBJeGVoSnlw?=
 =?utf-8?B?ZnE0V3pvbkRQRzAwZ3ZISC9kU0huV0gydTgzcHdJVUJlMXlBeXdFSERRQjk1?=
 =?utf-8?B?dmFBTEs1TDdDZjFkUHBLYlorYk1CaG02NmVCWFZrRHloVUY3TzNiNEJKd0hN?=
 =?utf-8?B?dmVuRlNIdG90OTF0R3diNmphYTlEY3V0QnA5VFM4dXluY1dQOTdKRTdZVGxl?=
 =?utf-8?B?L0drd0Jodmttb2xRek80UFVuZlFpWTlvQzFnejMyUEkxckMveFpkV1lQdUcw?=
 =?utf-8?B?NEtSSERzRjFtQ3o4M29CNkIxNTI5MnU2NjIyQ2dYbEdtSWRlaG92dXR3bXkv?=
 =?utf-8?B?QjJwQmIrQ0dXQnllNUZMb3dLaHgzVDdYbUtsa2dUVHkyak9xUTlhSG9rbkQz?=
 =?utf-8?B?bFllZzJLRmpmOVlTQ0V6ckpYMEI3RlNuV1dENDkrZDdLdXJqcUJJai96Mm8x?=
 =?utf-8?B?bXYyVURPVnFHRzlNWC9jdHdpOUl4a0wwNVlOZUxLaFhXVkFlektnVmp2WWxy?=
 =?utf-8?B?Ym1mYW9sd3ZxdytqdEZmTW1BaFExbzd6Z0xjU1pqNWxhNVJZREdReTg4UitE?=
 =?utf-8?B?UnBISnR0Z0RDdnZ2Q2FlR3VmU044UXNCdzZodTV6SmxwNmNYcEJaN242dWdH?=
 =?utf-8?B?bU42Ylo5RytNQWhhMjRkamRYZ1VOTFNtQk1ZNURLUW91dnJxL2h3NjlRcGtj?=
 =?utf-8?B?NFA1QlRtcHZxZFNLQW03K0JNMEQxbm5HSUJzdTcxN0tvcHBjOEhSV3IxMGh3?=
 =?utf-8?B?WTV4RDlDenBhSDNqbFZZN2NrTlhoTVBpMVlPMmFSaDlGREIxT0VRRUtiTURS?=
 =?utf-8?B?WW5JbWdFcitRNFpxazEvcG90ZThHeUkwOVBiNXp4SEZOd0NDM1RGN2RSd2kx?=
 =?utf-8?B?c2NQWHFkcjNqczNDVC9BaFJubjRWYVVGYkJLZkFvTXJIWDlrNjV2T3Budy9u?=
 =?utf-8?B?SEp0cEhSWldEa2VSdWFQN1podEpXMUpjTTQvam5SUFEweFhNaWlDME5pOVNu?=
 =?utf-8?B?ZURLaGZZRHRFQVpnczBjY0VCMmFJYVl2ZG8rR3RBU0UxM2dVQ09IVFRiSjY5?=
 =?utf-8?B?SWV1U3ByejBzN0FIQmVMOFEyYnEycDFUMDVYVVc2TE5laGdQWmVvMThvVW1P?=
 =?utf-8?B?VWtFZ3NZOFdVM25oZ1dlUjZ0WkpVV2FMQnk2SFFzZW10bXpBTXN3dGJEdFJG?=
 =?utf-8?B?MzhrZ05KcmdDY0ZnTzRhOUNlRHJpOE8yRDY3cmZTSUE2TXVSTlFCRjN3VEZY?=
 =?utf-8?B?UGUvMXlpZ013bkk1MWd2VXUwWVJrMFVpRitZN2V1bXhwS0FYbm1WMjJGelFm?=
 =?utf-8?B?T0FPbVk0YjFlSG44OVJMQnVoTkZZTkd2VFdFaExkOUhSVkJOdURld3djSUxu?=
 =?utf-8?B?aVl3bWR5NXBaOXd3MUl0T2VBUnlpUmFzTVI2azd0eUFQUjJqaE5KNUNFSUVW?=
 =?utf-8?B?OHBQc3BCNkI4S1VSWmhMRFdTYndiODNHVEdnd1RRVlMwWjRua2EvOVpRcEtL?=
 =?utf-8?B?VHZqYlB3T1VINjQveE5Gb0lsNUZlRjJQTXVlckIvSnpxK2sxVHpNSzZ0WXlz?=
 =?utf-8?B?L2JQaUsxa1o4N2g4ODcrVTFUS1hQNWJNaXFtVExWSVRDaTJ3dUtnalcxdDhr?=
 =?utf-8?B?UVluK1NZL2Q4Z0lHb2VjY0RWUVE3bElaSCtablM3SHNjVjd5ZklmVVZSTHNy?=
 =?utf-8?B?eTVRZE1qaFhPWjlxM1ROV1RsUnVTSHhYcG5BSzQ5bWk2K1VnUi83MEl4bFI2?=
 =?utf-8?B?bmI5ZUlLbGs0N2FSYk1KUlV5QW9UQUlWVzk3ckVJRG1NNWdxZnRhVFpjem80?=
 =?utf-8?B?V1ZrUU5BbUdCNXlhUTQzaEhNb1YxMHgrQzgwaUJEeXRYZzdWenBNQnpRaE04?=
 =?utf-8?B?ZkJTMUNMVE1kdlNvTXlKVU55aGI3a3JDZjZxcUNvTXV3UWJzTHpJNHA5dXQ2?=
 =?utf-8?B?b0lpL1FpWVVYWmpic2V3MTdscW5EQ3p2alRPbElNc1pLYVJDYVUwNjhGc1VN?=
 =?utf-8?B?VC8rU1BJWFlhUHZ5TlN1dUlwd2svYTladkRBNXI2T05hRmVpT0JXWFZsandm?=
 =?utf-8?B?T0lWdEE4dldTTEpBMVpWVkMrWXNhSzIxWThHbk5PM0Npa09UQWFBQ3JqOGF6?=
 =?utf-8?B?N3A4Z3pXZnczTndWbHpFRzVzMWkydUc0K0ZSTnhmY0Q4bEdWRXI2cTNyTlNS?=
 =?utf-8?B?VFo2NDUrNHduR2VKTHhBSWp2L1pHUG1oVXNHYWNTSnJkMWkydFR0VlgxSGVG?=
 =?utf-8?B?aHRqMDdjdncvYTQyMGpkbkpsL3FUeDNxSThsUnhJYy82TjZZYjVEYzBtTVhY?=
 =?utf-8?Q?b+mE9HzL7i5b4QYLV5U9J0/Smy8WsY78qWtTUt7KyJLRU?=
x-ms-exchange-antispam-messagedata-1: PNzL2GwqR8JBsQ==
arc-seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n5NmgWuCa4FY16rkmwbSBOIhHBL++Ds5XEt4vEA8Y7sBr+g/K3ITIRBhdA3AwlhG2rq4fJjtC+wO6x7gttReoXzEj16lBXSOBTEr/rYTpb31iLzeOwPO8CG1Lp83YxESpsz8I0Daerbe/k0jvwA6eYOeJwVXLxtk0XlEi9PP+k2kazoycIaoSdgtYNt9VevFs58lf5OUr2qrIz5fwV+b/v1f7PCCwY+h9TdW8lhy0+JKJy/wnw8NLoZXWBI+5UY29XtQ3hnRHDRkWMyT3KrSZ21pv96Ct1QbfKP8kX+XjpFB6L6Xz1k7htDt3MCwe+A2bfGBhnEJm2DFcmjvuhkrVg==
arc-message-signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=anrbKoPBYfmUa58BhffL0eqY23Uh80+U35XYY/Y0joc=;
 b=KoBbXPDAlp/dzmtVUCfdJsWnxJS2i0e/xopdIeXNy2WmZpTGLhYqu5V+rpNShKpACqw5nx4rK0dXdPTLyLjYXGJzMqM+gh5+7xakEHMdUtORmWjA60qLw/qWxgPj5aaKD7uAdznP54GkxzHv4EoxKgJGwsMHVHGFjCEZbSUHpUS2hBvhe5tDhrHOnWUoqNCbw8dP0Z/DbJEbc2NYGLoMf5b/23754WIyHuFpayL0wRSQS7gjNCENXdiFCfAaAYGQBKsz74jsls6624nvWr7F6p055qMbuSgHhWSI1aMrtyvw8wAN+e5axhOvp5K1tBCk0bslQEnDhsEeu2nkUQgx7g==
arc-authentication-results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=akamai.com; dmarc=pass action=none header.from=akamai.com;
 dkim=pass header.d=akamai.com; arc=none
x-exchange-routingpolicychecked: Dt5CvQkpRrnx/oNLEkn+9QFjgkqbdpnMUQpkNJUtfNzW6jmmSPdUin3+zZyMMMJDWXeuwyBp1rq0MSA4+98I04zcZSi3o6qqAipei8o6zCJ7eQwV2IWBjvIUgTtJaGSUZ3368oC7qnVMYev4eyd0u2tuQwqCJQ02LJjysV8m9uPEfPG0LuIZIRsktnok6aSxsdm8Oru+CMu+/JY1AuqpsOqcYiqmqo9GqqnDab92UaVDE8tPXtSNy/fVpatYRe69GLAfSAhoBm0NjJWfYlvbR1DYVVol09VFaI2vm/Jfy6T25ilBtYzguvPaWNqXeVkbh+ZC3cq9XmzR+vDpZcsS+Q==
x-ms-exchange-crosstenant-authas: Internal
x-ms-exchange-crosstenant-authsource: CH3PR17MB6963.namprd17.prod.outlook.com
x-ms-exchange-crosstenant-network-message-id: 9e180f78-5de5-4324-81cf-08df5445e1f9
x-ms-exchange-crosstenant-originalarrivaltime: 07 Dec 2026 09:38:43.0021 (UTC)
x-ms-exchange-crosstenant-fromentityheader: Hosted
x-ms-exchange-crosstenant-id: 514876bd-5965-4b40-b0c8-e336cf72c743
x-ms-exchange-crosstenant-mailboxtype: HOSTED
x-ms-exchange-crosstenant-userprincipalname: TeVvvvocSb44ZsB/Ft5Bs3kb+ABgUAWcNVLDYKK8tFzaWLvGNlMIaZee94Kcp4rkMrG43umg96rHxxH/ef61Gw==
x-ms-exchange-transport-crosstenantheadersstamped: BLAPR17MB4210
Content-Type: multipart/signed;
 boundary="Apple-Mail=_663AB1B6-AF98-4DE4-AAB5-A24B83D58371";
 protocol="application/pkcs7-signature"; micalg=sha-256
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: akamai.com
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2612030000
 definitions=main-2612070027
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX7iRsrQFr6eXY
 0BkIgPFKYmd9XqxuKdUkDSaSXtj8rvB2OZCEsPrgSxF8gDhCoU7J2Nd3EnMo/aEj+Lye3xX8YYJ
 1D+NvEQZCdpruJHNoZU1uyQDCHe7vTKSW1XT53hDPRiLHcgIU/DQ79uPzmtWpNqeN+yn8O7RMvj
 j+DXDPgxPZOsRRhSNwYTfzyl2LhbtPFGozX8lqjagt/MqVOwRhCrXSCqOqgz95EmnDx+/ACSjz1
 LCPyP/jlrj6mZ1ygyN3fVpox++IHlibB5cbAnmYfR3PKgEvYirhvMoz86UG9FEKlMlWuo1A/tx4
 3Ouovfddes1Ic9Pd7Q+eFwhPLTonIwbpRIV4BL8x1uhvp+CfipR9n4SkNR0BQva5eatr0nv2h+N
 1z6T1dg716otdO3wr9UyYPRCmuOPJcMkQ6ki2aLzG43IECqrUKJsqZdw74lfdsyOZCUI10PqC9I
 4sHiD+qVgKBXIvkI2pA==
X-Proofpoint-ORIG-GUID: SHM0qz758PYcXGSyDSfgXw4liOKLqYT3
X-Authority-Analysis: v=2.4 cv=KZlHIgYD c=1 sm=1 tr=0 ts=6b167ea7 cx=c_pps
 a=YfDTZII5gR69fLX6qI1EXA==:117 a=YfDTZII5gR69fLX6qI1EXA==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22 a=XKgOefoLEnF0tNwW78TB:22
 a=vaJtXVxTAAAA:8 a=Rhf0O-n4p0d9nHp-IW8A:9 a=QEXdDO2ut3YA:10 a=X7Ea-ya5AAAA:8
 a=WcvMbRBp3zsXwUM8:21 a=_W_S_7VecoQA:10 a=5F651lYUgEVB9Q_AwqwA:9
 a=ZVk8-NSrHBgA:10 a=30ssDGKg3p0A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXzcsFMBwZ6CQK
 ttzOBNx0mhatJJcQ4Rg+nMfRNW6pqbMJBDU8ln1KqW17Utv3Y0YWQu8zmsmpursjab8L6sPlAVV
 Kq4YPlHbwR1s8j3cSykAd9bfVHgtdNg=
X-Proofpoint-GUID: SHM0qz758PYcXGSyDSfgXw4liOKLqYT3
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 spamscore=0 bulkscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Apple-Mail=_663AB1B6-AF98-4DE4-AAB5-A24B83D58371
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_E9AD1EF7-0CD4-4A9B-885B-DA08E1185225"


--Apple-Mail=_E9AD1EF7-0CD4-4A9B-885B-DA08E1185225
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On Dec 6, 2026, at 1:57=E2=80=AFPM, Konstantin Ananyev =
<konstantin.v.ananyev@yandex.ru> wrote:
>=20
>> Interesting, didn't know that.
>>=20
>> I wonder what would happen now if let say one part (let say native =
dpdk code)
>>=20
>> uses ldaddal, while bpf jit-ed code still uses old-fashioned =
(ldaxr/stlxr) loop?
>>=20
>> Trying to understand how severe is the problem with current =
implementation - =20
>>=20
>> would at least it still work correctly?
>>=20
> I meant for the same variable.
>=20
> According to AI - yes, it is safe...
>=20
> So the only drawback with current code is possible not optimal bpf =
jit-ed code for atomics, right?
>=20
Correct. As far as I=E2=80=99m aware, mixing LSE and LL/SC atomics on =
the same variable is not inherently a correctness problem, assuming =
compatible access sizes and ordering.

The bpf_jit_arm64.c change lets generic builds that don=E2=80=99t =
guarantee LSE at build time detect LSE support at runtime. The JIT then =
emits LSE instructions on capable CPUs and retains the existing LL/SC =
fallback otherwise.
>>>=20
>>> This series just extends that to the two places that bypass the
>>> compiler: the hand-written 128-bit CAS in EAL (patch 2) and the
>>> JIT-generated atomics here, same as the Linux kernel arm64 eBPF JIT
>>> does.
>>>=20
>>> LL/SC loops have no forward-progress guarantee under contention,
>>> which is one of the reasons -moutline-atomics became the default.


--Apple-Mail=_E9AD1EF7-0CD4-4A9B-885B-DA08E1185225
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dutf-8"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On Dec 6, 2026, at 1:57=E2=80=AFPM, Konstantin =
Ananyev &lt;konstantin.v.ananyev@yandex.ru&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><meta charset=3D"UTF-8"><div =
class=3D"Singleton"><blockquote type=3D"cite" =
cite=3D"mid:029ce379-5c9f-4419-ae13-52b3ce90e463@yandex.ru" =
style=3D"font-family: Helvetica; font-size: 12px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration-line: none; =
text-decoration-thickness: auto; text-decoration-style: =
solid;"><p>Interesting, didn't know that.</p><p>I wonder what would =
happen now if let say one part (let say native dpdk code)</p><p>uses =
ldaddal, while bpf jit-ed code still uses old-fashioned (ldaxr/stlxr) =
loop?</p><p>Trying to understand how severe is the problem with current =
implementation -&nbsp;&nbsp;</p><p>would at least it still work =
correctly?</p></blockquote><p style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 12px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration-line: none; =
text-decoration-thickness: auto; text-decoration-style: solid;">I meant =
for the same variable.</p><p style=3D"caret-color: rgb(0, 0, 0); =
font-family: Helvetica; font-size: 12px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration-line: none; =
text-decoration-thickness: auto; text-decoration-style: =
solid;">According to AI - yes, it is safe...</p><p style=3D"caret-color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration-line: none; =
text-decoration-thickness: auto; text-decoration-style: solid;">So the =
only drawback with current code is possible not optimal bpf jit-ed code =
for atomics, right?</p></div></div></blockquote><div><div>Correct. As =
far as I=E2=80=99m aware, mixing LSE and LL/SC atomics on the same =
variable is not inherently a correctness problem, assuming compatible =
access sizes and ordering.</div><div><br></div><div>The bpf_jit_arm64.c =
change lets generic builds that don=E2=80=99t guarantee LSE at build =
time detect LSE support at runtime. The JIT then emits LSE instructions =
on capable CPUs and retains the existing LL/SC fallback =
otherwise.</div></div></div><div><blockquote type=3D"cite"><div><div =
class=3D"Singleton"><blockquote type=3D"cite" =
cite=3D"mid:029ce379-5c9f-4419-ae13-52b3ce90e463@yandex.ru" =
style=3D"font-family: Helvetica; font-size: 12px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration-line: none; =
text-decoration-thickness: auto; text-decoration-style: =
solid;"><blockquote type=3D"cite" =
cite=3D"mid:75CA7358-FCC8-4B4D-8140-DE41791AFDBF@akamai.com"><div><div><di=
v><br></div><div>This series just extends that to the two places that =
bypass the</div><div>compiler: the hand-written 128-bit CAS in EAL =
(patch 2) and the</div><div>JIT-generated atomics here, same as the =
Linux kernel arm64 eBPF =
JIT</div><div>does.</div><div><br></div><div>LL/SC loops have no =
forward-progress guarantee under contention,</div><div>which is one of =
the reasons -moutline-atomics became the =
default.</div></div></div></blockquote></blockquote></div></div></blockquo=
te></div><br></body></html>=

--Apple-Mail=_E9AD1EF7-0CD4-4A9B-885B-DA08E1185225--

--Apple-Mail=_663AB1B6-AF98-4DE4-AAB5-A24B83D58371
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
ATMwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA3MDkzODMy
WjAvBgkqhkiG9w0BCQQxIgQgU/FDhqAyNGD+8LGwSoDGZY99Q8QJEGlI4lrPig8WK34wYgYJKwYB
BAGCNxAEMVUwUzA8MSEwHwYDVQQKExhBa2FtYWkgVGVjaG5vbG9naWVzIEluYy4xFzAVBgNVBAMT
DkFrYW1haUNsaWVudENBAhMXAAxTnra5YTwNSRHeAAEADFOeMGQGCyqGSIb3DQEJEAILMVWgUzA8
MSEwHwYDVQQKExhBa2FtYWkgVGVjaG5vbG9naWVzIEluYy4xFzAVBgNVBAMTDkFrYW1haUNsaWVu
dENBAhMXAAxTnra5YTwNSRHeAAEADFOeMA0GCSqGSIb3DQEBCwUABIIBAHC1KaYK2iop4y3oj99w
K/rSWQrWmDdoVFTmB1TXr7/JMsRdGzX8Emxx6Q5D2ihDp0VDjpJl35kcGlv72EhxyD3170HN/zc3
MgBbKIWaZPCWsFvDnTaTkKBzFj6jWb9J6HKmvnwgVhQjdRpGN7JpP4TS4OkeYGufWjXcDMQfHa/O
YgRB+Rq9FlA+iNY1sdQFycvnl3Qox/4z/iPZU9af7xe7ld0cNy4YiBqXHDE4QvZgVR3SyDbwJtMW
wiw8w0xB1/vM3/4M8hrvFjC5IePWNxSREY71Jl4o39VQqrliv0UY/Kn77Iq8PAlxXBmm4JKWgNHU
Dp49e3FXRHWweyvYn7kAAAAAAAA=

--Apple-Mail=_663AB1B6-AF98-4DE4-AAB5-A24B83D58371--
