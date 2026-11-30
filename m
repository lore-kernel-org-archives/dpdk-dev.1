Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B3D606A329
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RbdOO+PC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0E3F940288;
	Mon, 30 Nov 2026 10:16:19 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 99B9640279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:16:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030177; x=1827566177;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=8yh/+x4HoLv5FjiLjmnW1CxyrVEdbkjYrLMS8+Adnz8=;
 b=RbdOO+PCac5ldSw43UcgdQtsJXbknbrv5DuA83CuNhzPyLGoJz08leCc
 +UlrIoOdTws2TenJAmE7I8v3AspRbAJPAhStwBJC0ntfM2tHm3jshQEns
 Ot0E2ijslmUQ0KiQ0baUxCN8uHI4Rev/HQLyF/Q9kMgHxUc0mDgAN8wQO
 TtJA+Mb+zu4k/QaWMzJTECr8tzlLQoHl23OPRqudTY/hxGS142S3Lo8M7
 393Pkys7VZEIQHKj3G2iq28WdwvhRcZdY3CcaNv5Wh51D/y8cOeGV8CSn
 Xr0TKJgMOGU5Vhaj9B6FwJjt3jQ/7lwgrdLcYeZKEQXvY9/JIjfIbciSz A==;
X-CSE-ConnectionGUID: w6Hm+OupQLi0+Gi0uBMB6w==
X-CSE-MsgGUID: afcVZ4zESia/PK9zsrNK8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4695587"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4695587"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:16:15 -0800
X-CSE-ConnectionGUID: /WZI69CIQ7muwTicbnggMA==
X-CSE-MsgGUID: sWnFbz3eQ5ujbdCC5cRH6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12676689"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:16:15 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:16:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:16:14 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.53) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:16:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hxwTimCbvCSbLg6ZwzjkxOwOS9DWKYXiazc7PIpl+YKD0quy92/ZxozMWYXtwKsxy4M3nISlgDXvdvyHi1GD1WxDRkxS5/ixNzSpU0SX45oefoG4JnxLD6dUzneJSN/GIQ0Btdcgni09oDIF1Ydjf4XBjfhNTnqy+vfPbI2m3sbuxiWFB8JKrBkzvX03ZmZ+OJpIb9wIHe4ERooqMCyESSfBfksszxz2l9m/IkDS8jOGjUZUPdc69vvd2cS67kVPUAmBSHE3gaijPIgGGRQ4XMQ+2PuWVt0Qk9gJm8dyxFwYihutSlszM0jPulNFWlcyCrjVqQrLBpMQUYhFmjEilw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8yh/+x4HoLv5FjiLjmnW1CxyrVEdbkjYrLMS8+Adnz8=;
 b=XZEJgFaG9PaQqTZhOp7W5hBU9v8kvxoidC9ZbYH7cbZ4z5RunU2sQmRFJmuHPRnio0iZCDQbAXrOedxjr9CJq/Ds7u7PEVSfn6eHcbxgZS9PKg7V40v0lFkk4hS+G1TBRWk22x14W3qTrpZeILidd0wG599YfpuxVXb9CFcoe2LgfSRHDI1pQ7bQXF/u6DEE53s2PVWxwgGp9GwDAwSJmY5zdDNPCvoxhDJi+Jr2BgR2Kwhf0A1Lr+8ruIPl2Wn4UmgmvemiMCH17oZqoIVy18Sst8XqVO7hN30QQ7cwnfRr2cVrRV7bIdNWRWR+7tce04OIcv4Ca60MKFIq+nHhBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS3PR11MB9793.namprd11.prod.outlook.com (2603:10b6:8:363::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:16:12 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:16:12 +0000
Date: Mon, 30 Nov 2026 09:16:07 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Anatoly Burakov <anatoly.burakov@intel.com>
Subject: Re: [PATCH 27/37] net/ice: disable unreachable code check for base
 code
Message-ID: <aw0-1y50L08c_fR6@bricha3-mobl1.ger.corp.intel.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-28-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002752.2342213-28-stephen@networkplumber.org>
X-ClientProxiedBy: DU2P251CA0012.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:10:230::8) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS3PR11MB9793:EE_
X-MS-Office365-Filtering-Correlation-Id: 2da9529d-a73b-49f7-e4b4-08df4ec29419
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: ot3Qi6saq0QoQ8t+ReB/6OTlMIS2B33mXiypgPkTqRbIUqXeNhU2J1ugbkBnZdTe3TvIWlSSpRSPejJW2KGYEQwjJYoSQu8leu8sDvsgqxtdDWGK2VO0TFSyUlNEXYG9RghDEhZ6onnDK7arAkykorkGi/nkkSrLMkkLHHKkTWccyosZtRanTNJkv0vN1bWgoma7IDgI+HACOzzKv9lbrH0QsDwi0yx6BmdIdVnMUS+BxQEdagS+xxCKoiPDBWOAJH3l7fZTIKTIrQDImnJ2quXXQVA1P51DT9hQpInbQxb89dLjB9fxn+dELEcHnLWs/hYYuT74s5YUmYvRpKK7fEhayVAbnc217VeZP08OgmH0pbKW8IGt7QW7HarRCRukfrhFFsYXh9BHIINyTr5vofi5h9Vy7e8o4XEb+JmGtp53BO5m0V+dC6aWZKB1Fkr47PgqHAVtbWHrFzP6iEyUUzdqtBXxwAqBAFCYNXJ9OHu0KLxFpDS7maoPHnA2e7AcQFPo3i2LDCn5Xza7OnXi4O/ZfLQ7Drn82tVObI/Qe/lk3IhH1BLdXE2+Q7DFyjdAFZ6+uBRYst0B650FLj7t+39y6puijgduwiHy/fyS/xx4v3wTBQJKica0TjQljnpXWc78m/kqeNFWgyaCiEGaKC4SaC4wroD/I1kdu1mCWhE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f+Ld9x0QXl0oHOslkfcgvTt7rh5RAeeSoJArQOTWbFEnvL3nDQAcwSD5SnoW?=
 =?us-ascii?Q?mUKZiz1MJhW6R9QSYu3cajfCMpNeCoq+yRauxjjikh3ThBbkECmOpysxPu8h?=
 =?us-ascii?Q?Y8cHN4lkzt2kv35X/05Uwhy/z+OjyYzR9T2DKyGdhPKKQSYYZC+Kjvdwg8ZX?=
 =?us-ascii?Q?fiF4sfQLUDqhTLqI8/33KsFoEzRwHgWOJak9L1rWOxWhkQ7ZzRb/dRjkhtrp?=
 =?us-ascii?Q?we72EwssndBNjG2/j0tvqQ2cAlwtC8zBiMyNXkCd7NiXGJMtL5Gc9vj7KBsb?=
 =?us-ascii?Q?NP+6xCZeoFNbX7Iccv+1UvSs64rEjtuvfoIhE+JuYR/zlaDcfpdYvdbCdmVK?=
 =?us-ascii?Q?Pewqt1BxeuqEyPYjAmlo4XtkYHmeYCpTOpRSPXDDhuKmE8imPKi9AG5yGlVs?=
 =?us-ascii?Q?/XR2Y01P/gfwqLkZM9gPRe0H9nOPyBruYP7VJggUumpT3SWQ4pD3FvbN8wZt?=
 =?us-ascii?Q?Bz2UA7erVgJ7koTJWEMDdJMbSjRUcuSMneEKN3hRWoh5mGMyEfq64P1zSakJ?=
 =?us-ascii?Q?yI4TUnCqgScknfQLGzjnAc4ZoUntOU9dOkWRij4NBTMvNf3j5+mXxVaSW25l?=
 =?us-ascii?Q?4LA59fjfH+X9RaJL9fKHJL58ZuSWHkBInIkKoROozjRtmuQA1tkQtblagBiE?=
 =?us-ascii?Q?1Yy+XAd+bxWDaFRUMd7Jrjw/fEN/hJ+g4IV1Rzx5UIrN/iNZJs+5UVC8v84O?=
 =?us-ascii?Q?EcaxXEHxvCKWa8MjdZ2jYgCTInywG9Yu8P+UyDZ5Nw5akcEoBmkgG/nYdAf7?=
 =?us-ascii?Q?bIc7xO0PkPdwXSUIEFKmHl/H+0vaPKhIpEA36WU8OmGSBoGLKP3YotR4Bfsq?=
 =?us-ascii?Q?+ax24Q7hm84OpTLZNvsY1LEd26g/uMDg/PgYTRLf2lr/AQVvJAo5ZfApktLf?=
 =?us-ascii?Q?UBXRIiNq6O0rcIqzgWb+5rPskp//OxVHDAYQNgiV0aiyM61ei6JqsaM8Fddf?=
 =?us-ascii?Q?0StbgsIJZa9fpy6KB/T8rL1/Dw31wLqorZhit6u5yZMzvIj9VHCAfCpyp9eB?=
 =?us-ascii?Q?BvccSle/MC1pkUC7e2pvQr8GeEScx8OkiqHzratwuzRtQEBCbe4YajoTqDyH?=
 =?us-ascii?Q?0HJehsKLmDq8oilD73A4UBg7OD+D+JpGH4Qicgp+RKqifhJtPsIyZfcpq+3M?=
 =?us-ascii?Q?AHT7pPOFqZaZMDaJbaUeOfVO1YVky0nzdj3Kr9YAjTkeFuIWrb0yE8KIR0hc?=
 =?us-ascii?Q?tPH0Tmwsf6gh5wtNkAC06xONtR+q9eXIGJnGYmGRMv2aLGvd8ym+hfs9o3Eg?=
 =?us-ascii?Q?7ZfURF2taFlv+UOd2kzeSLBkrae/nAx2MYGGNwfVrhAFGYijyTfwU+vVCA9Y?=
 =?us-ascii?Q?yfeGYf3LBpLF5Hr9FE5JDvXC5/JIny1yPduj1IGkMPkAt9K7xEIh1ZHbuG24?=
 =?us-ascii?Q?3EySqNj9WsiCLcexZvx8ZWXpibKWsK0+u/sJ4ttt28aLPakKyXXLKsCVNAbO?=
 =?us-ascii?Q?uioQKOkvQuGchdjiqTkMinGqWafGv9iX86nvUav3xdBjRQEQR+IeSu7wanlx?=
 =?us-ascii?Q?mDpkG5rFcUDqNd+PxVt9HxNQwS32PC0fdREVSNIYwWEX7p4Qr3CqIk+FG1Sf?=
 =?us-ascii?Q?ynWnZhSxJVUPpWlhckMK+9LSOZoT6gDoLjjl1L4NB86I+gvlMwHAHu1LJMiY?=
 =?us-ascii?Q?mWNvDLTeeYrvTh8a4utoJe19hGrzoG3bTOvMpjOfaYJRjCMZLwz30P18Q5Ge?=
 =?us-ascii?Q?m1I+DRW+ZGL09zfwvSrX7//vov+Rt+BXIemVgrfTRwrmefjj5sh3fnkffU5x?=
 =?us-ascii?Q?+D0LijYJCYz87qqu/Py+dNG/DSNRStk=3D?=
