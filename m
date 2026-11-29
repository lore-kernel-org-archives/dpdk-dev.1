Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A081606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 08:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=P7id5pXI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 690CF402E0;
	Sun, 29 Nov 2026 09:53:38 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023139.outbound.protection.outlook.com
 [40.107.44.139])
 by mails.dpdk.org (Postfix) with ESMTPS id CF5AC4003C;
 Sun, 29 Nov 2026 09:53:36 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xfFBx4ZgOdOnXIV/xt3Dlnr7uxezwZcS9S2P+L7P70AD6TWuEvnhAGiRevXUTJW1VzO9RcBWU8JTtB3SKLi0zPCNiYJo14YZVvLGKJ39yvR/YTMCfM741u7yD0TyjIyAC7HK3VoCWfetZyaGOjv1s5HjgcWz8ePgFYPa+vyoUB4//Ot+GvH/RKa3ByTcAP30V5DK5+TOJz6MQPBA2d3pKTRhm2cWAlt5pocFzjuGiiJBM9qkMeQUBt91N1QaRFSa5Yu6lNklC9RWG6fOc+X+/BOtkcVt5ZL+yyHk8kYCu2szdAvSMZ4+y7Y+h6NzhvLNJVhPxavecPe9wL9YfbIrYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=go3HoAUyjF4OJkJcy9f2ConuLlPFipW+WnPaFVmqkZQ=;
 b=BeiunfDpYff5GPOAQ0nWrZUp1PajJ7qhkZw+2JSie2jFf0oioWcz2svlgSgydZO5FgEddRoUL8EeIVRYEfIrGXuYSjiXFLeVNqRNVW+2XhuIbzHRWiGOL2uaEnKjwFTraAGH4c0ne2Q5Zcf/es2uJ0E0qaGYygobZY35T9kQ4dSNILB3QC9SpmQ9Ksgtl8hheriVDWfr3n76nz0jQ/yz81+haImavqAvcrQu2XCjE83ksJmkSZCAKKL/D8VBbQI7xIXQDX9iKmifDoqbXuW+D6UQ1zilvgQEuBYu23EDFdrsgH9yl8imDZUpPjAtPo5kMDaom4ZHcjFPZ6log2oJkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=go3HoAUyjF4OJkJcy9f2ConuLlPFipW+WnPaFVmqkZQ=;
 b=P7id5pXIbmsUf7/1Vsu1chOFOluBIROIgNjPqat8fm1Dm07pYqfhTBgen1zrfeTou+MkWtUi/gvMrxGANvBGlaZ3Zrp2kB9ghkppUQIsVrJ36kFXC37RmSnssgi7QpsK83HGQnwHgKTVUzakexsBPVed78AQqXJAqATQ5GZ5AkIUxjnQOCKfP9zxKsXpgWE4XrkKsxwW7FCY/QRn205upF1BuGRllW8hPhNsFvOMhkht3XYLod+Dl6XBeiHYUI3Il5OrrwtPDU3vVdADtk0FpGZimvftPFc2UaaDA8syJ13cgze0ry3WRGV/FVBgi9ysoF6Dm2UCvyBMv4yE+BEZYw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from KL1PR0601MB5567.apcprd06.prod.outlook.com
 (2603:1096:820:c5::14) by TYSPR06MB6527.apcprd06.prod.outlook.com with HTTP
 via P2P; Sun, 29 Nov 2026 08:53:29 +0000
Received: from KL1PR0601MB5567.apcprd06.prod.outlook.com
 ([fe80::5d45:e82a:e0bd:49f5]) by KL1PR0601MB5567.apcprd06.prod.outlook.com
 ([fe80::5d45:e82a:e0bd:49f5%6]) with mapi id 15.21.0688.008; Sun, 29 Nov 2026
 08:53:29 +0000
From: Sunyang Wu <sunyang.wu@jaguarmicro.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com, david.marchand@redhat.com,
 stephen@networkplumber.org, scott.k.mitch1@gmail.com, stable@dpdk.org
