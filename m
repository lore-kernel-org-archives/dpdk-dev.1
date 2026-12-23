Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2901C606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 18:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLQ02MQC
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 793CF40241;
	Wed, 23 Dec 2026 19:36:07 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 6D1D54018A;
 Wed, 23 Dec 2026 19:36:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798050966; x=1829586966;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=+OqQZ+2ZpO33mGzjyRznv2Zl5gWirlHLD32I82TonSQ=;
 b=WLQ02MQC4YO2ILoamOJPYPoHb5rJ3kxSn9jikFMOuuGzShFyy9sjWq5M
 Knm45BlRdD+8Jm8uAlPYVyKAqkgyJfz0THk/oEKy7Lqgji2hV5WCiuejn
 QYTApZqRLzwEEqWmkseC/IY61FquKwYbvtSwjlZuGb9PIksTEIfVZBQZ1
 6QogEJsdST53hmpRuMadVFWqMuodvIcqepUEhiOUPZjgSAajtLzfSJtwz
 5YXH1yt2fe7MpmeM9SEHQRdz4QhQHow1PdSswla6RMcmG5nrCiXXnWLug
 39ZKXt3ITLbeOyXps5y08dvkhVC9y3Cw1wyAfE4m36Rufh63CpEQDEMz0 g==;
X-CSE-ConnectionGUID: B9ZEqLbYQVaKvRlVs8Ping==
X-CSE-MsgGUID: w1V54tEHRTasbzF/zqRlgw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7170640"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7170640"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 10:36:03 -0800
X-CSE-ConnectionGUID: DHPcNRV4SBSGyez582CuKA==
X-CSE-MsgGUID: 6Z+TukIYTQmWK51Iv5LgpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19659804"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 10:36:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:36:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 10:36:03 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.8) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:36:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tjb4YeSBK1YXVmjOSODOuMIw2TABwIOiLtnM2TFMsAWmp7k47fW5R9R+NlhRqiBJP88wCY4IJ9GtVPQXGlfeQsnBJ+K31Vtj3X+6kS189pgTpJh1zADQK48cDAOmJG9tXEYOI/N+Ze6+j08pnZVKsNfbda8IyvxTt6XKvM8BjV+cCiS0reSw1UE7LIcsg+ye3uc+msfHLBp6CUbFWkTxOyiM+quLpwnLPWte0ty+u4AZdk0V+TRghtguPomJlBo3h3+UvxpczNtIXjS7LVJDndU/Zr3EH26YKiESCKo4xa4mfzsrSJ2STyuz3WW/hzkP8y5ulVrI1fNkjEhQzNqSIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+OqQZ+2ZpO33mGzjyRznv2Zl5gWirlHLD32I82TonSQ=;
 b=fEAVJS/iWZ+0qPhY+qxKcbecPmN60oKqkVBAK4aeJJcS8IUfd725MP813FvTKHSmrpukB+iFArwCpy9SbqFfSRo9nGvW1IZmacyyEcCqqr1gCLRJN6exNuw+JXpSk75zRLlWFZwi07chGEVQBJfJXVBAimpG/cSC8FCgpzNhpJtDp1w8vf6Bi12vTBBAO/QNAzQuFLrBRcAbXNQ4DMJVvk+iweP6BActrE3bQjxLBEylkBarhT9UYkbZmCXAyplzqJdOOtU52efkz/SVcmLVXG65FiCqmZ75vwOIHbOzPBsUddFUvO1jrN3RNDA7bViq000z87QE4oa8SRu0+udSeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB7934.namprd11.prod.outlook.com (2603:10b6:208:40d::12)
 by LV2PR11MB121525.namprd11.prod.outlook.com (2603:10b6:408:423::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 18:36:01 +0000
Received: from IA0PR11MB7934.namprd11.prod.outlook.com
 ([fe80::314c:10b9:e5d4:1bda]) by IA0PR11MB7934.namprd11.prod.outlook.com
 ([fe80::314c:10b9:e5d4:1bda%5]) with mapi id 15.21.0731.005; Wed, 23 Dec 2026
 18:36:01 +0000
From: "Medvedkin, Vladimir" <vladimir.medvedkin@intel.com>
To: Robert Sanford <rsanford2@gmail.com>, "dev@dpdk.org" <dev@dpdk.org>
CC: "maxime@leroys.fr" <maxime@leroys.fr>, Robert Sanford
 <rsanford@akamai.com>, "stable@dpdk.org" <stable@dpdk.org>
Subject: RE: [PATCH v2] fib6: fix tbl8 over-reservation for sibling prefixes
Thread-Topic: [PATCH v2] fib6: fix tbl8 over-reservation for sibling prefixes
Thread-Index: AQHdgoCcFUW+it+l9EWnhgWbPjCrRbdrE5pA
Date: Wed, 23 Dec 2026 18:36:01 +0000
Message-ID: <IA0PR11MB793494A731FD3C22D913F6869627A@IA0PR11MB7934.namprd11.prod.outlook.com>
References: <20261201231324.722109-1-rsanford2@gmail.com>
 <20261202171335.1251416-1-rsanford2@gmail.com>
In-Reply-To: <20261202171335.1251416-1-rsanford2@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB7934:EE_|LV2PR11MB121525:EE_
x-ms-office365-filtering-correlation-id: 8226e2c4-a52b-4846-5c79-08df6123982a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|38070700021|10067099003|260925021311599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|260925021911599003|261102130727099003|260925022911599003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: zvzH5Nz//zWeFPoV1XUr2VbDA4VPKO+9KtPbEUtNjsoF+C4fRIpX6XOmdcLpxRWJtDBBz/zYs6wJajxikdMhNLH9Iqa4Ut+7htAeMzsSWYXua9SXKjRMh30Zy0CgQvzQdSIuT/IhnXY9ys+L8UsD6NYUEPSCEY8XLYBeS1Z//spsD0/ZquFT7dm1IgEIBO5/TasFkVsJl7IRWN/Zh4Fee0H2BB5uMBn8vEPba0sSNJoltlMlHnq5pkMYlsa1L0pEsw37sDXwOI/Pxd08l1/mWrlTCG2hHdJd3TCP+JTWBu4Tp+W94gMxkWN+tSjHAw/RmYFXvatT+r/odKKtNGJYe34btoC1CK/dZQA7+dhfjTbf51ne5AfskqXskplpxY/0pW1pYu8tKSQ35pC6MDmWJLc8yzmgRjvPoqOz9ZKoR7Zk1gsO/4SJskhswXObQmsHuSL/vsC3Dc3FCj1dvlZDFat7se38JP6rn9JD/aTBpySDJzvBbHZckmxvXmGPGkHyyjSKygGcOssiAZklcH9DH2+3RRYTuqm2sr0IWGI1/bLD9E8m0Zm/clSvoS/dcsRfTxwME3TzdlnYqwz/7XXgZQja+QMGP0IIbxtVydTYSQM/VUZCYkL1/ABuW3B7ars6rSObBDDv8ns2QirMPSF+eBuaS3/jub169HJF9DGL32KQk8q2z+ig/PbaLpko4zk+OP/oPr+ayEmZkNgEiVJ63SAHLzYfFnOhSUhQDVVSr6M=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7934.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(260925021311599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(260925021911599003)(261102130727099003)(260925022911599003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6Kng7H0FH0yPtH7sDBHA1dlLrIWy6jHJKCsnfLTKt1/nCDOoSEqviA01pJFv?=
 =?us-ascii?Q?yRG14Rsc8HPt4yrkY2mss4PVN1W4WUAe1blKyHKuFr0ZEoKr/mlEaXuLNtq5?=
 =?us-ascii?Q?bp6WVqaPjbM8xZxjLtCtweoEwFoN14lYOYcZFEmvNn6eJuHshVtztb12Er5Q?=
 =?us-ascii?Q?c8WExOrBS33rugKOORnA7OFGHseuz1ruvJG8flQp0Xd5aBAUqPSmGXNxuubJ?=
 =?us-ascii?Q?fkRFi+DIfmD0+jXvkaauRGGopbp5e/a8QdV0SsunylZAP2MoVSOSJvtsZPci?=
 =?us-ascii?Q?PJe230sXJtVSftMxpbRBP5c42naZzzXYv2+ajRaMrN2M5oA4wpphxSm9ExZj?=
 =?us-ascii?Q?sO/uzTa7svOUa1jRWlh26gmhLyt29aezCeFqWdk7p4B3Eak4ObY3rdyHB1uW?=
 =?us-ascii?Q?fXWc/weFsHirM7pq0EmUbWjzRGc0+ybHtQZo1TYR0Zql0HNR+iu9zJrIbSgo?=
 =?us-ascii?Q?w3t9NxgtMfWfzBrUTg9sgltSqZ4T2mGApeAPNMf4Rwo9bA5qxixRGcK95v+c?=
 =?us-ascii?Q?UMWr7MMtIrb4xRA1U+XFZIBe8D50qDhjBYbcHdHARKUhFQnQcnV+5LlyUQBl?=
 =?us-ascii?Q?W9tm4f+C/nBsNxW9tQBT3tG5XkID+N+Sk3tHv5yUkfmtBnvT27ocMQ+Z6i68?=
 =?us-ascii?Q?ARJHUSaZKNyVzFc20qxOISiiYQ9pWtVjQZYy11z1/OrBM7XI/KYJwWoEByBF?=
 =?us-ascii?Q?QJVJGs3qS7c5BNtMChAYIV9NJ2MrgK2c9hUf6XCfn9zQAy5rsewYdv65E+fo?=
 =?us-ascii?Q?yghk1PYD4nKRfocphsieVg1sVB7GYUGlSGcyYIFacmEAKTuKEaoZJvnUHwhi?=
 =?us-ascii?Q?TjL8S1Xjzj8DpD5O4OQYdCfyu/RfwkTCuzEq2fge+hQYsFVdGft5eMTu9sSZ?=
 =?us-ascii?Q?5/H9svUOJHb0TwWpfkXC3etwlha1F6lt2tL283Vf8McjR/4+RIWB7orgBvZk?=
 =?us-ascii?Q?5hz5K0YHYmBehcCZIUSK+OSErkmU1X1+QiL+cmQz2eLYsDYbr9M76gIGPvZF?=
 =?us-ascii?Q?LmyOnEkFtmyx2h7cm5yWoRgB8WfLSuJcGtLot54u/nUT1XLUMz7wvQa0kA58?=
 =?us-ascii?Q?kUkkR4EEm68X0fKbxj95wj8bnGVvptxdv05MnnzXG3MqT6KjkbGeud2JR7ad?=
 =?us-ascii?Q?p1g0YsFRJMYPew49Kb8XZ8O83bT8o7AErrxQbKaaY58z5cbn0qUbwT4eCaAL?=
 =?us-ascii?Q?FZmRGAtBrYQhtB1uSCmR8aNgGbSpW9St8PvvUEhnPj4ZCeZOUQDdNQXXKLeE?=
 =?us-ascii?Q?1ZMvPrkw8cZaosy2uq4SdpYVUpWywDaBZEDu1WbfZecRBirxMDjLZ8mLoNsh?=
 =?us-ascii?Q?jH6eckEc4hBVHm+1/eDil70cKLtM03a9LFy/clzcuf94O4CcbuJMp692UUCg?=
 =?us-ascii?Q?cZKvb1y0G3PAt8ETfpV590iZY6C9B6yiIC+pyf/NYt4LYamOii//uTDJuzkP?=
 =?us-ascii?Q?lb0dndb2x/y7GuJgNli+W4I44fWkRmmdrquhu6Cc6A/M7iWanKG3I59NrleZ?=
 =?us-ascii?Q?KnrKIo+rUS08RnqxP3GZz7uH2fRNf9qH8Qc59tfozSv5subZnYI3machD5A9?=
 =?us-ascii?Q?xQdJbbQ4W3gw4xanZVa5Gj6UeBf+d3Hiyclij67KZPwTl1dm0dxdpx/VKyUM?=
 =?us-ascii?Q?b1qxgavXgGO7aDjRMQetavDlm1J36igCS1GL7fEN3ozEDtzeqQy8McqwlhLE?=
 =?us-ascii?Q?1RvZ2yUxSU927lAjJwQW7QieyKJwJjAa2osPoBaA8tmdfpFlNsoD6wqjZvXN?=
 =?us-ascii?Q?fL/j9e0mIA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fVB7cnIBMZDTywN+v0kZQq8lq2oVh08axjxRmMK/uTF1R7lsEsApb76PvZDC2I50QzHFNv4Ib2syL/NVlJEuw7VmgNKpD7JAEeWjI9w+u8t9JLNLogKgBiBzijVTBRbCZo4urAnT+fmuZi38v66bJlqOhHZei00K6MITwogiRe70cjEL2vd22vPbBlu85we5gcGHKjxVNxQ9D3i4jFlKxpCi66twoZDK6j0rVj0BVnTZOzt1lRSO6NMH4NjPjqMHMBSd8KNEA79rrTGIBCwbNK/maQPNnqfdJU6S5fskbzRC/910ZU5dIJiWot6NeMdo2YGDzx+vkyf+HVtN6JAG0g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7934.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8226e2c4-a52b-4846-5c79-08df6123982a
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 18:36:01.3544 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tFYoAZFdzs/HZWmC+CRevmOq8l8FtLVcoEzDmnI0TUNns+htkxRAn+mg6pJXMS3AsVKRbv4gGuRMyamMbPW/trmnMIPT/mU2WK17Lyk+TN0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB121525
X-OriginatorOrg: intel.com
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked-by: Vladimir Medvedkin <vladimir.medvedkin@intel.com>

-----Original Message-----
From: Robert Sanford <rsanford2@gmail.com>=20
Sent: Wednesday, December 2, 2026 5:14 PM
To: dev@dpdk.org
Cc: Medvedkin, Vladimir <vladimir.medvedkin@intel.com>; maxime@leroys.fr; R=
obert Sanford <rsanford@akamai.com>; stable@dpdk.org
Subject: [PATCH v2] fib6: fix tbl8 over-reservation for sibling prefixes

From: Robert Sanford <rsanford@akamai.com>

count_empty_levels() treats the tbl8 levels from RTE_ALIGN_CEIL(parent dept=
h, 8) to RTE_ALIGN_CEIL(depth, 8) as the node's own. When the parent depth =
is a multiple of 8 and the node has a sibling, the sibling already occupies=
 the level at the parent depth, and the node counts it again. Each such ADD=
 reserves one tbl8 group too many, so ADD fails with -ENOSPC while groups a=
re still free.

For example, 2001:db8:aa00::/48 and 2001:db8:aa80::/48 sit below a /40 bran=
ch node and use three tbl8 groups, but four are reserved. On a real table o=
f 921,787 IPv6 prefixes, 1,553,579 groups were reserved for
1,495,269 used.

Skip the level at the parent depth when the node has a sibling. DEL runs th=
e same count before it removes the node, so ADD and DEL stay balanced.

Fixes: 7ff51847e270 ("fib6: fix tbl8 reservation drift in trie")
Cc: stable@dpdk.org

Signed-off-by: Robert Sanford <rsanford@akamai.com>
Reviewed-by: Maxime Leroy <maxime@leroys.fr>
Tested-by: Maxime Leroy <maxime@leroys.fr>
---
v2:
- In each test, re-add the route set after the last DEL, so a DEL that
  frees fewer groups than ADD reserved makes the test fail.
- Note that the /40 and the left /48 share an address on purpose.

 app/test/test_fib6.c    | 149 ++++++++++++++++++++++++++++++++++++++++
 lib/fib/trie.c          |   7 ++
 lib/rib/rib6_internal.h |   4 ++
 lib/rib/rte_rib6.c      |   9 +++
 4 files changed, 169 insertions(+)

diff --git a/app/test/test_fib6.c b/app/test/test_fib6.c index 7204047941..=
2a085e3231 100644
--- a/app/test/test_fib6.c
+++ b/app/test/test_fib6.c
@@ -31,6 +31,9 @@ static int32_t test_drift_compression(void);  static int3=
2_t test_drift_multilevel(void);  static int32_t test_drift_stress(void);  =
static int32_t test_drift_tight_pool(void);
+static int32_t test_sibling_branch(void); static int32_t=20
+test_sibling_tbl24(void); static int32_t test_sibling_route(void);
 static int32_t test_tbl8_install_peak(void);  static int32_t test_tbl8_ins=
tall_peak_dq(void);  static int32_t test_tbl8_dq_modify(void); @@ -1034,6 +=
1037,149 @@ test_drift_tight_pool(void)
 	return TEST_SUCCESS;
 }
