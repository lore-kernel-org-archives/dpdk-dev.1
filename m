Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD5F606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=OgBCwhgl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 91D0D40698;
	Mon, 30 Nov 2026 09:32:16 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013028.outbound.protection.outlook.com
 [40.93.201.28]) by mails.dpdk.org (Postfix) with ESMTPS id 92C404068E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:15 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pRqfgazGg2y2NnYQ7PdcUTIyjVRswj0ydJWb7Q45N1MiqkX1hG6bGONbYFSvaZvHhYYiXTpnEWPyEFk0kC/daPn44h+6c1eAoOcFi5xPIGvyd31jhMEVgXup8acQ6MwMte2SgE3GACTY7wWAsKLTyqtMtBAD1H7jyqNf03TWOL6hiVTZ2Zli0kL9kmw0T4LpbTL73vsVpz5EMlk98XpeDw++LMUDrz4Yu2lhUuYtGBZMHtE2ex4Ru/ls4CjqO1hcAZBYG662FV5p5gN6w5zxOLj3r/RZ16RIQ49TaRNJcXZFjTnLs4pzNup8yCcsHoiiGdIj7V40ymRDZXhXtkhJtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XoErgOadJWzpOiklN7iUd/Ooy9q1qmhWiZOmTUAlwcI=;
 b=ryUsMZVSEytHddUH1ZDX0MY61elAV790eF1WeQB+rm29SMjbPNosS9eLM+hd/dK/V0peWASMpQxuzIyhyaVdumLl1FzcGbZnKC3GXMb8XnNm31+sQgMQiVNnHdY7xFNk0nw8yZ44fnxxyJ5vgQ2YfKJGBecI1KKzs+M94sFADa+u8UoTD/pXh3HL2DzGDLES1shbT0Vn3Mf2wMUb+57lq77stFpTp8/AA1LgAFWPivkLy1Idvpa56S+V/xn8M7NVdQIQDqqUKyLiVp3VSoKhnK4j2aKXu93IupsoHK5Bhtpt/VZwezLgIwWLyqZO2PezyuMCVsigW6kwOrc+HvUVRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XoErgOadJWzpOiklN7iUd/Ooy9q1qmhWiZOmTUAlwcI=;
 b=OgBCwhglR2MjjJ1VXVYGMuQ0QlxhEsRAfE/c32xZuaK2jeeWhv40wh9Yj2Vci92d711O8C0tL9+aN7+IQESuFD7CjUmhGD8ni7lV+Es6LfghgPhvs9e2wukkKy1b/Fm02MsAZJa8EjWvPvrR4QQ5MwWjIcDzRSirxQ99JnNOvIkzUvLJ16SJSuqgvMFrqBJ4WvjeakQ2Y7W40wlo3NVa9MD/5uc1ol/Hh/wdb75Q9Wz2yMrv6+1k6fDnKBwxysY9zgIEI9+5ncvSCPGSH6u5VcUg1SFpfZLGIqWQqrjWyzTaz5uOXi9KlfCNDwj2NPK7Wq3cCGr3/UwXEmQAKr0u4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:13 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:13 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 06/12] net/nfp: fix minsize build
