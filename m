Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B3C606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VTdeLW7k
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A7EBE400EC;
	Mon, 14 Dec 2026 14:52:33 +0100 (CET)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012056.outbound.protection.outlook.com [40.107.209.56])
 by mails.dpdk.org (Postfix) with ESMTPS id 46F234027D
 for <dev@dpdk.org>; Thu, 10 Dec 2026 06:38:18 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e1QrYd+ZrZRAbQwvHLgFL8pqYpHPqoFQrrp5jle3TS2gxzs/aA6RIQUo/ysigXjA39MOm+HpXBGQjyVaHAPIHEEIzJ1PT7LcWCrrAEFCWfk2q5aPSa/WI7O+BIKIVFzE7cuxe1Dy0eQQisBDbCPSOwrizWMohRf8g+pLrc+LI8320bjBNKB8XeNH+c4qgNlORE+nxUqlpyBYAzFp50JMM0JAbdXAeuBOAkBL8/t52saojk6phPhqOvNqWaUBg1gmOWKsnRABbdYU76xAoH/itKtzdDyZ20WHLKieBIpht/ohCVFDkvrUhLv4GRufpRN+rjDDmWzRSw6UAtCyFfXvMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ivwbHHGzeRFjnNlLTW0xafSFbxmL7GBuSeK/l8vNqUw=;
 b=lSABEhJCa/pKmzLo8BG9rE0gS3gRRVGmzqhuTKB3Wpm7Y7dkXk04Zr4RO1SyPe2UzTFF/ZHVGL6PoWRivMemo4jCG5Ws5wpR3GPzJ4/HAd/Ri9KyeuOX3gYw/ChFDvCNZSARWbpvRjx30MUMnfgX18aPLlWUSBxB/nEamm99EALMxwT6bjn+vryh9kpW7GF7CcqWRFqxJvSgsd7rEP1yTnCk80Q+dXo7kpYm9o8T6Ii0Rd/1bUErcc99Yda8k542AkiMYAppwO2JYaCDy/yCrL/KjxnUKY2qsWguSLWgwBsXGJE9bM90PBKCbWbwdytC6GPl8lebogxp79+px8h6DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ivwbHHGzeRFjnNlLTW0xafSFbxmL7GBuSeK/l8vNqUw=;
 b=VTdeLW7kN9sF3OnbqfzdqK/GTwVA04OVJ2JBx/86FU+xk8qoWpfBOIXDR8Zs+BicHJK1RZBkLke6ai4FZR9cMs/+DkSNUqgWd0e/hcG7tQOptVZjF/3alb4MR/esH29ISpdI3itWsXEC4Nq1HaoAU/09hI39wai/cX7eZvVGTTE=
