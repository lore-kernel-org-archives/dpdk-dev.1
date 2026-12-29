Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1467606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=woQ2CW3c
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3BCBB401CC;
	Tue, 29 Dec 2026 09:30:58 +0100 (CET)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011064.outbound.protection.outlook.com [52.101.57.64])
 by mails.dpdk.org (Postfix) with ESMTPS id 96E50400FF;
 Tue, 29 Dec 2026 09:30:56 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dvqcCvGkgmLPiZ7O32QIIHCM9MKueIWZagGPth0ve5SdJuLFZCOdDuNvktGlah5RJwAcROYn8Q+kJSIBHVBTz6W5waEye9eWOEW6NFauy56am0ZbYC2rTtwZ8Cl2ClYMU8lCelWw76Stpcp4gK+jcBKxUh74mCeT/J7xK/fXTY4OlXGau276UxtyOvjIApvqHewBV1qEW1hT0igglGebDo91a6TLsBpeTxfj9YpoJn/edZNRdKUkpJQHPnzFOKOVGX/hRe2NHNJPb1AyLKWPpfW5vWlOJmJMVRug8Kj7A0Ly1EvqccGplVD1kEDYL5Tf4RwlM8PC0zYyUaMO+iN4cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k8++KIih1cNOXboO73DsoMCpdFTxULAS/6BNtaTPLX4=;
 b=BeCLu4Yip0VBrX2/cmsOVZNd4XBztA19Dr82xX4jKxMSgBMdYfkMzSdwhTyW1+USa5WN/hQ73ICR2qheVTOAoKYfKLuqMmQXHnW9TJAqyI47lGnxHslOmNtx2+GZWcaDIPNrglDcWzWNl+WxIHV10gouXo+tNbWQUoF2Co/1d9A+/5eI/dob6kHO1Wy5BL7hKCYtDB9rSB6vsLrRX+OESyfm19N7O4alPN6hTipZG2quZ6mjzHsz2VXAvMrdnCtRD5WnHQFlN0Ndd/cUufKZMOgWYVfcs9GKBv3srnhv8uCy1GXlUEyTdz0TGdUmp4L1U2vGgewsWmoPx5aYmznieA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k8++KIih1cNOXboO73DsoMCpdFTxULAS/6BNtaTPLX4=;
 b=woQ2CW3cs+hW/3fAHKd0m2ByDNgtPyFoiU5jHo3eqqsWanWky37HSuYacmZyfm5F7SIKiROx6CIZzdLUurwi1vcUlpYlb7krOU/Zn2y5sOwiNQfp1GZN633ttDHVJb9cSMoBvKhwI5AJkfhzOttqgdsX9Y/MI4EFGVWG14VL3JZKlqKyfSlzFNzacahfZrDUoezBsZijTolxA6l1eWTjvabCYOXpLVWJdw7/l9743dabNHw42w9VOn0LWKYQOQ/HpMsxn2OqEH4WJYuSuy9VvU3KvUp/mQFXViqsoACmM3pomFz87fIwpB1UlLWnVBREYeK4tjaZkqtvulgGfIp25A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 DS0PR03MB989665.namprd03.prod.outlook.com (2603:10b6:8:425::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 08:30:52 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 08:30:52 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com, stable@dpdk.org,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 1/2] eal/linux: merge first pair of VFIO user DMA maps
Date: Tue, 29 Dec 2026 14:00:42 +0530
Message-Id: <20261229083043.227694-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0007.apcprd06.prod.outlook.com
 (2603:1096:4:186::9) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|DS0PR03MB989665:EE_
