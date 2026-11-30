Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144A0606A697
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=l13bXUvm
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 868D540696;
	Mon, 30 Nov 2026 09:32:26 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
 by mails.dpdk.org (Postfix) with ESMTPS id 41D5140288
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:24 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WkJP0H7wUWiFkbLG6kOtvPezpTQG3la3o5CgkBDFQLbdjF7kLZyo3VOT5joBR1uQRSV1b3Sme9kNHB3FKdkNB0HcVR9scdk1uW7ESA+VH51JLsC7UcKTvv9tftJEWVCDyHH1TEE6y3qaaVToWpB+CIbFeywbHZUXnJZYv05GB/LwKl6C5BxJlXwiYT7nrZERrMfH2zHeeT7afz0oy8sbKBiPW/WTTiHIXmimAoO8yLfaDc07yR9IMaM0fwdvTBnXvmtIhiibGCQGCbKzRQ5Pyabb/DTTuLCoF3hknPtjpERTn8ypjNoLiL4/cIaLCe6dPaMukykE9sfZSVOUvbU0pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6rqzB+ADPFit9+GeT1RVZAvtdzUU5N+uSBdvznE6/MA=;
 b=sGiMZ6MtX6wJQB34w0CFhmoYLMR87wSc4IZs0tDWbCACiQRHDG5rItgtf9tBICKH2Dw6TUIgxQMw6Z14H1FLC+y7XUHO/NPGhU6F9o0Ae/SCQHTqJqdeN+HI7wcu/YiaRD23mx4KJKyRoFxoq1jGd0nMK4fKjXvwEEt60Qmg5Nx3UdBUJV2Lln+JbYuLqxhRAXPk83Aiz0CHpcP6VUNsS/oVKuaGvY/FQYpN7/7cUfRWAF104eIKD/EVfQjeEIlcwFAoS/xXVXvwNeo8CKyyC6nok2vAm5vTEyjKgamGEHBgHqW8b8cdFzoXzcG9k6j9Ude4CdThpTGIPq8gYYfpiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6rqzB+ADPFit9+GeT1RVZAvtdzUU5N+uSBdvznE6/MA=;
 b=l13bXUvmtgqrymDhFdkObxo9XJyiZMk0lUgMSgrjiyqsWyYvm/XpUtUXZRPYmhnKbZmPNZkXs82MJfYI/cwRzFBsbiNKLqZ+7MKkzx0YMcyEaAIsf6JewWpe6JbP4m0GfmqfyyX/Kr0Sj6zUcqYZ4NvRKAn4EwJHrqWZTuWLwk1BROsqvACIirsUKmbOVhHEtux3oYQrgdLnF8p0466W3nKkYM/pCNbbSULTd7HZW0SAvdDUCT+OMa6q6VzHusut/A/30VVGPYBgVvb1b6ivTsLo7SUsNv7pgQx0AvNJExvFgq5UUp3qVCTMASVV9/ML6UtBEEypF1aTQfeWsifOQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:22 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:21 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 09/12] crypto/mlx5: fix minsize build
