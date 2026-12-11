Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14921606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TJqFldmD
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 158994275C;
	Fri, 11 Dec 2026 14:51:49 +0100 (CET)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010036.outbound.protection.outlook.com [52.101.85.36])
 by mails.dpdk.org (Postfix) with ESMTPS id 0BA39411F3;
 Fri, 11 Dec 2026 14:51:48 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xx/4hR7EAaRI8IxvImnDiRNBPMtH3e3OaMtx7YZOOLF0sqR8FmXxqE5+3sZ8e7oNoYSoJaUGq4cQGoFa0FEn+m8iUkBb6Iv2DvohQaTWMPACkwRMTmRrBbfMvPbIR6tlMIxNq4PpsWC5BUpFkAdglOAqt3J2NumTwRs4KqqLyFLMC++bndldTPvhJYVVrcRvLUMISkbwoA7hPJq/ddxIJ7cKcPLQPS/8rUtTGPw6pu2gPoCc+QmQvmMea6CVht0NHHl3i5JZEBwCQPaPxMD2YztDLBwVb32KavRjSpa2eP7jg7LelZshhHgXEzWc0mNbsGrfakrNhh6V0V5BT5TTFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GJQKXDPOZtID5wKMTe5Zbu8TSOwCBKDKk45jKo8vwgg=;
 b=dlyPSwAIv8uoS3sZSoLIdA1boH5McNpz4ODGs1fsj4ylsIK2MEizvlPFe+DTR86VfsjKWxJYQtzOeRdIKwfXJ5PCGzs+w6wSMJpBJnxuYjbSqzqQj5q0VpHFZEarmXsYsHdq5mFZHbcPfVVhnwzIAlH/z1Cs+6JuV+swGVpHl+o7omueK3CosptUChXQVkYNpXx29IoJYnbj0yf2kGdkaYTlDQctRJXMh7Vt2qhwGfKnsPSSeBHmUcsLJpaoPzVXhqWAZn4tCMKdoxlfNuUal8+Va1UUv6BimU+Z2W3MMKSLa/yWc2qsoJtzAA/N/GLc1Za2+NuSSaFi/ElXas8OdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=monjalon.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GJQKXDPOZtID5wKMTe5Zbu8TSOwCBKDKk45jKo8vwgg=;
 b=TJqFldmDuog+s/Mggtq0bDGVnH+cAoN/8OOQkR0unK7dK3A/k3itadJ8uI7C86TNXK6vSJNtXcwuyoB3t7YCditLSG/Hn0NQ+dzKtAmyiRgxY8tNZ6j8AnJBHdeNDoEGlXwQzpZeaANckthgb16vTFSef0DicEmioErCmsPLNJII/JBrHML/lubrHrHZfTKf/lH1K7HXdLC9H/VpKTzB8rbDbCTf+v2Wt0YAXH3UWM5OUmRV376uw/OdaurCaQFSGJIzHPre62Y96dM+YiJYe+Lg3oBFj506GUownAjpurn6Z3YfkbDBVao4wT9zNS8OWMASjkkUKyL2mrO6IrthuA==
