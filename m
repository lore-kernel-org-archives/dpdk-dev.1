Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFA9606A68C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=marnqSXS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5E459409FA;
	Mon, 30 Nov 2026 09:32:28 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011047.outbound.protection.outlook.com [52.101.52.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 10F31406B8
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:27 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MJqQ2wGbLutAtpvDUfjW3PlyejH8scLDhjZ+ByN2jvnZAt33Q9AdOqG/M85ShP6yTomHf4H1tbugIzO8l1EqCLjM0LTpSyHlWsW4ji7q5/LQNuGB/zJCSqb6DEP9j7+SJQb5vZgK2K3atm0PNLG0cfEU2IB9DAtbXezZpJh/Je4wmcUVsL6MYIFwiNXLdZbKgKR3td/XaJv8q/luCPPGFLW1P/VowpMvPg9OZZ0BgAUONQGYSWavYkJHP3BP+iKL+T+2b+fqUxG/2QAVL9Lz1QjL1PMxZKO1JS156V9ulIzZH94wSymijTq00Io1roPx8JEVsLV0nxirFApgrm69pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jjOPr3k5q0KftTD4SAzbUDN03dg36YDLW6ZN0hWL/CQ=;
 b=yAfK/2xAfyO09CoBNEARCkcEJSdwUuxISbp/uP/IZx1D1XK1pBeUgSPxanNChPKNwjIbpgQeqc1Yej6euiiI/RtfrMLFYBpq59i6u1zPr5FTj7xXtjyjZo+6K3KIhIbzPzF8nbTRakvL4YdP5eRjXrhA6P1Jm7VegA3YHm4OBiu61PEQZiguJQNMWkXQLuEjJSU8rXH7cmITxro7sDSeZBBD0pSQ05UTZbF7V9txrLYyriUt5DaHsdTsDgRtA2LD1rtpRjE/tzrLRGYroguc2Z+0MEfD1VNSlXUv/L6/SOQmrCDdYqjmYdMxkKTTgw7eKQVex3fplm+cuierM7bn3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jjOPr3k5q0KftTD4SAzbUDN03dg36YDLW6ZN0hWL/CQ=;
 b=marnqSXSirF8BOLI+tqJiFYnsh5FN8UF8x7JPcvqCySicTUIcjcLwb5Li6/sN7v4OItp1HJ6q0wcwTop2FEg8cxLNc3A6y++MqB++jOzCDeZ72FPZy+MvLu5p+1RxIYC/OQOeL1V+Yg8/0m8Ik8GxuRCjhqMPTFEbcO7/EOluYj+0edLAjKS0lX9KGJjAc2Nup8zt/4U4Y1Vx2hTR2TzLMNXNyBAqsFXuWXRMXY2heNrs2AlnRD+Q0DtizKJhxxnnkTL2K7U1mf5kIKuLKsC+y56/hfVTKD1Pzb5JN2x0DpZoh0vltp0aDhTWwdzwRhNiZbqaBz8oRlM/UCZERJAcw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:25 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:24 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 10/12] crypto/ccp: fix minsize build
