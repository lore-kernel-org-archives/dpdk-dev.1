Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98098606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=NK5scFmm
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 08CD0402E3;
	Tue,  8 Dec 2026 07:23:28 +0100 (CET)
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by mails.dpdk.org (Postfix) with ESMTPS id B8735402A3
 for <dev@dpdk.org>; Tue,  8 Dec 2026 07:23:26 +0100 (CET)
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B81GQ9n552260; Mon, 7 Dec 2026 22:23:21 -0800
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11020120.outbound.protection.outlook.com [52.101.85.120])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4je839h2cs-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 22:23:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YTJxBtCf6QWFaUkX5hrLwn9aaEG24ki2ZptoUTnzF4HtpRT6CFcBaSWTeEoPVElN3HnAtWECGin03i1VG+mR5Cs2BeVgDEkjuO4z7TjFURnm9NEDWPyfSKuOeq6GINUvk9C4Gg1BO6eULoCiwo2hR1xWoB2x33WGg2QqRl7hwc7jSYTEcVDXiIJHN758AQGEFoUiVY1gB1lslKFWU6Pt6G4cxZYwoNdxjkd+bfZGVlBX9MtBOdMNCHvMy2jU+fpLkILAODq1gElPkVnSPdwH9BuTtYCv2WGUaxxxJN8uA32hEQ6EElkvHWT1hLbKDrRj+w99PKYSB4I6T5J34n8uEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OiP6EHguW9D6iBdVz45GUKY5BWyNLWbNxWJNo1atf8U=;
 b=HNjxbwBht7gLNJwMJSDOZMZQHkifMRlXGw0UhX+5cl7b4XkaVCedcIhaRLcU1hZvSWy1rQBMZHhvFX0upY+96DkD8LFjO1gI2XxoZGVKjLuK4X6FBdMPZx4Wl0sI/enZfN3pFYww4vq1itPEGE5HHgbWYRQBj2F/QU9+RgrDcMpqvSZF9p/3dLq9Jjae6Y/oKibX90Q5uXI8SKU8S04BzLR9KLodL20BfzwROk0scE7T2ST4n5rshpvdPjLv2i5zBhbjmNAa4Uns3XQU41AmvVGrVCgC+ehMO5pXro390bPVXlwmq4L+W1qXNKy4wpZlmOvlWBxYVMc7DDhZXDPtKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=marvell.com; dmarc=pass action=none header.from=marvell.com;
 dkim=pass header.d=marvell.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OiP6EHguW9D6iBdVz45GUKY5BWyNLWbNxWJNo1atf8U=;
 b=NK5scFmmY/+d7oKeuZj8npKp7p6NvKAd+56bcF/vJe3Ni93PRehfJwTMq/Frr9kN268XRjSWvLoIJgY+8kIsWvs9ilqRgbd1wfA6/7f3o5Xii7b9TvLJC3OgZAhTcoQ6eMhbkIFPcMre8tYcL1pZdpIs0b/4uh7QToSvaW3e+zY=
