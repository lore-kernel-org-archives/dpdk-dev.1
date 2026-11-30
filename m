Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDF4606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 14:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WS6ftJjr
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EF4AD40288;
	Mon, 30 Nov 2026 15:14:47 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 6080240260;
 Mon, 30 Nov 2026 15:14:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796048086; x=1827584086;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=1/2nnix0Mo82B+mDXUajiM8Txt3B5BLsNdst6M99rRw=;
 b=WS6ftJjrAfHkZTNQ1YykV0L8zA3yZYpl84qtyZqxhRACqj2v7t2wEl32
 z40OLBQt3ufZsuylVYjQW2L/cSuWd9dr+Gw2/AvaiUDJ8sW8pn8Akt2Kv
 ddOFwpWUqzzeFl7PvJpQS39s6COObfH8PZmWT1Jz/ghmrA6hDGbjV9nx+
 Gk+HHSC9sAGU85xOyjduVbKTC9z2Pm3kQW46ZMoKwFMTaWpMgdyA7HTzO
 keuUUjXBTkOq4YUWplAqV98sa6oGHdD4sx7z+8rzAQBaUcWnYaCKtoQdw
 w9TKqx2LdnV784TM0IGlhV9esQAVsWWe569X1bvouAYntSTGhckqvedgO g==;
