Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDF1606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CNdlCSAA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E7B4940288;
	Mon, 30 Nov 2026 11:51:45 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011044.outbound.protection.outlook.com [52.101.52.44])
 by mails.dpdk.org (Postfix) with ESMTPS id 3898240279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 11:51:44 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UNm+HWPZf217m3xvYC9mV/biddgOThOK1RuC5WztlRxDJuWGL0MBpzkE08kNRj1kwnGBXARdjk+R6vncA2taIBW+ST4addTIpEOIOSx+3w3hpq3taNLCC3FIjOMMJHB2Nln+2kPR8Ff6gQY2piUruIlgTt7x/oL5huDL6qH5F3sT2gd7XR5M48ORgg33kG72kjCizCz2kPpYzttPTNGQNae2qw4aF8056vIGfG0S4wZIyu0loeRh4Og6Oa0Vh3QUX+WXPryep5JBEb47/kcZb/eCH0wtVCPyfixyAKpajX09NJeNXXSYyUBa+EERHmXCJ7O0kJLKr1tpJXiMAu/4ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pj9ZBENoy7aFPaI0e/1n7bu1chc2iw44s62JajNGiFY=;
 b=tHN6cAhg9s2VNKJrbJ0cr4ojVGW30jjD/V92Iv5ZSlYZwK62Ctot+uvvauoCkgJ9R2x6YG6uMXkiBt6MWYDDvvmz1KYm79qbxJsMzS1QqG4avxUUKBky9V5MmCX/nUUJDerm4DekNb394PGUJq1tvyB6YGI/PC0U05eti+wiDvMyrJUyvxdvE/O4C5uPUdeh8yatdVjJbwLg7H9sHoMsOL7VZLxkBNNZfWEi5c+TZD9OxeEjEer0Jy8YCl5gzMdlEoWckYSRK25Un5k6XX6cdyEMCaXGS0JtnqkS4Wl0M/xB7LGcw/Utp8SC2Ejs5sRX394+HsNqJcpark4tCWLSqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pj9ZBENoy7aFPaI0e/1n7bu1chc2iw44s62JajNGiFY=;
 b=CNdlCSAAUV5uQqMauThzOE++XHxAnZoOtGh0Jw2U5wyp5tre+8vRmz8Q/7fW2tWeRYL7FalvqXvEKSHCeV/W5f4eAshr3wnnptJrGkrutAEglB8tMmgktkbvGciNTdtZtxW1mdocpwyFdUjEk2jWEOiK4/RzeqftFaOMxdsrgEmenIFco11L2dbYmcma5FCfT2x2ADmFWTyfsIHMmYKo9tgn5vVUJgREaZZ6a5zUQADNVI67CZxBAjN3miz4gBEdlGLjAT+W7H9bha0GTlSYNx/p+obLri2mntYCnT0WMORe9xB5mSOuJRGi5YydJi9nKz2irrwXX/Nqhkbxi5HyRQ==
