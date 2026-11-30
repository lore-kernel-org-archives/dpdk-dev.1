Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA552606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 11:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IoEVnmj7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6A2E4402D5;
	Mon, 30 Nov 2026 12:13:29 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 3751240279;
 Mon, 30 Nov 2026 12:13:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796037208; x=1827573208;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=ltlO0+2kbSap+2tW8iGALVT9gVcqTFZPHKcMAmJaMPg=;
 b=IoEVnmj76XKJtdNjjkV6bhK9Su4wPkvuIcmnfvd2K46L2Er6DU5Sdg++
 IaTbmHZSN9mgYu15ubeYZj1o+THec0n0lNxHdPZMkbZln/J2EmYJbdfc0
 Xa26b3zLFpViMgYJdi1tEh9bcKtAPg6c+QBGxlf1Z1WSuIofCXTwWADdV
 jkGeYK7WhWuPwmD+U8Z6RkzTLtdSt9xylgW7ULLwHm/q3ku94aV7q9qzQ
 ANxac/PWSheSW7/gv0mhwFbGVI21pOX8W/3d78SG4ZKD4qu+Fdn4f5z6i
 fGiE7I3kfLFul8paST+LoTEKvJQLCQKTBQGyfkKmgDXec3BQi3VMEXwSg g==;
X-CSE-ConnectionGUID: f6gwno0wSbWRC6JNVLlUUw==
X-CSE-MsgGUID: U5YlCqROSTCmqBQs9IMhYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4865531"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4865531"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:13:26 -0800
X-CSE-ConnectionGUID: tanJS3UWTf2xWjifhuY3sQ==
X-CSE-MsgGUID: gcyL4NoYR3mjyQ4HTtiZkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12897511"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:13:25 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:13:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 03:13:25 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.32) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:13:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LbNRfdI2TvCDpFO6dL85VUIrxshzD2PgViClvCCM9fG2fNbp2vE8xJjkTYTF8bQS1uxwJR4dRojr/0DR+qqHAkYLR1ddbE0RIFcS9fSWRX7x0bdirwVKn1I5SyzJkwBLJH4z3g+Ggn/NcKRTQxZy1jA+gN44Ftb+zkwNNJCvoCNwtfiOADpwFLY67RXNCAELgh5nKddlenyTr427LufeZ7230WxYG4ehkrMYW1SJXnL9KuiQZ8NDLfs8w8VxYZ1Zfco+ccySEUh4DRUiJ7kiOh503ZqfTicR4O2rPbT4j56+QpVrngOjvWQiQcXZz76gQb5iq3ZTOB+qXLXS6lVVOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ltlO0+2kbSap+2tW8iGALVT9gVcqTFZPHKcMAmJaMPg=;
 b=vjZyJVc7n5kfbCziJ+0NV+HM54DW19732F6dKhsVKBAwKgIZyim4Xr07yEL2jT3pHuI3xwfPQWTwI9A4qkP+gPHn/SmEBIyxDiuy3XbxqTTcPRkpNDBDX41+UjNVIavIelFhtobZUV5pjY4TJrGRKXqkpFOyAfvMHZysCG5Mh6+r/EZ4Iu2okPt1Nm9GC0fCR4PyIOjzk1DrxYtnslP0IPAWvYrjDZMHxjDfezPTx0BnQ3hCAxDi4QFsnmo5+YMPZnWN8q5wIx3qGIiwOc9XKGgDUjkc2f5s5k+L1s4Pm/Ato0AS+P+Ulq9rgeYosunW/voHSyZpZHmWKykYxmcW3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB6700.namprd11.prod.outlook.com (2603:10b6:510:1ae::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 11:13:20 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:13:20 +0000
Date: Mon, 30 Nov 2026 11:13:14 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Rajesh Kumar <rajesh3.kumar@intel.com>
CC: <dev@dpdk.org>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH v1 1/1] net/e1000: limit 2.5G inter-packet gap workaround
 to I225
Message-ID: <aw1aSj50R5IA_jtn@bricha3-mobl1.ger.corp.intel.com>
References: <20261113084726.4059806-1-rajesh3.kumar@intel.com>
 <20261113084726.4059806-2-rajesh3.kumar@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261113084726.4059806-2-rajesh3.kumar@intel.com>
