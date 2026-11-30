Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB111606A333
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTj85HH/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F056740279;
	Mon, 30 Nov 2026 18:30:37 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by mails.dpdk.org (Postfix) with ESMTPS id ECC3B4026E;
 Mon, 30 Nov 2026 18:30:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796059836; x=1827595836;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=itjaquLzz+edRIzWBXge2Lp1nDoxPIrAejKU2csQ31o=;
 b=WTj85HH/QF9i6b6pBFgej9zllL0JINqXWe93TxqpcVptfxgoinhXDali
 8V5MrtKU2xR28vcF9LaYpqtkyP20BqIJASoV/jCDQkZ9IrSTMEsYWhkki
 BhKYoCGvc38wBs2mz+EXmo2GjApmcgzdIkdA9SbuNAXu96sx6iUyea3+o
 4DUbEoVSIFIQQVyw6vLcYV3Z189NblL4MIlJ0WTVkao1S3NJwnRwe+58t
 sduuHBnrAlhB5x2o/U3EnzCjwQcwu+17TklNobjmh3pXb1jaEZwLJahPX
 ZAeo8brgIIHwQd1O7lgiQsOnxwyzf2gwawAKXaWcz2BnGEBKlv3obuvmg Q==;
X-CSE-ConnectionGUID: JD7BRXnnSCKYXYuxkZBuEw==
X-CSE-MsgGUID: umrHuhU/SFOM6C1xDrXZlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4808062"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4808062"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:30:33 -0800
X-CSE-ConnectionGUID: vxbMmq1hTsOuviaAhaLZlA==
X-CSE-MsgGUID: xJxlGlQwSeqi0tq8F0vd9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="14756284"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:30:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:30:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:30:32 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.4) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:30:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mEJa3N/0GHJvm58TmmL5w154GbwGjytlPvdfKsQDOxbUcMu9UfU9MoBbt/clkYEfgOhEIETo+pxyV+39pBxCtkB7Lxd+1osJApF8XYPnzAWUptYZ+0fdPcabcylpt2B+sBeL1L8uH8sj/bRl8dfhY5Y4Z/Fx3agkJQBL8SrUipwMJtHXATgWHHWZuCEvQTOhIxtzdjkTb1yJEEsUf7d9UEP9cf3+j7J7o6lisZNWybpkhlsOYLAybyYdKOgGUa4cnTkZN2TpHJbepeqwogdjF9hTtlh+ce3nh2kmL9/nlXZuxdUnLlfi3ROI87w1WIZlRFggGzqMlZ+XvrcTu2KeqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=itjaquLzz+edRIzWBXge2Lp1nDoxPIrAejKU2csQ31o=;
 b=sOzRDMGQZ522942aLK+4faze48A19vb5HPIr/c5S5Yp6+6Bx7BpXEPAyc0wdOYYR7COHiggWTMH6B0bw0AHjtyhP6c8jZRMRkA+CuRk7PE0eprOsTSqr5wbOZf04mq56f9+DCzR3F0Du+KxhIdo1oVb2xcoW0JRlkzNiUHgF/tobOxteiQlxODqkRNnGTMc+a30fJfEHJ3ABC9DE4HCc638urZiB5AQf9+2FFvaUlzOBxgHXFlPGa5irDtp06El3hELP++WZ8nsBE9qFhwUkhmySecAC4KGeBBXFzPuL2up/3AnvsObGeReHPDjakoB2XbK+F5yvftpTqqDu7z/OGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SJ5PPF12B0A4A9B.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::811) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:30:24 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:30:22 +0000
Date: Mon, 30 Nov 2026 17:30:17 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 2/8] net/ixgbe: fix Tx queue leak on ring allocation
 failure
