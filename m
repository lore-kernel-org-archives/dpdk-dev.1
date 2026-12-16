Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE18606A322
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 15:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BQ6akea5
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B4FD740245;
	Wed, 16 Dec 2026 16:54:39 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id 8211940240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 16:54:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797436479; x=1828972479;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Eua21MRJ7zTh49X7oG1RlGO5cW6B68u4E3FoUf5KlPQ=;
 b=BQ6akea5eGMHewrPHJ6BHP7kiyPdKmdJFmzoA8tvouZTR2h1vK2V2x7s
 CA8hLvrXZNbziYG9PfmabCoI3OUm1BnD1hXwPiQ9YwUFbCSPaDUDI2ILI
 L2W39Ird7Er9LZMXoSgPUD3F07w/Eu5n5nqh0xWyqxfrt6Fio+aGVca0t
 Z77S/0ZbD79iPOYeTGxTsUwpbhrVqOla0zM9b/kTMhn6UiJTOC1dAPQe5
 Wi5JAXIGcY2oxBK6wMHqfigusH94q1bo0We1G0GWJMUxM8R4NBoWjsO95
 ucLnFvEqSFc4x6mkaIBudyYqqE2yjxKiu/EDEpWnP3hWyQjJcOr/Iw2s5 Q==;
X-CSE-ConnectionGUID: k1QXxh2uQzuV/MVlb1MIDw==
X-CSE-MsgGUID: 32ogxTSZQcKwczWbDhpukw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6475767"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6475767"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:54:36 -0800
X-CSE-ConnectionGUID: Nj3MY8KOQ6u4w09Yerl78w==
X-CSE-MsgGUID: ajj73WEFTGukbyZSvkt6Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17444707"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:54:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:54:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:54:35 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.12) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:54:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kAwFrTQn96ZTDU8H87PYIJ9zoNvENDlGXfBsIU9mzfiRKcLoUcNKP26k72v6lfM5jZsjmCdzXLtGLCI9gxNOMTJzGSRt3rwyWUDcsVwUH7QesXqgc0eMWX8WFnxnEPDSVxhPJ6mj7pSnt6arZHM/B1F+fxl5dzRuDGFsjI9jB9QjFCjDxzbnCstobgJdZ1ohPxlaKDdQl8uWA9CBQ7AN+QacXoScqu9eGfTs4Xq14hM7TlDHaH8U+yUUA5YyeSwuR/T/hNgzaJfelxkKWcBObxlSP4+OGWOh9YfNJrubjw7lAw3+PdbZaStcYFaMeWccvlCi7BR4bTuHIfDSuMnXPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Eua21MRJ7zTh49X7oG1RlGO5cW6B68u4E3FoUf5KlPQ=;
 b=a74oCBr2TzXUQ0zotW/V1eBnY673cOVHvSgEvT8ZCeDrJK8kcg65+OXAfg018W9s3TgluOuYXIvrJgxp6JpVIRool4CDemMJGFZJPzX+cRbzlztspUAxjPR1sBav5dNFfGIRyRi5UJGirc2T99WdlWR349CysO4n8F3l2jLmttCgZHMtn0cW3mNYit02aEqknJp3O1Sjwcc+cSOq0c6mEuhxZOAUM1JUGvzyXt5P8DOlwdYOWdVTvX9YZmFveWszEEn5JjvfbFBpWltP7Ww+Lt2u9knON2yGYpT0IR8+OGGqEJlrZcojPJx78FMwfbna38AuA82aQhhg8wR3iySZFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DM3PPFED6629EA1.namprd11.prod.outlook.com (2603:10b6:f:fc00::f5c)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 15:54:30 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 15:54:30 +0000
