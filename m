Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EAA606A69A
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SJ1TDuSC
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 21B1040245;
	Wed, 16 Dec 2026 21:09:20 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mails.dpdk.org (Postfix) with ESMTPS id B47D240240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 21:09:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797451758; x=1828987758;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=JjxCY6K8/vasmsOfPHvnv6JpIouqTTk8iwlp3cZpt/o=;
 b=SJ1TDuSC/RPpB9PeCOmF5dvXr1/0vXGXHuPn8c4xpaA1l3nHWz5Ydoz6
 NmiXysnxGtHEp0xmG+jov5n3+YEDMb/niGReFYcY/gx7jsGgMXDazrUSv
 v7aQc9aZwZJU9aGNYqKddXwbiyWKh1+8CvhiWitMvMq/5sW1+Kq2nbj2h
 AEOQwyGc2by7c7QB/YUvux2xtLzdR6nvKAGYgC+/xuNJKXocZb19i7GaF
 pGpNbYkeuMrppjZ9JvErPXBluvbmOXE+gsGaFw9kNMhoQTPTyd2dcJH4X
 FxoRSDUgLirAusqdT+L/XJncEM/gGGquAKW+F5aetZydXt1AQJBxEIUih A==;
X-CSE-ConnectionGUID: EpZsvkVnToKs+HuZ8nzGAQ==
X-CSE-MsgGUID: 8H2w7rvSRoiB8k8Vlv2RKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="157911"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="157911"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 12:09:15 -0800
X-CSE-ConnectionGUID: Hap8RP6ySwS2URZ6ZupXTg==
X-CSE-MsgGUID: fHA1ucWcSHKiHVGawK3bqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17531209"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 12:09:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 12:09:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 12:09:14 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.65) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 12:09:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EcnxNk3YrM/JjjQBfUGimMOzNyOtACcHsPUahiHnmUWDhCHJxbm2jp4kyPIQYYdWOBn6YtjSLqOOU5hacz2QR2J4dCUc/yqeB0S31wrlAgTwqy4v3mX4YRz7D3LriS3Z0V0oaGE3mAnFwMFt/qh2f1isqAaaOW6izKSdT/Rqc2ziScVpVYBP943WuhXcjW4BavdWz3mAp9VkcqfW8pylL1agUlBXh7+XwHc130aoeBh3XpxuclrDqeaxUxBTpzJswEKRCCGTVw+2LY8XmlUiOH0JebCg85WJjsiDd/OA2NU6rewrl2zfodUdI9M8FWkeJc8TbD23yn60XJcxD0G9nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=erEQlr3f0uLLxr7o1OR29vVfkrOXk2bsPLDMb0CI0Ec=;
 b=ffHvVfswNw5J/uWpDxFIuivxyloWViDPmXJGqIoMRl/fXYBTLFkl1pzbtzU3UkB7A46qNAVEgO8PuowYVV8BWPEuGE6zRqm9FTtN5NlW29EZ1KvlqRKR6tOAacuS9WO6XwZdJFqybUa9dHv7TRwtbgp21SGK/pIdgoSC5P6TWeHDRtC9PlFXq3+3/gzAh3uS5iGYAtGxrXa9jeEFwoMIDtCoUmcOjTiLXp2Kob6wRhnH8XUUR3d0kEJ1guOxsAfU7nCAkiRU8vguR3O/95td5N+R5PRL2OR42ApXGT1jiJ4mIkIeLfGFfrGmVm//rCeccrPQZux4Nuc9Bfc8JDQZvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH8PR11MB6928.namprd11.prod.outlook.com (2603:10b6:510:224::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 20:09:07 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 20:09:07 +0000
Date: Wed, 16 Dec 2026 20:09:01 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Kumar Sanghvi <divinekumar@gmail.com>
CC: Thomas Monjalon <thomas@monjalon.net>, <dev@dpdk.org>,
 <ksanghvi@zscaler.com>
Subject: Re: [PATCH] kernel/freebsd: add NUMA domain selection for contigmem
Message-ID: <ayLv3bByaGAbEcYp@bricha3-mobl1.ger.corp.intel.com>
References: <20261024174117.804304-1-divinekumar@gmail.com>
 <ayJynG76BVe3e27M@bricha3-mobl1.ger.corp.intel.com>
 <ayLSEw+xXLQWu27W@matrix>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLSEw+xXLQWu27W@matrix>
