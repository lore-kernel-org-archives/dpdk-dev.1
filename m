Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572E3606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=ctncdrUH
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4E18A40205;
	Tue, 29 Dec 2026 09:16:11 +0100 (CET)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012065.outbound.protection.outlook.com [40.107.209.65])
 by mails.dpdk.org (Postfix) with ESMTPS id AAA20401CC
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:16:09 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IG4QP47nVkVy+Hpk0GijaRdrhlhDAP6fMBOk51XrIdXJQpNxLWKhADpzN/1CUoLs+vMX+07MzmJjWbVxm7R6/8HHR4I3ooXpSp6cXhASByDiE9n7ar4VPcWo2N7JnBvHbuLHG8wW6uumhMvIGJNxAXGBWJA3krWey5eqGF34swbPUnDJRVmZa08ZefAm4b3UTRmhD31mxpkMP6E5R96trk0ZXhzmpmk0JNrA+K+7ms9pFZcTegAHVqbDs5JxiCKeSRxLynL6CbSpQVxtOKnp3bCxqRQg6WHIRb4/hDdrIHUE2pS8GDdMFYnOKAyQXWLPVtkXnVDgnOfnqpqGbSd+oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qDCC30gl3B0W2BghQDd2YiJW+Y0l6Dc3YBOXktKQ9NI=;
 b=JCndu0vihrtL+aCvnY6PuPhmy4eWbPYZ/tcvuQ6aXE68nOz76aPUK2P1FaLDi3bOFYoMyAS0JV1DkyBjQ01CViJEmhQMSv9ShMGj6q8g6jZHpKX6lo8mLhKPgOyvG8ukofD8Ue8kKjhX/jaZfbpkUdMWYk8k6dvttZX//5cB//groRamHJmP1x475gmvTp7j1VPFaTLKxdjabTQa1/CM8BbkNhwsFFHiPnjKUejZJSoiDxCtywdBRXialyUMuQPq0K2YMirrk3ASzF3Rxtzu46x+qNWsVPtPJ8EY+qOuaFzCx3pFFMKNen5YWvP5t0boHa83Su2Pqa2+ZXfrPGLScA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qDCC30gl3B0W2BghQDd2YiJW+Y0l6Dc3YBOXktKQ9NI=;
 b=ctncdrUHoVdCMNG+qsmq8jCOnQHFIfQVd4AkpMauIj4C7PIfe/iecXa5LfdxKoUC7YvvbCR13Iu670IlK9A+3kwxOpZT6W5cu6WFeYx/YFjxl/YlzSFsC5qRFl+O79JZIHvGMed/RRt0zLpXvM8+V47LIQ6kX6ZnjRjmZtDCzV8qX+KRxNzoUyInBZU654dDSrYsU9jjn6EdV1wMFTZluicwyl+x+ZyxCAK4vgOocj3Bfr8BkaRsecbBidqX5IghPSwaUcBs+iU6Q0w/jRea500dH4LBoQqs+n/e/ZV1gP7HMNuQmRWXxJYp+BqdQ94YHmyYZJkulXmKLhBx8L8Y+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 PH9PR03MB987779.namprd03.prod.outlook.com (2603:10b6:510:41b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 08:16:07 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:16:07 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: fengchengwen@huawei.com, kevin.laatz@intel.com, bruce.richardson@intel.com,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] examples/dma: free Rx to Tx ring in all copy modes
Date: Tue, 29 Dec 2026 13:45:59 +0530
Message-Id: <20261229081559.219296-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0034.apcprd02.prod.outlook.com
 (2603:1096:4:195::9) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|PH9PR03MB987779:EE_
