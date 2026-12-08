Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79DF606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HYoFjn45
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C8488406A2;
	Tue,  8 Dec 2026 17:00:43 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 96E42402ED;
 Tue,  8 Dec 2026 17:00:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796745642; x=1828281642;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=DdPGKZqhXzhw+tnhanRUqtLbeEg4Hec50SOEv36KzXA=;
 b=HYoFjn45O/oVQ5LAw1pl/mydmK3UupGqkwTcfy7SXL+XGBv6E9JqiPbr
 lhzy2pX2W8fVfrzHgiKeo/egjLojlq1Nb/Dj6e/d0ygo8YaXJVVxEwJGu
 ppiT3Yfab8pDKbYXi59aQMP7GMxiDE9sysr3jBC2KA37XMJGztVP8yqy1
 uNdZinH1F8oj68Q4QCasBNy6FxdD9hLWS9gPUESDmM2wKS3+ShlJLSbH1
 WfohdIv7sCXUtse7Q/cLHhsAEAgYk/QoOEZf2CccMnk9yMwCEZx3hLwG9
 OIKMFjQReQFXKz0oIPBdj3IsFGnSjM428iM6td0iyGlI/Y6nuuoU/AqAP g==;
X-CSE-ConnectionGUID: q5TCAQznRwiztXMm1C/K+Q==
X-CSE-MsgGUID: SkoC5S1uRD+NhL3LS5yhVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5591939"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5591939"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:00:39 -0800
X-CSE-ConnectionGUID: CJZQVtA9Tf+jtEeAqwivjw==
X-CSE-MsgGUID: sZddJGW/QKKCSC9khATheQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14895048"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:00:38 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:00:38 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:00:38 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.54) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:00:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PyvP6g01Z9J/Fi0EjAgCVuBI1hCoes/RXfiIN0LE5UxNrfH5k1bcezwgXxWHjJYi0U92U4P9QIZJoFrR9zZAmizqsppL7T8Qs5Zhjy4gXFydupRe6OzWF2lee7n0nxwAK9nIRvrF5m4O/drgYjw8hFY25JjTjAS7kGgIOwsXdj9wMOL4FWjDHGdM1w6DzT/qnUeqR/iVu56/0f7LZ35vguNEaIHxZEANzF5CQ1zfQ4+BOwmBrvcjNSf7hNs+BXFCtdDabD5CQrMFqmGiqJoQF1EiTR25PR/i8pNEvpAXt344S8GLLJe1/OIl+zUayLCzxRyTpmY+4wmUZtSaWlzHTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DdPGKZqhXzhw+tnhanRUqtLbeEg4Hec50SOEv36KzXA=;
 b=MOG5kFgkvx6nAHKMKxaIo0JipNlOM/5dBcN29p4iW0sMOfFUEEccsmA73FcxOoJ3R5wZblhgvv2k6xSvF+w9pL5IkVS4yVTV3XdoURSf89b0fCsvvYwE+2Vu6/LrUSNIiaNrLwHtVrpX02JZJMCjdali4O5wrsV4YEFYaYQjxfZdWVNZSK+2egMZR/0TIUE0Wcdw/VxCjXqFAUc4ZmQyPJtuRH1uf3QWl1Do3IBoy0bJguvgobvvQJRauGTaLYH6+XkFZ8b6qw2dyYVQkP8y9buEx27XG7tgkUwfz+XK5JI+BlolMV/8i1bcoXplY2I/oaqPomN6kQD1zyT11K3KbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DM4PR11MB6213.namprd11.prod.outlook.com (2603:10b6:8:ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:00:33 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:00:33 +0000
Date: Tue, 8 Dec 2026 16:00:27 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH v2 5/9] net/ixgbe: fix VF representor port leak
Message-ID: <axgpmyfX1br-muLx@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796122038.git.anurag.mandal@intel.com>
 <355c52420650b6003c9c7a82b53664d231f2c75c.1796122038.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <355c52420650b6003c9c7a82b53664d231f2c75c.1796122038.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0277.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::21) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DM4PR11MB6213:EE_