Subject: [PATCH] eal/linux: ignore ENOENT when unlinking hugepages
Date: Sun, 29 Nov 2026 16:53:26 +0800
Message-Id: <20261129165326.41928.5520@jaguarmicro.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: KU2P306CA0027.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:3b::13) To KL1PR0601MB5567.apcprd06.prod.outlook.com
 (2603:1096:820:c5::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR0601MB5567:EE_|TYSPR06MB6527:EE_
X-MS-PublicTrafficType: Email
client-request-id: d41739ed-c057-425a-82c9-63fa1a458e64
request-id: 7320ca88-fbcf-47cb-d901-08df4df63d09
X-MS-Office365-Filtering-Correlation-Id: 7320ca88-fbcf-47cb-d901-08df4df63d09
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|52116014|366016|18002099003|55112099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info: itzykmyLvCMy14w04R93Pv0jnXRgBTnthechD7ip2IA2PUHtoIFyG6/NdeKYrtUi+YE89gbffLMezMGcD4JDcAo9YEHcoFjj9t17I9jPsBLpd1vrquWaBLaLlLcy/CJTXFgDMnYwFz5znigVxV0NLnXd5IVUQPsqeQWKERhs8DYAT94yaZxV9Wn9MffefFwTS+vl5kJ+rfiA9eKR9jWi5fQeJDQkPbVk6sfciMqvm5bs5NNqcPdYqjfe8Afp6w0JhJlg2sSQ1nqKqfnQg6fITfdk+ojhj19lwS9dO8sp8Qy8/0FKcqyqsI+3h1DVn2cqEy17169J8DvHVBcjrryzOLlG4jmk1mKwR0V7ebPCrac9zmLg/+VnvW+e3xfuFQFRB65/le6qt9HJtRAtQjkdBdq4CmZ0FCfL0PFYTkIUNNEDiiUEbbA0lH6mmilB8zxLTlT142iKJEm2GMzCpu7PrQ9kIFUZitLrzhVDa5+kQfwTXEJYWwEA+8vrQmGc3hDo6SdBIUjxtHawrFXiOe1efwZI94CkwCzwz7txhdfAzfTeDt1DRuHCJvkMAyMyrr+xnjfoDWJLwgkZWeT8HpdMvk+hWLaWWU7vxcPchR9wltNmqEbsV1EIYXaMwdwHIMSozVA7rJ4HWJQ3JZgIVIec9I+dA6aHvc/BU2QZossZ0wrTPHNL5a0vft5x1QlzsPva+l091Dh9TdO2T1rBcEnUsnjWriI8YP9tuRGO4jFlM4Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(52116014)(366016)(18002099003)(55112099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102123227099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZUVRcVNmU3hIQm9GLzhoS2ZWV3dWMjF5bWdJSXQ1OHV4MG9lZC9yeGx3UXdv?=
 =?utf-8?B?NW5LQXFWRGdwRllmOFcrb1RGNUJNb0t1WkI0TjM1NU9HTXgzMDhKNUlOdzJY?=
 =?utf-8?B?VGpqN3B3YWhMcElJUUt6RlFxazNDVCtsWk1IS0JhaUhkTzdmZHZzS3RneUZa?=
 =?utf-8?B?cElDcVlmVldTSVNkNmllekRqMFdicldZeFFzdWhFUmx2eDlvaUhMTjU0TzRP?=
 =?utf-8?B?UXFpT2RwZVlrOG1CblpMc0ZHR2xpbm9mam5Lc3hZSXlOSVdtcnNRbzlHeUhw?=
 =?utf-8?B?ZnNSUHU1ekRqVDd3WlBlWDVJSkZTT2h4L0dORmJ3VjhIenNzVDNFVHY3Y2Uy?=
 =?utf-8?B?QkFzaE54Z0JnUi9GNm9lWkU3S3hSZml5c2wwYnlSSWV4THN3Lyt6U0lxUkpZ?=
 =?utf-8?B?TzZwRWtSZEM0QVZVRkl3UHBCMHFzcXdsQkEyQk9UV1doSTZuRGNhUHlLdXha?=
 =?utf-8?B?ZUpxL2VUTE5ZZ0IvbDZvMHpKZkNudXBtakQwdi9KbTV2UlRNKzVjN1RXdFRu?=
 =?utf-8?B?SEJadEN5dFhkUGVGR09yRm9UaG9ldzYvb2ZuUkhXV0dDY09kNVNUNWVOMHBm?=
 =?utf-8?B?aWhkMnpzb2MxNFRSUExvZ3lybVcyYzVMTnphaTJ6ZGJCTVg0anhEdTlHWjlI?=
 =?utf-8?B?elgyV1dHK3NtU21RUXhKTWJKZXpmWFFwb0I5bDRhY2t0bUJERUdJQzArQlJ3?=
 =?utf-8?B?bjhncStHT3pvUDQ3cVhEdVZwU2pGZUtYd1ZuWmw1QVQ1R1ZwdTRrMkhRbVNx?=
 =?utf-8?B?MUVLNU5GdEY0QkZTLzg2SDRKbEQ3OXd5Yys1NWNsV0N6amU4L3JqdmFGdXRu?=
 =?utf-8?B?NWVKZEZUajMweHFUMGQ3NkRoU2hwQnFIaDhGSUFCMVdHU2k5eW5CZDY1UUtn?=
 =?utf-8?B?eGQvK0ZGU0doN0UwYk5KUUtXdUJhcTAzUnRqZFpaT28vcXNCNDBTR3BxeDVU?=
 =?utf-8?B?L0QxajNPM0lPYjFvMGpXenFRREhEUUwzUzEyQzh3T3l6SFIzRlJIRms1UXdN?=
 =?utf-8?B?TlhHMCtaWkV2Njh2VnhGOVByaUw2Nm5JMlBLY0VpRjgreFRuTU03NTdHMEpK?=
 =?utf-8?B?djgwTmh1NmJJRGFISHR0ZUs0OUZKU2NkQWhKU1kwam9sN2dPYm5MZi9qRWUr?=
 =?utf-8?B?blc5QkIrVTNyOVJodm1pbm5zamNUSndIUnQ5b1Y1ZGJnQk4yTUh5cXVzYVFU?=
 =?utf-8?B?bE1QTnUrM3FpK1VvdTFLbHZrcDcwZnN4NForMks1cWRscnJINVJkc2IwOWw1?=
 =?utf-8?B?Y3hydU9Ba1pKZGtvdUxlcHZYejhmVittU2djd3BveVM0a1FCdjdNRVBjNFpI?=
 =?utf-8?B?SXdZSTlhaHh3Mlo2M2dsQzM0NXJkWVVlb0Fzd3ZRdkY4Ti8wekE0bTFvWmtO?=
 =?utf-8?B?TE90ZEREMi9rL3N0d0ZhYUV5STBIQUdWWTRiTjFtTDFlbjVaWS9JVXR2VFNV?=
 =?utf-8?B?cW1NbmN3M0ZGRCt1RVlaNG1GRTlQZ2EzOTVpTkZSU0E4akFVVHEvMUNHR3hX?=
 =?utf-8?B?MHBXSlZUYjRCaFpuRG1mbnNTNFBxYnJxN1Via0g0VDk1NE9YQkVKR29pN2JN?=
 =?utf-8?B?WldtWFpGVjJkclFIcm8vMHd5blp6SHV5RUpONW1rMjBTRnRxUlVQVFhYY3R3?=
 =?utf-8?B?Vy8rRkIrSDVySVFpa2w0a2cxc1JxaGhmdG5Fajd2RXRhZFFZdkdCU2dLT2pu?=
 =?utf-8?B?aDRZOFBvYkg1Vm9nV2hTWmdVc2ZSckdjNUpiSnlHZkN0NnB3ZnBNbnJ6eVR5?=
 =?utf-8?B?dWk5eUthNTF4enRmU3pKTDgwQVR3SC9MNTI2aTJEdWR5N1ArSzBhWE1VbjJZ?=
 =?utf-8?B?dWN0R000MGtacFlwd2g0dTVuYzBudUtqK0lwbzdzcjBvWWF0VWlRaWtBbWlq?=
 =?utf-8?B?dDlpUnR0SHhUYWljUkgzQ1hDdUJob3YrbWJDaFZtcW52MUhOS1NHUndkb080?=
 =?utf-8?B?T0VKRjU4anFyTlZ0Q0tXS1hLUHY3Nmo4bjUyLzlJbng5N1Zuc1lVaEYvS2VN?=
 =?utf-8?B?UVBhdWFzZmJJVmtXdlZYSVJoTjZKSjhQcUlGUE1DRGdjdXZGMU81aUNYaUVF?=
 =?utf-8?B?d3VaYm93OWVFSlFKeHhCaG16QzFlN0piS0VxWWhmaHBVSW5oK3RDSG10K3pG?=
 =?utf-8?B?MlNyUXhjbDdKNERhS2RaZ0dPZy9ZOFRnREUvZUExMG95QlVObmk1eHFhMmMz?=
 =?utf-8?B?Y3MxcVJXS2pFRHRSdS95MEdIclBwd0RIZ1BzZzBBK1k2M2tIL0dUc2p5TEFl?=
 =?utf-8?B?YUxUaXFzaENJUnpaNkhOREdJT1M0SDJRV3pqZFNLVU1TTjRnZEo4NXJFSTc4?=
 =?utf-8?B?K2pzeHlvUHFaWDJXT2x1b1ViaFdjQ2ZWNnIxeldFKzl2eXpLS0RkdGtIRzI2?=
 =?utf-8?Q?glmPGqzYynGpjFnA=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7320ca88-fbcf-47cb-d901-08df4df63d09
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0601MB5567.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 08:53:29.3622 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jOh9p+AD4zjJZXeYWEq3nsL9ick4tEvG1BCOc2tJCFaye+Vqnt7XCdjMHAVfPAhiNOwdClq4Y/SIr0Q1smFydxzycVIAoVIQAGyeGRaw3dw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6527
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In --huge-unlink mode, alloc_seg() may attempt to unlink a hugepage
file that has already been unlinked in a previous step (especially
during dynamic memory allocation / memseg resize).

This leads to:
EAL: alloc_seg(): unlink() failed: No such file or directory
EAL: attempted to allocate 1 segments, but only 0 were allocated

Fix this by ignoring ENOENT (No such file or directory) on unlink(),
as it means the file has already been successfully removed, which
is the desired outcome for --huge-unlink.

The change only affects the unlink_before_mapping path and does not
mask other real errors.

Fixes: 44dfa8a171 ("eal/linux: remove support for Linux < 3.17")
Cc: stable@dpdk.org

Signed-off-by: Sunyang Wu <sunyang.wu@jaguarmicro.com>
---
 lib/eal/linux/eal_memalloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/eal/linux/eal_memalloc.c b/lib/eal/linux/eal_memalloc.c
index 8bfcbb1469..3157b9c9f1 100644
--- a/lib/eal/linux/eal_memalloc.c
+++ b/lib/eal/linux/eal_memalloc.c
@@ -551,7 +551,7 @@ alloc_seg(struct rte_memseg *ms, void *addr, int socket_id,
 		}
 		if (internal_conf->hugepage_file.unlink_before_mapping &&
 				!internal_conf->in_memory) {
-			if (unlink(path)) {
+			if (unlink(path) && errno != ENOENT) {
 				EAL_LOG(DEBUG, "%s(): unlink() failed: %s",
 					__func__, strerror(errno));
 				goto resized;
-- 
2.55.0.windows.3