Date: Mon, 30 Nov 2026 14:01:41 +0530
Message-Id: <20261130083143.1629652-11-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: cc0e5be6-9489-4c31-6089-08df4ebc759f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261009221227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: OL1YIcWIgs5C3mnedRnlpfTs4c+jW3HaEu01Nk2SGic1cPwOxYzyCLBstnX0T75h7e0Yrq48nl7u3ZVphAJpBk0gqs73bH2iG4oJIy3VI/jFm7MI4PeOzVJdksb29t7dB438/Fmhd+Tu/0hTHmbte2QcNeUb4Q41KNJ2n5uUBicD6BoDw5tmMbOKJMqM7LEjd3jrsLyhHQXvEg/yTdE9ZHNsYcrSKOitFkGtKfyiKU60qPa9Sx5sw5mATW8SGeGKXoyozTkLqngXFkF4ObqtfIvIDmyUhfPzPvNxPCLzoqSmCsSPYodebyEmTjYdPNid+6ehxP7FocALWaGC6WVElpc6nx3pgJFiXlODKzPHqgsMZUNR7dDt1pq2A2rkCmmxtuUaSNxmX5FMOIQUNOWPeqIB1xsp8xTsiTg+Kq0kCboBbqyxhMwG5Ee/q4oFBBOS11Vom5zK9TP+yNApAbmomWs9a4gznWYlnbRiYgDulP6lBuOVQb7sSGji9IbnenFG/fpkPMEbZHYmWwwzigh2kAPTIXbcr0wYbwgzg0DgZAbIYKL5gPQSRyQBZyABLgMwExyGIaXBJZbK4DEtGGUEUtmmz2KjaXr70fPQYqTE/SvOvbgNUlld0EcuarhKkghV3EOID3vZSYFn9ne1FyNaxPWEcHXchQPB2ayWTcY0B+w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DlscZV8wVL64tuOpaZWeiBg4IV3cTTVPK7oc7sX+bcDpFeD1WA9iOalO4w8x?=
 =?us-ascii?Q?lKALcNFdsm0tMa5B5nqqdLEwydxJecZ1uOSKlLTIYqaDbsoGHdzerzfx5pJv?=
 =?us-ascii?Q?8ITuF9JO7mPgwVmY82mynthLAFPQ5whGL2gkYjQC5xTMfapJw4hGYd8trWqV?=
 =?us-ascii?Q?pdxFcX49VCteZ0V7Gjk6PIK18XUQigm+C48q6pFSE9XVns3zDne4w2O3uCmm?=
 =?us-ascii?Q?qIIRdeErHiqLFnHF+rWdEI9PJ9xAHGLT7mlcoY2lMqpdr6fUCg/1C2UBlPnF?=
 =?us-ascii?Q?M8cgx0csJ4+PtQ3MIKEM+P0RiFZbf7CMoZtHa7SGhIRxHRF4OMGxSuErvscm?=
 =?us-ascii?Q?lDO/xnE/k1HqhAisfWWGwrn+W3LezLjO5CMpEdwR3Ctf+EgXj/mqGUnmSUnT?=
 =?us-ascii?Q?7rxJWT+8koyeRyt2IqnoiwWGF7KjsHOIMbFjVQvTaP6JPZAE8XGwCWMEKOpQ?=
 =?us-ascii?Q?EBqoeLmD+xL7sMtPGtkdvOHa8mLZ9/SeZ87AOw3uRmTzgf4YAhrZ5dPSgUVG?=
 =?us-ascii?Q?6k5UC51obOL7QqcW4sOlGEDyQppX5pwPTgkfBssbKUHwh0+u+TlfzyPFf/iW?=
 =?us-ascii?Q?7zR3b3s0c7fHENYMtAiYnzHgTtTjA26Yb5l1QHuJRoOlF0SeTrv6Rl1LUo2+?=
 =?us-ascii?Q?HxuVok/NtxxOeZ5lM9Qc1k5Dv71la5f3OWUFQ0oK9EIOLP18B9Z1Lt4Os7QD?=
 =?us-ascii?Q?UWM1S3vn5t+CoNCuEkSRIjX6Jg9eDasdRLvyf6eZ9eGXGkyYd5ebikqC7igI?=
 =?us-ascii?Q?2phLUwiad8AIOiPu1NhU6O5jMuaRFRBwO/XRbaYvszK1p/fyfyoJqhyX9y4S?=
 =?us-ascii?Q?DMplOj+hJvSzP/gDmschDS+7LUnTNzgx3Qqi05S50ydoCn/IQyH/dgRyaGY9?=
 =?us-ascii?Q?URRR8UQI8mW4vqEovwAEAxy6ConPyOV0kIUISrYi+w5eGjUWccBpZyRfnCll?=
 =?us-ascii?Q?Jaz2oyeZzLiyuhTj/pTBQblkQPOgYX2qst2L3UOxBP2rYCPqigN8tZD8kqyv?=
 =?us-ascii?Q?6vYRghEkzRlBEL/cZDLo79TTkbucBxgcmZ/hDrtzYCf6Mp40ETOfHE4z863n?=
 =?us-ascii?Q?egg6g3noJKt7YXTiXGxayY98ptjv3V6rbYbZvz9KlaDJQhVY80KK71XeGIzM?=
 =?us-ascii?Q?YiiH9rmh+PyFCGbUmRRzHgSQhfBRXcsMIHgT9gZQfL53Id0FrZCrJQLFBBIh?=
 =?us-ascii?Q?Xtpj0G0oD+wRapos9/BASh+ZblsMgUfPRZr5ofxVNlXDg+PvQsLiXX7QJQIq?=
 =?us-ascii?Q?YoFxDYci/9r8BxiL4rKd90WRE8X9aeUMqXOjODy1BU1C58iXUWIMigYKFJJO?=
 =?us-ascii?Q?BjFNQUgTQOLDPuJAHV6AyZKZQmXyF64cjLFlLBQXFrOeixbzQlP4sqpudCHu?=
 =?us-ascii?Q?Tjxxh4Yj/oE1y7ir/bxF+xYu0adMXOEi/sON/Xs0dAhlnuqQZDqSCUkMG5j6?=
 =?us-ascii?Q?qlOL3CWLN8E8luReTC426gero7i9uj/38zOqk3YYTkWfdApsvN3ojLmDtJpQ?=
 =?us-ascii?Q?abhI+VZB07hab2krDglMHR4Vl3LMUDGgHPt65VemOmwVQ2W0pd7t4dowSrZm?=
 =?us-ascii?Q?dY3KByrAnB3u8BhBBBxmw14j6qekPeOqWKIaT00qeNm3rR1HPavvyCQYRBf+?=
 =?us-ascii?Q?IvnNx7Gj3qhbH3tV393NdH4BZlC/x66v99hWAtTQOOWS83XlSF82oGM4PCnS?=
 =?us-ascii?Q?99tzKlO4RdC01wrMCgNeDW9mVhFIr9BGUv4YwOKvn/UiSxcsZ2iS9Fcgh919?=
 =?us-ascii?Q?L/h6GG8qyA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc0e5be6-9489-4c31-6089-08df4ebc759f
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:24.8149 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BtG7IcZqSXQmAVknMyFIBjnwLcIbnd59o13+7vELdo9MyZJJRNqZWi9EHeC608WUhEx4SpgT1P6zZm4MhX/OcDnm2f67jUcGkueWL0qGrwE=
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

drivers/crypto/ccp/ccp_crypto.c:2897:31: error:
'b_info' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because we return early
if rte_ring_dequeue() fails, before using b_info.

The variable is initialized to allow compiling with "minsize" option.

Fixes: 70f0f8a8d78c ("crypto/ccp: support burst enqueue/dequeue")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/crypto/ccp/ccp_crypto.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/ccp/ccp_crypto.c b/drivers/crypto/ccp/ccp_crypto.c
index f966335be5..23a800a38c 100644
--- a/drivers/crypto/ccp/ccp_crypto.c
+++ b/drivers/crypto/ccp/ccp_crypto.c
@@ -2881,7 +2881,7 @@ process_ops_to_dequeue(struct ccp_qp *qp,
 		       uint16_t nb_ops,
 		       uint16_t *total_nb_ops)
 {
-	struct ccp_batch_info *b_info;
+	struct ccp_batch_info *b_info = NULL;
 	uint32_t cur_head_offset;
 
 	if (qp->b_info != NULL) {
-- 
2.43.0

