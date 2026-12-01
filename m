Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4122606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 08:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kEHTc283
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 76B3B402B8;
	Tue,  1 Dec 2026 09:59:42 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by mails.dpdk.org (Postfix) with ESMTPS id 7D76440289
 for <dev@dpdk.org>; Tue,  1 Dec 2026 09:59:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796115581; x=1827651581;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=ta7RHZveo99yvvkFOwxa/QBTOhuSqQX1dIX7E0zYEls=;
 b=kEHTc2832QNnKk4TFmBWMmO4Ii+yC4i02eyP+MsKf6jvRg+V3LnTngJX
 9oz261OyMitCS18ImKicxYntlsDNyWUPC40hmq/r1aCeD1D69UEKekjhh
 5pnvbwZ6/bc0fy2v4GvjEJw7/YHKaMqYlk8qBQvfDXyY3hAdRxKn905Tl
 UtXrIkylJJ14cNpWGTOtw8/ROtioMYN0ph2cDLpJzpoVhVyzhoNmLfv6e
 6kGCPPwq2paqAH9UFkqecjcbRxDiqoFhIgdK4PaJA196mOS6Tcwxhumfe
 VDPWdJ1ZvJTaF/IhPRqFACoQ8v1VsbRjmDZ7pMGdZU9WtqpTNsrlxqUZ2 w==;
X-CSE-ConnectionGUID: x2S3ghb3RkGH5XoE2y4p7A==
X-CSE-MsgGUID: yGswIi2WSwewNhD9VWB2IQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4945731"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4945731"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:59:39 -0800
X-CSE-ConnectionGUID: uEJNicijSpGBiOTzcjbhpQ==
X-CSE-MsgGUID: FOeYkorjQSu6v70sl7SjWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13586478"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:59:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:59:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 00:59:38 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.51) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:59:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eU2NqfMKmv7TRzOl82t8a7i1Q2G9qJgiauMMXkWDDgmaTwv6E9+NSvzlUjxBisue6TNfKlCpa2KrU+h4aS8gV+M/q+fTE2qHD9HomEaZgLW4SjQKhh8YR6WNRNNWaleV7EKv+le6tzNpA+XWZW30W+Xv/NhVmtlCDkxtBdufewNX7NNeSUY9nQg7PbbgXgvlAdzEBquwv+B0Mv1vM2SFyM6YQb6a1xgQVhqak836pBH1/nKsDVCboG/Sa0ShNFNvZfnN1GklUpwv1D92Lk8Zk6zEBgqGr+Gol/HxIMqPQfVURvjITaDMrv4GW13FA7hJeXJ6SZguLQroUhyjziSIEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ta7RHZveo99yvvkFOwxa/QBTOhuSqQX1dIX7E0zYEls=;
 b=bsJKlhkVsvn/ISF1jn/71mGpuoeK4/kDN8eMBDgMUn2CmLdha4WnJ7URY7aHiSThcbAVzArwi4r2tIbeSqugqfSeVBUG8KQDE9+PEJnhl8CpvPABxa0QlzB/Rb2gswwjrc+kmKfJv+YufFsqhrLWlf5Hc0+EdlzpX/b+URCoLDx4z4UtDpXj7CUh2G+aA5mwBbbL/EgOUYf0wD8ZGcscswgr16TTNvyPlER7PqMx/WDzKsSgf2I6KIlkNJRknsMkiyxuuM0p6TWUa7vXfazTD8/eNGuVVvWZaJZnqKa8JVdwILFs2CTk25/8e++mEjkID/hl46KUfxPEiE9Kb+UQvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY1PR11MB8080.namprd11.prod.outlook.com (2603:10b6:a03:528::22)
 by CH3PR11MB359463.namprd11.prod.outlook.com (2603:10b6:610:347::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:59:31 +0000
Received: from BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b]) by BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 08:59:31 +0000
Date: Tue, 1 Dec 2026 08:59:26 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>
Subject: Re: [PATCH v2 10/38] examples/skeleton: handle SIGINT and SIGTERM
Message-ID: <aw6MbsPPM-jfmQRz@bricha3-mobl1.ger.corp.intel.com>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
 <20261130215203.886245-11-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130215203.886245-11-stephen@networkplumber.org>
