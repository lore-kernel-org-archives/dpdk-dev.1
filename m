Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A224606A330
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=beHZrb6+
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 50F48401E6;
	Tue, 29 Dec 2026 09:15:52 +0100 (CET)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012054.outbound.protection.outlook.com [40.107.209.54])
 by mails.dpdk.org (Postfix) with ESMTPS id B8FD6400FF
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:15:50 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r2ITsVx86zOTFykKWYnBHvNbRfoxueMmn0hKckRCpDHdPOfqVciLPHjkgKAKenxwKG17YKowWg1Ijp8fX3mCcP0seIG7CxWDVf7IjwR1v4/eS3vj+sYxH71Av1lDvm4LgBPTJTBGL+VupNHkj9kPzJ5y8dCru9DpTNOk+72eUvD54dAzqorNB9c1fla0gCJqzGdGJ/xgYv6QBA5hmM8cIXnbn1J6xKjZcOv1xRmQAGGwI4jDfcCJrDvUe/qA7SedNeqH8Jps/aNihXdqFws2jCdHQdJ4JuJVlqIvZst3v78JYo+t8cjHcjlNWb9KX29+ATZCY/fizVS68I7nN75uJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oOmWJQu+F02CQXRFnFujp5WMh01Pq2gidhE9d2HwbH4=;
 b=ZcPaTUKAIUz1bYPwLcN5LEN4JtG1w/4o4tIJXe7LlNDF28u1sq8rNJ+ZdPq4lgYdknSX+wgPLLv4nk3XZ/x4JcbnDPrfE/5KTanIhb1rCvZCem3fLx/C/w42e/Zcw+kWm+wt6rFI6yVg1peR5qjgds2DWOL/p1UiVuc/zKKHTrHD3dMmAi7KbRLMF2PLmDvuhI9BCtLOFNzqO5oMFq0idBuq0mQfol2ddnHxYSaYN3XBiUoBsHJXYo5CKjImx4xIINWtQfESe8IZWfGA9p99ucq5CWdaUZyiDoFRJCDPq9uKWvm86nFOLzMEdTRc9QOZxbS8njFk5qgiws4J+tPR+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oOmWJQu+F02CQXRFnFujp5WMh01Pq2gidhE9d2HwbH4=;
 b=beHZrb6+Cauf8SP8fpTZrNLnzhgQL+6Ve0RgS1er8R/g0nQ2AOjLAW/18ZWvwmPyK3SLEAbpuu8uCmgzKOAvY012kYGaT4pESPwt5gt0jAyCoIEbE5RgxhAr6UANVMSw+UGZR5U0u3VqmucUerS8pzsV6Wv4SmG05AzaWq3LYH7rPF34n30BSJ4y2mZ+0QMe3Bep1iDm0/VIXGrsibhzYcMH0k5dZnINsqPP6JtRVHXxrCc4+5v1XgD/VBW/GnM+C0Mq7mRSAM6ZqMfTUKDQHVkflhVPdTsSzaAiw3M75hU49m+j1jDRhkpxnTpaBP6ZkLtyfp4G7Q4IVnMXN0Hapw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 PH9PR03MB987779.namprd03.prod.outlook.com (2603:10b6:510:41b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 08:15:48 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:15:48 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: fengchengwen@huawei.com, kevin.laatz@intel.com, bruce.richardson@intel.com,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] test/dma: fix return value of auto free test
