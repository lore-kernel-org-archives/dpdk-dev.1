Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA62606A695
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 11:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=lGe+Xtpk
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0F619400D9;
	Mon, 14 Dec 2026 12:29:46 +0100 (CET)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012002.outbound.protection.outlook.com
 [40.107.200.2]) by mails.dpdk.org (Postfix) with ESMTPS id 8E158400D8
 for <dev@dpdk.org>; Mon, 14 Dec 2026 12:29:44 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tJgWh9wUVzBlOOF27Tzc6bUURfBuiOHHGtxOeonQ4TDado+Et9tfuVbgyTeXYvOYysdG4tMXFEl7/qc5hsff4oPe/yyyaXWXanSawGSp7MO6gTVO9jm0RD1BO4PRgBLj62qUD3k0bLZThdQT8RKqTARKrKJo95a1s5E6O+OVrZDBvXIE9kNg6lhSevhao2zgyGjKIzNafZWdd7lsHfHc955hgIUEQAYeDzzqY0epv+aieIECePbR1QJm3UYKqbr86kDLQIQ/K+RYUeS5ubo9E5B8mFSj+phz2S2JIBTbzGbjAd0kGc7FqsmTRGh+6OFMgNKVH7LlwyY4kPF6WJPlIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kCmE0rz8PGXutlrhr6byoO6y3HRQsVZ3itXbTF8AMVA=;
 b=ZaYhv57zAAe9gYIlkQMPRsr32K8HVMMPyeEXaDBVACS8gi3xrb5iCUgbKe/lTYA5DMlRdYYFKvu8ysV9drQdweKvCXKcHyGtB6k7etRZWx77ExTDTKRrUgDccGu5LIvKsA3/xlK7Rzq+HmioPKu+nNEPolzzPXLS4u4OslJbDGLo2IaxxNEFtTxdRP4/fZdl1JvPNJfNSfERz5/V+g6LoK5dZ4zpX7BsOw+N2YHkGS0//T43DkdangI3gcYLL+n/Hd3yrIxiGCOsiNJuqd6Dv70iTQoY/q3Ze89ziHAuAJ05P9urX4FJ21mAatqRj7O8wfgZ1aleWa6GtEjsustivg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kCmE0rz8PGXutlrhr6byoO6y3HRQsVZ3itXbTF8AMVA=;
 b=lGe+XtpkBE58fU/tGW4sYECqjxakZN9+3trlHoTSIIa5hH74FDKPRZ8CdA8XsN5JCpGj4k21F5myPQwF+WrAeiulAoVmVfB5NO5tHkx7d1YiGHjlnvtdnb/stWX8SEooCpQFVWAIFoD7xCNHeNj5d/OSjUP0S55zoRSuBNee08SmVwv/k2Zw3L/azPC5RA4K6yzGbisyxMOUYyhBQuyUpthT6tVk5jjYGo7ySIlHBB2tL9X7KwKVxaAC7+LB+blkvA3m8zC/zkqZDNOsEsKvymjgunhegeCsTDi5umXGXeVCqmpPJ6dMj2eJnEiB7WiR7DPXMHuLAvFVwXHSv/WLSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 MW5PR03MB7008.namprd03.prod.outlook.com (2603:10b6:303:1ab::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:29:39 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 11:29:38 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org,
	stephen@networkplumber.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] doc: add release note for rte_eal_init() errno values
