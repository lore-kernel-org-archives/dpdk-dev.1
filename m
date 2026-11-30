Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362D4606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=AbaDNg0K
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DBC98406BA;
	Mon, 30 Nov 2026 09:32:19 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011056.outbound.protection.outlook.com [52.101.52.56])
 by mails.dpdk.org (Postfix) with ESMTPS id A8892402B2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:18 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=we7hKK8lqjIRk8V1s6QIBk1fVm5ObO+kK9Gf5rfo35F+WstdRjeag4US5OOD/gp9j3EwoeqX9fYpvcwqmDlqTwZRY9YZZgbC2E6bBm4ff6q2wUWZpDKNqnEK8RnVQfB8CoYZeGU3Q48na2bFVH/wOd1/geOIKzKSsc5ZF1xcboYy7CPUQMpxYg94sQZZ8baC3wVQYzy3BmNHm3MO77TkUY2590BMjBrAxjgxxfj9LEA0I+mrv7nQmSE2dRtHxGWqv0sZb+MMxp5HZUC37THlU1EEBWQ7+xhdNVRBbSj5wF0NVbD5H3zwLAXlBjLXohrh36UCmwopXq2ihXj+Ooumlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5OFaIwE1oFyjTmbkkSczT6d9QTWOrCZM2Yp1n9JsdwA=;
 b=m5LcyQoZ7VOw66xsL7bVuQnE6/hMkURackYdKVC1ext30b4q5n5mzGfcvkbkOiUBF3/jY9sMxnW0z2ab4fuS4AR2Rb8WLsO1z8rTa2x2i0OrprcS1b12Wk0f7yD180EueFuGzTK1yB6zC6ZialaKfBZ7496Bb++2oesOa4huPBaTURbwGk50d9uquVDBdoSta+U8Mb6smyGh1JliP8+5+SgpvLWhjMMnCj700GkYER3+E0pnzL0+4LkWLL/mCmtkSepS3YjpTAe/FNVJjqmoJe/WrPbhiQ3mLoedIR1ljDFwpLgpe+V72HDsYmde9kDiTa/rUYbIkRmKblAvHZ01aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5OFaIwE1oFyjTmbkkSczT6d9QTWOrCZM2Yp1n9JsdwA=;
 b=AbaDNg0Kh32SRzDVEUKLpS0JkjKltUizlFPWE709NrDq/HQMUnECw3NGWv7f1XMgKCSd8zpGMyjRX4lESKJOSj5p8HpIE6eq3dNHAAOQh4Y0xHIe4y6UtywwxQ3AxOXze4CdQwmSpyNzx3o5E3iNiMLu2Sl9rhsyMjEHNJ7uXgL/z8f10oJgkmveXW2t9BQOOZaDQplQVwVOomZtVqNnWKGDkz5r6zFwqMsKwakM7n/cqww3I3IrZC5gpRYj0ZUzuhzgmYjFAxG9UmSWJY88nz2VhQFITUGkRJh8ruAaJUZpZLEAlkcjCNuf9Y+aITTv+Q2EPqkJvO4Qj8OrduTtXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:16 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:16 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 07/12] net/pcap: fix minsize build
