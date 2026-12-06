Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD50606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 18:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m2UfhwdS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5F0E540299;
	Sun,  6 Dec 2026 19:44:42 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 4523940296;
 Sun,  6 Dec 2026 19:44:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796582680; x=1828118680;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ErE0I/KBsfYyYcIySm5u5nURV6vJiVp20VOH6VXWun4=;
 b=m2UfhwdSYPhO59hm9Kgv57+ihJmMRxXsL8x1RjyQrteRZtYaDDmoX+jW
 B8AmqLx1kAuJO7qPDgntbeELI1PoIGD9JjaH+7UN1NMIqOjt8KkjaCDPl
 EhyTyWd+bbH4GhyUyntgv3KRVYrp2C9YzzAgeijPnlT3NysF7YSOegll+
 3xM+IP8xUQ7fgrDHFU23n9NuPDpSXEB+wkP2SAqIqJVl3YkO+KiVB5DTE
 sziHMsXyseKn9xNKU6t87wLl5pSHaSlsL3iaWeV3+1aVz63jK0Blhmyrl
 zaehbvctAARK9XRcBSUFGo2Rff1NerVss48AlpbUffR6kFmLm7LA4s/PN Q==;
X-CSE-ConnectionGUID: gxS5TAycTxWWE7qH9UIQKA==
X-CSE-MsgGUID: kKkAR2V8T6yDjK92Eigi/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5572839"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5572839"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 10:44:38 -0800
X-CSE-ConnectionGUID: oBVV/hj8SNCeu66QRHbotw==
X-CSE-MsgGUID: AF+3uWKtRVevneHFsncLfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16161459"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 10:44:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 10:44:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 10:44:38 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.51) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 10:44:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ieUN5bbJMbWSqlKc11RuXVvTdVVPzDhnVwXHocsUQy3ztsajWZAs/GsUj9Dvhxn76vVz64trJfZB9BSnMcQsGOAQyKGHA5S0PyUjL7SMaZQnPXE4lOcyHzl7E8eb7hyzYHENN0sMSetd70OTneAqEKXENe/dYzvGGKOde2Uazr3FMrqZEXBsG+jC/bhLxurinwHZJUqheYq+K8VgZho+MG5R21LHYR5Ixv+BvHa7ISek1maJHYQMCPtRNSa38zt3BbzlM/80mQdS2dAcuiT3PKKk+nPfxhNUwaZFD49WzwdgGPyXnutC0/UJfw+oGZUhbHDeijvKwUyIcG4QWWlujg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ErE0I/KBsfYyYcIySm5u5nURV6vJiVp20VOH6VXWun4=;
 b=UjKNBETtNqTx9f7WvH6RJysAsplO7S4J4+oxsZuTb4RmtJ/kr5/PC4wbIP5efiZ69RRP/XqXY8EqkeGnnIIqo210lw8W2dBDtjx/QKUhszY4llmJwqiP3Bfg1LkbqGawsYKkteOIRy0tLPFmYMfgcMlKzlLwfguZAXvH6tEDWNazvq6KRqFOK2jE3Ziba+FDD8vQIQxSMlHNok+blPSve6rapT1oYeAbiZ+WNT3hZSr05q31OnGKnkTeGuw3AKpn5qNJrRRDfu9Q6fiAwHwT3nC0EB0rsH3gIvvO171Z0a93es+06woEiKstoHv2Ojq+w2Kb10yQK11d8j049LaY1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB044526.namprd11.prod.outlook.com
 (2603:10b6:170:110::22) by SA3PR11MB7414.namprd11.prod.outlook.com
 (2603:10b6:806:31c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 18:44:35 +0000
Received: from AT6PR11MB044526.namprd11.prod.outlook.com
 ([fe80::4301:f255:af66:888c]) by AT6PR11MB044526.namprd11.prod.outlook.com
 ([fe80::4301:f255:af66:888c%6]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 18:44:35 +0000
From: "Mandal, Anurag" <anurag.mandal@intel.com>
To: "dev@dpdk.org" <dev@dpdk.org>
CC: "Richardson, Bruce" <bruce.richardson@intel.com>, "stable@dpdk.org"
 <stable@dpdk.org>, "Mandal, Anurag" <anurag.mandal@intel.com>
Subject: RE: [PATCH v2] net/e1000: fix VF multicast hashes never removed from
 MTA
Thread-Topic: [PATCH v2] net/e1000: fix VF multicast hashes never removed from
 MTA
Thread-Index: AQHdhR9VJaGbZqpNK0GEB11un4IZ0rdQWOKw
Date: Sun, 6 Dec 2026 18:44:35 +0000
Message-ID: <AT6PR11MB04452646CB17926498234D02D1E4482@AT6PR11MB044526.namprd11.prod.outlook.com>
References: <20261116101306.814093-1-anurag.mandal@intel.com>
 <20261206011014.1282458-1-anurag.mandal@intel.com>
In-Reply-To: <20261206011014.1282458-1-anurag.mandal@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB044526:EE_|SA3PR11MB7414:EE_
x-ms-office365-filtering-correlation-id: 36777b0e-1c31-480a-6a97-08df53c8f977
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261028144727099003|261021135927099003|261021123027099003|261021133027099003|261021130227099003|261021121427099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: OiGXUc7DO8StE4ozZmN37QSt0iMuwhthVW8p4w2xomrYrDmOD4peIZip9D9uZucfLtvCcqCD14WpjsLE2EY5GJgL7F5rgwtsIraDfX4drdWhMYIm3vFZYeSwDhv3sLqznuXR0WuZ0aOVaEafKesCSWPfnSrXsiO8wPFlDm6rAHGp491Cn8P3xKFJuY0KRkJ3pWhVeM0eTnF6bfnpNEqQ+jLsSGOAen1UAIivabx6U0CukiuOfkijuBRZNluI2wZsJLZgXB9CJPLQPqjPDOMeAMfCzP5JyGHMaDCOKT4OcJXkcVHrGTZH0rZ0zrnn9SMz+U8YwM2tAL0/Igvngf4a2ixTlZpHaWVWQKBqtCLxuV1uePsQMUqKG4+j2Y8w2wDzGUaE6H8TUxyEyvV2AcIGZlNVuIoKu7ZKcO4UM1YaUsoIIFVIh8oQY/9T3QPq/45ypxEaJKZPkWQ7NHf8Szq6gITl9+NWhnqIJN3nPnMaiuQlbkiUtIQWvbOKKgspcZW8H4V6Rj9Xn2Oxh4y7c1GeGBQtR1jdIwUkXrgVJRxtTee6WEVp21E6RzXhoRbojCD+YNjwuUKRVSIjruidHLCQuIFfsYdFU+1QWGRxiQlCZxtCSoPgFESw1socwS5VuyHT2E9yHmbGLQR7CzhAcEB7H+iolPWbsWDf/2IIPsuBMiy3FT51GGVnPyiaO/AnxWt0cVGEfHBh+o/9fEFRKA+Z/7+UNzO6E/asH/SCuWeIgeA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB044526.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021133027099003)(261021130227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?bZbRQP9DJuJDLKTM3eweiN1JCpcKGBoqYeVXiFS9Bwt4rqA+HfUdDt3dtjmN?=
 =?us-ascii?Q?sVsVMcpuVhE1UGcuKvOHJKlO83ogIeAL4LiRnl4dY/uM6BWLIus3S5JfUzYs?=
 =?us-ascii?Q?PiMq1cPvHrHx5+AWmjFMcJPbTrmJXzGf94Z3MVp0iWe0lI4mfny9K0zmCDij?=
 =?us-ascii?Q?CnV0eCNnLdxGAAyLapR8k3VrrBF8/lS5BMLOZ8yhjtBj7LqdBCznQcRC7Qpi?=
 =?us-ascii?Q?QYa7QVTkKCPzaPY5Y8069UhVYT0oDEH56CyIpf/fm3hCjcP+heqjRz80eEcu?=
 =?us-ascii?Q?DCumBFj8Eu3oOtsCQTL3leu0pk2CMp7UFa5Q1PujXWTwlceDALDNaaWfj6Dt?=
 =?us-ascii?Q?3fHoUB181CYhlDyDZJXE+0ojaYTwH9msiP49rqAGr3w0Z9C3xpZAYDq88rFk?=
 =?us-ascii?Q?G8KMme5UGGb+M95KJCJLHeuCKpdHX26QE/rT7kxaDeRlNH5XzBPFQgzkCBmx?=
 =?us-ascii?Q?XWtfBR30CiQOy6FTNed65Xseu/3w9PfAobOqkRTu6u8k07yRzhtu7pNHzYtG?=
 =?us-ascii?Q?FjydX1yxrUMZqKIKCsAidtWkAymun2mx1P1C6dXKLIG8BUdhS41p80PMHkF8?=
 =?us-ascii?Q?iuV44J46XojcY5kKWIIhfZ/QZ7fRn2dHQ1YGP1nIMN468aBCyz4Fnf1QYh+U?=
 =?us-ascii?Q?kSzL7mT7EIG2X6tj+fEv36/BPZ7+Xr/pj4iAXO4ifkpoaHzkd/HPe2x2lftR?=
 =?us-ascii?Q?G5xmuuS4XGXb9Vpl4S+NnTrTSjB+iGU7+ys/VVjv/JJxpKhBwke9PC8wvrV1?=
 =?us-ascii?Q?khgT5GYzP++ixwKEiTADiLWnuUHLI1XBPVvpULV1OvJLAucBLHKjEsHUbW+A?=
 =?us-ascii?Q?Mu6UVKIelR5xiZh/BxrTdtBw74VfrCo9pm/bjCdVH5oejt+uyflS4gc2cT6d?=
 =?us-ascii?Q?ezd3/Rd8G6bXxeNbF4+wuj4JxmALdRdcP1X9EjSX2JAgQ+WFc0Dwuo27cRmf?=
 =?us-ascii?Q?Ml6kmBbI1VVDg5Q15NioExxf2BLhvIzZvXAzcPX8WXj8KUiY0aydKJjhstmy?=
 =?us-ascii?Q?3HIVpGPEVjXr880aZizYrPFp1dQC1gjVS88/awIx7jyKIWek7fkNppxoBy9o?=
 =?us-ascii?Q?Xt/aphfBXypWPr2nCcs/NpY0rX9Idt3PdtzgN76hUKnBK7narD4cYRO/U1Pv?=
 =?us-ascii?Q?0R0sss4C8YhpwMnA1Rdwb6dN45DYH+dxBO4tM4Z6N1tucjgHzFItUgbo28+l?=
 =?us-ascii?Q?/gaKLQDTRiPpPLZKu+Fz3bm0ygesmT+Sz7DGpjNRshcD9V5n2cnm7EOxlyL1?=
 =?us-ascii?Q?cpf1JJ/sd1PdsRCsyTSmpn5xBlEfr7bIlIEehgcgm3nTDar7aj/TtRUrKwkx?=
 =?us-ascii?Q?cgzVqGmz7ORIHWWO81xN0W7waCOD3tzCx8NRPUNcEN/AMrxH2fw6wUbb+vaj?=
 =?us-ascii?Q?OwOH1sVevro7wgq918OOmgrTpGwvG8lAHY9Yei/K44WUiEyK6wDBY+/xwv0g?=
 =?us-ascii?Q?c2hZG2JhK1H+m8ZYNA5tqCAihXtuiWFdCww8bX90C+ayzZU2wZXJafUQ0GhR?=
 =?us-ascii?Q?cslRGXEwpqI7Gh/X5AaYeYi5Z8W2BWxdE4VjU6DolIvdj+mn+rcMdZMADPPM?=
 =?us-ascii?Q?F2NOf9NixdyqKxLZsU6euJiCF74g5MN2wVc5SaPl7ZoFZ0jzyIR9zKyt8TK7?=
 =?us-ascii?Q?MpL7AOAJNw+PlQ8tguiJzCabHCGSlpprV2at1gkbfO+htR4XeN5JkP3NSf1f?=
 =?us-ascii?Q?I3CSzP8lid4a7OixkC11ghv4lX9/LkaZFbYyM+DjlOVGfmHihWs7CPvRCF4K?=
 =?us-ascii?Q?vPcMioH1bA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: M+MiT3zmK5wt0ZiZ0n7FNdbXBIGmLUM4kAmMHjDp2Ua2x6fcJKMmE9gesjOGQ5pTDfqNJpabUdn65mbQyU0k5FS8BpejGn68lpixu77I/0U8DZVKW6LzJ6UDhZGsaXd8wTETNpbGPSqytvLD/39nDlb56NneOxrMPHFWh2AfEyXTOfT1tSd+mYoG5cr0QggX0fJtD5oyJ5xxIh2CNx11WsVgJDSau0eG8/iuo1DYdp9hdYzWVYOMEPc41vqTyBPnqi8ji0A+prixO0AgHljQI/BQnfQui6nbU6c4A06MqOs982t31kz/t0ZncRgOFnnVJYgqBGRxNx+C8oldST48nQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB044526.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36777b0e-1c31-480a-6a97-08df53c8f977
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 18:44:35.3252 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Atgwt70h0gZrVbUKW4BEf4UEMhcSZLIaGADZ2ZmFq0GkEjEhv6OR/p2UKAhtbVzbt4NXB7/K/j2M7UYq4V6gkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7414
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Mandal, Anurag <anurag.mandal@intel.com>
> Sent: 06 December 2026 06:40
> To: dev@dpdk.org
> Cc: Richardson, Bruce <bruce.richardson@intel.com>; Mandal, Anurag
> <anurag.mandal@intel.com>; stable@dpdk.org
> Subject: [PATCH v2] net/e1000: fix VF multicast hashes never removed from
> MTA
>=20
> The igb PF set each VF's multicast hash bits in the shared MTA but never
> cleared them, and saved the list in vfinfo[0] regardless of which VF sent=
 it.
> Hashes a VF dropped therefore stayed set, even after an empty list or a V=
F
> reset.
> Conversely, setting the PF multicast list rewrote the MTA without the VF
> entries, so the VFs lost their multicast groups.
>=20
> Store the list per VF and rebuild the MTA from the PF shadow list plus al=
l VF
> lists on VF list update, VF reset and PF list update, similar to Linux ke=
rnel igb
> driver.
> VF messages are handled in the interrupt thread and PF list updates in th=
e
> application thread, so serialize them with a per-port lock, and write the=
 MTA
> once on PF list update so that unchanged VF entries are never cleared.
>=20
> Bugzilla ID: 2081
> Fixes: be2d648a2dd3 ("igb: add PF support")
> Cc: stable@dpdk.org
>=20
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
V2: Addressed Bruce Richardson's feedbacks
- lock VF/PF multicast list changes and the MTA write against
  the mailbox handler
- program the MTA once on PF list update instead of PF-only,
  then merged=20

>  drivers/net/intel/e1000/e1000_ethdev.h |  6 ++
>  drivers/net/intel/e1000/igb_ethdev.c   |  6 +-
>  drivers/net/intel/e1000/igb_pf.c       | 77 +++++++++++++++++++++-----
>  3 files changed, 74 insertions(+), 15 deletions(-)
>=20
> diff --git a/drivers/net/intel/e1000/e1000_ethdev.h
> b/drivers/net/intel/e1000/e1000_ethdev.h
> index 0907c7c259..2c979f2efd 100644
> --- a/drivers/net/intel/e1000/e1000_ethdev.h
> +++ b/drivers/net/intel/e1000/e1000_ethdev.h
> @@ -11,6 +11,7 @@
>  #include <rte_flow.h>
>  #include <rte_time.h>
>  #include <rte_pci.h>
> +#include <rte_spinlock.h>
>=20
>  #define E1000_INTEL_VENDOR_ID 0x8086
>=20
> @@ -281,6 +282,8 @@ struct e1000_adapter {
>  	struct e1000_interrupt  intr;
>  	struct e1000_vfta       shadow_vfta;
>  	struct e1000_vf_info    *vfdata;
> +	/* protects the MTA, mta_shadow and VF multicast lists against the
> mailbox handler */
> +	rte_spinlock_t          mta_lock;
>  	struct e1000_filter_info filter;
>  	bool stopped;
>  	struct rte_timecounter  systime_tc;
> @@ -463,6 +466,9 @@ void igb_pf_mbx_process(struct rte_eth_dev
> *eth_dev);
>=20
>  int igb_pf_host_configure(struct rte_eth_dev *eth_dev);
>=20
> +void igb_pf_set_mc_addr_list(struct rte_eth_dev *dev,
> +	struct rte_ether_addr *mc_addr_set, uint32_t nb_mc_addr);
> +
>  void igb_rxq_info_get(struct rte_eth_dev *dev, uint16_t queue_id,
>  	struct rte_eth_rxq_info *qinfo);
>=20
> diff --git a/drivers/net/intel/e1000/igb_ethdev.c
> b/drivers/net/intel/e1000/igb_ethdev.c
> index c65a468b26..92ef9f2f7e 100644
> --- a/drivers/net/intel/e1000/igb_ethdev.c
> +++ b/drivers/net/intel/e1000/igb_ethdev.c
> @@ -4809,7 +4809,11 @@ eth_igb_set_mc_addr_list(struct rte_eth_dev
> *dev,
>  		return -E_RTE_SECONDARY;
>=20
>  	hw =3D E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
> -	e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set, nb_mc_addr);
> +	/* with VFs the MTA also holds their hashes, which the base code
> would drop */
> +	if (RTE_ETH_DEV_SRIOV(dev).active)
> +		igb_pf_set_mc_addr_list(dev, mc_addr_set, nb_mc_addr);
> +	else
> +		e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set,
> nb_mc_addr);
>  	return 0;
>  }
>=20
> diff --git a/drivers/net/intel/e1000/igb_pf.c b/drivers/net/intel/e1000/i=
gb_pf.c
> index e7f77e69da..0232a3718b 100644
> --- a/drivers/net/intel/e1000/igb_pf.c
> +++ b/drivers/net/intel/e1000/igb_pf.c
> @@ -87,6 +87,8 @@ void igb_pf_host_init(struct rte_eth_dev *eth_dev)
>  	if (*vfinfo =3D=3D NULL)
>  		rte_panic("Cannot allocate memory for private VF data\n");
>=20
> +
> +rte_spinlock_init(&E1000_DEV_PRIVATE(eth_dev->data->dev_private)-
> >mta_l
> +ock);
> +
>  	RTE_ETH_DEV_SRIOV(eth_dev).active =3D RTE_ETH_8_POOLS;
>  	RTE_ETH_DEV_SRIOV(eth_dev).nb_q_per_pool =3D nb_queue;
>  	RTE_ETH_DEV_SRIOV(eth_dev).def_vmdq_idx =3D vf_num; @@ -229,9
> +231,57 @@ set_rx_mode(struct rte_eth_dev *dev)
>  	E1000_WRITE_REG(hw, E1000_RCTL, fctrl);  }
>=20
> +static inline void
> +igb_mta_set_hash(uint32_t *mta, uint32_t hash) {
> +	mta[(hash >> 5) & (MAX_MTA_REG - 1)] |=3D 1U << (hash & 0x1F); }
> +
> +/* Rebuild the MTA shared by the PF and all VFs from their lists; call
> +with mta_lock held */ static void igb_pf_restore_mta(struct rte_eth_dev
> +*dev) {
> +	struct e1000_hw *hw =3D E1000_DEV_PRIVATE_TO_HW(dev->data-
> >dev_private);
> +	struct e1000_vf_info *vfinfo =3D
> +		*(E1000_DEV_PRIVATE_TO_P_VFDATA(dev->data-
> >dev_private));
> +	uint32_t mta[MAX_MTA_REG];
> +	uint16_t vf;
> +	int i;
> +
> +	memcpy(mta, hw->mac.mta_shadow, sizeof(mta));
> +
> +	for (vf =3D 0; vf < dev_num_vf(dev); vf++) {
> +		for (i =3D 0; i < vfinfo[vf].num_vf_mc_hashes; i++)
> +			igb_mta_set_hash(mta, vfinfo[vf].vf_mc_hashes[i]);
> +	}
> +
> +	for (i =3D hw->mac.mta_reg_count - 1; i >=3D 0; i--)
> +		E1000_WRITE_REG_ARRAY(hw, E1000_MTA, i, mta[i]);
> +	E1000_WRITE_FLUSH(hw);
> +}
> +
> +void
> +igb_pf_set_mc_addr_list(struct rte_eth_dev *dev,
> +			struct rte_ether_addr *mc_addr_set, uint32_t
> nb_mc_addr) {
> +	struct e1000_adapter *adapter =3D E1000_DEV_PRIVATE(dev->data-
> >dev_private);
> +	struct e1000_hw *hw =3D &adapter->hw;
> +	uint32_t i;
> +
> +	rte_spinlock_lock(&adapter->mta_lock);
> +	/* as e1000_update_mc_addr_list(), but in one MTA write that keeps
> the VF hashes */
> +	memset(hw->mac.mta_shadow, 0, sizeof(hw->mac.mta_shadow));
> +	for (i =3D 0; i < nb_mc_addr; i++)
> +		igb_mta_set_hash(hw->mac.mta_shadow,
> +			e1000_hash_mc_addr_generic(hw,
> mc_addr_set[i].addr_bytes));
> +	igb_pf_restore_mta(dev);
> +	rte_spinlock_unlock(&adapter->mta_lock);
> +}
> +
>  static inline void
>  igb_vf_reset_event(struct rte_eth_dev *dev, uint16_t vf)  {
> +	struct e1000_adapter *adapter =3D
> +E1000_DEV_PRIVATE(dev->data->dev_private);
>  	struct e1000_hw *hw =3D
>  		E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
>  	struct e1000_vf_info *vfinfo =3D
> @@ -245,7 +295,10 @@ igb_vf_reset_event(struct rte_eth_dev *dev, uint16_t
> vf)
>  	E1000_WRITE_REG(hw, E1000_VMVIR(vf), 0);
>=20
>  	/* reset multicast table array for vf */
> +	rte_spinlock_lock(&adapter->mta_lock);
>  	vfinfo[vf].num_vf_mc_hashes =3D 0;
> +	igb_pf_restore_mta(dev);
> +	rte_spinlock_unlock(&adapter->mta_lock);
>=20
>  	/* reset rx mode */
>  	set_rx_mode(dev);
> @@ -319,44 +372,40 @@ igb_vf_set_mac_addr(struct rte_eth_dev *dev,
> uint32_t vf, uint32_t *msgbuf)  }
>=20
>  static int
> -igb_vf_set_multicast(struct rte_eth_dev *dev, __rte_unused uint32_t vf,
> uint32_t *msgbuf)
> +igb_vf_set_multicast(struct rte_eth_dev *dev, uint32_t vf, uint32_t
> +*msgbuf)
>  {
> +	struct e1000_adapter *adapter =3D
> +E1000_DEV_PRIVATE(dev->data->dev_private);
>  	int i;
> -	uint32_t vector_bit;
> -	uint32_t vector_reg;
> -	uint32_t mta_reg;
>  	int entries =3D (msgbuf[0] & E1000_VT_MSGINFO_MASK) >>
>  		E1000_VT_MSGINFO_SHIFT;
>  	uint16_t *hash_list =3D (uint16_t *)&msgbuf[1];
> -	struct e1000_hw *hw =3D E1000_DEV_PRIVATE_TO_HW(dev->data-
> >dev_private);
>  	struct e1000_vf_info *vfinfo =3D
>  		*(E1000_DEV_PRIVATE_TO_P_VFDATA(dev->data-
> >dev_private));
>=20
>  	/* only so many hash values supported */
>  	entries =3D RTE_MIN(entries, E1000_MAX_VF_MC_ENTRIES);
>=20
> +	rte_spinlock_lock(&adapter->mta_lock);
> +
>  	/*
>  	 * salt away the number of multi cast addresses assigned
>  	 * to this VF for later use to restore when the PF multi cast
>  	 * list changes
>  	 */
> -	vfinfo->num_vf_mc_hashes =3D (uint16_t)entries;
> +	vfinfo[vf].num_vf_mc_hashes =3D (uint16_t)entries;
>=20
>  	/*
>  	 * VFs are limited to using the MTA hash table for their multicast
>  	 * addresses
>  	 */
>  	for (i =3D 0; i < entries; i++) {
> -		vfinfo->vf_mc_hashes[i] =3D hash_list[i];
> +		vfinfo[vf].vf_mc_hashes[i] =3D hash_list[i];
>  	}
>=20
> -	for (i =3D 0; i < vfinfo->num_vf_mc_hashes; i++) {
> -		vector_reg =3D (vfinfo->vf_mc_hashes[i] >> 5) & 0x7F;
> -		vector_bit =3D vfinfo->vf_mc_hashes[i] & 0x1F;
> -		mta_reg =3D E1000_READ_REG_ARRAY(hw, E1000_MTA,
> vector_reg);
> -		mta_reg |=3D (1 << vector_bit);
> -		E1000_WRITE_REG_ARRAY(hw, E1000_MTA, vector_reg,
> mta_reg);
> -	}
> +	/* the message carries the full list: replace what this VF had */
> +	igb_pf_restore_mta(dev);
> +
> +	rte_spinlock_unlock(&adapter->mta_lock);
>=20
>  	return 0;
>  }
> --
> 2.25.1

