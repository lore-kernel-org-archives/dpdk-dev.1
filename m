Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD581606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EKNbD8Ar
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 79A95402DF;
	Wed,  9 Dec 2026 19:11:31 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 1068C4028E;
 Wed,  9 Dec 2026 19:11:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796839890; x=1828375890;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=/uZ6GQw0+cg2b9g3uYDqO+yMrcy1cXB7IHSW9XMwa10=;
 b=EKNbD8ArsdbIkscff8VNHU0YghNdoOmuUkeTm5J5emDMzhSn01EUJVxs
 CIanDwDdrlN4I1Wsi0Bu534RnUfwioPAkLa+9atQ6qpizdo1/Ou9lnjS6
 I4sJKoSNB/Z5h96wLgzRgV5Q6DBX4EVIs3Crh/EinHt3Oe8sc+4ttjgJd
 hk/Ulzdh5m+FCVSVP3jLfpYDDyGFHVbXWTaXuFaeHe8NFIl3BBnqpYptZ
 gY1SeVJiLcxJMq8j0CovWkfb7yH8WQhNRnmXvLsypImr5YLINPt/dlDDd
 AkOEZNkSbR02arsvh+5GZVrS3730goQcb+IG7SJc1ucICDzf8HMwx9TvK w==;
X-CSE-ConnectionGUID: YCKhacjYSCKQheOZECQaRA==
X-CSE-MsgGUID: Sx2rvWS3SKCKgkkn871dRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5725023"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5725023"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:11:22 -0800
X-CSE-ConnectionGUID: HMbLi1SHRU6l5QQ+SEL3WA==
X-CSE-MsgGUID: xbwQL0u4THiLqxdFuxq7cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6845229"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:11:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:11:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:11:21 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.47) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:11:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qvyejM84t39Yft9UrJLbedvYTkTBBq7SSuy8uRE/DiHE+YdcEjoxctYho0vOl0uD5IrhQh/dnLRhuQuzoYxRsl3CGIov26W63TajBidwm4y8KTYwFs9sSWRHTJJmvb4B1giHpSGns0Mxy/CkurI4U2akQjLWddorcWZyfUIbJ0daTX8iJe8vSGZk8OusgAJ378pKYG18fdfxbQxEu+8p8tuZursgK+H/SCwCmsdYFrcxjsE3MIKcGYyP6P7gSG/KxsPK61bKeLpOIpCt/nIeY+pTQsXs+ftoq2Qulpgw+oNDJMgzx7n2rvkPNMHXupXcCLdmmEhznC7U3dr/d7N6nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/uZ6GQw0+cg2b9g3uYDqO+yMrcy1cXB7IHSW9XMwa10=;
 b=e/GKVm0GXpcwJ5yD1ZqtLGrXxHBbSDcjFiYYgzsT78SxKBS9UH0TmJ5y8q7wW9/roG2rVDc+YVKFlp4LvyqZZ/l6RL2IcxxqL1ml1RP4JyZ4g2yMa0ipNxrIA0gctrAngmDyn+0IGay8fwfxF7GQ86kJ2ZjCnchp4xCFzXHja6jr2z7c9nYTD9P3bL+2pPhp5UYzru7vtvlBCPgNBFuPHKXY1UVtkcMhX1X2UuJpo7P0wKELqVW5uj2JpjN5QLhoECKQoC2mAPKAXy2Tr2dG3Y1E73DMckWc+8A2d33otSTGC2LKX4258z6jkkemyKL2/+Lz1wXA20xjF7Mw+vBRTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH8PR11MB7117.namprd11.prod.outlook.com (2603:10b6:510:217::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:11:15 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:11:13 +0000
Date: Wed, 9 Dec 2026 18:11:08 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <anatoly.burakov@intel.com>, <jingjing.wu@intel.com>,
 <praveen.shetty@intel.com>, <aman.deep.singh@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 04/12] net/cpfl: fix config queue info leak on PF
Message-ID: <axmZvJox92E1NBMi@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
 <228da088925c12a5a8cfdc437b2d795ae741a87f.1796712350.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <228da088925c12a5a8cfdc437b2d795ae741a87f.1796712350.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0348.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::7) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH8PR11MB7117:EE_