Date: Wed, 16 Dec 2026 15:54:25 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Kevin Bowling <kevin.bowling@kev009.com>
CC: <dev@dpdk.org>, Thomas Monjalon <thomas@monjalon.net>
Subject: Re: [PATCH RESEND 2/3] kernel/freebsd: add single-vector MSI-X support
Message-ID: <ayK0Mapkrr2_0YaD@bricha3-mobl1.ger.corp.intel.com>
References: <20261101232154.94354-1-kevin.bowling@kev009.com>
 <20261101232154.94354-3-kevin.bowling@kev009.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101232154.94354-3-kevin.bowling@kev009.com>
X-ClientProxiedBy: DUZPR01CA0338.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::8) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DM3PPFED6629EA1:EE_
X-MS-Office365-Filtering-Correlation-Id: bea3ede5-8cd8-4746-2ed5-08df5b8cdef5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261021135927099003|261009220027099003|261009221727099003|261009221227099003|261009223327099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: sUH84V3XsSeJqehLzS2u3NELvvBhvzZ3Ul5RsMFUQolaxGYhSmI1egFqtauP91E8aZVAS6/8yGc5N6LfiyXWirYO7Oz7ls+bAFTFMmsQj7EcraSNqa/WdH9cdNRtIQOeqWYYAVK0wSm7EihukILtO43wq0i3ZbyDF88moNL1SAsKh9Q8VlzUiRTwd4Pgt079FqWpISJiLIxegm+6wcWNr/dAsrLvTX1nYDTFR2BXKMespapBCAxREgeXqoUgYsQRxLuUd4TQM+DgJZR2evaOA44yZy5mPqoeF9LxzX78/MbhjRjk8PFCPO6GIGxvNpgib5s38nX2MLYsvHqOkpXWKFJXrYFBxKCHsLDlvMJD9nfGXL0o5BNzW4J1Tx1vGJObnMbzAs8fVxqe9JbhfOPbf/OFvoA3BZTu/R7N/+STlz2VOSymq545TiPrO0HyTJbkXiNyqVsHpoxqRrGrYQrGYQyZNkJq0J1BgbPmtmNp+9gXec2KwODf5/xwJty/wRjPUYp3C0kL8eVAg/D6bpfEWQ2lZ2C3Y2pByJEiX5bnTHXf226XKhI31XcpOM/fduN49mUlOxxQTz18n6PjzJIuGvXm5DsDH6or6bbrBPOXZ+yWioOxYlQR0n+hs2qWU7QdKU8/XkHqu6RJEDpYXvuvwgIyR17NcOstaUX0zsE5Ztw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021135927099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BSrwYhn3kBAcwOQdUZ8VyMqC+t82dvzh/S+oudtzD3EbjYE5wUq1eJIKbBPp?=
 =?us-ascii?Q?nH8KaLeIpedpcVT0KG0f2Yj7MhdVlMIRP6p7q3JHeeX2A5oZXiRtR0AS4ksx?=
 =?us-ascii?Q?5GmX/2ARFEWJYntQSQnYUvXTOHofJc7e0zkrHsiS/ZPv3nlazSmMfQmJUo4D?=
 =?us-ascii?Q?EDGyWDiTKNHgIpTMY1WIk0UNHTnr+CvebuubJwxxGL+LWEZCJORc2FJB78+X?=
 =?us-ascii?Q?7fBG5XoXf9B3FooSoB63ky3S4MQZhystmN4Fpk6px4c4i+sU0R5D+WM2zaRG?=
 =?us-ascii?Q?zrHDlmNONi1waCL4p3LHyj03py3v1XrysFN0CJo3GV3kjsPAHMfKpGladGR0?=
 =?us-ascii?Q?L7w+tlX95/KEZT2iqZ92kXjOItCm2JqjH7+TfuQgvtHIpr9f5tBE2avdejFF?=
 =?us-ascii?Q?mjJW2p/vY9Fv7Hair3sBOubVWEK9lz0rKfK5h18TgIe8aGCkmy5ZaiNO8cwJ?=
 =?us-ascii?Q?D0UUXqEmMVgn27ptIe8qylVZSm9far+TWXX+nQiZbj1IkfKrgrT9qpbxaYRI?=
 =?us-ascii?Q?VDLWJqrdqXn9cRSFRFep1d28TBC67J5NDmioWjOH3gtrOcrTaAlqf74m2Zd1?=
 =?us-ascii?Q?R4LpfTL3bfywCW/M1nns98lps29M6dPS6HhwyzlCIas+JIrFkeIk6Sn35ogL?=
 =?us-ascii?Q?5HKP1/mj2RF0Me4Neb6w3+wIXKL0yKSEZwpSPl9yIkdb8BFO7s8JGNZ1Qilo?=
 =?us-ascii?Q?OkYUpr7IklE7ImOSK2XTgprvWo0fpoVMDLkBtO/yQ3hnITPMDovvGHdXXGk0?=
 =?us-ascii?Q?lmZVLdAtm0cctR7qw1cn224NgPwyj/HKFxUBom4DlQ7/E9nz96Cj/uZYbL5E?=
 =?us-ascii?Q?jUL7Xilz1YdO3A6yqis15Z9yO247wOkmM+6eGrI+ai46vKSocxtH7igKUBx2?=
 =?us-ascii?Q?QTl1+oIh5I4Rmb3OS3cIT8qD+fX2e4YwP/22ZTUlz0WjR9/xJPM38ollRDIP?=
 =?us-ascii?Q?EZ/w7SXpGrYT8ZVWo2hlasdyL/hHtPgm8Cn/fFfpKZVXnXBTyYtMYuQP4C7o?=
 =?us-ascii?Q?fg+jMQCEYqMrN6I9RfALe25JdJSX+MSWXcLOLQ8N3ituLnRUhoHcvXMOaeoU?=
 =?us-ascii?Q?UMZyQJYze+R5ibQ+G3YPqLRzDEVlThu7TaYlyUaItUV+ijmHHDOSkpUS0P1g?=
 =?us-ascii?Q?4gQLheTrm5pykUGYTZ5XW0dR+An7ItFySBm+CvhZzjFg/tVD1qlDaRtzcDhc?=
 =?us-ascii?Q?7GevkGyAuKvxmJcIvMy5U+7XYAxCycWL+Vjue3nGVC01wQq+euZOQ3bSq02+?=
 =?us-ascii?Q?ddLLiVrhz/Gf0GX/kU5nlwtbJbY2KFHtMhP5FnH+l0aa+VZybX0gL/cHjbB3?=
 =?us-ascii?Q?qYTT4eldI8E8zwq4kZsAJFuo5xCUKEQPc0kNaqMhyuQPyBNkpGYAMWuQQrt7?=
 =?us-ascii?Q?MNoztrHtNiJrrJtwBBc8BktKYb5bFARBDJZl2UQhBAFFQPb9nezRvFG+xarZ?=
 =?us-ascii?Q?Asgr+7Twm9TnD8qM7S+TMeuBkNwCHeSnWOiYIscGMU2CU744JaTWTKOCCsAj?=
 =?us-ascii?Q?Jp1d8kr2lFubXiuCTv7Mt/Ls/h/YiiM52yzxO4fjY6gizF0fYZmFt1GncRpZ?=
 =?us-ascii?Q?gX8BVkFgAjpTOh7tryPG2OPt38g6L6zOd9jC6LWMYg49GXBGLL0OyjGUUmbD?=
 =?us-ascii?Q?y8xVaGU36C30wyBlxjqk3gFz3hcba53Fn1uyTxO80/INhNB6pFFyeoxjC1AJ?=
 =?us-ascii?Q?do2RiY+RjPhzTyt3Tp8eE5hRpP3bQDgvHhImorrcSwXBQh5iY+aeWqnM5yNN?=
 =?us-ascii?Q?a+mKeQ2BTnlSr20iJXxoGk9Zfq3iGCQ=3D?=