X-ClientProxiedBy: DU2P250CA0015.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::20) To BY1PR11MB8080.namprd11.prod.outlook.com
 (2603:10b6:a03:528::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR11MB8080:EE_|CH3PR11MB359463:EE_
X-MS-Office365-Filtering-Correlation-Id: d5ac4fcf-cd42-44af-071e-08df4f8969ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: YZb81YoRiWgu3bV4Ve9jTWMLS4PiZYmfIVFDp2CapZcvxjF0TJssjWRadwdQWqKZB6VLl0Hu5i/EgnLiR4bbRr3PQNTt4KvfRgwBpL0GUAC1atV+1ECVMWn2jiDZGwD42Lciq7k6en+FDQ4xaRs9t6sdCUF8kkBsIjC4aKlOgxL7hswrC5DC0QAZb5CeyYKfS/KoP2FGyW8OHKDqRu+FrvE5pKzevkcQY7Fp168uf226FnZ/LmCLgxvJlOMMHrfHTP2HYDcfXCoU3N3zGzBZxd0henCtygDiRS8QPfqeKPuupqClc+czIwMvxIvsFtDwlBEWo/yW4B6H4MlY1d8CrwEBzYN6UhuWJQhbwJZEHkrJZN6fy9aR3vWZcZHE9Ktb4qN5Uqn482Yk1+VifOaf2RFU3jaO/ouMqp2UN6a6PPeXghbyRDghKlfU/3wSy4bIRnYaJX9TUiqjMBiYZRMa6x0d6U3DhuSa5O9kUMqaVsJDPtf803qBOPUwxTJSTRtDqk26mao3VJa7wXDZpkGud3J38/GBfbpdaoMA+DR60uo7kPCVdi1cRxtofUMZE+9XxoiK/ciNSISy2lZ6ch5pmcSdxPMuKpmtv4qUmCHjhjCkyrfsOYwlyXVNjswVi1wBNlkLkqLx3kslFNrmMXc3nBRb0MkaRZN/GMVHS0++n94=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY1PR11MB8080.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FYPrnXKY8v2n7C1ThFDyV1G+Z9ouDayxC+LrTR1Wmk/cSoir5M/aCuY9OWTO?=
 =?us-ascii?Q?ZWHUyQIR+aun0FIupIihWNEvrUmW+QHkdOaUol08cBCViQs2LJtgm2zNMIkP?=
 =?us-ascii?Q?pA7701b8CPv9vLyX/UbFdD9efnAzcCC6gnxzmBQ8AKrq8YL+hBVP6bvqFLFR?=
 =?us-ascii?Q?bhAEUq2pnTTlEahz5mWA5/wrWqyugJVF8OW7NH/MbZiFbFYbE/hzojs5MQ4u?=
 =?us-ascii?Q?sJ4liTbgLIYzOV+afYHtlJ4QB4inJYEDQ6mj7K0uzWjuQz8J27vk4+jnhRaf?=
 =?us-ascii?Q?AfZaJ3NGUGVgkS/RR7m3VjEBJXH9unIjdyZ1IcAUMrpJHaAnDNaoutpr7EBw?=
 =?us-ascii?Q?J2PzXXJQCdmcpWWTG1xy+KgM9PdmNOSuyk9Wt2JqT3KZG7vn72Vtd//LC2O3?=
 =?us-ascii?Q?K7Oq8T+pM2G/vGnjdSyqlcvEtVhipJddQFhTclkNBxKSrs5JMe6GXxUfzDzO?=
 =?us-ascii?Q?CWvXl1VrpSiNCjrR9GrPLHXfTJGpeErN7llbK2bLzhH0MpxYXvloEbf7l70S?=
 =?us-ascii?Q?b0X5HCI4ePqld/TbMdHLNi8E5191GMm4iP7wxsbdWndvdMz45MAuDxR6mddy?=
 =?us-ascii?Q?E8XEefvPdxWTBpm0neO37pXCzq5fDHKL6MquBBKQlP76G6u+P63dWXyKxfxb?=
 =?us-ascii?Q?Z23PyB+MpYjjnPM+76/4v9chOyhS4xnbA3pCFd7deff/AcWxrlW899klO7MY?=
 =?us-ascii?Q?XYanheLcmUZkR7BdlmL60hiyZjsdwwf42atN1YxYCFcpCp/nzqcecCvv3eKx?=
 =?us-ascii?Q?lS0xuC31BKktkJV/NUxTbliyl5jVzpvvGOVvGDrL81AlkDmXou9GmsMmyvUs?=
 =?us-ascii?Q?EiDjZKnhjjrszVaROxUSmX/X4ekaU0HG662S3oB8e9gBbttXbMMd2qktWOi5?=
 =?us-ascii?Q?wNXl5WmtHnW9G/RlN7uXtR+XNDEua7/h3AGljq47VOiiRczDusqWlfXXvX/2?=
 =?us-ascii?Q?3kSXoTBbq9fMJwU40AJtS1LgmM7Kh8t25PJCWOdoRAi6fGo3D9WLl195EnQM?=
 =?us-ascii?Q?yepaTQFDxgppXyb6/QTdW95WeZCnj1JhAXEiSuCWh98u0UplM0J7rNsmCYc3?=
 =?us-ascii?Q?C7xPKjIkzS2EDH/meEaq8cZovCjIkI5JM8Gmnm+RBThgKBA1/B2yfUGK4dNn?=
 =?us-ascii?Q?8+/4EV17Vceu8CRCXFYRI+6OOYoVrJJewjh1oopCvHmXggFDxbrvK70lxfzG?=
 =?us-ascii?Q?RgbYdD+eq32+D7KOkrh5RcmIVRi2KPTGvVrgMMdIk1phf1aotDXC+TObzt5i?=
 =?us-ascii?Q?wu2kGCaxswO5jnZV56Sgax3IDNGdAt+SnaTIv08DxVkREKbcZagbcgfz/FO1?=
 =?us-ascii?Q?66TrHYO00V63wHU9tYYS41UkP7xV6AYpWFYV4i6kSx1NjcQLyuGF08jrXET8?=
 =?us-ascii?Q?EUlV5OTE+6c2wmeichWqj1iKVVKAtjYqAwbipcjDEvBjRazi4oPnaGuWMvl0?=
 =?us-ascii?Q?FQMildW/q3hWby9rMaJu5zyvufBfOXUbpMm9GXquidgJBlH3ey6uj9T6mmD6?=
 =?us-ascii?Q?XROY2CcV1wv5KYJQDYsr7qLLQ57dY/ZKw4xDgaNeEaZAAaJORx9/wXpHzS2w?=
 =?us-ascii?Q?CPwk/mFUH/mdIUy2GUpmmvdVij1koz+/sPwet1LXPNKsr0OgUl2vZccK+3wR?=
 =?us-ascii?Q?d8SZgHhF1gGKUJlFhvI5CKIR0moe8NubEsHGB3dFqbpzgBbg4wMD2hJ3DFnH?=
 =?us-ascii?Q?AuUaEk50fku0qefLD1JjEAuxJTi05bsH00xRc0VoDdWAFtOQ7AZxvfrgY4pT?=
 =?us-ascii?Q?ZXL26Qlyp1KFMasUDFbV1ODXebnSxCI=3D?=
X-Exchange-RoutingPolicyChecked: KL5D39zjOXNNoVfOsy6pFaTUZQmT+vevT51bqNqB1I6NgBLsh9g8cRXHrM9v9z8K/nD9aSMKJ3GsjUB75a9w+WKbAp/5kHcmANT83QpQmQOoISBp9TBPfUOK4Tiuh729RCwiBq6dTZI1rEVyZADgzBH0IsfuXM5P3Q+3i0QF9+XAOYGuWtiTygLAE0tnN3knYTwzE3T+V+j3hsYHaz7eUIhYILFjNfvRmInZ91cj9tmNXnR3DG10BNezgByiM8E0cKVWEkCYvYS/poqZWMyjfbHlECNHUmrLWYvOSoKiqGJ0Vr5RefGuRKAXU4oN+cWt1LVS5+AGexmcRsqNm0siJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d5ac4fcf-cd42-44af-071e-08df4f8969ac
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8080.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:59:31.3934 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0g1lOXpcZTL+rOz+AD2RaqqCe3A9tP6DvLdZNq6pD8w7wveGKAm18fvXwKTwaHCBsklUXWfhWkYc6yySzb1C0KvEoSj2g/es0boEHLdB4zI=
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

On Mon, Nov 30, 2026 at 01:49:16PM -0800, Stephen Hemminger wrote:
> The forwarding loop in lcore_main() never terminates, so the
> rte_eal_cleanup() and return in main() are unreachable. Clang
> reports this with -Wunreachable-code.
> 
> Add a signal handler setting force_quit, as done by l2fwd and
> others, and test it in the loop. The function is no longer
> __rte_noreturn, so the existing cleanup now runs on exit.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  examples/skeleton/basicfwd.c | 18 ++++++++++++++++--
>  1 file changed, 16 insertions(+), 2 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
