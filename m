Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4135606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=vBiVWRmS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0C0434064F;
	Mon, 30 Nov 2026 09:32:12 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013008.outbound.protection.outlook.com
 [40.93.201.8]) by mails.dpdk.org (Postfix) with ESMTPS id 0A31A4065A
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:08 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qn+JHzyhyHPxujep0IBkXOUFX9QCLXXLLGqMulPdDn1IML39FEei0hGbE7ZIbWUHKEl5FzFaut7lgTwhbR4pS7Vxr0y5XY3JIzF1zgt5MQ2NlYShMgDW+vIQkWdto4vEf+ezZfEVWWXlpopDjEuZbC4r5KQLtdgvdQk7IcZR+sg8f3qCTqZ0W+8KwPFaHPgiA1jO06upszMuxGp+7zBnrdZ+OlLDPwPj8PM27Ke384oiK2hr9HKqPmYD5DpjvieD+tfH/Wp+c8r/BPh9XlG4veVixQwHNZ/rbTySsotadAStd9Z9vLVp3ymmzATQtbXwkrHqxRG7BNxZ2d20xN1qjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zp6EkYa/6kAs6AFLx90Yn+D0j5skxS64yYeTXVcQI8Q=;
 b=XQyC5tme8DH4tj0lO8lHcCiQ/8MNM19HvYiavR22NAN3erC/rGzQhthnw1DaqUf3SjdZtaYmnC405sJHXcMBictudKZDUebI3qDQsMSG+j3Ie6crFts/cGiU8jwSwf6gkpagpDXytRxHk1HzP09DuyyQULuKXD56R9dxv62eXVOuC4Jg5ruiIaOap7FMBIdkVtfYaSV8BLJ3DV7J++6SWpvcJmBuxppwmOVtMoW2YFddNj5vJwdMGxSe5ZiJgZye6Bz1Mob5voH/i9xuX5mraspXNL5VY9H9ui/NBvT6n8z3P+TQ5oNXBoaK5qqe90KrL/c5aXk/Hc0+t/rx/QV4tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zp6EkYa/6kAs6AFLx90Yn+D0j5skxS64yYeTXVcQI8Q=;
 b=vBiVWRmS6c4J+h8tpJXCfrbQcl0E74QPJSHAOge7i1XUVNNw8Ts7R/hiDb1aaY1H5GdXDJ4vV5T3MMXt6i7LWtGVcsyVxGDTHPUYCxn78he59iauQI8jJ0qotBi6cLUbxTzUqeEgBb0ibcW5OH7MlaKH4qJHcyka1V5RFXjTDU5kpGW1RfpyN5rVLFrGqV3+LFhaZOYYfj8NehEx8RDoZ1rqsqj684jk1mo2VuqpBDrDKpgatUUTo05fsXDqG146jYZygElpq5F4cb1U673PL2HTy18kkkm/f/pqwl2PJpp6uEn9JuhYFBFepw9iMtrtjDHXrc+1y5kfN14E1fMUyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:05 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:04 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 03/12] dma/skeleton: fix minsize build
