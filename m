Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A65606A334
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=kww88cBD
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 79857401C2;
	Tue, 22 Dec 2026 11:34:48 +0100 (CET)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022079.outbound.protection.outlook.com [52.101.126.79])
 by mails.dpdk.org (Postfix) with ESMTPS id C2E23401BC;
 Tue, 22 Dec 2026 03:40:56 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JP46WBO/GY62Byv+JhVtwfCwzA4tCAbC3BVvXyYwERru/LL/fCQ+/HlB/Nteg8Mv2gLBBeSHlyN5AjmBgXvG08QaqQuvWRPOwUPW/Cdq4vez2OBc8EggkCTf+7T2BgnSGbj+FRsQg+436FlaVxssSWmvBN83Gq5YmmiwGbQbmD5X5VqAHCj+ady7P7FapiTgMFDS3Kzavd9Q38Fa/MK3zGkeYClZvbOUlI7wQAHyFrhnma/ZrHygfind38FoFOqBIwdOhyR/bnAijVfOPK13JPTl7LNIlma6x9SevwNCUa9it0alKDUsBXUEXHfUlz2epXzQ7kvPUMM6ximvGrwaYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xwQUfmonOgYiIg9H6Yx1rdAs3AHmXZ6kKVTBX5ehWuo=;
 b=TiQj3i2HobwPP7O2E6S1+t/rtYjTfDjkgMKaX05KZWwrBJKEljCkB4DjW6VcHOOO32aKBOquQFeF4CjDT3Valy+TF07V7dZtQrXMcd2rBhu7Q8aOl6YfKT0jRtnW8ml3aPwFeUvN16P3c/fuzhvXFYERgotOoNRyyRh1VYakLU1NFhO9CaqFL1qTnFJHbpBOq/jaKpQTuLJZEpKQPCZPHYWHQ0i1PaCHMPc0J4IDe/7PZBZc2mRRvLecNpU+KrPA+Ff4Zz2jVCY5BXI3LQbZdQcN/4SUqup6VSUo9KcADSsdoClLo8nbqS2708IH6s2+OySZltMgNUi1pItm+1Qapw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xwQUfmonOgYiIg9H6Yx1rdAs3AHmXZ6kKVTBX5ehWuo=;
 b=kww88cBDsv3bEbnRBjsdFsEzxUE+AQQLAjlTQKllrlE87Vvuk5blzi8TgONSZP3EqVY69zBh2pQX2BH2NieVTRGm9F64NGHU13FV012IopWhvNDn5z1/s5rOJlWV4L3Siy9vpfHCkh+auLnuejFEyO0VdjCuvD6+cXEQoJ+7lr6BPMrwamuIAPhut8/7jPRlENGXATaNbQ07beUkB0OY5v+YAi7r8gbHoCYy/FeEOKYtgAyNS5fLGeurDcr7bWgtv8IqkdPjKAYXKS7K0BMpxiNge/HZTS15Zy9YRhT5Q20vxlPpEr0b7X44Owkg93Kmq3qy6QOgK40usjx9puAAnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com (2603:1096:101:1ef::9)
 by TYSPR06MB6972.apcprd06.prod.outlook.com with HTTP via P2P;
 Tue, 22 Dec 2026 02:40:50 +0000