Date: Mon, 30 Nov 2026 14:01:40 +0530
Message-Id: <20261130083143.1629652-10-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 728d0069-2956-4d94-af23-08df4ebc73c2
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 7nvGvZkdRNWVm6uYKGXhfsVXi0y02a8zrzYzhyWY61dXuwD/yZNJkPVGLtbMNROXG+SkShMP+CMdnr0H4hMKXepg2bbtvjEUr26QsgQKN884N3J2XFcyiq4CylFfIGK3gmXBH1bhgOdKOlNqiM8L6cfxcYJqrNmfv+u99f3aLHzMKox6wAwZRqinkfJIcm+rFiv+3nhtIdz0LS5I1X6/dJ+k4g28mejIp/FH1IC/fx9Eft/N9sJhlQzD5qRfCki4KQkLgFLZT5zbaSXS07pi6bah2oqj9y7tPmUvPP4eWabGvW0hL6qCOPCqJHqAKL1BMVtDwZABq1304wt11cicSW/6t6WyborPanWC3l56+8K/xziYhxv6euzXbsUrRZW8WW5TGOIWyH7qpBaDJ8GRIm+w+sr6ICNx5RpZ5QI1OKjlGHQUolvu05bOENwcTrQ6Jdpn5MRRyXG5ta2FwBhMuzRD5d/WDwha8S/lSs17f1lYJzGpubfApCniCqwxTnDclVi81v9HVsXv8F1Snya5RsI8r4W/eBs6Q8LkqFPbylCrSw+K8zvy22UNf/yN41m3dBppY9rea0B9rQT14OVG2QgLJcQQn/pUVfLQMZzERkYhmfui4SjUCGIsmNLnj2lGbZJDNTkIOoreecg1J5KGFvvxd65GJptUTZv9g98gCPc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BzwpIBXnSvo+624SaUmUQ4yJY471rQPTQpgHMx2m0EoLfGt6qvof/n+uwSrF?=
 =?us-ascii?Q?SNuBVWZO+cF43EOcnvFFmhgAkjSkvZy5E3SXdQMZd1FTPPkDVgbKYbVYQEpt?=
 =?us-ascii?Q?CKMHUBb05u+U6nhkuhXSruR7gzZcOSNUIINlfq2x4NLUq2NfzUiCbSH41xtG?=
 =?us-ascii?Q?5+6M+R38HxetTu9ioWtsiA0yJ5DwfMFoZ1uFMHMMCBndM3fb35vlx3YX9n94?=
 =?us-ascii?Q?FPpwk6X7QE/ryW3k1u60DSEVpT4/H9CN0NLUTexmZY64fK2pE+jnb4+iokHd?=
 =?us-ascii?Q?tUYlgVRDIvw78HZtKJOFNPfhYjtAAkqS6NLB7+1DPWW7pbrdOcA/hKIe/FrG?=
 =?us-ascii?Q?HQZylZ1vJYMFKmnn1lbjA9GQzWUrki05oD69iMzE1QP2NNG6Zewqp7GxlwP+?=
 =?us-ascii?Q?Ego8Rb/VFLbKBJ0HawivPhL5x1UUUZSs8zKY9n6O7ihNjpZw+LxiZsJFdFxB?=
 =?us-ascii?Q?ESvU00hoFs2WJQmn08qf7OwUmBQDrqNxOXXu87gRPOigHIyltfSafRA11Z5p?=
 =?us-ascii?Q?wUCHMIMunUBgyrKRsh6ISQDEcNSrXgEv1rJWH8fEjyKLn2j86AGabbh7fZqD?=
 =?us-ascii?Q?VGrF+4U7Z5sLDapTEKHkpriNnnrmYx59vqoQnbbHRWUstAENWv7PHRo1ysfx?=
 =?us-ascii?Q?QsdCE1UduI1msgRtPlg269mK9LWn37If+/smsWb2YNxuitlfeP1wbx84DkDC?=
 =?us-ascii?Q?d4yaxFMHgvopeQD2qvglQiZMYP3VaiONDQMi9A9NC/2QTWyPf4Q4jCcPteAO?=
 =?us-ascii?Q?DoiCbNtLQCHK2Wqgu9p+mLk/d0U9krivAy2VBrKXHzZgIeRi8Q8HaYpTODeR?=
 =?us-ascii?Q?CdOUh25l41lYONgCwEbuap2zi6wvo/GkZxj9R4rKN5m6QnxvCbx5qQ96wA9J?=
 =?us-ascii?Q?gvA5enWFyFe7mbM0qaB4lG1s8JPGMVbOdmbbO2SW19/lI6zrolD8hDr9MD4w?=
 =?us-ascii?Q?qisjorPYe3Edf8un70K18OxfwrHxYzBsXayl7C1SSC3kdMm0YM/XzC6m1WA4?=
 =?us-ascii?Q?Dgg9wwlZynwUcG/mkxW8RFzWdlWqxeo202Hu5xtHKTHzGDMyepMDvRLRv5ft?=
 =?us-ascii?Q?QwGp8QvgbJvuNFthr8s7P/D89chZs9G1K1PrHJRCnb8pEJgjywL+/6tIL3Vd?=
 =?us-ascii?Q?wYNKofH3wsGFoHdHYTIDbDKc0Oc4iHxw/7QuCcGhkLeLnNhtXPXYiRTDpV8Q?=
 =?us-ascii?Q?Jte70LFWo5mGcV5FLg7cAMoheCqTluNTSEmYpn00SUHZE/C3M2HPoEULu8OQ?=
 =?us-ascii?Q?b/69X+GX4M3gTlZNf6aMMw0HEfD9otodBaiWnMpYeG8wcz4+MnGLPIAny0Y/?=
 =?us-ascii?Q?q9ZEqQqfChpjNkUBfkBpm5ETeb4KuiGQPG/CeFFvsOy2Wlld4WBkHUb66TVg?=
 =?us-ascii?Q?zki5RCCMEfg2kzfxDbgo7qV1Rmk7xxhQajd6emwF4Rm66GTFPoWdcMZM57Bg?=
 =?us-ascii?Q?6VmK8t7LLoExjOWMe45Hk100g7P0LzlOYQ1gpZF+tBQw0yNt8pBG/7E8OSS2?=
 =?us-ascii?Q?sx42E7gmrZPIFj8H5rbOeP9MM/ONKoSGeQzQwOZ/KdKvpmuZj2JS0csBoaId?=
 =?us-ascii?Q?jrnbKf+S2xMDNRsQ287/jbK3ndwcHXDp3XZ6c568gjCTTNKBxHAJqs+V2/f4?=
 =?us-ascii?Q?DkcXtSh9aP2ALhtFq05sOZoJZCREvccfGfzjBE7dBT1/vCrSmVKhtLvvdsRY?=
 =?us-ascii?Q?HAaZsC+e/ZJz7ATv18LtT9gH5Oqw6+RpSp7yvXdGpRbT03hDr4Rvgk9bpXZK?=
 =?us-ascii?Q?ept8cBKduA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 728d0069-2956-4d94-af23-08df4ebc73c2
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:21.8925 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rp0v3sVbUOynUk9eMAiFEpC8ZabvkwD1wMwlLP6uuu+rD3IwYAzx3gDpkfYZPrQVNsubsdHlQ+pU3G0ga7fY51XZy5HQHHQbLQqnimRSCRA=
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

drivers/crypto/mlx5/mlx5_crypto_gcm.c:704:20: error:
'total_len' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because we return an error
if building the KLM list fails, before using total_len.

The variable is initialized to allow compiling with "minsize" option.

Fixes: b01095830734 ("crypto/mlx5: add GCM enqueue/dequeue operations")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/crypto/mlx5/mlx5_crypto_gcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/mlx5/mlx5_crypto_gcm.c b/drivers/crypto/mlx5/mlx5_crypto_gcm.c
index 1a2600655a..e4c7baa718 100644
--- a/drivers/crypto/mlx5/mlx5_crypto_gcm.c
+++ b/drivers/crypto/mlx5/mlx5_crypto_gcm.c
@@ -680,7 +680,7 @@ mlx5_crypto_gcm_build_umr(struct mlx5_crypto_qp *qp,
 	struct mlx5_klm *iklm;
 	struct mlx5_klm *klm = &qp->klm_array[idx * priv->max_klm_num];
 	uint16_t klm_size, klm_align;
-	uint32_t total_len;
+	uint32_t total_len = 0;
 
 	/* Build KLM base on the op. */
 	klm_size = mlx5_crypto_gcm_build_op_klm(qp, op, op_info, klm, &total_len);
-- 
2.43.0

