Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BA3606A32A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=W1Y5tKln
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BB79C4064E;
	Mon, 30 Nov 2026 09:32:22 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011014.outbound.protection.outlook.com [52.101.52.14])
 by mails.dpdk.org (Postfix) with ESMTPS id 07C7C4067D
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:21 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X1mi/COxyTYwg27db6GL/oRxCz3OOcodud7KbZMxVN+A9ANxH6WKW8h0tm6GX/G0ZBFPAOwKm0C7aMEIW5PYN2xK1GjPCAlrDjpvULaDcX6WX/uq6Teg/y4Ghm5cpV8/lURn7v2J9neWiDEk1B/+4As5NmLppd6FJFZtvHR2PMvzPRtgsioo/XH7U3pdVkvZ6fXzoU6ilSoICMnxpfElulEdFXuOFy/5dxVQLC7T9T9oF+9JeFarj6H9diXLolzgkrxnKfpL2EuN4Lc99cyrpRBRHM36hzL3KluTBzytNer98f/STlYE7qcABuWg4MDOZCA1XcaIY90HL0vzLqfGEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l/tH5l/d0hAhLpFfEN0kdMMcOdcEqVt0lFSdtZg94Nk=;
 b=MaH5TaJ/LBu46QGbf8hk7K+OUspLGRrk/X7pJ8Hg0kJMiIOuW4j7pTjLB0nD3F1a89Ajuoj17rxJhxSZ8Sz/FJnkoIwtLvm7flPZhBmCbmza4ahxrAQXAXEygttyKEdWcorvIhZqBEIcCdaZiapXOH7E6GNg39chstJ2LeiDG+koIqFJs1/s5sKNEmrVgtT9vreDvoafzfPcdAZAjUfrUGqMFwMbjLi7j5GhP2DgTOsJ5FEzYkZ31+apeLkNS4YzTIKK0Ov6SHu9csKynz25yPrsEXS0+eze7mXXskuDmUusV4SZDywKfB22f80w8T9MQROBsRpf/ZNPBMWhs4f0uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l/tH5l/d0hAhLpFfEN0kdMMcOdcEqVt0lFSdtZg94Nk=;
 b=W1Y5tKlnjkOxjwIcJGrA1OF047F40EHZCJPbvo6fQNQKXIPC0TRXHPpWh04HO6Vlkoes29IESmatm/yTN1paupvo+CBPizD3Jf4INMMA8KBkIosYkMonfnZaMtam1yW26rcp8cGuH7zCwRPPFYbZpZ9W7RQkq1Mm2bOfEGF3EOalZVJ+Kd5ULcYTNlx+LOl/oCzXYekiEPyIgx33ldcVL/QJxj4/CLFIdTJwxiCrSwt7nDIT2lchN96hUK47V0dtuY5t1z3mFvfxUhjaw006kb1f5gdKJWASlJyOuX6EdqdjPbbrYW1n/0wz4X2zygg5/cc8ske4GMUrgXXOsJ172A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:19 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:19 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 08/12] net/mlx5: fix minsize build