X-MS-Office365-Filtering-Correlation-Id: d11d6a12-fb37-4cea-91a7-08df65860c81
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|11063799006|56012099006|18002099003|55112099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: QwZI1OQZtlgD1VthyXLO28q/3Ku/JmEjZoicn0vNgvdhgLpoIfsxyPifuBnt03sTQqFIyXsLrGceuI8QOrBnkYEioUgqX04bL2IGo/O/fByEHXDhg7m/kHSa7FxnWah7eJdIw/95l/xX0YfYV5JwbW+VXJpCA8FKsDXr+Nqk5o+g1DfW1+mFURoTDvptraUvcWQa+12+QJ1yU/Te8OkfMtIVSgel6pSDBT45T4JvWKzgezInmk6VK7eUMO/965eYvz34PxyrGki+oapK4EUliv1TSzBE9LGl9JI1APV3spRkxILfueqvVVaDlTbT515AMfMK+MFHOWCZw9E5ikVPiZd7cnXHzhR4QOUXihcEt5XvDOuLlpp/FwGmqnbycRRjWL++3sZinMWtxfn+382yU4us4/1yStIADfk1lwXV99fojwkVB+Oame0MlJmYL1WJ83x7aaE0w8OQyWz819Xy/zWfucuL3zyNids+C6DMwZKnF4nbSt2jFGShpAtxbn4iaLiHptd1eAt6VxsnRUCxHgHb0+LEfB4PC6KLQAWwEPSGyi/AyMwec+JzBRtabWy9FfT3Pm7GHW4LC+oWlPpLqaGpg9LC7XFtFf6mcQYYftKTHe3mnivIccJvccuBLQFdHg+YJ2EUY98ZDVIwp1Ang9glt+dum2AUTIar9KcL6Ow=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(18002099003)(55112099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UM9pIVReh0O+DF587+QLBI7kc6fkG4mqzojSnUDzDfHYYeFVVjXVV+xtkxQl?=
 =?us-ascii?Q?Mw8Wq0wmclpM1XK2rwBwYEL7m8cLkcsiks/yDH/RwzkT/4Q7jtkNPqJAIoWM?=
 =?us-ascii?Q?mHu5AdnSBRMM0+YtadCqs1u7z8TcAZmzmZtFGxHHi9IQNPStO14HuvP1X8HL?=
 =?us-ascii?Q?+u7fphiFlgQmzwhX7hoTpdmukATnBZikFfddxr4PQmbmHTMqrBbAzzeFeI+M?=
 =?us-ascii?Q?TYwK59dotP5Td2Lky2q8Ypc3TezNU7ABx9jGHTjGkyX/uk+cBGNxCllA2mLL?=
 =?us-ascii?Q?9pksJnDQrQzqrYgQvZGOCYF9k9PGMi7PvyxRzzb/Gqo98x3zKwpsA+1DJZ+p?=
 =?us-ascii?Q?eUUyIfoMFtMmrnAi0/alzcl7UIwDnzMK7biSiCEiCxWur2Dhwo26yYFPx5Ss?=
 =?us-ascii?Q?7tkx2PYZs8b0h5I87kthaU23WsLYAIHoo0CUTiR9qusNeAoKHpBfompAMFRU?=
 =?us-ascii?Q?cSUlMWaLU2amxlLh3pIj+Akd8eGQDKGwGnR3UbflJF7DYikixO2jz6F6BZpc?=
 =?us-ascii?Q?br+iWBaqjYUtS+9S1J6TJE3mXQ9y9PobyTBdh4LQ9Z6dNRvXbn0f9mnEA+di?=
 =?us-ascii?Q?5Y4+s4QfTsE8R7Y27S0a67bdMNLYzdKotUgTWpucRI9XPXSZjeLa2ErNfupj?=
 =?us-ascii?Q?/0kiTcZKu6qUSNfKEowrT6p57PkYIcCr0c510oz82R3Guv/QMMQKZveuXOSV?=
 =?us-ascii?Q?aUEAYFK/0mwqoDbrFMSpLS3VWoLdvQ5bHnkd/eQjRtHuNFKM/EtwCchdn42U?=
 =?us-ascii?Q?qPZaHJkNCBEy7egm/7ALjk7qw38UcZe4i1rvXzWLAI+IpeOb6GsYzYj6112h?=
 =?us-ascii?Q?auH2xV4husnT6hl6ty3+s5UzB37dFPxOxdN59k+WEWZ8UHb5cgU4NXLEvxnd?=
 =?us-ascii?Q?xDLpitB7yE4s05vM4V4ILY8JgDD6FafmdBPsD3/QI1FAeSpwfcScZb2hCb0P?=
 =?us-ascii?Q?YjLqgMsAxWfJX9i5yQwjyO5vKHwa9ABpmeOWJAS32k0KHpEL0XpzWWkiNXNE?=
 =?us-ascii?Q?G8dB1G704Oo7HLhnr/2LTVqqjebN9QHDzMW5iHQXPu6d4pDcYPZ8Sgs+tPSM?=
 =?us-ascii?Q?C3dhO62CyF30HuYAF7eF6ES9D5eiQpK+CGV9uOL0c9fmvSWMd8MfLN13OZKg?=
 =?us-ascii?Q?rsCa56316qw2KoZiLe1CDbJZ5DF78vKakbAIKcyqgyB3MyHhM8nWBk/ybN6H?=
 =?us-ascii?Q?fi2oVzI/0cB5ukKXXDI6IwvTn7qROqBYHsxwoCIjWB0giOK2csT9ExMnXwQJ?=
 =?us-ascii?Q?PCDVvEJ+x9au6E8pO1Iq3g0frHrnmIZPVimeRwZhXr4Nnb3xigjKcUmdjL2C?=
 =?us-ascii?Q?L1lRvC6kdQjvNbFYYSwZTjFUpLn2EyYIR68hvLINAbTGJ4e2KNf5jXbGXSoa?=
 =?us-ascii?Q?QMdZmccJkShgc+GS8WW3zf+uVLAKPRRP4qD7HA9RsK94Azw+WLiXfhPpYRLo?=
 =?us-ascii?Q?5uyYWgU96SEzFVe3k/aPWGnu3p01mHHrXIjbIuYd2nZrmaKBi1aqI2S6W8uk?=
 =?us-ascii?Q?A8rcbMLlXuizx26OlKPbZ9XwUmsyQ1cnLChOqSGrwax/GvmOPA7OMus4tpCe?=
 =?us-ascii?Q?41Yy5unq3/G92HMRzjo2c38OVTbgFB7hRXm2Y5qKpkHB7oSmN3tdiqyOEKPu?=
 =?us-ascii?Q?UxFRTO6dnP+xVdcvxD7VyyI/76JaHz9mmV2cVPlc85whkWRDCUhpvHbmyXNc?=
 =?us-ascii?Q?hueDdDWpIRCR/nsAPba5LTXej0OdRRrRZipfQDryl3oJB5LOVFWfm+LVAyM4?=
 =?us-ascii?Q?102PwlphAQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d11d6a12-fb37-4cea-91a7-08df65860c81
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:30:52.3757 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gMrANloFOpDVixl0mGHDh8DZEXEPyaAD+oRfO/vjGx7nepOeLhY4NyoUh5X6beBWfK7A0cWIyxtYtPDYsf5en/epiDEZ7UyjiegIs2Sq6N0=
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

When compact_user_maps() was converted to an unsigned loop counter,
the loop condition became i != 0 starting at RTE_DIM(maps) - 2, so
index 0 is never visited and maps[0] and maps[1] are never merged.

Iterate i from RTE_DIM(maps) - 1 down to 1 and compare maps[i - 1]
with maps[i] so the first pair is merged as well.

Fixes: 48c503fb7f93 ("eal/linux: remove more internal VFIO macros")
Cc: stable@dpdk.org

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/eal/linux/eal_vfio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/eal/linux/eal_vfio.c b/lib/eal/linux/eal_vfio.c
index fdf500cd5b..d208d7cf56 100644
--- a/lib/eal/linux/eal_vfio.c
+++ b/lib/eal/linux/eal_vfio.c
@@ -351,11 +351,11 @@ compact_user_maps(struct vfio_user_mem_maps *user_mem_maps)
 		user_mem_map_cmp);
 
 	/* we'll go over the list backwards when merging */
-	for (i = RTE_DIM(user_mem_maps->maps) - 2; i != 0; i--) {
+	for (i = RTE_DIM(user_mem_maps->maps) - 1; i != 0; i--) {
 		struct vfio_user_mem_map *l, *r;
 
-		l = &user_mem_maps->maps[i];
-		r = &user_mem_maps->maps[i + 1];
+		l = &user_mem_maps->maps[i - 1];
+		r = &user_mem_maps->maps[i];
 
 		if (is_null_map(l) || is_null_map(r))
 			continue;
-- 
2.43.0

