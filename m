Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC95606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 14:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ExZm3M9v
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B4B5040279;
	Mon, 30 Nov 2026 15:42:49 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by mails.dpdk.org (Postfix) with ESMTPS id 909B94026E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 15:42:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796049768; x=1827585768;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=62cTcyh10+ixotAyf0P2Jr/0UEVzS7dBvDXVsRAZPQM=;
 b=ExZm3M9vpeplJQKZMTraZfz+PLcdD3urnehoTW01drg795FU2hhjcq75
 koJNi6BtFrhjeBUbQmQW38Qyrdgy266STLyq8KgONOOpue0CeRZ8kmVHL
 5FcvUyNtiwLUywYcQhqODlwsF3OPGVbmeIca3HmEksrXI/U+gIqdreccI
 4ymJ4h7hG9nRCZrHUD3ZMdRDSMckPLDHz+z5b9+vTKuoau2it+EYJ7/Ti
 evblmCrBdruye8ZUpDcNL2XceRyEauw2XNTpmmaRvkE6dDlMH/mYdj73l
 k2krI6dGbuk4B9GqRWk/JCiitkgvOyDUnVw0KXuEUS2V/hjsSF2K9yC+A A==;
X-CSE-ConnectionGUID: G3e5nVd0SFK0izhn0263WQ==
X-CSE-MsgGUID: OXbNZ387SxybDoZZONKHSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4978713"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4978713"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:42:47 -0800
X-CSE-ConnectionGUID: mgHNLpfSShC9qcWjyZms2g==
X-CSE-MsgGUID: +YWRa8iPSMe7FMho3XfVpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12824053"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:42:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:42:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 06:42:46 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.0) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:42:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Te4k/c/7Hywp1O9arSHVVncj7C4mxSXaPWH7DETKtSSTaVUv9ItAQ2IyJyySzRqyHCPceuh0Mh4XOWyoSr/OYPgCSqgfj5pQaD4v129+p9wb3ebREWwjA4/ZciQTi6gyLbzWUt2Bk6ch90gILg4G075awWYUJXRgon+v3gnw9tOAXIAccYSY6r0JzuvAXQoJ+5JJGHRknuZaF2ZNDIKYI+lOz52nCc7e/zvRrbeeo64MK6r+7a9lwb60wXacK5ObtrHvdLKM1DO2v7zeYihODTi4q8EhuTeAazL6Bt0/D0rFQa2+XvAS5IYDEbXRe48BxQ2IZ2qeDaJqWoqYbis5+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=62cTcyh10+ixotAyf0P2Jr/0UEVzS7dBvDXVsRAZPQM=;
 b=WaTivdOcujt0BPZ1N+Qhg2vEliWucJBsxz4sJf/XGDvkL03UVJrVX/MuDPmbrR1u2/VG044MezEwd3dTIYth9WdN27UKPt4IraVAAkkmujvQPBT+dBjdXJj4cahTeNZ3dzjlL9K3C+IOr78YlGLOA0S/IFiUpIAJwaTsFPYaQygmpINSUyXgOixhQLRVZIriWYMWfOV6Ago7aKTnHMoLF+jH1qYJy2qge4MABcSeb5qZlbEuV4xzFk7NjMeoR0qm1oODWiu6rO7e/y/WRxfnOc8gxG4UiAx8olaKhurjfQpjx28MSCmY1XUDF+MhwNjrAwA6QCQ4iLs4BkVDeKxDdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH0PR11MB9522.namprd11.prod.outlook.com (2603:10b6:510:3b0::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:42:40 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:42:40 +0000
Date: Mon, 30 Nov 2026 14:42:34 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anatoly Burakov <anatoly.burakov@intel.com>
CC: <dev@dpdk.org>, Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: Re: [PATCH v1 1/1] net/ixgbe: reject duplicate FDIR fuzzy items
Message-ID: <aw2LWnahVEGue78m@bricha3-mobl1.ger.corp.intel.com>
References: <dc523a0ed953dc3defdb3427f50de8403af61e45.1795174649.git.anatoly.burakov@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc523a0ed953dc3defdb3427f50de8403af61e45.1795174649.git.anatoly.burakov@intel.com>
X-ClientProxiedBy: DU7PR01CA0031.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::10) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH0PR11MB9522:EE_
X-MS-Office365-Filtering-Correlation-Id: 3447810c-a394-4123-a497-08df4ef02f5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261021123027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: MuaonuSg4epFA6bcB+oGLjT6GtAQoMsEzmxg+qpxciUfwApMExYGJpcetV2+m/VD9vaxU0oqKIXhRX7K/qo3PBG0ooWL0rTkO5ywWM5bxV63jjg8cUxr4qXzy8AyOrlv74/pW80hUEO+027ja4B5GMyQ/nuUDAE2d0+DYZAqiWPmvHsm/ej7nVENb5fzOyeeOYxZBsLgcEoOE8N975b/RM1me7WiFO+87GOjKLrJn8cUoHFxU52TIlD0kqQwpAL7LlXdHCwfCNTyMn4ATCVbeRFjb0g2J4jQnpizsK2jCUIbg3cNx6fotPC45vGIH5ww7oykSVhwo/LmMhMm+XoIWY1tcnTF8Ez5bhWaBTebqdVkgzHGazI+dsMmsLHE0zsxqDAV+aweNCrc5a2IbjlEoxbiE6GqKk6ZzT7hwWK/DMdGimNn0oI+LnE79IUEmqbqOw7Uq/AW5FePb5CwFmzZfDr7mqCDlCahQdn2t+7hxSuYlgCQjwxkMDDpImkSFZfr09WhmkoLKO+qe0u7zk7LVzWtkleFNp9oxQtMUwYHaWmwqm0x+1M7Fdf/b88c+/dby06FcogIsY2LNBavwh8yZCVNAIVDt+PrUrbErQIiIBib/V1tiWAmQLzlpFtWTYGdaQvSE3IMAH8z1hXEtrzRYJ/Xoa2CNVKytxIJg71DvAw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?i58S6Qw1k2daCWLBFMWqvxTXjMP8JQL4VpRXFA63R5AHceeP4FQ/e9HxPjqy?=
 =?us-ascii?Q?1iRpJFe8MggB4/O7ZqGnVTibJZUwcYoJ7umecr4i3X4Esoj5auMRi+t+DTvV?=
 =?us-ascii?Q?gUVFiq4FfBLLuxX7nNTfFhTlL0MgvUyO61kkxntLCZc6vWK+fZdfxF2D92nF?=
 =?us-ascii?Q?IkOudCNDYUM5ug0WncGJRdAH5wh5LigvNCZADLOFLfEcjsL22WZJHdKWmU2P?=
 =?us-ascii?Q?UaV/ypsOQicJYH9Cnciba9qLsdeyl0tvWwzB1oSrEXyAXB0QH6jZxWGL8EjG?=
 =?us-ascii?Q?0/TyDIbcrHh1dxapOJVjwa6RpMJvo11+R1mR8yYN+L7/ZWvcy3JRTxmzG+LP?=
 =?us-ascii?Q?07+xf7VfX1zzjv66ooJbq1ADLvnfroyWVUFczZW5hE9MshhvSG/5//6QUMpm?=
 =?us-ascii?Q?mCz5qKXJZlMq3IwqohjCu4r5VMt56Yc3W5AV47LvdsoeWyvHQY3LKkSE3Kcj?=
 =?us-ascii?Q?5usm5LTCrKhOAPkxRWZ+HzjMWRlvLl7RKE0oK6gVBtlQoUgKrOy8/bRBX/oj?=
 =?us-ascii?Q?EZ72ijUpLKQaQ7zP+tIuOImPhQj52LZlUOiFJqgN3Fjf67fnMHYyjZ3mfxzy?=
 =?us-ascii?Q?Y8IXrCDqTok+wiu0sYmymlW/q2ntuZ3OZ+AS00NEYuDc0je/DxqcZEu/g23M?=
 =?us-ascii?Q?AWiy4msX5CwgO7k/Wx/9NDPqPpbpqUIWfPdf3mAgtwtxOi8UuGHzg3QyET+s?=
 =?us-ascii?Q?i0mbjmlNsFTo8BYkgVMfbn8wiGjHtRfwS379Y2AcD10oOEEkZCbXZ1aLDGpx?=
 =?us-ascii?Q?Y1hpxkL4V19aVA0CS9x76+r6Q0Qwy6JzckkBmhAdVCcHQq+aA+IHGiw9jhml?=
 =?us-ascii?Q?CAIysfqNLfqg/iGhN0GqFiQsL4CGjl8/CxUnXCY+a0ZAJfQZwW0gfDeOZX6R?=
 =?us-ascii?Q?zW89u70qIY7THQKFSB5jWfrX38ZfPxG1XE+eDj0vt9eI9H4/PKidBlv3+gpF?=
 =?us-ascii?Q?27Ver0EhBSnyL0dXRmtYOvk8voKPdcyL2qGRrebHGteMnl9iTN1jIa/KBlyt?=
 =?us-ascii?Q?ORqKZFzZATnOvsdPL44UhZgz6AN6jraAhIBhe77WB8VGildszRi9SY1mkQc8?=
 =?us-ascii?Q?6pPHbbPUz12ZE6KP8FZn2UGravWnOPQvF8N4bc0/bB0qtzyucjrU7KOoO2kZ?=
 =?us-ascii?Q?/Pk40O5DI96y9jOwr4fj9/EIv8Kbj3nzSXiHoA+95gPHsXkekRtrO1JEPoZ3?=
 =?us-ascii?Q?RiqacIYXa4vD3EEiiXxVtBTluGsCiPPsKTQPbEnVpR2G45rNamM4Ga2UXp6f?=
 =?us-ascii?Q?2htqfOlUfwfmfVMj08M35zveKrGV03d5K5TdxmOVvTMFgvwS8bZFotpCPaXv?=
 =?us-ascii?Q?i9DwiOLFwJ9HTyGuAaIxI17+YuuXCYvV+tz505v0wVYDUJa25H+mLYvi1BbW?=
 =?us-ascii?Q?VmsnR/DMJQ1XCnqJMi358Cd+DM1INPibRFQPAstL4A8reab9123AUiIs4+Yu?=
 =?us-ascii?Q?It3gSWlipLmkEwLrgVYLpg3s1MWsZvlJ1yv0VaYo9KlDRWAipZFDix2ScxNr?=
 =?us-ascii?Q?TJLEBi5Co7uGQYcxnVyn92SstvCrfevg1U2nPIuXHlP+lKP558RuVpnwmgX5?=
 =?us-ascii?Q?QOfe/uywegVdYZOudXaQPmp4n9UWiko4MDiOLo3s2/np07f4fEAM2iHGHA3+?=
 =?us-ascii?Q?0I3vhluQ3tLkGhbNayYIuchT5qW6MeoBOXpud1vk2B7h7iJlVSxwr+m2+rCR?=
 =?us-ascii?Q?aI9Mf5xNapFdTZKZP/j6Xqn3a7kqcDNucEd5BZ82de4XuGo52ZefnGnr3Li+?=
 =?us-ascii?Q?00XcEsE/FpB4pLfVTmSnN/IYYOi+Wv8=3D?=
