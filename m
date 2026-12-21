Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA29606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=Z980AGHN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E40F040203;
	Mon, 21 Dec 2026 13:07:07 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023087.outbound.protection.outlook.com
 [40.107.44.87])
 by mails.dpdk.org (Postfix) with ESMTPS id 9644640041;
 Mon, 21 Dec 2026 10:01:08 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hMAY0geffgjEsgJKBBNOpgjfotWC8kQtioEhyR9GKnijfO/CbwACKZ1LLXyXhqwqGGkpvkRh02K/eGF13w9d0vrXlbTaTjz4RvRRYZpRXrWKuPPXHQkUX0lVjIQvvpop0UJ98/yYrAuXZ8BdA4+QyL+G4lynm+3K88M4UXH56yjlLhPPMz8BHEmjs/gbaZxqTM8nrotJSDi+s/lATgFVyVLQUfVV38QM3Z3hxfZ9TjtaUvd/r8TryH08d391Dm+1FJvHDIYrxWX+1Gac6BToZidOS6Gv5/IfynNMdNzKifdfvbo5V1MXfj7STp/Ab9YMy7x5k3RwpT4PTmqIjkvMUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/LTmSM5UopdboO2cih7QGtPJvQAicQqV5JN0EOPobJw=;
 b=u6OR9n64ae3Km6ZumiYUr9NgCOytKglNmSjTDBa4DDC9S9oC1aHO7E5l39Ob3umJkerQbMUZ9+Sz48KVg7LwIBRGnEv7bRCYSy+AnVHGnMER485cdAlL03Cja6IOgNJdB0QJwVDMrSVM9OZdhqyHLYpYsW141ne+37+g1SsLjTvqDdmTGwwQoqGg0gwSHogfOXBF/wEm3mzD33SzxNo2qDI3r4A+8ZcwzfwAp2/q+4fbQk3EN8nTwuVUChfCOK+CZ4F5Pfmz6nCaEwZIDH7hY4Bwlho8Il2dk97MFa71xKdNqrfTCsAOJ/sNBD/EXAWYtZBvyU7cLLh/n7XNq1li3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/LTmSM5UopdboO2cih7QGtPJvQAicQqV5JN0EOPobJw=;
 b=Z980AGHNm4WpkBWZlQjBvSMPcSeF/boMg1LjqPrl/h0T6n5MN8IZ1lsJ3GSQoBfpV8Raur7QNxeIBFD5UtuZ+95MSQGvINpDqbWcshnCAiIlT99WrgvYGqt3U+rtSkyQSB8/cH51R9zOJhptIYjeNUZu6jvOOE9sXP+/OdF34D6KR0taVgFKmRh1eDk4uoUzLEX0v9mvSQNhcUL2GdbCJKTDIsr/LPELljbJhAVBYLXAO3c0JxhpdS5g8qSmP6AjSD4CNzzoibvVXsDFmSprMfuLwLABAfrqq12u+Vb5bhyKjgsSYvcIXubQ+ixu1sk36ZE3eEJzHLOy6TQ9k59VMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com (2603:1096:101:1ef::9)
 by KU2PPF3DF13290E.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 09:01:03 +0000
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928]) by SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928%6]) with mapi id 15.21.0731.004; Mon, 21 Dec 2026
 09:01:03 +0000
From: Linda Wang <linda.wang@jaguarmicro.com>
To: dev@dpdk.org
Cc: orika@nvidia.com, aman.deep.singh@intel.com, stable@dpdk.org,
 Joey Xing <joey.xing@jaguarmicro.com>