X-ClientProxiedBy: DUZP195CA0004.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::22) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB6700:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a135b42-442d-473a-9f09-08df4ed2f0d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|5023799004|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: /FH2giD4TdA2w4KalinzW7ideHdVBXJIzMqPWJtE6/9UieLyCrXOu9fF6gqM1GjMo/oJ5NMqCmffO8qgkXNkBIETSy4bkehcCnyf5J1SWb5Xtm0kNfKgKXUzykohNGxnUqd7+cH4npzq1DGK/JYLC+/CBA+ruLyDtkaA3UV5G93o898I9ZD/3OXwKniTiqln7CLleDUXVvHgKJJG/2KF48t0NR+IyMmioC5WhP/Sb4SmIPESp0M5Jhy5OCzj9BCgsyXXtasJsnhpP9rZD/LPgEQsxQzSWoYy66qgmtoDWUgDg9Y5yfOm6/XzDuG7b7TBc4WRRDP2z0MjAj15/mfmNZ8MgA/ceFRfXIoGKCnxsVkYixXSZxHCIyLPhNkU1G+soRc4pQmPRrzND/PI0taX9whokn2N1rijI7OHwhA0s/Vu5QSqfTk0Fs8a2QNugR1+iYYslhP5kBChvCUJFeFhCZCFchh0+4HvE+34NgJgLJjPz0bOBVV+kH2tc6LKgn3aMTH6PQEpDSMtHgo+h5ZUs0zPrPPh4G/cVryUit97Y5qeG34rFQ6vkPKLQoNwPenrDzvHbmS3EFtYZBfGjJvqkFNaefsOeHAfxRk9H6mkMZGuRArwGAoZrqIJQUpldT17ANR6L2PZjavgPCUEne2ICN4PbWheWd3FzIRnfs04Ffg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2s92o7JrjHElJNRMnTgnlwJZMmhiyNjsdNGFIGLfm0P5kbFy6xDHfFfkWDyH?=
 =?us-ascii?Q?yVBBC+cvQfHQg3FpZ5xvmggHWhd7KHPLF2oAGbUnArhp9XiE1sNCCjQll/ft?=
 =?us-ascii?Q?46L728zqyDzN48Vy6kkSoll4djNjJwAXyGD5BXeIgtZsnw629CYYKaIBRIhr?=
 =?us-ascii?Q?vQlhEctAXhP/gejwaA4dx6dDgstLBLg4n2dyBkbQT3ZtpV1sh7uL7e2E+y5n?=
 =?us-ascii?Q?EsrZu0f7s9/ehWY7Sre+zZbIgQmmMDBMfsxQW3cfzbOX0WEe7GGdrQjo8KmB?=
 =?us-ascii?Q?n6r4Td2cOMi9sXO1RRzuqoNe/hHJ8nhx3z55B22FPDX485wBw5n+DA51Wh0Y?=
 =?us-ascii?Q?VIB4W1Qp5G79JKtKoAxXjArGrFGPRx7a/Eg3OwF7f15A97CEpsCSBFmzit6p?=
 =?us-ascii?Q?rYsb3OGl4LSTobTBv70przO52qIK+42qyA3xZH+RsO6pmubQRYDfzn5GMSSq?=
 =?us-ascii?Q?D4hKh+Ex/JrYbFxHgOYVzREAoF/gIA/VCvvWjse14LYHPcMM9AHINL6FlaRx?=
 =?us-ascii?Q?ZRULkt7VYcRoH9y0UeSlrXAnKOYS6MhbBnclJid+G9NXZ+17Y3uKec8Ib6K+?=
 =?us-ascii?Q?WcMlSjV+zP2Ocd/nCaDEVZMg/XvWgu9ZCuFe8KVUMGn+3erca6s1AY/Y9B25?=
 =?us-ascii?Q?ebyun2TCZKJk/CH+PGXTfyUElB8jru9Ry/OJoaqMXnmiMihXHeqIssotVtal?=
 =?us-ascii?Q?ZWYf2CqVWADbKJWcPNZXD9Dq8E+VEUNdhifPNjxijFhdcWvH1NG1i5bnz+Dt?=
 =?us-ascii?Q?oqxIxmAZIza2v8bPXezxywMTffm5KJq80RCkWEAUHi0iFcGRvPo/K4kyOXJY?=
 =?us-ascii?Q?xjwXRdCHeigYEQ/ZC+ASBDJqiqOVBVFzlrDlGUVU8ZdsPKgxoLX232DkOMCU?=
 =?us-ascii?Q?MgqbjjAyVVc1oLYYzGg/d3nozh+Y/vg0FjFQX50Cuv1C9ejO2X3Kn17R/gbr?=
 =?us-ascii?Q?P44EWxVfK0ZXfeagRCG8jlwSj0pkGZDz5FIG6eoAFKbZPDVHq55RQmU9abL8?=
 =?us-ascii?Q?Gy41q58on2kB/MgCMs9fBVLCSc+PXFuhDkkb+IdbEQMZxC0Lkj3UJrQ/+bEU?=
 =?us-ascii?Q?SRO4IpupqVIPT5hvwUAbZo7wnd2LoMJzk7vT1a6tdvnVSdTWP1dOUGabsI1F?=
 =?us-ascii?Q?47TETWBhpTREfUzfO/TyPyi1d6mPc+NdI6gtq7Js01cG5A0nJRJZIbejidRE?=
 =?us-ascii?Q?nHzX+4hti8WXRA0PY12/QkywLYLn2MIy25nejULAFHwAyIdnurAiB8Q2FBX1?=
 =?us-ascii?Q?M9yBIEJMeBcPBn0DLULOoWhID2i77tEb2iNkk+bfvzzhEpg5EBJGZ7ktC+fy?=
 =?us-ascii?Q?amlhmHZS5uJZP+UkAPTJD6/WMv/G0TijnZb4C59qrlE+G7couhiJYs9B/zyh?=
 =?us-ascii?Q?auoLD8PI2oVHQ6WRjDvif/2AjrwKQO2bs5Z+7ziXOE+OZcCJb4ZSbwUrk68r?=
 =?us-ascii?Q?poyoKuHmjrJmTtapIFmzixQFlUsgfYtu6f1FfJGrMsp8YMG8Yvt/ZIay7Lym?=
 =?us-ascii?Q?LNXd9AI9IYqI7BuQUEceZyqIjczB8Sb+eIoWJd10agaQ/zYLu0iVTYKmR2E9?=
 =?us-ascii?Q?njFLupjT/9iHlyIUeUoGtVfkjBhXjnQHjEMKb6rDlVdwF/peeJ3Hf9Qn4cbZ?=
 =?us-ascii?Q?tpoHKi8Qx/z2zxoO30DGFR33EL6MiIzUe4kyusBtuiYI6ZoRyciFe165LNUR?=
 =?us-ascii?Q?FOAz8TzIcfPlVPK+6CsgmdavlvhcERkcAjQ8YaPog8rNi9NFNzEyxnEvD1QO?=
 =?us-ascii?Q?46htKi9a25V/HQNHwDArRA5vLB0K7yU=3D?=
