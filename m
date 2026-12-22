Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7FA606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=XNFEBtVA
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2AFA54022F;
	Tue, 22 Dec 2026 11:34:53 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023105.outbound.protection.outlook.com
 [40.107.44.105])
 by mails.dpdk.org (Postfix) with ESMTPS id AC5344018C
 for <dev@dpdk.org>; Tue, 22 Dec 2026 08:36:23 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gg9xR28pFNJLdDX91xs6BohakhJyFIfeeBQyY0dw1sedpjtZaGwfSHiVlRxRuG+ioR86Jr8refFAXp1JFObutz2XOQ7BGB8fsLX6DEU/UqMi7M7yqRdbhS1tqSS0y5bxgInqEGNTqjriBh9/NoS2StaO/r6k1zSbg0QLnN8Bm4h5RxI59j1eFPJRxveIpZ9ypdEmMzkvWkgoH7kQi22Z+YpJ03NOaUTPdHd3SRdWHYc+RfdoEJR9uSC1YPsoG4D2QUeGY2K/cnHhwzpaE4c2gkPK4Y8BcjpVEhzuCwVUifOgs5lVdiNtzTciigWg+0e1wi7r6Bz+NgtwTQcahmNggA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RT6JJnmd7uWvuD7gbQUSYha9alxqrIdHveeDRrcqBKw=;
 b=Jzzf1UPtGPvJU5kXpqEqFbQ3vydIyCENEA6oLzkiJkiQoHb34FYjms+SmzknHxrH6brNDoX8mFMTN6obmWLvO5ZfqCz6guTS+grS3B6BRincKzRLKyr7rAJf6iL3FJLwK0i4FSJy3ifF87YmN6UV0JagKM0t+kRv+DFFpR3eDcnO/0WCWMG8Bs7DtSjhP2Ovij9eZVK86NWETywOwDhTaqTQCCu38xhzshd3efK0vQmuA+OtBKqglSw1KrQQN/RcoBSMY9A26NoX4NMUKsQwDEeXbNtz9BLgNkgoxVylQQeYzyqzFtA12roLQY/iTvBGgnj+vfbYwxVSAl5qHdaStg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RT6JJnmd7uWvuD7gbQUSYha9alxqrIdHveeDRrcqBKw=;
 b=XNFEBtVAOIj2RzuY2hgsx20MHkx6uGGXld/9iiZoiOr/Mi4lQu+ruJQKDCtjgsyTb+qNpX/9D+m+2Fzkp8LAp/KMDd/hNd4UwSWc8ZffUtQjYRAwTpyN7E1Mfdb/ybYDPn70qaRRH/bEqskfQhdEQiTg1TBH2BEEcV61YKhK2ou9XZkBBmlDbOZWvyX6K5JjxNmzXf++eazJcLld6BQzryKAhrI8DaoR444mvD83JQ3VS104Di6OPg4emjlBbQnuxeQtPEJeoleAypDuo1H/WtvAwTu+9VZnptUrmFAYp/VMCFXgY6cSvyoAOrDp30sWkAk19oGxf81rShrvPY/tGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com (2603:1096:101:1ef::9)
 by TYZPR06MB6000.apcprd06.prod.outlook.com with HTTP via P2P;
 Tue, 22 Dec 2026 07:36:17 +0000
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928]) by SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:36:17 +0000
From: Linda Wang <linda.wang@jaguarmicro.com>
To: dev@dpdk.org
Cc: orika@nvidia.com, aman.deep.singh@intel.com,
 Joey Xing <joey.xing@jaguarmicro.com>