X-ClientProxiedBy: DU7P195CA0014.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:54d::25) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH8PR11MB6928:EE_
X-MS-Office365-Filtering-Correlation-Id: bb64db44-7930-4960-fed3-08df5bb0704b
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|56012099006|11063799006|3023799007|22082099003|18002099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261102130727099003|261102123227099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: nkjbQ3n8JkIVYtVfg1A5KgtG7six+NUXDfEBwyfTrxIy9leC69fCZOBPRYtBSSlz1p1MJ7HOoP0jUavCPJq+v2BtGpzCQbP16b0fYRQ8FVfEgT5dCz9gxOfRecEI8ir/hcSIuYBxAv2OXagd3nJ/xXMHJ8KNMACfjgtdbh5ZtgkazA3G5rKD+1nNhs06MORDlhJhxah2Ry9WTGqqPaNIQF0ACNi4G50k5vNGbO+HDRuUt0CbULHBaD9zLhgyYhTUy6AwQTJiwxe4yCkwNPh6zGxv2pGcYCwo6UD8sAOxPql1+IUOIZ2i6I8XGgjzkYC8X+TUa6Wwdti7m70Nais2W+hx4TUr1bleHWTrqSX4hNflZi18XrK9Kz1O4IFupHlbTLBm0qzCHrPEhWIiHPpJNE6sA5ul8JaLqhXnPfGlokC8Qu6jeZuGCrFPawVQ9egC6yFzdOpm07QkIpoVm1yoc14/Sh7duLwJ1cmd67c/2k5Yi7KZ3NOiP/TrokAHr3o3QEwn6vRJbxTf6sipb1hnpU42nCy0LJncGqc8PurZUPOS3D+Kq9dImoJytwI3leVXAMu/oIjvOLUPzou1shp62IrLXxrOooRX6br2zjhat/ret/iB7mIvkTbZTtfDMu2U3SWsiep/rOY3nirQpTCE35wUc03SiK/fBaPK6D96P+w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(56012099006)(11063799006)(3023799007)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102130727099003)(261102123227099003)(10067099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?07BH21DmlXHLT91FMlIein0eF+7vJRx9tgtck2LhstN4UAKA7TkBbaZFEz//?=
 =?us-ascii?Q?aTwSQls0d9hX1VNSCBwqs0h0zNf+YX5zOIfbyEA9yxUajkjzsCbsObB9p5co?=
 =?us-ascii?Q?QtrRMELEwAkijndsHz45q6J0CCE1toSCvq4GcJ6E0UuWjZTQA+23IGWxd5oc?=
 =?us-ascii?Q?DkpEiQ2iFP0ypuq39ErhYmFeok40Vk+5VTABdwvySuvvgCzfesb38mP07BNi?=
 =?us-ascii?Q?SNupuCVT7friPkR+qdRUgnnyCXXstssXi1FF55LOy0qN12RaFNZ3zwwD0nYu?=
 =?us-ascii?Q?kF4rQ4sTMrciQc43RuTGMZvtcn61u0Kv6FgOfY4tsSazHKUmJohB3Q4Bv3Mq?=
 =?us-ascii?Q?Ck19hTkOv/8CVq+r9BQw54RzQafah6fXowQwGVMMI9LGIXCmCMGRage1N4gE?=
 =?us-ascii?Q?fYGhRcYxM6Qk6y/V5aCh8Uit2O8tUMv9bH4vitY8634ep+mtPQBtvmyeJvEX?=
 =?us-ascii?Q?FmdYjGsNa5uWZYNb/CWzalfhFP99lpwll77bZ26UTUFJwZgn3lPuhcRqX6V9?=
 =?us-ascii?Q?CcZAlO/UXQADadyjrtM70yvLIvZUhb1eqbGToRYw5kNNsX6sA9OAf2KroEhf?=
 =?us-ascii?Q?5x7tdDkDU0HFSBTWVa7XA34SEmM9xhhQHHDP/HnwWzQcmK7ADCYmGE33Fj8x?=
 =?us-ascii?Q?XyCt3umGItroG33NUlyA3Ih9C2nCUcdsa4e4HzxDRFH10TNNpp2Ngr3ZliZ8?=
 =?us-ascii?Q?idAAUFjmunJn04RtmnJiXhtCpJxnyUu7l7KTP85ogiiZOSjHncXQ4DwdN5E5?=
 =?us-ascii?Q?wOED5NKCZNJflBXPO+PB5hVDmCjpGYJ1PACJnt9hJCW0OEOLKpGlhJDqGAng?=
 =?us-ascii?Q?VpJYzyUSW6z0dZU+YYF2WGW8ihzmwAqwFnHTjypmpeHPUwfOzRlQEs0dQC2B?=
 =?us-ascii?Q?JwjrQ4JGZi1m/eplrkZDdQyAfpzZjm/uwxCiPbaDlk7V0zbhXeAAPobL6+b9?=
 =?us-ascii?Q?QeawFxzRsu+5QyCKpeijgOhTLeH21TRzVqm1kHb4bF+SxTCmpsqknorl5UTd?=
 =?us-ascii?Q?tMxvIIRgDqTSQbgaBi5Lc+t2buILTxGPhDh3mSLyHoi91b0JsIOYeT51ibxR?=
 =?us-ascii?Q?DiS1WoQFA99rwPJudfQHIcJorykz3LK+iAEUvhR9L54o9HX6Ma6Iufr3ljwu?=
 =?us-ascii?Q?uIJyo+0wGHF7EywY+0y47VRg/lwJidqU/QvMd182ovgZPtyzlCsAmr6QiQNk?=
 =?us-ascii?Q?7/eDrP3XL7Gq41rScE6Wvc6lxFb+2O3Or2PmwvgfwpPvE0eMPkm0CCid6rlh?=
 =?us-ascii?Q?iFUS7c9PUtPa7H6sEOcFSOV8cnYDk6FK/Lg0JpgmFZjrocA1wBGC1hcg3IUw?=
 =?us-ascii?Q?5+Lh9UBYwuF+hiTWIM3QzAgMBWrkPwS7et4ISeqM96RibC9EwZVy1lp2Ie9l?=
 =?us-ascii?Q?IrRMAnzu7KR+XoFeUNsA5kM2Bkyq9Tr4GpWJ2kihDjlVGviOOK2PXYiiZ4U/?=
 =?us-ascii?Q?eNV+lAAKI0aCo8cmZT16C2NuSqC/Ei/eyfJ3buxR30LO96v/gdqYlwC6bNGa?=
 =?us-ascii?Q?SnC4Qe/K+/lGwZMGbjBgUygJbYEDb1AjNqwKInSoZGmDJN69984DAuPekYeT?=
 =?us-ascii?Q?rmPx24OJIpk1aM1uaBYEV89Cwy9GENsONJF8FCaysg4QyxZjIOLJEXeTsheT?=
 =?us-ascii?Q?zrx/Mpj+r2kbdV0hP66enFVF9QGNOUmNEU5cvMNrRlnWFr+IYwhbXYE2MUUI?=
 =?us-ascii?Q?PZpEy/bc6Xw45MkQQJUGnzGqYezcw5TR7kBdPNUHZQLneLQNY0h2FmGSoZ3Y?=
 =?us-ascii?Q?jO9DPXMB/nw22umQATTFTo8D4KuGyUs=3D?=
X-Exchange-RoutingPolicyChecked: jgg+WqOmJTPlZv7l6zDLfIPhGjPtfZEqGshABBLORmbrml0lu3bJ4nrLBbZmJsgyrKoJ03CHpLaKEMHkW8fXyqib3HdkzFXtELpdEpqPRQewaBqR5XmAAMMIXLDwv3qNWy7uSAfw+Ad6d5q3OeNI5DZdMvsJ5x4BebhjFhyMtkhjIdPystes3j0RDuhv4HtcUMH0OTMFPZGPftT51+wouaGKjLstrQjo8rV1Ikn6bdhNKOjMniHnT4fZygJ6Lgf7hVIpPvl4t6V1urHsJ/e5s/+lBu0oHFLe7Kie/DG4ZBN9bHWoZi+axfNnjFrhVuajrs0+KA5JCSiq5li9FPQYBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: bb64db44-7930-4960-fed3-08df5bb0704b
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:09:06.8449 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ITussHwJBwx6XZRpO/MVrd2PUvq97Ffi2u2kTfKDcnNPdACrZSmsCJKJKBlFiSkZ4xAJy6pNrLmAAX//DrOqsoFfrLTUS8YGpMKSTF96TmA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6928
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:01:55AM -0800, Kumar Sanghvi wrote:
> On Wednesday, December 12/16/26, 2026 at 11:14:36 +0000, Bruce Richardson wrote:
> > Thanks for the patch, and agree that NUMA awareness in contigmem is
> > something that is needed. [Note that there was a previous suggested patch
> > to add this too [1], but it was never followed up sadly]
> 
> Thanks for the review, and for the pointer to Jake's patch.
> 
> > 
> > While that
> > makes sense right now in DPDK, I am currently working on a patchset for
> > FreeBSD to add in multi-instance support for DPDK. If we consider
> > multi-instance and NUMA together, we need a setup where we can allocate
> > memory for one process on one NUMA domain, and memory for other processes
> > on a different NUMA domain.
> 
> That makes sense, and I'm happy to rework this into a more complete
> solution rather than add a single-domain setting that would need to be
> replaced later.
> 
> Multi-instance with per-domain memory is also our use case, with
> several DPDK instances per host on dual-socket systems, and NUMA-aware
> multi-instance support in contigmem has been on our list for upstream
> work. So I'd be glad to help with your multi-instance patchset, whether
> by reviewing, testing on dual-socket hardware, or contributing patches
> for the contigmem side.
> 
> Which direction are you taking for multi-instance: buffer ranges on a
> single device, or one device per instance? If your patches are
> available somewhere, even as work in progress, I'd like to align the
> NUMA support with them.
> 

For the multi-instance support, the prototype I have working so far is
based around changing EAL and its locking rather than changing the
contigmem kernel driver. Basically, the idea is to allow use of -m (later
potentially --socket-mem) to limit the memory used by each individual
process, and to use per-buffer locking on contigmem itself. So, for
example, with a buffer size of 1G, passing -m 512, causes the DPDK instance
to use and put a lock on only the first buffer (actually first byte) of
/dev/contigmem. Any second process that starts up sees this lock and only
starts mapping buffers from the second buffer/page of /dev/contigmem.
Otherwise everything pretty much stays as before.

> 
> > I think rather than just one parameter giving the domain
> > for allocation, we need to add support for allocating a number of buffers
> > per domain. For example, as well as supporting "hw.contigmem.num_buffers",
> > we should also support setting "hw.contigmem.num_bufs_domX" per numa
> > domain.
> > 
> > That would likely in turn lead to more settings being reported out to DPDK,
> > such as the memory domain per buffer - or perhaps alternatively multiple
> > contigmem nodes, one per domain (backward compatibilty being a possible
> > concern here).
> > 
> > What do you think?
> 
> I see two possible directions:
> 
> - A single device with per-domain buffer counts (num_bufs_dom<N>, or a
>   socket-mem style string as you suggested on Jake's patch), plus a
>   read-only hw.contigmem.domain.<i> next to hw.contigmem.physaddr.<i>.
>   The existing sysctls and buffer numbering stay the same, so the
>   current EAL keeps working, and a follow-up EAL change would set the
>   memseg socket_id from it, together with real lcore socket IDs
>   (eal_cpu_socket_id() currently returns 0 on FreeBSD).
> 
> - Multiple contigmem devices, which may fit multi-instance more
>   naturally, since each process could own its device and buffers, at
>   the cost of a new naming scheme and EAL changes to select the device.
> 

For simplicity - as I took the simplest possible approach for
multi-instance above - I would tend towards keeping the single contigmem,
and making the following changes:
* for input settings add num_buffers_domX sysctl values to allow specifying
  per-domain counts rather than a global one.
* for output settings, have the kernel module export hw.contigmem.domain.X
  for each buffer (like hw.contigmem.physaddr.X which we have now)

That should keep the kmod changes to a minimum. Within EAL then, we just
need to read the new NUMA domain settings, and take that into account when
choosing the buffers, rather than just taking the next available ones from
/dev/contigmem (assuming a multi-instance scheme like I propose).

For my current prototypes, I hope to send out the patches for review after
the Christmas and New Year break, e.g. second week of Jan. However, I'm
open to having other designs proposed too - I only looked into
multi-instance as I needed it for some debugging one day.

The big question in all designs is how much we need to keep compatibility.
Are there any cases where we do need to have DPDK apps built against DPDK today
running alongside DPDK apps linked with a future DPDK which supports
multi-instance and NUMA? All thoughts on that point welcome!

/Bruce

PS: Overall the best longer term design for BSD memory management would be
to largely overhaul it to be much closer to Linux, such that we get memory
mapping on demand from the apps - i.e. no need for explicit limiting memory
via -m.  That's a bigger job, I expect, and one I haven't looked into (or
asked AI's to investigate yet). In an ideal world, other than different
device nodes for mapping, we should have commonality between linux and bsd.
