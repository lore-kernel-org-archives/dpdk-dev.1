Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7270B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K2xvKfMv
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1AD1540190;
	Tue, 15 Dec 2026 15:45:04 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id 3507B40169;
 Tue, 15 Dec 2026 15:45:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797345902; x=1828881902;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=XtV74bNWLtv4SK/O6oDhLLHS4zH6C3E4bBywGhBKOf4=;
 b=K2xvKfMvAbgwDL4L+VHKHbc8QZFb/pSidv+Z8e3QP8irRqgW+YQrF0sr
 lheJtv7gLkqN65UZjrJE/yM7zs/3U1xlBzw7nGMtE6RE8wQzbfWbAykjm
 C8EYfhkBhzGMQbomnaCml9sNhlsyaXjdhytkBfzU+lumDKE1wL6Sms1vP
 I+Os4GcNpwWAJx9cAHrbL8SdGMzwspcRQ01ZrjiRGuSESobWr/4rFRu9P
 mfnsOtmGocgzd7zxQJQzpzK6xnIeqDrfy0mRmgQ+HgvkDfqW+igIyi+nu
 Jy7Gnx8QKxG/dSXi/lcJcwsedgulAWOkREK0AXrCc7xwe1GaXXzTxIq7f Q==;
X-CSE-ConnectionGUID: 1DRf/KFET2SDuzGpg5Ypaw==
X-CSE-MsgGUID: g+H+yIUzQTSb1iT4WSKzqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="659424"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="659424"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:45:00 -0800
X-CSE-ConnectionGUID: X7JBONq8RcCVrn6azq4qIA==
X-CSE-MsgGUID: 7lK8hxqDTqeiHlHkvlq8BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16818228"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:45:01 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:44:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 06:44:59 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.31) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:44:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AnEo1wEfTTaeJnGydTv8RAoptgqXUyzP24N/kmU227XeMtfeC8sxjL+nFjQXa+XN8N1xMQ90W7CnbajXApIlTYHdnNOpuAMdgWs30RcSDtR11r4onTj6++ZyEjvSse3Wrht2hpZbaajojDr28zgxNrNs4rHW1hkfMmfq6pSKF1pJcMsC7qVmXeuNuwmvSMO5s8nXwucyoC3qcGmaOHjcM5++Inq489vwWzMppXtLLwD+O4QNU5t+7JBmCmCj3kLdtFLZ9zj/fm1ibrziHSbgl6d+PmFxm6bESpFKYdD6L8+ICS4H+rW4O8cytnItfDs5Rzw/L+gdWw1j48qHrhw8ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fd5g/ClQ4g8oXwGBUpUH00guYtCmfnwGhuluuEidN4s=;
 b=irBWHlTktLGsten6wN3k1Zc3JjcQosE0+DbUTKBYIXbmxy7NXRNQibNYiDGe8rt2j+3ki5EATJziLGghJPtqnoR1gJ1qIxXUzZXYBsYPJ+V9met69A4qVVdCDYGVOxtFTIbt4Z4EYEJasDyUDizwtC9ppGz8AOAODVQ0fZKnx0gg7+hEpfUrnXfDGqumjReXNEekp48tylAa1/Jwr4j3oDi27yP6YyZ9zwQtbAym0XGWGaYwPmW1iIa6n0OFiN90Q8NLkm8Sq5KB0J7oViEL6AL/Z4WwKC16DOyLtm2fW5PJxAcWGSIH4XOPPtwNV8gmNAtBH69O/D4zPYkYFlWhEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by BYAPR11MB251167.namprd11.prod.outlook.com (2603:10b6:a02:85::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:44:56 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 14:44:56 +0000
Date: Tue, 15 Dec 2026 14:44:50 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: Morten =?iso-8859-1?Q?Br=F8rup?= <mb@smartsharesystems.com>, Robin Jarry
 <rjarry@redhat.com>, <dev@dpdk.org>, Konstantin Ananyev
 <konstantin.ananyev@huawei.com>, Jerin Jacob <jerinj@marvell.com>, "David
 Marchand" <david.marchand@redhat.com>, <stable@dpdk.org>
Subject: Re: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
Message-ID: <ayFSYqb21-iywv0v@bricha3-mobl1.ger.corp.intel.com>
References: <20261215131720.1103026-1-rjarry@redhat.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65BA4@smartserver.smartshare.dk>
 <20261215062313.5934a525@phoenix.local>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215062313.5934a525@phoenix.local>
X-ClientProxiedBy: DUZP191CA0050.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::23) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|BYAPR11MB251167:EE_
X-MS-Office365-Filtering-Correlation-Id: a04095e8-8cc0-42ff-5a56-08df5ab9fc80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|6133799003|11146099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: YeA+5+25vCFnXkUJZneIFzEzwngGEB0PsoCZ+NTlyJyqEU/LijmaNZGwHhiayGBcIxgAEdbQm46P9JWGVIncNINHSiEAMWGXw7zByq+jFzx5sxABxhxN7HJZCA41gtlobSrSP+Bcy876YeDq733nwJOymZ3mqnGPxbeCH9uV7/KNcpr2EcYIzKC3v0XksoLuQA787zxN1xvv1QoL70N3bcvhkUZOwjga+BysZLZbhomiVnMzgBGizm6yQZHzzyRACmuMQoRpdyMT6A8/GpoAEiIMIJdWQUzEyBVBvThgKj9tvdDeT1ShSQaoVenOAcgJ5H7Z98VQ8bOYRZwvKtlj4kmBUwcs/rhPqy9lf7mx8Gs5LzBUsAS0GggseWiks8lKaBRlMS8rc8wMgUZlJ3DpsL3UAATNV/XZbUqG4Df6x/fKcf/kbtHQdPesgI1ouMliaqPPtXaD5r2qmUxthOZmS30Nok4neM0PEyn597ccTs7e/zZin4JOgvxe4FQ6nNB5jyrH37kywOhZfLJRuvkfOFguKdKGs9TsFxhOVqI9VaYO+bXeFjJDVdqw/R+gpHRWu1twPvsA4h8yGmIKc4YgW3rAa9TSw+2ZcSIjv0dOwyLvWtTglxDgT2aIyE1K1WzQm+9vSJ9RjfHqlL3Og4M1OHO/Y0rNV7uaDIpXLif0FfE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(11146099003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?aJumbx+Yn/cKdcJJ5sMv3cyut1SJz5ADkqOkq5LzagWqtpW91lXBcoMAMM?=
 =?iso-8859-1?Q?QofUy29HaNitYelTkWszv+pWL7IF5sLGeDnj7aUACRN/NKmufWFoop467Z?=
 =?iso-8859-1?Q?TrvXT7lJ/hpI3oe6L7XKh63XdO6kVugL5u2RRbnsxT7rcZn9RnNT92cEZa?=
 =?iso-8859-1?Q?HRuBKClLSQq4HUou3JQE+Efe6oyeStKbTbRiXAMFw/MhsRJreKoXcv+QGq?=
 =?iso-8859-1?Q?p+S00EzmE2z4nEV82cy/m/vSg6Ay6CI6zSb0OfFFz3XmyNRHD8ztQCc5+o?=
 =?iso-8859-1?Q?OeuUiqhXlMknzZVyfkkEZPtPikhVpNqO3TjlP63LOAn2Yxj+rpuZbulget?=
 =?iso-8859-1?Q?p7tHzayqa4vLrztoXNhTrpjuLvRVZb0Nw+pwirk4bmoeb9OUPswS/nitBb?=
 =?iso-8859-1?Q?/SSdmnN6Rgeq7M4mrl3it2zMb8PWYc+rxGFtb7YgwK7gnBAzU6bEiitTgu?=
 =?iso-8859-1?Q?XG/HMFbxEXccWLRGvuBWhIfbgm7VQMyR4zQWyGrQ4F8GQiqkS96rXGA5EK?=
 =?iso-8859-1?Q?S2zoMZCvmqPAd0IraJQC9aBllIZ3nWnkDJTz87ndEsevnmwYDiuAAamuab?=
 =?iso-8859-1?Q?aiJUkSTjgFTq0NGlBGJEg48aZbVM81ufjL8FmrMPhylUo2ZZnsXJb0yafc?=
 =?iso-8859-1?Q?bTOW70h14mvjfpNuu21d0hC93lxFb/wm3tANEr1du9ZlvT+zWVWu6Bb1jb?=
 =?iso-8859-1?Q?+HaqoqdqNrdN7LVDOsBKX+AO0P+//W8uAtlzCZpXQWwiR2AR6NxF5hi6RC?=
 =?iso-8859-1?Q?bTheFgxbu5Plv1GbK7Q2wrY9zFK0rdK7okPmvGXyknd2uNA+9FCGUuG6E7?=
 =?iso-8859-1?Q?X9NuDxXMnGRsI9WPAwsIF0IAbFHwM9f0c7O7tsuYEtwm+qUJSZ2oQGHFNH?=
 =?iso-8859-1?Q?uW7E8w2auosntnMbWCoYWGMmhzYV01d0qWcZZiAzyRCh6NwvAlUPnOHYzZ?=
 =?iso-8859-1?Q?p1BTP2AXxm5NLqT7vaQqahaZEaAlWB166pFYAQLLoQNublbnlWe8PqE0lp?=
 =?iso-8859-1?Q?TplxuqxpbIONs1LgXfgshgVVwr2TKFNrCVexPHy/nYnx8DpJbIbDpYKzJD?=
 =?iso-8859-1?Q?oXjxV7dEuqClxQkXA8LsjZ1NGgbvPWZDV4BzuVx85kUWrD9aDCZ+Rjfzgm?=
 =?iso-8859-1?Q?Sn2sYCgJ/txLMjSmcgwD+7urLPQ0uLQZgxKtCZxN9cLHeF1urzjPOaaedB?=
 =?iso-8859-1?Q?LYbVXQXMsDiL5TxM37o+W6qsNxF5ejjogZWHh8l3GZn+TOf5ed7kMLOj31?=
 =?iso-8859-1?Q?wMDqlKYPtfxe8ZbbThChaNVbXd0bVmkqrGgHeKzHUcHcwa8cddSlKcj5v6?=
 =?iso-8859-1?Q?2JX1OMuqnMmmGln0NStv1fIc5xK8Q4EeocqIeqY7M2pidgOpTKk6/F9bPB?=
 =?iso-8859-1?Q?T13mU6qvNHSFFweVn+Mb4IpW15BHB6k8zxfq/4R/NrcVTmyyovF+sHRztJ?=
 =?iso-8859-1?Q?ICnqs6GqkEe3BZ6NM1VXuOWsQdYow6XGppskilx+/9ubXbgCeMt2ped+8a?=
 =?iso-8859-1?Q?TW4nrUGu1ZANPsUqzfek2YUCvTuUQcH5LUQgpWrpybhxIUbOvjv9eYGE/b?=
 =?iso-8859-1?Q?bGGKBXrA10gU5bsCRJeFlQchQWwwBswDPtGmwhKISi2cePc4jzQizUEeYm?=
 =?iso-8859-1?Q?BpbIDWcpHHK0C3TukVLowu0dqiG0mD94oWPXvr72BrOp5faYN9tOJCmB+A?=
 =?iso-8859-1?Q?9am8k00/whIZDiL0PjyRCM+rUEIVVOPdLuZVL7kqDUxzTn+zA9eBU+kRVu?=
 =?iso-8859-1?Q?mOzd9B32b6O/a+1g7Km9cfLh9snVuQoyevezdjCUbWbDYIG+Nwnw3AIIAY?=
 =?iso-8859-1?Q?uJTdmAUwAA=3D=3D?=
X-Exchange-RoutingPolicyChecked: BU3NBDy1N6OAZVXFSlUd+ovMrJ5cF80WbGLCBwxMfwH9liGt3yzaJcBxJn4kSsxqCpYHssF6u0qV0QBC2xRhZGm/k1wrl/krGAjl19w9KK3wp0yPGoNW0DIj2YXHgfuvnaL6Pxqq/cAaumg8emv3kIrj9Ti2h/RmgRjrAv2QUClcFHv1L+sFJ9W7ZVms86uC4y8BECqKtbieXorCXz6e90sGEcxmHdrD+/54II68z5F2cDyDBibst36VfAp6HaNsdd4QMq7GIl+5V9dyCg3BBvQ9HpQbay1baTQ7Ki8yx2+D4TxFHPRHoAdle0lRpkeeTBrTO5Y02DJyffYCtPID7Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: a04095e8-8cc0-42ff-5a56-08df5ab9fc80
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:44:56.5776 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H5casG1tRQGrNOnVcEdfvN32KrCAjVdUccRMIwHCEgExlIln8ASzV46NiIAjqB6VmGDNBy9DdKuf6v47l4leXG/ahphv0X2KEpbOfzfq0sM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB251167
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:23:13AM -0800, Stephen Hemminger wrote:
> On Tue, 15 Dec 2026 15:01:35 +0100
> Morten Brørup <mb@smartsharesystems.com> wrote:
> 
> > So, the application/library is compiled to use some advanced CPU instructions (-march=x86-64-v3), but some of those instructions are not fully supported by the execution environment running the application, which then fails with SIGILL.
> > 
> > Doesn't this patch only partially solve the problem?
> > I mean:
> > 1. How can we be sure that the compiler doesn't emit unsupported CPU instructions elsewhere than in the rte_io functions?
> > 2a. How can we be sure that the developer only uses the rte_io functions for I/O memory access?
> > 2b. And that the compiler doesn't somehow optimize the rte_io function call away, and emits an unsupported instruction instead?
> > 
> > PS: Agree that fixing KVM doesn't solve the problem. I have seen servers deployed at sea running ancient hypervisors, because upgrading the hypervisor software was practically too expensive and/or risky.
> > 
> > -Morten
> > 
> 
> Sounds to me that you need to downgrade build to a more generic cpu. If emulator can't handle
> what real cpu does, fixing the code is not the answer.

I'm not sure even that would fix the problem, because we have generic
builds include optimized code for more advanced instruction sets too, to be
selected at runtime. Even with a base optimized build, if KVM advertises
that it supports AVX-512, then AVX-512 paths will be selected at runtime,
potentially hitting the problem anyway. :-(
So long as KVM advertises support for a given instruction set, DPDK is
within its rights to try and use those instructions. However, given that
fixing this in KVM is infeasible any time soon, I think working around it
in DPDK is probably ok.

/Bruce
