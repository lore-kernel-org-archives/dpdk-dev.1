Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39371606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e6IWDfvQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 33EA840279;
	Mon, 30 Nov 2026 17:07:52 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 1F5AE4026E;
 Mon, 30 Nov 2026 17:07:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796054870; x=1827590870;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=2NGnvTv05wL/i+ajTvLU4YEZ4vd9zeuKNWI6TDQwBuM=;
 b=e6IWDfvQ9+ejrV9V6QP91eNxfhpcS4o9WRgaPJPmfjfWtxXUuilw1rjr
 vvXA1FJFBf95oSMatrxQ8zj/FpkI+8GU/ejtkxL6gHUt6bkdQCy9tZjV/
 OLdQ82i37OMqGwXkv8kSMnhD9h0fIPGJHeT+fcjQctrbkBjnDzZwrA4iX
 MjHZFJyA1sfMN/ck0guoHfqk4dcZhuzzUEZzdm1ESf/V1sYBV7a+PSzpo
 Cikf9FcuhYb/KhFwiijFHtzML95d5r4nubgCwQMc49Z4TLFG9XVLktMYl
 r79Sip3yMpeVcsxYq9LwVnnZv8tjFMoMLf1xURQHa8x4tXehyeIRsv+jU g==;
X-CSE-ConnectionGUID: 5ZBixEB3QqS9cMO8IL8itg==
X-CSE-MsgGUID: rfiFqaz1Q1yF/gr+daQDQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4781485"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4781485"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:07:47 -0800
X-CSE-ConnectionGUID: BaC3mBmvRlOxWDynKwUfsA==
X-CSE-MsgGUID: mvNuvEs5QBmlW/41co/Hpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12814456"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:07:48 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:07:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:07:47 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.21) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:07:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X/Qg0T2eJc3/1/Jr9s4+W87ela5j7qhGiY8z4siis6JV88kBFO37nieJPE7T2rdbQc7nfYjHjjmz0l6J6T0RqQpPG2RvMk0VzXP03i9zcFPHwVLtn3sdCEZumFci5erTpaqRtsESmJ/MjNnuUaUAV/Qbuxt8bL9eoGEhfhM3WTbfZnvrdm689InWob5jolOmBUFrWXKESiTxIDZJ13ziuOK9b6DyQFZx7ezO17NmWVk/ouB6qaWmq9WEkK4Y4zEPdbiuWiP4lUWLzMIhDJOBCOj1aE+VWmud1G9bhJ5u27MWX71SAomyC+oJNs1PJzgiNJ9vVicOLghxny9XBfvSQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2NGnvTv05wL/i+ajTvLU4YEZ4vd9zeuKNWI6TDQwBuM=;
 b=lZxQ1cNyDSbP1QcMcIdhrldDfGWbckpSqdwEOdAoysJW9HiSfupkVJ87bCX2mh2qUFKXlHPlp3FrYjIp1A1iQ+7pA7sj72mpmOxkX+Xmle0tvz7ZX1ahDWZJvPSf+U/B3Dfo+070KknH3cHJIP4Xpj4M9m7yldrrs05NPrsC+SAevV34BfJ29REkYhBtQrvqC27xG11goVvaswaqSXrAJPa7jLqhLhCKpGrEIaQ2pmGQyVyvMUfeM619YrpoF+qXXgmiEz/ie7dIPKzZr0BgPF2pM6dA89nydZx9tqVPUMPfaMwngmUIaW476Ay03ez2J+bS5nZBcM+sMUcS/Zgbxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SJ0PR11MB6766.namprd11.prod.outlook.com (2603:10b6:a03:47c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:07:44 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:07:44 +0000
Date: Mon, 30 Nov 2026 16:07:38 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
CC: <jingjing.wu@intel.com>, <praveen.shetty@intel.com>, <dev@dpdk.org>,
 <stable@dpdk.org>
Subject: Re: [PATCH] net/idpf: fix Rx queue dereference before null check
Message-ID: <aw2fSvkvgSmQnQL-@bricha3-mobl1.ger.corp.intel.com>
References: <20261124103816.427756-1-Oleg.Kotkov@kaspersky.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124103816.427756-1-Oleg.Kotkov@kaspersky.com>
X-ClientProxiedBy: DU7P250CA0018.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::31) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SJ0PR11MB6766:EE_
X-MS-Office365-Filtering-Correlation-Id: d3a0c001-f2fc-4e5c-4161-08df4efc113c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 27mxWKbKNDyaa1o3AA3vxapUnicjfOEbd/aosF2X8hcXvoxU+OK9HPxHq4ZYnQ+akrYlIwlTLzn+pI7NxHPOub0WhP1EEvxX+K8P5lWhAxc4QaG75h46PpvzfCoAwhqle3sjG1r9s00xNrSnxSZiIVHyWGtjzbK8sweY0x97D4W5NzL+YqzKEc+BRk1Ifaz4HUHMcDptFkLJfFxx8OX+hWeaeO233dCLL4NAHYcj6tGDqftG58K2DBlYhDrGlJvbQnxSbayOqI0aWUg51lGqU0CBO5DT3Ob0rAF+Ws5i9mFQSHZqOtRwWHu9rQl4zhLbkt/jEE5rvSJjdrsdQPxpec18OozTNsGwDSevKq1rcO4Vin6oTVVmiFAOyxp35z5lHp0awfQbCFsoEJZ2VrJZHphtquEuAwH272TWkR4TC6ix3Vbfd3Yx0BVOkCEncvOcO8AP9Iaq1WI6JEYUuccfe6UFc3b0FuLOpPEYYQOxabsVIevZa7zvQhQLCcMj3Qqfe5xNz4uiE6dOQskrxC87taXyy++D6Jx4FZPjAYFYZJwarva2M8GgI9GulhnkKfGWWWX4ICjVgRm1fiR51YUJuKx0t78MW/oWCdVsIrLo3slrdljI+ERVOaJmE+ypzKm7HJSfDQ1PPbbOY/fWLqYBuVjOm4bWhZsFarTb1pTTJNM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UaKkp04MTHZYXF3WXtW0VN0OC0ACBJqHg8+4cBDJbvVuN9DFOpruwNQmfEgx?=
 =?us-ascii?Q?zgVi4Y+79rKqfwfW32yCnhtlY0Mg0OO1OV5FnmNNAf8PDrnprNF8+/bXhbas?=
 =?us-ascii?Q?cPgvQxCL3u4+tkzlWy+8Hn6e6ghTTWftKrch32yg2t4QaL4X9Yix/a6Iqz2/?=
 =?us-ascii?Q?TCMBSVru/06ySsbQZdOpu+SMLj2DPZCpOAlSceDztX2aQValqK9Tg1mwX0oh?=
 =?us-ascii?Q?gQXyjn5/2P/M2Lab/GVHLMEBzm6qGzR4ykVLepBYKixkbtafoXxPWC+fsubN?=
 =?us-ascii?Q?8/cQZuiZNJcY+X3D2w2FMjT8qTWSylFr2b3AYgS11O9MBj/GuQhN+NljFiQC?=
 =?us-ascii?Q?RsOAL03DkCdYwOCrL91fd9yNYXw1svrGbY18sUIPYBdP0djGwyVlCO1NLkQc?=
 =?us-ascii?Q?mBgF39wURQgnz90uDTMTu0wZVzrwT2kfGTGeylhRZKVLnqdYjUTsMkYtshRc?=
 =?us-ascii?Q?9l2hNlclzNKmCiwd03u59XChHH5xmvFR44o76mHrWWCKt70ZYCobt9v6Wxf5?=
 =?us-ascii?Q?HxI3u2oi2cq1Am/p58qKfUpzWwExlFnPH+WeQDaJm7VoogYi+qKrhdP9gXTB?=
 =?us-ascii?Q?z01qTeJQxiOkRtEQK14/eolJC1fFJK4ZEs342P7mVC23RhPw+b1vk0SYa3bJ?=
 =?us-ascii?Q?OtrowmIz5HUtkYuQlypY/UQHjASjFt+ZBNSDwJx1ITSG6qgdmjQbROhmz0kH?=
 =?us-ascii?Q?1YOVBSBc67h/8iI40KWFF21BBHmPa2TVfPjFnzbll5uo+Lo/+ewuZwRQsv5F?=
 =?us-ascii?Q?DcuRfYZGwbwtvb1dIdEmNjcyLb3VyNzObhWSqs6Od7LU/nAi1Fg2rZgBtlkz?=
 =?us-ascii?Q?k66cYNJv6T5cCGZ8mBwUlNmdpTLG1ReYaKvpBzZyvQkuJY+YmgUVUW/YVqaP?=
 =?us-ascii?Q?tfygfrngA3JCN7xc6Yug1X6lXGse3AMvgArQMmRufgR/dm0x6ZeTu4ow55cg?=
 =?us-ascii?Q?UIrVdov1Gd+C5bPebweKaf0RR5OcG+q3mw/w8t85+PEOiJpzpeFOh3DSVfJA?=
 =?us-ascii?Q?TER8qfFrPTksryM+2Q1QpLiK46HRp80bAkbpNLVrfqhjaKTgkhNKpJQT8OTP?=
 =?us-ascii?Q?v1oavrGhgWYMf5BIuMiKOsNJh0Ye2uuAnKaFxcGB3i/g0+9djeQnaNKoG+WQ?=
 =?us-ascii?Q?4GxsxIi6YrvN+pi5fnUm0bQZEizfPt586ariOn3rNzyJHkTzAa88CwWcEZQ7?=
 =?us-ascii?Q?d8th3Z2vOyry+SH6Hq8Dcu2LjNgDS143ghvy3wLTiORDRaiaDVnQfBhpLLSA?=
 =?us-ascii?Q?3o1HrQ2RF3zhX1DaZTZWZhJcGAocymqSKaTUJxebjBgb6CnUaC2wqg6CDZCk?=
 =?us-ascii?Q?XheJNWtxLc+ADbSDoOmA7kcjqS2mABnLNTkhjJEJyymNiSjOC4VDduIjybf6?=
 =?us-ascii?Q?eVR/Dkx6WUCVekdMUyG6cYj4chrgOB0R05CtVW6pEd+s47q7KW43ta6HEJhC?=
 =?us-ascii?Q?pi8JU3lAIRzUVISZENfJhM1Q7gQs8+3NOLFcpXcusqxXg/5Gl2s5J9Vm4YQ8?=
 =?us-ascii?Q?i5307A9YkTvPNo3DEpcsxOwbc12fvyLUil9v9ywbtPJmzN4dL0KowB6GRWuI?=
 =?us-ascii?Q?zqCWwpzpbcuZQyvxMNO2FOYQmOy0zPmdhhWWow2mEk0CW+Oqz96wbhV5j3JT?=
 =?us-ascii?Q?KH8P1vzX2GcSyLZddhzKhMKlEeat00mY+3IqPkaEWuwMJpjUFKcDTlowfBSp?=
 =?us-ascii?Q?6QkVhuo2HxXxR526UhVO/ow/I2PbrIHXYtigNfFKCiycII/liiUCxCNCIX2s?=
 =?us-ascii?Q?uWpYAps3meBzOMeTuSQwJmdZPuUC34M=3D?=