X-CSE-ConnectionGUID: UcJo9ikLTY+48JAK9ISyNA==
X-CSE-MsgGUID: tckR0ZChR7aD4VJmGxlkbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4781873"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4781873"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:14:44 -0800
X-CSE-ConnectionGUID: YczZql5CQ2ucmEYnX1b57Q==
X-CSE-MsgGUID: c+RFmuaAQpSPE1s+qif8MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4451065"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:14:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:14:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 06:14:42 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:14:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nA1EQ6KF0ZoCHX8z7os0FI+KO1KYThk9YIotuMihHluV/3oJGUaFzmhdsVcBziIWqaZGRYi121HGKahsLQohAy1Mlxn2Rn4IqpKlQOsxwt+OXbYJbK0Rqm3ZfwG4s3izw5kdh1ht9L7cW2oPhv6fdeGg8ijwNofaD59XQ6aG3Fa6KEpLCYOAII/GVOcO/Ig/9pkRgAjjuD9aKLlHlgSXTfBUBY3bqEGFoenSL6BHkh9EmgsNygjGaf9C7Hd6oMaRheGSJ1ZTgp/o7ibB3MC5d9isYXMSetEm0vp66e6Dm8COJvf3Jzaa93FewFsbOqQ6EH/nhCCfX8aoBE+IOkdc7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1/2nnix0Mo82B+mDXUajiM8Txt3B5BLsNdst6M99rRw=;
 b=RdlRPZGypCXnBqJfr5lP9DNowgyOzEIyTWuiAscGuXdxp5kPd4lbNGk3jOgZv2952uPsmTncwI6wIhzuueaJQrSk6fC3foSPbTqUoT1nnqmh1lK2oqxaKco2nETEJinNGw/wRmo+BrR3JG/aLXfkkawqdu5Hg8GgVn9GjdmVK4+OwEzgwEyP8s6eo4c9N5yg3YCck/IkjuSCUqdfk2M3Iul0+iOt0biVyrhbepuA8fAoVHkR6/7S8RlurYumWJdBX38g+YUVu+rPriIwpmwin0Rk+H839UKf5nSdxF3RTs/SD7v1tnVoQM4Vd5N/NVLlpnYqVYFZcuCcLuN0OgSbYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS4PR11MB455855.namprd11.prod.outlook.com (2603:10b6:8:507::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:14:40 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:14:40 +0000
Date: Mon, 30 Nov 2026 14:14:34 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Robin Jarry <rjarry@redhat.com>
CC: <dev@dpdk.org>, Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>, Morten
 =?iso-8859-1?Q?Br=F8rup?= <mb@smartsharesystems.com>, Stephen Hemminger
 <stephen@networkplumber.org>, <stable@dpdk.org>
Subject: Re: [PATCH dpdk] ring: split 128-bit pair copies for unoptimized GCC
Message-ID: <aw2EykHIPc6DPuTV@bricha3-mobl1.ger.corp.intel.com>
References: <20261130122929.246502-2-rjarry@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130122929.246502-2-rjarry@redhat.com>
X-ClientProxiedBy: DU7P250CA0019.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::12) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS4PR11MB455855:EE_
X-MS-Office365-Filtering-Correlation-Id: 5583f115-ba83-40d8-8371-08df4eec45db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026135527099003|261026130827099003|261026121527099003|261026140227099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 9BxtoGMhXVmhWWPzfI8Xjs2J+xQV2OEFM2534Zf3ArAtXIcZczkjn1s9TczWM9Q66ZQLlov1h8WQ8AiUoUk83Kl0bbub/pba1VJ6VPAFeRTDqx3r+t5e2nrnQeeaeMtLF8j+EN0QTQTcUzKUny+vJNc0/ZJTd7exBcubdcbJzxdko+iuOL5MJrRK6h5/WI8uk/XwJjplE7KYsCz0NjHPlJuSfhQfT0ikolC76xWMvhyAiX/fQR882Noumhff581RVIFz09L6vdDI7wIX60JudHAA3mwqoJLZuqCm167+Vcc2s+H0nM0rfVDhCtiYpA2TGGvsT8yqsxqIgL03YdAkPxFsWbnZkXs/H6RBWDGpOjptAesLDqQmDN+cHd4VaGcm0fWbYqkgrakJxZyPHfX2HeTlG2ROMj22ad6tboZJdGFcy69tWzxiQAQ8N4lI5452wa4exdmnK//EZK+BFxuUBYZlzAUYfOyjlsjFSNDqnmwvWTVXRzDK5R0gO+ccM/KmKiqLQmPj9fmikuhEw8lc2TEKoXSGNAJFE9cRECISl9Dc1pcpuAGIUInlh1VmjZ08swVW8YFV3TNSOwiiOaqfowxQtYGY/epSKacCh27WR7dY5tcUPUmWtHQNFe+UlCPVTo6bLdc5iNEaeu9gawpWuFgBFmjGIxjUwsDH/bwcHgg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261026130827099003)(261026121527099003)(261026140227099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V3B3LurWy6HgCbWeWRPHcpV1pLaOLwj/8nuLAz06nOZFIi2k6PcbgqqHUEwJ?=
 =?us-ascii?Q?grEWdkhY3v28a6Hol+JF2TlFr9eMpZS0exLucJM+Lj3uDHGRCE3W9SEga6T1?=
 =?us-ascii?Q?O9mNPbJGCQLZ7DCpcaPFSNbxtlCr4KlS8OqB8Lf4wO0TePLfeoGyuOHTxXJb?=
 =?us-ascii?Q?PWsRFWwyYhjwAgTv6wQ026SWJ69FveH+nL0xL+Jsumt63kRvl7NmfcHX2uz5?=
 =?us-ascii?Q?j54rXSVoEAoroZoI0SbZF5TwlT2X47v5g/41aGIHUZZoxUprdgvVtNGCvc1P?=
 =?us-ascii?Q?Vwd3lTgbZ2A20ZC/QowBTmWioXjEhljWz+w6gfT+CmRpIIw03WKChPIDpkeR?=
 =?us-ascii?Q?/o8AGaCIL5NrvFW+rgv21IJmjCvII7flaxX/FeHwM9adE9fSzKCJG9nYphZ4?=
 =?us-ascii?Q?EPFVUFMHVbakPvr9OyXrFEfAOy1TsIz+jAFxIt4R/On5oqZqgcosTVOnAfU5?=
 =?us-ascii?Q?0Vj9GhkS5Y5cHEaNJUXDEWhmaXfXQPTa/DmkZ9VilqeRqKe1vw8SwC+YREd/?=
 =?us-ascii?Q?ztJ1guwSxUj3DPZF2Jx0+4zZNsihrQzlDkJnpc5AzNC2DvlUcSnycfApRvZi?=
 =?us-ascii?Q?nYKhY2gskyJ4fBiFSgkLmqGuF+54Eb2hNmW0ozHIqVkZIGIE7vgXM1A3v2nw?=
 =?us-ascii?Q?oYUzalSJY8jjWgZQyCkyWKLvhQX1+EBCtmokTzlb+9/q4MbJQdgmUT7l0qET?=
 =?us-ascii?Q?0AJaje27A3Xxm+peMwzT2f7e/e/Yphv6ZylSjcts0CHT0ICp+6Kh3HifXug2?=
 =?us-ascii?Q?L3bMfbeIHGQ9abVnYXTqXlXI70YrYBIg8HvI5Eub7h8+3dbN/MDOxDZXQo+M?=
 =?us-ascii?Q?RfOjEKjbvDIjVZqlXh6WTS9FEl55mh7u/dj/J4273atgaJ/og+FsYa4xFLBw?=
 =?us-ascii?Q?X1QSn9XSugbyeDIYh5wpHjReVD678c/CejVzmTZBAfXtN7AKDai2xpf071Ol?=
 =?us-ascii?Q?71k/8ieSIAZRYBGPbt6aT4Lfn44nm/qVmH+SdormeXNGca9oqmAmwPO2AtGN?=
 =?us-ascii?Q?m710Xoo2LMRiB+RgJd73JtQwfqT3VIkNVkKPGwLyQleWsgEphf5NoCindtK/?=
 =?us-ascii?Q?+CeIyRUobvZdjNzN51eRiPLaJX2tCohjYJ2+eZMRV4+p21ddY/E7AYXNyxNZ?=
 =?us-ascii?Q?n/aE2UgvKkF7STVQrh3VeeqrsR1POsMX6DHvpVz1nQFpFUXSPgrQ2ZosUDjz?=
 =?us-ascii?Q?w7OG7oWjgmPLKBhLVFoDLRPAR3DHuTfLWFmVD22A/rU9aC04v2pD5ZpCmifm?=
 =?us-ascii?Q?xfyViH8ZfRSPnYbzr+Uba1yMl8Ij51jD//WaHS5cME2XPQ+ffyLkuGJmHn8R?=
 =?us-ascii?Q?9WJLT4qINnN48t25eCxm8noFIu7rvLEXaQ5TDLGsDusgZDmAVCM41+knogFP?=
 =?us-ascii?Q?X7yBjdEalC8oCAqWXvli7NYaOKppt5BlWzsNZ6zB7Zq4pdJ8Vw/P/D9ns3C/?=
 =?us-ascii?Q?o5LlgTM11y5PDsg2md0dEuL4XbWJWJ4oYg/l7jvryHwPCVgZF5ra4d0texQH?=
 =?us-ascii?Q?bbQ7ClJIkwJAsxUQ2vLq/k59PTvD3IgIT6zngti4Rli/SKBv0JMZV0oeW2Zn?=
 =?us-ascii?Q?MMJ/bBuwRBgcVMXybnjD34p7+hrPR0axCIcolc00/vRAho0lt6g9EZ1aU77F?=
 =?us-ascii?Q?NMNCrCZ2Pvq9/6FhVF+5U6Hf9jL9GLzxVoDrBl3J+Qi8eMXY/WFAhkapXrY8?=
 =?us-ascii?Q?n0eh7+ti5nsiCGL/aI031lX83LmGLXTbkqSsuGbur+YLUzQVU6hCvDv672WR?=
 =?us-ascii?Q?Odnu4Vy3uZ8pEtPQDOpSAGfSYhY+/H4=3D?=