X-Exchange-RoutingPolicyChecked: Em0CJtiY9tPusZEvRleI4e8+bQQYtt2Y1/kYE9J9s5IPe5/l4lQspqXLpCtSJuiMctMRQ8Eyr53Ottz3Z54tS4I9qTncGPN/HJKb1vcv/k0vc+6v3jTEJRLCZQGAdPksXX/x/fkx7xUOGn3V4tARa7fBVDk6rM8tlXTz+/UV1paPlcyGmtt22KMk3jpMK7cP5I8bt2c8x+eFbGGIBpyIz5jJI232NQcWIM488TEWkPsxY7bGSSdNSNzC2Fo9bO1XlHVt5669RVG7Yq5TX0HztPEEF6UX+fgilBsOveSKcrKD1AD+qGfcwo2Fi4JjmQnyyZnKPhZGAT2LEsGnAVq6pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: bea3ede5-8cd8-4746-2ed5-08df5b8cdef5
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:54:30.6999 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aJbs7c0gPRZLTaZYmTuuZZffOh1JgbjMwuAFUy30xs3GbFn8Qvqvaudd3/2KdQfuZ7ymssbMab2ziIAA0FyW124XqQDeXZUENOnU9pcDNUI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFED6629EA1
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 01, 2026 at 04:21:52PM -0700, Kevin Bowling wrote:
> Add an optional interrupt interface to the FreeBSD UIO module. A writable
> file may reserve MSI-X vector zero, enable or disable its kernel handler,
> and receive a cumulative 32-bit event count through read and EVFILT_READ.
> Device-specific interrupt acknowledgment remains the PMD's responsibility.
> 
> One open file description owns the vector; other opens can still map
> BARs. Serialize BAR allocation and IRQ lifecycle operations, preserve
> pending events across failed copyout, and release the handler and vector
> when the owner's last reference closes. Refuse detach while device files
> remain open and publish initialized device state atomically.
> 
> Enable bus mastering on the first writable open and disable it on the
> last writable close, including process exit. Preserve DMA across temporary
> BAR-mapping opens, duplicated descriptors, and secondary processes.
> Read-only opens neither enable DMA nor retain it after the last writer
> exits. Disable bus mastering before publishing or detaching the device.
> 
> Use PCI interrupt setup and teardown to unmask and mask the MSI-X vector.
> Support control events only; MSI, INTx, and per-queue Rx interrupts are
> outside this interface.
> 
> Add a hardware lifecycle regression covering ioctl permissions, mapping
> and descriptor lifetime, ownership transfer, fork, and SIGKILL. Document
> that applications must retain a writable descriptor while using DMA.
> 
> Signed-off-by: Kevin Bowling <kevin.bowling@kev009.com>
> ---
>  MAINTAINERS                           |   1 +
>  app/test/test_nic_uio.py              | 140 ++++++++++

