Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A64B606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=O7L2DpIk
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6C9C940A77;
	Mon, 30 Nov 2026 09:32:35 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011064.outbound.protection.outlook.com [52.101.52.64])
 by mails.dpdk.org (Postfix) with ESMTPS id C809640A71
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:33 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s5V3LHDaQ8E4uV6wNYzTTIfcq1jb2uzloFy2Oxr6BdcfLbPSBFYhGinOIvIce6VLdiVTwUKnsXMrjcFt2+Isn2uptqdtF78+6TbTwCPTF61PMmd8l760y4Rir0sZt/8mpqanlPpDAx7Hv7ibOZsgBB9a5yS0kJA/f7wIVBM/rAA9EJxO2IhSWfwv0TcfS2BM1x/Yr+virm3xZ0SsE0ALk2u91TU3lCcbb96pGJEHz2/wbnIBIVNfBIuUvrFM6YYZgB0sHMiQFxkTCALO71yedGF8pW3/dA0HEd1LUnjgFSqFQilWjihmpCy6vRCdXGnCovg1YZWB1KhZO89v2tbbug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=43YYk8je/VMJCPlTg25mgM3F3tgU9u66ubluNyd3b80=;
 b=Tt7u/YZ2LzRpJNlvWhUwZslWwIFmMX1LLTlDlUPMWGMsLNDQhWhDtcxG1GlDN0CjiWBBOSlogoUtV4VM5JdqQfEyWvb0y6t5/PlGgwWW/VhbkeRVLoLblTkUCyUVUWKqhxav8z+fRBBy/RwpiFGbVZKWpAyx6jV04ck9Q//bq5b4dVcBZMdgDhB5KF7M428HMUbXfqdhqo/DNKNhKa7pSCsHvoMutOBfHQ0bw2iJDoQ0cKWHQyStgNaUF1mUQqDR6S2OOj3W74+YFt0qujsppCYSnneoHjk4H3vL/SG/Cm/Dtg/b9W0JcQwyQNA4tuJCW0P/zlc5t4d9et+W61N/DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=43YYk8je/VMJCPlTg25mgM3F3tgU9u66ubluNyd3b80=;
 b=O7L2DpIkUtxCAR4zJUhg9G6rivjhkeI4AQQMtoJTcJN/RnZ37Uk5UvWkFy0/l7xnZjxVYBmIiBLEwwCtmo1kbZ5kg4zFWZ4Pr2sW+2P1czL24CUxDOjCS+yONwgZZIj9E2TCoOv2DAelyqMMCtOOE9U+F/hj2EfHJKdqcDi1VL7pcC01pJRyAmHbm5Q8GW4LBxxhJXAmp/RZRoDNZnyKkRQhylD3Zu7w697dV5MUu6AnA+pEkdi46vyG0VMk5wLGuZ5xNLMb5aQie1bSVTEvXq1b3zFTqwWs+WVNU+MZlP/Ou8SaEdTDZnxHWNHbFppihnyaVgSBjTS188CkC4aoTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:31 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:31 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 12/12] test/bonding: fix minsize build
