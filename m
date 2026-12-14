Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2947606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 06:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=KOUUVbVz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 875C540655;
	Mon, 14 Dec 2026 07:17:39 +0100 (CET)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012018.outbound.protection.outlook.com [52.101.43.18])
 by mails.dpdk.org (Postfix) with ESMTPS id AD3EE400D5
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:17:37 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t+RR6gGRGdHjMCn8cr5EbNbQiMpi0qQJM8dCvWK4WN5gVEjnlRRzHshPJDF2k5uYM5A90+pW3OI4WGPNG5njl4S0XJnf2q5S6h77wFIeNpboKw6KrLm4WAJYkQBfDWwUQUflJWyuH5F8qe7KTxbi2tKxj+nW4h4feeBoE27TqF94aUFLqy8UkG2X/ZZiMg1udxcooyIQWEfkdRVadODOm/R2+ODaHpyVU/oN/c74DWv2OU0GSQ6gvGH5MBks5pUePxmK/iBZg+WCSXoMU0CXv8yfHovfYtD79soRQKOKXvlmezh2VF3bh2qxmie6sQYh4xczb+vASVaGBtmI/ADa4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VTOufPHjXmqNNYTasKBMR6jHVD8t4YXyJLzGPM59M5Y=;
 b=cJ8k0rlrdJ6T3aHMMKd3utIv32jVP5T8K8SQ1uN072Ox9I3NXVmOomvPKdj9poX5RLQQ5c0d+aJ9fR04HC8X7H7dWeAqMlx1pdixsJVSjVF6qDmo5l/Ddhx6rKGZRd1pMPnWUWcXrq+BqcArLyANk7IExcC5Tm1Pk7Xma7BQBxEc3t9fGNnju2h1pDIvfXRbod+8p1Tc85pLYd3Kf7fot8sC7vFQNWWOuqZFRWTe8xrI2clyVq0SuTTqoDUMz2ZQMLfAQiCsjMqVWEg+i5MynL54e3X309C+o7ufMD57r5bHFvqXiYwz1lnvBWuSpaOL/7y20zVd0iQBAFC+3vqqtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VTOufPHjXmqNNYTasKBMR6jHVD8t4YXyJLzGPM59M5Y=;
 b=KOUUVbVzbEMcEnkZLJHjE0ABcfb/kFypQufUdNSuxxETh9ZsBAt9fl3RQJh45EpUvHuKhI/mB28q1E9s2jEG/Czcq8fBgYX+WFcHkNFVYtG1mfRxvVKuYxVdGDve7TUqpROOGK407TwefAfE1Zh/g5/e0KUBe7lwAfPzZAsYT2CtQEdKZpDykabuMIgFsMBukSuYT4/D5SGqzApB3A84mSCxBoVIV+AfoRuoag+UK8sLdlbdNV+MoeqCzqBv7cOeWAC/6F3KKkqSPclJixCMC03pBqNuLB9bbD5whJg3anotazcbUJeV+1JzHzL8tcADs58WNy8SF4vcIzKggXgC6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 LV5PR03MB8410.namprd03.prod.outlook.com (2603:10b6:408:35c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:17:33 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:17:33 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, stephen@networkplumber.org,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] eal: save errno before closing config fd on reattach
Date: Mon, 14 Dec 2026 11:47:19 +0530
Message-Id: <20261214061719.2581965-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0023.apcprd04.prod.outlook.com
 (2603:1096:4:28a::23) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|LV5PR03MB8410:EE_