X-Exchange-RoutingPolicyChecked: cJbHbT21yNkxoUK4KnrTicmYSk2XWiNxUAQ7rU5AGV/QLUTACn+T1wC/HhTp1urx89gjLW83TF2qcdIllUIars6yNDyocHufe44DhY5F37hKof3TO8xpKpxnKitBaRjBVdgwrE2rPdKKI9X9CJDo04SQL9hjwviCEHNNBFtJPwBp03fbCzDEYaHPY046HMBE0T9g0kuMwaYD6MyWuYzZ85bYrkN+F2G2bD71V+f3pxsI/lNN5wN7hvS7mc8kxlEVwtoEN4gG6swMESBooobuxULmnXu4A3y9DUMRsykKa5BdHkFrnJnfoEdLBDW9Sb5IRRHEnmyR4G3p9HaoX27G7g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a135b42-442d-473a-9f09-08df4ed2f0d7
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:13:20.3262 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Kbn26IIOB8h/0+Gglhn9YRnrg3u+veY6SE59CK2sBtfkojdg2MhLrTFPimPJC8E+CIwrPqUhMCiIbMR+Ac8d0lrq2mra5fGj/CUBoLamTA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6700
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

On Fri, Nov 13, 2026 at 02:17:26PM +0530, Rajesh Kumar wrote:
> eth_igc_link_update() unconditionally programs TIPG.IPGT to 0x0b
> (15-byte inter-packet gap) whenever the link comes up at 2.5 Gb/s.
> 
> This is a workaround for an I225 erratum: when two I225 controllers are
> connected back-to-back at 2.5 Gb/s, the receiving MAC can drop packets
> that arrive with an inter-packet gap smaller than 8 bytes. Widening the
> transmit IPG from the 12-byte default to 15 bytes keeps the link partner
> above that threshold. The wider gap costs roughly 0.2% of transmit rate
> with small frames.
> 
> The erratum is specific to early I225 steppings. Applying the workaround
> to every 2.5G-capable device also penalises I226 and later I225
> steppings, which do not need it, for no benefit.
> 
> Gate the workaround on the I225 device IDs and on revision_id below the
> first fixed stepping, and restore the default gap at other speeds.
> 
> Fixes: 4f09bc55ac3d ("net/igc: implement device base operations")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Rajesh Kumar <rajesh3.kumar@intel.com>
> ---
>  drivers/net/intel/e1000/igc_ethdev.c | 39 +++++++++++++++++++++++++---
>  1 file changed, 36 insertions(+), 3 deletions(-)
> 
Code looks generally ok to me, but AI review highlights that revision_id
does not seem to be set for i225 devices so we can't check on it. I
verified using a grep of the e1000 code directory, and revision_id is
indeed only set in e1000_init_mac_params_ich8lan()  function, which is not
part of i225 initialization.

/Bruce
