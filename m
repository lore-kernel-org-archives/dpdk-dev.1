Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75211606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J6sXJyxR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AF3FC402B2;
	Mon, 30 Nov 2026 18:54:17 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by mails.dpdk.org (Postfix) with ESMTPS id 2E4F54026E;
 Mon, 30 Nov 2026 18:54:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796061256; x=1827597256;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=NLPaqFP6XIsd9ewIavMJ0Hkq8G2hohycA8MIA9tNj3U=;
 b=J6sXJyxRmARnEf1LaruxCctygF7IsGbFmtpxe8wCqXdN7DGZdKJBrYob
 /U2or7Pbes1ixaDT2aNXgk7Co3c4UMApylujc2wCQn8lDixisS1KppL7H
 KBABCOxtRc5FY0JORW9W9gQYnmQC8czM3yG4ozRaeu4zEEWUKpY844c0R
 +XxTX/IcY15GmNoFzFQdYo/TiWwzfW/g6kMYx7VZAJ0kWwdfWsNRYYtjl
 WMxCuJzXpKKywumWyrMleRCSGkGKezx8/i5XQi7m8ixMMqWwjZy20jIZh
 Ak/+LQTMRctSdjmL7AGTUdtMtgx+vhL1QCj9MALO5EQ5gmcVcdKt0j3sG A==;