X-MS-Office365-Filtering-Correlation-Id: 69c766b8-796d-4fb8-467d-08df59a9f0e6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|55112099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4ukESsHnlUt2UI3YnIag1Q/n/K5kwcnmX5P4NTneXY6ppJm+DbDXl+099zJJlcmJoOjvNMKpPTPofYJSirejuMYUdJDymaQuMBcNzwFKs5uh3Fb2xxyCYOICvtc+AqoUZlTvTA+COrcwFIwZCnI6f2JdofQQj9WsDdUOAzO8VgyZX38/KpeTyWInqjhmXQiRxtBZ+oDz5BfAbiVAKetjVTcMbyNX3xkdXp4WvfNqQYex/q+gJ7aYzsQSkJzs/Iems6QL2kGnzRgpeSlOSmqND9BEUbCrNvSNi2oTxCdWxIXnCeKknb3yPN3nK8wj2wGvhBCzaCLSVL213h+ni/0Wa7HWME4suESnBSrq2EKpiGDImS70LgjgxRKi4w9CiylBkbpViTysZGrsvTnhBSYBXpd/k27/rogF6js0tiHUnPiEEF8r5lwn/WfDk4CJP5JxKGHhlclfpeow5MSbn0Nq7QrYytKo6DlqB3ytoYzRR5sCVW3GjqjP6dF88IB6l6eiVxNppZJxKAamHRx98qJcnjHc/+rv0j2PiniGPoPupMKYIOIZT3jErjqp7Uz3wWJEi9Wnv9m0Ayd6os2OporvsBZayDUiQMtXmPLCuiHpqLxE6uVCDrt5QwsFp7xmhp7YdoFyydNhRAPlAIV1CwYGXPs8Lifg8vh7lZFYd03T5co=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(55112099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xCjGZUoxj9PkxdOKCLY6uUz+V9rawcz4bGCIg/mXNAlMXUVNCG5SMJLHJiwT?=
 =?us-ascii?Q?nO1KFLxgwH7tJQOXIMgU2e5Lmy1mlOoOKiAI4cXAECeqtKFfNIHswS8VD7K2?=
 =?us-ascii?Q?oUZOxLM1LiFA9Xu9k28v3SkQ98+t21OIe5zjMjFkhIbwfWupWpTgiWTh7dVJ?=
 =?us-ascii?Q?g2ZkbteU5UyCxrc19RndpUIUBSI4kXX6BjyFrprY7LFiwIWXs0mRX8N6CYn+?=
 =?us-ascii?Q?VQr8YF9zAWtQy6yMOGLtNaBgXSj6AJqbNMczqO5UC2dJJkGuv9F4QbTc272t?=
 =?us-ascii?Q?Ce6MrkeMvRvXq48b2uwVVjZ9HTrGplMVsNVLuD65AYQ/Hk5R53ha4ZfcYYgw?=
 =?us-ascii?Q?Z32jnIoGGOoR3rLk15X5TM6sXCGofYAJV7Mg6AHKLQPNwHxYj/vmnx3x3Odh?=
 =?us-ascii?Q?VLgL659+x8aJwiYVkWb8HKXvYYCMtVUj60Y/JYa7I3az8pBDLwLnsz5HeTE0?=
 =?us-ascii?Q?vKZIuK+5BQqZhbB0b8qRjmNpb/3vN/tefNcowgImGJ4hUoI+NKDfX/ihZ6XN?=
 =?us-ascii?Q?gN1kKo6jdV2rfp7AbpKKsROA5dM0gxEwcXXzqG4SrAQQaaneql+GM4GXcdAh?=
 =?us-ascii?Q?AEmr2DgOhlKRx1uYkueW2nyt3Kq7ee3I2WIHtKCHOwrzcdLeTJiHDCGPs++V?=
 =?us-ascii?Q?DFHeQ8EXfFPZ8M/m6p9eEVUDEnOKycf2HATP15I3ITGoDED4v4vbbnxNbrkc?=
 =?us-ascii?Q?ebYDuXaaGYV9Dif45hTNFV2T2nM/H+Jx0JmhUtuxJ0C0ol4R3fVyomKM8fxZ?=
 =?us-ascii?Q?+s8IXRR8Am8J0pxKPXLag8s5LtFzf8QkwoN8QNiDT/GJ7YwKHVy8eEpNsLU/?=
 =?us-ascii?Q?1RdDb3lCp4dpvjbZE09bynlzvEIdFsHv3hy1CHMAcHjz0oqxMcqcQeqoqw7f?=
 =?us-ascii?Q?BKROhRpZJGuLeTMvvvp5LJahq5oTbrn+6EjoBC8/Q1iF7JY6RwrMfyhVs68l?=
 =?us-ascii?Q?A6i5EHTcTmgGriTmxJehYwOosVTN91aaAsxIgP2r4JwQnWIl0equopzcS0/u?=
 =?us-ascii?Q?4XMXBKsDulBYe5sp3EHgMRJQfDY/AIMFiaZbw6k6701k88Mf3DgLv6eFxgq8?=
 =?us-ascii?Q?sDaCkqaaK1Drl7zIxqkPlpD5Uppgfyy6DPf4ZgOuj9Aje7ATiTwNYXqH+Qwy?=
 =?us-ascii?Q?8/x6TLXGFBle6ON4YRUEsyeLqf0SOgaVBamkvBCpAzo2Yv5zFRz+onk4BT2i?=
 =?us-ascii?Q?/KDcMKQQZ67m6FOkSANeFuZfClcFMaAu/d5hz8XTTb1ZXRvnNMQMorkDUM1E?=
 =?us-ascii?Q?nAXlc4+tiyqgrdSlHMdLzoqjXD0aJlQK5zatPWvQi7ssSJk67gysLGwySLPZ?=
 =?us-ascii?Q?JBOOkep92g7bpIZPRWG4r7OJYUzEhreCrQJ5P4U2ijziOElS6SpxLey+GndD?=
 =?us-ascii?Q?oXc9w0N2bV/QbkIa9+ZDzKldGFIG6tPgeJ2345Hx/PAVtlm698g0qqM3iIc0?=
 =?us-ascii?Q?tiNWRa+NHCcW3XjZKj5rqtbFvVpw9mSTmEaVzscsPwpjWnBHndPF/HO550fM?=
 =?us-ascii?Q?b4pZBIHJsVbmYc0ur5Q/VeWsBKGDuQs1pcBitd2XpYlByHIWyuKK+h4DbE8D?=
 =?us-ascii?Q?4Bkuswh7MEbZxlLs93WfuL6Ff4s1ACS+kxgPQNTpqg6Lc0EELzFSorpkof3s?=
 =?us-ascii?Q?23IXZAkJoJL2IiNWfocVCjZih1xla68oisDZe1LNiRCr7SXFZZ2a9qGiM5Qw?=
 =?us-ascii?Q?09niDvf2OMRCkmzsYtCVoXtzdWS//9AYX+1E9ZPPsuiJkQo8nmHS+qK1/V54?=
 =?us-ascii?Q?juptFVLf9Q=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69c766b8-796d-4fb8-467d-08df59a9f0e6
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:17:33.8147 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NdkpF9KxJSKy5nVGgTAu7ZWrl9NM3dYdgjTsl8FDwyq+WJhKOdcL2vzQVkBrz32jBYBv+0JagclCFueEFA1BH7i6tf+0aWbeK9E55PVYazs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR03MB8410
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_eal_config_reattach() calls close() on the config file descriptor
between mmap() and the check of its result. The failure path then
reads errno for the log message and for rte_errno. errno is only
meaningful right after the failing call, and close() may change it.

Save errno right after mmap() and use the saved value, so that both
the log message and rte_errno report the mmap() error. The same
applies to the FreeBSD version.

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
This applies on top of "eal: set errno when shared config init fails",
which adds the rte_errno assignment next to the one changed here.

 lib/eal/freebsd/eal.c | 6 ++++--
 lib/eal/linux/eal.c   | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/eal/freebsd/eal.c b/lib/eal/freebsd/eal.c
index e3e4a3203b..1bef2cae5d 100644
--- a/lib/eal/freebsd/eal.c
+++ b/lib/eal/freebsd/eal.c
@@ -227,6 +227,7 @@ rte_eal_config_reattach(void)
 {
 	struct rte_mem_config *mem_config;
 	void *rte_mem_cfg_addr;
+	int mmap_errno;
 	struct rte_config *config = rte_eal_get_configuration();
 	const struct internal_config *internal_conf =
 		eal_get_internal_configuration();
@@ -245,6 +246,7 @@ rte_eal_config_reattach(void)
 	mem_config = (struct rte_mem_config *) mmap(rte_mem_cfg_addr,
 			sizeof(*mem_config), PROT_READ | PROT_WRITE, MAP_SHARED,
 			mem_cfg_fd, 0);
+	mmap_errno = errno;
 	close(mem_cfg_fd);
 	mem_cfg_fd = -1;
 
@@ -256,9 +258,9 @@ rte_eal_config_reattach(void)
 			munmap(mem_config, sizeof(struct rte_mem_config));
 			return -1;
 		}
-		rte_errno = errno;
+		rte_errno = mmap_errno;
 		EAL_LOG(ERR, "Cannot mmap memory for rte_config! error %i (%s)",
-			errno, strerror(errno));
+			mmap_errno, strerror(mmap_errno));
 		return -1;
 	}
 
