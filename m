Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F2A606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=r99S+M42
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D21CC4066C;
	Mon, 30 Nov 2026 09:32:12 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013008.outbound.protection.outlook.com
 [40.93.201.8]) by mails.dpdk.org (Postfix) with ESMTPS id B7F3740663
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:09 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jJKoNP+1Kpj99YckT1u64VKZWxiO7JMDw8mj4LaozQa8uuVtOBplZTdueB9tg2CM5uEApTS6tgINMdHfHcv0LYYZl7O0E9WuKj+ZaI1jvz7Z1nsYAKljd7tMWoDgpPyE9q+YjB/h+R6jeI1rEVjbRyP2/tTuw5Z7jZmPeH1i7r3ViU2gNu/UkblX69jVACDSq6W8JR4RFy1mZJJ/0xnaUOK/vYvlg16NeRTg+Ws2grcBZqZRfrUw4JqpPjE2kd4hCSLjXUhLoykJ2s3SPWc9aSc9E0SqgfxCzr9LrRkntz8DGevsGZhcYpObS/6as7vJtTikmZSztbfYW6J/sr2BOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ws6kJ78T3z991yKV/va3mdzjLALAWfMRKNN3i4Q6K8Q=;
 b=F6KfD3g1eE2k+Lf2vP2+9gs65puW4WVQpi5x9tMTforciHatCL1PJJoJavG0c5/NCyI2+7cSpD52blQ7mQjv2d1xVfks6fWHvCC2WbL98ls360Si+W8hWLORntfrxKTXNnh6m3UoSr7pa0cihZyLu1e2CoOBOIWOXKmIpXIn6TocJCocWnlkrivqUdXoNmGLOTn7mKlxXVuKdoXlM/9t4LmmQHzY1GuS2cdHxECSZgk3BAeo7aDxumGzTIL4Ln9rKEo2HJghJQ+C+B5A1QCigUbZVY0XgC8lPnTZEi+DOuf6jZyQNkHvrjFy3emM+cyWwnzZZ3D/Za02gaVDY5B6Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ws6kJ78T3z991yKV/va3mdzjLALAWfMRKNN3i4Q6K8Q=;
 b=r99S+M426QWPDaOZucEAzRNZMqYgGnGG4+eSLzGYqt2V5gxx1VjF0ljR1XDe5y/kjuQxGlwJWz3oQtQ0QNTzWdDCCyk/DQ8vduKQtEBj/Zsgn8BBmMNg938gCzx1z/JXrMR4Ke++bKre9zbc+pL+53BonOKiCrBpVwFoH4rO8GAjKOMXkP7j37Znxs9q6v8dAKfIBzgRK4V7Po1VL8kp2iyAhmex0KCdaK2aFJF6/oPOI88Uq44Uuw5LMPbFEOXFPXneZi6cTHwpjUVIXQaWL2v0JdBrxurKmkilP3ukdLKYoBo64EpfBy9sUMfqGuejbtCRzTvJIL430phpgFJHLw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:07 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:07 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 04/12] dma/dpaa: fix minsize build
