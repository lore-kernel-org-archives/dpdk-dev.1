Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F6E606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 08:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmlhhucI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B450B402B8;
	Tue,  1 Dec 2026 09:58:59 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id D4EFB40289
 for <dev@dpdk.org>; Tue,  1 Dec 2026 09:58:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796115538; x=1827651538;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=zErMjReyu06T7UCr2hq/3n1rNwfGi4waPlaykBjqwL4=;
 b=QmlhhucI/SJIOil9kQp99/mR86Jwk3WlcAx0W6ngzJemzdwttzX5EryB
 WQ/OuHbk2WBnOFYov89fTicBcP9kkplIxIXzDbRAB54mq+NsJzN4OPNkt
 9RPDYnx7HIlrDwfC9U7yq0d5baj6JdqkdpiOJfkp5y7t20F8Zpt3XDZ4+
 xjWLdonRlmoxUskliwMpHoHh2QVkFXe74u+dpxkfhKvCAVGrB+OEaT7az
 /8ahYabVD5BU8exP/avedDuW0h3Pcw7Bo/L6yXaI2a9txkhQmnUd1KiDR
 7S0y8J5Mcy0DTox+QAYsLd407kRZFIF94jFixCl15tX39FonBBOpTtI/e w==;
X-CSE-ConnectionGUID: KcZG0XM+SmeBlUEipdluMw==
X-CSE-MsgGUID: SrXZbId3RBm45atM2udblg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4893744"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4893744"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:58:54 -0800
X-CSE-ConnectionGUID: WxNlcFcYSpanIzq9amWGbw==
X-CSE-MsgGUID: q0SLt3/PS1a6YfrdmygWHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13153813"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:58:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:58:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 00:58:53 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.36) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:58:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UyDaTxAqpzBAGmmSyGQkfUzHA8H5lEVV5xcG+soSKAMDKoxsWlBcrNx2aW9ez11wLqc9NC/1GuXRFRBf1+k2unaUamxqJV5/gxlLWwEKvho4jVknkqgpaw+3eM5agmAn+IODYZRMdBb/Yee/eh7I+FOwsFNWoQ9DfhJBSEBLMpx8vO576PCy6Nf+nesdpN5EvgNyyuLLtPupT1kKJ9AWOf4zCjerrcxehXI9CIEZtYgv7N8Q3V0SCCd1ZMJWQAwDpJvmH1TTTxn3yPCIgqcegMU24+vfUFFDbUAZcOQtw4MjJoD2KheY0zR7G7QGh1VdXOy679P3v7peYnGWmLJgZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zErMjReyu06T7UCr2hq/3n1rNwfGi4waPlaykBjqwL4=;
 b=q2OgAtrozT/nxzCsO9Zm6bUwNtVyu30tKeCNbXdWF0exVA229yzL7LXixGod5xVPvHx4nW8eSbj9T1L4d74eQUyUF6rCo1AQWGAi3pspW0AWhDFCBtN46kmqZTTS1zFIFjiuwtFGlGvh7YHdCcOY58eFmIFy8pr8Cf6yHGBat3Of4N3YmlJ7qSo6esz6Alb8a+GzfVVsUUUNrgtPZQwd71hVBxcGTHL0uHMYtFsNzPzA/RwShSmBL2HWRIKeG3nZZm0LdOrG7OVeUOQ8hi0SuhKy+Ht3P9NMVdQOmcUT13WAgNzAwKnL9EfIFWA5QjATuOeA6Q95pgBm9RFB0Lkj+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY1PR11MB8080.namprd11.prod.outlook.com (2603:10b6:a03:528::22)
 by CH3PR11MB359463.namprd11.prod.outlook.com (2603:10b6:610:347::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:58:46 +0000
Received: from BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b]) by BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 08:58:46 +0000
Date: Tue, 1 Dec 2026 08:58:18 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>
Subject: Re: [PATCH v2 05/38] test/eal: skip filesystem test on FreeBSD
Message-ID: <aw6MKvq8ZaKfz6tP@bricha3-mobl1.ger.corp.intel.com>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
 <20261130215203.886245-6-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130215203.886245-6-stephen@networkplumber.org>
