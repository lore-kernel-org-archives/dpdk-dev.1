Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4EA606A683
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 07:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iD/RVW03
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F2555401F4;
	Thu, 31 Dec 2026 08:49:34 +0100 (CET)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012047.outbound.protection.outlook.com
 [40.93.195.47])
 by mails.dpdk.org (Postfix) with ESMTPS id DF028401F3;
 Thu, 31 Dec 2026 08:49:32 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GxMkhtgGOWtG4AkSz17O32AcNsmaQByAR8VY9l15EGLaMcN5eBxVDG2J0klNmRk+1NOysGtubLKYK3M0VbafPXJqtuJIKgOfB3PxyuZqcUAEoOr9EifGq9OXY5L9QJBh+aVFoeRACOfV6RC8yOhjykZV5owgQ/bOdunnXCktyH5mGMk96N+XpJxhfYPo2ZW+mDKXsBUqLjq5Y04hqmMT/Bvb9dcMkmv+j2jbCV32kTUXNKSDKpUqTRDRKakNIzYkmByC8ftPYXG2Gg+ZS5dJNKUHvM6/ggTBZwgQXa26TN9ywwwCX1dFPfnD0HxXJRrkbO3w5USUTBBxBWcaDJ5jFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PrzZlJdhjwDfsJqiTPIzqaJ5v/gQ1XIEvvpTSTufYWM=;
 b=hzzKVDke+looLZPbk/Tlawyji9/U3h5Vw7IIzE00dhuMnmOOj1JQL2Vq3p/a1VkA3ol3EzsxGAsYCruQRTFsYeK0EKpw2MDtN3vI7lRUqxBDFHOaIPAcyHbEk+D/c592Fhln1q5nhXSOJbybr64QIvwpPIKgPVeczOyUXDwYBMNR7W9uhQL9q1LpdLwqdf0AKqCMRTlyl8oqnMCH2E6LqSd20U2PQxDBHxyTxpksiHRcrPnKXYqkC0FSf2JIcETY/jF21xIYhlcCQ/42l1JM6eki5a2UavC+xKGx7dzD+eU3MxpSVTTTczmWQ28+/ayRlMYyd/Boq5OzwqTGGhi5gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=dpdk.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PrzZlJdhjwDfsJqiTPIzqaJ5v/gQ1XIEvvpTSTufYWM=;
 b=iD/RVW03kbZqRv354ct+6Q5GrvNYs6qHUM6+KWl4YqPOwDWNgJMwNb/5D9nnc0QDIhgUtIqSSgv4jpxOnSpa5tRbXIHJSPIPu8icoyhEvcc4EkZAEKNQIGvPojYOrgYhGwXhWgcDbjKRInNKP7qjAJ3tCyXOytNMc6z8FzV9HpRMNOPhmuhRoYbRP9E9wOcPjv2OJOnh1L7Nvn5NvzSXBf7M3Rikxhkp3/PAO95ENg8caLYOXDQwPfZx14xUrWoBAwC2TRLsIOXKk/UeUp1xYJOJLXi38z45k5N9TLx+KtUMTA7nHlHFcnIjdw52uqHut7dLszq73j2hpcgdaGliLw==
Received: from DS1P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:44c::11) by
 DM3PR12MB9288.namprd12.prod.outlook.com (2603:10b6:0:4a::18) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Thu, 31 Dec 2026 07:49:27 +0000