=20
+/*
+ * Two /48 siblings that differ in bit 41 sit below a /40 branch node=20
+and
+ * share the tbl8 groups for bits 25-32, 33-40 and 41-48: three in all.=20
+The
+ * second /48 must not reserve the /40 level again.
+ */
+static int32_t
+test_sibling_branch(void)
+{
+	struct rte_fib6_conf config =3D { 0 };
+	struct rte_fib6 *fib;
+	struct rte_ipv6_addr left =3D RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, 0, 0, 0,=
 0);
+	struct rte_ipv6_addr right =3D RTE_IPV6(0x2001, 0xdb8, 0xaa80, 0, 0, 0, 0=
, 0);
+	int ret;
+
+	config.max_routes =3D 16;
+	config.rib_ext_sz =3D 0;
+	config.default_nh =3D 0;
+	config.type =3D RTE_FIB6_TRIE;
+	config.trie.nh_sz =3D RTE_FIB6_TRIE_4B;
+	config.trie.num_tbl8 =3D 3;
+
+	fib =3D rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
+	RTE_TEST_ASSERT(fib !=3D NULL, "Failed to create FIB\n");
+
+	ret =3D rte_fib6_add(fib, &left, 48, 1);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "ADD left /48 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_add(fib, &right, 48, 2);
+	RTE_TEST_ASSERT(ret =3D=3D 0,
+		"ADD right /48 spuriously failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &left, 48);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /48 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_add(fib, &left, 48, 1);
+	RTE_TEST_ASSERT(ret =3D=3D 0,
+		"Re-ADD left /48 spuriously failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &right, 48);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL right /48 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &left, 48);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /48 failed (ret=3D%d)\n", ret);
+
+	/* DEL must free every group ADD reserved: the set fits again. */
+	ret =3D rte_fib6_add(fib, &left, 48, 1);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "Re-ADD left /48 failed (ret=3D%d)\n", ret)=
;
+	ret =3D rte_fib6_add(fib, &right, 48, 2);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "Re-ADD right /48 failed (ret=3D%d)\n", ret=
);
+
+	rte_fib6_free(fib);
+	return TEST_SUCCESS;
+}
+
+/*
+ * Two /32 siblings that differ in bit 25 sit below a /24 branch node=20
+and
+ * share the one tbl8 group for bits 25-32.
+ */
+static int32_t
+test_sibling_tbl24(void)
+{
+	struct rte_fib6_conf config =3D { 0 };
+	struct rte_fib6 *fib;
+	struct rte_ipv6_addr left =3D RTE_IPV6(0x2001, 0x0d00, 0, 0, 0, 0, 0, 0);
+	struct rte_ipv6_addr right =3D RTE_IPV6(0x2001, 0x0d80, 0, 0, 0, 0, 0, 0)=
;
+	int ret;
+
+	config.max_routes =3D 16;
+	config.rib_ext_sz =3D 0;
+	config.default_nh =3D 0;
+	config.type =3D RTE_FIB6_TRIE;
+	config.trie.nh_sz =3D RTE_FIB6_TRIE_4B;
+	config.trie.num_tbl8 =3D 1;
+
+	fib =3D rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
+	RTE_TEST_ASSERT(fib !=3D NULL, "Failed to create FIB\n");
+
+	ret =3D rte_fib6_add(fib, &left, 32, 1);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "ADD left /32 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_add(fib, &right, 32, 2);
+	RTE_TEST_ASSERT(ret =3D=3D 0,
+		"ADD right /32 spuriously failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &left, 32);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /32 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &right, 32);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL right /32 failed (ret=3D%d)\n", ret);
+
+	/* DEL must free every group ADD reserved: the set fits again. */
+	ret =3D rte_fib6_add(fib, &left, 32, 1);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "Re-ADD left /32 failed (ret=3D%d)\n", ret)=
;
+	ret =3D rte_fib6_add(fib, &right, 32, 2);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "Re-ADD right /32 failed (ret=3D%d)\n", ret=
);
+
+	rte_fib6_free(fib);
+	return TEST_SUCCESS;
+}
+
+/*
+ * A /40 route with two /48 children that differ in bit 41: the=20
+children share
+ * the tbl8 group for bits 41-48 below the /40, three groups in all.
+ */
+static int32_t
+test_sibling_route(void)
+{
+	struct rte_fib6_conf config =3D { 0 };
+	struct rte_fib6 *fib;
+	/* The /40 and the left /48 have the same address on purpose. */
+	struct rte_ipv6_addr parent =3D RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, 0, 0, =
0, 0);
+	struct rte_ipv6_addr left =3D RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, 0, 0, 0,=
 0);
