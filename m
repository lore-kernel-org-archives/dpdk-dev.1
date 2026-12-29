Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C624606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=G78DqK4J
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 70B03401F1;
	Tue, 29 Dec 2026 09:31:43 +0100 (CET)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011009.outbound.protection.outlook.com [52.101.57.9])
 by mails.dpdk.org (Postfix) with ESMTPS id BDF84401F4
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:31:41 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YteBum6syqwfHau1/Xx9JaMsB5RNs9mI2pJm3HlSOGWr1GXMGR4NZ0eoe4PkkEC7vBYNiiN9YNXI177A19kITpgTuL1cKG8pfYo5KXUqHf14k2d5N2npfgyWHneERdiwBqPZSHBjwNDwEl0KSV3sLxoACyJvMa5eiN8n9CpLa6D2gzew6pfemPxYY6dSbwczv/lHBwNWSp8U7r9NGScYm+vS7dKbt+9zgIV1JYv/9PW6z2v3qmUozSAU48L5HQ6zjaFyf+wWhLM0XQWRbeDWbcyhtBL2Pcd+G2Mh0cNX/phpCYIughFNVGbXl6vCkBuYwmMFfBogSvxtW4BV3pNSqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pUuQqDdn8evVNDyLn42+oObc/Ag78bDVehIwY6DgfzA=;
 b=AgOzL5cfuJuhkbZixN0xOAqgg/eO/lowcFleaQ3cfC93KiE2HfJKNLm51sqk/5y4qWwXhKDBGhBcaLaJfTVtxxcZvSKza8XAweFEmXBZl1J8ogvZeoC/Kfzt+AzHnaC3pzWRn3VwAbW3VWdub0MbwvE0znY8tGD967lvVvdpH31xNcBO92Vyv17Q8PuA2uapkyriRvYJTNDfWTZZeDSPeupMZmxSSScEYwi087Q9h+AfjYODUxXKShVWGJHO6g/kmMnBT3xUFPrk4X9aCIGPjVdBXPWIvt9jDfRfw1rviybA9Q3gWW7OB91iXLgEBx0Itf6afgQNaZRXrL/8By3Nfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pUuQqDdn8evVNDyLn42+oObc/Ag78bDVehIwY6DgfzA=;
 b=G78DqK4JKmnPb4Nn4ufjDTVZJoe92bjVndtD5+oGY+rDnDGH5P8yJ/S7VE+dyyzpVjo51KG372pKx/b5YH38x0obg2QxPbafCFCmdqTBCKpibNiXxgoLJzRnLDWsqPzyyqAYmUjtqCqWPmwtYumJ2Q2JR9b4A/6vMuf3WqjZeYLFf5/GeaMyrJWvKnBSe1tOGStd+oeNbsvqGKK5rMCJEZy15NDqN29NP41nVm0fNvLajjat8SqVSZgDBkoHt2dbw6P+Y1ph9TEroXDqO4DP+1s0G7O81qJ/wNFg8a+19+3+cmQbwyp/jHlE8q6h3rnUz4l4Crp0kLZ2vmbYA5+kpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 DS0PR03MB989665.namprd03.prod.outlook.com (2603:10b6:8:425::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 08:31:40 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:31:40 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com,
	Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] malloc: match only external segments in extmem lookup
