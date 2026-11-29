Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DA5606A327
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 09:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=BqyxJ33M
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F220F40285;
	Sun, 29 Nov 2026 10:13:01 +0100 (CET)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022076.outbound.protection.outlook.com [52.101.126.76])
 by mails.dpdk.org (Postfix) with ESMTPS id DB2DC40272;
 Sun, 29 Nov 2026 10:12:59 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GNjNM0Zvs7SXfbtWC5RIoQhlDrOwluWs2qrEqe0Q9B0j3QHZRp82twD2lIky9ti9t47k3snSYpfBaDzD6IMCP9MfiFxLW70+WDoqYY2eR1Y8fwf5dSVq+6BOXTFZawImvG+DIjXbUZfioxFA9G/scQ6DHyS0PhRyuXp06w5+gGmEyuxb6kX/JXmSMvZInooVanv4WO4DVUNf08I2aD9fKlgbIxcBQDMjeAVQE5rMgNWstG3ehHys85iJ/B3mCPrrKswOIOz7ChxmMnSOUvQ4XSRKwNFrB5Ejw3sug5llOGck+4A47qw3A3YpGrmZ5asiLkm+KSFQyFbm1KEzH2asUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t03T/BSr3YelZEcBgXXFNqjiDvG7MdOks2vQBGXfX28=;
 b=orz6VtiXz9mmaRGhT9Gun0V0qhROr79vw9CvoUD/EdCpHlbFy49HoR7qrYxOz5gFCd4vRBgwToShJYvIoOne1S6rgT60X9YftYm1iMPS068F7tOQzBRQcexVINqGFeSds+9bnD8fNaQM1MTfyHouGIfUSmLlURodH41rNaDAJ1GCsP6mMWLDpcBhDe7WciiEwHCoNJMzDNMMp+x8GPXMMCIbuIVrzKL2zrZbNOvlT8ZU7H0WZuaxxE+IZT/pxJ7AZ8Zp6RIXeO/2eBSP5brspcSQxvVZWo07F3rIPPSbpkbowRMvGnXJtuYxqJ/ibTiZJLnhJz8VhMsI29oZZryySQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t03T/BSr3YelZEcBgXXFNqjiDvG7MdOks2vQBGXfX28=;
 b=BqyxJ33MGKtOr7fu30gapX9N1EYeB8WhRQsaW6p0c+ar7McrU+CC1nzfbBAn+uBJqa0IaT7RKfwgMV198RzZPDTgpf+US8Ok788L8o/6bGRQrKE1cnD3oRqn9BTsDsoZyTYLQnUOuUjvmztx8T/aEqXPYX7EG7pfyhmRakj+kf0Dn2eBp0dqBR0wXcZrW24k+WwlROrTdfgjqVEhDSagghTvITI8IHmEsNWJ/8jrgVXBvaxWxKxxLcA+dnBF4FVQFhZTRYZAtkgnbPU8itcFMBqTTTOsEICo1iADxvXetkEG3qoV0DpIcPG8aY0rL9h3jVow9I/NTDE8E0VBlDeMWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from KL1PR0601MB5567.apcprd06.prod.outlook.com
 (2603:1096:820:c5::14) by SEYPR06MB5814.apcprd06.prod.outlook.com with HTTP
 via P2P; Sun, 29 Nov 2026 09:12:53 +0000
Received: from KL1PR0601MB5567.apcprd06.prod.outlook.com
 ([fe80::5d45:e82a:e0bd:49f5]) by KL1PR0601MB5567.apcprd06.prod.outlook.com
 ([fe80::5d45:e82a:e0bd:49f5%6]) with mapi id 15.21.0688.008; Sun, 29 Nov 2026
 09:12:53 +0000
From: Sunyang Wu <sunyang.wu@jaguarmicro.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com, david.marchand@redhat.com,
 stephen@networkplumber.org, scott.k.mitch1@gmail.com, stable@dpdk.org
