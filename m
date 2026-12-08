Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CCC606A33C
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lk+np0TS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3AE2940EE5;
	Tue,  8 Dec 2026 10:13:07 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 7AA1B40EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 10:13:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796721185; x=1828257185;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=E/T8usoxpZFsAFk/eaabCbUAZ91jQvnE7bC2tWRtD8o=;
 b=lk+np0TSOcBrRl5oeYLL50iJn29Hq3Y2Pi9dJ1R+snz5msTnQNWL6NwT
 rF+vo260SAWNHINGY36YeYRuby54afa1M/v6+HG6j/E0Z8h8U4Hbdg9H5
 XsKHP6eXaid8wzSiDgQt6GSgGqcARuzsuAbbpkPTMgXv5hZYdTvo7D+fZ
 Cx521fctZ2skmiBlcl6VLgGdw5nY5aKRoRgLdTLJJovQo3Q5Yvc3bPNlB
 GDoRfJylwUK8NMk4u4z4du0Nqvq5DVt403l2Ck3C5081hsVhXDYcbmulO
 oKfhyzh+74TtWGt+twPD7mE6XHIs3yucxvsv7gauQcAMGnZNQPdXM7tfP w==;
X-CSE-ConnectionGUID: ESdhBiKsS9SlcuxpP1Jpmg==
X-CSE-MsgGUID: T8qWlumBTCu0U/nEjTZYBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5555476"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5555476"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:13:03 -0800
X-CSE-ConnectionGUID: Vg01KYfJTIuVQpBBzU1yBw==
X-CSE-MsgGUID: tdCPNjXHQVGGROMF5SY/iA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14713999"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:13:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:13:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:13:02 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:13:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=epZ/xPYosMknWWSi5WcYabcwEoQXRCb5N0QopqeVNpInSc+SXMRwrURXQLxnAtJHtwx97wxO+ko8hPaWxncWZo5RPSIDUrxT42x9C4pNahZxfpsjYLGCztAtX63WtqxqojfqHTIuTtlcere/nMAddR+srAnPM64L/cqCPIlRqf8Rn6IzZWZn8SWtrU6SXJZ/lN7Vtr9Pjd0f6pR+H3dy/oc75RvSRuh0pci+QDmYQ125VGm57D7AAeOu5cIm2aTQ5mSrWzJu1fCuryNgxgNQCTNJyEwH4NU43ztBmjylEeYAA1Gx/4usYiy+GPO6QW2Dg7HXU356LEAVWF5TODqm6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E/T8usoxpZFsAFk/eaabCbUAZ91jQvnE7bC2tWRtD8o=;
 b=VYCKTSRcKDjrYDfzi8mcpBWS2+pAJn6eSGvITNTD5j+WgndAsBSSzoYYJ1/pePJdHma19PxMdpdSMYN4vjhQKc+SFSpXoZEELPreglvkUteZwitC2TPjk+MxYGvIisQ1iC0xamQzvxN7Z0gG3zrpQgJwe+eIRlSbtPpsMjwYDgV8app/SVhCx8L9Po+R+XjK7P5r0SIBdSfcZaA6r862Afkw8psaqi0cQI7Km3qhb/Pm34HdO3IT23YP9o2aafhlq+LyW9aZGSAE76hZh3e92GKm/jT62lnNpHlQDQ2bhNqRbdahfry7k3Nd4ZCopzJXANGSpjS7+qJzWgcKk/BilA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SA3PR11MB9510.namprd11.prod.outlook.com (2603:10b6:806:47e::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:12:59 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:12:59 +0000
Date: Tue, 8 Dec 2026 09:12:55 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
CC: <dev@dpdk.org>
Subject: Re: [PATCH v3 39/39] eal: provide hooks for init with externally
 supplied config
Message-ID: <axfKF_xIwEB7fcJP@bricha3-mobl1.ger.corp.intel.com>
References: <20260721094555.2188496-1-bruce.richardson@intel.com>
 <20261126181414.124094-1-bruce.richardson@intel.com>
 <20261126181414.124094-40-bruce.richardson@intel.com>
 <c86210c2-139c-4116-873a-55b879f2ab4d@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c86210c2-139c-4116-873a-55b879f2ab4d@yandex.ru>
X-ClientProxiedBy: DU6P191CA0017.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:540::28) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SA3PR11MB9510:EE_
X-MS-Office365-Filtering-Correlation-Id: ed4b7d4a-7b2a-4196-efa6-08df550b7467
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|261102130727099003|56012099006|261022113327099003|261026130827099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022115727099003|261022105027099003|261021123027099003|261021130227099003|261021121427099003|261021135927099003|261009223027099003|11063799006|5023799004|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: Msqn5p+qcE9qCIV3CPby8gp4Bipca+CpYFPEzTi3atXDJXAXpAvLuNm8cvuOqxbjRIMabUi1jOFll65Zqg47gK0ealjfX8lGqrmGGV/ZtqieInkwfZtb5WNJW9EByI+5PdtYOVKwNIAtpwwBaeKSUn27hOgqdTnJnJueuw73xbGiu8j/axV9Z0J6oqIOAT69J5evW8uTdehZyfIICqxaHwttjQiwErEwRgGYJv3WziW1HjW2JPgprmyhO4U8sw3jJb1zp1eX8ziS2sV5/Gq+N2l+uwQ85iDAKS4gPHL+D1WMkbC3/+2ohSl0aNQkPHcUY7tYca1hsjH0FhOAikCTE1+e0WpM9GALch9Vf4/kG2N0EEYZBj5TCzQILB2EOpZTSx2MdliFQms5KDelopJdbL52fE1LIg54Y6kb6F5VV+Mege9jMevgobAxvyQsdSMrRVupRQFqTf7z+Ld05RaHpRgTFkhlldjo3XUn46GS5X7tSeYd/kaIv8AFFqH+0dHNANRElUaWU5O2BC/IANy3ARNR0q/Qbw04plzoIFBn7Tw74XLhSn0gD9citaxehhBKDjyp9W99TKdWob/MgF5kHrsuniBehWMxNBfhlBpmxrC7YYawqC6yleZOYMEagGruNNuupxRbuoOQyYNjI/OcxJllLR+MuvxOqQ6WOLXaT5I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(261102130727099003)(56012099006)(261022113327099003)(261026130827099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022115727099003)(261022105027099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OFNJZEJpZFFkSk1ycFFyT1U4TVJ4OG41WVdPa05CbzlRS096MFk0UHhkVUZk?=
 =?utf-8?B?ZTdOaTA4WndYa3h6WVMxd0JDZUR6RC9tc2llalVURGYyOVcrYkplVmVlMWJU?=
 =?utf-8?B?UmNOU0doS1JDMnlWL0Nld0NwRG94K3I5MlpSbVJ4bmk5R2FMY0hldUVTY1NQ?=
 =?utf-8?B?b1Vlb2VRdHB4c3hQL1VkZEwrNWVZa1pVMWlKNTJGN1hLeklwbzgxajh0Sm83?=
 =?utf-8?B?VzJCMU9pNjJodFR1dy91bGZYU2RPRG40OWxKb2tkbkQ4RkV6bnpxT0VFNkVI?=
 =?utf-8?B?c05EU3BteTFZT2t5ZkVMRjR1OGcwV0J3ekNzaEgyVzNHRy92RmpNWWhBdnQ0?=
 =?utf-8?B?ckYzbllTTjhxL2dMY2RWSStIbjhtaWp5azNCc0JCRGRlM0d5eUJJbXYrbTRk?=
 =?utf-8?B?bGV3OWpTWG5NbFpPaFNINTl2K2svYk14aHd2aDFHMWtDT2V4RzNGNHJpcExQ?=
 =?utf-8?B?dDhmY1o4Y29zaHFuc1RVRW00ZGN1NkJHWTBMS2Z4MzFIdllnOXJvRXEzTjNC?=
 =?utf-8?B?aDBRZnpXb280aDNQaCtMbEhoaklWMVA1RCtMQ3dZOUNHekJCaC9vMnhkbE9u?=
 =?utf-8?B?VlhaVEpPb3RncUxFMkRVc0Z1Zk9zTzFIS1o3Y2xkb0tNQk1uQjJvcXFVdUhG?=
 =?utf-8?B?Vzk5ZUw4WmMrZDhLSm1aQURSRDZJMTdONEdWWXd0dkovcHFWV1dZSGFWMGFm?=
 =?utf-8?B?U2xWQzdHeUNuV0NsNUVidzJuQUtOM1FHRFphUUgxOW5QQjhGVE1HalFielZm?=
 =?utf-8?B?TFNxSzB0cFpCNXVJaUQrTHUvVXd1ZkZkR20xLzd1Y2hwMExNOWNxNVBNV1Mx?=
 =?utf-8?B?SkdNZWs3c0o2RTA0d1JSRDF3bktmL1NkazU0a2R1YWJROG9VQVlqYy9JYmlK?=
 =?utf-8?B?RytKdmhOVzlJR1ovTGwwMllQd3VmeDZ1K2xHRVBDdi9GdGVjbm1BeURLUVps?=
 =?utf-8?B?M0JqV2FWQWc5T0NBVzgvYU04bUcvK01aY1ZTY0QvNGVuVkZlZ21pU0VPVmFx?=
 =?utf-8?B?cmR5QVRMRC80MlpJVG1VQkV1b0VFaURQditSUXM4KzJyTzBHRnRPTE13UGtE?=
 =?utf-8?B?azhIb1BjanNPZEhOYzRGQ1BuY0dHWmFQdDFoRjQ5VERpa3F6WTF0c0ZUYkV4?=
 =?utf-8?B?RkhSTU4vNHFTK00vQUlzWGJqV3gwNHhTVTRXK1llb2Z1aVpvR213N2RDMmVj?=
 =?utf-8?B?aE5oblAySlBOeTZ1bEdvOFZzV0lTTEx0b2pMMFgrOGxyNjRUUFV6RmhreUt2?=
 =?utf-8?B?ZmV2WW5FZm1tMXJ6bG5IRmVQWlA3c0FkcDNzcVE3VlhnMGVTRkZVdGVvM1hN?=
 =?utf-8?B?UVhHOUJxVTU4Uk04MFlsUnJCek4wd2NMaGt6MlA3OGVya3AzZTRGYjh1eC8y?=
 =?utf-8?B?TDl0cUZwMnA5NVFEVDlqLy93alZMWDhwYjd0ZFdxZ2hpemJPYlF2M1hxSGpz?=
 =?utf-8?B?WWJoWkxCdFJKTE01dklmekFjTnNPSCtuTytFdHRPdnBBTVBNOXh5U094S1Fo?=
 =?utf-8?B?U1JSNW4wSmY0ZkdjM0lzUkY0MU10bkR1aG5tNnMxZW1peUpRR3Q5OU9LbXEr?=
 =?utf-8?B?clF0bWpwRVJjaWpReWgxeERWeG5jRHBJNWFZRXQvWU1oUnRuTWZDREc5aG92?=
 =?utf-8?B?eC9VaFB3cTUvWG5DbFBzMEp1dExyQ2tDaGJXZFpjUGdkcmQ4NkNET05EcUYx?=
 =?utf-8?B?UWNBenFUR1lmRVMwQ05RY2NTM3VPQlVxUnFnQmsyRVcvQnlIVDVPS0dZUXU5?=
 =?utf-8?B?dXliSTdib3p4elExa0ZrOHpIbEtoKzZiWE1lV1ZhcHgxMXNyUjdjR1A2MVB1?=
 =?utf-8?B?aDFZRG1tNUJJZUVsMkYxa2pSdGVwa1Z1aFp4RFZJWCtMR2pjWVpYS0t3bG5n?=
 =?utf-8?B?QWhCblgxSkRwZzhVQmY1V1E4dE0wYjg4L2didmtwL3BLcmhRM3VVMUs5ME9P?=
 =?utf-8?B?b0YxOHllWHBxMWlqb1N5V3k2akE4cXIrdzR5cU51STRROVJ2ZmUrcThDUjR4?=
 =?utf-8?B?VXM2UFo4OStxL1lNczE4NFczbElOcUxpVS9PR3AwMGJKZkloTzlWejZUZS8v?=
 =?utf-8?B?WUVqS1JyQSs1MmZoODFRM09oMXY0Z3hiUTFrY2Jkdi80dUFBODRnb0hybWVW?=
 =?utf-8?B?OWdxVVc5R2t3b2prZ1pTUkFVWlFVdFhYc241aHE2amM0V05aKzJxU1JvbnF6?=
 =?utf-8?B?cS9FbDJmZGwzTFZpY1BmUDIrRk4ycitwUkN3aVhYVmpiVlI2NUwrdzdlMWc1?=
 =?utf-8?B?am95WnVaNnJxTFIxK3huNFhVVmU4VHZndVVDZ3lRaXN1RXlRcy9KZkR0aUpX?=
 =?utf-8?B?bmw0azFmbzd2N3BuV052Z0E0WCtvazVNS1BFTFRjUlVBclpUWWhBSDk3WUs0?=
 =?utf-8?Q?t7E/H5ss/par4Ds4=3D?=
X-Exchange-RoutingPolicyChecked: iPHkN8diJO9Ubxf9ZiOL5/pzufTn7FGpnhV1FwxwQqpH9Qx6P/Nh5JO3vTEsu8OyAlAwZLZXIGLg2DmlZ13ae1JOPWVL7GnrMj2BzvcvFnxcmWjYdhOF9uwsjSRz9apTEZpSL28zzks1yq0HYjmS5BsDV2EGNRQDzAljmKPylDR0Hjq0A16uzD9q/uAY8JhlMllilysxEBSKMgdyU+9m0vqYv+P7rF7QesoXtl/tOFTzxk/Hl5CVkxf/pLEdIMF8EFVl5wK1buvp4F0mhthabwawmqjWRbShln9hMzh1PLMwGyd149ueIVFQT/i+eDDMthD5afA7ti7kseTHU5SrAg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ed4b7d4a-7b2a-4196-efa6-08df550b7467
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:12:59.7234 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s34cFAEUI5JCj/0FeCAPHtJwAdmIZc2L9lpIZaNPQDSw5rUkLbscr12VGdQqXj61lqwzbObKqYhnDxIRI9iNzi3Xf4QBEawomMAiRZ1ZCRc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB9510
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 02:34:45PM +0000, Konstantin Ananyev wrote:
> 
> 
> > Now that we have a split EAL init, where most work is done on a
> > configured eal_user_cfg structure, add in hooks to allow other libraries
> > to init EAL by passing in that structure pre-configured.
> > 
> > We export an internal function that wraps the second stage init, while
> > taking care of the run_once flag, before calling the main initialization
> > function with a prepopulated config.
> > 
> > Also, export internally the platform info function so that any callers
> > of this new function can do any necessary validation of parameters as
> > part of their setup.
> > 
> > Signed-off-by: Bruce Richardson <bruce.richardson@intel.com>
> > ---
> >   lib/eal/common/eal_common_config.c  |  5 ++-
> >   lib/eal/common/eal_common_lcore.c   |  6 +--
> >   lib/eal/common/eal_common_thread.c  |  2 +-
> >   lib/eal/common/eal_internal_cfg.h   |  8 +++-
> >   lib/eal/freebsd/eal.c               | 57 ++++++++++++++++++++++++---
> >   lib/eal/freebsd/eal_hugepage_info.c |  2 +-
> >   lib/eal/freebsd/eal_memory.c        |  6 +--
> >   lib/eal/linux/eal.c                 | 55 ++++++++++++++++++++++++--
> >   lib/eal/linux/eal_hugepage_info.c   |  2 +-
> >   lib/eal/windows/eal.c               | 60 ++++++++++++++++++++++++++++-
> >   lib/eal/windows/eal_hugepages.c     |  2 +-
> >   lib/eal/windows/eal_memalloc.c      |  2 +-
> >   12 files changed, 183 insertions(+), 24 deletions(-)
> > 
> > diff --git a/lib/eal/common/eal_common_config.c b/lib/eal/common/eal_common_config.c
> > index 110921ae93..73074f2520 100644
> > --- a/lib/eal/common/eal_common_config.c
> > +++ b/lib/eal/common/eal_common_config.c
> > @@ -68,8 +68,9 @@ eal_get_user_configuration(void)
> >   }
> >   /* Return a pointer to the platform state structure */
> > +RTE_EXPORT_INTERNAL_SYMBOL(rte_eal_get_platform_info)
> >   const struct eal_platform_info *
> > -eal_get_platform_info(void)
> > +rte_eal_get_platform_info(void)
> >   {
> >   	/* platform-discovered and runtime EAL state */
> >   	static struct eal_platform_info eal_platform_info;
> > @@ -305,7 +306,7 @@ int
> >   eal_apply_hugepage_mem_sz_limits(void)
> >   {
> >   	const struct eal_user_cfg *user_cfg = eal_get_user_configuration();
> > -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> > +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
> >   	struct eal_runtime_state *runtime_state = eal_get_runtime_state();
> >   	unsigned int i;
> > diff --git a/lib/eal/common/eal_common_lcore.c b/lib/eal/common/eal_common_lcore.c
> > index 842230e729..47a754a990 100644
> > --- a/lib/eal/common/eal_common_lcore.c
> > +++ b/lib/eal/common/eal_common_lcore.c
> > @@ -55,7 +55,7 @@ RTE_EXPORT_SYMBOL(rte_lcore_to_cpu_id)
> >   int rte_lcore_to_cpu_id(int lcore_id)
> >   {
> >   	const struct eal_runtime_state *runtime_state = eal_get_runtime_state();
> > -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> > +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
> >   	unsigned int cpu;
> >   	if (unlikely(lcore_id >= RTE_MAX_LCORE))
> > @@ -278,7 +278,7 @@ RTE_EXPORT_SYMBOL(rte_socket_count)
> >   unsigned int
> >   rte_socket_count(void)
> >   {
> > -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> > +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
> >   	return platform_info->numa_node_count;
> >   }
> > @@ -286,7 +286,7 @@ RTE_EXPORT_SYMBOL(rte_socket_id_by_idx)
> >   int
> >   rte_socket_id_by_idx(unsigned int idx)
> >   {
> > -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> > +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
> >   	if (idx >= platform_info->numa_node_count) {
> >   		rte_errno = EINVAL;
> >   		return -1;
> > diff --git a/lib/eal/common/eal_common_thread.c b/lib/eal/common/eal_common_thread.c
> > index a2e08242bd..b56dd4f2b6 100644
> > --- a/lib/eal/common/eal_common_thread.c
> > +++ b/lib/eal/common/eal_common_thread.c
> > @@ -40,7 +40,7 @@ unsigned rte_socket_id(void)
> >   int
> >   eal_cpuset_socket_id(const rte_cpuset_t *cpusetp)
> >   {
> > -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> > +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
> >   	int socket_id = SOCKET_ID_ANY;
> >   	if (cpusetp == NULL)
> > diff --git a/lib/eal/common/eal_internal_cfg.h b/lib/eal/common/eal_internal_cfg.h
> > index 935d322345..ecc17e94e1 100644
> > --- a/lib/eal/common/eal_internal_cfg.h
> > +++ b/lib/eal/common/eal_internal_cfg.h
> > @@ -25,6 +25,7 @@
> >   #include <rte_bitset.h>
> >   #include <rte_stdatomic.h>
> >   #include "eal_thread.h"
> > +#include "rte_compat.h"
> >   /* Forward declaration — full definition is in eal_memcfg.h */
> >   struct rte_mem_config;
> > @@ -390,8 +391,13 @@ struct eal_runtime_state {
> >   	struct eal_solib_list loaded_plugins; /**< all plugins loaded by eal_plugins_init() */
> >   };
> > -const struct eal_platform_info *eal_get_platform_info(void);
> > +__rte_internal
> > +const struct eal_platform_info *rte_eal_get_platform_info(void);
> >   struct eal_user_cfg *eal_get_user_configuration(void);
> >   struct eal_runtime_state *eal_get_runtime_state(void);
> > +__rte_internal
> > +int
> > +rte_eal_runtime_init(const char *progname, const struct eal_user_cfg *user_provided_cfg);
> > +
> 
> So rte_eal_runtime_init() and  'struct eal_user_cfg' are still internal,
> correct?
> 
> I presume making them public would be next step, next patch series?
> 
> 
That *could* be the next step, but I would not be in favour of that because
it gives us a massive ABI-compatibility headache and would prevent us
adding args to the structure. Instead, we should look at providing new ways
of generating the eal_user_cfg struct via APIs, and then calling
runtime_init using that, keeping both hidden.

For example, a current prototype I'm looking at has functions including:

rte_eal_params_create(name)  // name used as file-prefix param

rte_eal_params_add_lcore(params, lcore_id, cpuset, is_main)

rte_eal_params_enable/disable_auto_probe(params)

rte_eal_init_with_params(params)

The advantage of this is that we keep all structures internal and hidden,
and by providing parameter-specific APIs we can type-check parameters as
they are added, giving meaningful error messages. For example, we can check
the cpuset matches available CPUs on the system as the lcore is added, not
later at init time. I'm also thinking - and this is a subject for
discussion - that we can use the new API surface to try and simplify and
rationalize the list of args (so long as its well-documented). For example,
have "in-memory" mode on by default, and instead of giving a specific API
for it, we have functions to enable/disable multi-process. Have the
functions try and follow the intent of what the user might want, rather
than exposing the exact details of all the flags used to achieve the
result.

/Bruce