X-Exchange-RoutingPolicyChecked: Fo3+dO57XKORGi6snc6N7QT296udCzjZjx/LycH6YS0EA4NU7JvJZ5OWfdqtLbzM1pPK+lhSGAUJpN6fvRdzawLzSL395BK/MdcSaiFoWpBtR9Sk4MLQSNMYGdg+ZFXHRTO3Fy1VLUIm3kCkCo7ym6Y023NGDI187C7VyX0rROT3M31pdxwmsyEtZ2fE9aaGxQSv7W/EB+LqFZ4IW/N6a41rLPf5vX2mTulc6URUZhn9bPFY56mFZLqrcwiNIZJNYNiMFLEK+16qGQZpL0LkURUobit+CLO4dDizdmbY2hzLnR2AcxTKJuOerpOnBypDDwXgxFAMoL0aCAPvrfNZ2w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2da9529d-a73b-49f7-e4b4-08df4ec29419
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:16:12.6392 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9xxhZNfLPygNSzZsNhEU2b76xNSTxAN9vg1me9aySjBwLJmMb0V8LSGl6gE33oe5GWBe45AcpoTmvA+oVg3rVD7MfVOydLl8gTQ4QYmA00o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9793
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

On Sun, Nov 29, 2026 at 04:27:12PM -0800, Stephen Hemminger wrote:
> There is unreachable code in the base/ files imported from the
> vendor. Disable the check for the base code only, using
> base_cflags, so the driver's own sources are still checked.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  drivers/net/intel/ice/meson.build | 3 +++
>  1 file changed, 3 insertions(+)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