X-ClientProxiedBy: DB9PR01CA0010.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::15) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR11MB8080:EE_|CH3PR11MB359463:EE_
X-MS-Office365-Filtering-Correlation-Id: 2df1dbce-577d-4edf-d98c-08df4f894318
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 6eOIe550nTjJBwZ2/oswK/LbjyqAliHl/kAUaYYnA4YDKaMfXgDAEhdjbQLRkjtYa/Z27ppJxozYWp+kV9MQK0sbjMn69TTevxU6PKKpSnhYxQFeDGqEU9QdSiVhwfisThANjByK4kk0VeY3USYdJkI9Z5Q+Xpyysw/YmQ1gYbdW6RW52lnWNyyCSOVWsuueUVOAHwT8jQwB9IO2Z5jPen+MqXPW88V8oVGitYHOZ8WjSLt/Xrvs0yH2D0lyTdBgr/NeN7Fqab1TfYZST3S1QJwz1GObDdi6qPtqo0hOZ+PbwasQY8/OOwAm5nSwvAQC7DhT9sjer6yaTSFLQXMLRjsnimAfiQQVWDYJkvs4jAFTiKHhtRVxOVPNrTzdeondh7+8uTCD2s24juLmZdouyMFPevnC3WH4Rp9uPhXJyBozCkndbSgeJZp9g1biMSwc5lBM+rzV02BoqbiKbq6crJYTX4//F4nlzztlztO73g+srZ7QkGVnNWRUJfpmx+odpk0xHWOyD5d/adq66ZYBpySAzO5V11gVXMcznow39tBaqf3/EJYtLjBC7ujZjo312tCmiU02K4h20sYNQ5UaLtA5xYl9jzlptGSSn+1xPgH59NxvwrGnSC7gevS1F118znRsrUOlU6JahE05fKMUpxYRSWpAVJlWD9mTN/ERgNA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY1PR11MB8080.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l6tq5/f5KrOoEmstu/NvUVqB01aKO7IPshuSj8zaEZSsgWDlAfPR/B2P3WCq?=
 =?us-ascii?Q?dxJVBZo2BjtzBLo0/4EZ7HWRVlIy+TB3s9ANiijLUvO4heSGxsZO4B1FESSC?=
 =?us-ascii?Q?czU6XUXN6HkeLTFsyhHIiK5MXvUyUhKGfYIyIgXc9p77kuN7D1O9z7MpDhUY?=
 =?us-ascii?Q?PN20IuXIW/0MNa86s8LHRXqHUT2XftfGBf8PhJttz2mkvKmnSTQAQ3LGOeTJ?=
 =?us-ascii?Q?E56Bo+Xfq2eDujy41Y3RbIvHAakKpljeE4R+k0/ZafqcYnSfVVuwVuOHkb4c?=
 =?us-ascii?Q?JlRzQAFDQUKrz7ueauH9gMgegKtQQ9SukgGQLU+oaBkKAvUq0ZtDhf7x5EyQ?=
 =?us-ascii?Q?W64SzEfF1EmH6Egy/wurJAH3wgwDbYoEd893m0UkOMOeVixcqhoeKo1eTr58?=
 =?us-ascii?Q?31MYNmkj2ZI9CnAkF9nmuFWgrxcHfx8JPqT5pHXWk50UeBt0lCCN1q/pmRaU?=
 =?us-ascii?Q?VUQR8zvPTFtgCzS6nloLVL4ZMtZJnuYmS6cqTqUBP2Am/YvQufN20Nda/tZs?=
 =?us-ascii?Q?Pr/RHgq3A75bWy8H8dN6zfZmrAcphB9RorAv9ks9re41gkLH3NIUepSNxyi7?=
 =?us-ascii?Q?laWwjBDQFQXqSC8ySHg6rA47f4KlPzJq+c/utHGapOWbgsFEIly5QmjrS767?=
 =?us-ascii?Q?MCV+JOQrd7AIZvGQxujhAkbwqZmDhnEqxtSj4/B2LqaSI/7czYhpOF4ElDsI?=
 =?us-ascii?Q?UzD8Rmos5IVSq6uUBfS0p9gbRl+HRPAjIfUdTYwXlRoFVhu5AJRvvmf+TR9b?=
 =?us-ascii?Q?DaCdzlNYzWYOOHlL69k/vzyHJg0sY0HY0PwPSfgpc/r8Js1dmgatONuuYEZ1?=
 =?us-ascii?Q?cC3Crq6aIA3aDT+sNuMBq0ZxCl77IJPD7v52U8yyq4W6DtFDgFLvI35raG/d?=
 =?us-ascii?Q?J+h4b0l/MoHHWJ1AD8KRvSFz7sbzxKDfQ8nRb5TrfKp6xT2j3S3//jbaNOsn?=
 =?us-ascii?Q?bpyvO5/DHKjsPRohvbKpJp8W7Z5igEL7Gi0JT6S/MYbE2EJJp6MAJ011wUP3?=
 =?us-ascii?Q?VqOPFpays1qBX27k5GcAfapRNWAkkyZgoJ011l0ixmeHycf7fcUD+3bAmE1R?=
 =?us-ascii?Q?fwTiIt4M7UoONsuk+MxGKK2vJUYlsZRwbRV9B8T2M2A6R7M6kWlVmg4zN447?=
 =?us-ascii?Q?XlmvxjmF75/hll0sxglq7C0Uj3YAIZQ7OH75UX8TT4o2N5uoYNg7gKJubO/9?=
 =?us-ascii?Q?+t+j8mT5hUdFN1OcbrI6ySn74887qFY31wxdvQKoBWeF1ArnrwESpF8150wX?=
 =?us-ascii?Q?JSL5PYlL3kz4pDTrI/E7QGdL9kbdXAgJ441+SYWD6gHnfTHgVk2qRcUIWHOm?=
 =?us-ascii?Q?6XB+dockh8gn42UAnn+zh8i6qOYGb07C4PHRmF1A1QO3Gju3H85eE3NtQ+FH?=
 =?us-ascii?Q?rHZ6ttWC/Psf2AhU7RN4HYjGkbPfP6yYMXBOiEYvhGaoZxdgY9uAp/4ywUcd?=
 =?us-ascii?Q?JMEePIfuwyOPqMSiFTYbY/PyexnoBw6gICU8Mr5/UfB1Xau8JYXOTmIcpbdE?=
 =?us-ascii?Q?HCg2WYrpgAVRljG0nnvj0kNtWq/i6yqeEYYK4PAohhEj/1oEnRKYAo0cp2ab?=
 =?us-ascii?Q?rC3VHYY82jvUnlWCnOJJoiYLNY4nVa5PDA1xFJT7AuyL5fu1WoL5hDFAgiMc?=
 =?us-ascii?Q?T/Td+O2jrHwGwCVvEHcNI7mMfPEI8hFdZ1a608lSbDcaliw99LbhnBNHHTcm?=
 =?us-ascii?Q?oStwaBCt1b0ne9tUi79izWgbBvjRMFpIbT7jVNXw194r3/Cc0dP6zdYEHOph?=
 =?us-ascii?Q?u+L7/jdd/7WBbu5ezsrKOrgIBBfXf2A=3D?=
