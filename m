Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A94F606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=wf2ac7Ys
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 09D80401F3;
	Tue, 29 Dec 2026 09:31:22 +0100 (CET)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011001.outbound.protection.outlook.com [52.101.57.1])
 by mails.dpdk.org (Postfix) with ESMTPS id 069FC401EE
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:31:21 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UNhp2pHOLKdDsZbgYqYivBGh3/UOxYmdo97BCrHKYgsuBMBLo1C2J3EsHyg0Ffe4djq8AWeSaIdAitC7SJAZLgJJBxACVKpZ4zN79JqZd4zIo/2GNUav9r0bxn/op+5M+3fEhgiZ3qhaLPu6AAJ1vjJH6F0EBlDjeDEf8kVILSoQfTqsm+kB6Dh8109ZfZD0WWC7VZqaP6ApzGAYef4ngtwbGjqv6UEM3HwMampAVVWAdmCrBvvGk+TMqQoLjvny6ajAjWx3prnUEbzQZ3z/diJB8YOyVuAIbgu2WnTU6DMBpBNOqsKcOpA+Qs/t86CQoYx2F6RtpLH7cb2LlC49fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oWt6GpfPIDNybCQkPJ6HAVbL5OBEtgyN8l7mEQPBC0g=;
 b=cePnhVYZS4YpOWWMpBCr9gp0XSddfCaJkLSTPfqX37tptQjYfmfSIh5L1tmamJqAygW5z+Wzc8cKs8UcMlIPLlJ0CLIB/09wpegyzHesPbt4z4+AgD3msPteTzCfgf2Aw1F80AfDcrULi+KbL8q1+PtXyyxZ1UyFV89WFVOdXdJ9vHGuOl2OT5lM2t7nu+xjqUwcIh9VJRkU679K76Z2N9egvBn1G4j82bDDq+7JfcVXneVF4mi1+V9wVPHNBjpilSL+jb1D+kiFFMWtnc38IUIqLYllNBi3dIiKgj5noAxmPn9b4dHzarwVTjR6GvAhTYZ21OE4RYJIcXQz7GExKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oWt6GpfPIDNybCQkPJ6HAVbL5OBEtgyN8l7mEQPBC0g=;
 b=wf2ac7Ys3oM+ze62l50XXLv7hefpYnUVszD+NzIavUTLyKCMT3XZhjdjtbon082CS9Xpq5Z5UM5r6vi/Nwj448aPD5EL5GThfIYmNtrajkjd3j8sVhsRJ2mYDBxllPhjdn8RpjYIM1IXpEJ+wxe+bYG+kRUOGz3+AbjXhQ7FR9jjmL1zzph1xWQbE0nU1y0CoOfcqhn8i8GXV+iZrE16FQPi++za+rsD+qOJDBDwNhQXowYNfYiP5ooiZUFgdJAPA98RXRo2qgeWWCT3a/uE2xib2+fMKa0txol0XAPtLt2Q8lB3OBcumg6z6xG214PthaWO7xjn+MHYfSs1T2Ihaw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 DS0PR03MB989665.namprd03.prod.outlook.com (2603:10b6:8:425::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 08:31:19 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:31:19 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com,
	Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] mem: reject invalid segment pointer in fd lookup