Received: from MW4PR03CA0185.namprd03.prod.outlook.com (2603:10b6:303:b8::10)
 by PH0PR12MB8126.namprd12.prod.outlook.com (2603:10b6:510:299::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:51:41 +0000
Received: from MWH0EPF000D8950.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::5b) by MW4PR03CA0185.outlook.office365.com
 (2603:10b6:303:b8::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:51:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MWH0EPF000D8950.mail.protection.outlook.com (10.167.249.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:51:41 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:20 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 05:51:18 -0800
From: Dariusz Sosnowski <dsosnowski@nvidia.com>
To: Thomas Monjalon <thomas@monjalon.net>, Andrew Rybchenko
 <andrew.rybchenko@oktetlabs.ru>
CC: <dev@dpdk.org>, <stable@dpdk.org>
Subject: [RFC 2/8] ethdev: fix port iteration with driver layer
Date: Fri, 11 Dec 2026 14:50:50 +0100
Message-ID: <20261211135056.2698688-3-dsosnowski@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135056.2698688-1-dsosnowski@nvidia.com>
References: <20261211135056.2698688-1-dsosnowski@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8950:EE_|PH0PR12MB8126:EE_
X-MS-Office365-Filtering-Correlation-Id: be31d285-c592-4603-156b-08df578de2b9
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: vMc7/AXalwE137oUjO7iqAHk5fxrGmxZgkG7Y2r5yYzNuPSYdfjP1kwBJCs9ZgSHn0Dt4JileSK4iz3URflm1CFEMYNb+7GFmZPb27gAfhvicHu5vSoqAyFVHfoi3GHXp1ZenITow6MgMRhCMbjixTeMJaNtmtU3Cfzok9VUSeqz9PlQssQXiYQjZvmlXJ+rT4WYfCvqHpGoel9S1XO8fC5WpQHNiCH4GzruuGkawQq7dE0+f1h2YlJuX0D5GDgGVWDHzjki4nA6VDneCkeX9fgxCA1gsIyBXpto4I1+FoWAxUCWkSmrhffae+Hx+/Tq9batNBeEnEyw3hNcpzIMTkIdwHjbYly4JDwgEyu/dBzn9aNkH1q8WH2bkW148CDm1ag36oUIP8hI4A4subwNzGtyC0C91cPPJ+b+AH0dRp/ate7gUKtGsYRdvOAWYgaD+USMg+mj5GQ4C5wO9Is47/TkhoyvdUwTeh+EHBIRsxBUEq6zeVQrByZjsT2kZEDSrUjT59oBlO4GoAg4khcZ3MQg/Lyg2ZGf+zUfXXlG/n8GdKMvnuX+VafYv1ls+M6GxNXbcyuasVwwgJP0iK09KCGZ1tTe+YP9875kTdVIdaJ2JELPLv/Z8zO7wis92TN9vSpIpHLS9YYjjhJRCue26MrDkD1oADtsIjcRqZlmT282qAkYe6BR4952limqB0oJTqSbr5snaRpGxoorZdkhyA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XSC5XTiJY0OSUEqmyUTz4tt8KRNZVbN07SigeQ9ozOydWqKZwIiZW/TCbEB5Un4nlDS326usM8VizPgxMKqBVfbHXPupUSn12aBIanLoECZxBMfJC2rsfHZ7KXR8QR/id9poOFeldjEnKYk6cRufPTQrzLaR1x8l0RZ/ouNdywbBk7D5bWxnBUXsHI2RFDBuD/Pq/N26qYpaMW7/uQ4Q8yg4PakkLWPP83nbhbqVuYGDURphFW933u6cXQrSs/COYndTs7KkuaxnzTO4SNHIW4NaG0oqToAMziZ9AJ1PTESRHUoxYEgQ1N3aKSMRHvkYySCgVge1VSxYhtzGOcbwHkNvP4mGSQ1xxipYdN+Ts4GxYyRUMfkNRv9TmhX5093pUPPFhV9DpdfGcit2rj70FrJMfaCXQnHe3v6hMaOTwtosBjj9zzBs7y8DFbrFNSV5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:51:41.4639 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be31d285-c592-4603-156b-08df578de2b9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8950.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8126
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a pure class filter, like "class=eth,mac=X/driver=Y,args",
rte_eth_iterator_init() passes the whole string after "class=eth,"
to the class iterator.
The driver layer is then parsed as class arguments,
so no port is found.

Copy the class arguments up to the next layer.

Fixes: 8b9ea3b3cab2 ("ethdev: allow iterating with pure class filter")
Cc: stable@dpdk.org

Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 lib/ethdev/rte_ethdev.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 13c82a2783..21a87379cb 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -210,7 +210,17 @@ rte_eth_iterator_init(struct rte_dev_iterator *iter, const char *devargs_str)
 #define iter_anybus_str "class=eth,"
 	if (strncmp(devargs_str, iter_anybus_str,
 			strlen(iter_anybus_str)) == 0) {
-		iter->cls_str = devargs_str + strlen(iter_anybus_str);
+		const char *cls_args = devargs_str + strlen(iter_anybus_str);
+
+		/* Keep only the class layer. */
+		str_size = strcspn(cls_args, "/") + 1;
+		cls_str = malloc(str_size);
+		if (cls_str == NULL) {
+			ret = -ENOMEM;
+			goto error;
+		}
+		strlcpy(cls_str, cls_args, str_size);
+		iter->cls_str = cls_str;
 		goto end;
 	}
 
@@ -282,6 +292,7 @@ rte_eth_iterator_init(struct rte_dev_iterator *iter, const char *devargs_str)
 	rte_devargs_reset(&devargs);
 	free(bus_str);
 	free(cls_str);
+	iter->cls_str = NULL;
 	return ret;
 }
 
@@ -335,8 +346,8 @@ rte_eth_iterator_cleanup(struct rte_dev_iterator *iter)
 		return;
 	}
 
-	if (iter->bus_str == NULL)
-		return; /* nothing to free in pure class filter */
+	if (iter->bus_str == NULL && iter->cls_str == NULL)
+		return; /* nothing to free */
 
 	rte_eth_trace_iterator_cleanup(iter);
 
-- 
2.43.0