Date: Mon, 30 Nov 2026 14:01:34 +0530
Message-Id: <20261130083143.1629652-4-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: cfe9df75-80df-4338-22e9-08df4ebc69c5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: asvRFuYrUZ72I4mhLkwDrZEy5IN65av8ETH6Lysvn+AvvmVlYo6wa0Aqce8ZolfSSWMQRueiq+onTK5d/tpJkUxIBtRy2zB/PSHlhykBPDcOeXB/Cie5+WIGiXEXwlIf+TpDnxDlLMb/2fLg+0TmB8iJkFs+/ADn2xHV0lDt8XuQrF0Z/jIw65dQNCOFfI1HP260JaShnJccUKZdNptC4p0USxbVAH0/ctjoC+mrsJ4K67gCVgh83sQ5iQzv5UWtVI5AIfu8kWYzm8klQa9K5fTSAEmHVqiwH7Y+mbfGFXv6pfXY849FSniNSssFEI/lAh0K/eghV6g3EsSOHwfXgoIad+T0qvCGvxSVKOdExh45XKTXlEQ0K0xZVT31LlEt77YtTfBn/FlkR3eGeRYk2gpk89yaFRVaNAcDaRJdaTHWE/KRotkhNZgxl2fVUxoYa841Y3UZJU4u6+pVXtB1lO5+2kiMbgRcHBQOh+opGbrsgbKWzit7HcLIVUW7pXXWddPjqs8IF24Yj6Y79qMrzHPT/JvdMjvZ5EPaCCcga4PWxkFbYVxeZR9xj8/SSS3fkIifqVuoP7tDn3ZHhtRqU8hMiTbMp/k8oo4p6elizJTYnIpw/oL9290hft8S0JFitwES4LozRtnYLRfhKeiyUGKxFgZPpSUfFAbrdLIZUfM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W4izPcfwPpQfMxDO7ZhNfz1ECYE4UDMoczLq+Sf2VEnYLUA8v739cUnxkBzB?=
 =?us-ascii?Q?rDoLH3r1ste8smS0kETJ/9bxMsTh7YdMAzieVCc18fzIQXI9Ms0d0iVgIFVd?=
 =?us-ascii?Q?uIKt2aj488bazLonrn8lBrqgm93h1DUDtlE/iknz8tLKhX/GAgCxmLCAfBpz?=
 =?us-ascii?Q?YV98V2D+VtNj9wzfpPX5SYe3svtr6oh9sICaFtSWUGGgtsjMh5ddiZkpM63S?=
 =?us-ascii?Q?y1/YRBVRGrT4k60in2ajYNkz6jq54f0jcrerW2iMMJMzP9HIBX4YNTDBO+tL?=
 =?us-ascii?Q?sfMZssr4bIogrxcIQNKOJtAi85Q1ok0qMY4HdZhjdqZf0tTADoKmgsPkvQyI?=
 =?us-ascii?Q?1XV9gW/VdqpB3kCYa4+U14HozhPRs/YETYPo1GHpS8O0+qQsmpVSmvVLsa1N?=
 =?us-ascii?Q?jxn53j8VR1XZp9gYqEX0eEZrRIy6Sl+4SlON62xKKLFnHFUtr1Rzf7XUGQpU?=
 =?us-ascii?Q?J8gv2Gt1yEdm40kADDh9fKAU4jCJhe3Q/VFKjYTFvOFhhwC9tUbdEgFi9X4c?=
 =?us-ascii?Q?V6lM2h+lQdTW19kI5LOcgqhlE6cv3Dt9FWqtu/K2rgEtcptDr+MtpmWhREQz?=
 =?us-ascii?Q?R8gy+dJhl8E4FgGG0xtFknH8cQoobNIEoboqdIzL55GRQliFREWg6jYKAmW6?=
 =?us-ascii?Q?V8XsLbgh8WjgoLxX/YtGomoMfbt8NNs+VMcGWEcWf3ku7Vsz7z35cDAq1sdB?=
 =?us-ascii?Q?/KySoLNQLiPXJkl108aBgHB6gYM3PJAc+Y4mpVbYXwHbjqG+MM69WyR8kwq5?=
 =?us-ascii?Q?G+Y3zMfxx1sFGLL6WGDzbiEA1CaEwilHeKkKpRFAAQbC0yt0hjHmHTWOxeGh?=
 =?us-ascii?Q?hpg87/+3xc1U0Ja8iZrhAveZfbMgDN5uhhONOA0kjAdSSYvJwQSI5Hb/EBbn?=
 =?us-ascii?Q?OMjypom7vu2YPYvvAikuUtLXOLqPU4PJZeAdz9BCpTddbQz/UpigXUB9ONMW?=
 =?us-ascii?Q?7pP38PeTye/9ekMZFYNAVzO9NnCQTQZcTZXBAUNfNS//LuaQrNbvAx14VzZ2?=
 =?us-ascii?Q?kKL/nIPJBqIfE9K0MDpheyYHNTTc2jNBQrqS8n0xDzDUETjAqdTme2iCldrh?=
 =?us-ascii?Q?2DCk7tTKj/QjS+7ELu4SYpJQT1DHWMILUIKtKSuMbW8lYTE9srxOCyKZ/lWR?=
 =?us-ascii?Q?7n06AhMEItjFmjoyvHCUmZMMDY7vdHk3VsfSQSu8T9FE5DYXtCSLUu1C3Vxu?=
 =?us-ascii?Q?QXN+FWvXRBJYYxaMHqG8oS4jSECGiJFuJvqZWUjtK3diMa2UyyDNnym2Nbif?=
 =?us-ascii?Q?JAqm1kc92179+e6R63uBBnPShF8CvCHMhivaavUFDpVfCLeOEyt5+qtZz5u6?=
 =?us-ascii?Q?GnJZW75WS2Ynab9xDB18Eozz5miJencn71xLloASvs1/FyWOhJe0QqEAZ/2B?=
 =?us-ascii?Q?zcFVixNpSnA9kHhz2N4R39hTMcuVDmKenYLlEn3pnH72vRPMYANIS21YtLux?=
 =?us-ascii?Q?G5hbxQOiqzRxWelTWJ+pSbrXOkXUXAOYJlsJxD+6LDerT3e0px4/7+7Y1HbZ?=
 =?us-ascii?Q?n/l2OkikG+uJERaM2uVKQReJ4hd6EWlLwskEkZ3vbWB/yNjlo5IW5hFca5di?=
 =?us-ascii?Q?ChLe+hMUel31flRdq3kXixdd1ebhORC7+zq+/zbJXDrcvOUxqsfK06Xp/v34?=
 =?us-ascii?Q?jg8ZWv1DLzh142A0lPgeZkFnFGwhSst2PgYy394py1ey+Uyd/OZPwW/VVK9J?=
 =?us-ascii?Q?43lG5CfP6r1iej7sJFOCGAKhGuDpgg6vZlkXgn8ThBfDEpi8ossqo6/6oZvc?=
 =?us-ascii?Q?6Ld2e+bumQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfe9df75-80df-4338-22e9-08df4ebc69c5
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:04.9540 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: epdWSraBacG28ST5mwBg+GMnbU9oSXk5zNK6knhw47CK+iaHhZJ/xv5Z/01nntK1XptQo7LYyjG+EgyiRx9FbgTOYa8i04Xv1VSIs748Boc=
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