Date: Mon, 30 Nov 2026 14:01:39 +0530
Message-Id: <20261130083143.1629652-9-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 578888f1-f260-4e7d-d59f-08df4ebc720e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: n7xMlv+O/K6FkCXbW74ZxeIhqlcIl5VQtlvxNS0w7PXfpKxZbpi8ERWORmwFnXe/5cOr8KOK9Wwfw8T9CacPJtds4sxiKPL5PetUlimxVR/zIdqbcwQsE3QrZyT5Wsqy8mv36QWE+DnIYIqU6EI7SL8KEqVsZw8zHxDIOG7YF3ilZ86NHLdfLtZtO043t29VSYaLElSxPx5vi+EFoeOACU88S4WnXa2oaRORV5OuzbtXSvn8UDK2lrh32Q5osYVla2FA7xPrixm4NXJTl0UFERF6AO6Eogqm//Cv03m595PYIvS19issNOb6O+wVoVIZX+R147r+6t4Zf2MX/ov1TrgRxJTUWxCpnP8345DlxaEpIibKeRKM2C/T/DFlx8HpvPZPI0T2yYVXvtjG8/7hEMyTxSAuW4XwOFGAVsNxuUEayBkSwFN02HHLvD+iFFUBi1O5UH9jAa0T0TAoe0E1CAVGe7v1zdzeBC8Pb+ns+IYPzDwsFMIy8EWIwNPxlenFYLKc5E60IlRK+RsSVz+MPphOwbWMICJfvVKXOX52ePrMwMEsKxpC4EeR4DC5gOoDjShTsfhOjXfv2wcewVKv2iuEpWgkZethSZpdg0R3NRPqZRSxNCZY5cdBvF7m8zbHNsP6zYs88ZVUwtdMO4dGkulJZhlKJgY691Fw75ss76w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3zluo0FUoHH8ey5tGb105hh6IkQE1ghCCjV5h3IqT8XTrko2+ltCOAWj0NMV?=
 =?us-ascii?Q?quHYRMk/grY30rzSggqVG2Wpi4UsM2/q04Nb6HTdO5FZuhc7ozrajCRN3ZTe?=
 =?us-ascii?Q?a9l6gKEtwzmo6aul9hz6rI47Vgh+U3x7q2cVBi7H7yiqCtY0GEbmviYeUrjX?=
 =?us-ascii?Q?QNg93X5lUOUQkPPWvc2kdNYT0CzjwoOrnT0rOHqB4myfFuFyvqyl79L9B2KB?=
 =?us-ascii?Q?ga2Y1zh8vzAwVjw5wpasj4cKeusHE+J+RTAyvHs8idT10cDBVmGaom2IKFKa?=
 =?us-ascii?Q?qXSorMPAoZ2onB3B0ioSbkbTyLy+A2ZbjUBXMY6e9epuEkx9BRHAl7OZc3O3?=
 =?us-ascii?Q?BFY5eGKOvRf2lVxq9bJeVa7l2AYqKpPfOJIwVoOzc4wJ8oa1oACp07OE+srY?=
 =?us-ascii?Q?rEEuAC70IvWMLGQWQs9GAE2sGJgZk8jt4GDk3POn0K07RIM5TILLh5U2alO9?=
 =?us-ascii?Q?O4XhOmTuS8jrXScvppe+wnQr3i8tQFETYPx7BIdQbbgdd30bncuXUj6e6Ecd?=
 =?us-ascii?Q?CeOKOWgDZs6oJyx80yQ16t3c1Wp+b21KKDvaonWe1y7ezo9uU3fIUWiNC1eE?=
 =?us-ascii?Q?1X5r2xjwyiVin87GOQD3eHDf6OzktpUNOryQJGAU4XQuEhHUDNWfXvs8qsJA?=
 =?us-ascii?Q?EImr589XZIL4NCf4A5KE5DZ4wNPUcpoTRNChu1BElPUfDKmV1A7Hls7eeahr?=
 =?us-ascii?Q?lf0pgXcU+V2uQEVVQ+eD0C+4fyuAmnZ3g2U0HoAUXrZBM2nD5Xh0T6tlGrpD?=
 =?us-ascii?Q?Fg+zm0XyO/VupW5xNJ1HbiVj5KgezZ0o0Eg2/d/nC+ioeJrNOUGAVEIVAbFY?=
 =?us-ascii?Q?hjgmnige5PhmPPB5hDJSPhLOaw6p6IqHUJiCZ2rigj3z45/pZMmkECBJveak?=
 =?us-ascii?Q?REfhlKrBQBP0rJSKQ/pDaPFLmj3zwaTTUEKnBbajilhrDqftgPuVuTrVovm4?=
 =?us-ascii?Q?bIdspdRWCfUTqsHqoYwN71jPF+chwr7jKSMlGyS9JiftD9P4Df8n7NtH7nQQ?=
 =?us-ascii?Q?EnoAn6d/Icjy29YIFxVbOJ7ZtiBTsEOqbu5kLFiG6gs4P05hJFlpkSZg4NWB?=
 =?us-ascii?Q?J+RUxbxC93nj5NXHL4EVE2DZ2XKTpV1fEe3S40lmz7K3NfpRwXFLhsT3lBwa?=
 =?us-ascii?Q?fGxDs2FInipmIfs3zmM3cjUBSAMSl4kBcjX9ICOQZsrSCvxeGxlH+9tOLdYI?=
 =?us-ascii?Q?V9WGmp94jHcZRFYuapw8OTbNnh6pmIlEO6uVI4i5g5OBpL4MCWg5B81yX4Fy?=
 =?us-ascii?Q?5lPM+gd8waUU/yn+rXjM3oT6F39sr6lHHqZHuzlYE1IkXOspaGs4n7mbH1qD?=
 =?us-ascii?Q?Ul57l0sbXGNcNSz4JdPogcf+12KcdTIh6ffoeNlOGQWmZSIgsqqcsOxo/hyO?=
 =?us-ascii?Q?hhas1BBrFweP6952KJSSEgGqPRoyfupRA5054g6HeP9H75FpkWtwXhg1nB0X?=
 =?us-ascii?Q?wi2T77jqRB683VhV7pBwS8LpeM/TD20XY44asnChNLbclkI7Q5EakGGISmpj?=
 =?us-ascii?Q?CHsWHHer6sdrPC9uexqKUJbVe0q1aSmuU2CZdK7hxEkTmZfgIW5iW0gDyBi1?=
 =?us-ascii?Q?zrpyYX2sOdfBh/7VoYBXK98+rimtV1zYHs0OYZ/spJkH215kjgwZX9KUJVPu?=
 =?us-ascii?Q?MRobsZ63NO7qRk9zn7bIzG3xQyJ8Aal8vZzPE0oHsUPCSH5uOburH4ESpsl4?=
 =?us-ascii?Q?F6biG7PzEJMoTTjHWHLSn0iyNJWWkNvPd7k1bbXhkidNvlEhjNCCmXCfZFJN?=
 =?us-ascii?Q?WAxyFwJuzg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 578888f1-f260-4e7d-d59f-08df4ebc720e
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:18.9491 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9VpIu/q87ceJ+rQ0YJbgMjK8wGAl6QYHbU/+zfbz3AV50yJe7QPZcpxN8Xt/qzzfaQUvExYOQ9++7pTT+V4bSGCtfEcvZWxo1EwJtn+dgSY=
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

drivers/net/mlx5/mlx5_flow_hw.c:13656:38: error:
'age_idx' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because we stop the loop
if rte_ring_dequeue_elem() fails, before using age_idx.

The variable is initialized to allow compiling with "minsize" option.

Fixes: 04a4de756e14 ("net/mlx5: support flow age action with HWS")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/net/mlx5/mlx5_flow_hw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/mlx5/mlx5_flow_hw.c b/drivers/net/mlx5/mlx5_flow_hw.c
index 6e6bf07799..6da09bc5eb 100644
--- a/drivers/net/mlx5/mlx5_flow_hw.c
+++ b/drivers/net/mlx5/mlx5_flow_hw.c
@@ -13648,7 +13648,7 @@ flow_hw_get_q_aged_flows(struct rte_eth_dev *dev, uint32_t queue_id,
 	if (nb_contexts == 0)
 		return rte_ring_count(r);
 	while ((uint32_t)nb_flows < nb_contexts) {
-		uint32_t age_idx;
+		uint32_t age_idx = 0;
 
 		if (rte_ring_dequeue_elem(r, &age_idx, sizeof(uint32_t)) < 0)
 			break;
-- 
2.43.0