X-MS-Office365-Filtering-Correlation-Id: 835042be-e938-4fb2-cd99-08df6583fcfb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|55112099003|10067099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: YUQ6KIvfOauJdrFZrzNR+juwcjTgJar+YSaUkov4pWcYASTnkQas0YoYI8SEui8xY/FCkCzCcBryTALarS25Yi//RgJTVd+fGlgAsRByCf38z5AKeB0gHnbNj+Ui35MBSyH69ymRZ08T4cFrXMOEUataMpQpQA+2SlCc7RaG6fRcK0+wSdFeS25QLNNwzijr7gfRNMjSkHe47k9730ZvkDujVsKYHKxf1yRYIM/LjPntyPrPLaGocRG8XMzc/JToVPOGy+HOxSqYHLS5VR+jBhlNm4f4FIfJmioOXf+n8IeIedt3xKb+ZQ+5Rc3FQ4QU6MH1ZAq4IYGnJXDLWD1P7AcjJDp2Fznb5/Q9O/8x8AxF7SK9aITA34jtAX8DXW/Hw+ny6BlXGI8l6+T9n5HkcXnog/Wjfh8X/Y885bhqp1MMQHyzs9hn/w1K0dM5ge2LTqFPUWs8ZVJC/J2K/YXpfBiCWR5h63J82lXRcoGn20U2+Fa0wubLTZfCEOAHQmY2/z+zTx4IQmyhUymq8/ayjtfzxpkaua8xKUFNioRwXPPLCX3+gKcKh4MB+hDoFUdBC/dKZAAoOIeFpzifkpU2VYpG4AJq0IuJ3Yqvv+ag7guy+ko5Stb9ip91+Xzso4tBHf1eDW77eV4fqng6DGnQttvQbP9NVm1F5g+ts+CFstw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(55112099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pl5vd2CkRMi+qQcwagH/oIiIOqme2jFocWCM/lmteJ4iOS9TVp5AGiU6UoB9?=
 =?us-ascii?Q?ryTvHeD1/sdOhp4KXVyFRAziu4aZHdza+oMGQr/O3bo1SdQyYqR3gtkl79uM?=
 =?us-ascii?Q?P2++eMcfgbWhLZ7mhgCLmczt4f2RaD94MFjfnQmGflce9tVHoZ79uZOf8sgk?=
 =?us-ascii?Q?Xc+u3e0vdv5mkQG6xn9yruJJfwLLRejAG0SpDFpJGC9Cn2WuyR5DfTGvNyJh?=
 =?us-ascii?Q?/kfGKsddcPFospxHXr0PPoWEidRXqX8iQcSnOtQaOl9UNmR/SlnOAtPY8tZP?=
 =?us-ascii?Q?LHMGXEIGLj+oUuNDqMxwpvZNSOtLTwSMpevYz4lRE1PlYf/cnCWzBA/j3kQw?=
 =?us-ascii?Q?bMHwfCLhg+W+xazEFRWA7OPvcCZN5/cTVvATrS5LweqXYBXBtJpCmFt4gGt+?=
 =?us-ascii?Q?GI14a4Nxaw7SLQpHkPmpzaDTIiyIaOI0vkBs16yWhQ3ZmDYFvl2GZHoagC0B?=
 =?us-ascii?Q?TKiGuZEn5a5MpIL8b/R4odo4uNqIg+bDHIuUXmn9gKbXiE2XxRE9cZQpET28?=
 =?us-ascii?Q?FZFxMjzVHArvzfgzNKv9YY1s5BbeImQwIL3rZ+3cotyuFQQsKIhZtPiE4gv7?=
 =?us-ascii?Q?xqSWkdDHo3WlHhqlV8CHkJ/9do2c0p8BZS83/VELPme0U0mMQGi9lqvLsGkQ?=
 =?us-ascii?Q?7eCibQcIl+SGxVlkHUhhd7fOxH9QnZ40deLT4o8P6Wtf2U9PRnW9s+L1vCTr?=
 =?us-ascii?Q?iHmyniyRnkrPu3QOgQCsSSvhCbURN+yoV3KVH87OEbF+0/W8Xak0PZGnKmD/?=
 =?us-ascii?Q?/CoHkoEo6QnwHwIF5AR1MbJA+MjJpqhmX9Id2P/TQ4ZG0mvgpGWk3tCkwOyM?=
 =?us-ascii?Q?7nEQZLj2eLEHLoLF2070ox9k+BSrVzyzry9+ePNLmXToQC5p17VMPlcV/f/v?=
 =?us-ascii?Q?ORv6zMgQAzoZpMqGzOQGFTQWJqd+VNpuE155tKDDWd5ZpFEqWRhXJlszOBOL?=
 =?us-ascii?Q?TzwaVHbnH0UQs9CDJhg6n4pj4y00SY5VCHokywn7YYgXYCTvYv8CcRnpdBOQ?=
 =?us-ascii?Q?esJsz/aJSwDO/jl8vwp84T5jKd0pztx4MpsIE6BHDefEXP5yOk22JTp5bJNy?=
 =?us-ascii?Q?6yUia5SUkmN2B6BlC7HzTFg2AWvcVKmigKiYROwpeb4NiG6t3o/I9ib54yzc?=
 =?us-ascii?Q?J6x+VCcgQTEBBQCqObAYc03c85VXzrhsjlTRhdh1lF2bWXf6zaZLYfWlUBS9?=
 =?us-ascii?Q?hZTdibGcUdr3Vpp8oAhfCi4WYPIEl96cXB4r8lf7eL1bjNlDncKYGKaGuY59?=
 =?us-ascii?Q?i7NHKxG3DBpOxmV4AUWfWPtP9j5C/HluGZpfc/x/R/LvWU1iMYR8OtkM/mHc?=
 =?us-ascii?Q?z2Cjok0xX8/U/6r/aSS/QRPo7HV2sTpxgS49IqWKLwbpBQYYlbMsQDax7KvM?=
 =?us-ascii?Q?SiD+M4vTPIGH4gmPWS5HgIySSEO8lkUSwACrNQuDltqn5sgV0Bo70tbNIthB?=
 =?us-ascii?Q?bYkTGCANCuMtvC1ICLiWrvaeenIzMOrjIQgZ0EP1x60IyfXNeUUuFGCy/D89?=
 =?us-ascii?Q?hoCHle3YBNLI4iqEirvNbil/6QHiuXeupgT5j5bHxyyKG+uV7Y6896vnmme6?=
 =?us-ascii?Q?WrxDD7d6HSz072JdG14iuLvsuZX5/DVinhRqXGVr3jpsMzcp9yDICPQM5F3z?=
 =?us-ascii?Q?LbKiv9iqgQZNzNS2fFEFHZfiIbiWVLCHRy3NKlKDOjePbweUzjES6fMT1Spg?=
 =?us-ascii?Q?MZKC399pujE9SL9D4d3ERo7SqD76QCCuh58uoQALUlMictHmbNuA4kIMWMVw?=
 =?us-ascii?Q?7L5VZTJyBg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 835042be-e938-4fb2-cd99-08df6583fcfb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:16:07.3112 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: spUXzV7NUvPJ2fNqNvD5tqRnDcFDPLUgOPLIjkhVcm97mVNFv4EX2A9MMAu3BCkzT6wsW5c3ZBQQFOgX0n97oRG355vQd8sl/m367uXCHjU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR03MB987779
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

assign_rings() creates a ring for each port regardless of the copy mode,
but the ring is freed only in software copy mode, so it is leaked when
DMA copy mode is used.

Free the ring for every port at exit.

Fixes: 81ce0906ea2a ("examples/ioat: use always same lcore for enqueue/dequeue")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 examples/dma/dmafwd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/examples/dma/dmafwd.c b/examples/dma/dmafwd.c
index fea1c3e669..8af93c19fb 100644
--- a/examples/dma/dmafwd.c
+++ b/examples/dma/dmafwd.c
@@ -1105,8 +1105,8 @@ main(int argc, char **argv)
 					cfg.ports[i].dmadev_ids[j]);
 				rte_dma_stop(cfg.ports[i].dmadev_ids[j]);
 			}
-		} else /* copy_mode == COPY_MODE_SW_NUM */
-			rte_ring_free(cfg.ports[i].rx_to_tx_ring);
+		}
+		rte_ring_free(cfg.ports[i].rx_to_tx_ring);
 	}
 
 	/* clean up the EAL */
-- 
2.43.0

