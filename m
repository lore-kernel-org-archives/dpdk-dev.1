Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF580606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 12:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lz5OC8/J
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C553A40240;
	Wed, 16 Dec 2026 13:34:23 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id 8C36440221;
 Wed, 16 Dec 2026 13:34:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797424462; x=1828960462;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Ohr2Cn4yXWIve7iG0KbO8C07Bul8Vvxazmk4dxypyBY=;
 b=lz5OC8/JEhZs7lmuMrAxsZweRDnUzWfgZLnmXytXWYomnAU15yK5dLU+
 nk5XRkBMayToqfeOvVxuHmEIIY3j+fqOdT1eIJm6oKtp5L0hrVsPSrzky
 onyDczl/qDuIdtWcAeVugsvoWkEU0ypSGIdZFu5/nMIczw49s9TW4Uyb6
 uQsNTN+qNcfTGCm5FXNx6383FBH/AmNblDCovQcXhcRgDJeIRkQA5E9Jf
 49UiQD/xm5ZKobEf/3j+/IcKMpnLq6JLoxy6xAstZRC2V6C7nmMkm8jEW
 DkbQqGrYH4vn5dnP6sFBacM8KrYsf0RXicvx7/Pfet5hpWlQE2VCgrfi+ A==;
X-CSE-ConnectionGUID: oP4RV1t5T46w2f5Wbtf+hA==
X-CSE-MsgGUID: PuRCvIccQ2qgNIQ+4vjr9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="717240"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="717240"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:34:21 -0800
X-CSE-ConnectionGUID: b9lyKIS+TxeZ1MCLnpE+QQ==
X-CSE-MsgGUID: KyX1qrMFS8+2FHsmmd6JkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17834442"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:34:20 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:34:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:34:19 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.52)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:34:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eySJHEfHDSISIO9ENyjhljywRrCWJnNY8LxrHYrUrlHZekhxOfMmf+fOChvD/ozh4yustbpu8Qs4TmJrkhaYa19Hnn3tvZvgiKsTWYhSWXDZSdb8IY2vDElt3LvfVuW8W/csWMp2ZpoMMKtGb4QJe88au9SUyDNqot0b3QVi9ZZ88/CUGhxq3Rkur+XNgfQV8AWfIRtsFrv94Ycu/17gp3DofT2/kCiZc6FHopzk+9mmHgKi6q+Dnz/czW/lTleg57rO3YlUoPbvTUH8tdzNCv3wHWSI626eNZQg1+Xu3A9jHZXVTSXsdvVUeyGwHQ9vfX+m38lCEC5U4MyH9ww0vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmqVaoxk205IqwtafpnLYrMBTndFYvtmx4FQLqZlxLU=;
 b=S9SjSDGTq+W819+QrhbBb6tz52UYea1QA/jnS7leDtAqkwoR1AkwhgcebPhbrqmJ64DQuacmMWE/m17QBuwypJ5Mr8fAkBFTScdlaCN7sDZQtjMENInLGFxwcYG/of+VlxjCa0Q2u6jbaJ6HFKT34veiKYJZNjah9Y50Bd13RlgmrYV/Zx8SDSUjyiSJOROxhZ9MRTxOKIWG/Df2C9yVLHX35gduaXkd8KQDkZodc2nlN0Yuk26eBBgdYIroNyU/bHWbU0WPlhpBHMdUR80yJSgXNC0aEqfb01KJqWFxIcD6H0uwgFUTyKPJDvVe56GPkEIkktSeLSm/TeHsXVecRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Wed, 16 Dec
 2026 12:34:16 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 12:34:16 +0000
Date: Wed, 16 Dec 2026 12:34:10 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Kevin Bowling <kevin.bowling@kev009.com>
CC: <dev@dpdk.org>, Thomas Monjalon <thomas@monjalon.net>, Harman Kalra
 <hkalra@marvell.com>, Anatoly Burakov <anatoly.burakov@intel.com>,
 <stable@dpdk.org>
Subject: Re: [PATCH RESEND 1/3] eal/freebsd: fix active interrupt source
 cleanup
Message-ID: <ayKFQpHpLNjzp20s@bricha3-mobl1.ger.corp.intel.com>
References: <20261101232154.94354-1-kevin.bowling@kev009.com>
 <20261101232154.94354-2-kevin.bowling@kev009.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101232154.94354-2-kevin.bowling@kev009.com>