Date: Tue, 29 Dec 2026 14:01:32 +0530
Message-Id: <20261229083132.228233-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0006.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::11) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|DS0PR03MB989665:EE_
X-MS-Office365-Filtering-Correlation-Id: 10a34488-b479-4b98-379f-08df658628c9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|11063799006|56012099006|6133799003|18002099003|55112099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: uaUqZWuIq046x3KIqTwDV2CMyzDyh30RUC9fWWenToQ0gPbMx44CugUYkHoaUsNhdP+V93QAwQzDoK6fDxG3HpAtnIUke6s5RNmP6NcgmsRChwpszjx+rkwbKjVre4/XtwAo8gFtCDp4CdFZ3ExgHro8u+6xMlWeWPRGdXsx3APqamGLZyc5XE8pTFSRY7eyyLFhtch/xXWfzwbnaroacKahqmxGyuk5tMxG0foDnQGYhyWUteluqk6LgAbTnZMcwUJYypUqmLVHlalJ4dc2UieuhAxjWDC50KnK8uY+1xlvxcjM8NSg084atMRmFXjYMzAZaP3TaJYrWYLKw4sbfa7GANEVwvTM/A1TJ5G6KmJB1T0Dmj1Yxu4XgggWvG5a8pLNn/lbYjCLWsk4w8otDN2S+3Z0tUbzCLwz6DO4t8tbMJOztiFfR8NHXUmpT8sKmJWz4sFIQ6uLcFNwAXAM2rcRVAV6YFbo6OsqFxGHZQJZgMzaQ31IopdZ5aRBclmU3S5hHjYFkTww93/lVly6OcBwExzXYtWjWUqhTTxcEMOMnvz1nwAWTvzR0Bz5qnVbQc5+xOPzjb4rGo5PaO8AqS9Ts0I1KbA1zSwJEjzip/Fh4qRRKrgx0NmDaGCpynZVr9cX+xvfWcOXcAOsW8pMUMXNPme8BJCkPqSTznVRwEY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(6133799003)(18002099003)(55112099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?x7mEV/gqZ1W/jZ96VIjtdNDTnmsreewPLVpOv20eeZYrxIjVdOEZFm6tqqN/?=
 =?us-ascii?Q?x+tyY2eYrfcQq5JcVVlxDQFu/BNdrXRKbs4Sat5Ym1FlnwHFtvrneqhUqJ4P?=
 =?us-ascii?Q?GImUas7PfBDUQn0RuZIE8j35oncUSDOZrPjG68q0Ib2Sb95VoASYJcxGmNyc?=
 =?us-ascii?Q?Dh+lgUtYyGFJlBrUPUqwCajyFApelsH1fISLawwEYTr3ZRu3NWN8eHsLUD0z?=
 =?us-ascii?Q?mWYQ1YGeobpc9bF8fQJrdB2Vg5o3z82+eSrCNsoRKLRPJ8Myo8GG9+xE1r3W?=
 =?us-ascii?Q?fYwaoQSetjlPMNcZthE+xSpKLe5YxGYsFLSr9VzwqoN0oyVyN28KPpZ4J11f?=
 =?us-ascii?Q?tIjdu/KTot1GQXE5ve/u2GJHd4++6cOJOvXb5bJb4mYEIavUpDJeUfptxqTM?=
 =?us-ascii?Q?G/vcYoSeOdpKJCVhQOhIzrIuUGR7TKGv+Ynfm+3mBaFnqrv65cbOzytfN4+q?=
 =?us-ascii?Q?eeBJOP5a+QWSvmYLu0Qb1AR9EOt4h6X5Bf6AySzk7aXFUQOjwOjhL2Ahu55V?=
 =?us-ascii?Q?MtSZsYzx8fRRjr2j+m5aSVgX8Mub0LQaBqKcReB5NbkGHB8mE5WWkd8IZ43Z?=
 =?us-ascii?Q?tPvNjg9A3aoKrDqJmaPKN9DcoYk8YLapi8Q4USsriBbasl4SdMf3135lsscu?=
 =?us-ascii?Q?0HR8OLzHf/dZAnHdm57wsbSQ6MiDTbRLkqDalmit+7TWb/3Vsx4mznREkNzM?=
 =?us-ascii?Q?HWqeOUjNjhVb7JvOCE6Za+JVd7zRBBkzqzxpemmeH6Uit4BSHqbzfCiW+wuW?=
 =?us-ascii?Q?J1UuuOvM058HGc8+dIbU6t8km0O2R6LRckjLN6mqXnqiIDo+E0UWsiMGUT6Z?=
 =?us-ascii?Q?CCZcoV20pOAKPivEkm7iXIU1qiqCBCGZlUqwQIXYYiyeX4hcDEte0pYktikp?=
 =?us-ascii?Q?9Zv7r16NVlxdeR9kTgJW4h8rV4cJ2lGtELa7C6pEufzJPvPs7taq+1gA2nvX?=
 =?us-ascii?Q?cfW+5kglqi88gW9VRVUxpdWrhUdgp00f3gtgQc7j73uE5Zb+y5dcoXogbCqB?=
 =?us-ascii?Q?q7H3q0++ZhIxVAiNeTf+eApNS82zS2YmHce+al8biCMgo+XiTJy1rcnfYHOF?=
 =?us-ascii?Q?fMp0B5Ec/3U5DUiOYdHmzAxRJrqJBEwZN6mk1EJcBf9uNA9IzenrhPdGt2dA?=
 =?us-ascii?Q?SyXNf4eEs8UcqpzWSuv2rNT++8lSd+Yr6uB51PjA5sArJGs50mOLQuTLmQ6R?=
 =?us-ascii?Q?F72aY5q6v0fHACDFTYbxT1bQ7J/xugc8GjR3P8RvRhk3waEV7mIsCRUyYDk+?=
 =?us-ascii?Q?LRDrjTFXsnfPi+0SjXPRFgMKpSTxW943MN2I5Es3cAb5hgh4D3djaqxTmcUl?=
 =?us-ascii?Q?e1cAwzgNUkafeGSdaPIP9G7acHc9RaRavnbdXN/vM8NN70Fq5vazHmL6Qw0Q?=
 =?us-ascii?Q?lsvChxTTIGyi24DwbPNRd6AQ6wXK1Y6tQVgMK5gJBH2nzzfHVLHTw/Y+M2SH?=
 =?us-ascii?Q?7ODhroxlLjMQYJjmVpvukpgHBTCQw+00FaSzGJVlVMbk5zKd1S7n0hcD49dq?=
 =?us-ascii?Q?wNDWidHANl7AW74fcCgTDcGZ+OKB1cYgiK1G6g23uvJRUY0ISP55zFjISvmE?=
 =?us-ascii?Q?0AEdNpVfeqwR8sEODZ6sbljlKFkaEH2p9xKpaG0NsB4QjlPXI4ufmUz/THq8?=
 =?us-ascii?Q?QbBsoiziKixJNAj6o9Sg4S5DacwIlcsAYTjpjJKodZ9gqpVp5em1F2r9JBVf?=
 =?us-ascii?Q?uW834E4X2leJ4adpbL/ptdXsxb12pUmsHmuc87Wd//yKqcvz+uKzoy7EMTrQ?=
 =?us-ascii?Q?0Bk7EeQvUA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10a34488-b479-4b98-379f-08df658628c9
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:31:39.9279 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mjh5wEmA906Fp852EaWOy81IWfwNI436aFsCOf7TE9fwAK7OTx7dobt00ZHblKkHHaVaaLZ82/IcbyBnT0RnaudMfhPw3dgAhnr9q/2VxOc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB989665
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

malloc_heap_find_external_seg() walks all memseg lists and matches on
base_va and len without checking msl->external. Passing the address
and length of an internal DPDK memseg list to rte_extmem_unregister(),
rte_extmem_attach() or rte_extmem_detach() therefore matches and
operates on internal memory.

Require msl->external in extseg_walk().

Fixes: 39ff94e71cd5 ("malloc: separate destroying memseg list and heap data")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/eal/common/malloc_heap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/eal/common/malloc_heap.c b/lib/eal/common/malloc_heap.c
index 39240c261c..4675e7fdde 100644
--- a/lib/eal/common/malloc_heap.c
+++ b/lib/eal/common/malloc_heap.c
@@ -1247,7 +1247,7 @@ extseg_walk(const struct rte_memseg_list *msl, void *arg)
 	struct rte_mem_config *mcfg = rte_eal_get_configuration()->mem_config;
 	struct extseg_walk_arg *wa = arg;
 
-	if (msl->base_va == wa->va_addr && msl->len == wa->len) {
+	if (msl->external && msl->base_va == wa->va_addr && msl->len == wa->len) {
 		unsigned int found_idx;
 
 		/* msl is const */
-- 
2.43.0