X-Exchange-RoutingPolicyChecked: Mriap1YhoOSdd4YukdVVtF1nPepJnvYhhkiWqatO7v2SaIrvO0+bs9gDA+9DPprAwmQ4l9K3+tU+q5zVnyXNu4PBqFYqywlJO9V+IGNqizoO6S7pJSljDW4IxsiTuMNk+fuLv53gEx3qVJ/CVdOoiAGHfSQgt4xuLEq4PvyyypbQpNsGBmmB+QT5VY3xiclepdIpCH9F6pjKI5EPmwy7130AAkdO4losu5xVkbtXxqWiMP+Wx5Oibm+3C13p3UIMVR6ULSKOq9vOfECCgx8mRHEwvNIUUnRcFaBjqrLQEhSozNX2+PWcJpnlYiSCGu6XokGPqku5/GYp5gkUNHttQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3447810c-a394-4123-a497-08df4ef02f5b
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:42:40.5268 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xUw5S7pLaiICWItOVOb6NJ8lr8/yx8bJTQVTXH8rrWeWsZba8bkODAliypmhJSzc7hwffrfQsLy3KQ/VSfuKiLgM+gWWlmPWI26W6/Dx9CI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9522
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

On Fri, Nov 20, 2026 at 11:37:37AM +0000, Anatoly Burakov wrote:
> The FDIR pattern pre-parser stops at the first FUZZY item, making
> its duplicate check unreachable. Continue scanning so a second FUZZY
> item would be rejected.
> 
> Coverity issue: 507457
> 
> Fixes: a3af16becec8 ("net/ixgbe: reimplement FDIR parser")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
> ---
> 
> Notes:
>     Note on CC to stable: this was only added in 26.11 but the fix will
>     likely be deferred to 26.11.1 which is in fact a stable release.
> 
>  drivers/net/intel/ixgbe/ixgbe_flow_fdir.c | 2 --
>  1 file changed, 2 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>

Applied to dpdk-next-net-intel
/Bruce
