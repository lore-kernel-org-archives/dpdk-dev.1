Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D25C606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 09:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=jGMtuuQm
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BA926402DA;
	Mon,  7 Dec 2026 10:15:55 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id E537B402D6
 for <dev@dpdk.org>; Mon,  7 Dec 2026 10:15:53 +0100 (CET)
Received: from pps.filterd (m0409410.ppops.net [127.0.0.1])
 by m0409410.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6B6LGKtV3591545; Mon, 7 Dec 2026 09:15:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=apr2026.eng; bh=j8RY7HOVsSurRLPEs5O6mx
 L2nMHkFnrgs15WY7ralY0=; b=jGMtuuQmL5SWaDDR9VJ+XF29C33G5nsOFRU9ri
 4Znj0Xx8ZL3IfYpkufblnCwIOs1XPkkktdtDak25SRb/6w1/rz17HEmTwSC+sUYy
 lnMBXcuLQrAgdFwAh+Gt8K0ITMmf+HviRk4uMtUSh9aI7hMQhfKFbj7sG0BYnVOs
 1cPDTSg82cumLgN2B6vktHIZa9c0boaXAYMt+TgTK3mJ/42unbxaj6PoWgZ/wCcI
 agtWVqTlXOojOnSQHr4/qx8e5XwPwrchOobh4slReEwksMvh+8pBi0/MY0z39Aup
 z1nOdFJbz+R/Bdcz776Zh2zvhQvbNLDHhcebWE48erHiU93w==
Received: from prod-mail-ppoint4
 (a72-247-45-32.deploy.static.akamaitechnologies.com [72.247.45.32] (may be
 forged))
 by m0409410.ppops.net-00190b01. (PPS) with ESMTPS id 4jcxd90dnm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 09:15:45 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint4.akamai.com [127.0.0.1])
 by prod-mail-ppoint4.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6B79DCKY012371; Mon, 7 Dec 2026 04:15:44 -0500
Received: from email.msg.corp.akamai.com ([172.27.50.221])
 by prod-mail-ppoint4.akamai.com (PPS) with ESMTPS id 4jcetxtscm-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 04:15:43 -0500 (EST)
Received: from ustx2ex-exedge3.msg.corp.akamai.com (172.27.50.214) by
 ustx2ex-dag5mb4.msg.corp.akamai.com (172.27.50.221) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 01:15:43 -0800
Received: from CH4PR07CU001.outbound.protection.outlook.com (72.247.45.132) by
 ustx2ex-exedge3.msg.corp.akamai.com (172.27.50.214) with Microsoft
 SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56 via Frontend Transport; Mon, 7 Dec 2026 03:15:43 -0600
