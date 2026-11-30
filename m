Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF0C606A686
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=g96oDqMX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 897DE40647;
	Mon, 30 Nov 2026 09:32:32 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011001.outbound.protection.outlook.com [52.101.52.1])
 by mails.dpdk.org (Postfix) with ESMTPS id C030240A6F
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:30 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AT4Bm/9ab9ep+b0lojSVyIGueI4GIW6vN4KyjA9UEkCrCuozgmp/2zw/pK7TPfHvWfdD55LhL1WzUJsFMeF7U6I1c1Jojg9DpDoDcJhSX4PPr7gGXZaL2d82aqWUnUv0epSz6n0CUgzyGInI1AWXiHgS6201jeMBGRZHupnIB9m+09nm02u1dQd2jyVSSFm9oJR7LQ5K10dfYPPhAjwrBr5EAgTN73EedDxnnhu+kahoH188+72345otTbp3uBpMJXrSUvAFYVbF+tv6iDgIpXHZekjc3RiTFmufZBRZF7k+n+jjsjzV7Tns8lkoPPZjJHoWM1CmvVtCr7KqW7j6nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8LXaxivyQP74MnLWpT5oLTIMBKO+rb3hHpXU6ECzDjY=;
 b=YVegzHVmuOLJ6KWkqwIVgl33U8MelfyxmOrhL1Cm0uUg++355k6E/tlIwgTQsfOnwDr1gUwVs8mr7949vJmMYhd/rpWXy+dXuwbGaX37+U/l2k+mjDDbllQMs8ztK4Q7FW+7tKHjTjw8AdRIljKf/u/+kZ4Rk/wZm2IgOAOEDU/bw6xjHsjxxeDL5osCsP9dXwjot65GRAo7wnHcNxmbenLFNw8T4qF5Sg8WfKa5Z7qDpUMuyGbAm937F+4Ec8X2JdMPYm5Yb2aO5W6u2SmUCnaQaUJ9OMuQ4vJ5WDpSDStlbXoGuaW70h1wcd435iSA5m2dLGNuaTYqOkNaMRLj7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8LXaxivyQP74MnLWpT5oLTIMBKO+rb3hHpXU6ECzDjY=;
 b=g96oDqMXV3MMJjylyXckqoaVF7GoC70PON6Bj2UPGGmtMiWKrd7hvlX6mgynkgx+afMCWOtj4reh0Qf2TaOUS9O7r0T5uX6bp6rirch7lf+VgLf595hx4YsO65AHJoXxpAqKGAbgX4KbraEoTOY9DkYYnu/bO8/nPj+8e8TCP3TlncpnU6I/sRMcy0LzXzQP8is+uEitINtZcq8ybYgygrFq8DNPbi9DMnvm6k04vGhMjNHegDs309i0+mIpy6IuLuPExOKqpu8QC6HrMXhyT4O+mSRahXiypGp0Z/YW2InFZcxPCCGrcjnguZi4O48bITGj215FIcRlK0oQtPHtUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:28 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:28 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 11/12] common/cnxk: fix minsize build
