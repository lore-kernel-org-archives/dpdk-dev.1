Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C1F606A332
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=L/nJAJha
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2B806401EE;
	Mon, 21 Dec 2026 13:07:06 +0100 (CET)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023105.outbound.protection.outlook.com [52.101.127.105])
 by mails.dpdk.org (Postfix) with ESMTPS id 2231F40041;
 Mon, 21 Dec 2026 07:42:16 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VWZkgwv9BWO3MyagSJoKSG8XyNznibkBqiwl/3aqrjcF941h2otMwUe0d5X77o5YomvT8531SEMXvmv96b6bF0vzp6GQtBU5nIlNjPMFTEpGlhZm555zhwJwXhaQG+sMk7jbvsnVZHRFFoDvwB3PhebmorpVQqr9sO6gy/L2SEx9qOewkOIeC/7R/cbRy84ev1wWyQdxkkJeeHLJjvg6eCdBGeeDS4A68xj/7/Zca1CPGhsRDNLnSV3tpGpqJvzN7/rxV4wF8fdy28LoKb2/RKkv5Me2BMZXbqKibEViNc8+hE0zpE9xGxct1ofMqaqSRIfTiV9ZYLwQM6JkqRnqhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zS5mptFomGwI2Iske4VjGmeRD1elybqLJPaIqstlA0c=;
 b=MvgNDO+fD2WsU6Tnd9sLtyw02vE3bTItEZGLQQ7UVM2KUY4qfAKtceMyKi+/0+Zu4PVnoMTxIG4nmVv7wm5gs81NzBD2wXLlADd480yELWSsSvRXyVEJXd2BKndhgqWqYe4WDMy1y6HwjYooenTIY4TTHmFEbkn5NTDWOKKuQrN0OYXCnffAaOgh9C1/2cOlXclKCJU4xu6S5y3MARzCIQUSMzSp/16J7hfkO66z02rWhq1vctRtd53dpkID9/Ljx98cpXbvUnfQZOuWPG4ZopH1ltIiqeUaQ2a/3zJ9NH8xgEmBOWijpkgI2WEkFbZvLhml/FiCIxxN8YT50TXT6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zS5mptFomGwI2Iske4VjGmeRD1elybqLJPaIqstlA0c=;
 b=L/nJAJhaXPQXqNxuTzpsYjAQR0Tsjx2YlU+nT63RFhlcM+5FpZ603xQoXNLlihGLMQ8m0KAHd9taU6C9rzDbjcAPe2cN+ACLnPoZwWO+34UPhsC4CdjBKTC7ci0kdbO3H/yIFzjeOb4PG1sN0EcYAaEQvYv5F+FR/YLMCWxBYlrJA2Q4jCo3uSR/TpnaNOP4LCWAY/P5adhbbKhYZBxl8dX2YpdvH4QXL8XEg0+eVqd4CWabpNhggHbIu/JrwLY7TeIz7IOM3BvBhtCkJE0y3VctpMjUl4vgHasLot3LuYnmUqBwcT2uDKeBB8VnGdRleSTJ3OcFmMGRMBSStp6VgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com (2603:1096:101:1ef::9)
 by TYZPR06MB6075.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 06:42:09 +0000
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928]) by SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928%6]) with mapi id 15.21.0731.004; Mon, 21 Dec 2026
 06:42:09 +0000
From: Linda Wang <linda.wang@jaguarmicro.com>
To: dev@dpdk.org
Cc: orika@nvidia.com, aman.deep.singh@intel.com, stable@dpdk.org,
 Joey Xing <joey.xing@jaguarmicro.com>
