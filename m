Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BE8606A33D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ATe9LwLA
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F3EC6401E5;
	Tue, 15 Dec 2026 15:37:13 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by mails.dpdk.org (Postfix) with ESMTPS id C7DF840169;
 Tue, 15 Dec 2026 15:37:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797345433; x=1828881433;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=gUoGuv+AxUDqNwE8VgMlLoB1ruCNrae14CkvXaLnmiw=;
 b=ATe9LwLAM6m4J06PwC9pegYs7H1kb4iH/FbzK4Y3Pefax06EOEYmQsUA
 pZJoocmrzzTUsAJdpKAA0mJQpaPnrJO9CHO+9zE713081aKnHRm5ISNOZ
 izMLTM7Ssu2PHgBQrY8PSdYgvGBP302kXsjw4WH6Z0Td7kZMhpS/tDCW/
 zki2QzuZza6Y2ezlmLXz5/SAtYiPgLspizrO1SB6hMtR4BmnRi1+AD1jC
 1KZFn8XtuvlHzdd7LEeIeFHePJ/ohz8d3AZLOH1Kzn/Y3KW8omlRHwH9B
 +pfkAOrtOacglPTjhfAXNl3LgP6dC0vlgcyqzBWHtsfMA5tzLetzuPkHu g==;
X-CSE-ConnectionGUID: xkExfqdmT3OLyyza86M2IA==
X-CSE-MsgGUID: 3/Il/oCmQDOtx/v6lN0n8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6400583"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6400583"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:37:03 -0800
X-CSE-ConnectionGUID: xAKtt2S5RquuelzuWgJmOA==
X-CSE-MsgGUID: EjZ9SCtRQqqGRMJnLo6fQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17205387"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:37:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:37:02 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 06:37:02 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.38) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:37:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pdshCR7Z9iUOhoMCh7Frffw6MwExx9MmLTZST+dydKKZ7jKSDpCyN0kqAOYt+V7cMFshlL78AzuPxLCj2MJfW9t6oaI3f+Cj9IHV2+KvBJqp5aFNYwgyX2p9U4s+Ttl6T8ftMx6h4hy3vCbkDJNP2clTarY0guSqUQ8ScgRnA3HgK3bgv40RBBbtNGqLW4V+FGrGfHt6F2oqL297aRKcqef6eEJXOXZlC5GQMXZtwh5WnJZ0ey6y8EIMyjQuBUbC0tCXtS+gCGl06VAB+kurjn1SwEMNW8h0L4tx3z98tiUO/p/NYR/2vQ2IzZsiGIWnCRX8Ib373idAULjxW7MIqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XUvzJHzSBR6vjzSwM0M5vYt5xrcc+ORptcGh6vcEXcQ=;
 b=M/OdHZBmYSytUg6KhqTOFVxJB/Y9wJG24kZ4rNQ3QTAHuEWF0knZLR9htz9FvETOxUEb8+xzomS1mjWEvbhxd0s5jijaTGJ11uGJ317noW2OBkDBgdlOjUWxnDFxKL4OP0sIEqDBxcnVUo/boowcylLttqBLMajBrpiMRVCk9W9/rdvH8tqEvlWMgGDJEEuN92EpbWs1swdQqL/jz3u4FZiL//K774wWIyWSvDYrl1AUvMNxWGzpwUzJMSrhvsRmKsZ8h+Whx0D9vodvkY8ITdQtqnaQrh3ZXIiVL5unvjXV9T8D7ienEwyHXiYkl6lkr+EnVTC0OjJU9C3pJdhxpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS0PR11MB6470.namprd11.prod.outlook.com (2603:10b6:8:c2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.17; Tue, 15 Dec 2026 14:36:57 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 14:36:56 +0000
Date: Tue, 15 Dec 2026 14:36:50 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: Morten =?iso-8859-1?Q?Br=F8rup?= <mb@smartsharesystems.com>, Robin Jarry
 <rjarry@redhat.com>, <dev@dpdk.org>, Konstantin Ananyev
 <konstantin.ananyev@huawei.com>, Jerin Jacob <jerinj@marvell.com>, "David
 Marchand" <david.marchand@redhat.com>, <stable@dpdk.org>
Subject: Re: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
Message-ID: <ayFQgg5cL3YFCHm1@bricha3-mobl1.ger.corp.intel.com>
References: <20261215131720.1103026-1-rjarry@redhat.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65BA4@smartserver.smartshare.dk>
 <20261215062313.5934a525@phoenix.local>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215062313.5934a525@phoenix.local>