Date: Tue, 29 Dec 2026 13:45:40 +0530
Message-Id: <20261229081540.218927-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0043.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::19) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|PH9PR03MB987779:EE_
X-MS-Office365-Filtering-Correlation-Id: 382bf7e9-8d5f-4d36-0ad2-08df6583f17d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|55112099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: bWt+nhssVR0bC1LneabKFffDXf0GIpz4UqXw8Sod4IEHuxon0NXbGo1Phs875zJ0Vv3MtqKz0sDSWYwMElCqnWMrSt9obCQ17d46J5I2zKidyJKK5bmfTQ6QJ9kZOmXN5roLLcSlG4svTTMaYKyRqjsEpsK12q29hFnSsrKNpmevfINs+jla/NvZtDsiqt8Wc6lChTh37JqKN4fIV1SU0KbsMdsm0HnztCeCLpNZdl0Z6TjsA/cUwf+A7exkB/f55p+Jju7sR0kYSJYdhac029tLpsH9j+x87VxbMEtht+NqmvbGTXBDP3lEJIUtFMH6tK8Hd18ifSAUIHtVk3C1MBkXagqC8mrBtn7KJuDoEGABOhfJZlUH3ABYWoVj/khUC7ab0iWW7BZlc7tjHG4TtaHDuqHsj9X2ke3baekeXEFfg7CUFGc/E3aM4hp07DiX0/BscAvIrMUOW99IikfsM4hDy2jcl0LFFiCCAmeMDDuewKVklGrG3mFzIE+eZZyVCb7VDeq+IirsaKGRPioJQn3VRyzqTXGX48FeCNsH3gvmXSv9zRPFYyfvq53mfm6uES/CYU+lZJvjkAPuHLfJed3fyFKYEwVxpkR03qgN0LizO28uoyoGRieAGA7szcMjJzVPCQxnKIqDsjNU7TWBXceoPKYxLc/K7zuwrsdyrxo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(55112099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8l870bYN1K+OKlLRo7E0YOzLrIahsi/fHOsh0hK3WQftvn7PsWC7tR3XUfFr?=
 =?us-ascii?Q?mGsB6IZC2HnXCVvIO77IO9IokjimONYqs273tfGI8Z+BMed+doGIQqiNnkYh?=
 =?us-ascii?Q?5ohmCCyxk/+S1IpXzpD0fIZAOuryXNCoV9yBEp4xSSOh610nLcBe9qizS64w?=
 =?us-ascii?Q?SsrNFoDLmNVjyJ6dUz7uot3jpnCOXOdJeyjmPVZl7CdLgH3T60gM6kVIKxJw?=
 =?us-ascii?Q?fx3nV5BxLFIvGHcQBohXwTe1yvjmP4r7LfNaGfZPzJD3DXggLfVDdRaQY1XG?=
 =?us-ascii?Q?cYoUbSAqk77q8CioNweUvSGndL6Cwi35UWNeFHS2KEtdC0P7ra+YQh7p0tFj?=
 =?us-ascii?Q?vKsjpPXnm1Nn3TXExHQp0f9Q8RkZiqZk2j/15J7+l2Y3bvAlliw28itBcqSI?=
 =?us-ascii?Q?dUCdqa/m3ReFn+aTVJcfI9LTV82OgqlXOcetmeW0GuTmtFNl7goBEZ69YZjG?=
 =?us-ascii?Q?tBRiH5zTdoD+DDzfZ3pta/1Bp8SEbOvPfbnAj4QaYyYdmXBx/2rwnVlINi8Z?=
 =?us-ascii?Q?ah6rNJg2iSw9p/w8zjWpUosqDJB2YwAcUNk/A0cG0tJU6c+A6sC3EgddKM49?=
 =?us-ascii?Q?uyKfwgu6GfhshMLGcpeleBvH01I8wQSLcAqTZujHB30i7oA5iMWuZ4U1uVNF?=
 =?us-ascii?Q?T203MyyjL97aZjmW8yEFg185bgRMCMHa1kFFhhZkuKkPQsT55Ue+nUdiFQww?=
 =?us-ascii?Q?i3WGzMr3bRMYYdmuzotMO63rzhA7ZEj8wfE3N3D+i3gWhxaJN4VqD9iITVvY?=
 =?us-ascii?Q?7hx7LP7g6XgbRulS6MFNR/0quTkgWjB2DD1MhLqfuYI1DLxvY716o4bayURw?=
 =?us-ascii?Q?oGyJtHxI+J0yd9LCvFCu9xTp+vUXgufD+VuMEcIqCb9PFniich2gHcVErqwr?=
 =?us-ascii?Q?r8LUaRCz9pxZIfgFQRbcrgTadoojlc5EP5zmkNWVlzZOutWTWCtQXtHfkL0x?=
 =?us-ascii?Q?XLjytj86LQETBq9FKsD0Do6jNdlzIPXiiCKYtgaIJv+z8iwf5jpwP6/eRBfZ?=
 =?us-ascii?Q?e7ZHrhFRnvzGb3ZZFmtbtAdKfL1wiuj3irQLfvhHTWbOVr7bQlren8CCGNnZ?=
 =?us-ascii?Q?9wXvfexyiXQetVSVDMtFjeX7d3lmrrumPF4KLYvm2yyvdQHJhCGyNVAkjn34?=
 =?us-ascii?Q?XsteLHQYHAywMMQiEAaP1roLYyzeOc98E6ZG98fgJ8sgZhUDnZ4nwJZS8bqD?=
 =?us-ascii?Q?aOOgGK4QHWpFr9D4gXhL9Z0mwDxpm14fxf6lQyBBQm962pjx+6p/7UhHN8kS?=
 =?us-ascii?Q?gqU3t9c4yrVSZvMTOvqB10VNtEAUyQ4vaYIgAZTscDMrgfb5h6ZJl4FeALqg?=
 =?us-ascii?Q?MRNg/nm6XOUr4Jh4zU61KmEYiT9bzBnzxJXPovt58Flx6NKjmZ0z/ORlQgzd?=
 =?us-ascii?Q?qQmGIFha0JTk+ugxbiGwbIlg5pkTICOAXfPdd6sgRpAzfUyA/rVfc2SR9bJS?=
 =?us-ascii?Q?FWHbpfyAorCCKVjjXPuPdRgE3NZsmoZ3uwImk33QH3pVS6lmSDlZbAllASjd?=
 =?us-ascii?Q?OE7zM4CrIWigz+sU4CmSeFJIArkQxfM9/QxPHTls4orJY6Fku7XjWT9HAJxy?=
 =?us-ascii?Q?HyIkx8KM5Xo1xuKUFZycV1UkMeQ4Fgq1UgAd8G23MhF7mt1Po6jjpznR4RoL?=
 =?us-ascii?Q?uKTf1nBUlrYlfT7GZANxVTHkXcRV65Z7vYcIbgIoKE3hpljfc7nUjWY5oJdH?=
 =?us-ascii?Q?qctKgFN1FWwe+gue3nDs4/3zWAQ6sszECKjfvkENpwQ0YsTJufNU8mKOZ+Xx?=
 =?us-ascii?Q?jM/tD62tIA=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 382bf7e9-8d5f-4d36-0ad2-08df6583f17d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:15:48.0193 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xspWvBJmAP199bjWJlbwOmw6zmiXixlHl5XerXKhvEvB2BLb2YttY1C+D66HSS9mUJY8mje0wvSyd+VjJ2wpJ5f1noddfBGShU4rPanMUXA=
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

test_m2d_auto_free() assigns the return value of rte_dma_copy() to ret.
On success rte_dma_copy() returns the ring index rather than zero, so
ret holds a non-zero value after the enqueue loop and the caller treats
a passing run as a failure.

Check rte_dma_copy() directly instead of overwriting ret, and set
ret = -1 only on error.

Fixes: 877cb3e37426 ("dmadev: add buffer auto free offload")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 app/test/test_dmadev.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/app/test/test_dmadev.c b/app/test/test_dmadev.c
index 1cfa8c1e10..28aa8e1265 100644
--- a/app/test/test_dmadev.c
+++ b/app/test/test_dmadev.c
@@ -1055,11 +1055,10 @@ test_m2d_auto_free(int16_t dev_id, uint16_t vchan)
 	}
 
 	for (i = 0; i < NR_MBUF; i++) {
-		ret = rte_dma_copy(dev_id, vchan, rte_mbuf_data_iova(src[i]), dst,
-				   COPY_LEN, RTE_DMA_OP_FLAG_AUTO_FREE);
-
-		if (ret < 0) {
+		if (rte_dma_copy(dev_id, vchan, rte_mbuf_data_iova(src[i]), dst,
+				 COPY_LEN, RTE_DMA_OP_FLAG_AUTO_FREE) < 0) {
 			printf("rte_dma_copy returned error.\n");
+			ret = -1;
 			goto done;
 		}
 	}
-- 
2.43.0

