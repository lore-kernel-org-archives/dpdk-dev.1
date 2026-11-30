Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A87606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZDURaAQI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 16DDB40288;
	Mon, 30 Nov 2026 11:50:57 +0100 (CET)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010000.outbound.protection.outlook.com [52.101.56.0])
 by mails.dpdk.org (Postfix) with ESMTPS id B300140279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 11:50:55 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NwIqVgVQTLnA/SzwZDdkjPiRW9RHYLeLKYAEDHpORuDNlHAvzqN7GRulHmeuhQOPTmXmtjshbgUFOubM38moZXVKyGwbCy197ukJM+KEfsI7p/1I4bwY5pb314zSTDBMWKaCfJBUYuHjWeSMqivPkl+Fc8S9Wd7SP2lTHMkMW2hREb+UyPXzgxTPUuWBw6sC05hTSZ6kwtpPDpslYDkxClGTpWKITUtXfzsd2jnz4AAcXiwddC9n2cOGiFMcXP4f5WwnnRbExZnleWSBRgTSlu5z9ywajYnRYPyDt/EaowalckDuIpi0yWtP3kBZkcEh8Ra+aD6TGx4NkMdCCFFwNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=66ilBcX06M2HCB4MwTXqevAw4BvzPOcWXbZJqsNSiA0=;
 b=cdgxoF5cr9gG5KU0hmi07vhi6uxuCscoanHZYNHWpYQ9gVk3S862FRs0VXwdhf03uQjlfOu3QAdTZ0qpMY86ytDhl01rgG9qYrorHOhcP+4MvNOZcp479egbOTtJesejvUfbtyA2xtdHxdrQMOWF71JsDUuiNzYLsB8vmjViNbKbEbYKgrYmi0TyBl+qcQVmuP5SewsO3XIfLeW6IGK9Wz71jEx9doqtH5sPh/x6eRwc5LFkqbuV/fT4q9+Szk4qNOsxgl8BJk4LeTmUYBrD4T7ayRHDwZxB55CX03t0sztudUyVRHaeC5ZuNpV3/CV+snkYA2Q2V6Xz+GysoMwEAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=66ilBcX06M2HCB4MwTXqevAw4BvzPOcWXbZJqsNSiA0=;
 b=ZDURaAQIsk7wyV+l+SkcepJYsbEcU473Gdm1LdAD3ox0O18gf9ntL1OeA7eD+QgpfblGWXxINvDL3oEnmby9zbDAyo646sE6b06Y6E+Rp8QCXN67MhMmlwKuNBwTUAvuGt9VFE3apgETVAKqgNTsxKpGCd9e0YbR9DreHi/+2vM5lYl/XQDWV928bJOJGTya1F5I+OMEqhJSTCsCvUuxC5ocMBELt/GAVhfDNXAvRUEOdKdH9syif6vvWtwqknuDZDeRju/gAxJ1drc32bfQ5INOvthWF7z79CrFBlr0E1pHQm2xnQptguBKVD8wV6tUk5gpO5d4IxBo9BQX8OgI5g==
Received: from PH0PR12MB7077.namprd12.prod.outlook.com (2603:10b6:510:21d::7)
 by DM4PR12MB9070.namprd12.prod.outlook.com (2603:10b6:8:bc::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:50:51 +0000
Received: from PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033]) by PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 10:50:51 +0000
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Stephen Hemminger <stephen@networkplumber.org>, "dev@dpdk.org"
 <dev@dpdk.org>
CC: Slava Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>,
 Ori Kam <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>
Subject: RE: [PATCH 17/45] common/mlx5: do not export internal symbols used
 only in common code
Thread-Topic: [PATCH 17/45] common/mlx5: do not export internal symbols used
 only in common code