diff --git a/lib/eal/linux/eal.c b/lib/eal/linux/eal.c
index 0f83a959c9..47d0cb6a4c 100644
--- a/lib/eal/linux/eal.c
+++ b/lib/eal/linux/eal.c
@@ -308,6 +308,7 @@ rte_eal_config_reattach(void)
 	struct rte_config *config = rte_eal_get_configuration();
 	struct rte_mem_config *mem_config;
 	void *rte_mem_cfg_addr;
+	int mmap_errno;
 	const struct internal_config *internal_conf =
 		eal_get_internal_configuration();
 
@@ -325,6 +326,7 @@ rte_eal_config_reattach(void)
 	mem_config = (struct rte_mem_config *) mmap(rte_mem_cfg_addr,
 			sizeof(*mem_config), PROT_READ | PROT_WRITE, MAP_SHARED,
 			mem_cfg_fd, 0);
+	mmap_errno = errno;
 
 	close(mem_cfg_fd);
 	mem_cfg_fd = -1;
@@ -338,9 +340,9 @@ rte_eal_config_reattach(void)
 			munmap(mem_config, sizeof(struct rte_mem_config));
 			return -1;
 		}
-		rte_errno = errno;
+		rte_errno = mmap_errno;
 		EAL_LOG(ERR, "Cannot mmap memory for rte_config! error %i (%s)",
-			errno, strerror(errno));
+			mmap_errno, strerror(mmap_errno));
 		return -1;
 	}
 
-- 
2.43.0

