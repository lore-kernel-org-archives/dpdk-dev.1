Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC88606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=A6d9rmop
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6DFDF40204;
	Tue, 22 Dec 2026 11:34:51 +0100 (CET)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022133.outbound.protection.outlook.com [52.101.126.133])
 by mails.dpdk.org (Postfix) with ESMTPS id B90DD4018C
 for <dev@dpdk.org>; Tue, 22 Dec 2026 08:10:53 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C6NMWc1doA4HKfSWr3uf1w6chjS+rSjaNsdJlm00cv7c+5mdilsOZjF69EY8+ea505O1avT4poubCOuYZPko8fFFQu0tQXJvKCIZXKZX+B4KQ3bn6ITyNBsViysZvmbjviNp0UdhI3AHngWGPvsHlcHUHBGJUpmVuLAiJ1wycq1YtFu+FC3UWiWc5GoKIgF2EFV1IkoRnwE+WAYS90NCqIV/Jwt1z9Kq5AQD9CFZazf6YzIz+JjVfz7IX1wGay64qpvpm1kc0XJNrHh/xiyGIU85CSYnxhUXyVL1VA53AllJ+kKxfjHKCdiZB1nrM7+TnT0YIBHpMlz/NmbzBj5E6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iH5BtRUB36xJ3ejZRnoPf/sU/F1ZWeMlp5QrL2dTqRw=;
 b=HpWPdq28HOoeGtoCzR/f7LcLeeHYPnlH35a6DdGywwUPLaCUYeXPkEti4SqWxmrcDii2q1FdQ/oTCtW2vaEgzUDuKuTJmdGMQHVv6lJakYoa/G3aN7pTevb/fEuf6aaK9QgiK5taIx7jSvXVX/20f0TgCGnTL96ZuH/I0wqos2a5hn8HpCflyR5khcnmeJSRj7GDspvfWYh9IDfwHwiTHYDE7ZPeNu3O09X0Ott9Frkkai+XUbcr/FoMg9+QJOPgMIjGcnFlwf5Wq5v4CNEL8/vU5TLBd+UwHepYsctjyHYKnMcMeBTcurGAVFnja7DP3bLHUUKW6yWAGeqmgaaTPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iH5BtRUB36xJ3ejZRnoPf/sU/F1ZWeMlp5QrL2dTqRw=;
 b=A6d9rmop4kijDNJxStjAFPQvROR7QG/MfeSTu7Ugc6atomE8GHiB8Y5zQtcnVfdbHywcMNr5yij0xQyOC5nrhsDXXIrYolAkNPmCuOYaZoDGOrGCP+4krP6rBlLdY+f0irTLRjpUVDPcSm+jrrzYUMha1OzcngqsDQra7yUq+/3+WcNx7HeCvDqHsW7TXj/ST672r3x7pkHWVUXaoIITN2mTWXXHXpUX9zt/xIByqJv2dQZ8JW8pLejIkKo436qfxye3yAVg5nVVDN/u1QmJvmN3ul5YCDeer2cXVqQOdE9z2WtfPPFfjkxY/0yWT4uSrVCbNOlDT1pwzOdl1tKAfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com (2603:1096:101:1ef::9)
 by KL1PR06MB6259.apcprd06.prod.outlook.com with HTTP via P2P;
 Tue, 22 Dec 2026 07:10:47 +0000
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928]) by SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:10:47 +0000
From: Linda Wang <linda.wang@jaguarmicro.com>
To: dev@dpdk.org
Cc: orika@nvidia.com, aman.deep.singh@intel.com,
 Joey Xing <joey.xing@jaguarmicro.com>