Subject: [PATCH v2] app/testpmd: fix buffer overflow in sample action parsing
Date: Mon, 21 Dec 2026 14:41:50 +0800
Message-ID: <20261221064150.610-1-linda.wang@jaguarmicro.com>
X-Mailer: git-send-email 2.55.0.windows.1
In-Reply-To: <20261111035829.2204-1-linda.wang@jaguarmicro.com>
References: <20261111035829.2204-1-linda.wang@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0130.apcprd02.prod.outlook.com
 (2603:1096:4:188::8) To SEZPR06MB6958.apcprd06.prod.outlook.com
 (2603:1096:101:1ef::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR06MB6958:EE_|TYZPR06MB6075:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0b9495f0-9689-4629-a279-a80df7fcb758
request-id: b150947f-43a7-4713-a927-08df5f2d893e
X-MS-Office365-Filtering-Correlation-Id: b150947f-43a7-4713-a927-08df5f2d893e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|23010399003|366016|1800799024|56012099006|5023799004|261009223027099003|55112099003|22082099003|18002099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: rBD+DAHZjIy9rQHYtnd4grSZfUZXLuLiycNNt8wUMWisudffsCp4pnsc4D0NRs1ulnOLdmuooLIXW2swZPmylhWfg6fCl0D/DWjx9Qz102dEpVWpth3QKZTT3r4dmuo1MigVvkItii63XGxVVqvKY2s0a0tQAB+PPH77PshDs5uJQJtcs94TDzrYMWJeCX0jOpS7XoM3/vvtXvXY68Mo2RNfYKxeWVTTin3tooxIj4rxx5kDf4lg1jkwlXrsASnpGeiBzgrUBS1ubQQHkGrDH+sKDDZaR5ghqTxJ49V2yJj1RKlADLoV9y5sFuhlcCtHJ3hBfGldjDbfO5DVTjSUR3LDWHa+5fWbQjfWNmLA9koUZmIvkRGByKoXpF9dbjqDv0OiXv2OhVgLmm4yrSTqmR4ple5CHrFczoglxDWa/hjBGlJy95KjxFnhqpwq0AhRIkrnEdLuvReOeh5pJS2xac2wamuXfPtRfNM4R+qQpV3NcKKmJK9zTtwUeEK/3dHptFpyceGubBEtQ+30Vywa9e96IIFjtBtXrXFIaDF8fVJ2lAK22zrD3rkac30fZ2Ob//46D3s/TfeNjAZtSVDkjEu/KKT6VsFdCPHsAA54qFwWXTQDowokS+LzmM2akpb5fet4Mce+jjRnLh/1JInA+tUi0U2yhA+SZKbjXgbffBfbeIQFMb4nJNb39/BwZGaam+u2ilQojeP6b2KzzkaXMyOXU6W92yp2Wj2tKJ5Ca/A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(56012099006)(5023799004)(261009223027099003)(55112099003)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8HyMNIYPywNsKvYnE75YSXleNI5Rq4klIPjEq11+06KVp+cZiuRTE4mI3mdJ?=
 =?us-ascii?Q?V9iDJ/IcBmrknYojPD7ji4yFKswO0yaeX2uWTG0I8L8Q5ML4UnLYLzNiOdsb?=
 =?us-ascii?Q?V3okURFWagMdZvRMRMrCcgd+PK1dXwroz24WXul9zIx05SdhG3GnQyaIW+DF?=
 =?us-ascii?Q?xdrhgNGPSGPVtbrbZGJiPMar63T4ko1YwtQCsrBsD12Zwe3Hp5M9t0kbtelU?=
 =?us-ascii?Q?q7ClhTAFVBrud5WqWwMx+crfKE4o96iWqmp16v6IZkIn3fum9zDrtTAOHB72?=
 =?us-ascii?Q?0I+RjEl0QcR7bEs/cAjkgDOCu9FHG89tsCN49IqtJ+js0wh3OJx5N/YRlxJ/?=
 =?us-ascii?Q?DBxTAUkYlDdWV1kqaOsKVYU0yS91G3F6UXVK0dMh/ECfFyf8y0IgVoxUxbju?=
 =?us-ascii?Q?i6qOnAkztOBaiTEkwqqpE1kTzkMMipqEUy8Ua9zo1NoR2qLfQf6M8EiML1fC?=
 =?us-ascii?Q?MRZz7FlPXO+BIyq9ctTv3MnkcAqTAZ2fmgx+G+IkSuDT8o5LyszvrpEh5OpI?=
 =?us-ascii?Q?tmOnY33LvZ40qC9Kl7gDEyzWm1YXqyLPLBcOWhpVPGvlB8zqthuPsi5P2h3v?=
 =?us-ascii?Q?QqhQP55RupwWIj+xyBWvKjWGG8UjJP7S6JhOaeZRlahUPWVm7i3opF2yACA2?=
 =?us-ascii?Q?D2DBzSgrOzi9pQzN5Q6JCPzHYUcCGtpCUa0/wiuI9vtriocq3kzcjjTtyZiu?=
 =?us-ascii?Q?x+wNELTHUIZjMxB/6c5mHxWD7A56qBw+x9l09aFMFt6QnNOnvtRESkbKc4Vh?=
 =?us-ascii?Q?msQ0zMounS92MjH8xEoJt3g3aK1pSbVXAUkWm/VGlrsg2NT25Hp7tbFkJuWm?=
 =?us-ascii?Q?NNGJ7xO11UKcIvKTCAF0czrO+k8koE2vYDjFUm8qaBJ402I5XvoILF7Mcdjg?=
 =?us-ascii?Q?JTNJ8njRovU8+g4ebuB6NjJzZgAe8D+Mi5x9q3lsUPa7DhPBQclYOqY+VQGV?=
 =?us-ascii?Q?LWPwpZ5ec9AXrDj/fcKYMaki+I7CKmFpl8gSCgucDRfKPH6np8kChkjlr5xU?=
 =?us-ascii?Q?XXyWkwaGHG6fwhKv0D3Q2a/izhUaYAqsXBUStRvXeTViwtG/OlVb3QeOebvh?=
 =?us-ascii?Q?Ga/CYcl7uF0UgWXYOoTtXDsc/f8QKm6gHI7MI3E+SU0QmjtNukAxTs7MRq8B?=
 =?us-ascii?Q?UEI9kPRUy5fwecM6/A3XI8i6H0IaJ86iinrlL6HVfX6zyHPLv88zfI2B/Cbi?=
 =?us-ascii?Q?FkXdw10AZXY0uS4CwP7+x023LpaTY9QR1ovqxR6O9Yi1vmQccva3BjgQ+h4e?=
 =?us-ascii?Q?EyV8kj0MmnHlXLqjiCrc42+7QA2T/OoS7sI1eGxkor5s35ZGvqFwQL6FumBV?=
 =?us-ascii?Q?gauJQ8ra3EZI5nk9B2BftmrIqndFGx46Th/IPRJWj9Fo09l3+H9ccHyUy7em?=
 =?us-ascii?Q?mELMUiU41zsDbwVIIqHQCZcBvWSXqjnVrPAnOz3LxzDbVDWfzt46tEP02oH3?=
 =?us-ascii?Q?MNEOswdF4ZJMDJkFc6ZnPAUOhlOFoPCQMw9jpaDmWoG6hIwYHffj8r5fGRjw?=
 =?us-ascii?Q?Jj8HWiDj7NstMVnV3VbJ4y+oNNglwW0fe7YwM6aXiFSEiFcIhBs0BA8sngtU?=
 =?us-ascii?Q?X/EWYlzxHH4WL/Q3J34K6wU0HecRs1O3fXc72ZkOgvL3c8Q5n09islOwqAWz?=
 =?us-ascii?Q?60WjWdFrvahkxGDWosL1W8aVfzG2flSqxMslKvD2CrS6JFo2jHB4B23YdBjE?=
 =?us-ascii?Q?a5jRJG4seiMyJhNutKGXVVLGZ/YZR8p87lExgTp/3BMzajzjCIt1snbjprWm?=
 =?us-ascii?Q?L61n7PTMMkhCpf01l+10UUh+KOjQfEw=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b150947f-43a7-4713-a927-08df5f2d893e
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB6958.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:42:09.3389 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fhkaBzE7AzU3gUXcdvDvTzcOl1DVeOn3R5QjN47OXOS/1vroGhzrC7nPuFKy9hsS7bGmRaRjf+eEjUYDWR78CToIj3mTuIrB7506y8/l7Vk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB6075
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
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

In cmd_set_raw_parsed_sample(), the action list parsed by
"set sample_actions" is copied into raw_sample_confs[idx].data, a fixed
array of ACTION_SAMPLE_ACTIONS_NUM entries, without checking how many
actions were parsed. Supplying more actions than the array can hold
overflows the array. Supplying exactly as many actions as the array can
hold fills it completely and leaves no room for the terminating END
action, so the action list is read out of bounds later on.

Reject the command when the number of actions reaches
ACTION_SAMPLE_ACTIONS_NUM, so the last array entry stays reserved for
the terminating END action.

Fixes: 135e7de93258 ("app/testpmd: add command for sample action")
Cc: stable@dpdk.org

Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>

---
v2:
- rebased on current main (27.03-rc0); no functional change
---
 app/test-pmd/cmdline_flow.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/app/test-pmd/cmdline_flow.c b/app/test-pmd/cmdline_flow.c
index 68560673b4..a2e6f1f59a 100644
--- a/app/test-pmd/cmdline_flow.c
+++ b/app/test-pmd/cmdline_flow.c
@@ -13967,6 +13967,11 @@ cmd_set_raw_parsed_sample(const struct buffer *in)
 		action = in->args.vc.actions + i;
 		if (action->type == RTE_FLOW_ACTION_TYPE_END)
 			break;
+		/* Reserve the last slot for the terminating END action. */
+		if (i >= ACTION_SAMPLE_ACTIONS_NUM - 1) {
+			fprintf(stderr, "Error - too many sample actions\n");
+			return;
+		}
 		switch (action->type) {
 		case RTE_FLOW_ACTION_TYPE_MARK:
 			size = sizeof(struct rte_flow_action_mark);
-- 
2.55.0.windows.1

