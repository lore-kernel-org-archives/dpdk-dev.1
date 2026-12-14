Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C38606A327
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=g0tOc473
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BCC604021E;
	Mon, 14 Dec 2026 09:24:34 +0100 (CET)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012031.outbound.protection.outlook.com [52.101.48.31])
 by mails.dpdk.org (Postfix) with ESMTPS id 31B10400D5
 for <dev@dpdk.org>; Mon, 14 Dec 2026 09:24:33 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vEJvMp6HVgxiPhylMH30Tj7NGhkExKglD4pU7KKV0JwMkDVEd/v143wFoZy2Bv/N4RwnFMxZ4p8xFAss5vxt0Rs4y5WA78kOCmKTlkdWRqpVtGYebLcYmilkcjqtXyAPEmxcp4UO6vmkheePHg2XgM9eLPek8iKANQI7/b8SADKo50p+i+SV30CdJIo7MuCgBiQmYSSrs7InSKj9AGAl1emq512NxNYDjo/P9GrsLAVKbkCh/yTWAoTlubEX85Yjp475TDj00QbF/dh7zGRln7LVAJZa54v2qJTWApmJuEcVEXbJjzZpMW93TsvXJsDvCGFZVpfw/lelPHYluLq2RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v9aCZOP5/XZCUWZLOuIfaTIy5tQxficwgsaqE8DKfKg=;
 b=bCki9BixS2X15qW/FOfEClV7GEI5snd1BXLzCcu7n8C7yho8imu8m4W+kOKIGSHeNWL6C1azSJO6VjAz3ub1dN7V5gvPfQ9J1Iz7DEOR1RtJX4EgBsarz9kM4DA72+eV+GElYuqhDMXRcPsBYFVPwJqPmiacs8/8r5RquwhMONgKAY2y8afHFgj5WGIS8nEDDiT1RcRFmcc40XnlnVoZ3RidhUibqWsLzY31xJzyt//IKg0fqHEQgxSZsuB9uzsIgq2niZXMOeHd7AWFcYqkOuT91e73gxCUhk7i3LywFY2e/A/4q1iJo71BmrOH9i5kQE8ThnW956BqZwgCxdD8/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v9aCZOP5/XZCUWZLOuIfaTIy5tQxficwgsaqE8DKfKg=;
 b=g0tOc473mdurqCFqClWIwpRL8t1m2IVvpRTOs9HC1B+e8aRb/OTK3UZl1K669VreeU3aCYF1NEzk8HHPR+fU3TAl3nzM+JaxvF78OuMI6h1UvVaFKrdzwZ6I4DlTqN/3JvA0R2FdrT7icTEgGdiWX336rmchMuQknDsP+kkytpZUzhpAbapiBxFalaSOf4X0dkF+xqcJlI2CS/2UMzWx+8skO0j6OX+PCw/TnfihGGa0G5oLbkyEFR0npHV8cuMO2xXFhFbrRSOXkaRJ0VspJWLtUlUzyROtggiBsVx0A1VcqsAlmivLUtcR3VaAlvDxaSZkK06LoTNoDi4idlIarA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 PH0PR03MB6940.namprd03.prod.outlook.com (2603:10b6:510:16e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 08:24:28 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 08:24:28 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org,
	stephen@networkplumber.org
Cc: anatoly.burakov@intel.com,
	Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH v2] eal: set errno when runtime directory cleanup fails