X-ClientProxiedBy: DU2PR04CA0089.eurprd04.prod.outlook.com
 (2603:10a6:10:232::34) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS0PR11MB6470:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de4b2e3-7acc-4521-0483-08df5ab8de5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|56012099006|261028144727099003|261102123227099003|11063799006|4143699003|10067099003|11146099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 6+ORz/Aije41tun2hepi+CSYpkgGIPhrw1fEoF5rcyx8B71XfISInc1e76sLslJJZljokSNbbv5bqdqtifShEE54guxnyKspHvQlsSdK9VqWQ0T+EZAUPNKOVgTqmLREn91fpUz4H5a+GstmDQT+OmIi9IDOG7yiTjx0Iieg/jq8mYiY35cIm1uwWzmtfwcBQpMsx3vD5lAGM2bBs10twnfIdUdYCnA567X7Mf3XTi41K8i6hsR2CMkuy6aCgaBwMacKbiR8yN3z6fdhaUPPj9LtKcmN5T9zQcDYQ9IdJ0PdpR+lRs31riooT7KqylkpuCMz6BgFLlkRB1i7oZB3MpCQWu1cTaPAekLgfWd/GPld47AtwWilF0ZwaG86jaIiKi5OIv+rZSkni3nshZ2zuNi5FMAeJQboSB6D/hmhzLp1p/rTz9dvY8u8C4OTJ67dtsudN1h2LYjlaJVJ2+heQd02UhfqVHACjkgqVS0VghGpBsEmIoqDVcwPNcdlMK3EqbA7LuYeMAbB4ptnTvE9zmFTsrZWFeIUJse/Wo/PHNle5imcGLgoKqA8o6wFcWkdfilQpZBURwCE88RdINQoj025sg9jNQruq8TualGm6Yhz7rZi1I9My/Rk2eR0zeSxWkFP3Zi5Uj8ilKQplxNcz2AfxQJmf3CtyalycCDueCI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(4143699003)(10067099003)(11146099003)(22082099003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?+x0Y0baddrHWlkwVXwPNR4dJx1hzJZwKYLC0a9gWFbQKiWCP9xDwJkgtWw?=
 =?iso-8859-1?Q?Vs5jVcGDWO1X/IUu4/i47ousPc0KPQ77cyPnhkWvclCyzMIoOcGREDZFoS?=
 =?iso-8859-1?Q?RpAuGvlRmsicU8qYTHriz0ozC0Lr02HQ9tUhD17weQbiDJuQbldExhwXze?=
 =?iso-8859-1?Q?4eChL1DSeRBtqafNOg4FTIhDurqdXMftPv2oa8HUwrpiE258o9h1Cs6E8f?=
 =?iso-8859-1?Q?dxiMkRqI5tqCKI1jwdw47cdZxjYkvJONpOFRS2ZOmYFcEmuqeAmqsk0F3x?=
 =?iso-8859-1?Q?HJKgS7gi2PFOHP21hQJBJvsJSJLCUwX2TQJflXSUd2QFF6EowWsordkF8T?=
 =?iso-8859-1?Q?FVGvMrGXXZXCrz0rNFdQv1LpzXdrFfIftRrf8sg/CZOyj0Gfg0kJwjPg9o?=
 =?iso-8859-1?Q?KwKjr7E1cvTDYgNAHDoy39CpZw9PxWVYvgh/GpZ1WeVVotYIqMYGAA0kss?=
 =?iso-8859-1?Q?lGsj8c7CgOXvy5lnoOztiB/OseisLQJ6P8w/nQagMkylKudCk816LkiW0l?=
 =?iso-8859-1?Q?wW+tzGGDM6lurhVXtQK84wEcD/jd4MNDmj8vLakJifjfSy2AbceTqcg/ly?=
 =?iso-8859-1?Q?XxMDBr5u16lBPt+4AUJkLYqzQlouOpadyTBhSgGYUztm2KXIOkmDkTDiZ0?=
 =?iso-8859-1?Q?onVAMy9+5P2pHCmh2gKsKek0Qm7k26iQuJ3W1moTcFwNQjmk0v0y/kk9W9?=
 =?iso-8859-1?Q?g4j/J5UJdc0veVYBdYcsRD6CQvOVCQc4JIjeuhqSHKMV/uevRQxHIKtF8c?=
 =?iso-8859-1?Q?yKHELYs+TbyqiB5PptjJ3c+ZhLH8+GHLRhZhxWd1iJRX742OtbzMrS+fK1?=
 =?iso-8859-1?Q?x+9H5sUfChUQY91DdEQm4YsY5X/TbvWhWUstsh4UzBP1DIRRG7SoI3Qmx3?=
 =?iso-8859-1?Q?dyv9jdHSX5QJlEJ24dVhCEF9dVSgYd9bAy7dazLxSQ8W5RH0/sBPjP9wlu?=
 =?iso-8859-1?Q?S8A830uNitS8TUQiHdAkQoajkriJiYIoic3XaevfRPuhsi/An3iWf+XFb9?=
 =?iso-8859-1?Q?j6BbUp7ZiWXoRpNM4mzD+hppHuH/yfpswhilZkWoehDOfVel5BZnpjHuc0?=
 =?iso-8859-1?Q?h1WdcFvahkr3mR/wvsVrTQA1994qlJoIqJKJ/36g6et3gxbQg/md5WM+X/?=
 =?iso-8859-1?Q?oTvoLfdLGZf0A1MqSs6lhJP7r58kchFryQiSkP0s+0MadBODDDeLJ1R7dh?=
 =?iso-8859-1?Q?ue17OOoz7ho0r6hEpp1JvXASeCCyfhWVV4nApCL9A1r8A/CemueZZCt/oK?=
 =?iso-8859-1?Q?4MqpfVilxYFniVXui9oqddBZlzpSTkIF3pefQcu9hCE8THcwxBI32SH3JJ?=
 =?iso-8859-1?Q?rkdKKVtbWbXxkg/+hwXt5JDnDNGv/HaUrdUGk/j5dhWXYlhriM5XGSf+SU?=
 =?iso-8859-1?Q?4wtpCoQDPwB905AQEFs/m1ZYpLJEYjC3Sb2TlG3Ml/HPeEr0bHn2LftbLd?=
 =?iso-8859-1?Q?QdBMkQjOeQiXEUHRH4P/3O2gLzoZnmGu1aBAXUTWXh8pXEzDNCafJqhYv1?=
 =?iso-8859-1?Q?gd+O266g889w+MtGQ+93uNALNHN0jpT5dfYtK8NzS9TEvo/16e7TmZ0ydI?=
 =?iso-8859-1?Q?3RE6JuNvXYsPrdstHaPBgPu6qU1jTe4cHV2oUD17MK/BFdrqRF3/sO+h+h?=
 =?iso-8859-1?Q?yZP42UXbMjPsXLau7+n1L9RGDZJIRHrwLpL4JVUFQ2G+rH32bvlxBlduVh?=
 =?iso-8859-1?Q?HGmOxCk19LxzHO/A7d/oct1rv29om2y9I7YHCIIDLImVrAlRQ+tUZzl5RE?=
 =?iso-8859-1?Q?DajgG+uLtCNYtTrUTAMuiCNy8ioMSH7JyNKTWMF9vqVUl+7WOjxZ1pK9jo?=
 =?iso-8859-1?Q?Lg6wzvDIztmz//dh+q9xgJWz/egC2ao=3D?=
X-Exchange-RoutingPolicyChecked: M/c9sMvJrMgxyhkCAzaHwGPF09gwHIqe/b9dOKczCvDtMN8QLtvklZV8p9NDBms9o41DB8tgwD8s4+774/qqE9gu3kErrrFZP+ix5X+I/4X2CoiqAXPi5o40dwsJhKc0r+t+WT0r5lNQAZbqqChuQlH+Lyd3c+bpzIVQtihPk1V6oku/zaYhHlX0I982Wn3vvknQD+lZUN+sBF+Rc9z37pPZ+P2v2qvMIjyW7/kary/zv7ck7DolRhbKfx0Czaj2uL5NAlwg0QZXPomTPuGxvPn+vS6tsI3dyLZDj8Mu6IezvFa8gSZkuhTnQHFErkjj8cKuW+7Y5X/pkA871T0J1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de4b2e3-7acc-4521-0483-08df5ab8de5e
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:36:56.5511 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UM4xvr26x4AM3ol5E3Kz5XqQG39dzImc+xgSjB10xezM0pkuepC8/lfyDblcyf8Fnx52z/VzUzX2kPKZBdZKBUG4i6oqfi3TwkVydTGasqc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6470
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

Or have KVM only advertise the instruction sets that it supports?