Not sure about this new file.
Can you explain more the reason for implementing the testing using a python
script. This does not integrate with our existing unit tests, and I would
worry it becomes unmaintained quickly since it's very BSD specific, and
needs to be manually run.

>  doc/guides/freebsd_gsg/build_dpdk.rst |  25 ++
>  kernel/freebsd/nic_uio/meson.build    |   2 +-
>  kernel/freebsd/nic_uio/nic_uio.c      | 364 +++++++++++++++++++++++---
>  kernel/freebsd/nic_uio/nic_uio.h      |  33 +++
>  6 files changed, 531 insertions(+), 34 deletions(-)
>  create mode 100644 app/test/test_nic_uio.py
>  create mode 100644 kernel/freebsd/nic_uio/nic_uio.h
>
 
<snip>

> -int
> -nic_uio_open(struct cdev *dev, int oflags, int devtype, struct thread *td)
> +static void
> +nic_uio_irq_disable(struct nic_uio_softc *sc)
> +{
> +	sx_assert(&sc->lock, SA_XLOCKED);
> +	if (sc->irq_cookie != NULL) {
> +		bus_teardown_intr(sc->dev_t, sc->irq, sc->irq_cookie);

AI review flags that the return value of this call should probably be
checked and errors propagated back.

/Bruce