X-ClientProxiedBy: DUZPR01CA0348.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::7) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: 15db1ad1-2831-42b5-ba03-08df5b70e5a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261021123027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: oh8UEkI4M4Au/zIZFN3I9+dCjNLFNtzP2HEza52BY37UYr8PhHJkJTorB4kfnxWubt8hMqJRrQXLSLF4KFHooD84bBLTcQR2PID+WAMv0IANSaYGHF6as1j2D8BZLwXwYXHTL02RtG/uegwuJR5oyqbGBPrWO+NPA2N3nLqjGrR/CowGK+AqaDDt5NCZfrVfe7e1H5xPequsM9UjfGyarLvmWJTm23s5Bpt3wBz3j8ZTZ9vAHzEkSqURsdh4bkUvSTYVFXQN1uEtaEKXH+wlkp9uy6JLAv5i9R0JEFlvR6m5sB48M+fXWz5UCmREQT3KfN2iFyxAIom2g41reKQ1z/6/LG2OIrF5wy3pqBUxCsqRjQ4K4ACoftbpdAx+2SDhy5tBldENFh8VIqgaooPmOzbppgiRAk8eUJEXLqshme3CFXkwR5wT0dwIMItwpxSvj504zYi1NCNwk+TcgWGC5VNsj/kd6W+Z1vyL6ytDvWtRTpXIk+cYEAIEyhWVg9Zg4MlYCM5mlS9c+dxcy581JNIWGPCSE+dniRdcohObIDNxnP7uor7e2McpM9lmR8DcgAcS7DzQXGbtpPrEUStn2qOei7cGFNVhrlgk1VF5uUhT9hYUHzBtHYAU0soyPKZzR5eJLVM+v9IdYaWQklGBfU1lUsnWLSJfmYvC98ObXjU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261021123027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MhYQ3923ASkNmbRhk2r+2vYkEBaJ6wAFW/EhNUTc1fjmVR56E6l4KqShF9q4?=
 =?us-ascii?Q?etXohOzTEG7WHcZRZFx0Kun0m9I5FHLExGF6Lm3+OZnXMF4b1Y9R/lV4cmjz?=
 =?us-ascii?Q?FSFC4bu2F0AuProQIduzBR3WjZh/WKEFLlL7wg2pG+i/kwxG68JJE+nRzaqs?=
 =?us-ascii?Q?kwZ7GlS/L8KzzQHC6bdtWbVo67BbyyIt+2B2wn3n4OE7bJFcW07LM6CfsYlf?=
 =?us-ascii?Q?Xi1HreghHhL3qmnCS+3kLGQcwrWAcoSmo1NGrseyncyEuD29TN3wkwNVDKLG?=
 =?us-ascii?Q?ZQrorwH41B0LZVIBspZp1s+QZYMwLHpiPprmYROibAgN4Frg+4C0u+GlbMFs?=
 =?us-ascii?Q?QlgAs8BL2dwFj9VpiXIb/XmWkCamyhuXKtxyU7zB9fHrE8JQYKIFsjhpxXk0?=
 =?us-ascii?Q?mm1I0gmlE0d1JXDqxwdDgk/k3lqARR5ZY/v7wShDCfe96J1ke/ZvB27+X1Dl?=
 =?us-ascii?Q?uQkcKFLVhLhrLsS+CjqUoY50zU3T/yxuOmE2UFu5+IlfzQFEvKJCqBspyOto?=
 =?us-ascii?Q?AkLsgc2FDLi3f4SwgVlAU2BST3RCp4G/rPSbacUdvNuIEmhMirPCm8/cA8H2?=
 =?us-ascii?Q?xQCR7Oh6Uu8pAKklS6yKh8+67CQ0Uhs+GBOVZi6lWD9pQ0GIcP69xWm4gxGH?=
 =?us-ascii?Q?O/c+M2LsO3s+v6nhSf7o7tZz1PA/9uOEFGIrQ1Lhn+GwLMU9+865OxqL8eQB?=
 =?us-ascii?Q?UbWAB9JvZZSoUH5pFG1EPhc7g+gR0cnn7Rn9F5tKekYLiIRhMB0iubqQlt7C?=
 =?us-ascii?Q?9QB9WwsPKvp75SHLgPnQVp7zc5miM7i/z8UGAAQ4X4wP7fnHg/5plu9Zft//?=
 =?us-ascii?Q?EQHGPfO/P7aZF14TPiL6iP3Uf6U0mv/DBA39kXGwYTotG01CLJF+Yid/G8J+?=
 =?us-ascii?Q?F+VL02x06I1veWH4I5UtCTf1UeAgpxWhKSXB/S8Z3K9EkusPC59ULBbBt7hz?=
 =?us-ascii?Q?tH7gGrU+JZpnZNV6cVrwPyfR7kjeVnhDTYDacLnDax4Skb1s4qTKr1sBT34n?=
 =?us-ascii?Q?ZZn7Yn4sy5RNEnr7FSjY/aI4HRlbDM7TFICB1tJKFltLqrQY/0wqmPsn4P0G?=
 =?us-ascii?Q?mIGO+eonZneMbflh1o7APpJKShvn5bMHcDVg+6Vp1of66F1vtCBwjzoR4nSn?=
 =?us-ascii?Q?n2Y/ZWeIBTkql1n6XWO5bMpzroDdK8VCoZyXV42AaZrTjv0fvlFP+53/S9YE?=
 =?us-ascii?Q?6UbnCTY/xYR6mHK5BhqC/4UsJtZYzeTShEUSL21G8dPxqgR0Cxm63NQf2WRh?=
 =?us-ascii?Q?wFUqO2mA2L781w3yftv1oIFn5nEm+qI0EWZsuMaMwJ/+IiUofJkPSGv/u/da?=
 =?us-ascii?Q?keFyXfgVVFw+JKCbyU9kf1hhzFVMtKxRVPyN1BRfKjipjNLdvPzC9k2/qzOJ?=
 =?us-ascii?Q?SqOA57kvVTXXLzFXQLGZQ6k+9EvNw//PBzXodGT7DLPFz7Woj/E4R9QFC3cF?=
 =?us-ascii?Q?Xns8nrU0WkjIYcu63sL48UcgoRCOMJ6UZ9omJ3mOxEu3Jh1vqs2uOfU8BQ7K?=
 =?us-ascii?Q?OLWk+VDQ7Nq9NFg1nRiMn0QdarCixY2ULgErZKAVKL423B0LKYPfE2pYotHj?=
 =?us-ascii?Q?8/UuHPbF9F5H9Rg1NO1lCMtYvrDfaXuZWlP177iHd16aWVAW4X9hJ3pDWri1?=
 =?us-ascii?Q?F3ymd/CVbAZnIiVRgGAZPhSJUfvxLFkJxjuGwx7pQyvuR8oP/e0uBIOTdsMm?=
 =?us-ascii?Q?BKif6vigUUjuSUnU6oXOsVvqZ1pI+LELpnDlbFru3N1xEPD9Mkkm5+W9PH4J?=
 =?us-ascii?Q?0IFJPN7kYaPRQjn2FsR0dFaOz+0DsLc=3D?=
