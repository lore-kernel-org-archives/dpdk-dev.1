Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C33606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=kLaUxVxh
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 44833401FA;
	Tue, 29 Dec 2026 09:31:01 +0100 (CET)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011062.outbound.protection.outlook.com [52.101.57.62])
 by mails.dpdk.org (Postfix) with ESMTPS id 558D5401F3;
 Tue, 29 Dec 2026 09:30:59 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DYN3VQo90MtbZEjxGz8I9xoQl/XUIaJfdkedlX61sshMpt0u7m3QvlX9bmZOsohpgVSnDOuywCyo/wqFWWI9prkAkV6SONYvufy9pSPqR51oCgYW/UPM057ZpPCMeeDD0CTA2pio4livqqkhv+VY7jlTZTrB/bjGqW4am349BNA3irHKsnZ/2yInik48ijYXxjAInpTm2ImbUZW+yVciFhuN/tBsLeDA5DzSvAlnGUvZQYVNhRlL8GAsqXhtruzUrBfyBiCZAivelMjZ7ZowvSj4cOcpXGwiNjmVZuJ+jkwZzKPhY/duP8PT8BHoYMHs1KqPRawUAY3vYfq5zxGD4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IdDpOVKjOVE5DOu5RKfFs7PEfqD3nDumVJIvZ/L6Rig=;
 b=a5KiL4fEPb9o1srYaeEx8QJasmsGX+58s3y+67SijQe/vVcFECH+c3cHt+Wav3Dbn0wXxqctrJtA2mdbDnkUlYYDqvIPRoJviu04QE5etQWu8byQSQQv0Sg4kbXNe6gyt3e4gdF38UONuDXl5mzkE/87Eri7IjQVlquKJ2gqPwOclxf+gvWwXnmDydumjLvnalU0TckRXADKsbo8pFe/EWoTIKfrdq1xed8KK7T//ER5LqQJpHZJa24n7AVLFpLxVsNosj+urUxGxq9DNdkHrh/trdhSbJauuRZxkC73PGYIRdIUwnE7CK6Lisg4ADHhPWfJGP1lcByO2TynMYzWRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IdDpOVKjOVE5DOu5RKfFs7PEfqD3nDumVJIvZ/L6Rig=;
 b=kLaUxVxh+k5ZxS2glHM9CtJjh7b3nCL7bFSg8+UETkhILD17+c+sjANVAMjQJuW7MW/3mlEj6po4leVYMs76OyqubK0QvDmAp6vkNDV6BFz1FXUi5y5OCEPfwPhyJEn+UnvvZLoKzwavFn9OxMbJp84pGEtJqPJru+b50G08Elcfq45DL5MgYsK72IQlALiCd4DJwfxh41tavDl+bxZAPDbohes1hL8pA86DOEbBrA7yH85j4eOnTn1XZwJ21r/aeWeKHfc3nBS9iZ8WUkYwrDXMOcKF0QdUBH3UU/pqpCuq/iHt8D4VAuXE7b5jXy0C1yFc0IPFJjC8mvwOsyIdWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 DS0PR03MB989665.namprd03.prod.outlook.com (2603:10b6:8:425::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 08:30:57 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:30:57 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com, stable@dpdk.org,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 2/2] eal/linux: allow full VFIO user DMA map table on unmap
Date: Tue, 29 Dec 2026 14:00:43 +0530
Message-Id: <20261229083043.227694-2-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229083043.227694-1-cheryl.bansal@altera.com>
References: <20261229083043.227694-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0007.apcprd06.prod.outlook.com
 (2603:1096:4:186::9) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|DS0PR03MB989665:EE_