Subject: [PATCH] app/testpmd: fix cmdline use-after-free on SIGINT
Date: Tue, 22 Dec 2026 15:10:09 +0800
Message-ID: <20261222071009.812-1-linda.wang@jaguarmicro.com>
X-Mailer: git-send-email 2.55.0.windows.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0233.apcprd06.prod.outlook.com
 (2603:1096:4:c8::10) To SEZPR06MB6958.apcprd06.prod.outlook.com
 (2603:1096:101:1ef::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR06MB6958:EE_|KL1PR06MB6259:EE_
X-MS-PublicTrafficType: Email
client-request-id: 40336e29-7910-419b-b98e-90ff81c974e9
request-id: 6d682117-64c8-4cf7-a9e5-08df5ffab3c9
X-MS-Office365-Filtering-Correlation-Id: 6d682117-64c8-4cf7-a9e5-08df5ffab3c9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|23010399003|366016|261021121427099003|261021123027099003|261022105027099003|18002099003|55112099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: tJ5CASSUUQITfU7PDyL8EeMS8utdoJIGE7Rmy/v4eIKi89+pXBHD2dQPhW8JCseC+Q9OREi7vl+K7w42YWPqi81EhAQV8T9cl8yaBBr234LY6WmLB3u+8ItAs0ALYipNWT/Lg3gGSnrHaw4O4ud3NcjRQLp3zi8G8QJBRL6IVbTwmMSA0m+iUbBjvPF5BiRHuk7BhjuRSOYqqrbvxYYKkvsj3fE9YLor3OS7sUBcX7Bog7iscF5Vxt5R7g/RkxknHQccbikFpcJG9jabmjxQ57BgAFpILyMCLZJ8eyNMw6iOQNHOTjVzfbVeYnL401pgd6Ode45UfmfrKb+c1o3LZMX+NhHORO9ecvs+Z8hWwc6fQVJDOcavI6PkwXkQBpGrySHfKap+t1vNyo9MId2E4Fb3eZZd/+kQ0ahz0R+UBHrmV80M0J3snEcbNOu5rmKkNrOuKWAGnZu4iSkHGmt2ZqgPyQ7BqOZTqOlm5kGHAYCg4NOiNd0E7wdnwJkn3gojfj9WciyIhmsPbdY3mRqz8Jxx8fHKzu7aH8j3V4fiCWqFfeiuQ/snzCvwLCMFIe5R0r9r5FaAzC/H4MZ5YumwQDaYm2ljhDJdR7vst6IeQ99kayTMwhBodi5xFHCVfpxawD/LhYB5ybj+SXDPIu8ER2bI+Vv7h9mxN/rpsxKJK5UuGVs0D/ffw/ewy4cyrsZpUOBcJDLNPRxhlkCqhUcSdG4RbT0srRcVKz9cyw7EkYU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(261021121427099003)(261021123027099003)(261022105027099003)(18002099003)(55112099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cJELxiYQ+czEStKLVt8FUpjwfXSnv55f9pz2eqNKXbP0r2ELu0AixaUi6Gft?=
 =?us-ascii?Q?soH4iR4djwJ37eW2PcoU3g6CzQ/sxVFwzgq5kpo7yVyy43+d4twCkDR/ACF5?=
 =?us-ascii?Q?Vm821k+wVNFYWhYbBucaUcUd4bHezUamARA9jWAToIzMq7ma20odYP/wqEyX?=
 =?us-ascii?Q?Oo2fKQdUPPb3z5NEAsQQ9ibcnnDarezeSmYSAgpmsRukV1Nh9G5goOGL5dIW?=
 =?us-ascii?Q?aMUQbTKXx2dCbA9IFsOlbqU7Ln+onaMiHK31BTQIq062YYFT1cgbhGuC7ZRs?=
 =?us-ascii?Q?jJ4ZeyJhV3vAkL8PdouHhTBWR//Xmlw29o8Zh9ErRtvqBOEhftcTDbkVSMt9?=
 =?us-ascii?Q?Ei+07YH6COpvOWNr6Lz+0q84uxZvi89C3ktcNsdS6q9AMfS41k3vivX8ZB1P?=
 =?us-ascii?Q?F3MObejtTqevvplyqrKj1hBQX8W2rI+e+y2Z1WPnNQkI47yzilL/xFauVxqU?=
 =?us-ascii?Q?zfpCfgr2igzuJMgn0uwsebdvI5naZRO+wLHGJmz6J3bTm1B2qrkiEDKlh/+V?=
 =?us-ascii?Q?dtP11DR3r8rgZubi82dVPt9lseyKT425P0v1XTOzNlpVGwwR7jL6N6L2q9cZ?=
 =?us-ascii?Q?T+wIkWVB5VSF5wXz/6DctErSGetMavRUHzSiKSt/Q3wBEl5GZi4xSStFe0xS?=
 =?us-ascii?Q?ksP93CxMGgZ5mPjahK+fjOS/WwLwBGTI5xTT0HwI8j4fGrne0YSHaWqIiQ2/?=
 =?us-ascii?Q?SU8jILF+EaXB8JHid1bIzzpFBpF1Gh7fhZ20xlyHP7saz+/l/tyMxsJCUggU?=
 =?us-ascii?Q?Z3h7b71vpPasF9taaK+OZJ0ACID5ga3UwVJ4MmZCJRuIp28pvlhEOHFiHZDZ?=
 =?us-ascii?Q?mFNTk1bnaYtQc7jBFrXkkBNwGSNXDY4pnp9Khe+OnK35+5ozZNmp+gCuyvKL?=
 =?us-ascii?Q?NzUtlve3XWecXP1EPF/Ku7uMXEDpkCUydcgQRy58np4Zjxne5N7KZOh+5baQ?=
 =?us-ascii?Q?JmS/oAQmpcGqDAdxbU6Ob8DhISFw90yPE+ka3mM9rN0neyJ4oSqlpu1Yf8QN?=
 =?us-ascii?Q?+c51bV5JtCfSUCFfo4Msq/4FFETxPmeTAuGYqMOdHRVz7mosztXsgh43buEX?=
 =?us-ascii?Q?Qeh+vANNJzEiiCmUlndS+TZqzljBrx/y5UxHcTi2AJ8MR9lpYMhN0WLbS039?=
 =?us-ascii?Q?3wyTXiWyAnCIRxBpSTTffo+xaNxshzSgZlCOGyo+pZa84bSJYitG2+HhUjNV?=
 =?us-ascii?Q?NYrPqgoRosZ0F5BoTWSnnWJOFCqQyjJ9C64z1mQUson1OCX06Pg+DS43rcs8?=
 =?us-ascii?Q?KIn24DBHj0VRzGxPrIceTykP7IM+uXeeOD64ZxLQEV4Xb28DXi8CkCzicRsI?=
 =?us-ascii?Q?cL8WWXY9UWnwNOhzXWL2zm8X4BtYDlmzMpHIJ6MViHOnT+tc3NM41bwD99Hq?=
 =?us-ascii?Q?d0zQRMbogBNRw5OE0evmTXcFqGNQsJoP+l5PvWoxbgVdKxT8K9SqxwsAPhry?=
 =?us-ascii?Q?H0bsD0cUBJMvRx0Py+hxDmb6L/sJBQvC1llY9sWsIKh4WGxttmzYlZ8yI4Yx?=
 =?us-ascii?Q?0we9jA1ZTZyyZhItGHbrG3xMownHyVm2uXMKRlU0Hi7tcHLUG6WokmsAGUi1?=
 =?us-ascii?Q?GOKlN3CnUDJDUubYAi+YQF8UA3QDbR5o1vwJhwcbdpGK3nCUghoophnHh2Pz?=
 =?us-ascii?Q?AupmSnBeH4qOP+4W+wfgxRU8xf1Ukc4G3vGR0ObmLlXBcqdYZjagX3/oVbi3?=
 =?us-ascii?Q?KOwMhg3wxSfmDNfs7v+jDxWZUn6WdQEPn8pf0tUtS2h2Nc5PmX3mnWKnhJbK?=
 =?us-ascii?Q?OQStClTEQY2YccwUyjMAbY98pe1jJIM=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d682117-64c8-4cf7-a9e5-08df5ffab3c9
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB6958.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:10:47.5710 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: arxEac8lcWiQ0pCpgLa/eiEB6L4egtipnpnfTcWkUx0qxfhV5niAfABUIdQEIzkjpD5XO4lfoBvZo6XULIyEkFkIHrtt5z37ovr3NbJhGV8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6259
X-Mailman-Approved-At: Tue, 22 Dec 2026 11:34:47 +0100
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

The signal handler calls prompt_exit(), which quits the interactive
cmdline object through the global testpmd_cl. A SIGINT or SIGTERM that
arrives after prompt() has already torn the cmdline down with
cmdline_stdin_exit() reaches the handler with testpmd_cl still pointing
at the freed object, and cmdline_quit() then touches freed memory.

Publish the cmdline pointer with release semantics, clear it before the
object is freed, and let prompt_exit() quit only a live cmdline.

Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
---
 app/test-pmd/cmdline.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/app/test-pmd/cmdline.c b/app/test-pmd/cmdline.c
index 61c4ad5141..83ebbd7fdf 100644
--- a/app/test-pmd/cmdline.c
+++ b/app/test-pmd/cmdline.c
@@ -14692,22 +14692,31 @@ cmdline_read_from_file(const char *filename, bool echo)
 void
 prompt_exit(void)
 {
-	cmdline_quit(testpmd_cl);
+	struct cmdline *cl;
+
+	cl = __atomic_load_n(&testpmd_cl, __ATOMIC_ACQUIRE);
+	if (cl != NULL)
+		cmdline_quit(cl);
 }
 
 /* prompt function, called from main on MAIN lcore */
 void
 prompt(void)
 {
-	testpmd_cl = cmdline_stdin_new(main_ctx, "testpmd> ");
-	if (testpmd_cl == NULL) {
+	struct cmdline *cl;
+
+	cl = cmdline_stdin_new(main_ctx, "testpmd> ");
+	if (cl == NULL) {
 		fprintf(stderr,
 			"Failed to create stdin based cmdline context\n");
 		return;
 	}
 
-	cmdline_interact(testpmd_cl);
-	cmdline_stdin_exit(testpmd_cl);
+	__atomic_store_n(&testpmd_cl, cl, __ATOMIC_RELEASE);
+	cmdline_interact(cl);
+	/* Clear the global pointer before freeing the cmdline object. */
+	__atomic_store_n(&testpmd_cl, NULL, __ATOMIC_RELEASE);
+	cmdline_stdin_exit(cl);
 }
 
 void
-- 
2.55.0.windows.1

