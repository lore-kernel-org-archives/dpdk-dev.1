Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE72C606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=j4MdhPEa
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2DE9940615;
	Mon, 30 Nov 2026 09:32:05 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013048.outbound.protection.outlook.com
 [40.93.201.48]) by mails.dpdk.org (Postfix) with ESMTPS id A457340279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:01 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NHyWFpPlnnwtkIwdHU8grS9gBoRUNnJhIWqNIboHAUeYhJhTiPR527g6yt2Uz+dAXw+P0kVGlwZGrFj8a0RJkAKDgXva+c/TJ1+q4BDx0DjVEWYWH2AGu38mcQ640Z/bLZyLH+v79zpwY28MYKGndFSmfC3QAA5G1mC0wME+xJGbtJTWUwjAwFQIrwwXzJGylZIx0xnQTfwVSo6cY/GShvrtcEF5ervln6LVPAMXsQCCX9YTXYLkm5oxUyiKd+M5z/XmB0Lla7epE1vr4PDVFmB4a9QFJ9OeiY6elSrdoPnwRKQ/mJ21wls0EWN/3tjDp/M+Nv2tdI9mc9qC/8AtqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KOko8nb09kAS/pv2rF16ZB9PuEs85Bf22Z6b+Y+dlpc=;
 b=qspN3rltdC82pGv3ZWMOzzte19zQ57AZW/mTjTMQZRyKMam3yPlRHJGcJyZbhYRca0SuVgRnfDPLDkdb09Yjwy0wdvd5PTs2NlPzs+iHxJwWkKo83TtY8VreYtmbYkBrv2kj1QsVE2cY8mhFdLuyCuqGwReiWxs17h4QQ/sR1oJsUWL/GXi43sT1yEHU9UEMU04jsziyQ/URZqrlv9OIDKBNize6fTYS2RgEAf3PxuDDQhTVx9Oz7/to18/YD6UkZHZrjcJngrWnkWCOlmUmzEKANuRmPtQJRVHaFLepGf9uTRowhnZCnHtgfcdXy58wvTbs8gBB5PhLmE1AT2cMXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KOko8nb09kAS/pv2rF16ZB9PuEs85Bf22Z6b+Y+dlpc=;
 b=j4MdhPEaBiS0Pgxt2nv8VYlpDWkJlcJyE/FseoPArBwAvLC2oMl39qsXJTVCYg85d5/34TJC3RrA2OjivjF9/HUFQNC+8XL4PpmUf985PML5wtH5Af/I34bpZtcwry+ZBwfljU+72NZO+PLEb0c0/3BLGq0Y8wyA92Oz//DhGM1vPHw8u6/lwDEJsckgUXo3PXUgzz4ZOT76kkLxdkNs9Bsn5tkEzwq0+uzowiG5VGaoXG/62vDGKlc3hagd/EXGS3DgdxyZ2amdH9sCNbCuAi3w+LPH4rqylDArahOjcwmuI++4jI0cnbHHkdVOkkrBxNx1qBhjsu89frZEggDagw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:31:59 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:31:59 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 01/12] member: fix minsize build
