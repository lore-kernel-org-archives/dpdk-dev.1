Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192C2606A329
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WY/XjuUd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C34D240288;
	Mon, 30 Nov 2026 10:14:55 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 29FCE40279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:14:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030094; x=1827566094;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=yIAa3Z7MwBiisfoKVAPdOZsKkHVwuFh4IbLC9iU1HL8=;
 b=WY/XjuUdq+GgKrwwJZ9CR431jaFJVr0ywYFi+OVPXJcfYp0wgdtEoiKD
 KnNeyM7wcEomwTRA+SVsOIoxGOch1UTZUixuFnm67owgXGfVpLte6XwM8
 ldUDSAxYQX93f7zdt1YU0yV4APtKIH5jSoZ4ofq7nl2rSTwrpLg9TE9sP
 EpaJB2IHFr4h2JD9AiTnnDivzf6jYqGKelNtXoPnYmGlxfjv/rQo1EIgx
 taK77FYl08uy0wbMmQABGxephl03cFH8NgDLAROP5h4ToKt0lwFWDypIA
 WYgKPOcuVJWfqmA8vPxBRcj8XKSXCsPe6cOenSvL3qP0Lr399tq5csH/J Q==;
X-CSE-ConnectionGUID: +9KNu4OhRIqHEEmgg5HzzA==
X-CSE-MsgGUID: tCSz/8O/TsSOgkZyKoHmHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4901916"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4901916"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:14:52 -0800
X-CSE-ConnectionGUID: Xekwk6Y4TSaQHAwkbh7yMA==
X-CSE-MsgGUID: IrGYZVJRT7KTFIkW34Tnvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12919022"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:14:52 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:14:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:14:51 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:14:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EIeVk9+2hXst//vDcgpg+lXsyQpmgHvwyOB8U90l2AT7Q+JCqZvLDOG/3R+XeUQbtcTEi5uLkdjaD2oItQ0pvP3sqE8nehZR0173yfnt98VS6mznVc9oSUP3i61yVQ4DQl7YL+SUSJOQKQ/CmRKKNsofvICMe+BUn0OaboQlqCNR/62g/V64B2WPrsZZnukA6W2JlnbYwll+cKI4ORLSxt70CFKIkAF5h+FqjuATp8hoK0+O+gEHnz10bRgSip6SUxXwUy3vlSEgtjcqZ0fsWkb1edsOt07IHLjdropJELmjI36w9X/Bc3TKyv9G8tNDAevGOwtMEi3GDKSCO5ffpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yIAa3Z7MwBiisfoKVAPdOZsKkHVwuFh4IbLC9iU1HL8=;
 b=IAN4sJyQyYqt5Jo/wVwK9SLFCcxLcTcYrQk1KIJ+PVNHFcyo1dyCgRFb+7CP0Y2QLBpvrJbfecOaZTUZ4dW+zYDXcNJgAz2XSuq+Iddj6g5A6EOSR8qkPSDUwPvkwbRPW/RTvbO76n+6oCIW3o2FfkPWBUtNY7IRI2dLz5iTh5J9NOcvjWLh5v6D+O4UJyg5LCWuhy2DLYxk6WcbUrYfCJNJ7sqWSQ1zeastYg5olFeZMaBq9OObMoLonez+D6XRj8ZgljqkyfUIgUDwPJfYPUnInZi/pZ910vdYOhw1JXQCwNZiZqyZD7lk+Z55nqbfVMFFayfHKZaOc0CmyWIMmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS3PR11MB9793.namprd11.prod.outlook.com (2603:10b6:8:363::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:14:49 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:14:49 +0000
Date: Mon, 30 Nov 2026 09:14:44 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>
Subject: Re: [PATCH 26/37] net/e1000: disable unreachable code check for base
 code
Message-ID: <aw0-hDfIdKEB4uME@bricha3-mobl1.ger.corp.intel.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-27-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002752.2342213-27-stephen@networkplumber.org>
X-ClientProxiedBy: DU2PR04CA0253.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::18) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS3PR11MB9793:EE_
X-MS-Office365-Filtering-Correlation-Id: a63a6299-7c15-458b-ff86-08df4ec2628e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: pq4oARzWcJDlS0gHpPtK47uvwOe2Wu/UH6AX6LRV0/8Vnb8yNKT631qigri6I1Pmo44K8/EMkAmGXX6VgE6Srph2uX43q2+nbV9Rf6KRP8mLUOHSn1LVxOYAWKjC/sL2vECMPUdXFaU87ent3ZGMP1BIeIsuyHZ1GhaLRqeFY/XvS8/2ox3mHF7VPPDUaqlUQ/eqBYAB9CuSdYM+E83UdgbPLaQ2VcaU+EjFwTDo3ywGm6rcL+CgxtP4BgWNzuT+VHVJJupFqE6+qQs6HU2arUQ7JkS2npSJm4DBcikpCbyMG4vxRAS7m/rq22nRxob0aH/Tw+usSGWqiH8b7zZ2GQ8ifq8LEcQLVUGIp9pgOW4MmoTDPPglm4sHQmmURs/SknKSMwmnobAeOTDX45skG8MWqYR5J9fJgq7xz8gtssA4cxGQxraeNV1OK4RGd4Sj27wVsXYq79HqaOMm6HQJNliDLVZRSmF14BImgl1G/RQikMq92LCXYJKBe2K/YCL72xyi5cWQmy4wpevAOObRlfTv7Mie3/J7YJgGnoiQ0itH907BrNqSkpxVsd/gVcNQy2Jx4nUU5JbqWKAA74s3FX79HA46Zfh8qcjUAuV6lU1lISyChRBIo2SAUL+5U/rkVjm+98Ij/GyqneBdRCjpmr0u/pzP5Raet+VOmgPvJYo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gIsBtgGPJSG+Kh5LbxEB5w8Vwlrkwlabjnvqg5lXUYDmJE17W5oX7/lDNd4M?=
 =?us-ascii?Q?XuVE4YSvYTzbZnNEBzXcVkVto5jL+ogLoQVEAKtY8DkXHhRTPaAfbMg3DZvK?=
 =?us-ascii?Q?ZB2m+CSVwuNRUzAzNGA4lLCGYICXlOB9Srz8lLtLjwf6+aZvaIpUvjwIDYro?=
 =?us-ascii?Q?Swcbp8Jv6XzdxxKCkpO5+9Hh0eVG7Ock4i/MP6FIsKlPe+72yc9M2uEmUtyO?=
 =?us-ascii?Q?UDJiu0FYFS4xKUz9vsMoSOc3mZYnQwuMikYaCdAvg4pj9t/OMMT3B+5cy3vM?=
 =?us-ascii?Q?yTgk17C+znnMINsrDgY9Vgb8WlC43MQIETv+B2TY/N6MaR+is7/dGdM6ouxw?=
 =?us-ascii?Q?i0BooA6Zyq3kN6cDwXX8DD4idAHhosUyKXptUMmjkPY4IVvGPRvUehnKl6AB?=
 =?us-ascii?Q?1tfbC7oPBfjQRJxLSuegKmD65pgubqV5qqPLt1+9YN2+bC3Ub2AAJdNKyyGq?=
 =?us-ascii?Q?g1QWTMRxY8a18wheMxr6Jbtvl5Xle/VHF+E9EFC0BSSYUkBctbt6AaFaTshF?=
 =?us-ascii?Q?RfUBWCvtGB3uV2z8Yzo71U7G43fTbxyKeymHZ+Lpc0gZB95/SeNSK7uVrmoF?=
 =?us-ascii?Q?h4dSJI0DtGL+HYQvWQZtXv1wtGNLik8QToACvYX1vZrwbaw2m7ZqrwIYRipo?=
 =?us-ascii?Q?y1z5/Osj1lHoqTSPerqbcy2KNqx9pv8xvr4IkLEKE0Sgk2IRTpShKapqCWrr?=
 =?us-ascii?Q?/hnaV/QqQKRevLVcd+jAsr7JRYsiEnXcA9m9mbi4DJkGQF07UJaSqjV3MfPQ?=
 =?us-ascii?Q?2HTifTwlLvtDA9QY362p9YGCeXMS3D2molX0e8xH0Il9eeVZfevLlg60qphV?=
 =?us-ascii?Q?4DoK3+zhVLlPYImRuTqIv+VRRZq0WT+48AZVw1HkoOcn1Tl4UZzfi6CC3jSn?=
 =?us-ascii?Q?P8RMrj+dgTNViDoTMxZ6Z67HKa+XJ5EynUkRoEk9Jbn/ayZ0K+T9b9ZXT3I2?=
 =?us-ascii?Q?3OEM9fyZfAgaQuWeizv6Zyccib8D0Xc6Wk608/0oi9IT73X9XV5ilzXE9bFt?=
 =?us-ascii?Q?3wBCgqzbR/MoJCLO55JCWXzurTGWhYKLPl1I8SwXVq6/56sp9/cM4v5++0p1?=
 =?us-ascii?Q?iJUJy+Kz3jBpvHs3Jehn0Nv0a8LSbJ1HPpoHTE4qcwN+L/GaC69ot/4Bztqu?=
 =?us-ascii?Q?db3jnmantj1nGjcNWlQJ+NAx9M578wMw/rp3hNXxfZcXSUsgbF3ydFqWr82J?=
 =?us-ascii?Q?/p2FgfiEHf46Ogrj6ERGm/3Jyz9sINCXqlqrlsTUoG9VDUf5F7Lu5+Re295R?=
 =?us-ascii?Q?xKg/g97HEYIV6vfUm4z8IcEIc1eJB0iY0UoORiMcuo2qXgUITh22zVizp+p3?=
 =?us-ascii?Q?zhV+/A3fA1jJtV1C6BH+nhd3IdT+NVRNUjFs8YHfQWzYJY941B2pql91P5I4?=
 =?us-ascii?Q?mdRVpUtcI1hLUp3X3esbw1dSm+zTLRDlF0e6u26WoPUuXNZBdOt/r/RmUMtt?=
 =?us-ascii?Q?NtTzv2COpxfZTn30fKFxWv64L0d7gcjS1IvP10kJSRJJb4dyhUu58suTGdCk?=
 =?us-ascii?Q?tJ5wq2z0UhQtKLp/erqpeEGzdOpST98KTBPBFmTu8ZbQRGYQszpaBU0vvt3m?=
 =?us-ascii?Q?0Ivqp5SJNh0d4vcFJqPZZLE5H0bdkunMHIYNR23mcUC73i3TlXiChZe8ziEz?=
 =?us-ascii?Q?T2XFFEJxH9Q0MXS1lh6OHSRxghXPqCvHbNPT+dvWazrayDBSPG3AN3Xg1VEe?=
 =?us-ascii?Q?WTnOYdJDjVjIc7qFKOmOdxU46DYVTmBAM0RJd4uc/nE/t1WjtTeh0ElFyDW9?=
 =?us-ascii?Q?6HhlhNf+0FEMV9XD2yOaROY0Td/xCAk=3D?=
