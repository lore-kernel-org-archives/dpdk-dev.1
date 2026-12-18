Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1381606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 14:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kdPt2cCL
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 40C374062C;
	Fri, 18 Dec 2026 15:36:02 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by mails.dpdk.org (Postfix) with ESMTPS id EAF624060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 15:35:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797604560; x=1829140560;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=1DXkV0CN5WnrBQtsam9aUJgpYxDCf62IdpjXAYofqpc=;
 b=kdPt2cCLDMSuMujfQjvJV+/0nJo2+GbcFBQBBSomdFYFT1mGA5chj05g
 sspVWYLmaYp/3x5Wz6Clp/YWuFCrkZyAwUtkLeNyHm4Q0u/QjasxlD5sP
 QXVVMlgJvF3+LDrGleZOY8V0ItUNx3Y4zweRXe92ZRwDtU9xqCFQLlV0g
 2GL1bSntusuFlWBpvZtK4wG8aFDrme0jHBUGQW5JWYKE5/NWeFWP3Fvo3
 OSS6jja8nIVeEKbMvjyuz8bUNoR11KHjReR1tI4qnZJqwBzJQ8I8knBUT
 za3OYBk91rG495FJgAnp88k9DrC57MX60b1RKv6EwosH0eTIP5qv+WYf+ w==;
