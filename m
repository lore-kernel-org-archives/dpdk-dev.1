Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA2E606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Hgnkc/PT
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 51A6A40430;
	Mon, 30 Nov 2026 09:32:09 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013008.outbound.protection.outlook.com
 [40.93.201.8]) by mails.dpdk.org (Postfix) with ESMTPS id B1C7C40659
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:07 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TlbaKBsKgl7IoIpy5Qgs8q6UX21MEHFm5JhWchRTMnT9kcT7ThI8fOQG5nnxXnvSdrbd2He4FGzJygAXrsTKA85yNh2BVaNdEeqSStT8/75achpmQANr/3RmubQv7oBYKtH82k8+/+XeBGux9d8tKQCo31wsXiewqx7pifBP+jwpBZR4YDM4ZXu02ks8y9YFHk4acQzUkijaHhs68Ror2T5v1bSWxdwufDrXehKn8c2GFJ3KvTCKPGNqxSuIRO9BWrg7P6LItUjGZ1thMUXhk32UO4/uvfmY1HSBqU+RMM+WWxpvL8FSoNlEz4XRGGRkNO+zXQZx1JI3/AGHo38DTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I/1PA0cwyI2CsbNPzISE7zl+cMTgIoxWZomvjve6rNY=;
 b=sjYLoA6dodtTJlhlKIj188ANUwFb5eXZtyGkvRgUJT20NEBSX1+JyE8aqeivG0gzmMR0imof59+3uDofu8UFYYeQ6rJfFCnX3ViQHW1+mm7g+XBycjoCr1yZFPkVGrNwxTmRc0C4Tg1pjyEIVOkY6QS+MykD7h5u1soQ680Pn8YrU1glHg+pfGMZQLCY4XIDLYxy6bNY8ozYztt0nht1aPVMxUBjLbXT38tMXW+F+Wej3uFY3AM5K1xXiviWkYI+rHdfIcBrRmhCPUrVVC2wEpGVtDFIo9MFYQ2gFwyfL36Hwk5uk4rWDJlJfpG02fIZQQzlqii4sVFgLodiy3eT6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I/1PA0cwyI2CsbNPzISE7zl+cMTgIoxWZomvjve6rNY=;
 b=Hgnkc/PTzcMycNAvcpkqpnNm8KyZkaszlS7m+Khl0YypAQpP9u+r2nhFxNu+GLysnTrh9KrgUikSKGeWkvCpZtYK2TOzi0e07nMwaD3kOEZl0UxqAXu2KwmRrpnSzSmgiA65+ZXabOb2xUgA1cPuTZWMlQno8gx0WpIQuZk6LU47MyDO+B9zDMr1WI4+RHTVwyzV5HHdP2f74BgWvlMThxPca2zrzCyiM4veNAKo7Adso6uqjFhYyX+zZ7TOoE3EChmQLQ2nwZ6Hcl/9x/pkE2ew6oDzQTRMQ2/80L9ETGUZ1SfdhJzeMk1S+pZwcXnerAIK0UxJoZ4Jmbm5htljdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:02 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:02 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 02/12] mempool/bucket: fix minsize build