Date: Tue, 29 Dec 2026 14:01:10 +0530
Message-Id: <20261229083110.227871-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0038.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::15) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|DS0PR03MB989665:EE_
X-MS-Office365-Filtering-Correlation-Id: 55045221-a1b5-4d2d-945f-08df65861c85
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|11063799006|56012099006|18002099003|55112099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: xuMrye4UdFHOhXSXlucBJkcbNgesYqzXnXzW2YHQgQeFFWPATpgIX92snqDwkgEc6ClkyNpmv5vfViO9krRUrU5kjUH+AfPOF+7pKM+Si5kxf/pSvtPzKAcSjBQdkAp2etImbZjuXBsXjp4dEfiEdzUZqiSSk+DvVH9zNjEyH0BGqfGtaOauU+jki8kXN1k8z8Xinq3ckINYUetuO3GUvvC5gLQZ9vGodwtOz3a3F6teJfThzzk3c65NRvKw+N4Sj67QgZ2HhEFV3zfpZujajlWX6U2Jah/OETaXDhVQj2vVKZivASo2MUuLaUF4LVyfNWiQ95G34nOJe35WCSZakPe2bjVtEiffb8NkCJo3dgojJWpswX2agferGxK0nFOCB0uf48ZICW68bUQ3Eun9eWUyK1fHey/IjAATB0KTL6x+HCQXLEiVQBXKQY6P2m62N4NfMSrm1LnIBOd+ffvwusxdn/j/0vqiyREFzkxLBDNH24XDWl1nFZ3X5cUgbUDAqcG4PsbKQ4AzpS3lAZl693WFvsi98GBtGP2CteqeQdxQQo2/SVEmS7N+JTsCa9OVd0HO+fw5eUpPS0rbdeL26EHys5/raE4jPKeuBw6E+pJpNIWdF5upmR9Odiy6mxbcOtnhKMvGSaALniTZb5IVxL5astzQlQRs026GrWoKqXg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(18002099003)(55112099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U8N7sWfG2+pB8taIwBp83qIqlvnOC3t9558spI2xxzcw5Jox/Q2G3Fp9DU5R?=
 =?us-ascii?Q?lHCx0hLm69NXutumWEdX5qOHKj5UrusR6p+gdJDYxZseei8oBPZLR48BnOxq?=
 =?us-ascii?Q?gG0m6HgpB0iHXIczG0lK0bchM/kNKZeaLkr8o4OrMawQhF3ko6I7buB7eL4i?=
 =?us-ascii?Q?iLrDP4plbrS5yJgoL/3x/FrPmgdevKw9E7n1k5GLQjrFRqqHGamU2nR51R+K?=
 =?us-ascii?Q?kBbJVZsBfchLau7smnHZd4jVuYp8cYYi4BUV/1crCbNzMRRUcGGgalkqVZTx?=
 =?us-ascii?Q?MIfpFqcHUCOqslwLsXf/qq50tZ4RXLGiYfq51ocKUONxlMjibyMA9bOWnuCT?=
 =?us-ascii?Q?+iBfu1AUz2nfr6VkfzVJMpC79exFbFhqoxsLKUq6Z95wHuQvZEmdyFA7yHjo?=
 =?us-ascii?Q?nRmSar1PoDMnBAP9IPY0ojMBMacvB8rWmeK76R0BoH46IH1AS49+zW8FVqO5?=
 =?us-ascii?Q?CVGbmyqnCbxw9qHK46Wi2BgU7FaIu/sKy6jBJX9UbWNB6Yn3RXyFnks1T6v+?=
 =?us-ascii?Q?A3NUVJOsa2V1SMjqXV4bDnJFvKvR7mHJyiXQY+IAexjpjJCA8Y7h8Jdo+F9i?=
 =?us-ascii?Q?ZmJWCZvhAMvIV1z/NwQWIdiV15pxuI0hKaq1VCMYIzYdgqspA2GSTQam6FON?=
 =?us-ascii?Q?2VOC3pk4fKfNS000tMo9NFmwZYlI3TdFAQVzp034NSbneghdCOZFPdeiEaO8?=
 =?us-ascii?Q?XrXQx7AMhKSJztOt1hUIf9LVE4Z339FupyqkLZW0wQJWQ5AzqfyO3naVliJ7?=
 =?us-ascii?Q?oPBXssFfuXpLI+o3/XDC41zr7y9jlocClmxnR16mWq8THeWF9zAEKGOwbKod?=
 =?us-ascii?Q?8w2K/jpRNvBCwbEyFvNrHqW7L1xv/StXuQcXrRbOFrjFdAewDahFSbSLC02n?=
 =?us-ascii?Q?Pptdcf4GFTnoSX725rKgFmM6AohcNCH/jxXqxDNfG1AKMU+xL2q4x2a62fgD?=
 =?us-ascii?Q?On7GC1PQ6/rnthl4bsvH2GavOdbeXOnKRhBpd/n7N9K0nqZak96s5HPzqsJ2?=
 =?us-ascii?Q?rTs3PsgTAKDiaL8Q8kH80p94qCBCXZyqXRp0g90ioVku+yVsGnDb+2I2H6kn?=
 =?us-ascii?Q?BGvrIv4pO2Bv9Vn9Abb+LUwSGgnMHyCrOwc00k4HytK8kXdwvtCbWCRa4XWe?=
 =?us-ascii?Q?keHYU2+RnH2smi8szd/Zfnz7DNCfnlGvsjr1ECVUVGSzL0gP5TfZbyQvNx3P?=
 =?us-ascii?Q?GDwgVs8clACYcuABAR3oB0PtX2nhl8P3i12K8TX8yu0l+Gc3thUTntD8HfnB?=
 =?us-ascii?Q?GkEV56n/bd76NhzWxO22D8EbHH8/ngjt0JdAhGwLUy6WNKq8MNOrh1o6z7iG?=
 =?us-ascii?Q?lxeVCxvkYCL4WDCA/3tIMEeVuf+Vx8o0Kya07KKPk+Au6jFMXydghsZYejNT?=
 =?us-ascii?Q?xzNRbIg5i88uJzWVZnCmzPqZYbFExl6n+6WMN+mCAM38Cmzouit99uVSNlDb?=
 =?us-ascii?Q?EVL9RdUbqDIit331YPlLrFa+NXTMWQ9Mz/oB7m7sP+o0GtH5wgaRuJoRfo8E?=
 =?us-ascii?Q?p2HarHblms2vDOTq/d8ebzafngmq1wvdIym18qGCuQEJMsqdJpu+P78u8wUS?=
 =?us-ascii?Q?foyDM8v5hAleVr+lVOR2Zdy7a8KYPgsoOo7azIkO/c1+EOifhdY9DlrST3rn?=
 =?us-ascii?Q?qGeF+QtsTUAb+Ho9vIar2Y4p9pZ/PGYrtL8c7aBrUkhjo8H3wEI7sUFT5RVk?=
 =?us-ascii?Q?bW66rm+uWhS+VIx9mNS1+ALidC8ads8F2r0XIN4WyRBV8RSQRqVGwg3nDdkj?=
 =?us-ascii?Q?L7IoYjnlRg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55045221-a1b5-4d2d-945f-08df65861c85
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:31:19.1606 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mtKbHLs95YZUkW/tt6HBL/XDKhyfNZCzLzFb833JQEq4czzp5MadH3cXwMLPr1TsWy8Ae6VTznYPaBFPc2QopX9XnrjsFBZxWAvzED6mJgU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB989665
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

If ms does not point into msl->memseg_arr, rte_fbarray_find_idx()
returns -1 and sets rte_errno to EINVAL. Passing -1 to
rte_fbarray_is_used() also returns -1, so !rte_fbarray_is_used()
evaluates to false and -1 is passed to eal_memalloc_get_seg_fd() or
eal_memalloc_get_seg_fd_offset(), indexing before the fds array.

Return -1 when seg_idx < 0, preserving rte_errno = EINVAL as
documented for rte_memseg_get_fd() and rte_memseg_get_fd_offset().

Fixes: 41dbdb68723b ("mem: add external API to retrieve page fd")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/eal/common/eal_common_memory.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/eal/common/eal_common_memory.c b/lib/eal/common/eal_common_memory.c
index 33681e7a37..e9e6824f03 100644
--- a/lib/eal/common/eal_common_memory.c
+++ b/lib/eal/common/eal_common_memory.c
@@ -870,6 +870,8 @@ rte_memseg_get_fd_thread_unsafe(const struct rte_memseg *ms)
 
 	msl_idx = msl - mcfg->memsegs;
 	seg_idx = rte_fbarray_find_idx(arr, ms);
+	if (seg_idx < 0)
+		return -1;
 
 	if (!rte_fbarray_is_used(arr, seg_idx)) {
 		rte_errno = ENOENT;
@@ -927,6 +929,8 @@ rte_memseg_get_fd_offset_thread_unsafe(const struct rte_memseg *ms,
 
 	msl_idx = msl - mcfg->memsegs;
 	seg_idx = rte_fbarray_find_idx(arr, ms);
+	if (seg_idx < 0)
+		return -1;
 
 	if (!rte_fbarray_is_used(arr, seg_idx)) {
 		rte_errno = ENOENT;
-- 
2.43.0