Date: Mon, 14 Dec 2026 16:59:21 +0530
Message-Id: <20261214112921.2700303-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214061313.2579684-1-cheryl.bansal@altera.com>
References: <20261214061313.2579684-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0005.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::13) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|MW5PR03MB7008:EE_
X-MS-Office365-Filtering-Correlation-Id: 5edac886-dc48-4478-c5fa-08df59d589c3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|55112099003|22082099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Z55PSnrvlwIAK9xMeTttEjAw/GajeyXp00Qa4N62RVsE3u6qt762rY8scH7xEA4LfOd3hSGqzI8sgIMdHgVfzCikMWONf81VFZpzBSi/E4cDj5x2PJMrq8CQk5yt0tbSETVSGtflTtT5ml9cP+HlAkMeX10LR/A6ByziuMmKWRQQtsJYnOavHUEuawLfRkQiREQHbLaDcURNxdMsFYuz05EZm1OrRbj3h4khZyMPr6i1BUbdNvqHULIJNRbXDuadEhHK3/cKxoJaparrUMcCiOdTzan9ByKj1DkJPD5dtjLsa838Kuml5JV58xps/10jpUadDFFSz/DoDfzPR2U/sGcmAKYTLXHpC4PX/ymfAap19c1wyi2oBgloXLIl188LqN9F9cyEmyeyt0+BnvkAw2QLXfcUVAnGP7x8aqujpkpJFl6KGu6ta7ISK5nKWNYqY3X48jVv/k5iB5aoRaRrpq/Gall99AFSI/BmAUHJ52fs4WOSWLk/quVJOt4RCclnr5Xab6zAJmkGP+KbmiXD8NGv+dYde7y6VPjL3Zzdu1SYlAWZ1wjswkKxX0Hzyzpa3uXtO04Gm/dePgIkLOBBBuD+tFR5RURJ1PfFkQzLEVx2NI/QswAQpwQJO1R5hoiTWdLNK78982X+/sTCpqeKEaOmfkGC+Jh7jMTrxeMYeqM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(55112099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8bYl9S0Pa6GVyG87UdZ6x9QI3br5zzo/ZWX4ttHhXtZBVoUrtBWL233D3Pk9?=
 =?us-ascii?Q?21r8uudWjOQ5pkNkdcIStqtKeo2emPwORIxVL4gmQgcdo5HppqKHuCNLvEaB?=
 =?us-ascii?Q?NShrLuBzbXR2c/Vxk6qYH+L6e9AlaRea5xBd1K2RuLRMl3PTCDQTy8He1ecn?=
 =?us-ascii?Q?FGwIdg1b+SGDVirR3JOFrev/dKMu+cK9fzKFdvwc7G6rPShBOFKPBo0U6kjF?=
 =?us-ascii?Q?rcdTuZsA8GIobGbUj9pEOiLnlD9Jru37H4T8Zm6WMhEFfMX6snS1oJewuBaA?=
 =?us-ascii?Q?ZyoSagLjGN/fkQy8RTYbBDQyFQrCTVj/wmaRwMczM+L5WJsfFSvY7cFpuhnY?=
 =?us-ascii?Q?5duhkcCrkc/xov5hdoaD/G0iUhPri0ZvQrGHsW5YoQBAG4O46lKJZhNdC+ji?=
 =?us-ascii?Q?SYQ4JS8lnvzaw8TMz92chKUOJo7iHQSUwhy/l3qHEiN5rqJNLjL86s8iIdEG?=
 =?us-ascii?Q?0o+wY5HEX2YewM4WiFrLBsrA8tgQZ+V2ld4nPp+M9zdhzkq2md3n444jctQx?=
 =?us-ascii?Q?X5m4N8m9T7CMgfWUJM5Ny4vuiMLDvPAUzHVpT9LtcJoEofK/Mq2rmG1QbRZg?=
 =?us-ascii?Q?aLK9qDjC2flo2NazHVauAqmG+0Ytd0qRTcEbgTMoGxfTwjM9e6Qbln7Wszsh?=
 =?us-ascii?Q?uEIDj5Sq8GRx3UIOTcajVc/o59sNGhOHRxM9sZy4y+Z30eIFfHvsCjh1/H9B?=
 =?us-ascii?Q?TZaAVagiPlGlxMnwtfSlKthw44vbWSjISw1vsanB3fv+4ELlqTYIcs3+gY8v?=
 =?us-ascii?Q?UgBCNTdYb3GtVrlJh0P5l5cGM3mzxvhEHAfsfMpqcThswTSRg0NENwejwIRF?=
 =?us-ascii?Q?iskvEZbPJgT6F8f/1BwrTglMnX83SOoC3UzmutgUxuiXI8kL4Xj4ob+FQX/7?=
 =?us-ascii?Q?XS4G5gPhVvICd9ol1S2a8Wqsw3easb1z+TS9xh6BqhwlSjI0LdiFMWRqENac?=
 =?us-ascii?Q?TKJH2UKEGU3XXhPFoZEMH2VMH5/rfSNKDZMBEmyJjtUKYmgpjiFNU6UdHxxH?=
 =?us-ascii?Q?uRMfBugBY8IAlWm67W6hlXPJV/2Knq2X4QPfRpZ/2HgCHHGT2Ve88il7pNJM?=
 =?us-ascii?Q?txQtprhCF5Jim9U0NqONJl0fPTnFSjSVswmYSY/hv9RSN0XGu0J6l6DSzQ7Z?=
 =?us-ascii?Q?U5ZaGOehhmNvG+DDebfI+NO02bTetJh+lFWaXI8J+86guv1mhzXSKIJbN2+f?=
 =?us-ascii?Q?mcz2bT/AB96FSPIqUNb9Rz7AEExANEIoG3paR0o03AFoPa/DayN7CByiqzVO?=
 =?us-ascii?Q?dL2zRzWjE+3SezBx/oV25oDgO+su49m6xzg5C9KWQiiwjUiePk7lCl5keyGN?=
 =?us-ascii?Q?nxL2pSIkbpM8Img7+dkrqA/E0fm8LWlhXwnK0hfMfClLXHAUuOZtmU3jVU8E?=
 =?us-ascii?Q?/ii756Nq49KMAEsdn7KT6a1g6Z9DUW0kNng8D+hJexuA85HjYQvVoiJANXoi?=
 =?us-ascii?Q?kr5Pf/nFEtp86POOtJQnwNyFarW9HzufUfT+xLW0oFeV1YWzyuLsLAfteec6?=
 =?us-ascii?Q?VyeDbxm7HpxwZ9rPY8KRspA+bEmVWTb/ralsTDT8BhooyWsCnIa2T/HZ1zDM?=
 =?us-ascii?Q?D5XMyHtqdgyFB/xH0aJPLmJf447jTFMo1+lpqgBVqSkaxf2gNpGjzJ+jhy4A?=
 =?us-ascii?Q?FcYr8bcyApdwFb7U5lI5856k1EhB4avuJcaonz3v9wj+W+7txCyDyvxa7ejJ?=
 =?us-ascii?Q?m05KPAwnGhQAD/NG49rcJiJtr72nYEq20uic1JM7xRXrtGX6yY6mZdDqGkyt?=
 =?us-ascii?Q?kgWsRYNwAg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5edac886-dc48-4478-c5fa-08df59d589c3
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:29:38.9015 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fq7m7lCC3M23cpVPQqGn1fl3u5aRuGOz8XuSkpoGxP9NaRFmClcfmypOOWiEIZFhT8bZqV5PpsDtgtBuCskqNkrdOq36Ewb3kCE+WAT+9TU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR03MB7008
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_eal_init() now sets rte_errno for shared configuration, runtime
directory and, on FreeBSD, kqueue failures, and ENOTSUP and EPROTO
have new meanings for that function. Announce the change in the 27.03
release notes under API Changes.

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
This depends on the following patches, which set the rte_errno values
described here:
  - "eal: set errno when shared config init fails" (v3)
  - "eal: set errno when runtime directory cleanup fails" (v2)
  - "eal/freebsd: set errno when kqueue creation fails"

 doc/guides/rel_notes/release_27_03.rst | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..1d752f3a8a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -84,6 +84,11 @@ API Changes
    Also, make sure to start the actual text at the margin.
    =======================================================
 
+* eal: Set ``rte_errno`` when ``rte_eal_init()`` fails. Shared configuration
+  failures return ``EBUSY``, ``EADDRNOTAVAIL``, ``EPROTO`` or ``ENOTSUP``,
+  depending on the cause. Runtime directory cleanup and, on FreeBSD, kqueue
+  creation failures report the ``errno`` of the call that failed.
+
 
 ABI Changes
 -----------
-- 
2.43.0

