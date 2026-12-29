Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3227C606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=T5TYfKhu
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8F77F401EC;
	Tue, 29 Dec 2026 09:15:46 +0100 (CET)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010029.outbound.protection.outlook.com [52.101.46.29])
 by mails.dpdk.org (Postfix) with ESMTPS id EAEC5400FF;
 Tue, 29 Dec 2026 09:15:45 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FYG8fgFmXh6he6rBDAH7q/ZISiTVOTC0ZQzdgSLb/QBcXGTUkPlmBxTup8kUTdqrdrgRx3koitTo7FMxdGUSRBciEN/QVHyPfdTgAxrDcQtWJ5L4bLNyNG2f6fEnHYaz1MhVseeBc2sM47ytyFQWV6jYQGBmobE5+ryh6D5gjj2uSU1MMkGnnRC4ET1+QCPWY4kABzk6YSnGcOj+PmAOVNmHBNthrQdn71aHakDpahw5iAIhs5K5hzP4xy23EBg9wtkZOK0Smx995Qn3myU/jqsEBcg4c1C9elmgGZyISK/wHpi7UgbAuqlRfVQx8yBN23SJKTHsnSJl117BlO4+aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PyVL473pCvFMo4JElxVs/yLu9aC99jb8UhYmUs4/mp4=;
 b=tf4JjLC82llZ5JxOtffPauNUeuFne6NM0r+SUlGA9IMmkdL5hV2iQj5uYEh4YAw4zXb02M1pkiuvyzn94eaCeaIQu3vCWBASJZp1rS2+vulYI4e/xOntlKfU0cf08f6QZwxDTkiu6S+r6Y/bziXXkIXgfrRjDMP+4XqXE4xPi0LHyu72iw443+BcrXoF1r89l4DjBYY8BU0v6TT6vxI6keGfIoBNC7PTVC9OEMciiPmlWkp0U8IefRDT33K+aeHjy7s2lLJGadIJ5+GWm++UVznaX7twrrT3JhNIA/EUBTwFLY26S82zvQq+uCaK9FrOXJaZ9bokJBEo0C6xvku7sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PyVL473pCvFMo4JElxVs/yLu9aC99jb8UhYmUs4/mp4=;
 b=T5TYfKhuL7zch0mP+IWBniGOtBevIjPkwHr6iVAiCAQw5B0vH5hePaz6sQ57Tin4FBru34YIVOQLVx12guCi7Sy3OQH1gG9VYMq4qAPEPzaPVWE52ce1LpUGzM0BwdWlynwbgsEV7wh34EODR8sDL90/eXPDBgYTvi0kLNKNLGETMEJ4cLLO1tplhx/6mijmaPlbRgJ1CYIYjgBAFh0RRgJRKzDdvMjQHi/V4KtauvX+gfyAEODdow5OSZl1lzlsMjgHgopWC9JDmR6B23qgqAap6Vc56/Pg9e5MR1opQMNdzHQs6wPr9LwyO+asxLbmtKw4my/NXlbmLX4sgeHZeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 PH9PR03MB987779.namprd03.prod.outlook.com (2603:10b6:510:41b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 08:15:39 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:15:38 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: fengchengwen@huawei.com, kevin.laatz@intel.com, bruce.richardson@intel.com,
 Cheryl Bansal <cheryl.bansal@altera.com>, stable@dpdk.org
Subject: [PATCH] dmadev: guard device iterator against null and negative ID
Date: Tue, 29 Dec 2026 13:45:29 +0530
Message-Id: <20261229081529.218852-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0039.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::9) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|PH9PR03MB987779:EE_
X-MS-Office365-Filtering-Correlation-Id: 71629d72-52c7-4827-788d-08df6583ec22
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|55112099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: jtmk6S5NrJT+CdLrW0frgH09ATESC2YpaNJsiGH3oEoBpRoWkRyd2gM91hvd0DYgNHpthdoeL3Xh95qdJ9q4wJuNgWmkfJVb6YVhmOxF7Oior+lJqJN8KXOoIneXuJC23FflxfA6J7VaErnNGwe6+nX+RIi10a3kBMFpyuVIRfGNZr4++cWpBEu75Rqy4NY3P7OzXDE3ndSNJkxUO+zBg4Yjfy0aQhIj6GPFImd8cz6rtbmA484NC+ctKnPWne1Z2WpuNUAUKhgXT73gt1UYf5qacdr+ulsAFsz9jOSGD6YYHrgXajZsnWJd3ZWptQJlqmMbVW0Ctw2OSY3CN8CM6/BY57vb4g/3Be6QLE3mWUG4Llw5zz1j0op73eMTdX/iRm0z8KE3rP3KN6ALHWo/63cVD7Ujmj5TsCXKEYv2Wowz4VdH3gR//NHT3hc3FfLXYyuKy+yf3kl2PAfq/5pWfPiCwch3MSFTbZp/f71ibAs5P+5U/z5ISFO86Xbu5qyGmrKMpu8EGlQVOLeSZlvAB0uYamBI4NUgAeSdhvWAaO8DJ1Gy48lWT30ldlE2/rcdi6DkftctXkJFwrplXXGX+bCjKQkYo1sXsTshwW+7J3/J/zN7J8VhoLC397wXv+cqbSyfiyhGuT2J5dIuAxOOAKgc6N2+CCgugYO6JY32VtQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(55112099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PsuA7zefQrY2gUs5iFgprhRrUrrnQ6HlDvOeNNGq1Uo9RriNayAJctozRO0X?=
 =?us-ascii?Q?Poe3D7zdoKfnQNiHNxaXeh6RjNdnEM32LPWiU005DmYnEEVoHXCcdFIW3n4s?=
 =?us-ascii?Q?siso9+LY6soIYsjUy/6GmwdLUtU+GH9hJddKWTHQIZ/gpmGcZ/ByLcyOICpW?=
 =?us-ascii?Q?F5lzsxm7AExWZbQvlbLRnkOTsAAiGNnyPGdNxQcpUgzgj2B/6IOYcGp5EzXa?=
 =?us-ascii?Q?CFOKEP8SzJv1B267Wx0RJajgrB/tWPknK/H6+cRosnL4ZXNuFBsW+3zj8CFo?=
 =?us-ascii?Q?NP/JT7NVYAewQ/yJ6GmSO6O0rgd0rUG60orcFToK1OG6NIS2ASHLbqyvvfmM?=
 =?us-ascii?Q?t6dG/ViAiuB41kzm0ZYwIY2nx99mcbKkuJra1FyVkC2qQNMlrpGRuxjQJ2aq?=
 =?us-ascii?Q?Y7NK77Pv8mEC0mDliRDGhr50wCOLY6fAtM/a8w79AdmTq9d4kajEREZfl11w?=
 =?us-ascii?Q?Jratp2MeNcKlm9zsS6ZdRr0uHuvCHWkbZ35z0dAmY33g9f2rBsDPmZTFHOwa?=
 =?us-ascii?Q?BwMLrMXvJxrJVYH/pR6hU18NNEZAYVlGp7Uqfp4evaoUj98MmC3iVpNCf+Hm?=
 =?us-ascii?Q?6PhMfHyLUKPgMhPxeOzYFeRpA3VvUdyI7f+TTmm4rpqNNfyi21jZr8q55zHf?=
 =?us-ascii?Q?Jedn0YAHaUcbMJ+AahChZEumEAlFP78dE1QFGd5G/fIGZPzZzuJTNeK+Ylky?=
 =?us-ascii?Q?AVX+doB+Q6CmnfeQQRqB9dt2QIPkvhvZDzeDYuouMn+sT/1hTI0hN/nkplcj?=
 =?us-ascii?Q?n1PCRz68Z0bLIV0pLvACEnzLSdY+VLPI1WsHN3xav3EN+ApgF/jq8gtzzCRE?=
 =?us-ascii?Q?s+s7NXCUeWXwLI4rfDpjyAhHvaGNVN2XpYg9ggcg+7mLmt6dw+m3PcuUdrFv?=
 =?us-ascii?Q?7Cy4YeR53uxjWc0EBCtfZYbrkG2tT7Gr9RqfXD4erDMjxxaMIVf3c8kAZUeB?=
 =?us-ascii?Q?yF/ppypQ0uNiDF8PSzULZFct1o4Brd1ca1+OtsXPw9DIVGqptOyLeO58TAu/?=
 =?us-ascii?Q?v6UwaX0bM2a2PdTptCVV/ZFkmagCkpZWv4SBN60WniIXhcEECjmVsma5K8K2?=
 =?us-ascii?Q?hZoHFcJoRq3fOidaPC7gEhYTtVUAxSxtuT+pnTRXArlbN8osHwHibnXZDw/R?=
 =?us-ascii?Q?QVE7xz2LGMxB+Z0C3hSc+XXtaY0VN9vgtteZqzWo0UbhLMwWX04mKyULmTGp?=
 =?us-ascii?Q?Gxv+t7NYXraDt4rOkalStO4CQjXY8mSkSds2v6A8ML5bKsZgcPLJUqHqHg55?=
 =?us-ascii?Q?GOPt2XiGzN+HbcKplqx1snXDmYOKPbl+uG4vjH5WRqpAPTymvxJ0J6bxXr+P?=
 =?us-ascii?Q?C5rf4GIxJHM4jGtFJqWpfL/GnvyFx8PadCykLTXBt4lVSW4VotwykGl3thsF?=
 =?us-ascii?Q?atEN3OzwVeQLHwQD1b22DjGlgWZL4c91ExTbnA0PhKUpEzOEC0tjeFrf1kBF?=
 =?us-ascii?Q?tF7V++8KFhhqCwZJK2T8h/10VcWH0dG+aNwJZoOdO0BXRAnDLL3cgs6KF5vE?=
 =?us-ascii?Q?06lY219F7/PYEBxd8RBWyQNgPtEe7tCPNyzpL/zm0xybgiGVbA++2qHDIM+a?=
 =?us-ascii?Q?PpxXz+HOqaQCJDEsQPoCaiEruC909Zlzvp5s5msnEzgixITJJtyu3aLcDJzc?=
 =?us-ascii?Q?RbYEM1hOxxc9h7UoMWLmc8Ydt+jeAfWHYu8j+oHMjnn7o86N+KMxEFiY9ceZ?=
 =?us-ascii?Q?koI2O+KEwwqEPn+nkZ/HAx9674r3xztLwgzi8QFYQ13KQ/PyTWgUzyMo842E?=
 =?us-ascii?Q?777cZDXjuA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71629d72-52c7-4827-788d-08df6583ec22
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:15:38.9318 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jMQh78ZJZLE7P3fCiaXQeR0xqmy8IpcPqdfa1UgD2dTKe1FlFcSAuSk8BzF7W/uuomTV7ZnwMOUN9Zkjkw0RZ/0UKIjRMY4iX1ZsTmysySk=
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