Date: Mon, 30 Nov 2026 14:01:38 +0530
Message-Id: <20261130083143.1629652-8-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 747b476e-ed6a-4621-f44d-08df4ebc7081
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: ozwKJNYfYRv21kOO3Yc1hCI1YW4/NyF6fmuflksqy+MTGmkdkZI0bo59G+XdQZSzm2LRw5PqvdefhKZWJj+P5JvMooDGfBxz1GQ/NfbhJHAgzYnV4QRMZu0oLp5SrTPskKXbKidmFzVFdwy8DqDoOHRuWPrJHtENq44mUXBCyqtM6egfzjrUZeRbhGNFyxbkhsu6BpeXZgf/xf992crqHutJdUWKBK+B1kDemOSZcrRB8r/wSw6yd1KCI0bRCdLQTdinOxcMbzLiB6Ue9cNTQ7PtHCMHjZ7WEZFGN3Pynmg6ImW+zTqgdvZhfOD4fh/SVOovxqHTR/TaOGqOXUKvsxrteuhfokrWspxk3pTRBj08tJh3Hue69oNudhvcl6AT+vC1+zjxLhtwuC1NHJWtGOWenr8OJabVF4DomlJfn77ZYiH/hx7+jxZVnpJP7OOXBZWBdXrINF6xJKV9s2cX0XsfBbDKLkXykZzuAU7j3MOmr2LPvsfU2Ig7hHFZBdB2eClDI3bbCDUR8MTXuzQXmH9yWlS9zIy91V9gRwKhiDsQbQVbaXKyjfeCJdThz3Riwth6SiC5l778fU4Op92bXr6JpE1ievtbB0T3qLwyb4dkpX2PRrBHloJRtNN8FQnRuw28c9UfGNfoLqGgYSrH94nMM38K1qyBvlGucuU7S74=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dRULL43xrkC2dRAFVZrZQ4ebiNvtRxANkeGA3iF3YvSiF59x5flzwry4sBf8?=
 =?us-ascii?Q?2NRrMTe3Q91YANYBwOqZJlI9aHnDED7AqrlNYgh8GK9WrqniniVCGcu/CaJo?=
 =?us-ascii?Q?lNoNwDYyBpLoefjsbg9eCCCoh2yLUGu6CuAuIfCJ4W3ALBbdzi7hlxDCizUX?=
 =?us-ascii?Q?YyiZcSRx0dbi/rutfyLAh/XG67iw73aNICEJOZU4EP0UHKZnrtXwG536W84w?=
 =?us-ascii?Q?wGaOoUCDpvj4XkfwGlMpLdTynEMROmnY/OzHeOiWAo0kfOkRpcZ81QohOLBu?=
 =?us-ascii?Q?DH1gpFyN0ATwP47LJcOxjUpqCi6NJWvjTiaubhPEHUIGjR3DIOD3jaDqgUA2?=
 =?us-ascii?Q?0U589jdQj12le8G1kcs9kPaVfQiBNJ9FUi9uOpKCUQjsFWmZraXq+I6mJaoW?=
 =?us-ascii?Q?ZPaY2MIXyeaPbpB7U2cXyYF6NyRjx2XZl/Dmx4Pd+oXKAoBOESHc7xFn8ubj?=
 =?us-ascii?Q?qM17NSFjofWDINf3zQxyS1yAA504b5JBaF38p29zuuGi3TY+29Fcdry5xpko?=
 =?us-ascii?Q?48b2gDLvIc6qkE6udH4m94OPFl4vnPwKtV+EzCurra54ZPCiO49uxN8STxU3?=
 =?us-ascii?Q?wLZQ1KG31FocdM2VdcfSxn+yNKUgcrE75S82ZahqwNDCUS3s8GeaUDL7w/Au?=
 =?us-ascii?Q?R4zxswpOrdWFOwjAM21XGro6m7j3433U0mli8kDQZrPz1N8b8SaVYrOCoM63?=
 =?us-ascii?Q?4cKWJaBkIxke1fFIukVN0OawnWP4ZARq3VRd1mMfgKnOKsbEowuRIGTtA0bP?=
 =?us-ascii?Q?r85iELK3ezMkHxru9vVA7a4t4q8bzuXbeeZIk5m4F6wT96tcga5P3XPSkmZv?=
 =?us-ascii?Q?HA24QkA0ORmoPEBMXWbDZLPFG+3BjTo4EF8hceV6qPCEp35sKpW/q+S/glPC?=
 =?us-ascii?Q?6aqSpygjRwkAqYK2Tl8aLOc4s23KX8ZMlyIFGeOQFn0RrhO4ug4YSUUoB83Z?=
 =?us-ascii?Q?WowLXMugDq3tKXQR82MIChYZR7ISiZrKHyabk2waQOthJ3qGUjEk/pdzQ1Fv?=
 =?us-ascii?Q?PCJkgDjipeN2EoHiuDgYUtwsDbWBf37cRFNRmV60ZF5klvESTFZrxfL3psNX?=
 =?us-ascii?Q?acEb+Wtbeaob1czb3mSxcU+mF1Tas9i1rB2/WZ+AV2luYYf713gdILzbgik+?=
 =?us-ascii?Q?NHFb+huAfzkZZ+M3TBiZI0YzNrvAajBo2gAQZzdgSybMQ1HhFhLstHCmS3Ji?=
 =?us-ascii?Q?+xMdBN274b3itnn5YyA6Y2tVpJ9L/KJxHUP1eFbbKzDqR/C3sfZ0hlxcj4DC?=
 =?us-ascii?Q?9pWGj9XQsmy/ckXfAT8u62v7cUbiA8tVT3TQsvnJYMUixPadAckx9QGyFIGe?=
 =?us-ascii?Q?SIxQbpfgAKxzL0ZmOgIsO0uNwsT7aUavTdoc9v4ItBOgz9xWg1Oo89d09TtD?=
 =?us-ascii?Q?rwKcVLcSvtE7KLJoEEqrKyNFHJ6yGrhPF6wNffMjTgTN5CYIXxWvy/OFwTQC?=
 =?us-ascii?Q?yVZflMYfRJ0qkF9nHLHzhBqjmq1P55ZqCYorrkPd6L86TCoPdIQjeZthXyf1?=
 =?us-ascii?Q?QqCiAlMHWa1zj2eQaz5PMviF0X2GqKMff6+Nm/nbGamfMwCtZ9sSnYZwklIS?=
 =?us-ascii?Q?dYAptDqA4AqRJiPK9Z/lqBj1E8k676k2v2r8VfzI/1yVCw/LBkzVtYzmeFVR?=
 =?us-ascii?Q?SumZfI9mRNAa6vHRVxarHixwhxc+WTsZr23DRK0+UF2e+8wV8sSDu338fVo6?=
 =?us-ascii?Q?6nNJLnJFdWU1zqk+sWg8dU65y/8nS8gqxsJFAEtuNuiLnJyLYGbHl9A9Fh6X?=
 =?us-ascii?Q?XJZtfWRH+Q=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 747b476e-ed6a-4621-f44d-08df4ebc7081
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:16.0198 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CqeLuyDzkByabmZNdt4xDzUK+cW+ERqJ4cKf9kmr5vZylQR4r8cSUJiJR6FOIExeIRVxYl+EOI8Gv7F2FytyeMGLul1RYnB1dvowrz/100Q=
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