X-Exchange-RoutingPolicyChecked: GoKFFnrInhGaTffTh8lCZjtTrE/IYu6Ylf2C5dDGH9hPjpbZaK/8H/fzaGtrQ3z8wA7dRf3CqzLWEUB0yQWG6ImAdeNtYqJnJx+JV044NYq4rbEN3rbR46gjgJVuiQAVmBcWGrsRPxvgHlFu3uPjWe8utrRQAjsmIb+JIsQIOPbpVANtfAPplo8znzYbM6xbGAwsb4lEgVWhAgSQ9HMlLvB2scr6BJCyY4MtYjKwFHiLZrV2R9uhj6Ys5NbHJ8cdjMrwmyAzpvZL1AkVQk3qDytb8jQOVkXYjRo782GM4Y+F5gNKnPa6IIMRx0RP8k1awapmd8jCUzW3kLYSN930Ag==
X-MS-Exchange-CrossTenant-Network-Message-Id: d3a0c001-f2fc-4e5c-4161-08df4efc113c
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:07:43.9535 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FVPCVczWLtBfr/WYF4VSWhCj6fVsKvom1S66STb5vv/So/nPs79d2ksoIR4eCfV4ebs6A7wkBPICXTkyz8q91lBDAP6d3eG4dHqJnt3BYbU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6766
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

On Tue, Nov 24, 2026 at 01:38:16PM +0300, Oleg Kotkov wrote:
> The scalar Rx burst functions read queue fields before checking
> whether the queue pointer is null.
> 
> Move the queue-dependent initializations after existing blocks.
> 
> The issue was found by static analysis with Svace.
> 
> Fixes: 268d82e5f3e5 ("net/idpf: support timestamp offload")
> Fixes: 13145ac41fe1 ("net/idpf: support single queue scatter Rx")
> Fixes: f02f6afea14f ("net/idpf: support scattered Rx for split Rx queues")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
> ---
>  .mailmap                                  |  1 +
>  drivers/net/intel/idpf/idpf_common_rxtx.c | 40 ++++++++++++++---------
>  2 files changed, 26 insertions(+), 15 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

Applied to dpdk-next-net-intel.
/Bruce

