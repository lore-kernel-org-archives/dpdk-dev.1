Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DDE606A33A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 08:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PlwIRCf1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0814E4027D;
	Thu, 10 Dec 2026 09:51:44 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 31CD040150;
 Thu, 10 Dec 2026 09:51:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796892702; x=1828428702;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=kLWSmdoefu5shjlVrYh77a4HGWFBpX8twAq1JLJqtIo=;
 b=PlwIRCf1nv6SCBcCF5QHHRVjtazbM8Pg52WMLUBEbY3YG6tnKSQsyLVD
 5pzRf6O+hOB9eY3JurBjwUSKmK7h+fkvvAOUxk06Yo0XFPsAY8mFlwcUP
 vQFT3BB/g8Ij5IbCXBuu8paX5s4f33qCkDaervAxBBLIbcVkerFCEb2q4
 HkKcMXtxJYg/+ZWWCy7mjsSY6qT2CA1Q3l3xqY+rzI7DiKjWne0ElZeTO
 3i6VKCCK7rAhdXRHnlhjWVSvaPj0ttiHivY+Z+hVFnDM5RmEP0n/RwnfC
 HEubQMgZFOs0dYUJh6fuBtgmZTt70AZNFBJkQaFlRP3lZWWOO/wR+Rzhw Q==;