Date: Mon, 30 Nov 2026 14:01:42 +0530
Message-Id: <20261130083143.1629652-12-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 411ab143-1d2a-4b94-f8b0-08df4ebc775e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 1pT9iByjba1FqTmJu43NQdfti7XWStk4jWFsdYoJPuAR20+d//pjDhVQkuLQyJwygdErrOuraoz94mLyQzeVA3PEME+NNZKHolepRyPv5gseFyKAVOSkfroZVZcXe6hB7rmMTjXlVhBb++sXM48hheG5myWt5y0Z1ObI5K4pqesDPS+6oiWS2Au/TmwXZJpI1IISfE69/gAi0nS0LZ4DV4OOgl+6kbYED41zwzMNohfJw7FgLORlsY//yxds84C/plmmBvttmTTz2kFVd6ja1EXGcuENUBO+1+IadDvQWK4QCmTikPm0AKjpBbLB5eD9gKHh39ipOZ9oiUj9P3DSD+x5gHnfrzlRy9zaU0BVGJG9w64rpY3ZS+JPNPnPlKddJCWeR4WV0fOMECKykAsu00bU5QrlEnkL63QUvKnAH5xMZlq59YQrHUWtjLSG9bZ195C6uj1agoTEFUSt+dWiL+5fhGnTGrsHlv3jd8pk4WuWzmYD5gGxxT496dwJhdBb7moxEGt2QHzT+W7UKDC+ilAgik1ZlG7CHQuN/xat18Cm3/dkIP7gGwmbVuY276FtNE0TebX0Ps3T/iVW6qPR6KYNhJRs0ve0jXb0X88z2QTBLmr2rmkP8Yd4YVPJ9oVNbYqN5m7XzsIcNJSkI+D+hWxQAxA++KvX4Q0XX5sgroo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ru6EfUznJ2h9liEjoRMwUeMheCjt/jLJMZzHC4k3PzyU9fXY3BU7oymtg7Sk?=
 =?us-ascii?Q?uD6iLqRBCV1Olezyp8Op3HtgiqybpzyuJ8R+zPmCoyPuWizQiOc0HaNVejt5?=
 =?us-ascii?Q?GpDxmJ+RMdeko+jwYrJ77sXFsCZQYwd9wTMRPFfGrH3GXa7M+56ErHZJTY5U?=
 =?us-ascii?Q?eRTYPbCCmnWZFlgPfBwQxU9XBYvKBFk05RO6yWu85dYBEpe3JeNTmP0Sg9ga?=
 =?us-ascii?Q?U4y16pf0eGjXNYlrRxuEp9Hvm4eul4J/IrZQJZHU+MDUf1v74vTacKgSO8xN?=
 =?us-ascii?Q?FeRlyA0oS7IEziDuMaf/ww/Ck+206iWMEV980gsIO7mOb81oQzBg+4D/EFPW?=
 =?us-ascii?Q?l+W/E3qahEecXGidYoLKFRELZH1Y+gAWp49DD09Tv/T1w/rJ12Siv8MkJsBe?=
 =?us-ascii?Q?64PzVINdw8fYWQEpuYEwqyzoDKmnrvNR99Hu7HT0UcvwIbaqczIfmM/RG5kw?=
 =?us-ascii?Q?6e9LMY9DiclSoiDaCwGsSs1/ouLHkPJPClM6rF8YwXd/8CtWCNDnSleCBjge?=
 =?us-ascii?Q?EQjV3lsaxd59AvwIYDb/N+/DRRf9jOq9CF5lQPeYmmIF0ZB2USFm84H2lm/4?=
 =?us-ascii?Q?ND/MAsUGgof1RIMMjP3anRKEUYecjiifRyvuQuJxTTQm1uOkhe+03MBhu9sm?=
 =?us-ascii?Q?7h8i2KVTpOczKCWe+xV5nrobrg19N7k7JoVs6n/qX5Gf5wsalsj/wcpJ/4Li?=
 =?us-ascii?Q?VBblN0KiCjPwr0ifi9Ws+B3xOnI2Mu8tLB/2maV0c0eNcHrpo6J6LpE4d7Y2?=
 =?us-ascii?Q?WKU/tMbVwDGvo8aQ1tjnsUEGK5ne8utjvtyjbpgxr9TgUtPzLC2rBpPF38/P?=
 =?us-ascii?Q?2HMudPfUjc1LxfIaeoxioNm/PLRvpdGeRPHwkgNwXieRQbR7NaofWOfc4NZ+?=
 =?us-ascii?Q?Ah3nDXMBsOo9S40pMWKMFnhtlC/ONidjX5RcMAfKd5mArhOLuM9Pe/aa6fRN?=
 =?us-ascii?Q?cdy+dzm3mv8c1Lvd4m7Z6PZr/DyAWThVKOLuE+3AMGjLDVpvmMmFMr9PXaEC?=
 =?us-ascii?Q?93wSEHw/+XWvwkJlRdrsY5QZ2+gioxLHIXHVD5s+lKU4CY/EhrGygvJdkFYS?=
 =?us-ascii?Q?8x6lfINN5J9Uc0p28cSJ97V5+gMROfFxDU9ynfpMOqZc87YG54YpURaBeqN+?=
 =?us-ascii?Q?H6EIx2Oqdya5A/9BAXJsQK9ZYCc9vn8Y5Zr2hbOeMOKZKeAIXOwD4vfZbyIS?=
 =?us-ascii?Q?zCRS9xookIU6xsMRKjJuI0AL4iWp5tcjMIQlu6JQ08M1Irr1A2k4IsUkiuc5?=
 =?us-ascii?Q?4/i6sjTarDeY8oy2RYm9bTkP1Tut+vKCNFTdK5VUq7Pti74QlD5FUTdNIXoC?=
 =?us-ascii?Q?z6Dj1faMC4QGPZKUmOiHVpie1LUFehjs1QoFwr08e3R9XKeSMZoD+ShqgPwQ?=
 =?us-ascii?Q?ALb5hpJ6W0pZUU8+mXQnFBLLLM4jshhJAw/QtaIzkX0xUsPlw0njxtoYYou9?=
 =?us-ascii?Q?HHQtbIiWO1//vhAGlzeXevj8hxONH2vY0pa2QTwUl+RQHdzqAkwvA75SttRM?=
 =?us-ascii?Q?qZb39HvIPpBhiMIFP/lvPfbMB5PsX6Vl8lSVeqAEtLHsHhj3E0eWUBwdyK+u?=
 =?us-ascii?Q?iOvTBgywWRDuncXTFsVL4yFJThINa1lwxno4w2482/f7Z5kRHHnHTvQBUMGp?=
 =?us-ascii?Q?IN5mhz4YgZjwjU519IqO3wqTW013urrIIfDN85x5Nt2EqWELhX1o1aJZCXlN?=
 =?us-ascii?Q?729dy06AOJ53/Mz8Nv4YCq0LlbkzOBAU1ZHgh46dXQXvCy5uAs+0J1dl0qCM?=
 =?us-ascii?Q?I2k5yxKAQw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 411ab143-1d2a-4b94-f8b0-08df4ebc775e
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:27.9267 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nlyj4ez6Sqw3ONGgJn+ijX9x/WDujW8yPmVhs6lgdvS7uHiBEEhF6lZX5pXwVzHRWfi/rQPD4iMiOSZhKAjb6dEL08xFLvsQjxV640SA43U=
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

In function 'on_fill_ipsec_common_sa':
drivers/common/cnxk/cnxk_security.c:1024:3: error:
'cipher_key' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because cipher_key is only used
when cipher_key_len is non-zero, which implies it was assigned.

The variable is initialized to allow compiling with "minsize" option.

Fixes: 532963b80707 ("crypto/cnxk: move IPsec SA creation to common")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/common/cnxk/cnxk_security.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/common/cnxk/cnxk_security.c b/drivers/common/cnxk/cnxk_security.c
index ed5d7d0ba3..b1d267cb81 100644
--- a/drivers/common/cnxk/cnxk_security.c
+++ b/drivers/common/cnxk/cnxk_security.c
@@ -974,7 +974,7 @@ on_fill_ipsec_common_sa(struct rte_security_ipsec_xform *ipsec,
 			struct roc_ie_on_common_sa *common_sa)
 {
 	struct rte_crypto_sym_xform *cipher_xform, *auth_xform;
-	const uint8_t *cipher_key;
+	const uint8_t *cipher_key = NULL;
 	int cipher_key_len = 0;
 	uint8_t ccm_flag = 0;
 	int ret;
-- 
2.43.0