X-CSE-ConnectionGUID: FCPNJVDdT9areLSZnugn3w==
X-CSE-MsgGUID: IIcujkd/QbiO6UlSaYx+1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6723578"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6723578"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:35:58 -0800
X-CSE-ConnectionGUID: 0ewtPtMNTPyObQa3FhJxig==
X-CSE-MsgGUID: 87uhSt/dQ0eaIsEIh57oUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18108674"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:35:58 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:35:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 06:35:57 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.32) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:35:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mivr/zuerEAUsUwCsNdu7t29xKoyVbfOSWyzc3AcOAutS4oAAmENqQr/ZZaTvzFDujg1aIlhwcosVSwuuinDMSpHV+4/vGF3uWeFNXXtCYDlTkGZttX3lCKBHv8C53jitr6EVvUr1SNP3wXSAibNu/YnnNVb1Zt5VJotHzjEym4fnWIF67fToPbE8puWGCmayxGElB3kKHQcFtXe+2PbzKNxQwLMDwU0K0DeKT5oSdRmGVWcrGjJdBdwtlJEBYgaPUoXeZ7zxjpdFuaMgukAsUVzThzcoOo+UXeSnLeOfzRE3H1zF6LuSpkbgwveJEwLjMNfUezZ7kvWHSlUWBXoOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DXkV0CN5WnrBQtsam9aUJgpYxDCf62IdpjXAYofqpc=;
 b=QuLdjeXK+MjfzH3C9l+6kacl9vzzU/xhdx5F6NWFcFbTaXcO86ZCHbrA9AGuHmZ1RmrpWHnNqa1tlLCd05BD5RZt/NUWwTL8Z0n33DoYz1bHXRCohPwUrP9PXTN6Kt5fnFDBwCPSYv6/SedAmClmgoZ4Wex7M08rRDDfrXdeAHUrtC/DHPxsN9MNGso9AZ3syRuSknkQD7dZb1NvFveoUHHEpOTEwiVi4SnpGRDYu3HHJOmHYjWrj18pU2W9xXu1/DjQN2UnoRqxnww5Ut9wZMKiwho8aqlJXXhYoX2ZXfn1TkQALG6wKpelyScq9x7jjmJVfI/6YSdq5JwYOPAZTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SA0PR11MB4606.namprd11.prod.outlook.com (2603:10b6:806:71::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 14:35:54 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:35:54 +0000
Date: Fri, 18 Dec 2026 14:35:49 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anatoly Burakov <anatoly.burakov@intel.com>
CC: <dev@dpdk.org>, Radu Nicolau <radu.nicolau@intel.com>, Akhil Goyal
 <gakhil@marvell.com>
Subject: Re: [PATCH v1 2/9] examples/ipsec-secgw: destroy flows before
 security sessions
Message-ID: <ayVExQzeA7EfEYlG@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1797602093.git.anatoly.burakov@intel.com>
 <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
X-ClientProxiedBy: DU2PR04CA0289.eurprd04.prod.outlook.com
 (2603:10a6:10:28c::24) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SA0PR11MB4606:EE_
X-MS-Office365-Filtering-Correlation-Id: d2abcaae-7469-41cc-78b1-08df5d14387e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|261102123227099003|10067099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: UP7K1AwQtNlcsur+HwyBJ81eC7L/DRPqkMqDV7QOWuMEKy3MHDolARP38YsMJ30IrjLzWUVdX4lvHDYhrcUnio6Mwxi7St5y1gtcKXLMVhWgNVXa0xnFIhvR4n605bqJQ2u4NsUQbW/LlhQBOdcda1RkxXJKb1GDk6G+lxT/KJaOIY/0En46B2v9y7CougMSADRtDRW7AtYtFlZqRgDJf20M2RpT/EcOR/vMeaedliDPRfw6cUyd0RP99yadM62Ch46VhZD5fdSYdn3VoE2mNnYiwXDGz7vjDz72QwnSc43SQHRKfCBkH/c0xg9G9dZpKEEBMkPmy9GesMwqInzg9iXPkSIWhsaOeNvP2YOzAwcGtTgVNQ8HdwrDNmF3Qm9OJFPepCPeahNqPcsEiLLtS8cvUFvM6iLumuRPmeT5e+9y2qxYBrr0io8PIO8Y1baOK3yL8R2bWgdHVefRJs7vTkrDmDWoT9Y0g2fnmxeOOkWZgoyKowhOFtpLAWslbndZehfgyVlC4qTbSNfKwZfRdCNrDk4hYNtgBV3YDLgEYYgUGLj9goWq5wGKj+czIDxqS/oMb1Viusj7Ntb+6+2oTyJrQjSqlfi9LvhpsH5ExUOLZvikYLGklMFDTpUYeTaoFkoBCxGhoSsJeBQZfzX+SPworloGYBCZXdxXqkeMyS0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q5hkd3aHGUImqS8dh0ccLtWDJGw7MTf4NV/f+Du9hz7ZPjPm1xxL+2fShpEi?=
 =?us-ascii?Q?+loxHAZxHcBrz9fNQ85CEmCgXeSJdtADJTkTpSpxYMvgshnGM/n4t5E368rT?=
 =?us-ascii?Q?eObTKjoK3WXY3W+Zb84mpV4Nj7aKWKkmaWm9iipxqC3OHez0vtOFwTinxDCu?=
 =?us-ascii?Q?YzdgMSiZIRC8Xpru+ZMdmfZ31NatFAEvkXfyD4ef/zB1zrq87oFuHszBShFd?=
 =?us-ascii?Q?MM2j/CBmx7NLStOzpq/080c6U2PDZm80lgfJkEIpWPhPMf8Z1+qP6bHdz9Vs?=
 =?us-ascii?Q?cy/lcHD3D/q769jI3kczUEQtB4WR9siVeJkQ+7Xnzz4/4t5KBcVwNmdPeROk?=
 =?us-ascii?Q?T1EP9U5oBYLvJrgYuWohqmil5XGGRaHOWtirNDDbF2DoM5E3Vnpr9vhr2q/e?=
 =?us-ascii?Q?eIt9ei3MqEksQjP9bAPvi4y2vW1Sk+vztj1sToMs9ULckAsWPWHnmpGiTSVf?=
 =?us-ascii?Q?Q8fpz2lq9idBGhmhrZ9UH2oyTU4vDvL9F3VUJSShfQ0A9k+DZLv8YuNmNahW?=
 =?us-ascii?Q?UznHUbedl1z2/vO/82S7F+VmznD8hqxUbngTeX+OkbmPejIkvRzJIMbw0kfm?=
 =?us-ascii?Q?4vForSDvWyk9zK2SVTGosVjaMBxE2Zjdvv7n1IAB7MsTCIQkrgYkme7YhlMV?=
 =?us-ascii?Q?UzPX6x2uAQgyFtR0xhdFKZ0cPbnrjJJ6LTYCUjop07nhZZq5X72rMIufw2UE?=
 =?us-ascii?Q?Du8/SN0sSG/e3pL0y8UB3qjaZSCC9o85+qmD0CpPsnxjRsS2XcdRopO7tjm1?=
 =?us-ascii?Q?wD+sC2Cp/Ops5gSb2P3bHriPJkVRZ7uRcjUJMu5bUP66BJ6vh6QQJm8ej1Gw?=
 =?us-ascii?Q?06tfuRAJQ4N6wJWzzbevqliissQO871YRihX1bDbVZupacwl8+GLk1VxEEip?=
 =?us-ascii?Q?SXqF/sieE8cqDRNPIITR6l3qixwhhiu3XM+UqZph7sc5ai66FW2pPJJtKSG0?=
 =?us-ascii?Q?5zlSASG2pFv2aN5aCVaVunXG4hDJ1+JYh+zUlS15TrIeik5qNvDPV4tHiOTs?=
 =?us-ascii?Q?7oCEQzZNeayHJuVIYDcuw8KKtuTzFYjK+OFcapGQIx7JgUx9zN8AublaC4Zg?=
 =?us-ascii?Q?1lJoN2idHxi/xUk/HVfFgvTnftbOrEpvhWpRQFiXAICbGSiMjM56ASY1bluu?=
 =?us-ascii?Q?0uFH86+mxkTpVuBgzFZXkAqQvmVDvaF6pzWe/60tjmHOao6sB5DG/Su49VEN?=
 =?us-ascii?Q?nl7YJ3fdHxPZW+nSyDNDeMzl7hQ2O+TFzReLXwz/EfVGtL5kUcziWiZKYE4D?=
 =?us-ascii?Q?YHD7EeWv3AlJJZCnHoLuCPZJ5I7jv3Rc5TSeWOke5kCfxiqTElDPmF25Pk5Z?=
 =?us-ascii?Q?F6KOhkKu/c4lQcNaZEtbFaEI7Y0pWPBZGhlyOcF3yM14OwdKoRTo9fiVDkIu?=
 =?us-ascii?Q?AYdPC1BMX6vtxYcxv8coekhWvO2juX5guuY+m7znCR1de/Af7PM9ZyqDshaj?=
 =?us-ascii?Q?hOxqpvane5rlrZyADEiz95LvoZYlyrLiYzjN1+4cvmAHG+5+RQcIQ0KPNxQp?=
 =?us-ascii?Q?sYDL6kuJufbGOShYS93RZx8yVRyu87I0tzvemc4Bi/8P+h9PnzGrYX/n/xU4?=
 =?us-ascii?Q?OvvEasftU5VByH+HhcEDVxFL5rMgwHMIH4T8Bya89flnVHnPRM/yHIKmsESA?=
 =?us-ascii?Q?S0/0SVatAgOjCSW5GKkV72ozkqiT3uTs3HtMum3mW0nW0Ifav0rAwVGxSyGN?=
 =?us-ascii?Q?0FWJNbrpHCfgLG732bJLeyG0OUk5NstQSx0J2y8uzEEJUp/9YbeoajaAkLj1?=
 =?us-ascii?Q?wAi0m0B/ViUnDnl/ohJM2f50rF/DCjA=3D?=
X-Exchange-RoutingPolicyChecked: D6T4z3P7U0Fw1NBwK3TT1KOyC+L2PAtxEds6jxK6Ziqf70MqvgU6lDDtNOd/r3RBmhfpBJjUewW3L3NN2Kbk8iUrMb0Zbux1KOXds7RT6lBdPT6zsp9/aLrtgBdU4HlJBYEPglOrlz0rJnu6Y2yngsD8Vco66AxjMhYbn83Xb/ba+sNUkz2bdIl+OV56QXaHnD0U4xicA/zQXN8ZyLrMBwYQm/DnaXaF3Qwl6l+2muceC+4jjEeslX0Dk9PxeiG6aQIed538Ko5L/GvsqgtOyJXMbVfoyq5vevnCXFyZIZO97CnhomVF3Zt9DyO++pmpevu7+KjEx3OTpVxIYr54oQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d2abcaae-7469-41cc-78b1-08df5d14387e
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:35:53.9582 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WpbmEUWnMO+8HDESovhkMAhPaygnFt8YyhoDRaSfCII6+PuxO2OwSUp/HwoIKWJNuzJoZHilKgFpHFYrTVTIcBlov4NK+3ikf6vStnxZHm0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4606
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 01:55:55PM +0000, Anatoly Burakov wrote:
> A flow with a SECURITY action still references its session during
> teardown. Destroy the flow before freeing the session, and keep the
> session if flow destruction fails so the reference remains valid.
> 
> Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
> ---
>  examples/ipsec-secgw/ipsec-secgw.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
Is there any way this can be enforced in the libraries? While we can fix it
in our application, we can't guarantee that end-user apps won't make the
same mistake.
