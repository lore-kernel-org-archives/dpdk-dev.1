Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8769B606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 15:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IWAIxxgB
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0AB2E40245;
	Wed, 16 Dec 2026 16:57:51 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by mails.dpdk.org (Postfix) with ESMTPS id C9EEB40240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 16:57:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797436670; x=1828972670;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Sj2AhF7wukLNIyMI98uQfX7ufqN+lN4AVDZzP/UlZdk=;
 b=IWAIxxgB8csBqttFHbd1YPf+QsRUUMnbcz5a0GxafXmuJZbqbrDRpTuj
 4TYyNgTRoIB36+C0f2j4JHRUj3AZe36CiuX6Npx0YTJxhNf/GAjNNeD45
 9PC1DqcSHUyC5+uUhgmhQoaL7fPJre5MM4by0e3wPUeISVkMOpwrhQgrx
 GVM1vdZMm+NhW6XY/MAp14sv3hBZsic2UhQ+SNj2K0YrSRFk2OF7jJWW9
 eAOuS3PGjcEuzP+J1zH2Hz6yLg6TS3KUMcRApRJbGC+xvNa6Cmb8pTiZq
 3vEA12INhTfuN+PEHoIUbHdDSlk7u3FeVgQw+KEbVVadfPfk5gll40BRA w==;