X-MS-Office365-Filtering-Correlation-Id: d7d4d557-3d91-457e-1ca8-08df554463a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021123027099003|261022113327099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: ONJl5ZceqCaV70IG4MZI3d6FpmpU/8hK8Sv0LNqvPcgr//xrvJmKV12q3iw7f2ckjR1SUJtapuogqt8GJL/DBDy6Mu4/0Q31doOcg2GXXdLcMgiZK36Knl6yXvS4KBQqkIQ5HRVUKalDKjTpGTUC9p2zhkZlIscltUEniaZ7TKpo3vMAJ5E8mJzznNY/sbwJ6wM1WeHaPw3kxfac96PKU42otgjecB+25NJR5YjqOTqMR+veBvqoqIQ2dvsLnsnQlAjboFbxAUTvXtwUXNEQHHytuaegvA4RPfEbUmFEEZxeht8PkLcaS0X4nUXUfzrgwLLcZgz4TmBPGnf2dLc1pM0t72LjZLAMR7qSLZ0h4LV9YKGKNmyBpIRLp80Fjzakjl7Nza2qLkOgEiTH7wLjGEJEbKaY7l7uUGWs17mx9gONPt17YYKX916ucnZw1FZjOhe9jdcmitHPo7Ty+3KJDQfBSXif8xp1THw3W/6H1yHNP7TwxJSKwJCgOeHTpWxfLpIPzZJkt+tUowi8q3EA+yv4ZWRG3eFrSPOuRS3+3z576W7txCNWWvD5E7ElN3ckOWPuFLqNz6x3INscElDb0ylxmRaU/JAlp6HzwmwCP/7DDPhDyXokcfObfgAIsbZ/GALjLHpkLcsOxkkEZWsXFS60Hq+WxP9Rvvv0RR+bRus=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261022113327099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RohkoFq+AUM3qWex8Pepk1EswQTPKJbK9weIXbN4kn9Ga107AVP5yXXJZThb?=
 =?us-ascii?Q?JbTgKv3EHiaoZHlSFpIeyzznUqYIVeVH2Mu3xGEc1hzxOmTsdYUxwrS95oMi?=
 =?us-ascii?Q?6HQoUcvI51Byz3l364UYFzjjxZa2OnuEoVvEHgmCKVRkkisZNMo9MZsdmUGi?=
 =?us-ascii?Q?vMSYEKVIXSfKrQ2v5bSDmXt88FfHAXWSuxNF1Wq00Wp8Efq6oHy8KlP4pXto?=
 =?us-ascii?Q?xdYOi42T2+mvze0qjEw99p11KlgWfx1dpuszuTX7oOZZT5k7lUdoyCRG3YhV?=
 =?us-ascii?Q?eg5ThfB6nOsLQwtqaBI9+2nHdc4/Mu9XN7MsZdV9IKYxSrWTjvjGOQcOk51a?=
 =?us-ascii?Q?YbO65aW5wsKG+UbkmGfsEAxHiYzAlGYPSsuok/96zWYjgDGYorxC3wQtFzAx?=
 =?us-ascii?Q?iotAD5o/0Lu4de6RxmMfeurt37GLogXvgIpvcU2VYDa8HlnB6xEW2NA0x+Jp?=
 =?us-ascii?Q?rnBAhoq+FIvJHkWyR/MXNqotI1OTGRxGtSQ7+B3V/zQqs/ZOevQe+j6MSyW2?=
 =?us-ascii?Q?GeON8IstP9VYR7DPQpvxKtR4EZoUnc2JvSZBy4Dq1PWlxEs7GqX8ywpLM6j1?=
 =?us-ascii?Q?PreBxCO2eaYafWqyDd7ziaEyCRdEvRIyyie7t66Tm180/XrP2FkH8an1BYAc?=
 =?us-ascii?Q?T7Bk4a5W+4hUL74ihdkATZm/mc1PqmQr8j0TqHhMvDAct7en2I+sg/swPVkA?=
 =?us-ascii?Q?kN57XZq5opvFHmhdcxpbatqvcCNG5FgtP5M2MpMgZE/IaNf5wXIQN73W4HKX?=
 =?us-ascii?Q?jy0ImF7SaZvXjJ6YFu6nxR4e+6KrXO9WMNZyvCBD7BH5bNV6udYk/65RgB33?=
 =?us-ascii?Q?XJfLZUdEDLYq4Ke2UU47WS5o57b1u9S17WxJvkLNzxcANLPtY3IwB+7hckib?=
 =?us-ascii?Q?zVBD3B07/2aLP9Wj/ai5doneOcPpaktiXYlg2GvW40iVugyfoNafhE+d3rGF?=
 =?us-ascii?Q?qV96p20Ao1t33Idv0OPP4DAJJb1ELYv8PGaE/e2ev0aYmVakjvHMbrB/mzdP?=
 =?us-ascii?Q?JiNn/7Ip95yshYaiD/Q0NB10CZbkYbAq9vlrO0PyLYu7bSYgx/eRL0LfWvAG?=
 =?us-ascii?Q?dUuTXUMXUvEivUBr4LVfb6WGb7XQKYj7USJjS2By5i0MCBiLikBANNxyAB2I?=
 =?us-ascii?Q?ywGAO5W9q7jCpdt5OCFbY8ncN6/1zHkvGBu/VATeN3fQO0QnCoDIKGbGNRLC?=
 =?us-ascii?Q?rUuGt86RHdB//VZ50qHgwVhyZyzCzT0TWwJ5zR+pHnV1AJfliaX+huhzfNLY?=
 =?us-ascii?Q?R780eT+rBOolu6+hnqucwidOKRAzq9bbJA/ouqy132JFuxlCaFjzqGQD+SXt?=
 =?us-ascii?Q?NhsSnslgSJILRV1Agq7bVFkis77YeeE+1G6ioKSrJiMAoksGX14VQi3qz5ga?=
 =?us-ascii?Q?bILfPK6zRPma4qc7sxrHyYXuyAh7PbITh72cu1xSmgqdOh+0LXSVLxKR6Rv7?=
 =?us-ascii?Q?EOJVivKTV9wtPFAVjy4SmUpLlCgDYU+tWhofY0wQ+cPBxOIFigUtjVIgHy/b?=
 =?us-ascii?Q?ZgD2NZumzDmcvo2h2WD0hdsqzYw2IefdlGDMF6zxgdDOLL8nkCl+2P7ePDWm?=
 =?us-ascii?Q?mtRbDPfOJ2MAVwOEiLE71ggFwdRgetXeFyk1kSLOUrGArdPfu4x0MGa6Y629?=
 =?us-ascii?Q?JJBdfM1PG/DIMc4ZYWqpl02mnOQMomffLjWhk9hJgtP0/9hNXUwM+Xhle5xv?=
 =?us-ascii?Q?dgBApYhb5CijA0FRqZAFVosla/jWbm60l3JRt/xXhE/w4BlA8piCwvf0Ui1s?=
 =?us-ascii?Q?f3TGTRgd7PiW4Izh8B9erir1HKV6UsY=3D?=