Date: Mon, 30 Nov 2026 14:01:33 +0530
Message-Id: <20261130083143.1629652-3-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: c29b57d9-1878-4f48-c00d-08df4ebc6829
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: UFeq+YIsXuzbTIecTYxDBcuMESEFo8VpzFnTVHQrC+9VWQ1BN06R6X6ETiHHdF3WXaPJwsKnZEAxEfFbOQSXuuZLukzgDh1iv3gvv16ltDsWDa+GO4H6Xi5ULP9IRsvdgVas+w3jbcc8uoYU4+BsfbyivBDvEpdfmmZuqqTJyPJZRQbg19oxgJC21NaNHmMpu4pzQZNUt4XLdpniRsfMLOU/WvyUqVgY+9O8hc3jpY7UGKQpd0N0uXiLeCmMtRPKWv0nKShpskgrbroAMneN3rqCP6iUSw7JFhbCmbA18D4P48REu8AZWBd3PtUazlAR4/7xoJMHZL8+guxqLUFkvm3iW0Ic8j5mG8veW9yRdsizHwVnOrDhwyAxSKw8+gaZ3CtsTHzuKeLRdo2aU2t3LE5HWSOxp3C0NKe5N6T30jD9IxrimVfIn+XmbFfB4z/Hr1X7CX/rx6KH6KjKpECFMHpiBZh/SNgg7vqQBjdW9MWyHh5UOazYfiHE0/GPFYi2SDf6Mj+5tgUvg11VqBfd6Nm2ZzWjXFgctTC3o2kVcH7y3mfFTUneV4X2UKtonBcfu4H936+kc0IIgDYHH2BTESrAEoxjsRnID/APHybwnooBeSUpIoeDDKgevCC0fB7bFA3hwx1JJK2c6Qi2uKGkrycXXZ1BLkPXuUH/BvvdBh8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eEKqWqOaBrTszSq3lmPJ6wzApeIHx/gFdHqpFmQlYTJT7GzE361h4wqi0Zha?=
 =?us-ascii?Q?L1sGeqtwZ8r23ka6hG+38+kkRsVwASmoU9jnD6vQUh+Ga5AUOjY5C4bgvOTB?=
 =?us-ascii?Q?YdIAULplTb/n7KttB9Br213XyY4o2Ek2IkHg49UDJJ/2oiNsTINf46FgVqS/?=
 =?us-ascii?Q?+kLD89Q1SJX/A5U4U7e/VvDPNXs0Y8l9yz/OuqZlaiwLkSsoU9RLS4JO+cY3?=
 =?us-ascii?Q?rQuWCVe2Jx9SlJPXv2yEOXNUtVKkFtvWt4qhDGojDpEzJETfVbi2eA+UZRK7?=
 =?us-ascii?Q?cu+DrxrFQMMJWdg/0G8ZcbYRCTnJH8RzKbVdkyL8OCdN2xSo/DJd5A2dc3EP?=
 =?us-ascii?Q?0ITF5q/BnEbr34eoALwWqxVgcxRBayzUxiFhnNHLMJkAKR+mwVu+lyKyUCRo?=
 =?us-ascii?Q?B3qtAG2m+bP8eM1Z4wxLouBuu9IJduC265dFZcoI8JnHTQ145b+KVdb4OsmW?=
 =?us-ascii?Q?lMv5Pxbm0Q9ZedN/lm1+GHFWH+0flhGh8z7flFENGOZEg9MMfiweZm90+5+w?=
 =?us-ascii?Q?TVF5cvWKbjYUQSbjfE9dYr8rkE2iB/gpKndCyQ+OCO9DFPXcs2p0Ol4jmZgq?=
 =?us-ascii?Q?cGTARrUBE9+q5rulHy0SaXmTcYFWCvopBREj1eYbg444ATAdFrVB4wwQ9pQC?=
 =?us-ascii?Q?Gu9raw7nFVP9o2IsDV29/rUQlF7MM4S0waTMa0D5lt+9D/RQ3gl/9HIq/GQX?=
 =?us-ascii?Q?Q3E9Ypeppwy7Z6EmeH4zi6UfhEaCIwJl2+UPeOCrxIzUGs4gbkx2us0icnIW?=
 =?us-ascii?Q?7/DeWhySXilZrTEQ8vzXSeZWueYOgihkf1Bkvlasz02QrhythG+d7RD9pURQ?=
 =?us-ascii?Q?JZtNbFV4XFmgz6Nr+MIhfVB/0FQDPsP1/jwFD0ohdPR3DChCXpBsWkxf+mgI?=
 =?us-ascii?Q?AgAk9s6noHYx9qkMuJXEBM1XuH/Amr8jmHz9KwnlXdhU0c0IIIs4MeZ4hQAL?=
 =?us-ascii?Q?ByX/SG0yYramd/AY7FnXChD7U7a9/onE7v1aoDHh4PeFuIUhVePkXPK/2ToW?=
 =?us-ascii?Q?bdVf+4iMBypjndwzq3u0edvJ0navzx8gSKfx+ZXWOWwMyS1Dd+w6T999r48q?=
 =?us-ascii?Q?x2jxnNiAgy3wQHOcf1rO6CpHhQAztw39q2Wm+A7umFYy2CwvUfo+opyfZXbs?=
 =?us-ascii?Q?41RBzE1q+hZ7Y87IHGc7+JlvKsXQPX+Rk6W85x1lSMhkK9ogEUZeEjqcRswg?=
 =?us-ascii?Q?i/gE0oPZkOOL/TI4bkMDNwK+OwU8zJlrw28jqtWtZDVfnfdDWBjF62lyH9ei?=
 =?us-ascii?Q?ZUzUCBuZSt1hE7baHcT9JR7Lq9mB1bsYiJoBcxwgwmXsiJ/k1o40BfJAAMKx?=
 =?us-ascii?Q?7WOZfDeSTs2d/Bhu65c7D3ecl/QmDvMeKYoQIaANRvPSAj0jfh8ShEvNP969?=
 =?us-ascii?Q?Zx7hTIgzRUMK3+wLO6064XlasdjRdq5FeOTiudvIoN3zuLYZrh2l7EeV+gra?=
 =?us-ascii?Q?KE1j6GvXUodGyoACf28cXuAC1tSdnnCNdzkdajXOfxItBNCNsou0Bjgh2rAl?=
 =?us-ascii?Q?TY5A9Dd7CVFWnZHytTqLHjbuJHfehifrO7yCpahPNG9MXvcm23x/BJDBSJHE?=
 =?us-ascii?Q?RnEesSj9R98Z2/7bvzQeD2tT9o+MwoFdHfRRPUB2aZ3TXn0Mws9SeH6fJs3T?=
 =?us-ascii?Q?f/VYKumj/cWgTHgewAKvm/msXAyBQVlKsxPIwtNEZVVoP0NgnJdwryqXU9Nt?=
 =?us-ascii?Q?HjNZ37j8qx0BFI7vKnTai/ClxilK6ZGuPpvvflCLdHnahgQAsKrL78q9HmDS?=
 =?us-ascii?Q?we0gPPj9Sg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c29b57d9-1878-4f48-c00d-08df4ebc6829
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:02.0437 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d8X0Ru+Z0ckG6TTHZb9YG9aM4fTt3kFb4dqA4n/l1OSuF7QABpnhjcagjcJNSADjumlLvvdtf1RNeh0aoMa3wo4oI/Ux/7XrOEzAT42WJEM=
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