Received: from CH3PR17MB6963.namprd17.prod.outlook.com (2603:10b6:610:15e::15)
 by SA5PR17MB7860.namprd17.prod.outlook.com (2603:10b6:806:478::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:15:40 +0000
Received: from CH3PR17MB6963.namprd17.prod.outlook.com
 ([fe80::ece4:1073:97bd:4a29]) by CH3PR17MB6963.namprd17.prod.outlook.com
 ([fe80::ece4:1073:97bd:4a29%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:15:40 +0000
From: "Hudson, Nick" <nhudson@akamai.com>
To: Marat Khalili <qm2k21@gmail.com>
CC: Wathsala Vithanage <wathsala.vithanage@arm.com>, Konstantin Ananyev
 <konstantin.ananyev@huawei.com>, "dev@dpdk.org" <dev@dpdk.org>
Subject: Re: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
Thread-Topic: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
Thread-Index: AQHdgOiO5iJlS0t5JUOJAfyyCKKRULdOy8cAgAKJagA=
Date: Mon, 7 Dec 2026 09:15:40 +0000
Message-ID: <A961878E-2D5C-4B2C-973A-C1B1DE9853DF@akamai.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
 <20261130163306.11116-4-nhudson@akamai.com>
 <7c1122a9-f985-4e22-9554-4d280bbf7983@gmail.com>
In-Reply-To: <7c1122a9-f985-4e22-9554-4d280bbf7983@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=akamai.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR17MB6963:EE_|SA5PR17MB7860:EE_
x-ms-office365-filtering-correlation-id: 9eead5e2-2240-47ff-3045-08df5442aa01
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|6049299003|1800799024|376014|5023799004|4143699003|6133799003|18002099003|22082099003|3023799007|4053099003|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: zY9euGoE0UdKzlhTcIdnnHPZdTFnTXKdWnf3hhU+etTSp8tWLTMTkWO9E4g7jbswabG2pLpA3H1RT7tXBYFG+ysGI13vwo2VwNJ8mmSQgkbwxuOlnbiC/kKJtSNwgIZ1mSBZhAIeD/6uAOFDr1+c+30QTHJEgDzr8cKtl1mn1gQ6wKhOrHUd1VTYWHjtBOX5+GGCwGvlWFzynCkPeczkp8E5ibtXlmYf9lTrxo8FTnqUDF6S6VipM9R0Kh/sbcbV7y78U26uOKessyY07/of+nIbs0Nl6omDxJMjCjz5Z0QGto9EB4tLjvxrN69yXQtLcM17DH5IdlD2Y+XOb1NNe/QXdUEY7s1GtLuWXhilSo5Zwj4S/YHQ6MiCppTPZYnGTEfkFidcdgeg9G0KzjEdlSeYyKytWMBjyqUxysUqKY6kXp1sUcsyjIEjnG3KpuRzBkjuMRd5SDzJQ/5vxWaTBF7hPpchsitE/K9BTR9Zk4c2YBA/29MmtqBMuTqhkrWippIDIyP0HWxAJUNPDGhpgAB8cCAZdBcf0Pl+FJeU5dmt02ksAbLBp9qrzeKuvPMZgswxaZyZmLFhhGmoNdTB5JLoB6S1NsEtJV3BIbZg0U6tWQmcbUcSjNHIG3f4ncnPT7uCgh9LFdYxv1WhsmzCPPuNS1Cd2ITldgRjiCTskm4GM9weRigKZ9ZZRpOeAoqCZZ/bFx6KNdBtS8KLuvcC7qBya8qQIgcodhXJumo3WyI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR17MB6963.namprd17.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(6049299003)(1800799024)(376014)(5023799004)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(4053099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MHhsNElNMG93MEF1MUxNZ1R3elZOL3RlWUxXZEgxQTJrNHNvQW1XUGVMeXFB?=
 =?utf-8?B?MVg4KzJ1dUJIMW1ETGgxNi9BdmxuOVdxOWNzUXdwMzlvNWpjZHJ2MDZCRzFu?=
 =?utf-8?B?UkJ3WkVzUTI0cVgrYjZIMXJNZFptdmphTytZaXVjUjN4NlhtRjJlQ080TUxm?=
 =?utf-8?B?dzJjeFpyZE5GbkFMRmdNcjB5cTVZSDE5UkhRd0NMSHBweHNjZlYvY0lyYllI?=
 =?utf-8?B?YTNwb3JLelpDaklxQWI3U3g3Y25lZGFrR3l1cTFiaW5OQUkyZUJnMGdYS2wz?=
 =?utf-8?B?SkE3NHFkZmR0Q0RMMGNvQm9OdzFHVUZXYjl3Q1BnRjhxVWxUNERPVi9xWWlP?=
 =?utf-8?B?Ti9DM2RaM0tBZWxmZjNQSFg3dXJIOENXQUFDMm1IK2RKVlRlUjZaQm1aYzN0?=
 =?utf-8?B?Sm5iZklKdmk0YS9RcStZeVV2YThUbDdCc3hTMVpnaC8zQUpzM2hGcWFqemZk?=
 =?utf-8?B?MVd5bXJMNm1qeTlXcCt1aFhvbFN2bTcwcjA5cGZ3ZjZORTFsVENWTFIyRVFK?=
 =?utf-8?B?Z2RQVjZOZE5PbzlSZE5OVWQyUDdod0NBQ2JzM1pwTjFJdVplQlhZZS93UVRN?=
 =?utf-8?B?bnhhclJObXl5dG9weDgreHgyWnU1cG9XS3Y4TWFmbHhEaVNXMUlLOG92b29l?=
 =?utf-8?B?YlRxZzl3OVltZ1RJMXlKYzdLQktTN3U3bjNVOXZMbmtrY01yU2NZVnlhU3hO?=
 =?utf-8?B?NjQ3ZGxoWVhKR3RDTmRoVmN3VGM2UDhlZ2E5amFBazFTeGQ4YXp4Q0F5ZndT?=
 =?utf-8?B?ZzNwM2dhcmJuQU0yQ1BCK2lYTzdDUm5ydldUMGpIU3VDUEEycTJwa0crTTJ0?=
 =?utf-8?B?UXcvK2drUmxBc0dORlVBUWkrcVJ4VnJFME5sYWFlS2xZYURXM3FUUmpVVDE4?=
 =?utf-8?B?cEpiRjZtcDVIOHBvM09abFhsYUJmWW5ZZFRzdndnUWRzdWFkU1E0aXJjcmFk?=
 =?utf-8?B?SWRhcW9Bb2FaL2FMWkhPbEtOcGZtMFBrdXBvV2Y0MG81SFpVL1dob1hXajZL?=
 =?utf-8?B?eFU5cGJOZys3Q2ZYRm5udDZ5ZURSK0k1Uy9DdnZaNnU3V24yTFlHTHV5RTVq?=
 =?utf-8?B?a1RWUzI1Vk5vbkFnS1c0blNtcXhJVU5pdm1hdm5nK1BrSmt0Umg4WmxWcWVQ?=
 =?utf-8?B?aUc5Mlp2QTFoZXNlbVZVbW5zaFBpL2hZZDArNXBsU09BeG96a1liUFhJK0cy?=
 =?utf-8?B?bzk1UVllQmloSUhCWEpUVUFmRlV3NkJNYXV2aEo5M2hQRHd2QnpzNVhpZXJr?=
 =?utf-8?B?RUNZOCszbmhsWUdqSGplZDdIQVZQd0VTSk1TY3pkeDBsaVYyQk1QTEdqNFBY?=
 =?utf-8?B?bFVGaDBnK3lCaE1Db1gyb0JtSXRYeUtyb1BOejI2L0JzZEJ4TTlaOU50eU4w?=
 =?utf-8?B?OER0UnRDYTZrK09DSlR1ZWovSElRV1FsdTRWMlNxZjNJV0E0RVg0cDNxaGxm?=
 =?utf-8?B?a2Z1N1phZ2xGdUpLVk9sZzZQQ3RCeGk5ZW4xTmVDS25JeEM5enFwcStKMjkv?=
 =?utf-8?B?S3dES2JwaGYwRE9oME5BbWI1UVRCWGZSVE9SbVJqa1RmYmRaeUNJclNJdFdv?=
 =?utf-8?B?dkxibmwwTkhyVjRVdmNhMzZIR09CL0N1Mm9NWTNWS0c4aWdUTlpzMEdHQVJs?=
 =?utf-8?B?MFlSVWkyVmN5MHNDTlpPOTFXNm8vUW1nbHBnczdMN1F6UzExaXJ4dXROaTZS?=
 =?utf-8?B?ZmdZQzZUQnByQ3cyMHdOY3F4UXlROW9kZ2xvckVqaXQ3Q0hoQkpJby9BOWZk?=
 =?utf-8?B?am1UWVJGZzBqMUJNZHNnMWc3M00yakgxVXhGWjlIN1BqcklxRmJjcGFUVlRm?=
 =?utf-8?B?Mk1JUWZZRWVVNStNc1Bia1crUlhiL0UrTFludVRxVUFIK0Izc2NnV0xVcERL?=
 =?utf-8?B?YjU1dUdBQ1g2blNpaUpqQ2NCTmhCL25Zd2V4RzdhSG01a09SRFJjUGNrWnlk?=
 =?utf-8?B?MDRnZVBKZmMwdXZsTEpEMzh1Q2xER0Z6cW9jcmRqaG44SDd1bnlTZ291RmZ3?=
 =?utf-8?B?MGR1N0NEZCtuOW5YYWpQT2htQzdON2tuc0RUMURwclNTMEJ0YThCNWoxcEdP?=
 =?utf-8?B?eWxmeWZwTmVOYy9IRHFtVXlQVnQyeUJ0dDJWblA0dXJsNnpoVHJhczJTaDd3?=
 =?utf-8?B?a0t1VkU5VnMxWVFGems4SmphTzB6ejV6RzRRcVhyYTNJbnJrb0loYTVJRXVL?=
 =?utf-8?B?R1UwQ0FjM1Q3TFZHdjZNdTFobTVHOGtKNVI2em16K3ZhY0VNNE53MHZXVlQ5?=
 =?utf-8?B?Q0NhRUZsV3ZrUWtYMFpLOEs4SE4yeUpiRHQrUjB6dHByeC9pcVhOQTF6UURY?=
 =?utf-8?B?RE93QlZDbW5wTWpuNUhqZWVKRHlISkpZQUluVnErVC94eGdxYkVKYlVmTVlr?=
 =?utf-8?Q?g1MI2Z1+dTerWC43juqxqnb04TgrTheVH9HjkGcpx+uGo?=
x-ms-exchange-antispam-messagedata-1: Q4Umb7Y36W3UYA==
arc-seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WeAGT7bj3QjyYjpWTjKniNrm5g88HoP3MZI/EqLaHtXHnY51lMh0L18OkqBcOYJijQJqu59zjYdtAOqa/hhs6c3NhOcFYGB16IbnPNbnz8caZrBe05C6J6d7EMc7BYKkVV2hwzV6Mm58kpii9nc9mTc/3waS+l9oVUY+62eHyOConiFgVw/PPfrINxKUGw+JNgSJizGZJ8n+bK+zOYXHeO9Exs6Q94Cqtc//kk5I6KhyYbUCUO6Uj9ALSyradMRRmxsQI/FDbengPhqzlFVS0/bUJ0YtNVKX18shUr+jCQnEgBT3HEC7BqbTfsUlb5BS6U9s5d+E9bazGVjGL25jQQ==
arc-message-signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f4N92hN8D25dbK6tgJjhB6QoWYQgeVpd1RQPVZ1F7t0=;
 b=DlbZgIzEsNNvqK7QZZUS2Ch5Xgas4LxSh/5LVwZofLknX54fZli/O2eyluBg8ypLab8tmw7n6CS06xDGZ8hmoDb4xKsgrtxtUwg/NxCNsgDi6qo9IgZ+VSOC2qkY0HGDkhAufiFFh1Oz4FPfXi0oMnR3Sn4EwZh1/hpdMB9BtzZTcFc2zjsCIzHCKRjm7XEUf6fq7rPbmZCEYcsqTw9yHOkkrTt3FzngvuT4Dbb85e/XeBGzyT5LnU4S+RplAAWzJMTOhyAmoKsJ5GS68gMq6gBDUuM9ot6zROSTRa6uGbcNGlIbQcLz7YLbrYl3ReBG3asEejHE8Zs8Q52KIbstng==
arc-authentication-results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=akamai.com; dmarc=pass action=none header.from=akamai.com;
 dkim=pass header.d=akamai.com; arc=none
x-exchange-routingpolicychecked: CDPb8jzWiXGQ4jiYMvYlCrCi6JrxC5g1SHXhfu7WqSZ7nXol1UmOPhx4WT+NQ+ij7eI63w2/IoAL6rWHD3SkffhqSTFpjEAXqnI8Uqc9jUoXtyBj48Iqny+YhW4/QFslXq2ayqxv68xFgZX2goiYNuoTj/tKHQ+mojMlVuJtSqP+qbEqqyvdvb3o4xhin+iNVxlSW4FoapHYxmpL9ABgkYoOKGBSij48vYabm7nU24dqDyHpJa/Js4TDleuMu05FNZUEZ014nk1S/QS8XibfTjvgsl+gP5+hZatvh6kq1dXJJLbZ98fe8iHpGf7tzGCMtX8EqzBG5QGg+0Tsf0bg0w==
x-ms-exchange-crosstenant-authas: Internal
x-ms-exchange-crosstenant-authsource: CH3PR17MB6963.namprd17.prod.outlook.com
x-ms-exchange-crosstenant-network-message-id: 9eead5e2-2240-47ff-3045-08df5442aa01
x-ms-exchange-crosstenant-originalarrivaltime: 07 Dec 2026 09:15:40.6615 (UTC)
x-ms-exchange-crosstenant-fromentityheader: Hosted
x-ms-exchange-crosstenant-id: 514876bd-5965-4b40-b0c8-e336cf72c743
x-ms-exchange-crosstenant-mailboxtype: HOSTED
x-ms-exchange-crosstenant-userprincipalname: LGs/uOR3D04FjACEOc1xvUJgBfGqZHioSBR2kPSWR5lHk8A1jjIKhIQ63zl1fPvfkOztEdsi9hJTngepNdnBtw==
x-ms-exchange-transport-crosstenantheadersstamped: SA5PR17MB7860
x-originatororg: akamai.com
Content-Type: multipart/signed;
 boundary="Apple-Mail=_E456116E-CB87-4792-B1B6-BDA064664D24";
 protocol="application/pkcs7-signature"; micalg=sha-256
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2612030000
 definitions=main-2612070026
X-Proofpoint-GUID: 0tBbuIbF1ro_vuDJ7dS4P_C9H-md1Y0z
X-Proofpoint-ORIG-GUID: 0tBbuIbF1ro_vuDJ7dS4P_C9H-md1Y0z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX8yCKSzbbxt/7
 6X8Is+/nYqK3vHGR1pxkUvxOmtyO6OeZ6586zdTP/1aqaOUqPcCMmUazy8wePIwwKGsKt7uuYxw
 cby56JHqkq0kLF175wrav7sSNf0G/gmfaV4vbDd6AW+zVjK6Or8Bhdu0vS41HpDYt4HEz3rPqgu
 +LZlmx9PzmHI/rcLlRzB7VEM7dR2Wqsz4vgzt46cK9hNCe+n7j30V941HDj3ikHtF+aXz2MNyWq
 4rJdPLXc4FqEeFOlzmXsm8xxZuhTOkHrLt6pDFdF1vp5MWSDic5YWAt1qfgPgo8FE8z27UNeGf0
 WSzSbe6uKwa1KzmGWnXYxWe5oPXQUm6BSN3MSsZrol6GxKgDCCvOZXvqtDRhq8IE7V0Mdr2H9gJ
 tYE90597f7N/rZWY4aEDWXcjabwNTVFyqF3WS3T+2FjBxx1HdDfCEtkUsaiA2lDz3dNexnvyCkn
 JGvQH0DzzyvuXoJ4CgA==
X-Authority-Analysis: v=2.4 cv=FZiiV5+6 c=1 sm=1 tr=0 ts=6b167942 cx=c_pps
 a=NaJOksh5yBwW9//Q5C/Ubg==:117 a=NaJOksh5yBwW9//Q5C/Ubg==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22 a=KDzEjHMMTas96-nIEKpj:22
 a=pGLkceISAAAA:8 a=X7Ea-ya5AAAA:8 a=rH5v5KzBMnw_VT6zHeAA:9 a=QEXdDO2ut3YA:10
 a=aUQEjLJJORIxqg3IqZUA:9 a=ZVk8-NSrHBgA:10 a=30ssDGKg3p0A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX1UrjmigZctNB
 I2v+1Otk/O2nc99k9zTZC4icVvdvOKF9Kx6JMCkIx6fiS+RTIh25kl0SoykD/JmioSqwqLfG2s0
 xqSL/ZE2Rgs2fwFbPnMSQRm9yPXgAIc=
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 impostorscore=0 adultscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Apple-Mail=_E456116E-CB87-4792-B1B6-BDA064664D24
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On Dec 5, 2026, at 6:31=E2=80=AFPM, Marat Khalili <qm2k21@gmail.com> =
wrote:
>=20
> !-------------------------------------------------------------------|
> This Message Is =46rom an Untrusted Sender
> You have not previously corresponded with this sender.
> |-------------------------------------------------------------------!
>=20
> On 30/11/2026 16:33, Nick Hudson wrote:
>> Use LSE instructions when __ARM_FEATURE_ATOMICS or
>> RTE_ARM_FEATURE_ATOMICS is defined. Otherwise, check runtime CPU =
flags
>> before selecting LSE instructions for JIT-generated code.
>>=20
>> Signed-off-by: Nick Hudson <nhudson@akamai.com>
>=20
> Hi, thank you for working on this. I can ack the code, but not the =
commit message or (missing) comments. The patch changes the current =
behaviour in a meaningful but counterintuitive way. Understanding it =
needs some analysis and may confuse some poor soul trying to figure out =
in the middle of the night why DPDK executes atomic instructions in the =
place it previously didn't.

I can improve the commit message in v2 - no problem.=20

To clarify the change does not make the JIT start generating atomic =
operations where it previously generated none.  The change selects LSE =
atomic instructions when the build guarantees LSE or runtime detection =
confirms support; otherwise, the existing LL/SC fallback remains.


> Firstly, it would be nice if commit message clearly stated the change =
in behaviour: generate JIT atomic instructions based on runtime =
detection even if RTE_ARM_FEATURE_ATOMICS is disabled.
>=20

> Secondly, it should explain the problem the patch is solving. =
Something along the lines of target alone being insufficient to =
guarantee the atomics availability for some values, LL/SC loops having =
forward-progress issues under contention, behaviour commonality with the =
rest of the platform (if it actually does the same already), yada yada. =
Short comment inside has_atomics would help too, maybe (not sure) even a =
release note. Searching mailing lists for answers should be the last =
resort IMO.
>=20

I=E2=80=99ll revise the commit message to better state the behavior =
change and motivation, and add a short comment explaining the runtime =
check.


> I would also love to know how practically relevant having atomic eBPF =
atomics in a armv8-a generic build is in 2027+, what prevents us from =
just building for armv8.1-a. I'm not claiming it's not relevant, just =
want to make sure it's not just a "nice to have" tweaking.

Keeping an armv8-a baseline matters for systems that lack LSE, such as =
Cortex-A72, while allowing the same generic build to use LSE on capable =
CPUs. Generic builds already use runtime selection for =
compiler-generated atomics; this brings the JIT=E2=80=99s hand-emitted =
sequences in line with that behavior. LSE atomics can improve =
performance, particularly under contention on systems with many CPUs.=

--Apple-Mail=_E456116E-CB87-4792-B1B6-BDA064664D24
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
ATMwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA3MDkxNTMw
WjAvBgkqhkiG9w0BCQQxIgQgU0ZrKs5H6xdBxi4sVlKx8lVnAmG/nNmaZltkwqSLRTMwYgYJKwYB
BAGCNxAEMVUwUzA8MSEwHwYDVQQKExhBa2FtYWkgVGVjaG5vbG9naWVzIEluYy4xFzAVBgNVBAMT
DkFrYW1haUNsaWVudENBAhMXAAxTnra5YTwNSRHeAAEADFOeMGQGCyqGSIb3DQEJEAILMVWgUzA8
MSEwHwYDVQQKExhBa2FtYWkgVGVjaG5vbG9naWVzIEluYy4xFzAVBgNVBAMTDkFrYW1haUNsaWVu
dENBAhMXAAxTnra5YTwNSRHeAAEADFOeMA0GCSqGSIb3DQEBCwUABIIBAExX2hAEAcQk+NqOiMwk
gmeZfLAmbbv4ELgRExRMg1tQSLAxTOj3MZu0DLkk9D/XRwxpiETrstcHmLPql85PVN2/1usXKp6k
gTieymO/II0elY1S7OWM3UkNG4TipQbAdOpbZ/WhO5RzzgiZsrlwxXUPd9mceBLVWwqGSPiilUUT
bRE8QgH4+tvGc5Jirv1NK7dP8AKNraXD4X7xVjI+nuXRZj7n4kdHDwN1fLOOexAjidbTlBedRjhx
vmVMYy54g6fS8eQIoDAD7mZQTFpOs1Q08fwgu3iW0TwnomVe8hij2ZjZUobXbXvwtdmSJgsOmF+z
QLPpHlFFfDy+BnTegS8AAAAAAAA=

--Apple-Mail=_E456116E-CB87-4792-B1B6-BDA064664D24--