Subject: [PATCH] app/testpmd: clear sample actions on parse failure
Date: Tue, 22 Dec 2026 15:36:02 +0800
Message-ID: <20261222073602.966-1-linda.wang@jaguarmicro.com>
X-Mailer: git-send-email 2.55.0.windows.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0010.apcprd06.prod.outlook.com
 (2603:1096:4:186::6) To SEZPR06MB6958.apcprd06.prod.outlook.com
 (2603:1096:101:1ef::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR06MB6958:EE_|TYZPR06MB6000:EE_
X-MS-PublicTrafficType: Email
client-request-id: ec6eae19-3ed2-4b9d-a051-57bec7da8e46
request-id: 4131bf84-5016-4727-8c72-08df5ffe436d
X-MS-Office365-Filtering-Correlation-Id: 4131bf84-5016-4727-8c72-08df5ffe436d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|52116014|38350700014|55112099003|18002099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|56012099006;
X-Microsoft-Antispam-Message-Info: V4SAod3wZeuD+zQlfjChYNSy7ANnfRlZBO4TFOL9ikq33u3qa+0EzAaEtETsjUP9+ZY/TxdAJV/Jk2UckQwjYA6synMTiGLvWaDEQXbOBi3wf96ugxYlidyMKNfx73ami7BnABouP+xqbW4toz0ulfOio2TZuZ4tfp1xESgocshS2QmKcOBYNImX2WwlE57gua3UtrXrEcrKLi21r6nLKfpOzIaNjDYdCcXSPgRxIW7aD0B9T9851qEDC48cUJJquzgQL9SDF8OqAxW3kq+ZYFqRS0Ecm1cuLGehtiap9JrZ3ipiVJG4xN9MHHt2OcWvNEo+QC2u/qEzxk9333CXgosh7I4ugiXlz4Ooj26CH3Xgj97L1YpJ4LKRbw3mvAbUx46eWit0Zja50k2hjSzWWqRSGvy4ymmOEzJUGDZxT7dXk9YXqmbRcP1QVBzI/lFnzTwbON0D/M3WdjbbrHPiNi/pyX+oLMuspELdOpGxh/87tLRORovKlCOkwD2P8WDKOqir1EkzhT12MvTG5/xRVo3R0X5riAd6HU2afSD+Wb7yvneepR4xcYC/Dr+qFls5T4OQclvDxikHANIiUJbanyBTW7+1rZZkvB8kiwGTCJ1vZTEddQ+4YtGWddr+G/pSrjNT3XFZ0G4pEkpW8gQUVsYoSPhdjdx1JRu/pxjaYD9vEAjD+SSYEkI8pQ0/msG2eA0MqBdioLsln3kAnoSirZ7znbJBe5LXtT2jQlQc9ZI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(38350700014)(55112099003)(18002099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ec12ht1hw5VyKPQopvJ2ewwov/IEU8BZwgi64jTUNIU6k++b8V2UOreSU1Gz?=
 =?us-ascii?Q?/f1sj7O364cdobILGTo0CA1L3XBLRoCZvS8dZ8gL8680WFVps07LNRWQg5CL?=
 =?us-ascii?Q?qXzjExQdjvfdGQ5YVhtvutHeCYalikU5TufOW1yZLESMuUW19fIuRKs95pZV?=
 =?us-ascii?Q?PBCpkLYrFQglTFuNcrpBBK95XsnSdfc8AaioOMAzyGi03jvqy9d1hzdGmdnO?=
 =?us-ascii?Q?8UN7lfH9Z/1aUztT7HjuTDC8I/gnLfETTqsCuxA1NcwWV0nqnn4+RiBGJYPM?=
 =?us-ascii?Q?ktpRRlcIRA86SAR8wg/ffyPsbdkAGZF4ycTyP2MkX68bExTfLbPbRsvA9Ezi?=
 =?us-ascii?Q?QxktokoZ0Z4bIGcRw0aXnzq4c92XNQ55WsYH8dRk7ewPu1Peb8DR0KRC8Avr?=
 =?us-ascii?Q?uyzugNpjfYybjRoD5McRolSYQSW570hcEYPUgzG+Yz8gSe4IeYBRUo1znrBi?=
 =?us-ascii?Q?X6WcFKJTGi6Wy8blnadqDwck9c0/sT8J5bNDhCcvPDEXktieUWa7G0ZOcqef?=
 =?us-ascii?Q?F5mqt2Y+T+dH9weTZgYNL3fKgkGA9oNlFdiROvfwj/m9U8sIs9hQmNE0N4vt?=
 =?us-ascii?Q?eIPftkMRTJCkUp1H8+AxDuzDX+BopKZ1REKtVrbreri+NECesVOGZprDaDlR?=
 =?us-ascii?Q?NXGXXQ8w/gds1479EuEZs/nxMJECrjJ+Q5PVr4q35AzM4awM7f9ae9w0S6Ix?=
 =?us-ascii?Q?psVC8DayZuQLqY8eoqPDkdW493solpSQHZSdTJMS5gJr7ea1Y/KsLhu2qVV3?=
 =?us-ascii?Q?LoMmgL1qk+0dP6fYu80Xm5Xum+jz9+5MsgoPVB3pTxMsMT1AAusU7qFXjVQ3?=
 =?us-ascii?Q?wxNbmN78WYWeOx1Imn3ucCK0hAK21srzAbHpRQQbOXlxEGkVVUrjsHMIy3UL?=
 =?us-ascii?Q?LJNFfOAxgFN0EUxo/JSEvOfLrdf17FDXZqPcjlT1QnuSvNwROe45wLUfQyBK?=
 =?us-ascii?Q?5TWi4GO+s24HsJbZjW2C9WO32HqGobKGYCqcRc3q762J77hVeW8jtKRS/AUm?=
 =?us-ascii?Q?M0HXl0WEfxz73wkwiepFX7/VjwQlM/Q/cjFM8xi4M3i2hr0jvAOMMN+UKBHP?=
 =?us-ascii?Q?0nEZ8g2T1HYT86hidzd/xPi1tCs70SFYNthpRlEGKVgeKMEtSqXIoQUNLxlE?=
 =?us-ascii?Q?0L6m9NJ0q/7W7X1hHigH3019pMM3OmxjtrdLWfKy8rCSoac7ZMrkUoKVzJUe?=
 =?us-ascii?Q?VDOhbuSstGklQIUaZgkjUr+vAfWL6MW/Ozsp/fa1PrW16+TBEH4RKN6iLPT9?=
 =?us-ascii?Q?P0bSoeHtrQOi1mJr2BM7ZNFLhQCciOGMtIMZMDWp4kKrZrrTdwgEZjilHtSr?=
 =?us-ascii?Q?x7ZQ0EGy+h7HDXWzKGLpkx7zDy9zjf7eno/AgUWuMFz0Zzq1CjMIjynoLvxo?=
 =?us-ascii?Q?pj1xm2S/OMIlismWc1P3YDQL8oQedUip5hWZc1SE5XC4ye9aUlkZU4PcJRFa?=
 =?us-ascii?Q?FslntonWqaIyi45CuL+3UdXAi1TvzOM/VVwer5pX9cBBbk07d9Sa9gGiz6Og?=
 =?us-ascii?Q?84vHavEHmcDJEY7SIHUwWfno54YXcsVZL2hrse2pCgkQ2wSMYTWSm3HIg1YI?=
 =?us-ascii?Q?ZWhAyJIcsrKnnpoaDmx06iWvkuoTjg+lPoudmPH7MuBcdsyrZ3LNIzfOQMnc?=
 =?us-ascii?Q?VhhfV4WYEyDHd+rWmSBjWk5k9SueZ2wsnPJ8kG4mhXUt05KFzKdsv/rhaOKY?=
 =?us-ascii?Q?qFiziVtjopx0/meE0vYWpEeqWYJ4zlPnAN6b78KmwpDHuqrHE0BWc7I5i1af?=
 =?us-ascii?Q?SazPGqlxyaNBv/hElVrUctnaE08CqDI=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4131bf84-5016-4727-8c72-08df5ffe436d
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB6958.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:36:17.1618 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YDm49vsgcLcVRmhiYqkBjpfAS52aJhhohriRLi62mc4P0l3asunAFa//2L8BaEXJWI5VZyo8uBoO9NiXkPnAxcmMDk7j2zMNf1bJN+PE9/c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB6000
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

set sample_actions stores the parsed actions into
raw_sample_confs[idx].data while walking the list, and clears the buffer
first. When the command is rejected in the middle of the walk, for
example on an unsupported action, the actions stored so far stay in the
profile, so a following "flow create ... sample index N" uses a
truncated action list even though the set command reported an error.

The action count check has the same problem: the profile is already
cleared and some actions are stored before it fires. Check the count
before the buffer is touched, as actions_n includes the terminating END
action, and clear the profile on the unsupported action path, so that a
rejected command never leaves a partial list behind.

This is a follow-up to "app/testpmd: fix buffer overflow in sample
action parsing" which is in next-net.

Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
---
 app/test-pmd/cmdline_flow.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/app/test-pmd/cmdline_flow.c b/app/test-pmd/cmdline_flow.c
index a2e6f1f59a..31c226fad4 100644
--- a/app/test-pmd/cmdline_flow.c
+++ b/app/test-pmd/cmdline_flow.c
@@ -13961,17 +13961,23 @@ cmd_set_raw_parsed_sample(const struct buffer *in)
 						ACTION_SAMPLE_ACTIONS_NUM;
 
 	RTE_ASSERT(in->command == SET_SAMPLE_ACTIONS);
+
+	/*
+	 * actions_n includes the terminating END action, so the whole list can
+	 * be checked before the profile is touched. A rejected command then
+	 * leaves the previous profile intact.
+	 */
+	if (n > ACTION_SAMPLE_ACTIONS_NUM) {
+		fprintf(stderr, "Error - too many sample actions\n");
+		return;
+	}
+
 	data = (struct rte_flow_action *)&raw_sample_confs[idx].data;
 	memset(data, 0x00, max_size);
 	for (; i <= n - 1; i++) {
 		action = in->args.vc.actions + i;
 		if (action->type == RTE_FLOW_ACTION_TYPE_END)
 			break;
-		/* Reserve the last slot for the terminating END action. */
-		if (i >= ACTION_SAMPLE_ACTIONS_NUM - 1) {
-			fprintf(stderr, "Error - too many sample actions\n");
-			return;
-		}
 		switch (action->type) {
 		case RTE_FLOW_ACTION_TYPE_MARK:
 			size = sizeof(struct rte_flow_action_mark);
@@ -14057,6 +14063,8 @@ cmd_set_raw_parsed_sample(const struct buffer *in)
 			action->conf = &sample_represented_port[idx];
 			break;
 		default:
+			/* Do not leave a partially built profile behind. */
+			memset((void *)&raw_sample_confs[idx].data, 0x00, max_size);
 			fprintf(stderr, "Error - Not supported action\n");
 			return;
 		}
-- 
2.55.0.windows.1