X-Exchange-RoutingPolicyChecked: FrEFDx+9mOCmON81py9w5oB8isJt+iguQS7TGvzZODIY0KkD7e+jYk024mx9ZUtcg2d4mNgNc/gR0Q5t1TzfGqenzLQpg77ddOtvlsJGfXb1GazweaTmimRsJ6GQG2yYOCOr/R/yh1t1mQCvWAVU3sQZTOO0scMCK10R01g6fctiXDoRtA/EeLxFTOoFrB2wEdbMKwEo+4qeHbh35/2r0n14mqG2nTw2kx3YzRCdZo3UcBrLzLKPMF2rmX7uradguLuFgT5LLhiAegUWR6GaaJxLhIkuEYdLxF9eL+E/olx4DynE8t4yYuEdbl5PVG0XixY7raONY/gC+wNlAUZG0g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2df1dbce-577d-4edf-d98c-08df4f894318
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:58:46.4384 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H8x8fh8Xn3wj5F4KAA0z8X9F/0sbBP5fnskw1t0oD+d2Ury+W6brF6Qj2DvfmDYcnxDZZy+4HvDkOVPeEwOl5xX0WTvzxnUC/5AlS573dDY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB359463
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:49:11PM -0800, Stephen Hemminger wrote:
> The eal_fs test needs /proc/self/fd to find the name of the
> temporary file it creates. FreeBSD does not have it, so the test
> returned early from inside test_parse_sysfs_value(), which clang
> reports as unreachable code for the rest of the function.
> 
> Worse, returning zero reported the test as passing when it had not
> run at all.
> 
> Build the skip stub on FreeBSD as well as Windows and return
> TEST_SKIPPED, which is what the rest of the file already does.
> This also removes the unreachable body rather than hiding it.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  app/test/test_eal_fs.c | 12 ++++--------
>  1 file changed, 4 insertions(+), 8 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