X-Exchange-RoutingPolicyChecked: ZaHyjveSLF9RrpkaWjvYIMZoiSfk/diX0ugej1tBZsDR6j433fgL2rwMU/q4tzwaO7+FRC7USmGPnU5/C1Ina8p6aLlj0dndBvqUNK72qYkj1YGilSRqax2lbs8OTT6RGNa0QFYcmIiHONfyRz9IaVCvsvj3PQpR5rouzjuqLTdw6SX3sHnpXfFXtZczvIUSapvQooCLbgT6gsmmsmpJ1rZsK4M1SOEbJCRWWOu3fbapajVpKUeqRmDSO0rD6U8R8x6OIAnZ9e95dtg7eGNkrQOkUbJvgrMMmDxpACk2OuJqAsA9XViJrPSJww/4+zaHSfNb/KOnd0rCkYM5nCI+MA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5583f115-ba83-40d8-8371-08df4eec45db
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:14:40.3067 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SUqQYozRy5rC38MLsqMxQc5rbOBN5HnopjBUWD9UOStfhWkBjL9UPrwP5f/2BZ84GfabB87mKpZCNcJQhn2C7jrPx8u3Q3newAIvR8/SDwA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB455855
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

On Mon, Nov 30, 2026 at 01:29:30PM +0100, Robin Jarry wrote:
> GCC 14 and 16 at -O0 report -Wstringop-overread when an inlined
> ring enqueue receives a 24-byte item. Without optimization, GCC
> diagnoses the 32-byte memcpy in the unreachable 128-bit copy path.
> The unoptimized-build warning flag does not apply to applications
> compiling DPDK headers, and the header-local suppression is gone.
> 
> Copy the pair as two 16-byte elements instead. This avoids the
> false warning without suppressing diagnostics for applications.
> Optimized x86-64 code still uses two 16-byte loads and stores.
> 
> Fixes: 812a18c167f4 ("build: disable GCC string op warnings when unoptimized")
> Cc: stable@dpdk.org
> Signed-off-by: Robin Jarry <rjarry@redhat.com>
> ---
>  lib/ring/rte_ring_elem_pvt.h | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
Forgive my ignorance here, but is this solving the underlying issue or just
tweaking the code to hide the warning. Given a 24-byte object, is two
16-byte copies not just as bad as a single 32-byte copies?

/Bruce

PS: AI analysis and testing of this patch also flags that when compiled for an
architecture with AVX2 available, the original code produces one 32-byte
load-store, vs two 16-byte load-stores for the updated code. Therefore,
there is potential for a regression here for any cases where we may be load
or store bounded.