X-CSE-ConnectionGUID: IiaUgYDdScycDe1abAC5SA==
X-CSE-MsgGUID: 9ijlYRB7SymSE49+Ir3Zwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5777171"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5777171"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:51:26 -0800
X-CSE-ConnectionGUID: 59sxWjPWRSm0PuWsXe8V/Q==
X-CSE-MsgGUID: aRDd1+zST9yKVni+U3tymQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7016917"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:51:24 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:51:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:51:22 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.9) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:51:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ef1mhBrzHiHVqrfsn/XIWiihUZnHy6/FYjCpufLldKLsMDde0ajEhArwwgIJz1u/uziIHjgRPxDpZURRSum5Or4yfY8S/q6ahwOeqwlAfSXFWVDQ5GDkOZQ8HUODhp8OoPJ0VGEhIx0zdQHy4JpDkApU+gfM1TLCeGjiIFFIL7gg8rm+wQOeMXHeVqIGFy9PcLH7OIbBQndskdyUft5W76w9sYsqAeKChTejMVX22FsE7YJg3DZ0gjoU4sUBoYrB9abvJ2zqd9Q5mYvuZxP+TVUWktSD6OBCHiOikNG5uTe8G67XAZdiGXk74ZLL9RX9OJCWH8tznLZzzi/3beeblw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ayyca4d4ppqzr/iFNXD0Dj+g3ugzxPFUCvLbxbRlA4M=;
 b=yXOdchHJcRTQ8yMEBvTjjPDWlSCUW2wy6y8As/aew1cvgeysLjBo7DTqivqxYo30SGSDLwo5LTZgx8/lsyzUnheht5vsA12AnRVCZfN+JGXBZ8Fg9HK+sEfohTTQRHlSEJV/nbzLJsKQ9jyuTWOxlkX+nx8IXARfAqIpZs80wI8nqf+TeVSezDRdr2pVVWL5yCqqgbCsBqpG/FJSecSXt0ufumYZL7m6AAQox9hHSFov4klPrYs+7PfeYV7tfnHhjbfPGZLBa/2v3GUJIEW4+hIBI5NlRo5ATslG2bqQbMJuCR8Jhm6BTNc1tsiutIHuhbjAJhBBgVxn7ejZHAAaGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SN7PR11MB7566.namprd11.prod.outlook.com (2603:10b6:806:34d::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 10 Dec
 2026 08:51:14 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 08:51:14 +0000
Date: Thu, 10 Dec 2026 08:51:08 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Morten =?iso-8859-1?Q?Br=F8rup?= <mb@smartsharesystems.com>
CC: Vincent Jardin <vjardin@free.fr>, Stephen Hemminger
 <stephen@networkplumber.org>, Yipeng Wang <yipeng1.wang@intel.com>, "Sameh
 Gobriel" <sameh.gobriel@intel.com>, Vladimir Medvedkin
 <vladimir.medvedkin@intel.com>, Pablo de Lara
 <pablo.de.lara.guarch@intel.com>, <dev@dpdk.org>, <stable@dpdk.org>
Subject: Re: [PATCH] hash: fix C23 build with Clang 16 and 17
Message-ID: <axpn_LPacpVzfy4Q@bricha3-mobl1.ger.corp.intel.com>
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
 <20261209113432.459e1e44@phoenix.local>
 <axnT10nicsY5zLPy@l30177.home>
 <98CBD80474FA8B44BF855DF32C47DC35F65B79@smartserver.smartshare.dk>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B79@smartserver.smartshare.dk>
X-ClientProxiedBy: DUZPR01CA0275.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::6) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SN7PR11MB7566:EE_
X-MS-Office365-Filtering-Correlation-Id: b4fd591d-618c-4b6e-cbf8-08df569abf2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|4143699003|11063799006|22082099003|18002099003|261026121527099003|56012099006|261028144727099003|261022105027099003|10067099003|261022075727099003|261026140227099003|41080700001|15866825006;
X-Microsoft-Antispam-Message-Info: zxrWFMgjX7+oIwKSZfoJESknUm/V3fYTkP5HBtkuxqvaPoE4IygNZ2SfrnGROlcxFcTGHn1oc/uEg/T7Q+A38Eb5g+dHJR4rZJ4eynwFBP7MKwU0MMs8ctFa9THIXvp2ohWBnMhg6PIpesliG0+h6SFl3i+P2U3Kukv5EI3Z1vtYnJLYF1PajwPtvdNpsNUeX1TzRKvBBs0VBrPRiWqYUZ5o6wvEc8yomCLwVxsbRYrl6NBzblrUN+pqVfgshbEVYVIERfpTsW94r19RxRLcRaMq6y6VSDdRIhHKj6cYXDX0IU+dbTnLilyMQOOkHL0+TiZoI/X6djKFFq4zYoBDBLAqKaGyrsz55dbDME3hWyCScC90LQqUNJ6OxqlOv92d8pwtzQyKNc93A4zthFxcqUzw+HUILjaLa3C/2tT2264jqeseoKUvMA/WGHyuy2Ch3PTRjwR7Lx0UiTqTB88OAVSV8kZEDOiCir0nsi9/OvyIP+heJlJBljMhE7w3BTZAoG3TZUTe2323w7ZhIgHYjn8bhVeMhG/yloWWE2L4F3jN1R9/YK6E2N8Nhaq6iegkNlt4ZnU/Bv12KQ+Ox7JwARVX9ev4+hKuIgpg/n53GSQQlejBm2CsUZyuX/CylfGjz3qNo89wjRbrzvFEZdVXOSQ88TQDXhVnO86kTv3zSlVGlY5WV2qNra9Nxw/oF059qMJkLeRBnPwbbF3vEt1UCvfqtJ/h3132gMnedJGBemG+3UXahGUmwH4C2fdNsqqt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(4143699003)(11063799006)(22082099003)(18002099003)(261026121527099003)(56012099006)(261028144727099003)(261022105027099003)(10067099003)(261022075727099003)(261026140227099003)(41080700001)(15866825006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?g23N+9E6acxoIqz62NN8xaVGHepJReLzt1UmA74LbLvnGhc//xL2Cp/QCK?=
 =?iso-8859-1?Q?hnrOBEj/rmQhT9S4b5DHvtZ7i15QrUJGPl7Ad02wvKbX9W2ipVUV8V1pd7?=
 =?iso-8859-1?Q?Yg7Svv4GPJAFnU/9WPZ5/1LnnIOxgVNcTM/emHwsKrcyXT27IEFEangOuT?=
 =?iso-8859-1?Q?DHO1yOB0oUZYzXUoqZOKvuAYsPqMZE+UTJwaT/FuRl3ZPCBCA9A+Az4WIN?=
 =?iso-8859-1?Q?UL3polhL6pevy16DzEytVKk2bPynmxWIc+CTxBNYC0FGUr1agfwQaSolvD?=
 =?iso-8859-1?Q?SaJeCuaHBg1lviAYk3mTL1Pl/2UjEycugSHUPzfmTCZwA5FJNjg/Ohnpol?=
 =?iso-8859-1?Q?i9XixQSDLVASw6rT2N/i5s55W9qIescQ77hJCMVZLCDqcK7AP7iJ62W5iu?=
 =?iso-8859-1?Q?exBpw5DmG3e5mJTGwJCkH7FFVOKhGDrDUVN/ksLmEYC89ohK0aHugFcF+K?=
 =?iso-8859-1?Q?ZHp5aHR29nOMyWMEKenKUySA5RhXj45uyPuGgrCbEix1haCy7KhLB5rDDP?=
 =?iso-8859-1?Q?yWTq9lPX56Ip+Njb3LX/ZHLiMOaMEFo0lmfbc6eQLLx1XN2qo5vmA4Uho/?=
 =?iso-8859-1?Q?4itR62Cf25TKmDGsKbhoWvRk0Fkm8FFpQPGEu+ihNbKOHOD2fwk+TR7Ol/?=
 =?iso-8859-1?Q?JRcJ4hRiVb24H9M4BP6s1RqpCktMtYjC/3zPc28jPP0pxGQvWHZv7RvaS4?=
 =?iso-8859-1?Q?6rBB4oesES32EsedVBpiclouFl1S9SWZ/FM6Xz6oBCbaHIL/vaOPX2XZtf?=
 =?iso-8859-1?Q?gR/64MEMDhjjBbANX7aMH8NIeRLa3QyNvB2VFjMxkk9C8j7x1FwQ1FN59W?=
 =?iso-8859-1?Q?G65z/dbSK58qQTd6u+cnAGAdLHkm0ntqcdOnnYLb+A67AopixrHzUxkbLH?=
 =?iso-8859-1?Q?Tb0P1tmRPGpZqDERV5vU5nnvOR7an3f235w1whPIXZfdiKGjxIB7sqxH9y?=
 =?iso-8859-1?Q?MWplLmvwziPIZwwoI8D/v0jTG7WAH2OcWP2maYWLoUSGySF5+t+DB3lPmq?=
 =?iso-8859-1?Q?/n2Qcv+jTcW3cIPLolx/AzMUKufuABnyHAByGjGdwxjF07sJ/eLjOPmaWF?=
 =?iso-8859-1?Q?7REsjASwea0yT2jLLP5qVvoNNIQYDnTn2Mc5XhL/t3mlfjUOeD8+1HVV1i?=
 =?iso-8859-1?Q?Btj6wWByEecpDVEWoLjGNoSOdiQqq0uRj7aIF9PeEWFLspW56MuspqPmcK?=
 =?iso-8859-1?Q?+C47Pfr2b8MghJsqqpHncaWJ8S/amr4jb8pStsHhsxhZRlbBbNpXVsr9I2?=
 =?iso-8859-1?Q?ICeRfnKZjlEZnhbA0JTjYDYB4mytb+vW5jAoEPR6fcOOPjLzOo5VnPkHyj?=
 =?iso-8859-1?Q?dlAMYq5E7FshcF9JYl1WdYGWBCN6zHu7mrZQZHDVK9kZZCZWZD9Y5cgZVw?=
 =?iso-8859-1?Q?vEH5/GNKL3FMEo2Q3H85Pv/2QVYrh+76AUCJNdNSyiX92fVJyvNHcyzm9h?=
 =?iso-8859-1?Q?8S/YnVQO6rPT91K20mXZ5B9DT0R8cY9bFbhkYZ1jEGMHQTpHwiWrQGZ2tK?=
 =?iso-8859-1?Q?h5o2MonCr7GKu9OIyEMoca9HpnwHKDl9DenNDQRKnObho6NmqHjnBjnTu/?=
 =?iso-8859-1?Q?n39CYsgNMomcfeNvT3YAeHJGUDvh9rJsxFXKwOZCIQ/52N/S8WcWCI5LhI?=
 =?iso-8859-1?Q?tyFNZGwnFt/2j+5KT83Hw8wkjCQUPKVGNW5GTKefVyFWqcL1y2pZYDENjG?=
 =?iso-8859-1?Q?UJNKHJ28yRNDQQfrMZryzHaaOIGnJ0CEe6hsGud8xMFUtEkmBA1iN/u5+h?=
 =?iso-8859-1?Q?QacFO64GUw0/DhSr/2qFWUN5tG6s+HbbGPUrQvJ+UOOu7jNlJVW+/wbNjN?=
 =?iso-8859-1?Q?348zW8Oh/c05yPux8GP1lzeb8P8dJTo=3D?=
X-Exchange-RoutingPolicyChecked: gWGEUwvLNWStCJ6iCHuLyd9xW2MiIVv9iU8okXWxj2boGfCjcHqcnM8iVZRdF92wtChCzrejfyxTNoNO8/UCgIFN8l9ZIXhVVvQk9f0aUAqH3ckDCh2zTKxc45GtEbbVh/aYoKqqWxjY84wLmfW/s6oQrBgcfOP3ZEXoeK+iQL6d7UVJZJc7LPeOwKlXtl8imsW0/rHDLVPMoZqfjo8PZH4pfnaypzsMS8pSlSg87EQfHljVtorxLrDmb3AIhA1PAb5JnJYOiCZ6uo3cIKBCwEdJIqAB/i56p5108UPClHQ72pZIify+s+AOmVxFLox0JQTOVkq1knGJMU1mUeBbiA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b4fd591d-618c-4b6e-cbf8-08df569abf2a
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:51:14.4559 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 03Cs7p62Cc/GdZHXwrICDWcsT/S0evmVAJ1qhH6eDW6bvBE4NR8EY91xIRMDJJiIElblk7LE6NGIhvUGuehhydhQIN1cq70jRj8D8bd+ogI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7566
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:21:12AM +0100, Morten Brørup wrote:
> > From: Vincent Jardin [mailto:vjardin@free.fr]
> > Sent: Wednesday, 9 December 2026 23.19
> > 
> > Hi,
> > 
> > > This only happens with older versions of clang, not reproducible with
> > > current versions. What version are you using.
> > >
> > > My concern is that it is not worth adding noise just to work around
> > > a compiler bug on an old compiler.
> > 
> > clang 16.0.6, the clang-16 package of Ubuntu 24.04.
> > It is used by grout's CI.
> > 
> > Agreed that it is a compiler bug but this cast does not change the
> > object
> > code so I'd prefer to "hide" this compiler bug instead of fighting
> > with the distro's packages.
> 
> OK.
> For clarity, please keep the original code, and add the workaround wrapped in a "#if CLANG VERSION < XYZ" with a comment describing that it is a workaround for a compiler bug.
> 
I'd disagree and tend to support going with Vincent's original suggested patch.
It's only adding an explicit "(bool)" cast - not exactly an ongoing
maintenance burden, so let's just add the cast and not clutter the code
with ifdef's etc.

/Bruce