Received: from PH0PR12MB7077.namprd12.prod.outlook.com (2603:10b6:510:21d::7)
 by DM4PR12MB9070.namprd12.prod.outlook.com (2603:10b6:8:bc::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:51:38 +0000
Received: from PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033]) by PH0PR12MB7077.namprd12.prod.outlook.com
 ([fe80::af33:9226:1e78:5033%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 10:51:38 +0000
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Stephen Hemminger <stephen@networkplumber.org>, "dev@dpdk.org"
 <dev@dpdk.org>
CC: Slava Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>,
 Ori Kam <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>, Matan Azrad
 <matan@nvidia.com>, Anatoly Burakov <anatoly.burakov@intel.com>
Subject: RE: [PATCH 27/45] common/mlx5: remove unused internal functions
Thread-Topic: [PATCH 27/45] common/mlx5: remove unused internal functions
Thread-Index: AQHdgENU9iHARBwI5EeExoLwR2xRc7dGcOFg
Date: Mon, 30 Nov 2026 10:51:37 +0000
Message-ID: <PH0PR12MB70770F7A0A8CFB4A235F7C33A44E2@PH0PR12MB7077.namprd12.prod.outlook.com>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261129205006.1440292-28-stephen@networkplumber.org>
In-Reply-To: <20261129205006.1440292-28-stephen@networkplumber.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR12MB7077:EE_|DM4PR12MB9070:EE_
x-ms-office365-filtering-correlation-id: 9fa6fe6a-83d2-45d4-8f88-08df4ecfe8ba
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261022075727099003|261102123227099003|261021121427099003|261021135927099003|38070700021;
x-microsoft-antispam-message-info: ZTRJYofX6wpVqfkZGmqctUrwTS1svEn6oLKNCtl7ENmtHqLC3qLnntvQjDUMhj7f7DNCRHXwkvh30tv2RlGuns/zS4zlrt4Ut4ZMkBDx0GloQf+ZeF7ewczaM6rm24RT7rMYQJJ/8xksa2YK1WSCxW9AqYHl30njbLL4HyP5eXkikPlxFWCaQts93rGg/V7C4w2XeZ6x9w30Frq9SWuO7hvRsP5e4bo5gbPfcaqHr7jic+PizrjW35yww8fZice1Yrmi9wsoZ0/CnPo32jYq1PMPZZgI8aFS8iu/2+Jlvobgi9N3PwvK5pCIH09E5Rom2Cei/XNVsUZTIWnwDz7KlKz5jCVEjZwDLJZk2zmMreDzfRXERCmnl4Wa6ZPfsQBFhwHEBRRKgPVhVoda1wQmoiLKdCGfYpO3uAqGwO/H/DW+d8XPi2b8shqWSlNfAoj9Kph00yF+x73Hub51TZLTG0IHhKfd8GxVJXhyL5Wo9zSD/n8riEE9/5Sw2UbBp4KL3xbpfOh51N7lQRKZoX+493m4dsTUEUqCBAztwzXzxicggFmO457kwtI3mMgtXl1/IdG07cPdppepp5bzeenaPK8+TdsIS9IiZxU1a6XaOO/ua72AKpg24lxf8pMgBOtPUFov1zXtwFroM7mAkTy17CxYwDTr8oFvUKYjtK1IW/QZtHNfqhWb+wG8TDB0ov5rBRPTdg2DfF3iMdJGmLUaCGRHMKyhCoJBEnqmMMV7SEA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR12MB7077.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261021135927099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?VrQNR02r64Z4jUORRsrOGCCVJGeifH5WiO52ag4JqB/mbGAyNdKhUX/ktzGn?=
 =?us-ascii?Q?7ePizgG7bGCxc64j2eW6cpWOWEmaQKZx76imtl6gZPry2NiwRlN0mMeUogL3?=
 =?us-ascii?Q?kd3xywakESITTjJQKp1r67MELA+70VGZly3iVkJx1qJ5jMzcJfzLU3+O056s?=
 =?us-ascii?Q?1zEtnneSMxh7C+ejnxVyahokaBEPHMcnLQf7YBq8CTmna/P50xErouwAnscg?=
 =?us-ascii?Q?5ts9Cjj6Nx9WMWr92W6ivaUabeZsznKfV+04z5+1aHsS1ZpplAofYAqj+vcs?=
 =?us-ascii?Q?YfEQQE9FeyAooZJ9xY9odpHj3DxMA/Kz8vf3QUi/XMsDQ7q3+zBWC2QY4poO?=
 =?us-ascii?Q?+TlEkkSFLAWgQg7q/0g9fsASPGnvSnGD1FJj8HUxl6SK4+GYnepwqjnUAqOo?=
 =?us-ascii?Q?xj0l65/T0d7PWF099U3YjW+F17u3By3qYBdwe2MNfYi+ZVNTl1YVCoI6brc3?=
 =?us-ascii?Q?WJ94C+MYDZL8/d6Wk4hUNuz6ji0N2xD/ySgktLcYR0c3SmfsZ2pa9T4lTOce?=
 =?us-ascii?Q?Ljv6US2EZ+qyHP4Qq6lFSMRJ349j6xJhu6SB9+MtnxXd/7XZ+kVvu13GCjPi?=
 =?us-ascii?Q?D8a+6SZfeZ5DY6Gtv/oTTckARqXD1VVjZnx3bjLJV4qNZKksyJNVm+r9Rffp?=
 =?us-ascii?Q?Q2EB8GNu4SIf7vmfLiZoXA2ePwQaftMOxBUZqhSbE2rHHFZhU98/vNYU6+hT?=
 =?us-ascii?Q?IKnTfUOd2P4uZcez4M0W72p1GA2gUpXTmPjzQbduf1lYMYeyJoWPQjsZqQ3n?=
 =?us-ascii?Q?93UimTI6OVqca0rzmYSbsObE3cl54rI3VL72otgUiN0d86DBfl4AUqnnooPm?=
 =?us-ascii?Q?IjqKcfZfpGYHIMEgffgJXwKjvVCFluzVla2NVpIi/24IDOteDsJMaRiOeyxk?=
 =?us-ascii?Q?mcGfhBZ9Z4BzzhTMSNQc6Vzj0e0xUfZCBYY14JnN5XcwHAC/iLjhoSEe9o/9?=
 =?us-ascii?Q?du/NGnt5Fx3JEEkd9mtlSI5cAvbd3BI1jNlSdDZKLFfuiNOkwxa17S3heH1L?=
 =?us-ascii?Q?0MqatD6LOjmxElBv+qCgEMdT13t2U1fsGOpM0SbBdM8kBZUZrnLscirUR398?=
 =?us-ascii?Q?YdgsgxKUltFDc990S8d7O53VZLc74qsFuzQR8V/0g4kM9ArgfpyPUelm/Xhv?=
 =?us-ascii?Q?0RyFsnmpHszCj+1wgyyzffN+KByx5VqQ1tU4ROPoxayQiWzWErSAQU0e0Ay1?=
 =?us-ascii?Q?M2CvrHyMYD/L5SEEDPop3w+Iykn/FrGslWXNq9Ac+lGzTEowDBmlgDlwhRGT?=
 =?us-ascii?Q?U8jzvMWl4vieOOe9eDF0T+ul8YkOAGyraYxG05gb2jqJv2SqDmC/O2rLwjM1?=
 =?us-ascii?Q?ERPEkJOR7JjQddHNzskzHwswDZ5Fx0FnoWioQaG/AFBsOSukh6TGL7iHCcWC?=
 =?us-ascii?Q?wMv1P+FeBp9on3IFN33XmxDdo9d6+mGq+BnOBL1/QwSU43LYNP5qAOmRU/C9?=
 =?us-ascii?Q?UIE1cB6n57+aYKHzoGSWpbP75kqWWSprKX0YW5mAgRTNJ3xZZoXSFNfNsLJ3?=
 =?us-ascii?Q?XNB+SqH3/1bd6rSpo7MJ7G+LEF796m61pnQOIZkkJzuS9FZUgwk2vr0ELZFE?=
 =?us-ascii?Q?yAUg9PGKp/8f31AkWCiMu1zbDlbf9cLAAwCKmfTqokDZcBTZp60r7CpYmCEp?=
 =?us-ascii?Q?w3jkwjoJe1N/QJ3wJN5ruFU2OkmCTgbxj3PuzZxuZpRuO/D44/2IQa0GfdV5?=
 =?us-ascii?Q?fbecrJ3JvuKbXxUxNfPMRFtBn0HjDF8gHr/QinNHoZc8GZ46?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB7077.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fa6fe6a-83d2-45d4-8f88-08df4ecfe8ba
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 10:51:37.9553 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KkGt5Teg1IDLGQqC5f5K6zHRNNY10gzQVB56fJG7moHmnn7HYOtTT3CKTCtyHbPtDyUw/W8Cc/6i3IX+mboeDg==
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
> <suanmingm@nvidia.com>; Matan Azrad <matan@nvidia.com>; Anatoly
> Burakov <anatoly.burakov@intel.com>
> Subject: [PATCH 27/45] common/mlx5: remove unused internal functions
>=20
> The IMPORT_KEK and CREDENTIAL object creation commands, the NIC
> register write command, the list lookup helper and the multi-process un-i=
nit
> functions have no caller. Remove them along with their declarations.
>=20
> mlx5_memory_stat_dump() is left alone; it is a debug helper meant to be
> called from a debugger.
>=20
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>

Acked-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