Date: Mon, 30 Nov 2026 14:01:37 +0530
Message-Id: <20261130083143.1629652-7-cheryl.bansal@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 78bd9bc1-15d1-4d1b-e6f5-08df4ebc6ead
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: ERz3Lic1cHtQAuPzyPR4PsBOfm2+NGEBc3zK3Uc8z0X6XRpUUdLXyIykxwtM9jBBgcE7+jM1LDR7QN8nPMaR3v9apaKoqPpsickD4qTXvGF+KU1i7YhF81z0huI8cCiZUD8XCBVtK3IzCm4+Hd4dAcw6uvjSrwvpKNA3objxoWtDQs6azZZgni1P7dXlLIEmbxvOdW2angH0bFpu3f1B3z4aFb64EaNqFCNp+hvUIqg13DuxVl17rZIuwgpluVerbhIOJ7+HS9OIpGxAGZloQU8iKhgn+8mt2DDhoHX3MXv1gCrLTzmslgl2xBz0mvnM0Tr1itFVK76p8WZAReJbx69ABYNKlD3wrNWLwkttDH1VJ/zMudg6ovLLWJsurqc7tS429k9Lj4G1T9bDkdGJ1Cv3Yc1SCpzezRFYEapyDYiSFhcPALdn6hOLWJf7H6G7871OnGG3oobyMC8c4zA4zJGqXhWNjb0hZc87sDK90AzU0l8sGNKekl03nrDnsrLdVsl4N5X27NAXokQxZv32pU/rJn7pcNbhqZMKKIhjXL6jaXy79mbQsDd9PW0jl6YnTcCNod2myev5i2lKqc+1Y02q5UIdtZr+rD8GSjsddJxMnt6wa+94snWUpq+KAqn146zO1MrFlMBSWM32qUBVvUHXl6hr3HOkx6tMUU0xeM0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DhN1IHJcLyzuHmaLZUyUs/TYw4Z9KggO+olRUvNDfOzR05wlOnrcALvlpNCW?=
 =?us-ascii?Q?tP2CFcONHFKvAyYvYNs65UcTkzlGo60ZmoshTC4zizO5vNmRv+k6CkF9h4D2?=
 =?us-ascii?Q?FaJpP7l9zyPGAWQ7qSHD+FM4gkpdi+msb5fRW4v3t+Hep8noRuCH1zQm8Q1Z?=
 =?us-ascii?Q?rEYCguSPKigtRO5abZj7Kb0m5gOhSVBAFgHPyG7Dzbqjkp9ZQQ1pzawUoDcA?=
 =?us-ascii?Q?Kzu+MBG+vMUgK+ws4XVix6vPAocd/8VWZq3ZlGOaDT3gtp+ESXjtfqbppMbq?=
 =?us-ascii?Q?BuMn4yOI2SJyvvC89ZG6DJYCwhdonI54UlumKb5cYQRUm0PV0QrobzukYWzd?=
 =?us-ascii?Q?pxuEfaBkPsvCeiS7RcKaSBS7FvVumxQnQoxIIByoLz9ndI+wdgPubyjjze7z?=
 =?us-ascii?Q?CehZt5dDczAy1lNx17hw1d+O+u00Q8Z5+3NZLXJTW5qTXRvW6cuqGYBeMRSh?=
 =?us-ascii?Q?Zei3opimM03mzkwr8+Y5I/B665ikhWJV01duL01IoKxoukeL5wSA3P00JWAp?=
 =?us-ascii?Q?OkLqqd+7JH4Z2yMXiWC7YX7dBXRii312L2KamyKQr+QTyWrum2hmqaSg/0m0?=
 =?us-ascii?Q?MlgQqEiNdjUkIP4Y1tPCaNQM8KGwMywkQp0E/JM3vJiDCtYseKiBBzbuPL/y?=
 =?us-ascii?Q?rYdAZRRKYQJYtYUjO+9Ky0OdlYqqKF5rVzvbsxVGMoZPKXbOLg8OVuteYGlA?=
 =?us-ascii?Q?G6Qo0tWcUtBP6T+Ahyrc1/QZhLRRCtt0SF/4pX3oN8xxNtleQykaHuhgiCFY?=
 =?us-ascii?Q?PndOqUu6rE3TBbL/TMBMlR4rT3JxXMLil4Svac24JvP+foIlZBnNG083KvxN?=
 =?us-ascii?Q?o0ocdxRfPiCaw4x+su/WtzHzSgNcqGWn0qN4PxqRbm3A62Y6JhHfe99+Y6wh?=
 =?us-ascii?Q?qkef9BPklLREImSDHxiPMCRxoYX7FvE3BHj5LEiCiSBDsJQ7ZImjNugclB1l?=
 =?us-ascii?Q?3m6HtUXbBe9W3gQQShI5M0jOVqXXbCCEaMsZNCX3mwByKCba9d6K+x7VjjVV?=
 =?us-ascii?Q?dADh0lqghOk93bDyHfOqL7wfh9HeUJo3Ac5kWAzMa7C8WqyhgOKiZmUrPBdI?=
 =?us-ascii?Q?XfR7coLEyzyAahhWVkpPcXxS7nRN6iGdWo76PgQ/JrZB1OZw8isFjQn4bXz+?=
 =?us-ascii?Q?MxjTrmfYDcU3TblpUeLiQxHwRv10n+TqwlgNym5j8O0M4Rd8aCpmTUvqTOTX?=
 =?us-ascii?Q?SO4oD+BO6TSAlPO5yx7yOq/eaMrqHa3093bAmbFp7XCm0XO3gSLl8w6IN3wW?=
 =?us-ascii?Q?uqHT5aWMnXslr8qkP1ZYBKmhpnCBOOYGjW9mwXOJ/Bz3JdNxBNG2Owwppjsc?=
 =?us-ascii?Q?PNegn57pfg//pQQZEuKnWBNX0sX9vpd9InuG63ABeqqI/4yvVZmSzjk7b3zZ?=
 =?us-ascii?Q?BQBivrTU6LUP8bfWXC3uRAYnxwjYnsTY17q3yPM1/mj99HPtxydEiRJ0zVXk?=
 =?us-ascii?Q?qULIkJFgeoX03cbYutpNWCmKuw1VQQxZq/4KYTPLItdPWQrAp0XCAiSMNxuk?=
 =?us-ascii?Q?SmrCyuGtiaaWoXXDlp7CyJTmPi8bEEy6PWXp5y/peusBVpWO5S3q9p8qlU5K?=
 =?us-ascii?Q?XBULF9AG/E3YW5vIcKbVoOApU0a9gHffi+w6HBxv/DI+eTlO+68boHRh9Ze9?=
 =?us-ascii?Q?Lj4Q4IBANzgBwskbieAtNS46XMZ2ktn85Epq5Fu0RGvrLJvjqEZADNFB3zm5?=
 =?us-ascii?Q?YgVo1pmHQtNICEuWA/gRvzD5PcXKg85X2Lfdrk+rwGv/kMUrg21LSpL8V60W?=
 =?us-ascii?Q?yLSKiaR0rQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78bd9bc1-15d1-4d1b-e6f5-08df4ebc6ead
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:13.2636 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eLlZYSeqLilErH3e0fjtKN/m1GOJEp3WqbyJblMb5Kwi/s93qpVKj5F7riQhRukBZY0/tEdubMvO18nl7WKYi5l8BSXIUX3XS1Lu3yLOkj4=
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

drivers/net/nfp/nfpcore/nfp_elf.c:920:35: error:
'sh_type' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because sh_type is only read
after a section was found in the loop.

The variable is initialized to allow compiling with "minsize" option.

Fixes: c82ca09c441c ("net/nfp: add ELF module")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/net/nfp/nfpcore/nfp_elf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/nfp/nfpcore/nfp_elf.c b/drivers/net/nfp/nfpcore/nfp_elf.c
index 522b025f92..549bb7a922 100644
--- a/drivers/net/nfp/nfpcore/nfp_elf.c
+++ b/drivers/net/nfp/nfpcore/nfp_elf.c
@@ -899,7 +899,7 @@ static int
 nfp_elf_read_first_symtab(struct nfp_elf *ectx)
 {
 	size_t idx;
-	uint32_t sh_type;
+	uint32_t sh_type = 0;
 	uint64_t sh_size;
 	struct nfp_elf_elf64_shdr *sec = NULL;
 
-- 
2.43.0