drivers/mempool/bucket/rte_mempool_bucket.c:271:30: error:
'orphan' may be used uninitialized [-Werror=maybe-uninitialized]
drivers/mempool/bucket/rte_mempool_bucket.c:171:21: error:
'hdr' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because the values are only used
when the ring dequeue succeeded.

The variables are initialized to allow compiling with "minsize" option.

Fixes: 4ed00862c81d ("mempool/bucket: implement bucket mempool manager")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/mempool/bucket/rte_mempool_bucket.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mempool/bucket/rte_mempool_bucket.c b/drivers/mempool/bucket/rte_mempool_bucket.c
index 6fee10176b..e93a9cefb5 100644
--- a/drivers/mempool/bucket/rte_mempool_bucket.c
+++ b/drivers/mempool/bucket/rte_mempool_bucket.c
@@ -235,7 +235,7 @@ bucket_dequeue_buckets(struct bucket_data *bd, void **obj_table,
 						  bd->obj_per_bucket);
 	}
 	while (n_buckets-- > 0) {
-		struct bucket_header *hdr;
+		struct bucket_header *hdr = NULL;
 
 		if (unlikely(rte_ring_dequeue(bd->shared_bucket_ring,
 					      (void **)&hdr) != 0)) {
@@ -265,7 +265,7 @@ bucket_adopt_orphans(struct bucket_data *bd)
 		bd->adoption_buffer_rings[rte_lcore_id()];
 
 	if (unlikely(!rte_ring_empty(adopt_ring))) {
-		void *orphan;
+		void *orphan = NULL;
 
 		while (rte_ring_sc_dequeue(adopt_ring, &orphan) == 0) {
 			rc = bucket_enqueue_single(bd, orphan);
-- 
2.43.0