X-Exchange-RoutingPolicyChecked: kRHw7S6VtIgXfRd0ADZgKYVI89wshMUmkPEv8YJPXb1eqVeNLmusVJasyikp/akXyf8ZLLTZ6yks6P+dd/P9dkcQvPxrAhWeYpYsqjvrH0Q6rn2BCF8kVpTItyG5G0ZZ3cRfxikobaGPOOTlMq6EnmjV1HNNo00/zwZhtX6kogEkVGduvAgYHGaUxmKZv5rDGbM4qkNXODExt+1IuS73u7ypWiqsmRIaMFxH3LknOwl9nphdQCSuM34Iva0Nanm+L/+BSPV6QsoGou5MZGCReMFO67ruJBZSYbZWuwJhLR+T1iVLU/zGsTl+33O/xImlpWmiwVMeIe4tGTN68MJkaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 15db1ad1-2831-42b5-ba03-08df5b70e5a8
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:34:16.1167 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oavW1eiEN6/FQ+zaiJL3y3P480mhkGLGmlqqGN0EUCZbkx0Ztne9s4yUEO1bY+cseVgbowbrFPpl39kE6MP9EXE0KHbY6HHu2jtvs3LwSOk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6446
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

On Sun, Nov 01, 2026 at 04:21:51PM -0700, Kevin Bowling wrote:
> A descriptor can stop being readable after kevent reports it. On EAGAIN
> or EINTR, interrupt dispatch skips the cleanup that clears the source's
> active flag. Callback unregistration then keeps returning EAGAIN and the
> synchronous unregister operation spins indefinitely.
> 
> Complete source cleanup after unsuccessful reads. Initialize the callback
> flag for each event so a previous event cannot cause a callback on an
> unreadable source.
> 
> Add a FreeBSD regression test that makes two descriptors ready in one
> batch and drains one from the other's callback. An alarm dispatched in a
> later batch confirms the read-error path has run before checking callback
> counts and unregistration. The old path fails with a stuck active source;
> the correction passes repeated runs.
> 
> Fixes: 23150bd8d8a8 ("eal/bsd: add interrupt thread")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Kevin Bowling <kevin.bowling@kev009.com>
> ---
>  .mailmap                           |   1 +
>  MAINTAINERS                        |   3 +-
>  app/test/meson.build               |   4 +
>  app/test/test_interrupts_freebsd.c | 187 +++++++++++++++++++++++++++++
>  lib/eal/freebsd/eal_interrupts.c   |  13 +-
>  5 files changed, 199 insertions(+), 9 deletions(-)
>  create mode 100644 app/test/test_interrupts_freebsd.c
> 

While the fix itself looks good, I don't particularly like adding a
separate set of unit tests for interrupts just for FreeBSD. We already have
an #ifdef RTE_EXEC_ENV_LINUX within the main interrupts test file, along
with some stubs to be completed for FreeBSD. Can we see about reducing the
differences between BSD and Linux in testing rather than adding more
OS-specific tests?

AI review also flags an error about double-close on test setup failure:

  The DPDK unit test framework calls the test case teardown function even
  when setup fails (see test.c:393). Since freebsd_interrupt_teardown()
  closes the pipe descriptors without resetting them to -1, a partial setup
  failure results in those descriptors being closed twice.

  Please remove the explicit teardown call from the setup failure path and
  let the test framework handle cleanup.

Regards,
/Bruce