X-MS-Office365-Filtering-Correlation-Id: aab93c5e-9233-439e-b7da-08df561fcf63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261022113327099003|261021123027099003|261022105027099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Po7Adqzv0j++U1xWauCYVjPEWdW/r3gqmrlWceqmZUwaaqbhhT29iSZBl62vSgx2p6qLfLqC5ae/4O/Xem+DrBtYa1gBpuEQKGql2wNiD+Cje/u4BTBnJ0R3Q/3K94/uIYSHzXdeNpswmQRXFDiDsAzsgYpIw+pXvCZDlyxZK+uZnMQzRTbfCaLQ+Aa8fn3ac0FAkjgvObgl0yWi+AZwjc8zbX3FVvKFXIJBts8X7GCUTNmNQfB6zpDmglIdBPYntwGJeQ2um+ic8oixRPeM7i4uy+VXWOwaremROoa+FGGxwY5fmMJoYFRowwrB4MYiYO1+t3sPdaacdKW0eMmSq1j6BmaOuDaB5gQYGMSXq87WShbCpX8/DSO34JyumyvMvF2pmX85S/jxn5wlCQvsSuT5y/7yDlL+L4tijXRhheS9WawNKA+k840HlWRW0FjGpHehBl1WJ9ssUvTKU4N5iMIPLRrCk1EKS+J8kniyk9l0zjN+R5Ip6ClKvBVZ/HrIyMlUpmfFzY+xW7wPlQUFQmp3GatKa6kAvZ9bfpHqOn6hz6/Hvcj1V5F49HlrKu9DNsVwkfUpqnHrhGsJHK3vS2yZvBxQPBHxaeemjrWDczOzJ52i1rqa8VBVot+oaZfiJwfxPQyd3rnCKYBjhnHMKlsZetXHcNwvJHBLbVuy+gQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261022113327099003)(261021123027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NjVsRExRVWdsa0QrYkpkOGFUeXlLNGRIdGJSSVhCZ1hFc2R6Y0UzR3RaZUFE?=
 =?utf-8?B?cWxRbndlOXJzZ1pMNWEvd1NnOUc0TFk3UEQwN2hKVnlHSDRnRmVJZHNnL0Qy?=
 =?utf-8?B?ajZxSk5yVkNCK2J4Vmp2b1hCVTJVTTRmdVE0enN1UXA0VVQ5NDlGM3RyL1lI?=
 =?utf-8?B?SnBwbkRoR2FUZmVZYzZ1bVJTQ2pjdU1lUml4MFc0Q25pWisyNXJ1TjJsYktO?=
 =?utf-8?B?TXJpY282SjdVZThTL01nWVJDby9nb2FUWmt6TXhPL0RKQngvRi90ZVEvRFBG?=
 =?utf-8?B?YldWN0VuL2d5TG1VMHlWMzV0cno0NWhsVDdhbnZmbHA5VmEzQ0c1WHVwbmh3?=
 =?utf-8?B?a0o3QWQxbE85MVVwY2lMYUxvUGRVMlM0T21heGltdHNGNEpXL3F6TVFwbCsv?=
 =?utf-8?B?UTBiZFYvMU9XTUdtcUdnSTBPUW1MVFlNSGZpaVd2Q0U4YitkbllXUlpGMEJT?=
 =?utf-8?B?YUJDdVN1emd4ckhidE1ZMS9kdFZSQ2VHem9nY25DWVIrQ3RqWmdGL2ZyQjdI?=
 =?utf-8?B?OFJ6MHMyT0FzRjFrVW9PaDdFS3dYU3hvWXBUQkhMMlVsZ1VTK0xpU2E5d2di?=
 =?utf-8?B?TWhlbmF3TEdmTzBINHZZTXpsajhCN0VKMDQ0bmROd1JYQVg5VXVhWW01SUxk?=
 =?utf-8?B?dGY4WUNhMzlPc0lMQlVnQjJrYUg4OVF2c1VVZmtpN09tN1d4Yll5RHJSeTQ3?=
 =?utf-8?B?YzFhb1M1Mzh3UXkwbUZCMndTaHpmbXJLbENiTTRpQzcxTmxHUGFRNHg1UFNy?=
 =?utf-8?B?RUh2elBvNTd0dEh4bHhoMXM1b25ISUZiR1JNYm5jdFZETnphSFZZNm9OSFdz?=
 =?utf-8?B?T2hhdDN4REwyMFNsaVBUNXlUd0ZiQUhkdVlyYzlSWEhqdWdvaUt4TkloOGJp?=
 =?utf-8?B?dWM2NUxzSzM4VG9hVVRSVS9sSndlYnJsWlg3Rm55d25BYlJaUEFuNm9JSDNz?=
 =?utf-8?B?QmROdHJkTlBxOTE5UzN2K1dBZWk3WHpwRVB1UExzRjJqTS9kd04yTWJsajBL?=
 =?utf-8?B?TWV0bzUrTkhrUzdmN29iY0lId1d3VWhpWnNMZ1ZEVjVkWTAyeEtHRjZiNVBS?=
 =?utf-8?B?MGdVQ3VnR1JQZndTKy9mZXFEd2JXM29MMk4wYWNQd3lJNEI2OHhQeEdLMzM0?=
 =?utf-8?B?T2NNNjloWnBNNXFHc3o5MXEzNkptSkRTTk9KUHpzTThKSGJ5VmowR2d3WTVL?=
 =?utf-8?B?R2FmcmJLTHJ1dm9na1kybVR0YU9FQmo3cmg1UlJvcGREaGMrKzJZUnpsNHYx?=
 =?utf-8?B?YjlKL1Z2UzNnZFFHZnVXdEZONGhhRHRSNmRaS2k3cUtQdnhqRW1PMkZBVGtZ?=
 =?utf-8?B?ajJ4VjFmbzBHVytNemRFcjNVYXhVMnpsVm1adEUrN2czaDVhY3dRUENsbmpv?=
 =?utf-8?B?MUh2L0ZWSTExcURtbUhBMEVpUnk5YnVHMHVaQUJBQ2VHeWd0OThnSEFVVlE4?=
 =?utf-8?B?VTRQa2FxN0UyOXNCeUd5QWJNM00zeE9MbEJ2bjNyS2RMdU1SdEhmb0huaWNa?=
 =?utf-8?B?cmY3YlpObGtMdlluSExkWlNHeUZnekpQSkFtMnhoeXpSd0VBT2RVem9rZ1Q0?=
 =?utf-8?B?Q1ZlbzhlYStUZVMrbFFvSWh6ZmhqUVB0U2NxU2dla1RIVFlHODZLMURIczlq?=
 =?utf-8?B?TXBpdmRsTzIxTitOT2hDQTc4SXo1M3VseE9kVFh2azl3aVVpUmJodXVhOFFZ?=
 =?utf-8?B?YXB6a3pGR052eXI0RTBxODN4eFQvdjV1emdtM3Qvd3BIUU91eVpmS29wa29t?=
 =?utf-8?B?ZVhqZCtHVXVmWWZHL0Q3KzI3bGlzaFF3WWJ4cFVOVytDVVBBaFNsQXVyaUFY?=
 =?utf-8?B?Yi82aHhzaTJ2bTF0akIwdHFrZUliSHQ2YlNweFJqRzhScDZUUERzRFU2N0cw?=
 =?utf-8?B?azg2RlByd083WEdSdUFZVi9raGttRGNuU2dlZkdKRmVGdVJKVS9XdWNmaXJ2?=
 =?utf-8?B?Z0hYSnFqOGVob2dwYWhwZ2JraDJCSmRvYk9ZTWd5aEQ2M0JWQU40K2NJZ0JF?=
 =?utf-8?B?N1hvdG9SQ000K0lReE5vS3I1dFE3ak11bXFZRlJQNG9qeCs2ME81QTlDL1FT?=
 =?utf-8?B?SFpPMWNrbzlYVkJ2bHlyekd2bGVhdE9WUnlpRUhyK1hvRUdTMzgzVHFwN01u?=
 =?utf-8?B?QVBUQXIrOFE2WHo0NDV0K1hNS1VZdm5CWTVDcU5wMlJBRXZtRkYxK1gzakZP?=
 =?utf-8?B?eHU5enE3QUtpTkhuNWp3RHc0S0d1TEhBNnNYRUkxY1RMbkFxekJMMUl1dHgv?=
 =?utf-8?B?eWJIOUl6MzAvRHUvYTFuUmJTelV2a2FuSmVzMXcvbkhvNWNWS0QxOE03OFh3?=
 =?utf-8?B?c1AvR2JLajF3VzQwWHpEc3FmTGRaN1lDcHhBdzZSUTZPc0Y2aTEyUkNSOEdj?=
 =?utf-8?Q?uSvqfRwv9rR1nTus=3D?=
X-Exchange-RoutingPolicyChecked: iuQMSeXR717vTPI+YhOvvfCJxySsfe2MPHb+VZs1Y9q5yqbrRPZZ0ibAsBghtSoTAopRI60NK6Gq1QUUFSd4pY34niECEGLVHglf9bGmiqbE4KRWDTPG/YXt6s29/p6NriQOrQCma4yjIXvSIrVpw+95s7jGb0C7IhO9uRTErfhhBduUYKUUSvtKxYhfWxBYPLLgfKCsv6qwI/4iJpvhbIeI43sl49GBe9D5p61VUFzQMZNFYmo7kN2Givgm38WxUbfvysbPeVUF/jmm57Hon+oMRdvWSrhDhCNl4Var/zD4eRxvRmktq9Cc9BNj1UkvWVruLDzyMzTvfUWnz+D2CA==
X-MS-Exchange-CrossTenant-Network-Message-Id: aab93c5e-9233-439e-b7da-08df561fcf63
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:11:13.5770 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YONM4ElP+2CCTrqiOUHwCC/HmvuvYOP0K+wSlvbLIgg0KvLi+nBGCwndf1w98hLw2Y6ANyNMKchTme85tB+wYq+txkLSxLOJ9g1ZcdJz5yQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7117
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:01:39AM +0000, Anurag Mandal wrote:
> The config queue creation info array is allocated
> for both PF and vCPF when setting up the config
> queues, but only vcpf_del_queues() frees it.
> On a PF, it is leaked whenever the control path
> is closed, or fails to be set up after the array
> is allocated.
> 
> Free it in cpfl_remove_cfgqs(), which already
> releases the DMA memory it describes, for both
> device types.
> On a vCPF, this also frees it when deleting the
> config queues through virtchnl fails.
> 
> Bugzilla ID: 2114
> Fixes: fa3225fd0dd4 ("net/intel: add vCPF config queue")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/cpfl/cpfl_ethdev.c | 2 ++
>  drivers/net/intel/cpfl/cpfl_vchnl.c  | 4 ----
>  2 files changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
> index 26f31d7aed..77ecb5c801 100644
> --- a/drivers/net/intel/cpfl/cpfl_ethdev.c
> +++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
> @@ -2149,6 +2149,8 @@ cpfl_remove_cfgqs(struct cpfl_adapter_ext *adapter)
>  		rte_free(adapter->ctlqp);
>  		adapter->ctlqp = NULL;
>  	}
> +	rte_free(adapter->cfgq_info);
> +	adapter->cfgq_info = NULL;
>  }
>  
>  static int
> diff --git a/drivers/net/intel/cpfl/cpfl_vchnl.c b/drivers/net/intel/cpfl/cpfl_vchnl.c
> index 593516f700..8653abd3b0 100644
> --- a/drivers/net/intel/cpfl/cpfl_vchnl.c
> +++ b/drivers/net/intel/cpfl/cpfl_vchnl.c
> @@ -190,10 +190,6 @@ vcpf_del_queues(struct cpfl_adapter_ext *adapter)
>  		return err;
>  	}
>  
> -	if (adapter->cfgq_info) {
> -		rte_free(adapter->cfgq_info);
> -		adapter->cfgq_info = NULL;
> -	}
>  	adapter->cfgq_in.num_cfgq = 0;
>  	if (adapter->cfgq_in.cfgq_add) {
>  		rte_free(adapter->cfgq_in.cfgq_add);
> -- 

AI review feedback:

(net/cpfl: fix config queue info leak on PF): host cleanup still depends on
successful device deletion for two other allocations (pre-existing). In
vcpf_del_queues(), cpfl_vchnl.c:190 skips the frees of cfgq_in.cfgq_add and
cfgq_in.cfgq; failure to allocate the delete message does the same. Final
close ignores the result and cpfl_ethdev.c:3228, losing both pointers. Keep
the patch’s cfgq_info ownership change. Separately, make final host cleanup
unconditional after the delete attempt, retaining metadata only while a
retry is actually possible.