X-CSE-ConnectionGUID: nazgwlt4SFKYHoxtMhYqbg==
X-CSE-MsgGUID: y/rsNcK/ThC2q23NGSqPmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6417662"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6417662"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:57:48 -0800
X-CSE-ConnectionGUID: SX+B4e5hRdqnZ9cPsmLKug==
X-CSE-MsgGUID: YCYnnLWsRnyjVcBbCqABtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17243253"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:57:48 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:57:47 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:57:47 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.41) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:57:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JQ5DDQutkTwxUvAjVKszJlA/0xq5ACEDmyEKgxG662iv+9ScG6J/9FGmht17gz24omm0lQnuv+RkwiTSBLWnDFx1RcUHUptF1fOM4eY7RaIMS8gsKqmzKCbCBPYqQuAGM1fvJGYG+rQDb5OWmu9zguJmipq/Q84D91m9fI4usyfioRU7YI3HgO+reVCYWX7NwvANSn25y3Ykcl1CrLADwjQaLR7vKUbuWN/EaVm7eAj938YpvuLWQe5Jx4hiMpm69/htfm3VMTrcjPJKprRIEjXD93S1iubeo9dWSD0F5qBcK3SB9hK2K5gFWl5/yIuMyG861IuNTJrYj6Tod0Oczg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sj2AhF7wukLNIyMI98uQfX7ufqN+lN4AVDZzP/UlZdk=;
 b=v+snGe2Nox5cS/ne1YxDZjPYsl9/MACFZq8DEKafgN5L4e7GGx1rSETDIEM79q/AeAzAlFG0McTwDjFC0U3hsaKo2wIsgbWH5P+3d1/vAyuM7nPOJmZiQ66pZY/mJxWLnS6Vm75oEyFUyzgbt6I1s+gE5Mh3QF4OLwdB8GH45GNb0NVPdx4jUn/awOKsKX18KfueCap1vevwB1OWy0qJAH0uC3qguHg3jHOxxX+XCF02TLOh68qNqy6yGoBdYd45DC3C9pOyoUms5K5iMVLGw+ZWvvTmadKMnz2Fb5UetusjrazrSYQRMKtD5inyyNi1wt2vb1Jqfps0fzfITqkR7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by IA3PR11MB9373.namprd11.prod.outlook.com (2603:10b6:208:57f::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:57:44 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 15:57:44 +0000
Date: Wed, 16 Dec 2026 15:57:39 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Kevin Bowling <kevin.bowling@kev009.com>
CC: <dev@dpdk.org>, Harman Kalra <hkalra@marvell.com>, Chenbo Xia
 <chenbox@nvidia.com>, Nipun Gupta <nipun.gupta@amd.com>
Subject: Re: [PATCH RESEND 3/3] eal/freebsd: support UIO MSI-X interrupts
Message-ID: <ayK08xcADzmKr_s3@bricha3-mobl1.ger.corp.intel.com>
References: <20261101232154.94354-1-kevin.bowling@kev009.com>
 <20261101232154.94354-4-kevin.bowling@kev009.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101232154.94354-4-kevin.bowling@kev009.com>
X-ClientProxiedBy: DB3PR08CA0017.eurprd08.prod.outlook.com (2603:10a6:8::23)
 To SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|IA3PR11MB9373:EE_
X-MS-Office365-Filtering-Correlation-Id: d6854e9d-dede-45f6-3fb5-08df5b8d5271
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|4143699003|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261021123027099003|261102123227099003|261102130727099003|261009223027099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: xCXbFogCLs0ee6i/gQeXKhtRj+eBrrfeIMmkHee/XD4/bZvp8LtrhWz7FX39AJdtPFqdws0MS5DBnQRGAuPDWsKZrTDlwZPUaFJ7z646ycsWpBUqe87ZMbH1ynGEH6h90kU+29+Xcz/dYBXSU8fDxEhOrZDssPBF8CpY+xmJilxYUNJTzld8LWrLO2jSh34mQ8E0PCVYmIguFLdHYaroSZDsMvn6jrp5nYeqEggDbX8GaOnYVZ92ehsHjZLF1VRtOxRGb/B1qqJHCCJg567Z3I7yIqAyNcTnCHpffGi6qorthZ0GEaaBKAY2+t0sXKG2Ks7uzq7PQARr5pzCSToY5hFytVFwTwRlk6n2ESwNVsyxk/mBZ51cK47arIUXX+LdUAH0Jn1ogMwFyq27Kla19XW4Fb9/WlsHSoACG8orZTkVJdIvk76Kelb1M+J9ReXm5JMoCdRJziknOQEV3RJ+UNKPQxlE7yrvdrt8/baGL53OT5aTCKuliPh92L2iqXDCFl5QXkIahjoEq2raghkG5fJAkRVCdR6zDIu6fDeq036SNzKOWSDPwbvUh8OpEEdzHOs8b5T4YEPQ3xRGiShqOPbjRKE5lcmO+361FavJec2Amf/J7Hmz5qVDR2XRlo/oRetdc3ItFZVfwRc0mpyshVlu6ClRw0s7JG88QpHCnt8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261102130727099003)(261009223027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1z0+n77EkLWK14nu2+IefurFLPn10h4Joa1j5QYVtAls2XWSWDvMU5N4v3bx?=
 =?us-ascii?Q?34OLoVh0mxx2U1b7rV1Y+ZSaCosCFdI9IYhQv+KVbprD4ZW2Vco3MgGBOK5P?=
 =?us-ascii?Q?Fb/3IfrrgRQIC0gT3pkpQGFBTqKgkh2f5TVKoqjMVkkTah293RbAWocrCJEg?=
 =?us-ascii?Q?eBW88jIM10j9uDtf2MpVgQKb1ulCMAd/9Ld9K/1K1p1rAVXwjAdbekrFDbaP?=
 =?us-ascii?Q?97ickQvVhs6UmbjL4oIk4iN3pRva8c1tCbW+NT3cYtIPFbRYmCK7rO+ACG/F?=
 =?us-ascii?Q?jMuoq7WZ2N+UiUCYNQIO5qcuAUgb6NfhYLITwCINuZpDAloS7PyV9m7Y7Wej?=
 =?us-ascii?Q?tMzydWxE6E3/FPuj6hVYP7ktSDhRO7RxluYcjEyyQoEcUIfZsEkn/lYOD6Ol?=
 =?us-ascii?Q?PdnLQcC2IX3PsK9b9vf6NNAVvch9h6rorqoozw/I5y+my7Rn0hpc2i3uDefo?=
 =?us-ascii?Q?SUfMAic6lLIEwYbvgyfYdKHzf7cGG+FQ8LGpDrBRMzRRCzD7cyKHp77fXxWm?=
 =?us-ascii?Q?M2NihO0DZ4DdYhrA9S1QgiIS7NXncmwwotpEOwvHKxZ+fTzwS50kizU/DDys?=
 =?us-ascii?Q?9jt1m3noT5JyVAd/JjOvfJLnbp4hEuZs71MoAUB3rm7mEUMzj8xcB9GnRQF2?=
 =?us-ascii?Q?II5vJ5EH3SzuCktPU907ET2a6gWTcek4nD/GZFFUCH7OBSFJrc7bJTcnx+Ju?=
 =?us-ascii?Q?vpOGqKiMLQWQM5NHbeLGjagf/aDlgIQQAOgcmp/97V8tqEh66IQgq9WJ+xLg?=
 =?us-ascii?Q?cBqP1jJrvCnJOcqot4v7r3/pTleeCHl0jF/c6qN/jYtLIeziuX+bWF9FY6tA?=
 =?us-ascii?Q?i51n/YphEQGwXPH2lFzvP/JgaN47eKwKdXaZPrJz3rPmEJ56ShP8ahpoz8kv?=
 =?us-ascii?Q?5+BAVDt3is5NJ0lPWzodE2Ll82/5C6knp5ssqD/E4dG8FEhcBOp4HSZVDXW/?=
 =?us-ascii?Q?t8pGkod9EzsQ16jrZthgSJ1TGndLbTMdobDzxv9IwgiqbSL5vF/6IHatBT6Q?=
 =?us-ascii?Q?5iKFsygaQ8jF8bLBCstPbVpGGdS5IMMDttgqrzombRB2KlID+2Eu/mWOIU43?=
 =?us-ascii?Q?0kpfr1SQaakwejjTZbADmf/x1fJTTrrg8k2lojYyrvtq+6q6pi+pmWaQhSUC?=
 =?us-ascii?Q?b4yQ920etlw6mvx2YzWWHwgmULrG2gaBh1T+vzIfsYqMeVOqforE5V3usyPM?=
 =?us-ascii?Q?7uwSVq0CJ9m8vggCBliJb8cwG7mopTwkJsSxeDAHYsmWelqTjaayCfgANlw+?=
 =?us-ascii?Q?msUABasS1hXyCGoIMTfDqB5FrA0Dl9D5JIP2vK3iXIFYR4YB5fpzZ8eor9JU?=
 =?us-ascii?Q?utfv+2TD6hTACOz6BpxR6m52hZ3TqlXagIRRbEv24s30e9IAPY61tfTtfPyF?=
 =?us-ascii?Q?Vsf/bMGRow6Wq6vMBvuCIX7bP1mUXK31+cFs0hguWf8jttDEybGmSIEr3qdW?=
 =?us-ascii?Q?H/YU3OMbxdwVQV26lJzn0fjTRmxdg2bMm6uIEyYMmVqrCoDOkXWOVpLskBGD?=
 =?us-ascii?Q?Vqmmy5v/maeShaavtVl2sVM/QhTxKF9e+BDeSLwfrnuVRrzoLnt/PViyE6eZ?=
 =?us-ascii?Q?zgyUL6wU8EQKZDJVb0zrFyP+eaFRH0g6hyo8r5h2pHFkRPS4IXQXZ6NfOJFH?=
 =?us-ascii?Q?X9VgTs74z9cOo6ZovcZcys1RY8GnuaWlt9LKRdHdKghlcQI8TIhYkpXPgh64?=
 =?us-ascii?Q?Yhhcv43PC/9bMgrJjjohtxrE1nIaRm+g5+U1U7qGl/7YjCy9wL8uq0W8+GNv?=
 =?us-ascii?Q?Aqd32nI4hw=3D=3D?=
X-Exchange-RoutingPolicyChecked: es/pypu7mYSdy27Q3FQryalNAB5ju8CHM+5CNeTfBwjmIjm7WNRtTohyd4FPvgdkaQ0dW2uWZvnzdiK7ArhFNpuxFj10eQRjU56VOw90LE8vFOhBCkhowZHkUtISsJYkPFZ7DzBMJzSDl9wMxa0K5fGcLJfzDBWjhvAPz2CkhrjIMQO1KU40eFZjm8S8AkKoOUqkRZaumiWjuBfbpzwdD8NBpnC+ixTmxroXah2rntOkIYEKhtYVrj57ou1ZvupxESuhRT8cT5PmAaavtIf2w3WLfVvQpu28vOq0rS8Z//Ozla+uXjrZJqVQY6LTvfMQge+LspAwBcvEOzXK+Guz8w==
X-MS-Exchange-CrossTenant-Network-Message-Id: d6854e9d-dede-45f6-3fb5-08df5b8d5271
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:57:44.3281 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k+1RZghOABqihPZ78AxM4OgqhI6HmUWdOobpbOcQPeK/Hwxuaqys1hxyCni0H0yQcYNYgWtfCNDHx93lk8WWFgYVRcfn6zzsUqfpTyhktzc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9373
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

On Sun, Nov 01, 2026 at 04:21:53PM -0700, Kevin Bowling wrote:
> Negotiate the optional UIO interrupt interface when registering a callback.
> Read its 32-bit event counter through the existing kqueue dispatcher and
> connect interrupt enable and disable to the module's control operations.
> MSI-X acknowledgment remains device-specific and is handled by the PMD.
> 
> Older modules reject the initialization ioctl, allowing PMDs to retain
> polling fallback. New modules retain BAR-only operation for older EAL
> versions. Open the PCI interrupt descriptor in nonblocking mode and keep
> per-queue interrupt capability reporting unchanged.
> 
> Add a regression test for descriptors that lack the UIO interface and
> document the supported scope and module compatibility. Clang and GCC
> builds pass for EAL, the PCI bus, and iavf. E810 VF tests exercise AdminQ
> interrupts, queue restarts, resets, and polling fallback with an old
> module.
> 
> Signed-off-by: Kevin Bowling <kevin.bowling@kev009.com>
> ---
>  app/test/test_interrupts_freebsd.c     | 16 +++++++++++++
>  doc/guides/freebsd_gsg/build_dpdk.rst  | 10 ++++----
>  doc/guides/rel_notes/release_26_11.rst | 10 ++++++++
>  drivers/bus/pci/bsd/pci.c              |  2 +-
>  lib/eal/freebsd/eal_interrupts.c       | 33 ++++++++++++++++++++++----
>  lib/eal/freebsd/meson.build            |  2 ++
>  6 files changed, 62 insertions(+), 11 deletions(-)
> 

See some AI review feedback inline below.

/Bruce

> diff --git a/app/test/test_interrupts_freebsd.c b/app/test/test_interrupts_freebsd.c
> index c6a68f8a66..8f65146340 100644
> --- a/app/test/test_interrupts_freebsd.c
> +++ b/app/test/test_interrupts_freebsd.c
> @@ -169,11 +169,27 @@ freebsd_interrupt_read_race(void)
>  	return TEST_SUCCESS;
>  }
>  
> +static int
> +freebsd_interrupt_no_uio(void)
> +{
> +	TEST_ASSERT_SUCCESS(rte_intr_type_set(handles[0], RTE_INTR_HANDLE_UIO),
> +		"Cannot set UIO type");
> +	TEST_ASSERT_EQUAL(rte_intr_callback_register(handles[0], freebsd_gate, NULL),
> +		-ENOTTY, "A descriptor without the UIO interface was accepted");
> +	TEST_ASSERT_EQUAL(rte_intr_enable(handles[0]), -ENOTTY,
> +		"Unsupported UIO interrupts were enabled");
> +	TEST_ASSERT_EQUAL(rte_intr_disable(handles[0]), -ENOTTY,
> +		"Unsupported UIO interrupts were disabled");
> +	return TEST_SUCCESS;
> +}
> +
>  static struct unit_test_suite freebsd_interrupt_suite = {
>  	.suite_name = "FreeBSD interrupt dispatch",
>  	.unit_test_cases = {
>  		TEST_CASE_ST(freebsd_interrupt_setup, freebsd_interrupt_teardown,
>  			freebsd_interrupt_read_race),
> +		TEST_CASE_ST(freebsd_interrupt_setup, freebsd_interrupt_teardown,
> +			freebsd_interrupt_no_uio),
>  		TEST_CASES_END()
>  	}
>  };
> diff --git a/doc/guides/freebsd_gsg/build_dpdk.rst b/doc/guides/freebsd_gsg/build_dpdk.rst
> index 48e499b6ca..bbce6f49bf 100644
> --- a/doc/guides/freebsd_gsg/build_dpdk.rst
> +++ b/doc/guides/freebsd_gsg/build_dpdk.rst
> @@ -160,13 +160,13 @@ Loading the DPDK nic_uio Module
>  
>  The module supports one MSI-X vector per PCI function for control events,
>  such as AdminQ messages and link changes. Interrupt resources are allocated
> -only when an application requests them through the initialization ioctl.
> -The application retains responsibility for acknowledging and rearming
> -device interrupt causes.
> +only when an application registers an interrupt callback. The application
> +retains responsibility for acknowledging and rearming device interrupt causes.
>  Per-queue Rx interrupts, MSI, and legacy INTx interrupts are not supported.
>  
> -The interrupt interface is optional. Applications can use the updated
> -module without allocating interrupts.
> +The interrupt interface is optional. An updated application can continue
> +to use an older module with a PMD that supports polling fallback. Older
> +applications can use the updated module without allocating interrupts.
>  The file description that initializes interrupts owns the vector until its
>  last reference is closed; other opens can still map device BARs. Detaching
>  the device is refused while device files remain open.
> diff --git a/doc/guides/rel_notes/release_26_11.rst b/doc/guides/rel_notes/release_26_11.rst
> index c5dc75d81c..6fe64faeca 100644
> --- a/doc/guides/rel_notes/release_26_11.rst
> +++ b/doc/guides/rel_notes/release_26_11.rst
> @@ -55,6 +55,16 @@ New Features
>       Also, make sure to start the actual text at the margin.
>       =======================================================
>  
> +* **Added FreeBSD PCI control interrupt support.**
> +
> +  The ``nic_uio`` module and FreeBSD EAL now support a single MSI-X vector
> +  per PCI function for control events. PMDs can use interrupt callbacks for
> +  AdminQ and link notifications. Older modules remain usable with PMDs that
> +  support polling fallback. Per-queue Rx interrupts are not supported.
> +  Interrupt control requires a writable descriptor. Bus mastering is enabled
> +  on the first writable open and disabled on the last writable close,
> +  including process exit.
> +
>  * **Added division round up macro.**
>  
>    Added the ``RTE_DIV_ROUND_UP`` macro in ``rte_common.h``
> diff --git a/drivers/bus/pci/bsd/pci.c b/drivers/bus/pci/bsd/pci.c
> index 2d29f8d2e2..c1a0e413a5 100644
> --- a/drivers/bus/pci/bsd/pci.c
> +++ b/drivers/bus/pci/bsd/pci.c
> @@ -110,7 +110,7 @@ pci_uio_alloc_resource(struct rte_pci_device *dev,
>  	snprintf(devname, sizeof(devname), "/dev/uio@pci:%u:%u:%u",
>  			dev->addr.bus, dev->addr.devid, dev->addr.function);
>  
> -	fd = open(devname, O_RDWR);
> +	fd = open(devname, O_RDWR | O_NONBLOCK);

AI review flags that you probably want to add O_CLOEXEC here too, to ensure
the descriptor closes if you exec a different binary.

>  	if (fd < 0) {
>  		if (errno == ENOENT) {
>  			PCI_LOG(WARNING, PCI_PRI_FMT" not managed by UIO driver, skipping",
> diff --git a/lib/eal/freebsd/eal_interrupts.c b/lib/eal/freebsd/eal_interrupts.c
> index 8ba92f71a8..1f302d5736 100644
> --- a/lib/eal/freebsd/eal_interrupts.c
> +++ b/lib/eal/freebsd/eal_interrupts.c
> @@ -5,6 +5,7 @@
>  #include <string.h>
>  #include <sys/types.h>
>  #include <sys/event.h>
> +#include <sys/ioctl.h>
>  #include <sys/queue.h>
>  #include <unistd.h>
>  
> @@ -18,6 +19,7 @@
>  
>  #include "eal_private.h"
>  #include "eal_alarm_private.h"
> +#include "nic_uio.h"
>  
>  #define MAX_INTR_EVENTS 16
>  
> @@ -25,6 +27,7 @@
>   * union buffer for reading on different devices
>   */
>  union rte_intr_read_buffer {
> +	uint32_t uio_count;
>  	char charbuf[16];                /* for others */
>  };
>  
> @@ -100,6 +103,10 @@ rte_intr_callback_register(const struct rte_intr_handle *intr_handle,
>  		EAL_LOG(ERR, "Kqueue is not active: %d", kq);
>  		return -ENODEV;
>  	}
> +	/* Older nic_uio modules do not implement this optional interface. */
> +	if (rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_UIO &&
> +			ioctl(rte_intr_fd_get(intr_handle), NIC_UIO_IRQ_INIT) < 0)
> +		return -errno;
>  

AI review feedback on this:

  The initialization ioctl reserves the vector before the callback and
  interrupt source allocations, and before registering the event with kqueue.

  If any subsequent operation fails, the EAL failure path releases its own
  resources but the kernel retains the MSI-X reservation until the descriptor
  closes. A PMD falling back to polling can therefore retain exclusive
  interrupt ownership despite having no registered callback.

  Is this intentional?

  It may be worth considering an explicit release operation, or documenting
  this lifetime as a deliberate property of the interface. At minimum, moving
  the initialization ioctl after the necessary allocations would reduce the
  number of affected failure paths.

>  	rte_spinlock_lock(&intr_lock);
>  
> @@ -171,10 +178,7 @@ rte_intr_callback_register(const struct rte_intr_handle *intr_handle,
>  		 * add the intr file descriptor into wait list.
>  		 */
>  		if (kevent(kq, &ke, 1, NULL, 0, NULL) < 0) {
> -			/* currently, nic_uio does not support interrupts, so
> -			 * this error will always be triggered and output to the
> -			 * user. so, don't output it unless debug log level set.
> -			 */
> +			/* An interrupt source may not support kqueue notification. */
>  			if (errno == ENODEV)
>  				EAL_LOG(DEBUG, "Interrupt handle %d not supported",
>  					rte_intr_fd_get(src->intr_handle));
> @@ -373,6 +377,13 @@ rte_intr_enable(const struct rte_intr_handle *intr_handle)
>  	if (intr_handle == NULL)
>  		return -1;
>  
> +	if (rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_UIO) {
> +		rc = ioctl(rte_intr_fd_get(intr_handle), NIC_UIO_IRQ_ENABLE);
> +		if (rc < 0)
> +			rc = -errno;
> +		goto out;
> +	}
> +
>  	if (rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_VDEV) {
>  		rc = 0;
>  		goto out;
> @@ -415,6 +426,13 @@ rte_intr_disable(const struct rte_intr_handle *intr_handle)
>  	if (intr_handle == NULL)
>  		return -1;
>  
> +	if (rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_UIO) {
> +		rc = ioctl(rte_intr_fd_get(intr_handle), NIC_UIO_IRQ_DISABLE);
> +		if (rc < 0)
> +			rc = -errno;
> +		goto out;
> +	}
> +
>  	if (rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_VDEV) {
>  		rc = 0;
>  		goto out;
> @@ -451,7 +469,9 @@ RTE_EXPORT_SYMBOL(rte_intr_ack)
>  int
>  rte_intr_ack(const struct rte_intr_handle *intr_handle)
>  {
> -	if (rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_VDEV)
> +	/* nic_uio MSI-X handlers leave device-specific rearming to the PMD. */
> +	if (rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_VDEV ||
> +			rte_intr_type_get(intr_handle) == RTE_INTR_HANDLE_UIO)
>  		return 0;
>  
>  	return -1;
> @@ -499,6 +519,9 @@ eal_intr_process_interrupts(struct kevent *events, int nfds)
>  			bytes_read = 0;
>  			call = true;
>  			break;
> +		case RTE_INTR_HANDLE_UIO:
> +			bytes_read = sizeof(buf.uio_count);
> +			break;
>  		default:
>  			bytes_read = 1;
>  			break;
> diff --git a/lib/eal/freebsd/meson.build b/lib/eal/freebsd/meson.build
> index a9588be70f..0851f713cb 100644
> --- a/lib/eal/freebsd/meson.build
> +++ b/lib/eal/freebsd/meson.build
> @@ -3,6 +3,8 @@
>  
>  subdir('include')
>  
> +includes += include_directories('../../../kernel/freebsd/nic_uio')
> +
>  sources += files(
>          'eal.c',
>          'eal_alarm.c',
> -- 
> 2.56.0
> 