+	struct rte_ipv6_addr right =3D RTE_IPV6(0x2001, 0xdb8, 0xaa80, 0, 0, 0, 0=
, 0);
+	int ret;
+
+	config.max_routes =3D 16;
+	config.rib_ext_sz =3D 0;
+	config.default_nh =3D 0;
+	config.type =3D RTE_FIB6_TRIE;
+	config.trie.nh_sz =3D RTE_FIB6_TRIE_4B;
+	config.trie.num_tbl8 =3D 3;
+
+	fib =3D rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
+	RTE_TEST_ASSERT(fib !=3D NULL, "Failed to create FIB\n");
+
+	ret =3D rte_fib6_add(fib, &parent, 40, 1);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "ADD /40 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_add(fib, &left, 48, 2);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "ADD left /48 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_add(fib, &right, 48, 3);
+	RTE_TEST_ASSERT(ret =3D=3D 0,
+		"ADD right /48 spuriously failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &left, 48);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /48 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &right, 48);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL right /48 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_delete(fib, &parent, 40);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "DEL /40 failed (ret=3D%d)\n", ret);
+
+	/* DEL must free every group ADD reserved: the set fits again. */
+	ret =3D rte_fib6_add(fib, &parent, 40, 1);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "Re-ADD /40 failed (ret=3D%d)\n", ret);
+	ret =3D rte_fib6_add(fib, &left, 48, 2);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "Re-ADD left /48 failed (ret=3D%d)\n", ret)=
;
+	ret =3D rte_fib6_add(fib, &right, 48, 3);
+	RTE_TEST_ASSERT(ret =3D=3D 0, "Re-ADD right /48 failed (ret=3D%d)\n", ret=
);
+
+	rte_fib6_free(fib);
+	return TEST_SUCCESS;
+}
+
 /*
  * Byte-aligned prefixes must not take a temporary tbl8: a /32 fits a pool=
 of
  * one, a /24 and a /16 still fit once the pool is full, and the /32 can b=
e @@ -1292,6 +1438,9 @@ static struct unit_test_suite fib6_fast_tests =3D {
 	TEST_CASE(test_drift_multilevel),
 	TEST_CASE(test_drift_stress),
 	TEST_CASE(test_drift_tight_pool),
+	TEST_CASE(test_sibling_branch),
+	TEST_CASE(test_sibling_tbl24),
+	TEST_CASE(test_sibling_route),
 	TEST_CASE(test_tbl8_install_peak),
 	TEST_CASE(test_tbl8_install_peak_dq),
 	TEST_CASE(test_tbl8_dq_modify),
diff --git a/lib/fib/trie.c b/lib/fib/trie.c index 871bb923ab..bfc230f0f6 1=
00644
--- a/lib/fib/trie.c
+++ b/lib/fib/trie.c
@@ -592,6 +592,13 @@ count_empty_levels(const struct rte_rib6_node *node)
 	parent =3D rte_rib6_get_parent(node);
 	if (parent !=3D NULL) {
 		rte_rib6_get_depth(parent, &parent_depth);
+		/*
+		 * A sibling shares the first parent_depth bits and is longer,
+		 * so it already occupies the level at a byte-aligned parent
+		 * depth: count from the next one.
+		 */
+		if (rte_rib6_node_has_sibling(node))
+			parent_depth++;
 		parent_depth =3D RTE_MAX(parent_depth, 24);
 	}