Date: Mon, 14 Dec 2026 13:54:12 +0530
Message-Id: <20261214082412.2624828-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211113618.1599123-1-cheryl.bansal@altera.com>
References: <20261211113618.1599123-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0034.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::10) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|PH0PR03MB6940:EE_
X-MS-Office365-Filtering-Correlation-Id: 90f984e1-942b-4884-5754-08df59bbab87
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|55112099003|261021121427099003|10067099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: e1DC8tRfsMHA2o97pwQ9iSTwMd5wh+lyJWxtNfqxi7iIgown5YsE5ldAlJTLAWQAg16ghyOzZG/N71ZMSP4S0B2cw69StjRUbGSlmpkLPNCtdSV80DnJ0WPUdOuiLNrzELgz+Prnt6mpftcQD0YqbBMRXUc9kcpDtXPUqtmWnwvNcF5ESRmSNcwyess0rmtASOCBfHqqdWwuxQSXKGAp/7gVaRx8aYzgjF4PHs2uVcP8lO8l255qHQvTQTFNrCc58AToB30TagppfuqcfrlyW3yS8CgGRAEA+ywRksEgjeAWe6TsmeP9qJkpk6j01UgEI8UOzmrOjcep8ttBy42FuenLbN48seEsHAtwA9oPO5BqNv0IlskcS41M+fNdDZO8UHh2M0LQdAoNsQBY2LE5efTG52gOSiIHZD1RMrJjT2piW875/oS6hnFCGzEhaQg7dUoqhf/vBO5SpemNBO3suNoMFpOf0IjdNjBNXUsmf2hFwtdT70+p+/TZ0iVQ8qMuADLgZvuAywP5PsiKnFYL9AqGSCQtK3g6dE1J8qE/DGg6KKWcNFY7tsfzQjpkpcvmZhnTF6glUaMIZeY1Oedwwi2Yp7qxuAGGGf2OXAiclTK29VDAXhINknBz7vNeNngsORaMyQaUIxuiD/XcFZgA56mOQvcHO6A94WtTT2t1uUU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(55112099003)(261021121427099003)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sJ0JOcPlofzkcAtRSaMIAmti6rAX6y4XP9q+L+p54BhepY/kSxjHG/a8O2us?=
 =?us-ascii?Q?bmd4jaXJYIVcOdCbjBSmmaJZm0ISNeSevb6sNZu7jGfTNeQsHUqQBhxCYoEm?=
 =?us-ascii?Q?h/pltXtLAjH5rlxfxRs+W+T03y3oSdgZfGI1oXaGTvcs1L0+sfy4ByJYyUip?=
 =?us-ascii?Q?6ZW8n+N4WpFD0BhOehCRD/sN33jDVXj67ULiDDqsMGBwz7tSX0tGHtfKr+u9?=
 =?us-ascii?Q?nDxfikm23DI+wgAiAtrHqI72vrl+goIvDqnM+FNys8D1KEsEkOwQe7rRUbzn?=
 =?us-ascii?Q?aYjUI4PxOLc9/ISslAjkE2Js6j0EOmbfC24UEVu5m6KotBDL9aA6zYB+/XrQ?=
 =?us-ascii?Q?W6h2OtXgJt/KvGnK41d1kkh68iPqY1XveYbv5oAK6JU1O85FtM0L3jaBJ/Ag?=
 =?us-ascii?Q?YeejE2IzYOxfJTuF607gjidGts2kOqPeXV5imfVwmS1hNXVqQMzWJ15/NTj/?=
 =?us-ascii?Q?lIpwq20sO8s3H9TZZthsrpYU4BF0nxaojyYLgPtd3U84hmjKlvjYCp0B4qix?=
 =?us-ascii?Q?cDfG10nVy1ri2Rka6gVGHIbcCcwnf0WHFiX7SNUwViiR+nO0Yk716YfJmJRE?=
 =?us-ascii?Q?d9k7ogQ8tSmGfIoo6KDActQgi9liP7BZYAAmdgWQnr17VgikxujaE1xiKunt?=
 =?us-ascii?Q?BQykNilewUTuzGlz8K6CHXVXGsBiukhEMZm5bpgN/sxHbdqjBOu1lk8Kveuo?=
 =?us-ascii?Q?mSyJMaRF0xekkyr6b9vI66dRURAgGcuRJCymVeN8ngSGxCNiNet8uwcb2XMr?=
 =?us-ascii?Q?1XJfgmrcj9/pDroUEdtVB/O6Z8k+/ypo4gXvEOdf3aOZUrmPSd0u1u+dv7PY?=
 =?us-ascii?Q?8NoKtTqBCBuJuw/+gnUwG6QDzPwB96SL3RMB1wKol28dVkIgWoYNedUeUxdF?=
 =?us-ascii?Q?++3QMbOQUou/wEih6qTjl5R8O1LV68D1JcqVbCytdgj5Fj5gS8RQb6AfSOTR?=
 =?us-ascii?Q?xYD26D6VTfHFjlRsDIfBeJIRHlpdNOJXfAiB17iorB245DidV2GRmIPKv/9k?=
 =?us-ascii?Q?iM5yru1brGy1tZUpjGjzeIBbZDmxqxMICYtWQGWjuqmZFktgC0x/yaGqDKDj?=
 =?us-ascii?Q?qUgt+TRkbfz6TkylDrm4VRUb3wII8AEdLEXbrNwDpGhlSlwrIkbk+/MaHC3V?=
 =?us-ascii?Q?EVSR9rwdWvsUd4GbBxWPFHgdMFFdsP7XkRHPCxEOamaSLwuHZQCJnMHhb318?=
 =?us-ascii?Q?62tCUbEIER+BmLZBszneudOurvLOjoT1l2jf7GEnZhaSJBtOuk/wZiZ7/ujT?=
 =?us-ascii?Q?MReLGl0sQE1EUALj9VrIyXcJ9Z4hgBa/YjkzGhbyUXzn8kQvsNokxJ7HVqAx?=
 =?us-ascii?Q?OYj8zGwbvEtgs/6q4hupaFR0b7jYwtMdECmJkIkHHSPflvt6h7AgVV2m7Uma?=
 =?us-ascii?Q?NEEBsYRt4++5dPdax3W5l2bEu4zxsafPvWX1S9eHBlFNMNTqx7fsiWmeAiNM?=
 =?us-ascii?Q?/iOfSCEnm1EfVGxvbAEZa1oo9eHaEYdqVwMo2HRLLU7wdSFtDKMzgRqULFH0?=
 =?us-ascii?Q?9J+jCEOWkjKgChShqXktcWTYqNLw/k4lX1pYyak2VxVCyRnHYcXTDSbiXKUC?=
 =?us-ascii?Q?Snjd+SBmSn3eJ4cX8G1VL84zvH46NRTAWaTyVMWrrQpMQl7lntZvUiwcVX+E?=
 =?us-ascii?Q?nrnNE677A4uFgGuD2x24qIy7IXJNdvVao06l02zanUOQn43GgkIOmIy5pYq5?=
 =?us-ascii?Q?mccVaWwG8QOm5bDoWoZ0ehI0xON2BqJUG5LOJBWCPP5NImPMwFHLh17s3DFa?=
 =?us-ascii?Q?XYdmKQ6p8Q=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90f984e1-942b-4884-5754-08df59bbab87
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:24:28.3768 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gY5XGGWPPFHi2hxxe3nrz79lHxUr3xWB5FiLLCg9gSsogp1hNwGpm2hALcestVixxLHIM1/tE0SjeV7uyUAkR14OuGdZNsEmu4eo1FUwNSk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6940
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
sets no errno at end of directory, so default to ENOENT there.

Fixes: 0a529578f162 ("eal: clean up unused files on initialization")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
v2:
  - drop Cc: stable, this is not a backport candidate; keep Fixes
  - use ENOENT instead of EIO when readdir() returns no entry, as
    suggested by Stephen Hemminger

 lib/eal/linux/eal.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/eal/linux/eal.c b/lib/eal/linux/eal.c
index 278504237d..035cb45bea 100644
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
+		rte_errno = errno ? errno : ENOENT;
 		EAL_LOG(ERR, "Unable to read runtime directory %s",
 				runtime_dir);
 		goto error;
-- 
2.43.0