Thread-Index: AQHdgENLZFECKyOVLUaXBWixWAFF8bdGcLLw
Date: Mon, 30 Nov 2026 10:50:51 +0000
Message-ID: <PH0PR12MB7077143FDECDDD6A2C41E780A44E2@PH0PR12MB7077.namprd12.prod.outlook.com>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261129205006.1440292-18-stephen@networkplumber.org>
In-Reply-To: <20261129205006.1440292-18-stephen@networkplumber.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR12MB7077:EE_|DM4PR12MB9070:EE_
x-ms-office365-filtering-correlation-id: a2361923-1658-4574-5976-08df4ecfcd16
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261102130727099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: S7f+dNmjg/ESUh3b+nauiFHi6VixdRHA6ZF7zsG/w+juHvc0ItO9Fx8dkRBy/SKdqkZIgCJzc7J/OxnXGI+b9TMwl6DFM16GQteICfRJNiOOctlTjs4/xEIF0rsK7G7zpEFQ9rkluYvi6Mn9zblaIvJ0YkW0DDtEviqKJJ2NEKpbsBscZF/b9X93Y1DoVgAXwZ9vmSOnd5Y1/ScquzJwLeXz12/+pPUND8WxDonZNiJKNQtJjuX0QmP8O3aYePVDvm2AKzNtbANaFl6n1SgCuVMCPxFvK0vepR/bpqmqAyuJK5ySXJ7CqwUPdfmKBjij1Fmv2y8bQ4xqrlRq2JOp13HUNbCNcibuWQuJArNdgJM6vYBEuXRNLgfkX6dbrBKU+Q0oVSuXdcHS7Gwep3xwoou6nRodv2rz9fmgBcFMJDRm1+gis8iTXu4kw8kQEy83tO/Skc1MhgSXy893fpSVeWr6hyzgnmDYw95z6q3koWNbX6ZTLNyj8KmIbXxjrrGSaE0x6BVbNjIhx5cpMWUYAaXRng4ykx//AgmDfZDoTHipCS+Jv+U5W/v3dUI2PYXwX5hm1mvN/T3BvF+vE4J57ekE8z/wos5rpdulOI7fu7eGPqcx6kw3uUrHwC3g5RsXxQ37njzBNpfDQH65qa9t5I5izPFyiUIXU8Xd7G1CY9cXOewW+h/BEkGoDBsoKZs6ui1iWHoxzO0huGewVbKmLCl96BvkWIOaxSCZ/AylUAM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR12MB7077.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102130727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?MyLZqx8uw/cCQYHTOuWgyfD/T8+a5oqnrfn1Fku3HtOa3vmgQ6TkylFr5O2V?=
 =?us-ascii?Q?p2ASWZnFjGQO6OEffd+r37whWlZWl4GvHdVM25AuB3Ch/ztpEBy7ExXY+J+I?=
 =?us-ascii?Q?SE58slZ6DLuPCMuQdA2JyKLiQW+wDbL6Rr1T2tvuQhAhxmt+Ff0/0yHF9Gug?=
 =?us-ascii?Q?VHNYCsM6utMqWjKk7TRbtfgtB8W5iYAUhvvTh6A9DpFHV4AwplcegSvxqFoR?=
 =?us-ascii?Q?oxn4vvn3hYUksaktG7GVJhOn6EDaulCZCuAEJj5VK0nJmwRPnCgiODZewQ0H?=
 =?us-ascii?Q?7CXgJBEEnOOOwwJyqpowpJnQP1VaeUFk/QQTn1NxIWotvrdRUh8UKhX/wM2C?=
 =?us-ascii?Q?cSC+eOkEbMPuBmhEoNw41+Kt31Z0dwPTx3tru4A/XNW3rykg7GRh1Gdj+Idt?=
 =?us-ascii?Q?XsTzyxPelkNWJoZcGVNqOZZpYlbH5zYnQOvD3Z6l5uvQJWNQ/4VPWylbkr1s?=
 =?us-ascii?Q?TUh+fdXa7gn3c53gs8VnEx1gFsvEU9zNz1o6AnFGj4qydHgjxefx7NVmpTTE?=
 =?us-ascii?Q?crpDtij/1oaQtDgKAcgPzmid2RtgyG8AeF7h7CaW0dW4xJXqd+rlvNADoaKR?=
 =?us-ascii?Q?gmrueO2k4et53hkMAKTyxAu4Ql9tQmqNN1uDASmsgxbf60N8Z9wr3zgTBVwG?=
 =?us-ascii?Q?8BOwRoeAVXrlJQprjiPH9tn4JThkm7WSRzQ3AFHtitGZodLbV8o3LwEAsSVp?=
 =?us-ascii?Q?3r3AIKhEfHrWljbZGf2SbYCKjTXwKIRl0zmOcO7rj3F/xpxLs8xam+47J6cQ?=
 =?us-ascii?Q?sEPO3a+/s7HkR57SD/uwpcWGjtXRqjwNZg83hzA90tl/G0sAbnyCLOBibe1d?=
 =?us-ascii?Q?FwdaeMysrgpNhWyUm9itC0XQ7nrCsTKEKDZMFbfhhRd+xb4pThQpnhiQ0zf3?=
 =?us-ascii?Q?VnUKRIshjkupqMceVHoJj+wJ6/X0KpR9EOcUv8Zo1Rfp73PrCQaRbUvhCj40?=
 =?us-ascii?Q?IAX5M9+cgYiyWQIV1OZs0eY99VoYIa05rodMtGLzlay3srzfusq6NWCJnOvF?=
 =?us-ascii?Q?JmB7JnmvqUPiBZ9PRES4P82zwXPcfPS3D27KOgOdtMHdgZOm+p/P5/lLFpwz?=
 =?us-ascii?Q?2cvNZvqQ6R3ObVS0n6aOUgtppuJjgvVWLZRj3PT3kTQeEXOhj47BA5IJ6x21?=
 =?us-ascii?Q?5kLwYv8Cc1Bute8rrac24+EU+kp/bBr0O4SlU9ecfHS06dUDRysqHqWKjBNc?=
 =?us-ascii?Q?4OZ/axQGLkDNEVy7c0uMWmLVBYfVAJ5xw7OYUbF6ZfA2T2T7ylONMftoSuFy?=
 =?us-ascii?Q?rYl+/bM4BrEcG5U6Tl6Dk6n/KgrPpJ0i+bIDFTzAfYzozhRB/w+qadxlueUc?=
 =?us-ascii?Q?xpCqbW60hKSMkOsT9Nn3m6qmXkfjr8ZXtBrscUNzDV7RCTjy0WBsnr7WGbih?=
 =?us-ascii?Q?dhj2YhUYgw5C7HGRm9Zmx5qYXcnczfDOnDotz9J5M2+pV3xe+1UU+9vcOJRH?=
 =?us-ascii?Q?bmvoXHP0whPgyu0D5qwMiZWUs1aJpVWxj4rwuTN2guZDNjnMDzesSwDOT/vI?=
 =?us-ascii?Q?g+5MqP3cmziuIOIrMsiQwtdIqmXJU3v/uQ9mZ6G8WGdJDIjM9C2f4a2Hpys6?=
 =?us-ascii?Q?tYr7XmaZf7sp8brsQFY+eW5sGeuUJXmels4vKtwHKiThVHA7cuqzgYDzjpbR?=
 =?us-ascii?Q?d3prBSIAn8a8LDQS9C7Yyy5CSgvrPoPJ0qv/HcrppuzW0AuVvylPzoCxzJtC?=
 =?us-ascii?Q?d0z6cr4a2Qx28Todgy1HFnozsn8ricelDtppLfVFEBt9bPE46zuqi6dTlUVk?=
 =?us-ascii?Q?3f8CwgmdGg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB7077.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2361923-1658-4574-5976-08df4ecfcd16
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 10:50:51.5501 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1JL1nAFlSJlQgbjyWC7nFVy+7fcsLsJ/rm0uEjmM0Zv3ijGr0oP5tauTHCr+dJu7JsRqANA33EhtSPNpnkdCaw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB9070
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

> -----Original Message-----
> From: Stephen Hemminger <stephen@networkplumber.org>
> Sent: Sunday, November 29, 2026 9:49 PM
> To: dev@dpdk.org
> Cc: Stephen Hemminger <stephen@networkplumber.org>; Dariusz Sosnowski
> <dsosnowski@nvidia.com>; Slava Ovsiienko <viacheslavo@nvidia.com>; Bing
> Zhao <bingz@nvidia.com>; Ori Kam <orika@nvidia.com>; Suanming Mou
> <suanmingm@nvidia.com>; Matan Azrad <matan@nvidia.com>
> Subject: [PATCH 17/45] common/mlx5: do not export internal symbols used
> only in common code
>=20
> These DevX commands, the multi-process request helpers, the list lookup a=
nd
> the malloc statistics dump are only used inside common/mlx5. The net,
> crypto, compress and regex mlx5 drivers use other entry points, which kee=
p
> their exports.
>=20
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>

Acked-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