=20
diff --git a/lib/rib/rib6_internal.h b/lib/rib/rib6_internal.h index 6d5218=
a08f..2b4b76abe9 100644
--- a/lib/rib/rib6_internal.h
+++ b/lib/rib/rib6_internal.h
@@ -15,6 +15,10 @@ __rte_internal
 bool
 rte_rib6_node_has_children(const struct rte_rib6_node *node);
=20
+__rte_internal
+bool
+rte_rib6_node_has_sibling(const struct rte_rib6_node *node);
+
 __rte_internal
 struct rte_rib6_node *
 rte_rib6_get_parent(const struct rte_rib6_node *node); diff --git a/lib/ri=
b/rte_rib6.c b/lib/rib/rte_rib6.c index 808aac79ce..847bd95319 100644
--- a/lib/rib/rte_rib6.c
+++ b/lib/rib/rte_rib6.c
@@ -432,6 +432,15 @@ rte_rib6_node_has_children(const struct rte_rib6_node =
*node)
 	return node->left !=3D NULL || node->right !=3D NULL;  }
=20
+RTE_EXPORT_INTERNAL_SYMBOL(rte_rib6_node_has_sibling)
+bool
+rte_rib6_node_has_sibling(const struct rte_rib6_node *node) {
+	const struct rte_rib6_node *parent =3D node->parent;
+
+	return parent !=3D NULL && parent->left !=3D NULL && parent->right !=3D=20
+NULL; }
+
 RTE_EXPORT_INTERNAL_SYMBOL(rte_rib6_get_parent)
 struct rte_rib6_node *
 rte_rib6_get_parent(const struct rte_rib6_node *node)
--
2.34.1