Subject: [PATCH] app/testpmd: validate sample action port id
Date: Mon, 21 Dec 2026 17:00:46 +0800
Message-ID: <20261221090046.713-1-linda.wang@jaguarmicro.com>
X-Mailer: git-send-email 2.55.0.windows.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0016.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::17) To SEZPR06MB6958.apcprd06.prod.outlook.com
 (2603:1096:101:1ef::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR06MB6958:EE_|KU2PPF3DF13290E:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1b0d2c35-0646-4010-ae08-2252fd0087fd
request-id: a279c9b5-707a-4665-cbac-08df5f40f05e
X-MS-Office365-Filtering-Correlation-Id: a279c9b5-707a-4665-cbac-08df5f40f05e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|366016|376014|1800799024|23010399003|10067099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|56012099006|38350700014|18002099003|55112099003;
X-Microsoft-Antispam-Message-Info: l7e+g/35z1fwUI7NlBODfF/DfQfr91ZdmC5cdIdX+ZJcRJ55x/2aHMeh+DTWwBY4dbjjaR1xMDylxklZ9zAKV/G+k0X94vbl+0ZRMdI3KlevZFiUkkh6Un5elnW5i9NHoeRLCMzacHb69CohMp16M3rIOS6TIjDcsNmnKUUIyyncAupPVb5OG5nUlhf3j3FUHPKE8RwZulmcGuT9/awPYswQ1dKBvMqjJaItpNnGn5gKoATde0Y+qDnhQ3UCnu3SQfjFkvdQ7vAIAvtvDLfbW603M1eGvKo4BMO7icVhxN6zxX7k8DiB6J2EERkzMZ7wMTE9g8FpJPdGlbdC8KxbSaL4AjI+oGQkcF5ygkKwGwB2uzsRLSpNHQsVn3MsYKJ7ruFFO5aGVEic8ocAJ3/sro79vgJAg8TZVqnE5a0ZMXq0Wu0RJak4CPTyJOa6PstQWa1Y2D4KSDbLeWaOk5ArkzSGXbUxXx5XsHyepofA5Ys6l/Qjh+3N1hzJdUay40wnR+b9qNeMLWjZQN03M7U1ElB5sLqDG1ZodECiNJqii/tCVfCkQJiaqbjFODvJDGe4cLNSXb2Xia7p4BYf4dOhI+GyYnNxN+83tpUDgSTsTaOm/QoGvEFcjUhcuZNqhaFeQrXYZtfzEQ6nkbW0MJYXY6GsIDve3t1w3v4eliOk76MAoqio7Jx3hpt8RdUSHEfTpKAgvkYUOxaVT+7inPbfDrJgI6c55PCpcZrmRkjUmSU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(366016)(376014)(1800799024)(23010399003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(38350700014)(18002099003)(55112099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?80wyDOfryE+kOhurWGPWurPfUGUj4sgRtbR8oepVJvexH57P+NfuWbu55K6G?=
 =?us-ascii?Q?XmZjL0G20S/kZJ9hu6AkcaiHH+BuNiVO5UWN+FMPj7LhIqHU0DHSoM9KfeQl?=
 =?us-ascii?Q?vqudFma4imT3iNA674oRHxdTMDDicJ+47O11gTUc25AxVCvH/uRPanXwxd7+?=
 =?us-ascii?Q?8bG1VvWu0Auag9prTChgrjZflRXqNB4Znw1OkdEn2xIFdhsBGGpYRzR9HT77?=
 =?us-ascii?Q?mH4TbIIo5j9QNg/YDtW1NUumt6DV39apcxTHcRlyjWQksP9WWbEUcEb3lXfx?=
 =?us-ascii?Q?71wZUANHiHb7necLZQQQ+mESCbp4eaTreywt3UUYFjXAEiSTVlavyg4+dH7H?=
 =?us-ascii?Q?hdql3wskaTpbZuRwl0N0xkNE9f+cBblLZpdVBe36uSjHr6y1n5qlgo+FugLr?=
 =?us-ascii?Q?WLcDmaqVlJLiq4a41AKY9gxoQ8durXtpblb4ur47DAyCDk2HufLdbp+PzF+Z?=
 =?us-ascii?Q?qGwEuqJiIdr+7KKRbJxJF6LqWIB5pAEZsGPb9YUfSxDzfgJT17VcWrPU4TVQ?=
 =?us-ascii?Q?cmmrZNdSNaUe+k+mYwiEyK6WovF6Nn2zDGHaXgmfQ0h1mWB1izfBxILsiB3n?=
 =?us-ascii?Q?oUfAOvxz8N0uj/btTk5oWd9Hic8zO7M1aBsDWsxYPMCnvyNeYvMS0giKDNXd?=
 =?us-ascii?Q?s423YAh/pFsM2Feam5xLZDL2vgAO0eXjjD4Phb4guh9Wgx8/vOoCZV96yM3P?=
 =?us-ascii?Q?5VXJx3P6hWBhx2mxR8J4x8SQ2Ieh1D+9u+xJbzjH00tKKuRVC00Bzq29MrOi?=
 =?us-ascii?Q?EsIst+tW9GfX43Al41J9pYymt+hf4GPbcYsGLtaWkPyPYkpk5tM1MMFsRV9S?=
 =?us-ascii?Q?n/rfjaUo/jfLbHuSQHPPHB43kPprDdrHfc5tjymg4wmjrGP2sh53GDClEf3a?=
 =?us-ascii?Q?i3FGxPl6AMvkKkVcAv0HI/PB/3gSqV2echGBCWscCuqacIZe7h7QFx7DcXuz?=
 =?us-ascii?Q?pqi7VI/s3BCK8agOB0Q9mQdGgpq9bwah5nr+OGBnRzUEKguoZ592X0XT2VF/?=
 =?us-ascii?Q?4Kl9/Vvgn/qlLzzzuXtH5lyss6p/S3c6GYcwIhi2oUp1HPATWfdgxOwx/8A1?=
 =?us-ascii?Q?r8BNm+wjN2D/TxVUZLHUgIy0iuqlxr1Y338NdXdDTCn7hMdGi+LPt/BfB3Gb?=
 =?us-ascii?Q?6+hsPiC5OHqsT0lorI5esJxHYq95o94VjVQc4ON4Ypl69UW3rYZTs/91IESP?=
 =?us-ascii?Q?gZmxc6pXxUA1dBPMYlNH3Qcn6V9PI5uRD9BhuTel+2c73+MS+/OqoR6t0yG0?=
 =?us-ascii?Q?wTltiEsgpQ8N8DSMCLrb4xIey0/A+Iwjdp6Rj3GSEYcrhnIxYdADGP6IP8NH?=
 =?us-ascii?Q?2gdO7aDY1Vw7o3xaeaSTM05GAcXwFG6Y957NM4l8cxypsLgBFk9/SiuhqjGx?=
 =?us-ascii?Q?T3Uurtc8QteXul3vQOSbMAmEN9321pqgomxnEt4CqkqqvFEb+GOtkeT55IUM?=
 =?us-ascii?Q?bJQoCvg+tJdLmnzRYKwSbjTU1UhhuyH+SGTfouAM2150IWb9zZvPwlvNQ0I0?=
 =?us-ascii?Q?oF/rQug+PzoJxfX2eoWMPSwcmYO91qrl1XVT5RMyiBNGbAiaUu86n1EN4mmX?=
 =?us-ascii?Q?xWMVqJ28m1ni7jeEzvYT8zc2lUUbklocBC/ifJNjITUOeuX9qr/bkwIHpWOT?=
 =?us-ascii?Q?xZiZ7jUV9fHdinxzKqdMu4p4rZ2OMljfpOs1u3sFhLDY1gNjZO4OIX9gVn76?=
 =?us-ascii?Q?C6nil8i2hW6/h69bKp56s+4XiqjWO3UeCjWHwQpxG/PthofGIWG/SotTdLd0?=
 =?us-ascii?Q?/gk6M0zK0E5hmLqB/xUifLBdrJmcxls=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a279c9b5-707a-4665-cbac-08df5f40f05e
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB6958.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:01:02.9312 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v48fQ+NZuHGEhAnPaylovR0/H5ZBXDaYeKkI2qil8DMlZyKXNZ5tpbaryRUMvkMOfchSWc/hlVWAxxHg2k0fjvBzoOKs+Wy1DuQT+Bwq3mA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPF3DF13290E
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

The sample actions accepted any port id, including ids that do not
exist. The invalid destination was only rejected later by the PMD when
the flow rule was created, while the command itself reported success,
so the mistake looked like a driver problem.

Walk the parsed actions before they are stored and reject a PORT_ID
action whose id is not a probed port, so the error is reported by the
command that caused it:

  testpmd> set sample_actions 1 port_id id 255 / end
  Error: set sample_actions 1: port_id 255 not probed (max 2)

Both nb_ports and rte_eth_dev_is_valid_port() are checked, because
RTE_MAX_ETHPORTS alone only bounds the port number range. On failure
the action list stays empty, so a later flow rule that refers to this
sample index fails as well instead of using a stale action list.

No functional change for valid port ids.

Fixes: 43eda38f51a8 ("app/testpmd: support port and encap for sample action")
Cc: stable@dpdk.org

Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
---
 app/test-pmd/cmdline_flow.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/app/test-pmd/cmdline_flow.c b/app/test-pmd/cmdline_flow.c
index 68560673b4..e2479b7e10 100644
--- a/app/test-pmd/cmdline_flow.c
+++ b/app/test-pmd/cmdline_flow.c
@@ -13963,6 +13963,30 @@ cmd_set_raw_parsed_sample(const struct buffer *in)
 	RTE_ASSERT(in->command == SET_SAMPLE_ACTIONS);
 	data = (struct rte_flow_action *)&raw_sample_confs[idx].data;
 	memset(data, 0x00, max_size);
+
+	/* Reject ports that are not probed, so that an invalid destination is
+	 * reported when setting the sample actions instead of when creating
+	 * the flow rule. On failure the buffer stays zeroed, and its first
+	 * element is RTE_FLOW_ACTION_TYPE_END (an empty action list).
+	 */
+	for (i = 0; i < n; i++) {
+		uint16_t pid;
+
+		action = in->args.vc.actions + i;
+		if (action->type == RTE_FLOW_ACTION_TYPE_END)
+			break;
+		if (action->type != RTE_FLOW_ACTION_TYPE_PORT_ID)
+			continue;
+		pid = ((const struct rte_flow_action_port_id *)action->conf)->id;
+		if (pid >= nb_ports || !rte_eth_dev_is_valid_port(pid)) {
+			fprintf(stderr,
+				"Error: set sample_actions %u: port_id %u not probed (max %u)\n",
+				idx, pid,
+				nb_ports ? (unsigned int)(nb_ports - 1) : 0);
+			return;
+		}
+	}
+	i = 0;
 	for (; i <= n - 1; i++) {
 		action = in->args.vc.actions + i;
 		if (action->type == RTE_FLOW_ACTION_TYPE_END)
-- 
2.55.0.windows.1