Message-ID: <aw2yqcqooFBAgWJZ@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <642ed0c6fa255d67fbbaa5990f4d847017bbe72f.1795959867.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <642ed0c6fa255d67fbbaa5990f4d847017bbe72f.1795959867.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU6P191CA0026.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53f::17) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SJ5PPF12B0A4A9B:EE_
X-MS-Office365-Filtering-Correlation-Id: b34be385-21f9-4741-e91f-08df4f079cc4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: JMXJRi54Ytgzpnqq5isKYgLMlNDruOU+tQnplLTk24jw9hlzqe2klI6l9b8QCczclT6n26+2sVGr9LjB8N4FC6g0Kf5a4qglKDCSM8cPX8nP0nsebtN7XAs3bPwZcylVSd2GT8FMpeAIHLI7LL0xR5+u4chrWnZML/km2qHflSsqzWkau8q39uHGQeynef01gaSZx0MdppM64UD5pXDKuUHcVoMPjRrqXMXr1CvuJubO88s2YHO2PKJAaUFdYFkSYzPUPIJBViTGTMr6P7Zvh6Fv72wJW032OxgUeKBoaLPdBWxRcR9Prd9tnupcUhiTfAJU3BQTNMM48HDL9zfWjWKDqwXvzwVNdQQ8My9r3q4NZwdJWM9Dqk2s/dHvybE3H+f1d0O13wIN4tURssz78i3wABYaFOB6gbXlf7SFXvktLZI6t3++BFnaR7ucnwmzia+kISPEAQZwN91+AqWISwIa6gyclpDtPAnmrVRZ2zjVv3keY+zsKeVJDcfV/l0en9Hm7XUpQWbFnDEhl0VrPEil+SNrtIhVRTwpmruYXRulcVmn2vyxa4rRDdFnzon+Eoshi3zZ1+kRr15aTVSJQwdGcbveAZY5fXjnhEQWtzK36vhqV0k12a+3GMnQYtevfh1r1p5dVXB0KKPTZgVyf4Mq+UrViFvzKXkpDv0OT1s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wagepFL22ITTZ0OowlwCjlXX2FUOoZLr+v6t3ZFHT2GS1Bk6vdpFDFU411hG?=
 =?us-ascii?Q?inQ2H3lhE3kEj9fjVL4QuhNPPUMtstrg0TZfvda3Oja/A5qyrctUg+vBa6pp?=
 =?us-ascii?Q?5puuGfQNavTTFAwohdDbxAKB1/8qtCd/W5cLBRLV1g7/bwzlLYO9dg5MPYhb?=
 =?us-ascii?Q?XnvrG0LgmnX8CmH2zxf/5uv/BCxX8jjMvc7+efWwuCxh4Ch7rBJBTn1EwfKc?=
 =?us-ascii?Q?sfzCduMHR7TWCSNIDAyh4QR4vq/Bm48hZUJ1c05AVMR1s/C95CQUBR0RD9Od?=
 =?us-ascii?Q?dYacdUdLAzaZK5fw6fKnmFLTDI86p0XOc7s+0wmw4sNqIFQClHFg62V7sMip?=
 =?us-ascii?Q?Nx05h7sKjb3/YvA3C2+Nu0JAN23KV1LGkkdgHaeShrTiLVqEzGN5oI1Sw7eR?=
 =?us-ascii?Q?Ji4aj1mXEmRYNIDmJP57Iilq5naiVvlxNbqpYbweCEpX6gbTFKG58xaVN8fr?=
 =?us-ascii?Q?ec/hDA9UHfMA7I/p+UN5xQWzj+B5fJAibcgHhMbxAzcM/IVbXNEZKSpv3D4F?=
 =?us-ascii?Q?M3uDZdKuOrIYaGh9B1F5sAMcC9Hf2A2imxee6OgVYJ6ovPcdL7qu3t9WEzPO?=
 =?us-ascii?Q?YNV/qjyre/TFK753GA6ZwSQ3imbTF6d76xZFyGbhIgiUpAxI7hEK8nxHSzB/?=
 =?us-ascii?Q?aDcyjUCTCkECPQCvaPxI3xFOMsbt+JeP194/qzRXEuY+WK0iJzB+MLoqBbko?=
 =?us-ascii?Q?FsIUbMwctq6EMOF3e3bJz56bsKB9obWM+prEBibV9Cq70vH8CODekSwh3d4p?=
 =?us-ascii?Q?lhtsYLPPBKT4hBRd/7TEGghbGOzowAcOE9N/AK8gne4g90aMhs8Jub1t9MCU?=
 =?us-ascii?Q?+5Nl9ncHxFth8Ei+EXXYoQs9fCpkOnHrcWAw4W6dzyb10rMeDGJttUDTohxo?=
 =?us-ascii?Q?qEra6KXpIEc5vGol70frsK7SX2zglGTgDV9bd+tGtCB4UB+Qigk2IoOf9biy?=
 =?us-ascii?Q?r68Aey9AMIIV8Y2RuCeq7Wr4Q9kVacb9CdY8+FhWDkZPSSIdYLi7hBgI6clJ?=
 =?us-ascii?Q?FrMI34psRG/KoLXyPPsL3g8KKsuGwWMOBaq1P0Mspf0F8e7b2UInGLujrl//?=
 =?us-ascii?Q?wKHxGouM1pO3WuwzxtO2j0JqSNJog33XXq6piBrF9bdixknTue47cV7BcE9l?=
 =?us-ascii?Q?mpkSJmh2DvSdZcrnRkcO5u09asWAwF17a6uRAe8sLlacg3YjC4BfuYcemRjd?=
 =?us-ascii?Q?7uVfx4oruFEu08Ew9bvVb8LKjnrk24x0ZqYWHJYqKp/iCy8DdDfN1uBlmCCv?=
 =?us-ascii?Q?m1zvGKJSBf92vTteMNUes133k/dI5q3wUpGxid7LBxsvV6kyvbi8f3nS6G5t?=
 =?us-ascii?Q?/w560DHCDMXmJNRmEwN1s1shyeeEJ7Kk7zg/uBDysbAc7gmb1IzUgW4d8BLh?=
 =?us-ascii?Q?gbfGawl7WGKLP4H4lxhYaaDC7uKg8ELhJ3KiDWm9iKjiajbVONLkPrTXtTWJ?=
 =?us-ascii?Q?gpPVpC3ddkrR2LEVzL78fH3yWDndScKSxpXrjv8YD1oc0JKCH5gS7YJYohuO?=
 =?us-ascii?Q?kGDlcAMdLrO3icZv4UsAcBS0S4XVbnFNZWxBaWbmzU3dzdO7jYfn+IZo5W1n?=
 =?us-ascii?Q?5FqvYNw/JdVVKZNXlwsEGiGTb2Nn3CkgtGyBwRpnXQZWzB/QR9UfO7B7iT24?=
 =?us-ascii?Q?v5x/czbmQf85zVVBcZxP01LVtChd7BqHyugnUiheJM4OaydHNHhJyaO4RRy6?=
 =?us-ascii?Q?9/IKkzVbjm6KoyujS6hWHTGAqORlS79CXEGOA6rTTYnX6cgpoApqeVMmku1A?=
 =?us-ascii?Q?tDU4YXYVZfLY1Kgfn65ADYu7rOhTQ6k=3D?=