Date: Mon, 30 Nov 2026 14:01:32 +0530
Message-Id: <20261130083143.1629652-2-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: e4764012-70ae-4bf8-53ab-08df4ebc6661
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: mnrWUz/X7gN7203n4bfS8uGXIWjgGBsJyo/n5gR0SffRBAo1DdHjDtt8dW4O+IfmbGlHiSzfbLp9MXpeaJQprinrm6TFvJLkua2n/IZDMNKCLf18ApQrXMfKyx01zAHiGh9gjTqierDacKpz3jWa5d4fqAK/EpivmewipG1Jkl+rYnpPSHN+3iZZ6xe6qSOaqdkq9vKoiYoHCzqumo0Sm624HSDoh33sz8LIPJLrQKB79P8KBYbA58n4QHkt/+BTs+5zdA31REMohfsseG6Gk4mSVdj3+jGOMwM5p1hhpkynHCAKQPqrH+RN8ZR0lTaKcC1Na1ZOXcbw1fL5nUNekiXhf84rtGiDNgXIrL8HT12Of/F/lvzB/U5vHTg1Mpu061NhvVIuHGPXEKY4t9afHPaug/jGEb4U9YolCHoBY63JefNTvqEeZ9jviVwC3kJRZuv0+R3wjPvWyM8UrK8u051Zd8rl6iNH3CgxJHKx2tYelqtODFsIJKcSxAY5v29rSjcGJRiv9J2yxguiLdXpHb57wuINT+L0nUfIox3N8d2adQ56kHI3SaDVzneVJSng39QQjJ7rhA2vHhjtCb9Rm/ESWeKWhnbxjwg0MHcB0nLVw8gYyimJwlRZ20TX02y7CUCMZJWHnp4bfySYxdkzXzBRgiv1wLiRS1EfUC8sAXY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9cE8x8bGHYNg31gceIlZlvG2Y10hGhuaDDr7FrdDkSVhxxFiiR6g+yi+Ysd4?=
 =?us-ascii?Q?YIlUNnbyB5JkdW9ykOClgPTEy6G68dvzhXLg7De6PTZI3OyeG1QuKQ7bUT6j?=
 =?us-ascii?Q?bpp8yHG4UmScmCNS/YRAacDoK+Am4qgmdhO6Z6ocC5ES30SKQPOY6dm2NdtY?=
 =?us-ascii?Q?hmx4X7sZsWlCeLUp8cmcfmpBidiUWI73039B9bgoS68fIYL5z1nwJo8ERgTP?=
 =?us-ascii?Q?HM4menA3yzPJcmm1YSdAIEhg3LJE2bjUDaBK6jz0qds7XBNhafFhczZZ9b7w?=
 =?us-ascii?Q?yTWP+HV8D39VjqqJ/lX51x06lb/o7WXmag7Dvcm8KwNFaRS2flSjiXdhwj/V?=
 =?us-ascii?Q?55Y+KW2usDUrsNTTZWZCyPzLKk+cqx2mAuu/XUSeqDkmX0LjhCB0XmolxJFr?=
 =?us-ascii?Q?Xhi+jqXMyfM4BE5eVqZ3rTaE1FULSsoxXDYVfojrD49IuFuYq8SJej9PyhuH?=
 =?us-ascii?Q?HfTEDB7LDJrZlmhUK+xDNcaHq2AbBdWuJNI1Jsa/2u+Vyufqkyt3BR0wDZVX?=
 =?us-ascii?Q?asdFX8WJ0ZjMrFhZSOl0aZYVE8U0z8TttOP5LU/jwtPlcOdhiPEN25VfGdqE?=
 =?us-ascii?Q?hFnDQ29l/+vWobQRlNja7D/0Rg4zGhJQ9+uysC3S+MQz66yukzVfviL3YRfv?=
 =?us-ascii?Q?aGBLq7HnC97APi2V+Ew3q2wgnLwnOVAL3Ky1RhSfNnWqdT1LuXsBHCUBrH0P?=
 =?us-ascii?Q?qkCfYjDnkA260sug0Dbgk1fEfR395fsw5c4N9DADaWRgNNzkRhtAU7jUEMSZ?=
 =?us-ascii?Q?FnbTjQGhDIthkroIlFLvvhlgX53bpTFHPWQB5v6ofgoqhLeB7xkKxBb449r7?=
 =?us-ascii?Q?MARznm5/5G88v/MDcXchHqWP+X+dmn7MD42qtcwC91LBXjSTsx1X/iogWTXr?=
 =?us-ascii?Q?GILpkBYz09LrAm7c6uAXGL91VMeqbfch1d3Tz+R4b2o9s0f9dt5WSWvzpxmU?=
 =?us-ascii?Q?ra0mPFpVrYzoO/FcFgY0gOHLrnaH5wujLLUjWpdg+5EtCqGR+P89kyJ74Hji?=
 =?us-ascii?Q?2RWTwd6KhuCfeSvwsWLRandCjS+iNCKvPSEaIUnKsP/8ADzi8BCuzcuay/1e?=
 =?us-ascii?Q?PgV9fPSSaowli8coDDX/gtEeYpBdavop/1/TG54JcnZaOTfb0nl2ksK6L9kq?=
 =?us-ascii?Q?3iZJo9ca49WC/cTMfyWsD5p8QH4VLX/Lag5ESXCWxzmzITyZPGu81622xQDR?=
 =?us-ascii?Q?LmWfmiboUkfyP8sV2RC/JzgLvUq6rLNjDH3UfTjvFJ9Uxlq+hpmP1LJbN14M?=
 =?us-ascii?Q?qXb/OtXseljE3jg/NkWmL9cCAOoPfiSHrrFiGj65szvwx4gTIwtXXTXdHvv4?=
 =?us-ascii?Q?XOl/Lee3Jke9zesvLEcnDfDRZBPrN7pf+b98YGj9QwK8jjBFz69jfrG1KUID?=
 =?us-ascii?Q?xPLw2Ddb0Iw8ctyq+3e8Um8m/0+5YbjJzMRGq9XAWQeBTsMY6v44V3ih+ynz?=
 =?us-ascii?Q?em9Un8wwc6YJVYiYzW9W/BF7R43o6FDBuKrdgdjG1vAFPoK2vd0KRrGhCTo9?=
 =?us-ascii?Q?4BViXTcCxxEuXo+ghwIcauoSslsyPrTackgPAg371mfnELrr3h6klAmQeXZu?=
 =?us-ascii?Q?uzjz3qUaVuNI8wSp75S9QROz0D4/+PzJMSK5nFzKXIyZXycwGRcLEM0H+OCn?=
 =?us-ascii?Q?rWWJLe6tVmUqDJ66TvUus5zpuXO4rs8vDHmvH4ECN+PlfHw6TQX4uFeE+GVa?=
 =?us-ascii?Q?/kJBSGXrkkJHhXipBeXvPMX/j/sVLuQCRx+nwVpx+kbKjeN18sLx149NZqU+?=
 =?us-ascii?Q?t5Dq4igydQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4764012-70ae-4bf8-53ab-08df4ebc6661
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:31:59.3242 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: luWIGeXrJAPY9mRNesz8bcK/dVfO4/s/Uv48xjBDZZipIxtdpcmphOo8mjWbBSLVG/C9IdOEksiB/dHb4V17CmocyCAWpe/sdU96ShGrnvA=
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

In function 'rte_member_minheap_insert_node':
lib/member/rte_member_heap.h:264:48: error:
'slot_id' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because we return early
if rte_ring_sc_dequeue_elem() fails, so slot_id is always set.

The variable is initialized to allow compiling with "minsize" option.

Fixes: db354bd2e1f8 ("member: add NitroSketch mode")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/member/rte_member_heap.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/member/rte_member_heap.h b/lib/member/rte_member_heap.h
index d551c85a75..4c9fd8bca2 100644
--- a/lib/member/rte_member_heap.h
+++ b/lib/member/rte_member_heap.h
@@ -253,7 +253,7 @@ rte_member_minheap_insert_node(struct minheap *hp, const void *key,
 			       struct rte_ring *free_key_slot)
 {
 	struct node nd;
-	uint32_t slot_id;
+	uint32_t slot_id = 0;
 
 	if (rte_ring_sc_dequeue_elem(free_key_slot, &slot_id, sizeof(uint32_t)) != 0) {
 		MEMBER_LOG(ERR, "Minheap get empty keyslot failed");
-- 
2.43.0

