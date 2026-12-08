Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BC6606A32F
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nJJgGu14
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 78AF9402ED;
	Tue,  8 Dec 2026 17:00:23 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 9C16B4028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 17:00:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796745622; x=1828281622;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=gaRaXrldPmar1FrmxYeewk0X/LMnqs36dMKXmkwTpfk=;
 b=nJJgGu14I5YqEPmKbJLwaUrzPtm72BFYy2s0ECwxTBs6zosKVsh3Mwph
 8fDt88f0il29ROzam7YQrX5bH/qS5+TMyR2+X4RDrsLGmdMS5V2q2tlrp
 x4Ep/fxHLcaGJcyDhbdllof05mN2+fnFv98pPUHjDPaUEA81b+adNVEpc
 L7AIi5FRqJGZ82PG+McccneZmRT+um/PDNz6JX9rZYvrMxoPSvVw0XF/T
 LKtDOWgReDNkurMyxotlDHOVrJH1OCYZH4oa1+Db53sQCK7C+WPt8lLUk
 QhKk1D195e45bdGGMaRK6iehJbYisz1aUZa+nkRTmAssXBcJu63dyEBaU w==;
X-CSE-ConnectionGUID: 710KQ7esTEOgIQDZo1Zb+A==
X-CSE-MsgGUID: wupBHlrIS+KVEawn78ff9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="65896"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="65896"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:00:20 -0800
X-CSE-ConnectionGUID: eGISEjKzTbiyq3qimTXycQ==
X-CSE-MsgGUID: cpF+MHPnSYm8rvMcCnuEfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15021448"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:00:19 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:00:18 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:00:18 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.50)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:00:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FBNexrIdHlZqWF26xzSCcxSc8akrJAlrkpf7RMnznf33qOyPnAU5LOTDAAH5DhVWM/mYAdhK4V1SZsYtkk5CoKuFQMtugS0vZ73H5RG7Km9uPZQ8g2zpmttOvGxFoml2V8QVm39567ZNwVk5V1bvfG//Pd2bWMGEuWyrrx5Q4j9uzXB8gF0WSomZhMeWfQMMfPDfsdX8XUYBjcx3PU59+dSxAw0HmdIOw7Yn5MvBD79oepZjcX/XJKTdYmaNHLPKo3goBN0UDdNofgaqyIULgqXDT8yiPERrBTbaH6jFBO3jC7KEze5HrJv0KTA2w3ULxyv0DsARv4DaqwQRz5Uovw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eAx6FyQLk12bmT09wo1x4Wh2Ccr0wPv78rfI8xW0CGg=;
 b=f5W2GivzpaU32Pc5UGTqUoXKmFNn0E1krQgN7IdaBPlMCJhuNOi1KQzIvgZpzx9KuW/2sFHiFnaLLox3krIec6JbcFW0KGXySJE2PXu4cx48SX0m2V51GY8n7gdyYjm8SI8C/Vr5Yqii3G6aM3dI1v1JbJpiBZRqd7Q+z9rGgz3jqiGNiLeF4O1WFQKs8MiqqmYG33fJaChvbo/16MgcJKTAm+jDUOy/kuSeHXQ+c5jQl0Nk0ZEApO7Oy2JxZMm7mz0fkUPd9oMTOhVlTmA4kriRR8A0oOpMcc4xTqDCnpmT5Y9LH4IAd2NVTkWryJ2CGvm6lA5+lC0MGpOCh0tLLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DM4PR11MB6213.namprd11.prod.outlook.com (2603:10b6:8:ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:00:12 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:00:12 +0000
Date: Tue, 8 Dec 2026 16:00:06 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>, <anatoly.burakov@intel.com>
Subject: Re: [PATCH v2 0/9] net/ixgbe: fix memory and resource leaks
Message-ID: <axgphgY1WG--ez_E@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <cover.1796122038.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796122038.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU7P189CA0012.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::15) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DM4PR11MB6213:EE_
X-MS-Office365-Filtering-Correlation-Id: 814de5d1-05ef-4a5e-342f-08df55445742
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022113327099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261028144727099003|261102123227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 3JG9iFUaQX4JcblpSs9b9rbbI8DQmKidKuOo1Fiz+ZTL5d+b2zeTgT+Hc6ao9N4npeBPtIHax/BdBkDlfZFJci0D76HBceckFaYzPIlk47y3763Y7xIznu1uOl6hNwTizOso0tgqISGUZaUm2GE1fMBiELzNx5pfJhExO9TbhTsbhEfEOFk/GPZ1uPuROldCCxceDBG93G50u+/Swv0h+doQYeAk2uSLoseHflz/gtYu4/MCjXGMmMVbYOhxbBdi8SYGe/Z7hJWuq2SDavZKhCcbodkygx+76FZ5AsdDhf8rn6rq/BSb79kTLZSVvYlPnA5kBSlW0x1oYi6ckIUvzXCXfaeoib6qGr6ZJ4q4ZhmMkpLvfIxah3IV4jlR8OFUPTsjyWbI9nl0NxP8i7D0wF6dj/IykSmQsiJRDchKOXaCWo65v/KHsMLE5S/6kDBOffog/nwZSn90jJMc788W/eMQoOGKoRHS1N5dhtQC0yjL2fX4lnp8X5rD8oHIrs7KmqjYIfew9NVEuuLfyeEw7wzRpmHchm7jrmxA5T+t7forSXuC67c2gLGiQrPqGe41FdIv40IKjVMxG2W29xghr4qamEloWLU7j/joY+xOaeoxdhYXPqrpPSr4eSdqYQ1xTrdsyCQyQ6KBn7jSTLcQbgWq1OmI11B/jh6fizyRAk4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261028144727099003)(261102123227099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WQE9SEkhdP8LJggTnimJT1CB4z6b/tpAaZmiWwCerA9zpmJysGVG8QwlZzEh?=
 =?us-ascii?Q?ClKDrh7pDVQ+E8lwSVq1Qj1hyc1bHRTcTM3pqtg/ntMsiKZDuebgthfDimAT?=
 =?us-ascii?Q?pxWZyKwvwd9VYmcclrafpbctBBg5m2pZ9ycml9c11z9CY6yKueNQDcTAp9RL?=
 =?us-ascii?Q?6NjJ162yQ6MLwTzBWpHrvDZutqCNrzcd9CNAPK0JR1IYGVqU/82k40WhpGad?=
 =?us-ascii?Q?2zDlDt8WcQBx4fTX2Keh+ZJaagFQriQkRO9JoQl5AP4HyI3YPOl7SXUEQgDe?=
 =?us-ascii?Q?XXsiXv03ZH2DKyeIcWchah2GrD/MGqVTjhmwKiXQuRhUdoTWp3zN3Lj0X2Xo?=
 =?us-ascii?Q?dSNd+/OjhxHacbxMo/2LTGNJHMzn3NnC2/HNA2K6k6xNVQqIP/klqy2y3VGs?=
 =?us-ascii?Q?zUblblSb99pYOrY3BB22u1bLVXqOTt4+zx2+QtHjuxYjWsea/1KrPuIv00cE?=
 =?us-ascii?Q?w+r06+3bQuMVmAwiGtmnS/Fy6iNLQvSLumzc4l9WHuN0TEZWvo/12cjy54c1?=
 =?us-ascii?Q?09lK3a0StC9phVB+eTUZeLCQ5OziyOhAEzsr2//mPWAm+HJ0zz4QMNo/eBuV?=
 =?us-ascii?Q?XlrwKgIGrm5I+D6cBvF8HsUO2yri6McPW2ao0iD1DGJrk/bXvRmZRsvPgviG?=
 =?us-ascii?Q?rgUhucQpuJzEu6U1elNQRQn50C4/Lv/c2o2L3QLHDAZjVaYwW1uBXIzIojxf?=
 =?us-ascii?Q?33FLk9nAj/DgXlmDghKBN7Q2zTUZNpBQ1rWPB65/fwk1YVmCqN+h4l8gfKLw?=
 =?us-ascii?Q?vbvzK2NF0IT0rIgTx6jl91TN6MpSQsQp+/1Oj8XXQpTIGUgcU7NsluKoAs5m?=
 =?us-ascii?Q?fx0ziDWjqCikAGBwyxoRaD+ArvrhrCMM5uXoPJDz6mF9+QvUCHJ2s7mNm826?=
 =?us-ascii?Q?P5Kx4y09eLJOjLRQpsxjda4+Mop0BnjxbPdvPCnB01AyrYOKWRdbX3XcdXmK?=
 =?us-ascii?Q?NSdbHf4wGyyMCvPILUkkrKvmlycBIbY40qA5jmrFjJxgEwcqAsr7I9W41fEA?=
 =?us-ascii?Q?oH2g66m3h+Pkcn7mQ8uD/R/ju2QECND3sC0GN+IKrp02z6wR2rPo1kjJCb7b?=
 =?us-ascii?Q?xYCoU1VRyZpTLh8V4KXXT3FE+cju3x4j4bjomKqm3GEgR4tKs1LdgYYxYpDV?=
 =?us-ascii?Q?kGWwsOMAK2GIr+Bo/7bV2jMjYPWEKoQF4pSc7GrIA0lImIABH8CA5Hs8jmrx?=
 =?us-ascii?Q?l1mKP3iKgHnY1t9luDuGVzvtdBEzekMB1te0a8yS8BgI9YqE3vtdFVJOZi7Y?=
 =?us-ascii?Q?H8O+zs2HZKvyv7ZiEcsmioD3ClPKyx0TlVAiDgJRn8JCShAtel6vRQB+8ILP?=
 =?us-ascii?Q?+ytW5dRmj9Qb1k3DzOim1vj+aeJG5qSFtIP9gxLAf5xOjWV655RIfOP8mT/R?=
 =?us-ascii?Q?jbWJjkteEz3vL8HCOwscMHia7dYIi4BSctyNUDti6cWlYKNTf1p5rWHXtcTp?=
 =?us-ascii?Q?nBJJEfSIPw0OtKhGSDtz8lxx6tCTgmvEMRFExtsOO19GW+Dgm+UTARHVyPod?=
 =?us-ascii?Q?3yVWhaeJhk7nn2MxeSZJcuk2OYFPJ+Se8uYMzZ5WHDhCtG8E1znBea83PMzU?=
 =?us-ascii?Q?/eB8p7ZgznPHV1Qesx2sNpb7EnHrEXruL9VTVEbai5OBb5HI5K7xKpqGgEHG?=
 =?us-ascii?Q?BzHyM15wnG95S3LV1qEggh0dnLx8ta71VAkQmPmt9lKgR4/zb5wa7BmHqnBk?=
 =?us-ascii?Q?avP90KmK//T9tWoFszNZCntVo8m+JvjSegrB8cM4E2iFiM9SeeWMBizgm32b?=
 =?us-ascii?Q?U5HzcPsM6DRc5/8RhcEC4fA3mkr9zgY=3D?=
X-Exchange-RoutingPolicyChecked: Ij9Flp7KswiQU47gs45CMiDT+4l+5qRlCKoVaYCp6/dAeLJIYNiMrP89e+GALMyBoM1dviwIsOMJSWpU72eT8VEcEFNiihDpGcd8nC408zDKQ71WuiOGfXbSef28R9RvEsJxErLSJ/MDUq4D63nNHirabD/UT8CBm3U2eYoJBNcEUTiIscKDA9diiYXtTaOVXxtNJFAqWD9XoLVH7hStT9L56g+FuOMAGwdINXRlWA/1zRVk+JpLq30QtG33zu+ZzYK7Cj8RydYziLUaY54fCdVdDDMqMUOvrsc0qw/Y9MqpsXNDgggrxE1nAeANuXnklh3TGttFUJ3m7fDfeFWEbQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 814de5d1-05ef-4a5e-342f-08df55445742
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:00:12.3886 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JDkuxBAjJ2/jxdkCu4DCA5NFpMLEpngVmxFAX4MBknif78PDDWao6rhjK82MyudfXbbm+IJGOb5eO1Bdo4Ec/JS7ytszRG1u/AoDNRB9Ysw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6213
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:55:11AM +0000, Anurag Mandal wrote:
> V2-changes:
>  - patch 5: fail PCI removal if a representor cannot be released
>  - patch 8: new, report the VF reset event only once the interrupt
>    handler is done with the device
>  - patch 9 (patch 8 in v1): mention closing the port from the reset
>    callback in the commit message
> 
> This patch series fixes memory and resource leaks in the ixgbe PMD.
> 
> 1. The first patch fixes a regression from 26.07: since the common Tx path
> frees mbufs during descriptor cleanup, stopping an ixgbe Tx queue that
> uses a scalar path (full-featured or simple) drops mbufs without
> freeing them. Repeated port stop/start cycles exhaust the mempool.
> 
> 2. The other patches fix leaks on error paths and in device lifecycle
> operations:
> a. Tx queue structure when the descriptor ring cannot be reserved
> b. Rx mbufs when a failed runtime queue start is retried
> c. MAC address arrays on every PF and VF device reset
> d. VF representor ports, which are never released
> e. security context when the dynamic mbuf field registration fails
> f. Rx interrupt eventfds when device start fails
> g. Not a leak fix but it makes the VF interrupt handler stop using
> the device once it has reported a PF reset, so that the port can be
> closed from the event callback.
> h. VF interrupt callback when it is running during close
> 
> Anurag Mandal (9):
>   net/ixgbe: fix Tx mbuf leak on queue stop
>   net/ixgbe: fix Tx queue leak on ring allocation failure
>   net/ixgbe: fix Rx mbuf leak on queue start failure
>   net/ixgbe: fix MAC address leak on device reset
>   net/ixgbe: fix VF representor port leak
>   net/ixgbe: fix security context leak on init failure
>   net/ixgbe: fix eventfd leak on start failure
>   net/ixgbe: fix VF use after free in interrupt handler
>   net/ixgbe: fix VF interrupt callback leak on close
> 

Patches 1-7 applied to next-net-intel.
Patches 8-9 still have some issues flagged by AI review. Please review that
feedback and resubmit just those two patches as a new patchset.

Thanks,
/Bruce
