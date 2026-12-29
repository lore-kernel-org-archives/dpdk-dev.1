Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D76606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=GpzBYjl1
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2ECF340203;
	Tue, 29 Dec 2026 09:16:02 +0100 (CET)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012030.outbound.protection.outlook.com [40.107.209.30])
 by mails.dpdk.org (Postfix) with ESMTPS id 1CC17401E4
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:16:01 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dkpzixxOKb8f5xaJ2y8WkbirJ/LPI6cisoJ2I271yEtf7OgR0WnEz8cSpZ/r6MR5h06GYPS7J1xsQ0tYgD3L0Y0ACWLTHgk1RouthDGFQdUsO2x/aFtw/w+YquJzv286sV9D57Fx6F8yFlxpuKql05hfEu5OFlfm61ORmqWiRdXW3i7bOw/Uq2T0KRlHxJPxay6r7tyUrZSh0WQqgFZUKbG/HcyL2ZBlECVB2a7o9KPAw9qBkg09i+ioy3khFL/ibIzWZOvHuFyUDwGGvG6LdqxMnR62/ao+gf3sxoB7ZdaF/6IxCnBxooPBQkaoKndxVYogLZuDRnzfbOPjc3JLKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gxxzK4CsCbokWGBljextoWcBKSQ1eSBan2Il9dL502U=;
 b=ytA3gK02ux4bFqBlNNr28Hsabppe1EQ0ltHo1mSHwhqweI6wtCKOUhTcOCi3+3B+Wi4oglnfwaWV7S4nCKy0TJ4D1VvRdmPSm0HpLYEWlE7fpxj7v0pwtmKr8ggxJAI2xQ0gvKDoBrIu94wokuE9+JmomlBvm5jelkThGLBPHDl5yuXhd0M7thqNBAClyB7ydIRHeiyB9+W1Du6M4DhsgjfxwU3XEX8lUAH6reHxnPGI28CiQK75ZkopwPi2YoJ3ffIEWYtQNBFtgvcFXsJZmI/GY7CgL54EecUpf2UyVdAfel1gHbg/YBlIuPYnFWZpgF07ccZwRdU698nqcu0vgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gxxzK4CsCbokWGBljextoWcBKSQ1eSBan2Il9dL502U=;
 b=GpzBYjl1oExQ7f6yhmwpDIX076yYTZXo2+kG9nyQpSZgoD41hKLIb7FaVHaoj33BeHba8Y6JpnHoAA5BX2O9Giycm83BOxf/oXGzgnE4+L9oVOCEk4A15lwE7ivjWvGy+5WjCoFHP3jys1E//UODGfzAUQ8n7qC3KNGKQPSgSz1KminvAI2DJZlc6Fe2zRPBkOoDUc4Zb4BNXVBHDxcmsrxs6BATFs4Kuj2dYGYiJEoH/TzUoEqgfmrB9DvNN1eMeCKUzu4U2sjXD9Oi/MWo+FunH2ZEwtJkMwnlh6oWPjO46DKetraPO58XbOr6hfc1ztvvhBjNz1ZQC5qmNOa1Hw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 PH9PR03MB987779.namprd03.prod.outlook.com (2603:10b6:510:41b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 08:15:58 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:15:58 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: honest.jiang@foxmail.com, fengchengwen@huawei.com,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] app/dma-perf: free operation buffer on teardown