X-CSE-ConnectionGUID: TbeicMd0SQuqrBdizdscjQ==
X-CSE-MsgGUID: whrproBKS0CKIi6nOeuceA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4811911"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4811911"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:54:13 -0800
X-CSE-ConnectionGUID: uE9xpP5NRE6nCXF1CXG1kw==
X-CSE-MsgGUID: VhnQzFP+ThOHxM+oZPTkmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="15002618"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:54:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:54:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:54:12 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:54:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RsAOHqfWCMFPC9Mha3wJNKApFTtfCKclWHe7MzZ7J9bZA5K7KjPsWhuY8xOwhIA5GfMpnb3UFWJRXj7MHqd9eENMWKvjWEH0qjd+Aw54vVUIlK5LjNRhUGVOntRCsyeLdqPKfmnqj+27Kj8u93MRB8kJfBx4CERKrA7jYfWIayJCbyfoUPjVJVLL/Bs8SuZOQst3sao9mxylr7H+AI9ygw7kYu7Vu8tOfZD8nl5I86Uku4BwGXNNyKQpqOzJfwaJr6OEyzWAy0MC0x2YeIDaemoWrKAW3DUeFqIdjM7k72uS4LPTO926fUl1sakihTwKcJqEtGAWK/y7Y95F6+5BtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NLPaqFP6XIsd9ewIavMJ0Hkq8G2hohycA8MIA9tNj3U=;
 b=CWF74i/qgpi6BusrvV1u6nSdnvcUjTUujt0lc6d5EQo0igcJpVfLUmJPaHRowiXlf6wTJabDXYnaCqE787yKVFhDG9RYVLaNp0hXD6SZKWXSAveOARIzHW8tsO3ctg+RBWEUN7IZ3M6VmMQ7E1oA77qcqBxWkuQPzmoSpm5PoWv4G/iUFMhOGB2jPWC5hoYdU9vNapc6y4DN5liVlS4nj3scg1PhToh6HyZutgleLt36xVZz/keP3JdDv+8ZVWVmaczxZ1fKy0puBqXemZ15fi56xadCY+po1aIswKXpl4oSpDm+Aq4DCVWa6fAOriU1s/HFaLjRFjhDeqXCtiKIqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by LV8PR11MB8699.namprd11.prod.outlook.com (2603:10b6:408:1ff::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:54:07 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:54:07 +0000
Date: Mon, 30 Nov 2026 17:54:02 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 8/8] net/ixgbe: fix VF interrupt callback leak on close
Message-ID: <aw24OoGITeCUireD@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <835b4859952819ed3e4a4ab454aff5a40a2a6b1a.1795959868.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <835b4859952819ed3e4a4ab454aff5a40a2a6b1a.1795959868.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0081.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::6) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|LV8PR11MB8699:EE_
X-MS-Office365-Filtering-Correlation-Id: e8f50de4-ee72-43ca-7641-08df4f0aee2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10067099003|56012099006|11063799006|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261022113327099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: m1pWcT3xY0EFpkvA+5abGyIUok0p/nHPOyjIZdX6ymcyPVsAaPriFdajo4PsXgWcfpriYB6/dxWyMVaN7qGeAIzdkg5CwoFloGOX5bWowqrjPg4bKqCeC2y3tzmmlSh4az4n9aKudSSoDj4AJwUST6M1sebUdGhl4iNXSaeWWXe4jwlfkF2wc+IBz5/SyP4nCRigzV44IawnxRsWk1HJtzbLy0Agdj0SIal7PotesyJHi7mhP1nmPAlLToREQXpIdvGZgXHGyolslmeqWio3YbUZXBZY/Dbz7R2f4ytK7mmgqDd8brzNIPPNwXnYBZRkAn5XEmB9Qv3x8K1r1ifTms68QAef+PvB1fTjodBfQh2miRO6x5zhRT8IwsnJ5gFLZIx3iE0i2OQquVx2TUAjYkoQuQoAPvIU3WKSWS6o7sRSQRpzng2RxowEOEPWSfG5WjIh5vayQefJzRTxngj525Y+3Om0kFarl7ZhiNf8mnIiN3voXcd2Kf8SsuTQhEldMAtthKx/CGT5xYkZ9tmFpYrq6zXwbIBnQTucEVmlBn6Kv7bUzSje5XqIYSbTiz29ByIWtCv2u9aXwO6EWaVrFjPevVqawkoLxA/iZ21Jw+hXDo9O8NYF8oGSxiIwJQtqgjDcfwPldrkJDZ35KSItTRN6ELOapYM0fjy7S8TOsXU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022113327099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5DXR3rmPYfUEAgtr8lAdnyfhJRDGC65yskkh+GJB6vAWo8Z69kuRbwR9nhMz?=
 =?us-ascii?Q?4Oi1MNfmDunaYsoiOgJg27KZFk+B/Iv/ftwbQMiHTfPJczXnDXdC3NHZVVVb?=
 =?us-ascii?Q?/bBn9TxgiFvUgfanfWXnP/I6sWccPb/R0d2OwrOieQ+PFyjArwN0vjYE//B5?=
 =?us-ascii?Q?hrxrCcHT8R1X1JFmgCreJFySF4wBJ9ssaY5eubGKNNk0CoTtTWuIHi2cfDun?=
 =?us-ascii?Q?ldHqPDZqF4PFW+vZYiCu11CWYwEUnXo34ZtQCelqbW5Nx9Fn8oI5ctpJOl7T?=
 =?us-ascii?Q?VvOHpeb9AqgaskcaMvgr7iaWl+Efc/U33IxFGHEYFWRWE0/SIhob4xq3zo/U?=
 =?us-ascii?Q?iB3gGqEcLbu6MeOnkkTU4F+zgSXfXyZvB2yQ/sP5WnodFoG3//dBIeBhQv0h?=
 =?us-ascii?Q?7BlAxkCIvJ77d8rPy1ojvah0kP9WxiAEXYFsqWSccU++hve/hKF8p89xjDAe?=
 =?us-ascii?Q?SB9nECq6x334FiWpstZLjw5ufCbKKn5JJidXhArQ529dAdL2sXsTAJIbFVEu?=
 =?us-ascii?Q?CVwT7mzy29S3hfqqyb+sv9K2z1IIN8vr74SzWj29UOTBNfu1qdEBCI373ZP7?=
 =?us-ascii?Q?JvDZ745hebzEAxCKD5buwPWn80CddCRoZj6mzV/DaCYfRDHmnGr+podV+hwc?=
 =?us-ascii?Q?sXk8ZKgi9xIsQzPkOhmL3ppND2DsINOy977x3DglEiFJmbvJB2nfacdWbV9A?=
 =?us-ascii?Q?DO7BS6qT/zcsW3FeRI+zMSOWE96+Eh6Z0nhhfnNa9NQaaTyq6la32O2laio2?=
 =?us-ascii?Q?y0wyHK2FGxyJwolt8R75CFLP+nvNIqSwbnqC8/mpnBiN3TqB1H7+SwRHJhUT?=
 =?us-ascii?Q?ThGyg+/BGSFBIz9JjXM7vkNIm4FlN9G0CUqvXCMVTRBX6hqGS5cP7J4hdm4P?=
 =?us-ascii?Q?kB64uZkNfFFGyL0u7yCBYGbCq84WI0AV1MsZfGG5o0gbksu1/VIw2xOLjmqL?=
 =?us-ascii?Q?BLstaV72evHHdHjdy8S5FjwSiAGr6EvqxmGfnX3f8CWdn/VU3de1OSK4WeUl?=
 =?us-ascii?Q?M9vSVVR2z59NVeF8B8rY3jAxvNkZT/ha7dYP3BKM2EhUUh5GKpx9yxf1/cOu?=
 =?us-ascii?Q?fs0pIlXCoBrBV7EeibOhWLymRTIb3U34/J6LeS4qZ8iJaPmPpldB/H8WQxG8?=
 =?us-ascii?Q?4jgTWTFa4tus8Q3EvqUFWjt3UI8xhDn6uYfvuOIzZ3Z5SJ81ZSW0fxhzMMro?=
 =?us-ascii?Q?TEobky5g3HLKuqiNGoVlnXG/Dzk8ZyXGwEjnkI3fnvcmlqFvFzaFeaYn9bQQ?=
 =?us-ascii?Q?nNaETGOgUxEZ47ViE2udwkps0I9VcYINJzcB5XXXzz8kqMIjIbocXVdv6s3y?=
 =?us-ascii?Q?yZRq+aebF5iIkiqL/96HaLKy53QpWWpuP8I2zDZNC8TVeHmzdgq30VL65aDL?=
 =?us-ascii?Q?IQljnB+iEhZ7nbYymJGjNrKBqi9KV9f56iBan+s3s7XPxQtmOzPvfHPYkLXd?=
 =?us-ascii?Q?IpIqLz9afWxJRZfKmpzEtt+4MU2AWMYUSSKTqJnpbWKhaz4j2Qgj85PQZZnF?=
 =?us-ascii?Q?v/o0cJ1F0Y/WMbl3RaFX77kcT7AxUJwAFieg4yKVe563gEv/rK9CaXgNpi1H?=
 =?us-ascii?Q?cQmNNwAM4yLnTT+q/CMfYsSGAUkoT3gI4HAQx6ZcFI0QFfikL5yBwj6I4DqQ?=
 =?us-ascii?Q?rYcsGXZAqF4DSJzGCmSv5a/mWOyziLKxrQpzssaFItKzls9z/2aRWGKc3O2B?=
 =?us-ascii?Q?AbrPUu5pGzgRL0xIJY9VgQayGlDcrFl5MLXBspyfwCFeHDz9DoNkkJHf8Uul?=
 =?us-ascii?Q?1ED1IKiOz0T9W1+iF6yHYMPnd3JiFYI=3D?=