X-Exchange-RoutingPolicyChecked: oqnZP9kC8tH0LEmj0QDB93kabKkrhD4x5+EnuAK7LBcLfi5FEBJ9FDpmFU79SJ6Xzjw6QM9NYz7shPzJTq9PWZznAseZ7lW42mhB4dv5tg3rAWs3s7RwdunTuQTVvhOeCfhNlv9uno0I8/DzwqAzTJgW3UWL/LMZtKMIUd9eV9KhMFoE2qCrQcRROzWBh+lDh+ZYXFR2cd3j8s8bcxB3TtEfX/vQvwk6jU94D2dLe/4kO0vOtb0r6S41RkHgQpY48slVOxDwWymKgC/wJYW5+5Qbd6P+ffKh0O1f9VR+a0APX6z6sbtmiT2hlBL7Tzm6bqe9B3t9fWTSpWzcHUWAxA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b34be385-21f9-4741-e91f-08df4f079cc4
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:30:22.5017 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n5HhAAIatIw6Ak2m1ol9dNOj9SerWO9JjzPbhvLx9ayAk3ZEBjmNU1OC2B7FTk/Nj2Kh7NpvN5+paixN7Y3LjVuRlly3j13o4WcCHnrqJHk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF12B0A4A9B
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

On Sun, Nov 29, 2026 at 01:53:07PM +0000, Anurag Mandal wrote:
> When the descriptor ring memzone cannot be reserved in
> ixgbe_dev_tx_queue_setup(), the queue is released with
> ixgbe_tx_queue_release().
> That function does nothing while txq->ops is NULL, and
> ops is only set after the memzone reservation, so the
> queue structure is leaked.
> 
> Free the queue structure directly on that error path.
> 
> Fixes: 429c6d86b371 ("ixgbe: prepare for vector pmd")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_rxtx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