Subject: [PATCH v2] eal/linux: ignore ENOENT when unlinking hugepages
Date: Sun, 29 Nov 2026 17:12:47 +0800
Message-Id: <20261129171247.50172-1-sunyang.wu@jaguarmicro.com>
In-Reply-To: <20261129165326.41928.5520@jaguarmicro.com>
References: <20261129165326.41928.5520@jaguarmicro.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TYCP301CA0088.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7b::16) To KL1PR0601MB5567.apcprd06.prod.outlook.com
 (2603:1096:820:c5::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR0601MB5567:EE_|SEYPR06MB5814:EE_
X-MS-PublicTrafficType: Email
client-request-id: ea603e29-ed3d-4f11-900e-e690ef9177d1
request-id: 91beffa9-ec0e-44c5-fe43-08df4df8f306
X-MS-Office365-Filtering-Correlation-Id: 91beffa9-ec0e-44c5-fe43-08df4df8f306
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|52116014|1800799024|22082099003|18002099003|38350700014|55112099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: s/QnZHvX6Y1sm9It/BTxaPGY7vCXSch538lMTs1+vapIzeyFMIwk5bQgNAgGECR5xCEUnnA58PEhJRKHTSznrKIbuDoQW934ievInuptJbRBtkgWVI5GlBw21cmjEtGb29qh1VAyvGOL+6cZktloRoViB1WEeDbBie7YESJCjYV4VI93DaOFXhg7k2SZ0Mx+oN0Gxz1o/jQa7VwL8jIG/Iy5v24OA4dAbOixX2XAQnCzi1qw5ueFr2ajVVzS2UdkUxjFm1Wsuod+Vg2FMOatTu55YFtc/4MBKuul6rMIiW0wCkb46di8tE3DdarBxajhfzxMpwxOs2o7fu/pa6mJgkoK2Z6p2VGl+M0CHHbV0I5U0DnKfO443Vmu6bciktD8w/k8igemlhszKcuqrU36E4geTUg4jpbqcuWWd+p/eATypzKutNZsEEuCTGyadtxjZjSZj04BhZov+ReESGu+ICW1bmrUHsMKlPUMRKReNUa0R4AH049GdHP6iahU82p2LG6nWjWtNLpgNq0bcFe9YmYMTsgJ2EvjT1hsk4wGlJetyhzHG4kiSvfo+R2PmYc78v9aHtDAMY5+2rHOtECM/cFVHk9T1XQQiQTf7GC5xAmG15nWA7PuWjPK9pQrnU9z/CGRLPq1DmPkbKsxTDwXL7DYwNDAmzzPn8g1MKvPhpmSMuSJU1BQ5NdgFGu5REnVTCbXZ0P+RoqhsvI1aik4o0XeJH3NeTQ0rs/P71wHXgU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(22082099003)(18002099003)(38350700014)(55112099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YlMyc2ZKOVo2MDkrVVZWYldQZm54bysxdmdFdnhHWnpab0w4SHVoYXc5cUs1?=
 =?utf-8?B?ZkJUdDhNVldGK0hPdldnV2l5bVlYL3pEbDJUNVoyVlJCZFVZZGd6b0tFb3BH?=
 =?utf-8?B?eCtPdjVhZHdobng2VnV6akZYMlA5UHNtYkZXd21PU0pWTHNxSmxQS0QvUXRL?=
 =?utf-8?B?U1hORWlickRHVUJ0ZjA5MWEzK09lMkJMeFFCOHoydUl4L2ppOE5NSExjdHE5?=
 =?utf-8?B?S1ljZ2hINmtmWVFFTGl4di9IbHVEM3dPME9ObXVVellkeDZINS8yNk5uTnB1?=
 =?utf-8?B?QzlWTHVZR1M3TTBlZTloa1FNZEFvVkZJeldJVmhjMlJRVWllR1VocWRlL0lW?=
 =?utf-8?B?Zjk5cmdUVkZTU09pSEtpYys2Uis3RmM0cStqaU1aT1N4MU43Tk5kcVNDbEJ2?=
 =?utf-8?B?NEpmMWZ0MFhtMW1pS2VNc2ZqTVh6NmFpOEpoREZadDNkS1JjSGVjUFpVYjFQ?=
 =?utf-8?B?Y0JnU1JNZ21GQUt1bDhWNE9WWlp4WW1UVCtlMVIvdFcrM3R0ck0rbUozYnRT?=
 =?utf-8?B?Nm1FNjlhYTdPRThPaUZTOCtjNE1OZGFhNHRrVjNNajhtYnZScHc4eXpvMytn?=
 =?utf-8?B?K01YYzJLOUZwVGdDK2IySXR4ZXBGNGxjNjNHVlFNY2R5SzZWeUxoYjhLZlFu?=
 =?utf-8?B?VVBGc3lsU3UrUkpPYnFhMHVmM21YOEZWc3RBMFZmTG8wZGl1ait0VkY5WEFL?=
 =?utf-8?B?T1UxWlpqWlFpdmNFQUZnZ2I0UjlscUZKNUltelRuQlpMYTFGSHZyY3BHZ1d1?=
 =?utf-8?B?Mng0dlIvc3Q2OUphZFZXNWdKMkJTTkNSVTNBRjVBckp5L0l5OGFqQXhHVlhk?=
 =?utf-8?B?WUxjbEtVOEl1ejR0aWVsUXlOeStwaEZpQmdGN2pVd2tzakF4TFNPWExSdmlq?=
 =?utf-8?B?ZUU5dFBPMjFDMk1hQ0pzWGVOWmp1aE5reVQyOGpTZUpIRVhQUFgxaThiNVgz?=
 =?utf-8?B?Q3hQNnUxL05zeVVINzUwSlNGdWFwNGk1bGlQWGFEVGNRdUNCa2FqTWQ0WjFO?=
 =?utf-8?B?dlE2Mzl5aWl0NVQ1WEQycTFJRDFUR1FWYllpZVRZWTR6TnlNU3NaemxBYWZU?=
 =?utf-8?B?SmdBUGhkaDJHVFVXTEwxQU0ySHZDRUs5aWh6U0FGRlhGRmRIV0N5YXBxSEow?=
 =?utf-8?B?RVhscXE4VzBIek1aTkltdGN4UjNIM3JrVVc2NXZ6cVlxMWRPM29TZnJxTE1T?=
 =?utf-8?B?Y1BsQk1WK2E5VDBYalRmQk5BOHRLQ29VYTZ1bWxUdFFPNzRPbE9Mb2RVNVVP?=
 =?utf-8?B?ZW9GeWt1ZU04YVl2cVlPT2lJSzVvdTY5QmFZSnQyZjUwRVJXdjdZalZJeW1H?=
 =?utf-8?B?OUtWc042cWQwZ0F2UVNRcngzRWxiWEY0Sm1iSHBpcllIUUxZdUxnckZBNEhM?=
 =?utf-8?B?YTRNZnhFL3lYNCtPZHZ0aEVpYXFrbG5pTWkrN2dROU4zZ1dPb1BTQTJhWDI3?=
 =?utf-8?B?aUQ2VTgrNnhHd2U1Rm5keG1lSHo3eVZtaFpPR3hzZExjeGhVYWRsQXNjUWIw?=
 =?utf-8?B?Y2dKRXlPdnN0M2Qwa1E5ay9RM2lWRWxBTFAvRUFXTUh4bk9YR0M4TlNadlkw?=
 =?utf-8?B?U1JpdzBKQnNLRmtra0x0dXFxU1Q0NzBvY29hc2NKTHJSMVAxRVFRNTVERGhs?=
 =?utf-8?B?SFl3TDkyck1qUGNRNHgyMW1IbVJ4RG5GbTBsY0pzNVduaCtURVNFalhqWmFE?=
 =?utf-8?B?R0p3b2Z5ZC9iTzZwN1ZPRXgwemtoWDk2YStZQW1EWDdCNWxXcWx2UGt2UGZa?=
 =?utf-8?B?NmpNekt2UGFCcjZzQTZkWGx6cWJCdkJHRFpMc25EWlpPMG1uOHB1R1ZKQTRx?=
 =?utf-8?B?SW9XRlFJNkJVOWlPVkk3Q0JFNkZkbjB6Vnk3ZGh1V2d3YWphTlh2TWZuWGo4?=
 =?utf-8?B?U0dUSFRnWmk5TW9rVmFzM0RKOWlZUm9aYk1YdERCUXErNDVHS3JDNnBvdzNk?=
 =?utf-8?B?V2RwWk40M3hqdHdscGVTQVhLZzA4ZE4xOXR5UzNMRFZRL0VydUlLaWtJL1Vx?=
 =?utf-8?B?NndCMFJwbGx5SHJUQTA4REpaSUREMmVJTEdLSWhjaGRFMnM1VTVzVEhNVnBK?=
 =?utf-8?B?b1F6ZTAyREtQaC9RUXZRbzJIUVhyVXZLMG5hekxJa2kzblV4aVQ0Rm9TNmFV?=
 =?utf-8?B?RmRTWjlYSHhRQzhwQ21DZFp5VHJUWVkxUDRyTE9lS0VnUWh5REdjRkw4VGlR?=
 =?utf-8?B?Zkl1WVVtWmFianMvb2FBa05xRkcrS3VkR3RUcHpETkhWcXVRSVlaeUtnV0tH?=
 =?utf-8?B?TWhGdXZkRXZmb29OcklCd2t6bEdyS2p4TmFMZFVnZ0xhU2V2UFVOZFlLU2Nv?=
 =?utf-8?B?Ym8xaTVsdXJhVkIxTzBUMlNaQ3dseFp5V2hyYVFwbG54UlNMeEpHT1dJMHdy?=
 =?utf-8?Q?2ZwJXSJ0B7Yxt8B8=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91beffa9-ec0e-44c5-fe43-08df4df8f306
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0601MB5567.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 09:12:53.6181 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jq6xqm8JMr1dbnyNnXThht6QmfgmcV8bSn8g+sYpnSmhEXP1A/UqHDZ0PW9CFAo2BeIS3LEyeBoBSvrZxphVdw4eFteKyRDcgTrcCtEmczk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB5814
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

Fixes: 44dfa8a17109 ("eal/linux: remove support for Linux < 3.17")
Cc: stable@dpdk.org

Signed-off-by: Sunyang Wu <sunyang.wu@jaguarmicro.com>
---
v2:
* Use 12 characters of sha1 in the Fixes tag, as checkpatch expects.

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