Date: Mon, 30 Nov 2026 14:01:35 +0530
Message-Id: <20261130083143.1629652-5-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083143.1629652-1-cheryl.bansal@altera.com>
References: <20261130083143.1629652-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0051.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::6) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|CO1PR03MB7940:EE_
X-MS-Office365-Filtering-Correlation-Id: f379d11d-def9-4214-3b65-08df4ebc6b6d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: A5OZtd6ujyMxH8tFFf/dNZWYP1N3KBGmJildOsOKh7DNG2tfyR5BfY2W9Sd1Vqp08FC+7b2rMVMPwnVuhuSiPeNeFJVJM/DmBxcVqyMD3i1X82/KcoQd0L6NzLMJ/tY00V3Jkbowy6FjSGRwNyiE/kbforkpHxhx9j002F6sCsBHkPT6ulL+DIOASDhdiMxL5JqDSBV5cvDr9oJEev1k2aOIHotIIEZPkQL92L77dX3QUqfvSfOOhVwwNC3mIgojvfIBwipH9eMnu+ilkL24I4ygjZpsm93dZMFPcMjbSiHi5GJnaJ2U0lEg9aXPQG01zkv85wsUZNSuj4oeR3FRU954AHJ7+dhtymBKhCjt9IF55sbHfIUQFGoXFuwy/ywFHFPF7loyaxv0BnbE/7r4Kie3t3whw7MOdZqxSgGetF6jeacfw8coBYvhRUnoDVuk+eWCKYrfusO4Ysi0UWHJTItWO5PXy+nEq0f+GcXPlJahkGGLhaUQpxOT7qyT6QNMbHKNr1RthJd8cDSSLhStfK71zJqVkYqUjpDl+IWqCHvn+GTPBjZ/4qtmbCgCvN0ovhQFoJXPp1Pp/+2CS12EzyeiqDDda/8YH219Px+R6yxI/WfI2xNk/BWn/bbXBbOFw7pmH0Ckibvsd2qb1rlY9izAFHWVWZgRs80rNh5vZXI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q9shhcNOun1oMjzW2dRwDnpgvXE9hwdTNLxt7x3abr6uUJEWFYca8lSkXYHG?=
 =?us-ascii?Q?vqAFZN/rAfHP9b1Q1FQSc7EHXauyNrKEq0PE2ZAeU+T/F+SN1rkCJ6tAQNew?=
 =?us-ascii?Q?1EpZxoqeJjAYlDV8wm5SZfuubcdRQhmXGPT6V1FQoV32pCdShMIydAqEt/4R?=
 =?us-ascii?Q?r2LTIPqb2OiQAvKuuvnnoOuJwOwDGzlx18q6j7qPu9Uk+EA6e6HvN6ImFVsN?=
 =?us-ascii?Q?6pHDVy/k0buGM44mp7CZX0oBqL62L5fdeG0p5Kx9gO3RteJvq2byERC1vwlz?=
 =?us-ascii?Q?V6PMP5zJpN/RjDQlAm1iO1vYOmAEYRhLxWHS6rChjeUTjG8wtd6P3N5AIlS1?=
 =?us-ascii?Q?RMq30KMafLnTv7Awsyd3+sLIfDv7Qe9ZvqzAN8Fp8g0AgToVE6BjF30ZWQKs?=
 =?us-ascii?Q?viQaNIlv040ZtSYhZrWDOZqhdS50ve9qTV9WrIFa5pBNwInZdbW+wQ5O4RYu?=
 =?us-ascii?Q?EFzf0UP2FVsqfamkg92T39q316STUFB/wE1Ax7FQHW9gBhnT2cb7XW9AMiYS?=
 =?us-ascii?Q?hWtAUMMOgK2zeq6u2ej0z05RZhGlZsuHK357DnUYVm9uLjavLca5uvqMARsK?=
 =?us-ascii?Q?tc9ZgqFWcz+FXPGjZVghoJqpLnA08acSdnF7GRwpfP8E8Acy+gLOhMmifDq2?=
 =?us-ascii?Q?RIpb+xmJcxGLjxIi6B/3o85kjfzXRE0llWsHUG/Q6/vusNkzQt3i3IPvEgjx?=
 =?us-ascii?Q?yKW+DkoDJ6AXj3CNUNErEG7Wt38EM3IQMHNpF50VP0Xsz+mrfZ+inIoEMOiv?=
 =?us-ascii?Q?Tfealu5qp08agHItokzkWp0VwQKu5L4zbT3ZNJWWXQtxXpZ+ojOplm6AqMrE?=
 =?us-ascii?Q?6atQDVQ8tVyp3dZKzmd//aXzHXBpbNuSYzoB4Sgz5ocU+qR7IK7wDWs8Um6Y?=
 =?us-ascii?Q?xLpUhvEdKzLFkxm9gRW4IgvxjbXLI+bTJgK0Z1jWjqIFE1NzPjm3fAbJ6RnD?=
 =?us-ascii?Q?2z0woX4bucls6j7A/HorSyDJ7I5B+SpiN1I9fATF1+dcXVtU72eKeeayCKD6?=
 =?us-ascii?Q?YsqxjOHNaGzdC2nGFwoxO9yW0pLoI+GH4MyJwwvpmkRTQdKYBKN3HhLu1547?=
 =?us-ascii?Q?UX/AUg7LL403R1iDn9P/sCzGy7ZWCWnLXaPaS2hMWKUTtPgDUrzeZduS7l7c?=
 =?us-ascii?Q?WC/LhSIMwl1gIZ+GlDBs8OwGevSWS/UkM7ZlCkNzLYD+n11sWMbyO9w7chly?=
 =?us-ascii?Q?8NRMPHhEb6BVQ/bRhOj0pl6X8A0kIoWWeXqEpKgfV4qSNc4jEVe8frWGIziL?=
 =?us-ascii?Q?X8YTHIiFO4kyVGtjx4jWhVc3Xnn8tZIsenV2SRFe2Ed0Od1q/RDEQ2XQNLfB?=
 =?us-ascii?Q?QIX9CvbhbgBe+WbKM9RboS11OvfY/yBqr+3nC8BXmUtxS5nd5AsmAyzGahMh?=
 =?us-ascii?Q?+WRmDZJAPAZq3Sy8o6M+5pmE+ToqCWkW38CaqRpf6HUpVRtgqfbSGQThoP+Q?=
 =?us-ascii?Q?NgB3uA5YLlGE4FjdWmo2lm+QauotywEKqSkFQexIfq4Nc5VgvnLkzVRw4xEn?=
 =?us-ascii?Q?jg6t4sUVpUEekF70vqy6Ak5p6WTSW/0byAfDM1tXUKQ+O2Ht50rb7UGKmKUm?=
 =?us-ascii?Q?xvnhcwKE2xJIDHMYagiwSgZ4ncvFTsDh0Vte4YS9+OEb1SGVvY6GB8sSsf0t?=
 =?us-ascii?Q?v2ReLDg93GUTWcah5JGcNTEsTCWr933yqV5FXIbnOOgnHYvpJR9GTEXSus2T?=
 =?us-ascii?Q?o3UFOPTZnbt0T+RVyPz2hqw6put8KVKsmP7QbrwVp083Zr8fmYjALPq8B7m7?=
 =?us-ascii?Q?TGb1rrD1mg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f379d11d-def9-4214-3b65-08df4ebc6b6d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:07.6363 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bmt9y+PlaiTY3L5kSCEuKnhXc6TGbvbIuGcDmuZDJOFz2CJRCmx8aQ0sfe4KE2C5iC/wOzSosVjr2MlLGUCpwB5QgaM1qIsmfpEyP7Zy5lo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB7940
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This error is seen in build of type "minsize":

drivers/dma/dpaa/dpaa_qdma.c:564:48: error:
'dq_complete' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because we leave the loop
if rte_ring_dequeue() fails, before using dq_complete.

The variable is initialized to allow compiling with "minsize" option.

Fixes: f1d30e2786b6 ("dma/dpaa: refactor driver")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/dma/dpaa/dpaa_qdma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/dpaa/dpaa_qdma.c b/drivers/dma/dpaa/dpaa_qdma.c
index d8bece700a..6474dcd9c8 100644
--- a/drivers/dma/dpaa/dpaa_qdma.c
+++ b/drivers/dma/dpaa/dpaa_qdma.c
@@ -533,7 +533,7 @@ dpaa_qdma_block_dequeue(struct fsl_qdma_engine *fsl_qdma,
 	uint32_t reg;
 	int ret;
 	uint8_t *block;
-	uint16_t *dq_complete;
+	uint16_t *dq_complete = NULL;
 	struct fsl_qdma_desc *desc[FSL_QDMA_SG_MAX_ENTRY];
 
 	stat_queue = &fsl_qdma->stat_queues[block_id];
-- 
2.43.0