X-MS-Office365-Filtering-Correlation-Id: 91cf67ad-f400-4d69-0693-08df65860f92
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|11063799006|56012099006|22082099003|18002099003|55112099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: FKNRZ0avwh4QAfXtaeKfaCSO78nl/oLHEPjDcx5MRXdgsUyGejuzPfd/zPA04GE0Awq6/NaTREqzBe8LyAPxRROrIDP9UNXMtQFt54z5awkn0voknSlUo+MG22DtNqFnzM+kD222zPIsziwe1gZB9OSCM8Tj3WOQl16je6L12ou3dFwunexaB9mrwihR7zteh0mO+9j7wUVk/1R59ivw7aSB7typ7QirywFfpwzFFTW2IaivdF7ion0rHrneNVsVGPtGCIATlKTntfbYlMaevAuZUOOKncLip0Q0i1rH/3NBM8r75zqrmDFlMs458Zn0Xg4aveQsLPyhx2BrKatJk3rCGSRpOFr0gV7moncHQi5x1oGIb6Iwn4xGjDy5ZM/+anozsIwve7naJ7pcQmgG0wcgaxYbYgdv+RO0PITOxktsQe6gqrD0V/YxecyBoTnrMPXyCQih27fALSZzCoOMsHY7+af+F/O53VflhV0nm4fjLeVN56XTnw1/QADooc71WY2bTml72Fwuo5EJgCqoh+RcAoqfl9ZFP3ketAMWRH3FWmGJbzuaOkYBV4nEH8Hqrs3vDuNE4lbxhWtlRaKmixu52EVcGEbjlTSbsexR/TwBtbGN4A2MPOvbxFH4GscZaM/6ZkMKj9EdQud/AoK2PGSKt7+s+VYW21H+/D5Oww4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(55112099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1a4a3fbvRsjh69/ydtN4KT1gaVictayNTd1l5+7hcrl8rSTx+VW4t7VPyFl/?=
 =?us-ascii?Q?V04ZQROgs3ASxWiDZPcyxYYV+z1NFEXpSN1eTswX58yknPmskK2NT3nGRh1f?=
 =?us-ascii?Q?f5eSqEiRV1TfVFW21Lt6mVee3RZU6+XgtTGTrMbcB1+iPOxKRxxznLiw2Q8Z?=
 =?us-ascii?Q?K3up38XQb6XOabxJILbuwPzTe/RcyCXSBkR3no9b8PjqKO5Hi4gPLUq2NoM/?=
 =?us-ascii?Q?ulEeJRtFHzYLYexGEH/EQYfRDgBCqZ0KwMeW4YDtT2TdauWITeBehs5yHGGn?=
 =?us-ascii?Q?wWfEGpmNPfyIwiAp2D4K6gnpM/9AWt4045vHtBIa8uh6JWt4lZAbv/fFnuME?=
 =?us-ascii?Q?ejjBC0j6RiI8ODHkSowUj+sgpvmtnlvDYnCmVzjUH69roQax3Z+0EPk2qgRj?=
 =?us-ascii?Q?+egW2Z3SxZgS67Jx7lIsRmBZa4yOmPWz3G7uARVsuhlbWC249run0DunkMeb?=
 =?us-ascii?Q?a3OkC7/1BQFXSALG50Nm95wQ/pHTIE3DuKH3eYYljLyJhnu/xArEgw44Xf/Z?=
 =?us-ascii?Q?j10krzwU/zJAbU251RqUsUtkmNuV0E8G2szvq29fUkIfS9HS+a5IyCxzBLez?=
 =?us-ascii?Q?tCvFJGhNfn5hRW6x0ymkDuwyeudzcAnOs81+hn/87wpyboM0pzwCAEZXj3Jy?=
 =?us-ascii?Q?WG7oI9lIHiSDgeoBHCo9jDqMmENZcsD9zhg6vBdJYd1whGBNBs3KvA+CEk0Z?=
 =?us-ascii?Q?sVBs71AHoYY7qF3mDCw0oNnr2j0/JXiIZmuVYaUyB38dtD0zQrDTI/1oS8ri?=
 =?us-ascii?Q?NEhDj7GO7xkoAGCCpx+qakZ0Ytk3jscl6Eoz5mR17Fw855E1rVIdOkBkKfOs?=
 =?us-ascii?Q?ECq3nF+3A8zcFosv00UqElrsGszJPSYe78UONHoh0ZfhthnbuPjoQevJxYoh?=
 =?us-ascii?Q?wtLd66t/OJhpkk9UJY4W/aw+Y5l9CD5dP9xFCVhkCA/96XTi86u5m2epG0om?=
 =?us-ascii?Q?XHqbqESsnTxyhC8Gx6YMIjkSaHiOqPBlcaZLzz4PqiY3SlThrdkh/rKFQ8dK?=
 =?us-ascii?Q?Y6kqDP+f75/nJg2KwekMiKIBY8uHj6IMsVhIFCW/ztNQGY2SBIZstZqHubOL?=
 =?us-ascii?Q?Yo2X/F4j3nlVIUFYXDKzyhffGhoO/yaN1vi+ScCtM/MP1tEmLjsVJ+q0J9HR?=
 =?us-ascii?Q?mb9hyK8JWlIo5iBYZxw5XkfJSspV84XSo1AtcqD+vwfWlkYbTl4T1sUVEk8U?=
 =?us-ascii?Q?PwckqF43l+wx7zNMmIZ33X5sxjEiMrvaa9bAi0xENGjunElQTV+eOchrrG61?=
 =?us-ascii?Q?dzJc9LR8gVKuV8qN3Hxd+NMO4x3QpVQ+H+pqTb8jZhzDduRb+tNInQufy6ev?=
 =?us-ascii?Q?DtecxwHK3aPr+xQ1HpvTmftKA//Mryc8kvro+v5Ba/aG6IKGwQvV9wI2vZgY?=
 =?us-ascii?Q?U2rOIsANbKxVhyopLYUIccTa9iJIF/lXfzjQc05PU95wCnLrtaE4eu9IVHwF?=
 =?us-ascii?Q?9LyGtQz9Ux44WHXs5F/CTyb+fHVD2eG9icJDWzT8M5r+LbWPq30klgzv38zB?=
 =?us-ascii?Q?sGK4Km7Rgl2Pi1VZ5ijCtr0W2ph8NLlnDvo1vFYsENAC0K2ZmS5zz1+JaEN+?=
 =?us-ascii?Q?sL79XnThl4XUhZ0PPLDEBdqLP7Gg0GzElte94/0UEMdLn4yObxi+Z6utOkl9?=
 =?us-ascii?Q?4t3pW/S7z/kCDDfbOLHiCa+igj6ySY9A2HpvZiHGMjB+4kuxMr0o9VXZem1D?=
 =?us-ascii?Q?A510BpsOolweQ+tVrW6hQStpx0+uGmOELuK76eOukEhzf1PvLogCHPrKKxcr?=
 =?us-ascii?Q?rayUbH40AQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91cf67ad-f400-4d69-0693-08df65860f92
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:30:57.4954 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aTy+Po6bvLWO/5X0OmyQSEtyow4k246LZudkk63IlzLfuR6Sbv1MoMFS09+664GRjr+ZWQRJvO4wzA8nOcYFaqeiMrBt3pBlNwn+raWbw30=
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

container_dma_map() allows filling all RTE_DIM(user_mem_maps->maps)
entries, whereas container_dma_unmap() rejects newlen when it equals
RTE_DIM(user_mem_maps->maps). A partial unmap that splits an entry or
trims a full table to the exact capacity therefore fails even though
all entries fit.

Reject only when newlen exceeds RTE_DIM(user_mem_maps->maps).

Fixes: 73a639085938 ("vfio: allow to map other memory regions")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/eal/linux/eal_vfio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/eal/linux/eal_vfio.c b/lib/eal/linux/eal_vfio.c
index d208d7cf56..b2541af7db 100644
--- a/lib/eal/linux/eal_vfio.c
+++ b/lib/eal/linux/eal_vfio.c
@@ -1651,7 +1651,7 @@ container_dma_unmap(struct vfio_container *cfg, uint64_t vaddr, uint64_t iova, u
 
 	/* can we store the new maps in our list? */
 	newlen = (user_mem_maps->n_maps - n_orig) + n_new;
-	if (newlen >= RTE_DIM(user_mem_maps->maps)) {
+	if (newlen > RTE_DIM(user_mem_maps->maps)) {
 		EAL_LOG(ERR, "Not enough space to store partial mapping");
 		ret = -1;
 		goto out;
-- 
2.43.0