X-Exchange-RoutingPolicyChecked: lsHfijqB3gCnSL1XMXQ/LITgqrAaW5lpooO7lGBknPP8HJ3OOPItnTaUEyGLgZIYLoWetcj+3btBL6x6a6ZKrV4gsyc3y4TsoaiVtqMZlQCG88fP+flIcvvn/tIgPQlVxJ1hmPO9rz8OD0w9fdhgPiqqRIBXoJCFmwpC61fk5YEUilvzeP3mm4Cq/eqXV2o2CrzV0lZcykVUogTUPXB9ODS2cinPxJ4SBcEZpHWTtrAe6DVI2GLZhZpKdof4mdb11Wjl61cIKdtR/lwpVC51HxqFvWcxhTWZi4W1S1SNOOd9ruu2SXH6RxLEhAdEaSclzGEnQJGEQ8dDlou/Fytovg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e8f50de4-ee72-43ca-7641-08df4f0aee2a
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:54:07.5190 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mFjJPt16Vhz+24ndIO3W04Y5L5vAAlzYayemJUSl2kn4A7b+TTyH7pW3RiAAEpc+AHLXEA3okc67zHBzjENZ5X4xrslbaImbCgqsRNkHjcU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8699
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

On Sun, Nov 29, 2026 at 01:53:13PM +0000, Anurag Mandal wrote:
> ixgbevf_dev_close() unregisters its interrupt callback only once. If the
> callback is running at that time, rte_intr_callback_unregister() returns
> -EAGAIN and the callback stays registered: its allocation is leaked, it
> keeps a pointer to the closed device, and a reset registers a second one.
> The PF close already retries in that case.
> 
> Wait for the running callback to complete before unregistering.  When
> close is called from the callback itself, like by an application
> resetting the port on RTE_ETH_EVENT_INTR_RESET, waiting would never end,
> so defer the removal until the callback returns instead.
> 
> Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link
> up/down") Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com> ---
> drivers/net/intel/ixgbe/ixgbe_ethdev.c | 12 ++++++++++-- 1 file changed,
> 10 insertions(+), 2 deletions(-)
> 
Some AI feedback worth considering on this patch too.

deferred unregister does not make close from inside the callback safe. The
new ixgbe_ethdev.c:5648 defers removal of the callback registration, not
release of the ethdev. If an application closes a stopped VF from its reset
callback, ethdev frees dev_private before control returns to the
ixgbe_ethdev.c:7765. That code then executes intr->flags &=
~IXGBE_FLAG_MAILBOX; through the freed pointer and calls
ixgbevf_intr_enable(dev). This lifetime hazard predates the patch, but the
new self-callback branch does not resolve it. I would hold this commit
until the notification is delivered without subsequent handler access to
the device, or teardown itself is deferred until the handler returns. Test
close from the callback as well as reset: only close releases the port.