Received: from CO1PR18MB4796.namprd18.prod.outlook.com (2603:10b6:303:ef::23)
 by SA3PR18MB976296.namprd18.prod.outlook.com (2603:10b6:806:58d::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:23:19 +0000
Received: from CO1PR18MB4796.namprd18.prod.outlook.com
 ([fe80::d463:1ace:3518:f3b7]) by CO1PR18MB4796.namprd18.prod.outlook.com
 ([fe80::d463:1ace:3518:f3b7%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 06:23:19 +0000
From: Ashwin Sekhar <asekhar@marvell.com>
To: Pavan Nikhilesh Bhagavatula <pbhagavatula@marvell.com>, Jerin Jacob
 <jerinj@marvell.com>, Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Bruce Richardson <bruce.richardson@intel.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, Pavan Nikhilesh Bhagavatula
 <pbhagavatula@marvell.com>
Subject: RE: [EXTERNAL] [PATCH] eal/arm: skip ISB for precise counter reads
 with ECV
Thread-Topic: [EXTERNAL] [PATCH] eal/arm: skip ISB for precise counter reads
 with ECV
Thread-Index: AQHde0cSux+klSJeOEyGIMItGDvtHrdSwmCg
Date: Tue, 8 Dec 2026 06:23:19 +0000
Message-ID: <CO1PR18MB4796B4ED9C4DD473BC84515BBF562@CO1PR18MB4796.namprd18.prod.outlook.com>
References: <20261123123429.31369-1-pbhagavatula@marvell.com>
In-Reply-To: <20261123123429.31369-1-pbhagavatula@marvell.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=marvell.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR18MB4796:EE_|SA3PR18MB976296:EE_
x-ms-office365-filtering-correlation-id: 38885f16-2bf4-4c36-cbdc-08df54f3c096
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|18002099003|22082099003|56012099006|10067099003|38070700021;
x-microsoft-antispam-message-info: 0DANbqxlfGWq2k3TP360g18ApdgBsgVg7rGYLqRuvvXpVUXyuVMK/H4ARUpMOLPVnPvKAWn3qPCifNHz17OxWR8iLOUaliL5Z/JDLN9wHn/jlkteMwrbP7TSLI0nO6CGhiL80+hw8iwMYtLkfDOOY3xnevSXaMiJUcZLnzt0sYgHJdaHYbFFSQ2p59EzHotumNivDuuUgAIdj+Z9IT5a6vKuadcNuJH3GDLRJAKaqTs4s4p4jRjyNtCULkKhyyZQjhRib+Ro2MMi3ANVgtAaRH8bey6G24zAEJVLryZjURmvSMKF0cxEluSIsOECL7gSky9RzUk+NN2esn6bPuziGDDmVT8K00dqtdB0M61hPS17rSl7Z/9fePsHK9uC0iSzbLItO47dzYyMSmy87ABWZBqHV+Nx1GcxLelqzQD78l91hnwe0IJcLBdrxxcq24lcZGtsPbRBOlAmC1HEf+oReRJXfXMWj5WouNJxwidyD3HqJwkTt4GUxigxtJFeXPNsRTobP/AjdukEa0YDyUk1lMPoz4WbakKsGocJPL1UTHcjsKFvC/0ZwkWjA7h5jyxqm8euQD4knO0iy5MqdNaIMVGZmP/M88XZQVslga54faQQgMrCP1mTJE8EudG+uQmIKVXUSSc4Axhf1Puj9YS+GVLrC90Twfe8iRXiyKHrg6+hyzWhXAuN8s4V1QS4I731S27KzXG/xDWE7/v4wYRX2aKAuw87GCTjGOn5YLXkr3M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR18MB4796.namprd18.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dGRiQTUyeUlyQWV1WGw0N2VPbVBIaG1GVlIyeERTYWxqa3dzN1ZrMzdpZGlI?=
 =?utf-8?B?d2hzVXpBalY3TmNxQ3ZqeXlrNnJiM1BWa0NTSHNNcjJIbEw4eG1LVnR4NDc5?=
 =?utf-8?B?dkYwa24wUldzRXVrczFFK3B3Q3FlQndVcU5XSDc4bWVjb2VqQWJqa3h4SytR?=
 =?utf-8?B?bUFWRUI4TkxlSEJZTFBXSXpPd1ZNYzVGNTN3RnJwQ2FlTmMyTC9DZHp1T0ww?=
 =?utf-8?B?aEY1REczK3c5bWExdG1WTkhSNUVLT1c1dk1GdTJ5Ky9HSHRCVGpaajg4NTVD?=
 =?utf-8?B?dWdjQmZ0ZytvRTgzT2xaMUVMOWlacGpSRmgwYXJGeDcxWDhPUWRPemxza2VM?=
 =?utf-8?B?ZFoyVkNaRWdIRGZmeEpEUVkzelhWRUVVV3BhQk45Wm13WTB3NlpuL1FKczAr?=
 =?utf-8?B?a2dObld6QUNiZUU0MklKcnRoREtKVzNZc1Ayb1FLQ05iY2lvWTgrUHFXcTdp?=
 =?utf-8?B?SWNsVm1wR2ZWeGRYT0FBQjV4MWI0SWFFOWtnaTVhQlkybGdQNVhRQkV2SXN0?=
 =?utf-8?B?a2VVZ3hGLy9OYlhjbmhVLzFCZk96WDdLNGtacGsraUUralhOSGN1OTE2SFFY?=
 =?utf-8?B?UG8rdEVybWdlVkpkbFkwazVwczJRZy9nVlZUa0xWSGU3aktwOU4vLzZnWENQ?=
 =?utf-8?B?TGcwSTI2UDVOTlNIQ25LSkVGVU0waktEeFRwcGQwemZkZ1VjQkE0S0lQNlpL?=
 =?utf-8?B?TzY0eGpHWlJQYlRXbEdTY2dZRDM5VVI2d0JHZHBkZnFMSVRHT2U2NEF3MWVz?=
 =?utf-8?B?eU1UMHR1VXc2RXJOT0VoK1BPSjgxN09NTzVIY2RQck0va0J4S0R3MkhrMFlZ?=
 =?utf-8?B?UjR0Um9Xd0hKemd5OEhjNEc0ei9rVlBqeUVJUG1KSzdlSUo0RzlFWGludzZG?=
 =?utf-8?B?V1ZzNHVjMGZEbE5vVWtQc0ljT01DQWthUTJCRXVSb2d2OHdVL3lqMkE1enhF?=
 =?utf-8?B?MFBUV09uYU9UQVBlaFA4UjU0amx1S2ZvLzE0T0FZTXJ5dkVSekdXV0ZNV0Zn?=
 =?utf-8?B?UGExay9GZzlMUzNvTjNNVTEraXRsaGJVVXR5UnVQNjJLQkt0SnRzK2pKYXJT?=
 =?utf-8?B?ZlJ1SnMrVlJETFAweEJibFJXQkdkN3hMeEZKVGk3YTFrMkVQMkpndHI5cEZr?=
 =?utf-8?B?S0dTWjEwWTFZY0U1ejdxUy93T05nT0x3dFZHK3BZUm5pVWswaXlVVnlGVnpv?=
 =?utf-8?B?WjVvb2JNb0VidkRLdnJaT01tcytnU0lROVBKYllFZjlKdUJjMnJCZ1o2SmxN?=
 =?utf-8?B?MGtlT0NsYy9FSCtrL05VMEI4eU82R1lEell3emxwZ1FEaGtOZUVBNHpCZDJK?=
 =?utf-8?B?Y2tYTVlDUGtNK2dKYXhBQ01Pdk05TllhUzByM1Rud1J3RDBzTTIyZm1MU25R?=
 =?utf-8?B?dE84U28zK29zdnF5SjVDSEZvMXJXQldNQjdZMVlYSHpkVzBaK2pLL3NZUXl2?=
 =?utf-8?B?d3dIL3JsMTU0UVR4RFZueitYTlpYMmZ3dnQ2TWZOSVZyY05qdEFpQ09aK1Zx?=
 =?utf-8?B?b2c0ZmpNclB1Q0xyQXBFVHlvRTNEUlRIbUtWMTFWemxLRWRPK09DVjVVUXRx?=
 =?utf-8?B?MjJUTEVQL2Qyai9zZFQwQjQ3WVFldzc3c3BldXJjMWRiU2tHcUZPUjNEWUF4?=
 =?utf-8?B?VjQvS3lyc3QreFNIbFRWbHVPYXU0OGZuRmNCSjVmdEdPVzFWV2xvNE5JdHRP?=
 =?utf-8?B?ZWhTbVdObG1ON3F6Um1RRmVwTXo4aU04YVB3RXpBemd3U0VQUGRJeisrR0Nr?=
 =?utf-8?B?anpHNEd6ZGFad1VMamN6RlVDcm9QN1ZPOXBPVjNTdnVNSVJDM3Q3UEVLRFRF?=
 =?utf-8?B?Ym9uUjhpdVB4TjBzWVpIY0JLYzU1VFpURVF5NlQ4ekY4TGlWRlJjU29iVWp5?=
 =?utf-8?B?QkdZZnA3NU9hZFIrK05ScTI1Zkg0VDB4SHZJb002WUQ0NjJRWkszVFV1Ni8x?=
 =?utf-8?B?c2ZlZFd5Qzd6KzBsb0RKYlRrVFo5eVU2QWEveUUyMU1FNVV3SlJrYWJpRnhM?=
 =?utf-8?B?UGY4ZFBDbUNxa3huZ0RHNTRpMldUVEkyNUZWVkY2TC9MUnNLTWFnV283V1RL?=
 =?utf-8?B?OEM5ODM3MTJCMFFZY0Q0cHlZYlRYOTVGU0tSS3pzVzQ2dDNndS80SHRmSWhZ?=
 =?utf-8?B?TWwzOWJORjFBdFE5QjlmV3VEa1VnaCtRNFlxNHF6MWdxc2FSRmtmZEYwTjNl?=
 =?utf-8?B?dGtaNXFHK0FXd3FCWE9SR0g5R0g0V0ZsUnM4RXdUWTFicGxNaXE5eitFNjJj?=
 =?utf-8?B?d1lQUTlQTnJaSUpUZ3FqcGZaNitKaTc5TEhOSDgyeTZva2VoTmJ6OElTZ0I5?=
 =?utf-8?Q?OshU8WkhJ5MGtbUWZj?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: k/rfMkNV0ejUbZstMA+Cy2/SGRhj+18XshSaQ5iGHeBGJU7mj77WcOotsMAD1nFiOsI4BU7hgfoDSDyTpjl2QBoNnzFejNRCdP/dHQ7WNbPjrWLuiL+s2v9Vf5IHxswqJkArw0ajh2DAqVEBKKVSJqUwboG/9jyIUjGEwu63S6PJhRKLYZGAgtnTHQ12cgUyjC2wioBiC6lUd2Lh8CSTpLMDx1Wn3G4ug/qUjPwTcOBKC7sdqche6zOvFVBoXYbPpTD/EqOpqna79rUu76cX4nApfUWff+vzLPFZoqazhUo78LeagEia4Zhh/ru9rtuzGNY5KalCmETgCqNct2G3UQ==
X-OriginatorOrg: marvell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR18MB4796.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38885f16-2bf4-4c36-cbdc-08df54f3c096
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:23:19.4296 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 70e1fb47-1155-421d-87fc-2e58f638b6e0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Gp7+u5RMKBwbjqUJ70bKD187CKwWggrzgzMZwdIuSjcocuzndqHRjOtXw9dW/07zg80sNWvFNBTrKJ8aiWotCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR18MB976296
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNCBTYWx0ZWRfXwuMs6YJ7RZiE
 eBDVHVgvj6iluGinwD2PSQ3N3aMK92n7gfzXwvctmdxD7Jxe4dOaQKzqQvP5dUOVWlvKcCO1YEN
 yvOGvHZGLaAlzhxuQgLhGp8eFGk+xI8=
X-Authority-Analysis: v=2.4 cv=fuJJ914f c=1 sm=1 tr=0 ts=6b17a259 cx=c_pps
 a=NZ0yFJJwKHxD90Bh/jZbXA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=-AAbraWEqlQA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8
 a=qYdws7VecPJMLTrF0EYA:9 a=QEXdDO2ut3YA:10 a=h4KV_7obaVgA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNCBTYWx0ZWRfXxK6odCBCRCYm
 tp8DK058qXNZpKIF1AfSN+595n33Xryo/wtRmncM/C40lSVhBrYDY6gR1bUL4CQLZgSA/ZikptK
 0J2fVY39f6KWbPvyjcbslFOlfd0QmKKmBDr5bkoxwStu8KgWgQzLHvjOjbctUNKRn579+XVZ5v3
 ZG0n6469qxkHizi1G//rCjSxZykh5xxAnIU5rUDKOIsox65wxJ6E5m8a0ikyYowNiMJieQ3WqqS
 xg/AOgsW7A9vY0ACUOQKXJgj30vBobPHNXQxwP0rIkgu4cNwRwxpc/o8YwD5ECamN4iLqgROEJJ
 qs3q/kj15bd2Ocx1U7hCLVpEpPXaKuQqZtOmgD0HGa90Dvyk27nXfMDYtDF47ourGRrGJlDxtmV
 d9DyXgngq8G/x5pL3lhjYRDoBtaHt4RzjciY49Jb1plWR6iicu5/PbeyYbVpxxAHs8/DsrOd4DB
 jklsaC77mO9J3V9OWRA==
X-Proofpoint-GUID: b1md5ahKie1y9yIIv4j1bK8_1i1EM9I1
X-Proofpoint-ORIG-GUID: b1md5ahKie1y9yIIv4j1bK8_1i1EM9I1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWNrZWQtYnk6IEFzaHdpbiBTZWtoYXIgVCBLIDxhc2VraGFyQG1hcnZlbGwuY29tPg0K
