Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D04606A683
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 07:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=YPFdrFDB
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CA329400EC;
	Mon, 28 Dec 2026 08:52:09 +0100 (CET)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012025.outbound.protection.outlook.com [40.107.209.25])
 by mails.dpdk.org (Postfix) with ESMTPS id 32284400E2;
 Mon, 28 Dec 2026 08:52:08 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X2e+fe1FZt9O5S90wx2CZext6iIrK7HuDtb6pEryYXb8WX/YJFGgGiG05ePJzAElBXgbnoGSqElOYraOxHXX8Q2j//FTp9NlQ85d+Dm8feFJ6FKjKejE/5/FoK80CQViCK51/6o6bTRGLY8IVRcjZvTaUUCo99rMICEBPI5mMhAHKRhwoa9uLvNB4SLQodDVD1HL3pBJl96IoiGiCaFHLkTcba00D9eukh/upuQfLd3CE5Q7i3dZt1Qe58GH4JYx6kfGOLD55pm3bIkaousEXMXz2ha+Zsp/ii2MzY3RaVltTk/7+utfJUEXdy6dTOC32fZ1ORTmgXJFR69SCRoDxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yb4JGmWCu2EYBkf5ZOsPBIDHQfSY/ytim93FdaXo0f8=;
 b=XNvIe/7n26/Fq86xXBkThaOqNss5DqX3XKK8Obsi1xiwLDFibAP9+q+MKxvcST7nCrYEpC050NY8hFCD/w9xowNc60fj9r60a0rYN0bbvB6kH+X5aMEB/LikAtLBS9xJDP1cLmvJCXh63sd/vlWYhxnH42x5rRpvHPH7kbyS/QFsaKKWFjFryallhG+WjgSb3bvFvJoNofpSJy68v0ZgdBDDBmMPu5HPdF3mpJqNeWDrVjHDTtGP77wxZQChcrQTrPB6qDhFdAZkbwQEkR1UOphOIqQS5n3y+qTrcP3AOXj7+SYybmeTiAUrk+Kxw+p8qoO8OuFXrgWFfMNfvFb6Vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yb4JGmWCu2EYBkf5ZOsPBIDHQfSY/ytim93FdaXo0f8=;
 b=YPFdrFDBqhqvZIqNxVY3k1EXFeMCx+rD0RyZ1esIdKnN86BI3IYaBEba/DTbPqY/HZvomEtfE52qOADFPeFYvfiZ9ekL5/K1EDeG7jAWiCGERUuKa4Sq5gPmbmF+pRJLo9E3WwlKvqI3eFeSXSosB9p5apNNrMriYbM2JRvjWxedkz+wxi4DJkAuxfNNDC4RRkIaCAfg7dgPLjllKz730B7mK7bseIIYs/L2Nn3aKnTkFKiHSIZSeHFP/PgqjninvAFD/GwwAVGheTBMZvMJL2unwH8eNFL5nj0Cp4bCwwfEf3EwN/fdMlTb4uqYe339uCtC9Bojq2CU5DkPpnEjKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 SJ0PR03MB989459.namprd03.prod.outlook.com (2603:10b6:a03:40f::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:52:04 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 07:52:03 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, stable@dpdk.org, hkalra@marvell.com,
 bruce.richardson@intel.com, anatoly.burakov@intel.com
Subject: Re: [PATCH] eal/freebsd: set errno when kqueue creation fails
Date: Mon, 28 Dec 2026 13:21:52 +0530
Message-Id: <20261228075153.4080151-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211093313.005c504a@phoenix.local>
References: <20261211093313.005c504a@phoenix.local>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0012.apcprd04.prod.outlook.com
 (2603:1096:4:28a::26) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|SJ0PR03MB989459:EE_
X-MS-Office365-Filtering-Correlation-Id: 0688d4d9-8b1b-4e67-78c2-08df64b775cb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|11063799006|56012099006|55112099003|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2M/kDs1azc1pqC4xEYa7El1dgsxLmpARInIF7z+kORTjaxjpJDjnQPCvArWMjyTeZXgKdLKH9Zt5zKbGyE340GALKb4horgBoqWfxLvQRQPKqg4G1pBkD9gBluZfGGpEyZMhnxznMPUB2KgOB8TVjhoaOGgAvyiy/q5DFywW7O8HZBrV4oM+mBuo7g4XL6ZmZG/IpsVJhlm40n87fUTgbkUOsZ+Un+3xrhhNYoWVY6dvAOtyuR7YLQkFdkcFMyF/4UDUizJ5tsraFHlR5GQLfamKXwA5srdHodDgAt5BwyWtrEY/UkQC2EFA9G1P9xLm3rEyjbOu3Jqcx4HB52qTHcFfYFdID/plr8UYyb2newHzSwqMvrBpI3EbE2H88eyBX2ddrXvASBFMbDqxQXFdSJ3IvU+5kdAW+7pLQohsUNAKvTcsRrCq4mETcMxuHATYaU9BBgyfa0Vm4HQ2yEBirYLGLmVBs2NjdsgYeyzfk3ysxiv7AXF2jD24gnUaYb87HcQlostwsQTTsNXUjkomvFkYNlnYs5EJQqMON5MKhmkgtWwtv8Wa7R9vxrDfGcOrF/sfa/IP6fe2BZOardVUMZzD7fh/QE4D5ONTmie5FnD2V4KkG5VJPzOAM32INIq+leo7Xik/o4tV6yO845idpDopm/obaRKf/P4i/XIHqqI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(55112099003)(18002099003)(22082099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xAhqaD49SdZdYGZOwwoNJ+OlQ3S2co2YjzY3PJZsLxlNCSYok7+Xgle7d9Ec?=
 =?us-ascii?Q?UrhLhhVtkU5kle3peXZkMX+eYiwj1q4gVpWpgYBa41sRcdR27bfVvcKhsdLU?=
 =?us-ascii?Q?HvjmCaneyzqO9vxlqvaqj/fXzLWB51sWz0w80XYY1uLofQ8KYqV6carlJY6U?=
 =?us-ascii?Q?kmxtx+IGANAKqCgOef1LMn0HAI0sn7u6nK3F//7Zar/cAZv/WAB3Ifu+Z3O3?=
 =?us-ascii?Q?NtkIOE0XZgN8ts0Xw6ixV9o0RI6z4JyVLbmXbOJjquW80uAygMrk51rTTwSt?=
 =?us-ascii?Q?cH58zhJZmW861TpXUOxXeKn+cZuQImIz2JI0+ivp/GFNFArITeQ7uy1TTgA8?=
 =?us-ascii?Q?JtxIlQDUJrpxjMzGB0kAQjVO7k/6c36QuLebESEBvYl0il2w9a41R6zv6rSo?=
 =?us-ascii?Q?Si1pbMhxX6bU5GPlmEdGCyxqgyGHbKSTVIzDFBsCii4G2Ir4i8p14VRjnggK?=
 =?us-ascii?Q?9q1oaKr9Hsq2oFrbKZlKDl+YVCcy5BI4Lrgjhqr4NgZYGlcf5kifZ/SXTvMz?=
 =?us-ascii?Q?vVEexSWu4iG3++CzG6tCN+7jyfPKW7BUjSag7z9tugMbiIcan9w2DSkr5s4Q?=
 =?us-ascii?Q?3NKvaOzcsA0eJTOk4jTdszn/kzyPF92VfNF7vtmZvBWfRBYxat0kLU8aRWrf?=
 =?us-ascii?Q?5h9iPWr/N74TYdShtZEgmkRkbvCveZxMMGR/DX9Mg/X94yGD32idD2MgIl9Q?=
 =?us-ascii?Q?+lWGSpuFIG3QQ0K7lavA+LwacJqYIGtctkvozOBwSjixwjIsLOYzEqGAaiJM?=
 =?us-ascii?Q?zXG6v1n5JOgMAwuY02XkhRPIxy115gnLoadlR0yvxpgCaZCyoeIWkxudbbDp?=
 =?us-ascii?Q?Hnv63euvGnMQeIY52/rJ0tsplL9we8P/PM50XGNO8Xq2mCzY/3Tr6dNnFd6K?=
 =?us-ascii?Q?hJaHKVkup2+nuDGjM1xgAE7zg10qvC7u8DUrMayMVt2B4RiR0vFZFbAYPoSe?=
 =?us-ascii?Q?VlXe6MwRvAIGV03q68xBzIiclOaPM2FWBlbCnDaaKFmR/t3eJk31iaWyl+Ne?=
 =?us-ascii?Q?tumvPT0/r1gMdrDN0CTaZwT/LfnQrq+yJwYUYU73ART5itT0eJY8mKPr8ksN?=
 =?us-ascii?Q?cz/4EactVPRPPoVqYBCnPN62p+ewPm/VfKAIzEg7ERuL4zZgSv5UdLUMhLWi?=
 =?us-ascii?Q?WrVIys0TXZNlqa66Ux3DY0weiBY3UsEEPC6UFfFIANl1mWqws1utLSKHWMOd?=
 =?us-ascii?Q?mUDsEkqvJKlthlWQ05Ei+3MksBWj/+67R62H7egUylRtYEL1s56wEGGnMVVC?=
 =?us-ascii?Q?ryrf6r2iwqEiWG8rtav7YZH6PN84qztnMTFk0JGyyQlLTyk89oV8cFxGbvN5?=
 =?us-ascii?Q?seF+UQgTDxHJZWVy0HuczdeTrRREe5n5bm0lGAai5XgDm16QUnQL1T16Ziba?=
 =?us-ascii?Q?7VVVEt4Oq1bzBsv6Pt6fv03JQpA7NrPr0lYSLawkRAJA/qftH61riG1SaT7H?=
 =?us-ascii?Q?CmhJgTBc6bfig3kdn7bZi0EEKpiRZFNg5Dbt+LxFtml52VfEDGc7BJFk5sQ1?=
 =?us-ascii?Q?/3t1b8jrYNqUvVw2i3Gl3yqW+Nxh2cmWpk59urefAsT8gMWD2x4RM8WvUGNz?=
 =?us-ascii?Q?QdOCza0ZSkhkA/qeLFkdhnMtOKP6zjvhRi5NjaE1Xso/dzu6iIOJj6X5kDUx?=
 =?us-ascii?Q?2Ba5flW4k1sTKZTHT+P6InlxvGOeZY7EVKGMQLHFn/USv4m7rrfGCkffjbJp?=
 =?us-ascii?Q?PMgu9DpSl5Yb+djJx3TGrL20dEtGKeDeBXRhlbQB0k4e3T9vODp5y32EQx0p?=
 =?us-ascii?Q?U/z53NYoGw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0688d4d9-8b1b-4e67-78c2-08df64b775cb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:52:03.4979 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: deHDhjzVo11GNPX4xL6anyBLZLC5/syhXekxB6QtqPeLx71fSavliFFieY4WZ319BoGiAumRvz1JDQERSMTTF08HpAelqIhGD+VQpbQ+fwY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB989459
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Stephen Hemminger wrote:
> Yes its better to set errno, but not sure it really needs backport to
> stable.

Agreed, this does not need a stable backport. Please drop the stable
tag when applying, or I can send a v2.

Thanks,
Cheryl