Received: from CY8PEPF0000005C.namprd21.prod.outlook.com
 (2603:10b6:8:44c:cafe::6d) by DS1P220CA0025.outlook.office365.com
 (2603:10b6:8:44c::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend
 Transport; Thu, 31 Dec 2026 07:49:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY8PEPF0000005C.mail.protection.outlook.com (10.167.247.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Thu, 31 Dec 2026 07:49:26 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 23:49:13 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 23:49:11 -0800
From: Bing Zhao <bingz@nvidia.com>
To: <dev@dpdk.org>
CC: <thomas@monjalon.net>, <david.marchand@redhat.com>,
 <scott.k.mitch1@gmail.com>, <stable@dpdk.org>
Subject: [PATCH] eal: restore GCC 11 pointer arithmetic macros
Date: Thu, 31 Dec 2026 09:48:59 +0200
Message-ID: <20261231074859.97159-1-bingz@nvidia.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005C:EE_|DM3PR12MB9288:EE_
X-MS-Office365-Filtering-Correlation-Id: c4d5f56e-1ffb-4b51-a175-08df67129813
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|261223233116899003|23010399003|1800799024|376014|56012099006|5023799004|11063799006|261009223027099003|3023799007|18002099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Ejyio8RZ6FvCImsEWwammpYD75BJUQ/z6nlU4FyeV7dLn4P7wb7ZG5qLyQPgkjUBQ03ZRMEJOLyawD0gyKBfaRED4kOXmZa2yvgRljteBY8QtALb4wIa4e2cRCdmS912UC0tLUM1w80L2iAhX+CJr5LDV9aRN4PTcBvc0Xxly9tOhmgwZYUWBkcKqhpMRn5KhS/ZuQ8JOBmiEaRirgS0sE2e5buV3T4tkK/4zEx6vhV32x7BS1/gZM6Az+6UswS5pz1D/3cMzdADK0zNEvrZuXt1bbCMuh9vSVScty7SCmFDSSbY0gamSGzpi53ZXTtl6wQ94Z2qVTNKFP/UqVUDNZifHtmzwh8nu04cQI08iG7a50B1dPb0HXXyuGcVXDTd6xpiVcHowo9z33DAxhodoe7+xYacS7PGZlu/iM67U7PFQXZ0WQUAOd4WlBzCds6f49yCbyyh6HQeXHwUbgY1SvzxIPLNPV7EOnDdMmB1m3lfQXo3Iz53D4EFEAUJ+rK0M26V+6b40dRnoI17yqz7+O4jlY/6OCfb2n7cEdU8KjycsLg0QzkguhqLH+r4928JHNxenRhj7z3ddU2XhCu+cuMP9VnRfXh4uCIQsMWi0782HT+MXJOoCDHqNt5xpGqDCSJVNnBpYwx7aNPPKb8qr84UDpuZn1EiNx9iLiutx6MyOb4wOtGGzr04yqbRirgWYWOe+UX6pWtSVTe42DVndw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(261223233116899003)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(11063799006)(261009223027099003)(3023799007)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CkfOB9F9Pj5S3vLVhLt3rLh79NfC3hj8AFGzs81YEx8gkzxTJnGEf0ZPnDLhBVthf1n3pZ93c2zATQjAlpemSU9pWhOzRCUWiSkAqtSl5Oi6F+Y4K3Pq3T2MVAjo43YQvgGECsItVNuphvlPifn51h3l93iQTohrZsDRU9fI06U7s4wVj34vd1gViIoXT30NSFdvqUgrhJZpdLd4n//f+Jf/T62lMMQY+P3uf3nfL5atU4ost/Q8bIKFmWd3hfv58QQ4upzeOSdpDUO/eTvfb7tLShQVzWR20fY6WSXjgwgAf04pT/eppjrg3hw62m/kirDngTSyOfKOXz1wxK/5GR4B+Ryd7nItnu8rYPz9JZ+60YG+WAmQir8WzznjHKdEPCi0zO4JVIgXrWX3L7tmBRw6G/7/tI2e4UYUsBRoILg53WV9AmNKxNm2/g+Wtwhv
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:49:26.7557 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4d5f56e-1ffb-4b51-a175-08df67129813
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9288
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GCC 11 rejects the current pointer arithmetic macros after preprocessing
because their _Pragma expansions become #pragma directives inside nested
statement expressions. Restore the pre-47cdad82a14e uintptr_t
implementations for GCC 11 only. GCC 12 and later, Clang, and MSVC keep
the unmodified upstream implementations.

Fixes: 47cdad82a14e ("eal: improve pointer add/sub/align macros")
Cc: stable@dpdk.org

Signed-off-by: Bing Zhao <bingz@nvidia.com>
---
 lib/eal/include/rte_common.h | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/lib/eal/include/rte_common.h b/lib/eal/include/rte_common.h
index fed373f412..329dd9a13a 100644
--- a/lib/eal/include/rte_common.h
+++ b/lib/eal/include/rte_common.h
@@ -624,7 +624,9 @@ static void __attribute__((destructor(RTE_PRIO(prio)), used)) func(void)
  *   which is important when doing byte-offset arithmetic
  *   that may cross struct boundaries or result in unaligned pointers.
  */
-#if defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
+#if defined(RTE_CC_GCC) && GCC_VERSION < 120000
+#define RTE_PTR_ADD(ptr, x) ((void *)((uintptr_t)(ptr) + (x)))
+#elif defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
 #define RTE_PTR_ADD(ptr, x) \
 (__extension__ ({ \
 	/* (1) Force array decay and ensure single evaluation */ \
@@ -659,7 +661,9 @@ static void __attribute__((destructor(RTE_PRIO(prio)), used)) func(void)
  *   which is important when doing byte-offset arithmetic
  *   that may cross struct boundaries or result in unaligned pointers.
  */
-#if defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
+#if defined(RTE_CC_GCC) && GCC_VERSION < 120000
+#define RTE_PTR_SUB(ptr, x) ((void *)((uintptr_t)(ptr) - (x)))
+#elif defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
 #define RTE_PTR_SUB(ptr, x) \
 (__extension__ ({ \
 	/* (1) Force array decay and ensure single evaluation */ \
@@ -739,7 +743,10 @@ static void __attribute__((destructor(RTE_PRIO(prio)), used)) func(void)
  *   Since alignment operations guarantee proper alignment,
  *   the return type matches the input type.
  */
-#if defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
+#if defined(RTE_CC_GCC) && GCC_VERSION < 120000
+#define RTE_PTR_ALIGN_FLOOR(ptr, align) \
+	((typeof(ptr))RTE_ALIGN_FLOOR((uintptr_t)(ptr), align))
+#elif defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
 #define RTE_PTR_ALIGN_FLOOR(ptr, align) \
 (__extension__ ({ \
 	/* (1) Force array decay and ensure single evaluation */ \
@@ -785,7 +792,10 @@ static void __attribute__((destructor(RTE_PRIO(prio)), used)) func(void)
  *   Since alignment operations guarantee proper alignment,
  *   the return type matches the input type.
  */
-#if defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
+#if defined(RTE_CC_GCC) && GCC_VERSION < 120000
+#define RTE_PTR_ALIGN_CEIL(ptr, align) \
+	RTE_PTR_ALIGN_FLOOR((typeof(ptr))RTE_PTR_ADD(ptr, (align) - 1), align)
+#elif defined(RTE_CC_GCC) || defined(RTE_CC_CLANG)
 #define RTE_PTR_ALIGN_CEIL(ptr, align) \
 (__extension__ ({ \
 	/* (1) Force array decay and ensure single evaluation */ \
-- 
2.34.1