Received: from LV8PR12MB9181.namprd12.prod.outlook.com (2603:10b6:408:18d::13)
 by DM4PR12MB6591.namprd12.prod.outlook.com (2603:10b6:8:8e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:38:14 +0000
Received: from LV8PR12MB9181.namprd12.prod.outlook.com
 ([fe80::6bdc:e2a6:c11:e33d]) by LV8PR12MB9181.namprd12.prod.outlook.com
 ([fe80::6bdc:e2a6:c11:e33d%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:38:14 +0000
From: "P, Johnathen" <Johnathen.P@amd.com>
To: "dev@dpdk.org" <dev@dpdk.org>
CC: "kai.ji@intel.com" <kai.ji@intel.com>, "gakhil@marvell.com"
 <gakhil@marvell.com>
Subject: RE: [PERF] crypto/aesni_mb: throughput regression with IPsec-MB 3.0
Thread-Topic: [PERF] crypto/aesni_mb: throughput regression with IPsec-MB 3.0
Thread-Index: Ad2CR2kmWqzE6jbRSva/mQbuO9IRAgGIMLWw
Date: Thu, 10 Dec 2026 05:38:14 +0000
Message-ID: <LV8PR12MB91815163AEA604E14F6094FDF6542@LV8PR12MB9181.namprd12.prod.outlook.com>
References: <MW4PR12MB721322EA2FF251D79342EF81F64C2@MW4PR12MB7213.namprd12.prod.outlook.com>
In-Reply-To: <MW4PR12MB721322EA2FF251D79342EF81F64C2@MW4PR12MB7213.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-02T10:23:27.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV8PR12MB9181:EE_|DM4PR12MB6591:EE_
x-ms-office365-filtering-correlation-id: 31d2eca0-b945-4751-b503-08df567fc8e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|6049299003|1800799024|11063799006|6133799003|261021121427099003|8096899003|3023799007|13003099007|4013099003|4053099003|22082099003|18002099003|260925021911599003|260925021311599003|261102123227099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|38070700021|260925022911599003|10067099003;
x-microsoft-antispam-message-info: QupXqmazMPMjt0eLldQZXfT0F7Y846uEgKnWprVwpAS875+RgQFebO7Zjpe2p+F1FBk988XvqFsrHGs8PKSjN/j9pG/EpX5S654W8hLrlHHyxhMkhogz5ytdBS9tCD2ib6+F5xZNv/pO0iEuecLgF3QXlmZKrxF9JJC2Wv/Up2j/9pEv/VJv54xwrv84Fn9aUZPqwv7RTzvbJdcQD3ROwUDnyDN7zpdTWy/VydVxQ6JLXqNS+E1Hhzu64q1n9h8v2XcwHN9e48zfbHD37E7BA5uuvTkXpD+X9/8lhuiVXbNw/zI1f2wgtN3K5CoBBZTFxB23w7f3sSnokcBssLw0j4JO3RKPzloI9cDl9HG2e4nOyYi2bNT8i4TiDyLv/V2QK9kJ0Ldv52S0zgZ+RUTJ9IvI6k7sxFrqy0+mmLTK4fw6LmQt5YSXxYZEHDOsndPobkmZ1HCEVcxmtfHnozxbYNJgqNiDzfKmKaO/rwXl4Pn9ubX7PpbI18Vz1APUscwLvXYV2YUUmalcblfXkEXSdqGaeEQszDh7STrqgIpCHY74KtOMDmI5b7uMzmBGMADshwLsRGf4YbFhMYMoHGJocxcZly+BLxSlxaXN0+oMb+1KUeTdj2HJpDsAZ2MwlXud5HCymMOsjo7l2ZPdC5hXkZsAM1bPMJ9xXZEFdUam1vU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9181.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(6049299003)(1800799024)(11063799006)(6133799003)(261021121427099003)(8096899003)(3023799007)(13003099007)(4013099003)(4053099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(261102123227099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(38070700021)(260925022911599003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?pc4WXacEp2cJtK9r6S0WG+VFWAOMkIjzVhOUrCEZYrWNUMOu9VmUUbPgNTlL?=
 =?us-ascii?Q?osY9HUaIUy6oncmTOi78xMycyHSoJjaHUgMKK94NWxfhUrlkvJuGRagdeisM?=
 =?us-ascii?Q?fpEuAm87MS+dKp7BBMC20r3JNBJ7J1FGH/wqfqQLmjCaimJMJ3ZlQNJfQvjZ?=
 =?us-ascii?Q?WviVfLZAUv8+VVoRebzZ9eLFyuzAjfqJbvUDNBUvuNq6LTDUKJYUMYNA/iLk?=
 =?us-ascii?Q?8MSpCLQo308XWAIunuaoihEa5c1TLijAZa6+GxOWGAMfFbVT2wlmHmCkx42K?=
 =?us-ascii?Q?0B76C7RPzCdg6tLjEPST93mTCDA8rliaskXBZN0q/4N/F3JCOO3zQNKnXNIb?=
 =?us-ascii?Q?36OMRgK5+SnaF6uz0KqFcUYdBT29AXJ5E7W7YBnxvAYd5IBPhnb/RodXDz2n?=
 =?us-ascii?Q?MJULLxJyQr+qDXVZPNOHDJqhqQtYhodwn22YD7F8Z9JdqWeh88Wql1wN+5PO?=
 =?us-ascii?Q?8CAsdUI9j2ReFeXiaMInDKE3Cwi6Ds+3dY39q3NWxxh5/AKPe2JfRRy1Kgjb?=
 =?us-ascii?Q?IFr3dup+t2CkuE2PPNMqmYCPZ0gOSVvvuZHb/g2haY4JBA+GaZsabc5OAzJd?=
 =?us-ascii?Q?CVKeLlIgrxxGJiKAjSk81z0CrFXly/BlQ5G8GM3vG5q/LmUp4UVKd2ofFNJN?=
 =?us-ascii?Q?wU7AWmg2bAlu6lFcNsLvU0fa3f8oh7uclzdyONGhR/lcjIAZNZYjMrLE1cox?=
 =?us-ascii?Q?Q39UIwsaVqu2zucbemOPPpDGFEFLiGlJU5x+7Ho2SlIxs82aEc+MPt6WJicU?=
 =?us-ascii?Q?oBL+bRx0DfguvA86M6Jce1bjJQjFnmWPnwgVG7N79GGiVGoXIB/61sI2gxfp?=
 =?us-ascii?Q?waCPojerDSgVYYPxINqqO3ougDwmOG331RohBwBjtRcKrl/1bUgWq6HW51VK?=
 =?us-ascii?Q?Nn5N19rJKJZweYbkMicipxfLYADbI4NqWqHwhMbLRdUwP2kOHEzEmFa1v6I9?=
 =?us-ascii?Q?nE52PdcJ2p/29UrgDXlf90+L1EuifBhCHv9+kNcLxeMZ4oS866ynHrtq9vdZ?=
 =?us-ascii?Q?aC5QJ0gTkLzX5OrdxmBaLDjAWh1vXvvA7xYC1Z9deLq+zR/c4bxlb/qvmsI6?=
 =?us-ascii?Q?uwp+/rkdWWtElkSRVHs/XyaZxCFAL7UELAS0MQ1n5K1cpgIOiGNQW8wMthlC?=
 =?us-ascii?Q?yQDjhOKvTpPAPiKJqwVdncOpdTQllokucionSMz2tYUEy8HDvZ3i6jc8Lsui?=
 =?us-ascii?Q?8VBnl18hqT0gX2aVxMSIrs9dEAArJxEODEtBoQAwOrygeUhbXivYRum22tS8?=
 =?us-ascii?Q?bXI+W1iUa3orxA8lnVHHD7vyJzP7lVgvWVDsX9t/zZRTEd4OmhERaLE7rvle?=
 =?us-ascii?Q?FwWjWHKMgW97IQhQUcYHsptYF+2akoVnZNOXBYWaUTObgjMtGEmHJ88bp7jj?=
 =?us-ascii?Q?FizeUTPP1H4wAUGpw38vVPVMg5MoRgqOi5EhQ5ohMx8oMubnCw82zXMorF/I?=
 =?us-ascii?Q?WDqEJ1xw6/WHZWye+Q9XqkaTsYjx0iU7jxZuXFgJEI5VHAxcnvzQ5SGhAuHK?=
 =?us-ascii?Q?d7cKe4hEbQGvebiZO7KR8Q2CgJyLRl4pTDKO8hyzWct0MBvV6IqrP2XHtcdv?=
 =?us-ascii?Q?85iPfpKaQLjeCbsY+OETZO2fgPhu6nE0dQQFLtibbxGBScKwYJnxWxT3XgSQ?=
 =?us-ascii?Q?bMr0/m/5Vbv2ZzJzzclwaJyzwiL2jcBEHtWtzCzI8NvwdMRDZc9pSaUQr/HG?=
 =?us-ascii?Q?/GvKsq0H3LiOSNQ1BCpYt2VbQ5E=3D?=
Content-Type: multipart/related;
 boundary="_004_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_";
 type="multipart/alternative"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9181.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31d2eca0-b945-4751-b503-08df567fc8e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 05:38:14.0811 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1LJrAMZh+K4T8AsbUnYGMHrWKaV2q8gjpiRm1JRnUIAXxi7e9MSwRgc4E1MjsOe/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6591
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DC_PNG_UNO_LARGO,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_004_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_
Content-Type: multipart/alternative;
	boundary="_000_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_"

--_000_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

AMD General

Hi,

Adding the relevant Crypto/IPsec-MB maintainers for visibility on the perfo=
rmance regression reported below.

The investigation is being tracked in DPDK Bugzilla #2166<https://bugs.dpdk=
.org/show_bug.cgi?id=3D2166>.

We would appreciate your feedback.


Thanks & Regards,
Johnathen.P
Project Manager
Ph:+91 8056224784
[AMD logo]
Johnathen.P@amd.com<mailto:Johnathen.P@amd.com>


From: P, Johnathen
Sent: Wednesday, December 2, 2026 7:29 PM
To: 'dev@dpdk.org' <dev@dpdk.org>
Subject: [PERF] crypto/aesni_mb: throughput regression with IPsec-MB 3.0

Hello,

During performance validation of DPDK 26.11-RC3, we observed a reproducible=
 throughput regression in the crypto_aesni_mb PMD when it is built against =
Intel IPsec Multi-Buffer 3.0.

The issue was reproduced on both AMD EPYC and Intel Xeon platforms. This in=
dicates that the behaviour is not specific to one CPU vendor or platform.

Summary


  *   DPDK 26.11 with IPsec-MB 2.0/2.0.1 performs close to our established =
baseline.
  *   With the DPDK version and test configuration held constant, changing =
to IPsec-MB 3.0 results in lower throughput.
  *   The regression is most visible at small buffer sizes, especially 64 b=
ytes.
  *   The impact reduces as the buffer size increases.
  *   The behaviour is reproducible across multiple runs and several AES-CB=
C and AES-CTR workloads.
  *   We did not observe failed enqueue or dequeue operations or functional=
 failures.

In the representative 64-byte cases examined, the throughput reduction was =
approximately 4% to 7%, depending on the processor and workload. Some confi=
gurations in the broader validation matrix showed larger deviations.

Initial profiling indicates that most of the additional cost is in the DPDK=
 PMD dequeue job-setup path, particularly around set_mb_job_params(). The I=
Psec-MB crypto execution itself accounts for a smaller part of the measured=
 increase.

We have not yet determined whether the appropriate fix belongs in the DPDK =
PMD implementation, the IPsec-MB 3.0 integration interface, compiler-sensit=
ive code organization, or a combination of these.

Interim recommendation

Users who depend on crypto_aesni_mb performance, particularly for small-buf=
fer AES workloads, may want to evaluate IPsec-MB 3.0 against their workload=
s before upgrading. Where IPsec-MB 3.0 functionality is not required, retai=
ning IPsec-MB 2.0/2.0.1 may be a temporary workaround.

We can provide the exact reproduction commands, software revisions, compile=
r configuration, and representative performance and profiling data to the r=
elevant maintainers.

A DPDK Bugzilla issue has been opened to track the investigation and suppor=
ting results: Bug 2166<https://bugs.dpdk.org/show_bug.cgi?id=3D2166>.

Has anyone else observed similar behavior with DPDK 26.11 and IPsec-MB 3.0?

Thanks & Regards,
Johnathen.P
Project Manager
Ph:+91 8056224784
[AMD logo]
Johnathen.P@amd.com<mailto:Johnathen.P@amd.com>



--_000_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}
o\:* {behavior:url(#default#VML);}
w\:* {behavior:url(#default#VML);}
.shape {behavior:url(#default#VML);}
</style><![endif]--><style><!--
/* Font Definitions */
@font-face
	{font-family:Wingdings;
	panose-1:5 0 0 0 0 0 0 0 0 0;}
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Aptos;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;
	mso-ligatures:standardcontextual;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#467886;
	text-decoration:underline;}
span.EmailStyle19
	{mso-style-type:personal-reply;
	font-family:"Aptos",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
/* List Definitions */
@list l0
	{mso-list-id:1185442979;
	mso-list-template-ids:-761889606;}
@list l0:level1
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level2
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:1.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level3
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:1.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level4
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:2.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level5
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:2.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level6
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:3.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level7
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:3.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level8
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:4.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l0:level9
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:4.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l1
	{mso-list-id:1465149916;
	mso-list-template-ids:-448465274;}
@list l1:level1
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Symbol;}
@list l1:level2
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:1.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:"Courier New";
	mso-bidi-font-family:"Times New Roman";}
@list l1:level3
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:1.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Wingdings;}
@list l1:level4
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:2.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Wingdings;}
@list l1:level5
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:2.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Wingdings;}
@list l1:level6
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:3.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Wingdings;}
@list l1:level7
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:3.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Wingdings;}
@list l1:level8
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:4.0in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Wingdings;}
@list l1:level9
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:4.5in;
	mso-level-number-position:left;
	text-indent:-.25in;
	mso-ansi-font-size:10.0pt;
	font-family:Wingdings;}
ol
	{margin-bottom:0in;}
ul
	{margin-bottom:0in;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#467886" vlink=3D"#96607D" style=3D"word-wrap:=
break-word">
<p style=3D"font-family:Calibri;font-size:10pt;color:#0000FF;margin:5pt;fon=
t-style:normal;font-weight:normal;text-decoration:none;" align=3D"Left">
AMD General<br>
</p>
<br>
<div>
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Hi,<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Adding the relevant Crypto/IPse=
c-MB maintainers for visibility on the performance regression reported belo=
w.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">The investigation is being trac=
ked in <a href=3D"https://bugs.dpdk.org/show_bug.cgi?id=3D2166" target=3D"_=
blank">
DPDK Bugzilla #2166</a>.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">We would appreciate your feedba=
ck.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<div>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:#242424">Thanks &amp; Regards,</s=
pan></b><b><span style=3D"font-family:&quot;Calibri&quot;,sans-serif"><o:p>=
</o:p></span></b></p>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:black">Johnathen.P</span></b><spa=
n style=3D"font-family:&quot;Calibri&quot;,sans-serif"><o:p></o:p></span></=
p>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:#242424">Project Manager</span></=
b><span style=3D"font-family:&quot;Calibri&quot;,sans-serif"><o:p></o:p></s=
pan></p>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:#242424">Ph:+91 8056224784<o:p></=
o:p></span></b></p>
<p class=3D"MsoNormal" style=3D"background:white"><span style=3D"font-famil=
y:&quot;Calibri&quot;,sans-serif;color:black;mso-ligatures:none"><img borde=
r=3D"0" width=3D"66" height=3D"36" style=3D"width:.6833in;height:.375in" id=
=3D"Picture_x0020_1406476466" src=3D"cid:image001.png@01DD8896.BE332E00" al=
t=3D"AMD logo"></span><span style=3D"font-family:&quot;Calibri&quot;,sans-s=
erif"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><b><span style=3D"font-family:&quot;Calibri&quot;,sa=
ns-serif;color:#242424"><a href=3D"mailto:Johnathen.P@amd.com">Johnathen.P@=
amd.com</a></span></b><o:p></o:p></p>
<p class=3D"MsoNormal" style=3D"background:white"><span style=3D"font-famil=
y:&quot;Calibri&quot;,sans-serif"><o:p>&nbsp;</o:p></span></p>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<div>
<div style=3D"border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0in =
0in 0in">
<p class=3D"MsoNormal"><b><span style=3D"font-size:11.0pt;font-family:&quot=
;Calibri&quot;,sans-serif;mso-ligatures:none">From:</span></b><span style=
=3D"font-size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;mso-ligatur=
es:none"> P, Johnathen
<br>
<b>Sent:</b> Wednesday, December 2, 2026 7:29 PM<br>
<b>To:</b> 'dev@dpdk.org' &lt;dev@dpdk.org&gt;<br>
<b>Subject:</b> [PERF] crypto/aesni_mb: throughput regression with IPsec-MB=
 3.0<o:p></o:p></span></p>
</div>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Hello,<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">During performance validation o=
f DPDK 26.11-RC3, we observed a reproducible throughput regression in the c=
rypto_aesni_mb PMD when it is built against Intel IPsec Multi-Buffer 3.0.<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">The issue was reproduced on bot=
h AMD EPYC and Intel Xeon platforms. This indicates that the behaviour is n=
ot specific to one CPU vendor or platform.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><b><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></b>=
</p>
<p class=3D"MsoNormal"><b><span lang=3D"EN-IN">Summary<o:p></o:p></span></b=
></p>
<p class=3D"MsoNormal"><b><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></b>=
</p>
<ul style=3D"margin-top:0in" type=3D"disc">
<li class=3D"MsoNormal" style=3D"mso-list:l1 level1 lfo3"><span lang=3D"EN-=
IN">DPDK 26.11 with IPsec-MB 2.0/2.0.1 performs close to our established ba=
seline.<o:p></o:p></span></li><li class=3D"MsoNormal" style=3D"mso-list:l1 =
level1 lfo3"><span lang=3D"EN-IN">With the DPDK version and test configurat=
ion held constant, changing to IPsec-MB 3.0 results in lower throughput.<o:=
p></o:p></span></li><li class=3D"MsoNormal" style=3D"mso-list:l1 level1 lfo=
3"><span lang=3D"EN-IN">The regression is most visible at small buffer size=
s, especially 64 bytes.&nbsp;<o:p></o:p></span></li><li class=3D"MsoNormal"=
 style=3D"mso-list:l1 level1 lfo3"><span lang=3D"EN-IN">The impact reduces =
as the buffer size increases.<o:p></o:p></span></li><li class=3D"MsoNormal"=
 style=3D"mso-list:l1 level1 lfo3"><span lang=3D"EN-IN">The behaviour is re=
producible across multiple runs and several AES-CBC and AES-CTR workloads.<=
o:p></o:p></span></li><li class=3D"MsoNormal" style=3D"mso-list:l1 level1 l=
fo3"><span lang=3D"EN-IN">We did not observe failed enqueue or dequeue oper=
ations or functional failures.<o:p></o:p></span></li></ul>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">In the representative 64-byte c=
ases examined, the throughput reduction was approximately 4% to 7%, dependi=
ng on the processor and workload. Some configurations in the broader valida=
tion matrix showed larger deviations.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Initial profiling indicates tha=
t most of the additional cost is in the DPDK PMD dequeue job-setup path, pa=
rticularly around set_mb_job_params(). The IPsec-MB crypto execution itself=
 accounts for a smaller part of the
 measured increase.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">We have not yet determined whet=
her the appropriate fix belongs in the DPDK PMD implementation, the IPsec-M=
B 3.0 integration interface, compiler-sensitive code organization, or a com=
bination of these.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><b>Interim recommendation<o:p></o:p></b></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Users who depend on crypto_aesni_mb performance, par=
ticularly for small-buffer AES workloads, may want to evaluate IPsec-MB 3.0=
 against their workloads before upgrading. Where IPsec-MB 3.0 functionality=
 is not required, retaining IPsec-MB
 2.0/2.0.1 may be a temporary workaround.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">We can provide the exact reproduction commands, soft=
ware revisions, compiler configuration, and representative performance and =
profiling data to the relevant maintainers.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">A DPDK Bugzilla issue has been opened to track the i=
nvestigation and supporting results:
<a href=3D"https://bugs.dpdk.org/show_bug.cgi?id=3D2166" target=3D"_blank" =
title=3D"https://bugs.dpdk.org/show_bug.cgi?id=3D2166">
Bug 2166</a>.<span lang=3D"EN-IN"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Has anyone else observed similar behavior with DPDK =
26.11 and IPsec-MB 3.0?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:#242424">Thanks &amp; Regards,</s=
pan></b><b><span style=3D"font-family:&quot;Calibri&quot;,sans-serif"><o:p>=
</o:p></span></b></p>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:black">Johnathen.P</span></b><spa=
n style=3D"font-family:&quot;Calibri&quot;,sans-serif"><o:p></o:p></span></=
p>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:#242424">Project Manager</span></=
b><span style=3D"font-family:&quot;Calibri&quot;,sans-serif"><o:p></o:p></s=
pan></p>
<p class=3D"MsoNormal" style=3D"background:white"><b><span style=3D"font-fa=
mily:&quot;Calibri&quot;,sans-serif;color:#242424">Ph:+91 8056224784<o:p></=
o:p></span></b></p>
<p class=3D"MsoNormal" style=3D"background:white"><span style=3D"font-famil=
y:&quot;Calibri&quot;,sans-serif;color:black;mso-ligatures:none"><img borde=
r=3D"0" width=3D"66" height=3D"36" style=3D"width:.6833in;height:.375in" id=
=3D"Picture_x0020_1" src=3D"cid:image001.png@01DD8896.BE332E00" alt=3D"AMD =
logo"></span><span style=3D"font-family:&quot;Calibri&quot;,sans-serif"><o:=
p></o:p></span></p>
<p class=3D"MsoNormal"><b><span style=3D"font-family:&quot;Calibri&quot;,sa=
ns-serif;color:#242424"><a href=3D"mailto:Johnathen.P@amd.com">Johnathen.P@=
amd.com</a></span></b><o:p></o:p></p>
<p class=3D"MsoNormal" style=3D"background:white"><span style=3D"font-famil=
y:&quot;Calibri&quot;,sans-serif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</div>
</body>
</html>

--_000_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_--

--_004_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_
Content-Type: image/png; name="image001.png"
Content-Description: image001.png
Content-Disposition: inline; filename="image001.png"; size=11284;
	creation-date="Thu, 10 Dec 2026 05:38:13 GMT";
	modification-date="Thu, 10 Dec 2026 05:38:13 GMT"
Content-ID: <image001.png@01DD8896.BE332E00>
Content-Transfer-Encoding: base64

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

--_004_LV8PR12MB91815163AEA604E14F6094FDF6542LV8PR12MB9181namp_--