Received: from SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928]) by SEZPR06MB6958.apcprd06.prod.outlook.com
 ([fe80::4dc1:6d4c:47c8:4928%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:40:50 +0000
From: Linda Wang <linda.wang@jaguarmicro.com>
To: dev@dpdk.org
Cc: orika@nvidia.com, aman.deep.singh@intel.com, stable@dpdk.org,
 Joey Xing <joey.xing@jaguarmicro.com>
Subject: [PATCH v2] app/testpmd: validate sample action port id
Date: Tue, 22 Dec 2026 10:40:35 +0800
Message-ID: <20261222024036.765-1-linda.wang@jaguarmicro.com>
X-Mailer: git-send-email 2.55.0.windows.1
In-Reply-To: <20261221090046.713-1-linda.wang@jaguarmicro.com>
References: <20261221090046.713-1-linda.wang@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0202.apcprd04.prod.outlook.com
 (2603:1096:4:187::20) To SEZPR06MB6958.apcprd06.prod.outlook.com
 (2603:1096:101:1ef::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR06MB6958:EE_|TYSPR06MB6972:EE_
X-MS-PublicTrafficType: Email
client-request-id: e901b98b-2b0e-4245-b17f-d423d037b434
request-id: 945122a7-f212-429e-b0c6-08df5fd4fd66
X-MS-Office365-Filtering-Correlation-Id: 945122a7-f212-429e-b0c6-08df5fd4fd66
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|23010399003|1800799024|366016|56012099006|261009223027099003|55112099003|22082099003|18002099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 1tKupTsVHriV2KIvsks+LRb8fG8LfJdGobNvOS783pAqjBMFClpXtknsP5wALkDxO+TAkBT4MIS3EhYdKtXDgta8DNx5Ns9ASTwmg6d5WrDOtEuffzaJsu70fU9KHXPKt+KM+rEO3STElqnn9AEof10eRGy5kDfJJnNMDrAwX1Wfb2xPF4ZME4UASMh54/T7iUnJKFuL+MmQxTPaFq76nxB8akTwktdGI0TGrX18cIzCN785YkoQynTUGWbPESFbHTMO8Mw+zU6Qodhyx3bw520Dhr9OPLM9C6MeSkfYQQxzvRmB+7ow1QQPYU2kCT0lbLmNnns18BSpvfXR8jZX/UObka7/KeFF08jxbbeEIUaFpTR6BJWATachMzrpx7OzNpHv83v1gLwj4THUSB5wDD/jYQfEjhORO6NPbxkYr5o8Nd7pd3DDfa0kuIaLeKc91fqFjr+lAh3BuQXEQcE4F7IJHT9eQVb6g+vt1rkZNVmPcCl9h/15u5uFo6NyrAO9L7LtbJQtAsHpzZtfNiI2iyFRU3SdsXanqKA1rI7UvR/PuQkqsX3wy3tD5GI8FLhp2EUTCdTJbvEmF3pYM3UEYKoiOF9R5aq8+rzMqVnuggHWqbUW5zRRubRlV5yfwvSTvasdnhnrV2RvgTm6wWGCScDMwY0SLusxTRBWuoX7gbAtIpGQxa8LKQ/Kf8UYuvtKxQfbb5YWkf35eG7i2p5ZSrPNSJOPdokKqyaowaWHSBg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(23010399003)(1800799024)(366016)(56012099006)(261009223027099003)(55112099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vNA6dR1AzOFQJj3PlUfryY6Ap1h3IB1I56OlDrZsOmj23f9tUwk+DRzcf8eK?=
 =?us-ascii?Q?X0h04f4GEgCL9yNqC2ml/dQekP9rFYcw4GNDaXKAGu2IXW+FwPBvHYpaP86b?=
 =?us-ascii?Q?ntmsr9JrTZncX9+hprLiQhFCh3u03kxIxZk8AuiZTygpmx8E+wz57svSsjfU?=
 =?us-ascii?Q?Q0Z9ajgt0wHdFOf3073+eDaE2xQFwFo/m6q88BwqVV6RLRnxfZfZC5m/PEIs?=
 =?us-ascii?Q?JR8PS26n6YmG7rjYoicQZhd2TAaFAx2sfqR3GtAcyibzrSpMY3Z16RJVwal+?=
 =?us-ascii?Q?oqugWGPmZ19sxtOjrnLI/XZYdlKlX78k9xoBqAtXCGxG9OQbiIBjje9gmZEP?=
 =?us-ascii?Q?P5JLrtFlmAIbscdCCyu7F8HwgW0J9mu5oKeX9j+Vrdqq1gjIMpDDgvUFh/Wa?=
 =?us-ascii?Q?xyr9A0pYUdDmktxIwMIRuiDte3FkRU3aQEktdixXLVOhobqA1NotksEiVfzy?=
 =?us-ascii?Q?TOwIgxi71i77RBd44mb0cUYajeCaq3+XT8GNj+IAzEzmh9iX4r5BzNE4b2Av?=
 =?us-ascii?Q?ENJAtIMLMnrko/h5VeuhqU/2cSgFJxZ7VcDPFDY1qtAYcXkgyGvsl9yv/gSd?=
 =?us-ascii?Q?lqs8Hq+u7e/sWz9n9w5EbNlb8sl3j8K0cJ4PN5BNEawz2/VhnsK9jrvx3X6Z?=
 =?us-ascii?Q?te9dfqCnJhKmZdAqC4BmKoCTd7Dj/pgypeXAc54EgjqCTPFwOMWbrGxBlMoP?=
 =?us-ascii?Q?4NjJISXUkiHLMhRvG1rHNpO1Bx6Pt34UOYFm1K0rBQzruO//dxmEp+ycPeRf?=
 =?us-ascii?Q?FqsP10nQWULA641j2bkd63D3unxXKrFZA/h02AQ3hnz03pA4hWKR8RAUGHsw?=
 =?us-ascii?Q?Yit2fVSdybevQFzstnq+s1ELkI105ZqeTXv5VwHi5YxkyiRA1K0kCuQALhHG?=
 =?us-ascii?Q?qetSFLeAMsYf7N+TlvFPYOlvf/KjGWlNqPUICA+palobmVXYa/a+MYrsGCOs?=
 =?us-ascii?Q?JQJ798Bi11uTck8x/O02CsDpM2+nbPJnxP+dumg2xQkUg/EbDJa/YHL5005s?=
 =?us-ascii?Q?/i2YZfNtCXjfFE+eDiJLAqaEwjP2mKv4o7ng/t/VfgZAdPOx7WPrC/GtEhix?=
 =?us-ascii?Q?qvUZjQMP0Q2f+ZpQIBRhTi937/h06AYCYkxA/3W0gwRTjh9QRUgoR1dFAB1J?=
 =?us-ascii?Q?oDBR0JBRUgYqoQgFyv5Nf9EYCv7IXguoCtAsKp7jXn7+zUY0y+blj5NE6Dhx?=
 =?us-ascii?Q?5szcXoa4yVxKul/7diWUCRJ3tCUiFSwOgO+S9WqZ2/Blmujwfpo0m7wDy2MS?=
 =?us-ascii?Q?41jmG0YQAh19Mv4Ic+jPiONBojAgyjlkE0SIMWB2YIRl5l58Rqo8v+RhSHFh?=
 =?us-ascii?Q?irVr1SzzYX8xBPjJqDnKZk0zVun9OAs6T4z9neRdGz5QuO07ozs4nwINHTYZ?=
 =?us-ascii?Q?YCmno34FuZW/tBhvKNRfk/IKcsNXIORK3VPbMkLvJeq+plsa9NEa5a6KTMVM?=
 =?us-ascii?Q?hVXHqg18t3TlcTcZSmBLeRqTyLi7Z1D97mkEwKbdamMxC/KixHIhZu4Xt1Au?=
 =?us-ascii?Q?At4hvfy1N33xBXBMNUkPg7b30Oi7cUe5jY+3dPbcB8uWHVZndRN2go+CF/iQ?=
 =?us-ascii?Q?AJVvb8+/OHgdTDMurxuUdoYb/FjUggJ3RowJSZ4MAV3UL96GxGCm+UaVMFLC?=
 =?us-ascii?Q?B/5Yi+BCdZKPJz5pVZgMMhIWuiRzus+W/iPy4UixpGlGk6hCknAq15CJYfIx?=
 =?us-ascii?Q?WgkoYqsrGg5Fxrkyc5KzxkmcoZTmerQ9183lY8EUMlR+Oh59LFHma5I0Zl8d?=
 =?us-ascii?Q?P5jASbmJLgLylvAc3wSJzti9bFUALyE=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 945122a7-f212-429e-b0c6-08df5fd4fd66
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB6958.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 02:40:50.1262 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NZVq428xXJLBK2fM5itN20ad4pS7HRL3yGs+ShpASmaXNRUxkHJW7ae1Xsbc1ni0m/3USmQKF7SpnjrENwtyXXO08BaOAunw5bLtx/YNo9Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6972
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

The sample actions accepted any port id, including ids that do not
exist. The invalid destination was only rejected later by the PMD when
the flow rule was created, while the command itself reported success,
so the mistake looked like a driver problem.

Walk the parsed actions before they are stored and reject a PORT_ID
action whose id is not a probed port, so the error is reported by the
command that caused it:

  testpmd> set sample_actions 1 port_id id 255 / end
  Error: set sample_actions 1: port_id 255 not probed

The id is validated as a 32-bit value: the struct field is uint32_t,
and checking a truncated uint16_t would let an id such as 65536 pass
as port 0. rte_eth_dev_is_valid_port() covers the port state and the
RTE_MAX_ETHPORTS compare keeps the argument within its range; nb_ports
is not an upper bound because port ids are not guaranteed to be dense.
On failure the action list stays empty, so a later flow rule that
refers to this sample index fails as well instead of using a stale
action list.

No functional change for valid port ids.

Fixes: 43eda38f51a8 ("app/testpmd: support port and encap for sample action")
Cc: stable@dpdk.org

Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
---
 app/test-pmd/cmdline_flow.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/app/test-pmd/cmdline_flow.c b/app/test-pmd/cmdline_flow.c
index 68560673b4..bcfddb25bf 100644
--- a/app/test-pmd/cmdline_flow.c
+++ b/app/test-pmd/cmdline_flow.c
@@ -13963,6 +13963,30 @@ cmd_set_raw_parsed_sample(const struct buffer *in)
 	RTE_ASSERT(in->command == SET_SAMPLE_ACTIONS);
 	data = (struct rte_flow_action *)&raw_sample_confs[idx].data;
 	memset(data, 0x00, max_size);
+
+	/*
+	 * Reject ports that are not probed, so that an invalid destination is
+	 * reported when setting the sample actions instead of when creating
+	 * the flow rule. On failure the buffer stays zeroed, and its first
+	 * element is RTE_FLOW_ACTION_TYPE_END (an empty action list).
+	 */
+	for (i = 0; i < n; i++) {
+		uint32_t pid;
+
+		action = in->args.vc.actions + i;
+		if (action->type == RTE_FLOW_ACTION_TYPE_END)
+			break;
+		if (action->type != RTE_FLOW_ACTION_TYPE_PORT_ID)
+			continue;
+		pid = ((const struct rte_flow_action_port_id *)action->conf)->id;
+		if (pid >= RTE_MAX_ETHPORTS || !rte_eth_dev_is_valid_port(pid)) {
+			fprintf(stderr,
+				"Error: set sample_actions %u: port_id %u not probed\n",
+				idx, pid);
+			return;
+		}
+	}
+	i = 0;
 	for (; i <= n - 1; i++) {
 		action = in->args.vc.actions + i;
 		if (action->type == RTE_FLOW_ACTION_TYPE_END)
-- 
2.55.0.windows.1