drivers/dma/skeleton/skeleton_dmadev.c:439:24: error:
'desc' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because we return -ENOSPC
if rte_ring_dequeue() fails, before using the descriptor.

The variables are initialized to allow compiling with "minsize" option.

Fixes: 05d5fc66a269 ("dma/skeleton: introduce skeleton driver")
Fixes: e1d7b79a246c ("dma/skeleton: support scatter-gather copy")
Fixes: 0335480f5bac ("dma/skeleton: support fill operation")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/dma/skeleton/skeleton_dmadev.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/skeleton/skeleton_dmadev.c b/drivers/dma/skeleton/skeleton_dmadev.c
index e287802eb9..b5c7155fc7 100644
--- a/drivers/dma/skeleton/skeleton_dmadev.c
+++ b/drivers/dma/skeleton/skeleton_dmadev.c
@@ -423,7 +423,7 @@ skeldma_copy(void *dev_private, uint16_t vchan,
 	     uint32_t length, uint64_t flags)
 {
 	struct skeldma_hw *hw = dev_private;
-	struct skeldma_desc *desc;
+	struct skeldma_desc *desc = NULL;
 	int ret;
 
 	RTE_SET_USED(vchan);
@@ -454,7 +454,7 @@ skeldma_copy_sg(void *dev_private, uint16_t vchan,
 		uint64_t flags)
 {
 	struct skeldma_hw *hw = dev_private;
-	struct skeldma_desc *desc;
+	struct skeldma_desc *desc = NULL;
 	int ret;
 
 	RTE_SET_USED(vchan);
@@ -483,7 +483,7 @@ skeldma_fill(void *dev_private, uint16_t vchan,
 	     uint32_t length, uint64_t flags)
 {
 	struct skeldma_hw *hw = dev_private;
-	struct skeldma_desc *desc;
+	struct skeldma_desc *desc = NULL;
 	int ret;
 
 	RTE_SET_USED(vchan);
-- 
2.43.0