Date: Tue, 29 Dec 2026 13:45:49 +0530
Message-Id: <20261229081549.218997-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0003.apcprd02.prod.outlook.com
 (2603:1096:4:295::15) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|PH9PR03MB987779:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ce2370d-fad4-47c6-0319-08df6583f791
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|55112099003|10067099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: sqi0/usef2BKWvi5NwydOhqPMz3UQQNzoQleUMbuihL5XeOJurc1wkZMsmmyJgNZ+HBX20b2t/3UZJZxeEPfK6yZ1qenrNpO6u6Roo+/eEWLEUgilFQMzqkPanAEorp9hbdI+SGJgCPJ/5zzcGMdVPQ/DQFX9xPgvRDhv8WF0OK+wMLLSLrDbaBHrdUehbNGZkKQh6FnwUohKjwLlaqWLLEIvnAfZVEO/Ix+M1ue+g+UNmBvAPFrt6H2n4ZDJP/kVQ4pxziAjLGuX9RusL8N6iwL9EEEwNazqcgV+a0wmhbOjG2dstj/6kksNqXcJIOzRw1X/2UjKQG/aVDrDEEEZv9eKl36O7cxdfUj9J8xQwO7InCYtQyXpsuK4zi1F7tCOoBlTM6fyQLQqSwU0zbxLaLQ2St7SOMRYFd2pX4hP0PPPjwdzEa2K67BjNO+eXKOMuDTizxFQK0GE87bQgrr8yxTQ+e1jiVGyBRCv+GGEIuuCc2H+0Vlaxn73o43SfLFd677xvdo8nrxCSv17VjlSntfQl/r+jWCOJzgkTliItj5qBGoEMqB1rcCRoGZROR4MZEHQ9yzOu22Wfkvjusdb6CEaP0gPpv9rmiNVVFi+LbQOxYr/QIkb3X17pqv15WcYPN5+YXYz7UU1Es5M9WjsRQ9dCzEbIGkF5ByRwChmY0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(55112099003)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?d4y6WFbiuuma6/XOauQ240FYhyiG5aORE9RSqqRnNjJm6hT2m9cPild7utjG?=
 =?us-ascii?Q?Z/rvlGgOKVMqx33xu89bzlM/iKYkionU0FbpKbLNbhWMWaZ0Y4XRbSmRy4vj?=
 =?us-ascii?Q?bM8HqHp2MVaBhQwbSjkiyj2V5B6KH+YdIL0tolTagCAT0hXUe+C4GGGD43rX?=
 =?us-ascii?Q?mQZSDQcYXllXGGgUZRHVzkATlM+m++cWOwun/09OKBI2WWIMgqZpBDpHr9ju?=
 =?us-ascii?Q?QXd03n+PdL4pBriYGi+24sBRKCeD8jUD8NqXsG4eizd5/m5sXtU5z5+czB/m?=
 =?us-ascii?Q?0VfY4G8YXvNavkR1MQYha5+fOpLltHacpzSBYczNw+VgXtf+J4nqAu9+Ao8n?=
 =?us-ascii?Q?weo5nS4kCsy1WLgb2fvuG/PHG+lRQZb62uBOK5zXQBy8P/oUraBn0ux22CD4?=
 =?us-ascii?Q?BUpwPzHbJB4l0NVgixX3dvSNekkP6k6qgnGQrIjav9XK9R+iTTBDs9iIxpLU?=
 =?us-ascii?Q?BDNRKZCEUVg2f+jYb8+c7sjaSXlx+h56OnUC9SKYvOKrAJPfB4+IQMy7hGWR?=
 =?us-ascii?Q?yC94kn2d+/dc7eVK3VP3o4bw0BNXTvIHxPoEbBRO02Q2Uz/RT/PGIoh8Xr0l?=
 =?us-ascii?Q?LMT1buDoYKqZQ8px0vwrqZzsUzNi7JMrl3Ylnre5jNfHdY8M42GTPPK7E/S+?=
 =?us-ascii?Q?xZbz2cmSFnjvWfJTPyRhdd4nzjUXJK8vq2CbvIay/CHaJzxq5/6EAL+blrTW?=
 =?us-ascii?Q?oqEh+s0BcDJyC3tdY4f/QjVlush5r80mafz1EU1mSCbXE5ygnIB2DFdVVoAH?=
 =?us-ascii?Q?o6Ka7ApxYY8FGPWWufJbnKJek1coEbjY7MeaXLxj+WiDO9/UBTtM2VL7+w49?=
 =?us-ascii?Q?x0raQo55T2RB4XhoIy72qJYtiMcMkmUL2np22j5VasBKDk2Oae9791kIjIhn?=
 =?us-ascii?Q?fJCwdoNeQAO+Z4hHnMT7DGf3/tJiCDrYzAMwzN0HyHhFsekxrCLbI2yexjh6?=
 =?us-ascii?Q?o6uP3ntWiR+gDfaJOlOTd62pFuN86DVJL+/QF3uQ6lWjafE25MGeSLhQtjAt?=
 =?us-ascii?Q?UbzZvrLfcvOsgbutRBN1qMQiFWws1l3YaT1VcNmllNKSAhuviu7e1nkQwDLp?=
 =?us-ascii?Q?OooML3MveBUwePfjVsu47tOG5BdwB6xEo+79O74OyXmq/n3Lj7+8jYXNw23J?=
 =?us-ascii?Q?N/xc46HDkCGNYgglNZ/Udsegk2NQ1wEcppmGATgvyQEtcKOhmLPLFkQbg68J?=
 =?us-ascii?Q?Kn4lLD/17ipg1H7FCDGwnQoy0LSo+murRgBX6DR/CwicPdT5rX6H03K7T82B?=
 =?us-ascii?Q?0Na4Uu7U6qif9hXii+OgVPOcDK4XBN7YTF5Br/GVJCKHP84P3SnPN9ryb4il?=
 =?us-ascii?Q?IEfrhqzbGcfUM1SZ15LwkPhdu6glQI/BsjIgYE5bhFi7cAQfQKaGwsTlb4Lv?=
 =?us-ascii?Q?VxOosWemPHT93bmJl7vZ7NZJC/IJNoSKNX5V3nO7ILnuFTkcHxL8eHRadBEi?=
 =?us-ascii?Q?Xbh50D7OWniIr3T8adoriSRzYCmEOeLcL9l4s6Svj4D/O/hhC/0lKN6vL/X/?=
 =?us-ascii?Q?Qf+Av4Z3I9PJ57XuJ9wzsYfM6oSdp/uRAvHc2vWWSw3NyqtmO3vKKFM7GxGM?=
 =?us-ascii?Q?+Kl+fV1ipQjqfBfE+oaa6oTBIzYvtCLXDR7ByAlKUunMI3G2iHksvOtXw5ol?=
 =?us-ascii?Q?VFI1ndUCiasJsCOzkWzPLiUMbsJIXTOxzVRj0yOI4bRVDQcoIwbp/hbXPR/S?=
 =?us-ascii?Q?xQQDVY3p9uOnLRmCBP2cgwVrAReSAezYmFO/HguRBxUa4U/WjaHdI4Wwvl+F?=
 =?us-ascii?Q?J6fF7YmhlQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ce2370d-fad4-47c6-0319-08df6583f791
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:15:58.2095 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IdxrAp/TkrRmjH+pv0lR3ENeUTrTuAKV05LQhIWI3YYYLt/yWRN+d3WB9vNfExlaSzggEMSBPAvzBO75e4Ve1CqR4n3v9g4dI9s2vjyRX9Q=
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

setup_memory_env() allocates the rte_dma_op structures as one block
and stores pointers into it in the dma_ops array. teardown_memory_env()
frees only the pointer array, so the block itself is leaked on every
test run that uses operations.

Free the first entry, which points to the start of the block, before
freeing the array.

Fixes: e1bfc8d5b89b ("app/dma-perf: measure enqueue/dequeue operations")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 app/test-dma-perf/benchmark.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/app/test-dma-perf/benchmark.c b/app/test-dma-perf/benchmark.c
index c0ffc859bd..ae6e7912d3 100644
--- a/app/test-dma-perf/benchmark.c
+++ b/app/test-dma-perf/benchmark.c
@@ -714,6 +714,9 @@ teardown_memory_env(uint32_t nr_buf, struct rte_mbuf **srcs, struct rte_mbuf **d
 	rte_free(dst_sges);
 	dst_sges = NULL;
 
+	/* dma_ops[0] points to the contiguous block allocated in setup_memory_env() */
+	if (dma_ops != NULL)
+		rte_free(dma_ops[0]);
 	rte_free(dma_ops);
 }
 
-- 
2.43.0

