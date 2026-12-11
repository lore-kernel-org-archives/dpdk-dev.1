Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A698606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=iP2nWAIo
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0B3C0402E7;
	Fri, 11 Dec 2026 12:36:43 +0100 (CET)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
 by mails.dpdk.org (Postfix) with ESMTPS id AF6BD402A4;
 Fri, 11 Dec 2026 12:36:40 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eXVVSYBw+TEfjV2NFlai0RoM0UPXYC0aLop8z6iuPs/g5Zdwvsy0QhaWHyyDSZK4rMPc9UG2aXRkiVfW8PTLwiMyItbEZMCKsl/IFcpgSgpVg9Nk2xucnCnj3W0sEX2TnwpA7g30BbUVzJtgO2VJwL3LkvQYBXekOQby8Z/9vl8Clh23MzVdo73t3Gh+Ig4yLvkfYUEdJhJdY1U4B/9DaPDI1SlCvMy09DmaZRcig+wPI9CnqdZMp082RK8IwlcYr3lHFH28W931OK5RMIA5AUk5ysSsrxBf8ZOXXoSVjA0DDHGz3fKcuxECJEWqv80bF9lxO1iIYyCOhc7R/DzqGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CKe6DTiqtEzcRtMWVmTIUXTJO6Ik46M4m+wlAhLZRl0=;
 b=oSMOxRnFG/KNoYQcLzoB4/AWNSyPZqBvSdUmIQaItCKubP82lFPLuypys3ifOu/8Is0aFE1Yn8YyaSJ159qU7uJlDQu2x2yYrONnRfB/pFXFLN8KXNzk/yLUKXMel/5NaXGYCPMijBoTUUSnJTXPwA+MWKl17iYqxWofbE3GLsPrZzAJqtL/9scFHzaI4YAGiH9oAI+qcaEHmO0NIBM0afbJ3qH4onkeC5cbt4dAFVgbZSt8uCu4CryMS7I0W5GCEUke/m8RQtxWFjiQQyyLzuWn78oYrqVo4OHCJdKAt1MEbJ+AVLc2gAa6+9oUaTwxE7LlErrxRk0GbnTa8vntVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CKe6DTiqtEzcRtMWVmTIUXTJO6Ik46M4m+wlAhLZRl0=;
 b=iP2nWAIozBzegKUVKP74ADydnBeq8c87g1ODh1PCTN0WC40apLqaw0PXFUbv2dLUp5GvW4uYW8osiKCf8Dx0Y1xnTXHgAm93SpLPDhtKerilLI1EvEmI7uX8QZSEcBXpMrF0jtSwObQbno98HHS+agJ4yhPQteThDN22PocetFI+jVhGuirXhp8zsNqnj69OBvfCu9Ncg/zLGz6klkhzoRun3bKNQDHaDP1poLO0B0651OqFBeYYKYGHrIp43+DO99OunLM3xsJ4wV2I2BAl5e8w63N6HmqRrkUQpOccVNuHLqVxOhJCf5BkATwjS0vyidOCmFIixq/0IQjwYU9W9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 DS0PR03MB585893.namprd03.prod.outlook.com (2603:10b6:8:4e8::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 11:36:37 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:36:37 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com, Cheryl Bansal <cheryl.bansal@altera.com>,
 stable@dpdk.org
Subject: [PATCH] eal: set errno when runtime directory cleanup fails
Date: Fri, 11 Dec 2026 17:06:18 +0530
Message-Id: <20261211113618.1599123-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0021.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::19) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|DS0PR03MB585893:EE_
X-MS-Office365-Filtering-Correlation-Id: ef4ce60c-1cea-4a12-fb6e-08df577b03fb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|6133799003|18002099003|55112099003|261022105027099003|261102123227099003|56012099006|261026121527099003|10067099003|261021121427099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 6nErmwwTZmlSwj0/k6bkP0fbZw8Gp1/Iv7cjUpiKQACzUnVg6eKtTKoVjFRURteX6jbf3ThvXrWZqg5U97a/QI/ED4muhEa9a7lk/zUBTAH9UeZPBl6ucm/d7gYgQ7p31bA7XjOd4mH/FqjPINIGPCvaDjCwdpndFKdcdf0AZXhbDlMKC+S/emelC4BlsnLcJRIHSoT2qo7Iad7gzpL30w64vJh2gCgLSvJgCgvgBzB+OHeAVcR2xFv5xW8vZyEtjfSOMsdSZiLdEJPocJysSOr/Osjr6BLHkzmQV8CJnE2fkU0EWPBnv+DcwmGlU4BGmtDmuk8oE3V9w9tN2z7gB6ZEvzO7ZsMN7GQ9qxVqKNpNymwvnZhGwt+adE6ZgYdsCKCuG+5gOL5IgYosBKwK0rw8dZokzs7MIm2zVXFil9s/kTYLa+N6sP0OmDBJD+JkmatJBrHEZCuigMHqz5SBP8VTXqjb3huLfKM4kbcROj0pqJSWCH0ocLfBa28/Kk75CHfX057K+84+1vJnXdVXzkXk4yy6nMwJ46wL4rNzsULuVnGOYaBBFLyaK0+cgeh9QXRVYSKRAAhvRQzGQDeHF31jbfLGkzh3Z/zWfZT6bVATMVA8SKZv+zKJL8inWAnpUcMnmMauiIKaazFALvIUv6xiL/mJyM8ZZI3SvJAQ+N4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(18002099003)(55112099003)(261022105027099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0HgcOBhEw1qpU9Y5x0DhVHx1dWOgD29zD1rpu/+PVmPZJjOh1A44GRMkBzmZ?=
 =?us-ascii?Q?5EYI6Rb5hbU6HAQbisnqQ8KQNnpVN/rfyNK/xAWlZ40VLxzSFUx1ajtcTneL?=
 =?us-ascii?Q?OljFu/yhnZZl2F8sA5llaAgOQYDcC0fKp+BiKd4UHmv416iNwr3YsQbRf3JS?=
 =?us-ascii?Q?EMZg8uWwFV5kuX8k8JdEIVTAF3HFRJEI5su3UWMkoQHzALiaMF+95X/1c5Z7?=
 =?us-ascii?Q?9adT+ANMlO52Z6n9ZWlhm0yd+svTAwSvPDgLLOJCAoQ6Qt2Gpo5rJMsPVYWT?=
 =?us-ascii?Q?nv+ipkWIzRy6vJWyKSCzUwqYAIusYQhc5iDDH7BVhqNZzafiVRfvgwJDJS6A?=
 =?us-ascii?Q?kHb+EF5n73BJTcIvaZkxfPvDu4evbl29o38aXKrBJD+d9T6pN70NF5eyPJVE?=
 =?us-ascii?Q?+rjaSrdKB/uHCncdl7275JN0NCWRWN25kBi662xKkihx3L4gLPVx1keJrVZy?=
 =?us-ascii?Q?yATksqrBZc7zGLJdiB5+yITgNZQNd39ngvrMfD01lQ6KihUNFaqJ4VlUjiv/?=
 =?us-ascii?Q?PLXAMroqXnq505q0BibaLr4Y7UsGlo/Nsg3HxLWCqqOVEv4EbKFm+K04uWED?=
 =?us-ascii?Q?xCLSb8Hf+0kq2ERQYuaHJqAhj6AN1+TutOmTserVLOFvco2BCEhv35qAXzu/?=
 =?us-ascii?Q?m2T0rRX/ZuMmJZkL4vR5CqkQXj2C7eFHrIWEevYWi8fCceLdndM12btJM284?=
 =?us-ascii?Q?kt2z3nKMM3+6CgudhQOjU13tID3K6NaJj4sjZMPa6+0Ew+mEpp4MkSQQuMnY?=
 =?us-ascii?Q?UMvvQEBpss/DfGlkbxFox0LrSARbf91byGUUBqPFPT1AW9RSnqbY+mm5xzK/?=
 =?us-ascii?Q?3GdH9DUUOUUa4kfbEQHJLuXIGgj2q484la6cXAVSvWlYNE1cNfn44jq2V7zi?=
 =?us-ascii?Q?vkpSVxxR/i5htrdH4XVNq04w+WgutYNA6858lYAB+aUEtcMHvTP1wzFcuKdA?=
 =?us-ascii?Q?YW2cTD9/NyQWMiGrLyNBrS/KRILJ+U4lsZt7AGLlJZMTW+V1Ae5Up2ptK2C1?=
 =?us-ascii?Q?3p+bzp6ZNyrSA0hkcd/7VxcHpuxzuJXU9hFSBOrEySZevykJSdv02Oyl+oNo?=
 =?us-ascii?Q?Xm+Rnlz+xo7MAPWKj3NfW1nUnPuDECedUeHB6ZAjZvcJOKzNbDXsrJyf+IW8?=
 =?us-ascii?Q?RGBxRqq49vUwGahNFggEq+dQEYdWu8Iku7uLWd9yAeYw6wfqa0xtK0NCUhuM?=
 =?us-ascii?Q?cDt3hMUPFaCab4x7HA8ggjeZF3YFeHBUgTodjsxKJ98woMijB6N8GwGw1VRK?=
 =?us-ascii?Q?YzcY9If56IUT4u+bdLp/eL89OmhylIwCX6bOM/b6BKABw08jSL0XRaMTNRZA?=
 =?us-ascii?Q?6JjQ8CRTE9giv0oIVzSaxiZPVMD7fvFMPhGemjdT1vGgwjY039M5h7pdZS4E?=
 =?us-ascii?Q?papBORRzeLEn0M1h4drS0mJLxGlz/7+6JriyxmWH7L6Gys8OI166OitaR6t9?=
 =?us-ascii?Q?P+O0A2eVQDka/Qq2Cg4Jpq5p91CZCHgNnotCngE88LmUGE3oQ91rL91TClLx?=
 =?us-ascii?Q?RoiQk61hD/oOGJejEOWJ5JeoxNMnBxxuboKMMddmt9CqLeLELvb6JL5OFpOy?=
 =?us-ascii?Q?8DctxchokiUwVE9iBfWfqPGLn3q51uRkSqKGf0OY1Oi+eSTygUIFzZAUaWeU?=
 =?us-ascii?Q?w2XiyXEyGKezDvzq7l2tHlVMib13lcVJM5INfUyfGI8LE6Zgpy5VWflowXIy?=
 =?us-ascii?Q?e/K9rghRyU6i7SmFhlf3NqwpOO4RLKqzJauMLlL6TDx56mcX0KkmnWdXMnOh?=
 =?us-ascii?Q?qIw6nuSBvA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef4ce60c-1cea-4a12-fb6e-08df577b03fb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:36:37.1310 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3WjhapBjgPUvhLzxR+SQpK0gXYCjHYcB80/4XLwoxq0OOpsbNj0vB/vKEV1hKxMapabNPTox6joqUflql3dry+z3y/tPD7oUQ3gRA6EhoTQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB585893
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

rte_eal_init() is documented to return -1 with rte_errno set.
eal_clean_runtime_dir() returns -1 without setting it when opening,
locking or reading the directory fails, so the caller observes
rte_errno 0.

Record errno in each failure branch before the log call, since the
log call and the closedir() on the error path can change it. readdir()
sets no errno at end of directory, so default to EIO there.

Fixes: 0a529578f162 ("eal: clean up unused files on initialization")
Cc: stable@dpdk.org

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/eal/linux/eal.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/eal/linux/eal.c b/lib/eal/linux/eal.c
index 278504237d..9d306d7eaf 100644
--- a/lib/eal/linux/eal.c
+++ b/lib/eal/linux/eal.c
@@ -92,6 +92,7 @@ eal_clean_runtime_dir(void)
 	/* open directory */
 	dir = opendir(runtime_dir);
 	if (!dir) {
+		rte_errno = errno;
 		EAL_LOG(ERR, "Unable to open runtime directory %s",
 				runtime_dir);
 		goto error;
@@ -100,13 +101,17 @@ eal_clean_runtime_dir(void)
 
 	/* lock the directory before doing anything, to avoid races */
 	if (flock(dir_fd, LOCK_EX) < 0) {
+		rte_errno = errno;
 		EAL_LOG(ERR, "Unable to lock runtime directory %s",
 			runtime_dir);
 		goto error;
 	}
 
+	errno = 0;
 	dirent = readdir(dir);
 	if (!dirent) {
+		/* readdir() sets no errno at end of directory */
+		rte_errno = errno ? errno : EIO;
 		EAL_LOG(ERR, "Unable to read runtime directory %s",
 				runtime_dir);
 		goto error;
-- 
2.43.0

