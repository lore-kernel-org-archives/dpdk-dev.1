Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006FA606A68B
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HodTZT4A
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9EA73402C4;
	Thu, 17 Dec 2026 18:20:25 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 85077402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 18:20:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797528024; x=1829064024;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=TYevDdpVWb5Cw43oevQJetnYZCcIRwq2ulc/kyeYsWg=;
 b=HodTZT4ABNwisg3/9tQ5flciEJMIiuOASxN72rkUQHYpGK2Wx5jjmKRg
 JfysYMS4OPr+YL7QLNFPahhLheP71yBH2qv/faguCXvj39kaw4cyiHOyt
 bsFKk105n4VahOZBS5gOWAjxyrb9CtuXW+rvzKhyKz6vCvzOj5vVjiowk
 sRoB6kCiLrOS21RPY/xK2pSzHbsvhR3zps/BeomgRpUjll/Ri/DtRvSk4
 CtyboKBeSZvGd+H4v2pB7VmgPW3swfe61YrBzcvPUzIajkyZSuYBy4S6x
 AueA3reVznixVZ9VwD9lO8T3NF+JEZcBsmUXWfbjdY2Z6D9499pwY+i/O Q==;
X-CSE-ConnectionGUID: 1/LZTeLuRhmf564fMD1RwQ==
X-CSE-MsgGUID: kWU26OIgQde+wFlx6plw8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="174077"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="174077"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:20:21 -0800
X-CSE-ConnectionGUID: AjooQsLWSBm3RGvfdnNssA==
X-CSE-MsgGUID: oxMXzO+OS2ybDTT6KymQlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17499466"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:20:21 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:20:19 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 09:20:19 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.19) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:20:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TVnXi7IgehNtNLTyKUCXcZqf70FID3zeMU43SBA9lWcLnLohg6NiJTy0Shh/Cyo6FXRDhi22bw4vaty2lBtaIpCp0wBvLi7GB1Q0KpTzzqFTcZAqE3eOB++r/K2nShNqh/7Jo4bFT+z1Afx6e/1RtoENiUrPT5Omy4LSW6cXD+UDENzhDXm2sP51iL6fPJgJZbAyF+LdWcGqQ9bTRqEXCnQ66vczi6D/6WDU3vuHuA3HaK8iUo1zXGPEl0aUqtPYHx1HhcPi3HJlgw/fSYzpbktrNj9YDKvZQ1McYpfgk4wKCs3j8tzKarm4HLI770yqIQE5mZtVAOh+EhbRBpDvUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dIFMXceGJcHRO/WRTXhDX5j3BEs0Qosh53e7J+5ML5Y=;
 b=F7Afe7RYzO8Z2UtW6pspz7BaDma2WpZrCvakmjYD7zQPLjCIhEjwSkfx0gw4vihGtkJoWuiHZE2tV2Gkd5T+pciLcpADZkfXcLmqOioE+o0HNGh+9aN7q31HCJdwfpoF8Jn1th+DdPTzvhrL7cDe7QCgrQsflp1myPWAS+5k4wXnKDs5kJLPIV+4ih62RALQCjOIxPoKtZYSgrV/i9MkLi1rQr7DzFlIiBLqHw37WAp8pp2FrcM8E/CP7NgsdAnx1kVj6SN3/B8RSQ5NR0+s6Qq/mI6M7xRmcBAC5nMmqe40+GIJI//e75xK30dpQfNQKc6VSA5LzFFxN2q6uRzjGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY1PR11MB8080.namprd11.prod.outlook.com (2603:10b6:a03:528::22)
 by PH9PR11MB126636.namprd11.prod.outlook.com (2603:10b6:510:3e9::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 17:20:12 +0000
Received: from BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b]) by BY1PR11MB8080.namprd11.prod.outlook.com
 ([fe80::2753:b476:2b06:9c3b%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 17:20:12 +0000
Date: Thu, 17 Dec 2026 17:20:05 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Girish Kumar <2girishkumar@gmail.com>
CC: <thomas@monjalon.net>, <chenbox@nvidia.com>, <nipun.gupta@amd.com>,
 <shaibran@amazon.com>, <evgenys@amazon.com>, <amitbern@amazon.com>,
 <atrwajee@amazon.com>, <dev@dpdk.org>, <stephen@networkplumber.org>
Subject: Re: [PATCH v4 1/2] kernel/freebsd/nic_uio: add write-combining for
 BAR mmap
Message-ID: <ayQZxWLAw7yP8IUY@bricha3-mobl1.ger.corp.intel.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
 <20261217081629.2442-1-2girishkumar@gmail.com>
 <20261217081629.2442-2-2girishkumar@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217081629.2442-2-2girishkumar@gmail.com>
X-ClientProxiedBy: DU2PR04CA0041.eurprd04.prod.outlook.com
 (2603:10a6:10:234::16) To BY1PR11MB8080.namprd11.prod.outlook.com
 (2603:10b6:a03:528::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR11MB8080:EE_|PH9PR11MB126636:EE_
X-MS-Office365-Filtering-Correlation-Id: fd02766e-ca32-49b3-9de4-08df5c6201ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022075727099003|261009221227099003|261021121427099003|261021135927099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|6133799003|11063799006|4143699003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: LjM40ZoLzfYN0nEsrtTUBW81KNF3hRucqUvdU5HvMJyizmKRBjbt17rv+vpazLdptNpYqp6fixd8hK9lysRL6YfGUKVMVdAApFoCw8R0NqoyEaytE5BvrAYbNf+BfKoiltbCJW6aYGVAdQcsxyKmZ80uqpNj5bpjG1eB/J+k4qT5njz8T7jl8WKArqEVe3ZjLdLhZD8Hy1l+l/say54hByi20tLYNUk1p9usrUq0OaX+k7LLIAiNXN1P0XbYEWsj98CkhVieiXaAxixyWS6DtbW0JtCQMXQDGzXhu5GDCLqVQefOIPP+hIkQEzSotpVb4aLh6/SFzk+9+gOcY4TLMpxqanLQec3DLnXTz/nqRJoMcvU+92SrYJv/kLSZ31jCKSWsf33XblKPhC31BC74MAPh+nwDJg+NUN3uCGRtA600NeFl7Yhwuo+Q5W4u695Repy54oBrgEwuYWbG+QNNiyuxEHWwPcd/W6in2wFBkeFgJNNUWzJ7otpRv1VBtBVyxFJ8H0WEvxqYRr2y/8xYlUnlfVlWfzbAE9fwNr0WFDtYsyI93ZQ5KmvQ46Ap0icMl9KRHgQGtfW5Oy2+FJrDCDqBgJYZ8RYsBkd2+0g4KAvS4HN21AF42EkgEZBVnoKxcQT5ASrHm/Is3ptumiMdF8PCeRrRB6GG8N+FGr/Y27Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY1PR11MB8080.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261009221227099003)(261021121427099003)(261021135927099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YGfpuwyyfwKxmyXOzU3LBpbRWyM4C6Y1krMtmuqixerez2LDrUu59C+kbWYt?=
 =?us-ascii?Q?wJwVR02THKRDPzLfS9jlLdHIorQA9eAoowsYMQKjj+778WfP8r7ONxQNnIXu?=
 =?us-ascii?Q?DFStonwOX+b2cQsAz38prLH+6/OZXC/e9BX5F460awqAOyeBIRJqrAmRLhtD?=
 =?us-ascii?Q?fPbFfj7LrJCUiISRiC6kHJ9ZPVG6TW4myKcwvnKsD/cX9RGqYDWYsChBDZA/?=
 =?us-ascii?Q?5OypeO01ozSewZm9h55CpuzSnj7/QB0PswAfYWM5K5Q3haivYzLbmJeYdE+U?=
 =?us-ascii?Q?X5I1EJIu7FGHiUrFhbFCNFEcYzw44Mve/2d31nMzuvFfa+dEgFKzC/+dVVhD?=
 =?us-ascii?Q?1imx2iSgr4IQJ4/jHcaNfDw9mCtpzLE+1iLsyeJehYPStdMIT/H9eVo3F6gR?=
 =?us-ascii?Q?LTqwz6K96Egdx761muVwhMJg4sBI8ki8vBva4bcjV8RKjch8goR+1snVj51z?=
 =?us-ascii?Q?nK6Ul90diUe3UEFW2Se0LVpk43DUZQvx+G16yaBSttDHGHd0YEkdpB6GQBrQ?=
 =?us-ascii?Q?7E0ALK96yB3FGdgOhnvN13Ff5Z3/G1exoFewcR7VnSwF0eth6tSwz1wHmseW?=
 =?us-ascii?Q?XkCZHn1Lz7GXmPBhWptb0r7TJyo3kMIw/lbu5hHRhqbFfGeXqXY4kSCy6NBo?=
 =?us-ascii?Q?AosAUF+PU7f0uiwm0rSmEndUPUilji4O5uFDjdnHUQldia24aBxyrm65sQC7?=
 =?us-ascii?Q?YKwvEUV4HbPNSlenrYB6yZcLtqlAnGsEjSjDrdQcgLC5L0p7m2yTLkWhUG0b?=
 =?us-ascii?Q?F/lswIrMkgaw7Lmanv03Q99O6a1gtbKC9aw2k9LWbbbvBpDNUil22X46zwAu?=
 =?us-ascii?Q?6mkEwTh2H6BffkGPbl44pSfS/n2YbG8vklqHUoPrUR8xcfsCeXcZPpf1J3kg?=
 =?us-ascii?Q?w/xqSQZQdAre/sqeO1khy8XsGsN3OZn8ExepWA5o2wowOPKuKqyMLF1WmpxC?=
 =?us-ascii?Q?ioHPGdnI2Vj+OsicCc7ILlB4fHGQyvDTE965sN/yAxBRmH3p9Pj9WNZn+YxR?=
 =?us-ascii?Q?69Un7rPznHXBjIGibu2uokrT0H7tD+uvncM8WSXaNK7mrG7A7yS80VB9VzzA?=
 =?us-ascii?Q?TQPGnnp5ntromo6JBJw3MNZ/d2SvNqr9wQfuIQHuRTZhBCs49pb55HtHOnPg?=
 =?us-ascii?Q?EWXYNhDNm16y8zjNjXdRgKSt3TEl/8Nh+nuGDGuKoufqg9opKuLyNhDd9k10?=
 =?us-ascii?Q?pwmgmqWG5giw72VATk+uUHLYjWI+sXdqUsRGTa1FK8k2EEvacQvmH3VqkRfB?=
 =?us-ascii?Q?FyeNsq1Rh8u+qmQ4IPrAaVTPpnl3Aad3ZjgLiMxOSF2O5nIrHxtSoRYQ9fH2?=
 =?us-ascii?Q?uVm6/SrERh9R77O8vRE6d4fkcSKf7bZCD2iL5uad0Je55aG4IyOyEBqEHHil?=
 =?us-ascii?Q?9qjDRai3Zdh9+3XxYZdWzgRmzPr3J6HHguVLbXDTJ8OFSNccCikLPrIR+xOn?=
 =?us-ascii?Q?+J6jhSK45ECn4lVx3Ar7/NLUyEemumL8OQs5ZzYgEaGgQQHp7ZYhYpvMoVt8?=
 =?us-ascii?Q?E9LHE9TuVUrz2Zx0ntVcmMyRf+unarrDlW/d+0tv9qCxmN8MSghDN5FL9WEn?=
 =?us-ascii?Q?KOqbM+5IyRv4HzMH73xnx8m3OO65Xtsi/7YrLKkwnA33hf/c/86bCHf5vHxv?=
 =?us-ascii?Q?ejKCh2k/ubnEelQYf7L/Xho0DohHqECKnUpfdKGlk4ihDtaUHapBAV81BfQX?=
 =?us-ascii?Q?hVuPkAqDgSi9NUf5rjyPfUeyI1H27ZhvQVWEniAcZKjuZJIJMXZwnZUZdlLU?=
 =?us-ascii?Q?GhxHPuxGbJBdjrlzL8IeaMhweeJ0oGY=3D?=
X-Exchange-RoutingPolicyChecked: VOOFuKycm0PzR7alOQ+FW/OdoWSmkUD56gM1YFG8TODJLT2OsrIOS5lG94dBgaRd0pJcbjwvPl8xq2saq3qDFCWpkImx3knkkuaeNNI9KkkC4nJpkt8EXYkAAWfNhVtn59x+HGYKHnSdxdCpEFZP4rgREAiZoSIG25kNrzEhsUq766c6s5G8brriZdvcTBQ0X/R4hyzOlXJMNdodWY0QqTGIYs3ZAbyZMg/Lw9kAZsu7gqSjdOS/c6IBq7QwYhj53X+meq8Q5YFcIJ/IozXPBPGwCKFiYjX/PhmFYqrjlDvPNOZlkng4e31NeV6MC/ubkXRIKU8WVm0jOZ2bfEBSHg==
X-MS-Exchange-CrossTenant-Network-Message-Id: fd02766e-ca32-49b3-9de4-08df5c6201ee
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8080.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:20:12.2138 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 24hRPAl56TwpeFUHAIaj1Gya3jWKOwFEneD0SUlLt8YCox311PseNg28U//UG7GrgiuP+qLGsLqZMWx0t0q5u+ZeQ6IvL3TZ630kzG2QbUA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB126636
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:16:28AM +0000, Girish Kumar wrote:
> AWS ENA Low Latency Queues (LLQ) push Tx descriptors and packet
> headers through a prefetchable memory BAR, which must be mapped
> write-combining (WC) for good performance. FreeBSD ena(4) maps that
> BAR with VM_MEMATTR_WRITE_COMBINING, but nic_uio maps every BAR
> uncached.
> 
> WC is not safe for every device: posted writes may be merged or
> reordered, and nic_uio cannot tell from the PCI registers whether a
> BAR holds push buffers or doorbells. Only the driver knows, which is
> why Linux leaves the decision to the PMD with RTE_PCI_DRV_WC_ACTIVATE.
> 
> Let userspace ask for a WC mapping by setting a flag bit in the mmap
> offset, with helpers in a new nic_uio.h header shared with the FreeBSD
> PCI bus driver. The plain offset, BAR index times PAGE_SIZE, keeps its
> meaning, so existing userspace is unaffected.
> 
> A WC request is granted only for a prefetchable memory BAR, and the
> kernel mapping of the BAR is switched to WC as well, as ena(4) does,
> so that both mappings agree. Otherwise, or when the
> hw.nic_uio.wc_enable loader tunable is 0, mmap fails with EINVAL and
> the caller can fall back to an uncached mapping. Older nic_uio already
> fails such offsets with EINVAL.
> 
> WC is supported on the same architectures as in ena(4): amd64, i386
> and aarch64.
> 
> Signed-off-by: Girish Kumar <2girishkumar@gmail.com>
> ---
>  .mailmap                              |   1 +
>  doc/guides/freebsd_gsg/build_dpdk.rst |   6 ++
>  kernel/freebsd/nic_uio/nic_uio.c      | 136 ++++++++++++++++++++++++--
>  kernel/freebsd/nic_uio/nic_uio.h      |  40 ++++++++
>  4 files changed, 173 insertions(+), 10 deletions(-)
>  create mode 100644 kernel/freebsd/nic_uio/nic_uio.h
> 

Some additional feedback that comes from an AI review of this patch. As I
note myself under items #1 and #2, they are not directly problematic for
how DPDK uses nic_uio right now. However, #3 does appear to be relevant,
and I'd also suggest considering improving #1 and #2 for future robustness.

Regards,
/Bruce

  1. Changing cache attributes after an existing mapping
  Confirmed. High confidence.
  
  The comment at nic_uio.c:124 claims:
  
  However, nic_uio.c:168 changes only the kernel mapping:
  
  The FreeBSD source confirms that:
  
  pmap_change_attr() operates on kernel_pmap and corresponding direct-map aliases.
  cdev_pager_allocate() reuses an existing VM object associated with the device.
  old_dev_pager_fault() obtains the memory attribute through d_mmap when servicing
  a page fault.
  Existing userspace page-table entries are not retrospectively updated by this
  operation.
  Furthermore, FreeBSD's own amd64 pmap_change_attr() documentation explicitly
  describes differing memory types for aliases of the same physical page as
  undefined processor behaviour.
  
  Recommended fix: Establish an immutable cache policy per BAR on first successful
  mapping, rather than permitting a subsequent change.

Digging in more about AI's analysis indicates that this is not really going
to be a problem in a DPDK use case, becaues of the way DPDK mmaps the
memory. However, for robustness, maybe consider following the
recommendation.

  2. Unsynchronized cache-mode state
  Confirmed. High confidence.

  The relevant accesses are:

  nic_uio.c:134: if (!sc->bar_wc[i])
  nic_uio.c:159: if (sc->bar_wc[bar])
  nic_uio.c:176: sc->bar_wc[bar] = true;
  I specifically checked whether FreeBSD provides implicit serialization that
  would invalidate this finding.

  FreeBSD mechanism		Result
  Giant kernel lock		Only automatically applied with D_NEEDGIANT, 
  				which this driver does not specify
  Device reference protection	Protects device lifetime, not driver state
  VM object lock		Explicitly released before calling d_mmap
  Kernel pmap lock		Protects the page-table update, not the
  				driver's state

  The FreeBSD device pager explicitly executes VM_OBJECT_WUNLOCK(object) before
  invoking csw->d_mmap().

  Recommended fix: Serialize initial BAR resource allocation and cache-policy
  selection with a suitable FreeBSD sleepable lock. Publish the resulting state
  consistently to the pager.

  Simply making bar_wc atomic would not resolve the complete check-and-update
  sequence.

Again, when I dug a little deeper, it again appears this is not going to be
a problem in the current DPDK use case. However, it's worth considering for
robustness.

  3. Failed attribute changes may leave a partially modified mapping
  Additional finding. Medium-high confidence on amd64.

  At nic_uio.c:170, the driver handles an unsuccessful attribute change by
  logging and returning the error:

  FreeBSD's amd64 implementation of pmap_change_attr() explicitly documents the
  following for ENOMEM:

  In the latter case, the memory type may have been changed on some part of the
  virtual address range or the direct map.

  Consequently, failure does not guarantee that the original mapping attributes
  remain intact. The driver retains the resource with bar_wc still false.

  Recommended fix: Distinguish ordinary eligibility rejection from failure
  during an actual attribute transition. On transition failure, restore a known
  consistent state or mark the BAR unavailable until it can be safely
  reinitialized.