Unlike rte_dma_is_valid() and rte_dma_count_avail(), rte_dma_next_dev()
does not check whether rte_dma_devices has been allocated or whether
start_dev_id is negative. If rte_dma_dev_max() is called when no DMA
device is probed, rte_dma_devices remains NULL while dma_devices_max is
positive, causing RTE_DMA_FOREACH_DEV() to dereference NULL. A negative
start_dev_id also indexes before rte_dma_devices.

Return -1 when start_dev_id < 0 or rte_dma_devices == NULL, and fix the
return value documented for rte_dma_next_dev() from UINT16_MAX to -1.

Fixes: 190f7e84c338 ("dmadev: add device iterator")
Cc: stable@dpdk.org

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/dmadev/rte_dmadev.c | 4 ++++
 lib/dmadev/rte_dmadev.h | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/dmadev/rte_dmadev.c b/lib/dmadev/rte_dmadev.c
index 2311f01906..34c5a99a04 100644
--- a/lib/dmadev/rte_dmadev.c
+++ b/lib/dmadev/rte_dmadev.c
@@ -63,6 +63,10 @@ int16_t
 rte_dma_next_dev(int16_t start_dev_id)
 {
 	int16_t dev_id = start_dev_id;
+
+	if (dev_id < 0 || rte_dma_devices == NULL)
+		return -1;
+
 	while (dev_id < dma_devices_max && rte_dma_devices[dev_id].state == RTE_DMA_DEV_UNUSED)
 		dev_id++;
 
diff --git a/lib/dmadev/rte_dmadev.h b/lib/dmadev/rte_dmadev.h
index 8d318b8860..4fab8e604b 100644
--- a/lib/dmadev/rte_dmadev.h
+++ b/lib/dmadev/rte_dmadev.h
@@ -210,7 +210,7 @@ uint16_t rte_dma_count_avail(void);
  * @param start_dev_id
  *   The id of the next possible dmadev.
  * @return
- *   Next valid dmadev, UINT16_MAX if there is none.
+ *   Next valid dmadev, -1 if there is none.
  */
 int16_t rte_dma_next_dev(int16_t start_dev_id);
 
-- 
2.43.0