X-Exchange-RoutingPolicyChecked: n8db9FzmpWQ2GjwI+5AojxbvfRCYidYzuzC6lnl3boqEIEfZmyGtV7CL9eR3f/Hr3YM1d409NiOmnbhxKtYeyQcytVTp+GIIGkzeA2ceWkRB5zMywUfop5/izku0sieo+Pus6c5J91KkGfifYXNlfP2wLjeejev4Cu7kPZSHRaQrXExOyEzXxYqprYlCDlagjlUZpvmumeq+DTuVw9/F3HDj5ewHrucFaGA4oap+J4YwQYJZg/iNlvyA5GGfaKyY78SwThw0yogQ2OAJarni19/VcX+p+byM3cqavfv3G2BHdKLDgmtZxFQnQw/4wa9PqvOCa0NXkaEz4nWUfeCh8g==
X-MS-Exchange-CrossTenant-Network-Message-Id: a63a6299-7c15-458b-ff86-08df4ec2628e
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:14:49.5079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LPKWgX23bExye6r+hTMLRhUH3ZAsVxM/7f6Gnbv/3dxWI7r4UYhHRgmIFD6xDnj/n3TW/MswSFpLloI1eFFlfgb+n+jix6i6BzK/De4AyPo=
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

On Sun, Nov 29, 2026 at 04:27:11PM -0800, Stephen Hemminger wrote:
> There is unreachable code in the base/ files imported from the
> vendor. Disable the check for the base code only, using
> base_cflags, so the driver's own sources are still checked.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  drivers/net/intel/e1000/meson.build | 3 +++
>  1 file changed, 3 insertions(+)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
