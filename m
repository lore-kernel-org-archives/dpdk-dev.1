Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F51606A339
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 12:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TeBZYsAn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6C683402E7;
	Fri, 11 Dec 2026 13:13:38 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 41357402A4;
 Fri, 11 Dec 2026 13:13:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796991218; x=1828527218;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Wr50SNL6T1+M/UQaKJ+lhKnSWLYgaXTOe2ILy5mfcM0=;
 b=TeBZYsAnJpyJWg6MJp2Qky1Fh0fuBJwIpUtLsu0Mc95LMjdzKOC94Gxn
 EB9XgiEa5pVfxoTBbUkU43kLDepNQqYgYrOtX/FxckHKzHOhMj9UiVn+N
 5bxe1zyYeIi4EfrSylJjlw/rUioZXIUvqIRqF94SnFC7HAdimRKYCAWr3
 JWR3q36lm4UIdozzmLlKWKKAOcbgFXa/JcfyMHpMoCyAPrlV0qz494+VB
 m0V0hlgsqOZtCLve2VllaKmMhfp66hD6BB7hEmpCS41Jv8FdGCB+HEJzy
 EZigOwwUFVx0G1Jzaju3/c/RZj5n0ltcixI4JTHhm8bxubpOnNVd6kWLC A==;
X-CSE-ConnectionGUID: sZaUgUG3QnCJR2YQxJGaGQ==
X-CSE-MsgGUID: Pc/ulQdHQDOMVi7R+Ud/6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6036957"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; d="asc'?scan'208";a="6036957"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:13:36 -0800
X-CSE-ConnectionGUID: e7V1ivSeSeao3jfAg8Fzxg==
X-CSE-MsgGUID: Jfd9eKTVT7GrmCYi04URDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; d="asc'?scan'208";a="15890097"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:13:35 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:13:35 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:13:35 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:13:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sy9xFbUlkgyH3pHwovxbgrZEcfBRFt/1r3F/4qQY2iMwoZxCOyugiOCFlzAi98geW7ZjRxU5lSEebIKIWx7zrFu1I7ZEjBIZpKl3kkaX9UatNVNyHxwk67oRMYnArLxAym4iFfI8jlIv2MEmq9lZGUC2uFuG4pscuWki55jI2a7YPL87lBLANilA4tbX3LcHPpZcHUAZQuN8T1fJncESV9V5cWvNGYGYVCoBAUb9Fp/vZc0OZBo15x05eegNv1ghRDL3JvFjWKbGg9Ln4xdryeLd8fR45gmi3/PuZypxKSAXfYjWAjEJe72vrYD7Z5KZT33kPkHd8fSlOPErd0p2Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wr50SNL6T1+M/UQaKJ+lhKnSWLYgaXTOe2ILy5mfcM0=;
 b=Nl86uytxijes12xQ9n8BL6FZ3pllN0uzFIzLga7EUTWICapNcpHihFWuFh2A+qIdYTmy7vVB7pVr600VAJA/su80zb0b+quGmcgDWPvzFQ2LtucrScUakbSvHawhJpMa82SzBTJbc4w5lriR5VuQaC+8qEwdE6m1O1Dg2NPISGZLZfoF/jKIKPU2AV2Heo1q3CqZZDjkzanWsujG+6pRvm/vqXWbz8iFB0lQbGTBxsIIr+VZFd8sJ12sSyG6evFpQGx7TbmLdodoq8yZ9kAR91vG6TlYPkPil3hCaTPmkOasEi+OXHkB6ERGnNNZWoA3zwNQM1qVadSFDa5ug+ce2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SAWPR11MB9710.namprd11.prod.outlook.com (2603:10b6:806:4c8::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:13:27 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:13:26 +0000
Date: Fri, 11 Dec 2026 12:13:21 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Cheryl Bansal <cheryl.bansal@altera.com>
CC: <dev@dpdk.org>, <hkalra@marvell.com>, <anatoly.burakov@intel.com>,
 <stable@dpdk.org>
Subject: Re: [PATCH] eal/freebsd: set errno when kqueue creation fails
Message-ID: <axvo4cIIkJ4Y7opF@bricha3-mobl1.ger.corp.intel.com>
References: <20261211113530.1597961-1-cheryl.bansal@altera.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="8yTbEY+084z63qoI"
Content-Disposition: inline
In-Reply-To: <20261211113530.1597961-1-cheryl.bansal@altera.com>
X-ClientProxiedBy: DB9PR02CA0018.eurprd02.prod.outlook.com
 (2603:10a6:10:1d9::23) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SAWPR11MB9710:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f7c7e26-3b25-4dc3-6ba5-08df578028ff
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: CeDBmx+RX/7qWY7GgNecso6Euvkyn4CXb9KwsyWrP+7U7qKtRgji6QR/vDAKxiDqAepUBsNCh97qSrAB7oblJYuekCVRGMNXnn1R+O3GpyBYudqQeufYbfpEHm2iw5/fUMJo9SKUjuqYA7kjm6X91FrxNw+pi78hNk8T2PNxNfa3hFINoddLag+0cXUAj1oUWFkEAwmYlHt8+CwLXdoRKbD6nW3LOVy1czcI3fgZYqkd9Iv8ZiAC7VkkhfNj6FsUC1F0IHSJ90Zq1TQWtXJUtDXwOQ/qwo7q92RhJYe1MX/x3K7UkfcCHSyw//eYTK0eWJ7xvmT4PVu7rhhYro9zFhZ+e07XFVLZuj7GxbifU1WdSEenfvkvugNaffbT314dZ31LDqwe7RX1EIs09pO6dtaOMm0SJ2WrZIrzV+h8Co1saGsXpH3uNUOrKg4sa7sk3KWLKIcs7tQfKHpjrNTAveufTyISKmGncAIQK76SL1e0KZfA7lwj0OvclVPx+6bV6Zw4jHkiEFcLFPwRm6mDZTWB23ojoP6pDo6UsSaHDWc6JQWXQ4a1w1VfGci3tWp9m6Rmr6KECeoBQQjPehMuj2TFA89XTcY3YtKOnxbOw4WMC8MBJyEF6q3MGOAO29dijZrc80C0JHGIsBFioLeoFnyGIX+Ca7Tl2xvc5gwalJA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZLcjjNAa+Jel0vYWnLK61YOC9Tj+NDYPkRd6DFOGFo+wtUaJzOxYVEMUX425?=
 =?us-ascii?Q?9dUFiIIl2szMvfIIqq0+ZhFOuzRqGcuX3VKMARMdzDRFPGzuBxEqfPU9tCSE?=
 =?us-ascii?Q?Ftvoefw7NgH08RH13NiB3rFpTdiRrca3cfWhEcFzQut+X9jmnC0TUyyd5KOj?=
 =?us-ascii?Q?h2a5mKBmlDOiaOQ45ByOEgZf1F9ogQuGxbwLLpmJvZ52OgJdAQ6kjb3rCkSp?=
 =?us-ascii?Q?2Su1+AyLBsflQXL33Fl6kodLd9cxGLirPVNHvJ7EkL6NAX2tR4JGkI9aLkHF?=
 =?us-ascii?Q?EdcycFNRm+oROuZo6Sk3y1WQiDAvj+UvQCFW4qsh3Wr88U4HBj/gxG3eM2DF?=
 =?us-ascii?Q?01bycTeH/cXrfzOAi27CPv8I2IJ7xtdKUQ0MUAWQW35REzgQ228vRLfI4Z1+?=
 =?us-ascii?Q?Fw6af3ZIxT2aFgdEXIAm2j96mFFl9AbSr4+QGS4LQzaQq+rur1zpqRI0gt56?=
 =?us-ascii?Q?wiexY/JD0SgU/7RFyoyYbHdhG+CTWbH8hTOzYtdcVPqP8sqfpa2YF6DbebJn?=
 =?us-ascii?Q?gTNtkAQgx5If1fOvaY2I5vsXIahlYtiUazoWEJbro4fM3qB7ldqSB7DFNszr?=
 =?us-ascii?Q?C7W60Lv7pm2fX5hgOSgOrVZjoFso6U7zm3QrkIw/rveKNdbRpOO83oNoG8bf?=
 =?us-ascii?Q?TycTuvXYoBA9ivS6ZfQZYdxpMPZsxkvunID7NWl8DFcNDsrQD+v50u/2YYPn?=
 =?us-ascii?Q?BDbv4O8OrzqlLvLzbKbIyxSgxGwfcxOA3N3JcD1iSATIdX/WK6Mp8BhEqDnX?=
 =?us-ascii?Q?Tv1PwZpB9BOU2EwEFQ60VU936fuOaj9m1f5WIPifhL7D6tE/+HRVyrr72J5l?=
 =?us-ascii?Q?Umt3mvWdFyRwphdKEnbdQA9fhleiR4XQfN7676L+nvqVlYN5Cdx6ceDkyTEy?=
 =?us-ascii?Q?qLqvNageyrk4pVeQq1KCCio1Z3Rxvj53qN9jLIClIsDX/KGhheK3Kg9K4nC8?=
 =?us-ascii?Q?thTx7zj1gfrxvSYHPfOsfvluyB4k5+VVxCwZinwMl2bErQj7AK0YiOKhbomB?=
 =?us-ascii?Q?VZCtX4kyFxLX3jm/pnT9+FQ++ZNH5rxNOMtiGv6CQIoYfVFPJ3klI8U1m9C+?=
 =?us-ascii?Q?sQ7GfuMTXeplbLZif/jlNMihAeRH4QY7XqI4kJg05k6/JjAUlURarL/F94lL?=
 =?us-ascii?Q?S+BzO9nkf4pBBO04Efq7g2Qw6qVsTfQkqC8r9UfMFmZy4Odc9Zz5vjWKZyVj?=
 =?us-ascii?Q?kZHPS4l+jIU1cBzzjotLDrO4BdWU1OwMdgWoypio6iQSHFoo8aMhba5/WkIF?=
 =?us-ascii?Q?Bc7XiQYgevq7wKeqc3gzGjy0OTmArnr2dq0yCIrZnoKDKRK9JPUhPJqNGc1F?=
 =?us-ascii?Q?YSteh8Uz4jXrCj8SXmoA+fO6Kc0p13wx14T9gtuE5r5gmhXegHKOkRYWIKwF?=
 =?us-ascii?Q?r/9qa9qMXRJXcoEH0jIeJgRC6WhFzmEddWIRYTAPFcKkFGfPFFEdx1bWZgA2?=
 =?us-ascii?Q?Yq6iK8EkAIz21p/Pv/dJM7/Di+lwt/77TsejvWdYFIHP5ZslvO2xWxAE/uD2?=
 =?us-ascii?Q?FPcF/kAdbWuByNQd2ZNkuyl6VX5et+XfZDc7e79/+/UTDT9FZz4BBBsm/EL/?=
 =?us-ascii?Q?gWc9e8GR6WnvhB4B01jXnzpAW2lSNrabA3KrIErdtWgXOwcOj1B8f+WNMk9/?=
 =?us-ascii?Q?dHaiG5V+8sXHX8a1+bGjnZvclRTwLMI2DWSsKAzzFNotK1HsUSrF3+lsA5Qb?=
 =?us-ascii?Q?lwG5r/eE/z3s8vSmif5Rnbq/9JvofSvASmYMywGGGTnNwRUgNgJ/nfN9hKma?=
 =?us-ascii?Q?r3pWZp0CqfJAVgJbb9rteN1zfQ5MUss=3D?=
X-Exchange-RoutingPolicyChecked: DRM5jae1It8yHWjVeiJrm90Y8YGKKRheakd9CkXDhzzuTxRSEE78yhRcJSnPLe34RXivjQMhikZRr1qnlvtiP3m2j3tetT3jBVNU7iwfU1MRRobYcWKhpM8f5+7RupMLE0frSNh0mJb8USeUEbIEAlmXKlmEToPeqPGzNFBWk5NGGivX0LhIWa1ho101uxb/I2wz2J3biNqQU7LXwbt4jmIkMp8oV+Nw7OIrp6zDfk5rdnj3DZn1NFPCOcm1Bp2UaOAYdvefyqNCIQ+9NSOZSH9tHvc8UR53fpYKbpBHA9L+q0Wjmy69uWdOhuoSfiVYM4pXDP5wCUgJfVSTpaRWUQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f7c7e26-3b25-4dc3-6ba5-08df578028ff
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:13:26.8087 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IGy+0OBCIMtwWejH85SZxzkYcci4yrNCv7ZMBEia105/iE8diKIuNgbp680el/cOHEhw7tFjP+oO8rFl5PlI5/h+8KuRiudzCK2Y3Nyo6U4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9710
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--8yTbEY+084z63qoI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 05:05:30PM +0530, Cheryl Bansal wrote:
> rte_eal_init() is documented to return -1 with rte_errno set.
> rte_eal_intr_init() returns -1 when kqueue() fails without setting it,
> so the caller observes rte_errno 0. The Linux version sets it on the
> equivalent pipe() failure.
>=20
> Set rte_errno from errno before the error log can change it.
>=20
> Fixes: 23150bd8d8a8 ("eal/bsd: add interrupt thread")
> Cc: stable@dpdk.org
>=20
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
> ---
>  lib/eal/freebsd/eal_interrupts.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

--8yTbEY+084z63qoI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEE2AojOszsI9SFCeVrk5j2nNdAhKUFAmsb6OEbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMCwzAAoJEJOY9pzXQISlm2gP/0akyddIdxXqDLDT4Cg3
Zkmj9ewNs0HMmA1ofSYGe80obVkrZbVB53vL7C2m8UeDuzoQGnqLQIT6uWp7mX2d
tYNZJFPFYXODqKOTFHm7XooxMWuuTio+VFd/Q0KgiSQiMCxXtxjm84VJYJa7JLp+
ucOxNcDd9vHtd1xYF078SUF4hEcfCYJqxG9n1magsePKalReIlfAd2tHNCAEsWtF
PXCmdF5YXSh78QSNr1u1E1xJpK89JFEpBw/l9OICwfuL0d/+FQjI+SzmvnjVyXvr
UjwKWCSCTwAYWMGDHa34bccLmWnGToGR2TwCvTuh7ZyO1OkD1eX22PUU0qs3XEK4
n1Yg+shiodpXiLDW86+ZNhyxuFSqgCdt9SSIfMqTQvi9HbPGzpF3UUz4GADMj4Uw
YJkulgfoGVDXbWHfOfxbS0hTT7u/X/fpuqgU5K2gYu38BfO0L6qkNd7bza4l/mbU
XdTpUfoLX/wtFibCvrTSrppz9usHeVyY5RMPUXC8SgS0ltcHJtCr/eGJv8bdExd3
cfGFNxdfB2ZdHuv2R9SWtxKiuNl/JCKY9aG9K1etg7+g2ygpp8ZMNr7uJba/8pXb
PI4w7aPR8U9LEZnSBIUM8O/eDzi03ujQnX6aGsuGdcaBe3gILrQ/PBUHeIlCOS9Z
afHM/E+CMn9FO39063QKs3Rp
=QiiN
-----END PGP SIGNATURE-----

--8yTbEY+084z63qoI--