Date: Mon, 30 Nov 2026 14:01:43 +0530
Message-Id: <20261130083143.1629652-13-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 16400882-d911-4abb-4a82-08df4ebc79ba
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: FBM+6Uo/Tj7fZBfUgnEa5ePAexGDXPfL1EXkOKUMV/4zMdJTc+x3Xfd6K9r+PzpAnZB+AgmRxOEZztJ3OzKaTL2nBJnq63pDzBPV6POoa9I20BGzrvq22St5uw1rhp4fzzx3P8UUfJ6kOmSgR0lSTGqbMpx3Idqpkh3S5JPp+KAgqJ5NN7SQlZXOViubK3se/G7UFD6jX07QOZR458MyCBuhPITZ//CdEwFR3zsvsAiCm6TxWynFeWBT7IT4Anr2Y74X3qayX++IwyBCDUfxlQWt531LO/gC8lUoqJCY5l/1ZEvZsNuGSdXF78/pdRQchCd6O88WkZwTa1FpyNTel5CLenCBqJnPnw0I17H+02rJkwxdKKso7s+68jRATKwu2yfQWoVgRbORzClP6UV4lOzWjQq1TFTkuw4mt1KMVquh+DYqcoV7R/FNb7np7QHubcAd0YNPzVJc7lCQYx2813mi1zpFpwx9ppvY+7IW1iABR3tj1tYGxzynLqQB7iAFd02dmA5E0SiV8MVg1q6GLq4RBc+Baj+Pi5COI0gq/H2GdukB7BHz6DE49DY4OPuWac4yNYkFOjuel5dg3qa3zEFq5MWuJEm0phhiu+JQR2eILcoPI9NyHryBBTmB5G443vdEfoS9X7uHdC20BcJzGRl+l2gfj6/SpjdZxopevpE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZVv2jC2IwP8M9dnsPUCq1+H/B/JmyBDKlPhpquu+sjee9gvLWOOKNvY+Wdnz?=
 =?us-ascii?Q?QJN0b9efxGYy0yfMg3gh/swMB3VyAvs84K3YSob/3u1jEX/cUQvsa50O8rr+?=
 =?us-ascii?Q?S5MKMyRTGImO8koLrgbLUwKv9jFV6x60HkNq4bqZf8IsjOiGSSc0hKXYf/Kv?=
 =?us-ascii?Q?b/5NHhTSKIoSDp/EoZ4M2EaIGrLiQYST+3KR2KZFkvXhj2EhUrcD835jz8Qy?=
 =?us-ascii?Q?R/sPRFeqLq8HA6IJGXTXAlmam0R+U7xhjS4so94BiypniYner22oLRX2Vs0x?=
 =?us-ascii?Q?UeTZ3+w+pvbyL/E5veZBf2B/yyF9eY6kKD90i7Yjp2xvR7d6X2ws91MMeqcc?=
 =?us-ascii?Q?ytW9XbyFv3NcLg2dAW1UkSx94atLOf2JEZZcmaJUG3pywf1j1F4jV5W1ibSA?=
 =?us-ascii?Q?CdxY164pN5Y3XRB2XcFGryJ3gUd5E0cRvqV1fsAoH309HSfS/fTzPbGdYAOz?=
 =?us-ascii?Q?dR+pfqy7Ek6BQhGkGju1JDwmt97MY8s3mgwuVo7vIseJBOt+FnBEcWtNtVd6?=
 =?us-ascii?Q?rnC+IRK/MzdMZff54FshBslG0fIUnswDqmzbw5Ni/7GwWZvHEFnUUqywVaV4?=
 =?us-ascii?Q?MTnJWMxLfvKS5vR/zAekFNzZSSjoGzlO4uLWPvEUTck/y++TCJJ/S3x94fwv?=
 =?us-ascii?Q?zA76d+4NNkW0ZFHI6YMOVShXTZDJ6L5qyCBidI7/1llJJp/EL64FtTJ69cHS?=
 =?us-ascii?Q?Ior+2Tk5mROGv9ei4LM74/Hz0zgx8yR3Cp7RKxkB5z5/BYsq1BNuEYAKS5vM?=
 =?us-ascii?Q?AbEt1lCT+ub+adN+F7MCuGHvSOLX8eUqE+PXXxRMA1GcdZu7Fuq4dwNIntBp?=
 =?us-ascii?Q?iEWSiOP8fBDx50TRc31im4aY7GPPCqnNQcveHm9XmlY/2b7LExI++JTMpWEY?=
 =?us-ascii?Q?3TqTK2OUUYyqEG22sJM+LrbnkHWrFks+IgwQpYXpi1VObRwZBMXqTeRkMdIA?=
 =?us-ascii?Q?F+Rhj8KzGdtyp/Asc7cHxhhKwijtaBRqY+EdluHH6n2yWDFg/NToQQsdNitJ?=
 =?us-ascii?Q?rXn0ZfGZgz9/R8PB8fISHi8RCwHGzW+RvrY/ePueOfGWygMW3bsF3CFRxZ/w?=
 =?us-ascii?Q?rfMNw8DFAm9e2MxANV2HsiIi1zjw06iCUAGZHIa+Dg3YQqeQmqFVDd1p+Gfo?=
 =?us-ascii?Q?8c+gRsHNurThhkM7D3KesJf99FgkJd7B78YGefg3IG5rB4wdgUSppiEy/TV5?=
 =?us-ascii?Q?49Lvqy6veXqtcglwuMxGSU/nXwsIpJKI7hddAYakAUkYz75ua47gvvYqAdmU?=
 =?us-ascii?Q?hSASpgNt1bv7b2IhFGHFlgLWys/JxN44kD5701BZ0mFOHUGBUengDG2f4H7w?=
 =?us-ascii?Q?7yskPMMd4zOIypHMBp6q5LUI6XMOyrcSfnkTIFXlwgHBvwDf7TdAdzD8+e/w?=
 =?us-ascii?Q?XKgHy9XZDOUfS3vJiU6f7TIGsSsRGZHQsSFxOAPF+CQJSKVhODHRuU2ykOcz?=
 =?us-ascii?Q?ARcZ3O0J/zEIX8cHloSiBu61MpcQdcdSh5uQJBtu0XDxPN/d3w46A7yob8VL?=
 =?us-ascii?Q?7TG/YsZABmkJyQna6dZDCwocFPYpFXF1en9MmpL05ErMh8vLY5m/olDzQhYC?=
 =?us-ascii?Q?bO+7r2b4HHwcbjnBT1WBdTv6Iz3W/MdHx9jiNRcdEY6sD5K7CgKcwfjD+MdP?=
 =?us-ascii?Q?kCBdpWWym8xfNyGVFCgz1V8NrrOk/gWhH+RX9lO9xCqRAsoUyfHKtVoFAe+g?=
 =?us-ascii?Q?g57oQd9wsDShEkLimaWIU1Qo4WWyil49PsjND4jAl+Ll0KMKIAh/P9Z5/H9Q?=
 =?us-ascii?Q?Rea1ls6qfg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16400882-d911-4abb-4a82-08df4ebc79ba
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:31.6673 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UD6ayGW/AUcor0ZGxdkUSetkgEk0pHp6l0DQGfOC5FX+UV1EwYaGAx+LIojn/GAja6g0joUC16Cz1hYuJraNJVU9DwkZVdWmp/XK5lHflZk=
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

app/test/test_link_bonding_mode4.c:1596:41: error:
'pkt' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because pkt is only used
when rte_ring_dequeue() succeeded.

The variable is initialized to allow compiling with "minsize" option.

Fixes: 5e41ab250dfa ("app/test: unit tests for bonding mode 4")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 app/test/test_link_bonding_mode4.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/app/test/test_link_bonding_mode4.c b/app/test/test_link_bonding_mode4.c
index ff13dbed93..ce5eb60599 100644
--- a/app/test/test_link_bonding_mode4.c
+++ b/app/test/test_link_bonding_mode4.c
@@ -1566,7 +1566,7 @@ test_mode4_executor(int (*test_func)(void))
 	struct member_conf *port;
 	int test_result;
 	uint8_t i;
-	void *pkt;
+	void *pkt = NULL;
 
 	/* Check if environment is clean. Fail to launch a test if there was
 	 * a critical error before that prevented to reset environment. */
-- 
2.43.0