X-Exchange-RoutingPolicyChecked: nWEY/QuWKdaNtQIvByPlD71gfOQhcZm4lflMi5wkTuRZpdHu6srkl9f0jHEJg7skHHQs/i5f8LkldD4aQGTIFJtoVzH+pQURxWnFaCULKdTAymso0mV/64sAQduy1owC8Xf0R49l+6396aU6uu8bFk96QiRA2Zw1PL9BTBs45KdVb4t/615JiswxeFbCNDxQVb9sTl38flqz1J8dbtG2gFNYD4cNvG8DXZwRLSypiKvjdzOpA4ud2JxeeuC/QLU0cewr2JnElSxZP/R7LZPe1mYdwICbZCs++kopj3HtKFiqQZjOT7We3E81Get8pBFltv2RyXH2aftTaYpEyboasA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d7d4d557-3d91-457e-1ca8-08df554463a1
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:00:32.9676 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7FFJFys0R0iHGwHHZMnY2cdR5RKErLT7eGgK7lp4FmhNYz47vJ4OkEK2Ih4X+ICDoT+UXScTfMXU4EB19xNI87R8XBeHTMiDtDVpL3cGMFg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6213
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

On Tue, Dec 01, 2026 at 10:55:16AM +0000, Anurag Mandal wrote:
> VF representor ports are never released.
> 
> They have no close callback, so rte_eth_dev_close()
> returns -ENOTSUP before releasing the port.
> On device removal, eth_ixgbe_pci_remove() looks up
> the port by the PCI device name, which always finds
> the PF, so the representor branch is dead code.
> Each representor leaks its port and private data,
> and its MAC address pointer is left pointing into the
> per-VF data of the PF, which is freed when the PF is
> closed.
> 
> Add a close callback for representors, and release
> them before the PF on device removal, failing the
> removal if one cannot be released so the PF is not
> removed underneath it.
> As close may also be called from a secondary process,
> only clear the shared MAC address pointer in the primary.
> 
> Fixes: cf80ba6e2038 ("net/ixgbe: add support for representor ports")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c        | 24 ++++++++++++-------
>  .../net/intel/ixgbe/ixgbe_vf_representor.c    |  5 +++-
>  2 files changed, 19 insertions(+), 10 deletions(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