drivers/net/pcap/pcap_ethdev.c:286:33: error:
'pcap_buf' may be used uninitialized [-Werror=maybe-uninitialized]
drivers/net/pcap/pcap_ethdev.c:1141:17: error:
'bufs' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because the ring dequeue status
is checked before the mbuf pointers are used.

The variables are initialized to allow compiling with "minsize" option.

Fixes: a3f5252e5cbd ("net/pcap: enable infinitely Rx a pcap file")
Fixes: f62490e64d60 ("net/pcap: fix infinite Rx with large files")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/net/pcap/pcap_ethdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pcap/pcap_ethdev.c b/drivers/net/pcap/pcap_ethdev.c
index 1e114e0008..671218e31c 100644
--- a/drivers/net/pcap/pcap_ethdev.c
+++ b/drivers/net/pcap/pcap_ethdev.c
@@ -277,7 +277,7 @@ eth_pcap_rx_infinite(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 		return 0;
 
 	for (i = 0; i < nb_pkts; i++) {
-		struct rte_mbuf *pcap_buf;
+		struct rte_mbuf *pcap_buf = NULL;
 		int err = rte_ring_dequeue(pcap_q->pkts, (void **)&pcap_buf);
 		if (err)
 			return i;
@@ -1135,7 +1135,7 @@ eth_stats_reset(struct rte_eth_dev *dev)
 static inline void
 infinite_rx_ring_free(struct rte_ring *pkts)
 {
-	struct rte_mbuf *bufs;
+	struct rte_mbuf *bufs = NULL;
 
 	while (!rte_ring_dequeue(pkts, (void **)&bufs))
 		rte_pktmbuf_free(bufs);
-- 
2.43.0

