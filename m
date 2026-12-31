Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DD9606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=Vuaj/CUb
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E0D044028B;
	Thu, 31 Dec 2026 03:41:32 +0100 (CET)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023092.outbound.protection.outlook.com [52.101.127.92])
 by mails.dpdk.org (Postfix) with ESMTPS id 86A3D40232
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:41:30 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x28+tWK6za9om+qMjXYqPdtkIfVRhwkKN0gXF0J+VtMiWr0hVr3PdbN09e0xFWvTRo6NkcUJCJw2uZQPuiEQ/5TNbRLS8qeOy0Fnv9w8w1LXPlKmLi7WrhRZhWpKsx9xq6vXbgiAoe37ckuh+CWBtMs6FFLCkWrjxm2dcWXzxLKX1sQsgmslOv7sHaNcRyDF4GG3fR37J2vbUpsJlpLszJVL+A0dBF7Z8m+WruK2De1Vn+vMMqUSOI4ntYqrn6/8yQE6/+2m1I8pTy7JtsQ8lx88OB5/02Zc3/+Gcp37mC3KuTTdtqaTxmTRSaoLr5Ekw1DPn9fC01ukFFlFVgPVkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2TM3rXMgFcApX2lgYqZHi7aWONUGFNxvw8nf9LnERLw=;
 b=QhA4kS3nOF3AiEeUpfyf6c/WpJdJrJrbapaPqp9PconWSsziohw/BggbvrZzBHBN+lV6EejEV2vicenciUFpmTDGaYxd0Z297vYffFiCD4VggqtkLv2tCP1Y+s0iD9QciQiXFqaGEAGALLwB8gy8rztVSX2Vkb2vsaL2ePTY9jJYtoounrp45JnJBcgt7GkxLI9G0jaoIzHzWO2tLYrDTunxFjZ5A6VzxsYKY9ZUoU0uWCbo5NPj+B31TVjuNw8CunNfc/TkxpzUt7ycFb49uqHLNp444YIb0sDzOxhZ/7+xGrSliGLTaVJqnijErv0Ic+fQeHeeYfLtZ2LPJUTXog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2TM3rXMgFcApX2lgYqZHi7aWONUGFNxvw8nf9LnERLw=;
 b=Vuaj/CUb3q3Cw6zUImsQSY/M9czioZ33/ZycpfZOauMSTE+es4T88Os2iO7IZqCBBXX2nR0envFXuTf42QaitByeTK0AwgYY6qxvfTjssiah5QDhEgj26Qh1ezP4clktmYRKfvG0XI4NL2Yp0qJQzb34AV3121ktTd5DHjxBRP0pa1a4AA+R37KTU7UW4tPqy+CMxt3lHFVZZQsV6tcvyrF4HFIRcnMlGpjTYaYrZ5E/ZUOFS6KE0OACHNoWgfzg9YRnO3177ejV9wtNMZQ6okt8BCDyeHRbN2BUQ4GNB82Ll+SQC+2wF/e4KIvcD0RBqNaRD3w6B4D0utZzNZpXAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by OSNPR06MB121535.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:41:26 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:41:26 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 13/15] net/jmnd2: support RSS
Date: Thu, 31 Dec 2026 10:39:14 +0800
Message-ID: <20261231023917.245044-14-jayden.tian@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR01CA0088.apcprd01.prod.exchangelabs.com
 (2603:1096:990:55::17) To TY0PR06MB5305.apcprd06.prod.outlook.com
 (2603:1096:400:210::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|OSNPR06MB121535:EE_
X-MS-PublicTrafficType: Email
client-request-id: 76dca851-6839-40d8-a6c5-389af13ff4ae
request-id: 6375d74d-44eb-4a4c-37f6-08df66e790e8
X-MS-Office365-Filtering-Correlation-Id: 6375d74d-44eb-4a4c-37f6-08df66e790e8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|376014|52116014|23010399003|1800799024|56012099006|6133799003|3023799007|22082099003|18002099003|55112099003|261026121527099003|260925022911599003|260925021911599003|260925021311599003|261026135527099003|261026140227099003|261028144727099003|261026130827099003|261009223027099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: HcqJ7scoI6Ci0ATAmYopYjxxTbVMSuglHnP2QFGdny0atSVhsIUd9TFHLm19Vcg+uRYMYSKrrS3FtP4zbIUGxS2KtJXK99hUTEtng1tkUmbhVXAXdwdM5JTcxUjcc6LFGSWN8jsrSvtCpTk+WiqFV3PZLpolM+pSGrk82lm7F9kjeO3bbq169cr+zHmit+5fY4JxHq3406/Q5UDuDoxLMXlr01EhwjD4LLllh6TKa8Jv6PqIVgcgsVD01eYKWH+pKgeWhX9lUfNgaa+KyNF1HuK0wToK44P4yRfnjgzT4Dd0UMz5ajNqS8V8vN/zfy5KG3gt5wS6MdYqzCfD50Fj+iTExOWAApxOAdB/Nw+/95oX9r4N0inrBYmimGgXN53A4M1F9/U9eUJhkpCp8FshxonRhDI5eLj0B4xnTJZ1zVxS7C5EpP1K2p6UDE1PbjobRiztF6ncfYmKGWXzYu3DIzKCy5B+4huJ5cYaLC8wihTx0pzDdxv6vGdqtUTxORtq+aeiBEtSznqMIlby7UqFnyWvagU45A7j0zEBGyc4eiHqfFxtnR52qvOwyGnzt5SrGA+VYozaaW9fvRxGd+67ZyoNy7qV7judLp53usdZPnB1AHR7rQlsAyKyTB1lSe/IevWo3kxJyuAgYvYGqPZgDDWppLdUPrspKs61rZoXCudKmb/rGt5xgHUxLr6wcFnTsyX2v8WQEU+pn2OaTkVjCkTEWFztlUTObO14NhE4URA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(376014)(52116014)(23010399003)(1800799024)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(55112099003)(261026121527099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026135527099003)(261026140227099003)(261028144727099003)(261026130827099003)(261009223027099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4cvL+QIUdB69GpVor41uMHWfJu/trv9H3OFCCEv28kqi9ldMO7xyXD1yzL0b?=
 =?us-ascii?Q?tT085WstansOySQFPp9BwZheM6fLF/KbxrK7QT244By+eWdoXEKxSgJVRqLI?=
 =?us-ascii?Q?a8wVQ7f8jJ5ahZ+0FAaWRf1MZdnF2a7jCUCTtRvUPbDcKJfB8Mlmt7Fs+dJL?=
 =?us-ascii?Q?MRGvGX9Md/hejLlz8+z2d/1P72wfoOHxwnvivHvcXJx7eBUSOGhqOSUNh8hw?=
 =?us-ascii?Q?q5Pr4iH6M0pXLn9H/Zr/kxxSMLcZrV3j2o/Lj3q5qhP/9wHi3tgvQZP5mHny?=
 =?us-ascii?Q?LHGUMt2bvmLAR0SoOGohYDTPsqHzbuDnml1/UR9/Aj8SbizK8sR72pTze3iE?=
 =?us-ascii?Q?dK9ahw3mVefmrJyQJXmcMi5Uvbjz/b20yQXNLaS+7KDdq6vRrxHSBxrg8+q5?=
 =?us-ascii?Q?noR6z5/7EB3lbGxA0fb7T1Roh5dzpNZmpIR8swkRLV9QxxfVHceZj8YBnKwc?=
 =?us-ascii?Q?RrJ+WIovm6fLAFhqWHILfPQlXxCImQ7taQA4OPmRGSKuDxiDYliwKv1GRECF?=
 =?us-ascii?Q?dN6NA73dDKGqOISJV+ahOADeBulbCmwQhE4v4Z+X5uWzbttvKdVCDxOtprRY?=
 =?us-ascii?Q?5KHi+TsG50OJhGfklUMO53K//R+QDroL2Rzu77VZ9DCxzTx2FSrqibDBYcNP?=
 =?us-ascii?Q?+XCEOHh47XMjY1XMG5Do1xdQPdhyI1+kwPEbMP61aCeKwhoMp4u8fe5B9SI1?=
 =?us-ascii?Q?PmtuCtF0ksWDiyoQwTtOlYY/tdbH9Wu1gIc1JkAUJ/sWM2bZCKaib+hQNV3x?=
 =?us-ascii?Q?Zvcnq0wG26IGDekcs4w8uzUKHIOQ/IBqWzSCI9jTrYyloZ5HY4tVAtFCCEdt?=
 =?us-ascii?Q?eLJGg3iM8nl0/V5vEdLqu63GEomTNAUVj7HlHGfqbWf38TkuJfBPv826RUOc?=
 =?us-ascii?Q?L0BDiqjvReBHQgIWwBqsjcXzGoovaWZmPJBtgjryTy8P8CEoeKPjuNw8UWsf?=
 =?us-ascii?Q?QJ2NHKgtVDKDgD9+MDYoO4X9WosyCp87uHXQyittHKTm7DKPur6GArDsW5P6?=
 =?us-ascii?Q?fvXoZwkTZ0uqBlhkkTFi09SS4SqdNQxah8kUt3KkA8kkun0QSE8p/GKsvUMm?=
 =?us-ascii?Q?zJ58YxUVzOcbIwuL9j2Vha+I3m0GjWEEBV6SLtmKOgoLZpNDTp6/Wr7Sd6oi?=
 =?us-ascii?Q?DH1CM1FhMj2CB23C5uEG7J8yXbkFnO7lrcxX7NsA10URm/EG4yjceOJHkLuv?=
 =?us-ascii?Q?xYi7o7rQncWa6lpnjXc2cHr0cnAPPXE1QNNWbYSTF3EPpuy3Tf3bev0SteOC?=
 =?us-ascii?Q?9pIoKTKcNEmowBupYyDUHflWjZRMkTSGDAYkvtf1orkenKXAFdpQwod2gr3i?=
 =?us-ascii?Q?6wOcLB3QXklR+lXxUFamvR3L5hWstkhdAz9nZK0qW//lW9MV4DAKXxFiMvET?=
 =?us-ascii?Q?Dq04AuD2IX5dKCKOeXYVx2OKV27GIjkGsPXMukpfUheN6OS/gtoYcNYpvon7?=
 =?us-ascii?Q?VhKQxRWPlJEqjZmadUSTkOGTYzbATDmp+fu1UUzIBX3PiknNcFbJTAZpw88n?=
 =?us-ascii?Q?n6S47OextHiAp2lzR7kRpm2W0L1xaVChUydmTZOSNhX1/BS1pcNLPLadsRjy?=
 =?us-ascii?Q?g2peNmdrqK4vzKtCUKmIXWdDziZSDK1SsPWepHmz9DlH1U+FtT3lNMSRwl+w?=
 =?us-ascii?Q?JvWn7ZeandPmpmnihWamoX08zrfmIBh2UA7cy5n/cZc0PoUHJK/zRhV65tkL?=
 =?us-ascii?Q?drMgK5aE86jEcEcinCP4edVUg1NM8cLcOhtG1svGCCHTRHPOMIqvg2LAvPCb?=
 =?us-ascii?Q?b8mfnZ+TEvhBtNfxz6QDuAVhMpdzGJ8=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6375d74d-44eb-4a4c-37f6-08df66e790e8
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:41:26.6490 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dFVZ2QpZaUoZzXkyasOoEoSExNvoIpHE03b+iDkfY9Fcg1XH+TyWPc5zu/d6dPH/C24bePOrFv+6JnjueA8RwlznetOlbGKXEyIfRXrmc9o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB121535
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

Support RSS hash configuration, key update and redirection table
update. The hash value is reported in the mbuf when RSS hash offload
is enabled.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 doc/guides/nics/features/jmnd2.ini |   3 +
 doc/guides/nics/jmnd2.rst          |  19 ++
 drivers/net/jmnd2/jmnd2.h          |   3 +
 drivers/net/jmnd2/jmnd2_ethdev.c   |  73 ++++++
 drivers/net/jmnd2/jmnd2_features.c |   5 +
 drivers/net/jmnd2/jmnd2_features.h |   3 +-
 drivers/net/jmnd2/jmnd2_rss.c      | 382 +++++++++++++++++++++++++++++
 drivers/net/jmnd2/jmnd2_rss.h      |  67 +++++
 drivers/net/jmnd2/jmnd2_rxtx.c     |  14 ++
 drivers/net/jmnd2/meson.build      |   1 +
 10 files changed, 569 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/jmnd2/jmnd2_rss.c
 create mode 100644 drivers/net/jmnd2/jmnd2_rss.h

diff --git a/doc/guides/nics/features/jmnd2.ini b/doc/guides/nics/features/jmnd2.ini
index 171b231443..8af199902f 100644
--- a/doc/guides/nics/features/jmnd2.ini
+++ b/doc/guides/nics/features/jmnd2.ini
@@ -14,6 +14,9 @@ Promiscuous mode     = Y
 Allmulticast mode    = Y
 Unicast MAC filter   = Y
 Multicast MAC filter = Y
+RSS hash             = Y
+RSS key update       = Y
+RSS reta update      = Y
 CRC offload          = Y
 Stats per queue      = Y
 Multiprocess aware   = Y
diff --git a/doc/guides/nics/jmnd2.rst b/doc/guides/nics/jmnd2.rst
index 8c00fd0dae..09f3ff914a 100644
--- a/doc/guides/nics/jmnd2.rst
+++ b/doc/guides/nics/jmnd2.rst
@@ -68,6 +68,8 @@ Features of the JMND2 PMD are:
 - Link state information and link status event
 - Promiscuous and allmulticast mode
 - Unicast and multicast MAC filter
+- RSS hash on inner or outer headers, with a 40 bytes key
+- RETA update
 - CRC keeping
 - Basic statistics per queue
 - Multi-process, with the data path only in secondary processes
@@ -215,10 +217,27 @@ and the offloads implemented by the PMD.
    +-------------------------------------+---------------------------------------+
    | ``RTE_ETH_RX_OFFLOAD_KEEP_CRC``     |                                       |
    +-------------------------------------+---------------------------------------+
+   | ``RTE_ETH_RX_OFFLOAD_RSS_HASH``     | Toeplitz, symmetric Toeplitz or       |
+   |                                     | simple XOR                            |
+   +-------------------------------------+---------------------------------------+
    | ``RTE_ETH_TX_OFFLOAD_MULTI_SEGS``   | always advertised                     |
    +-------------------------------------+---------------------------------------+
 
 
+Notes for testpmd
+-----------------
+
+testpmd configures RSS for IPv4 only by default.
+To enable RSS on the other protocols supported by the driver,
+issue the following commands from the testpmd prompt:
+
+.. code-block:: console
+
+   testpmd> port stop all
+   testpmd> port config all rss all
+   testpmd> port start all
+
+
 Usage Example
 -------------
 
diff --git a/drivers/net/jmnd2/jmnd2.h b/drivers/net/jmnd2/jmnd2.h
index 5c74058058..e04a992233 100644
--- a/drivers/net/jmnd2/jmnd2.h
+++ b/drivers/net/jmnd2/jmnd2.h
@@ -19,6 +19,7 @@
 #include "jmnd2_common_core.h"
 #include "jmnd2_common_priv.h"
 #include "jmnd2_dev_cmds.h"
+#include "jmnd2_rss.h"
 #include "jmnd2_features.h"
 #include "jmnd2_logs.h"
 #include "jmnd2_common.h"
@@ -231,6 +232,8 @@ struct jmnd2_priv {
 	uint16_t started;
 	/* Device properties. */
 	uint8_t link_status;
+	/* The configuration info of RSS */
+	struct jmnd2_rss_info rss_info;
 	struct jmnd2_vport_info vport_info;
 
 	bool mtu_inited;
diff --git a/drivers/net/jmnd2/jmnd2_ethdev.c b/drivers/net/jmnd2/jmnd2_ethdev.c
index 618514e2cb..d0791a6d45 100644
--- a/drivers/net/jmnd2/jmnd2_ethdev.c
+++ b/drivers/net/jmnd2/jmnd2_ethdev.c
@@ -7,6 +7,7 @@
 #include <stdio.h>
 #include <errno.h>
 #include <stdint.h>
+#include <stdbool.h>
 #include <stdlib.h>
 #include <stdarg.h>
 
@@ -29,6 +30,7 @@
 #include "jmnd2_rxtx.h"
 #include "jmnd2_logs.h"
 #include "jmnd2_common_core.h"
+#include "jmnd2_rss.h"
 #include "jmnd2_features.h"
 #include "jmnd2_ethdev.h"
 #include "jmnd2_common.h"
@@ -404,6 +406,10 @@ jmnd2_dev_configure(struct rte_eth_dev *dev)
 	uint64_t req_feature = 0;
 	uint64_t neo_feature = 0;
 	uint64_t net_feature = hw->features.netdev;
+	const bool use_app_rss_key =
+		dev->data->dev_conf.rx_adv_conf.rss_conf.rss_key != NULL;
+	struct rte_eth_rss_conf rss_conf = {0};
+	uint8_t rss_key[JMND2_RSS_HASH_KEY_LEN] = {0};
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return -E_RTE_SECONDARY;
@@ -411,6 +417,58 @@ jmnd2_dev_configure(struct rte_eth_dev *dev)
 	JMND2_DRV_LOG(DEBUG, "JMND2 DEV configure, (dev-port: 0x%x-%u).",
 		      hw->device_id, dev->data->port_id);
 
+	if ((dev->data->dev_conf.rxmode.mq_mode & ~RTE_ETH_MQ_RX_RSS_FLAG) != 0) {
+		JMND2_DRV_LOG(ERR, "port %u unsupported Rx mq_mode 0x%x",
+			      dev->data->port_id, dev->data->dev_conf.rxmode.mq_mode);
+		return -EINVAL;
+	}
+
+	if (dev->data->dev_conf.rxmode.mq_mode & RTE_ETH_MQ_RX_RSS_FLAG) {
+		if (use_app_rss_key &&
+		    dev->data->dev_conf.rx_adv_conf.rss_conf.rss_key_len !=
+		    JMND2_RSS_HASH_KEY_LEN) {
+			JMND2_DRV_LOG(ERR, "port %u RSS key len must be %s Bytes long",
+				      dev->data->port_id, RTE_STR(JMND2_RSS_HASH_KEY_LEN));
+			return -EINVAL;
+		}
+		memcpy(rss_key,
+		       use_app_rss_key ?
+		       dev->data->dev_conf.rx_adv_conf.rss_conf.rss_key :
+		       jmnd2_rss_hash_default_key,
+		       JMND2_RSS_HASH_KEY_LEN);
+		rss_conf.rss_hf = dev->data->dev_conf.rx_adv_conf.rss_conf.rss_hf;
+		switch (dev->data->dev_conf.rx_adv_conf.rss_conf.algorithm) {
+		case RTE_ETH_HASH_FUNCTION_DEFAULT:
+		case RTE_ETH_HASH_FUNCTION_TOEPLITZ:
+			rss_conf.algorithm = RTE_ETH_HASH_FUNCTION_TOEPLITZ;
+			break;
+		case RTE_ETH_HASH_FUNCTION_SIMPLE_XOR:
+		case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ:
+			rss_conf.algorithm = dev->data->dev_conf.rx_adv_conf.rss_conf.algorithm;
+			break;
+		default:
+			JMND2_DRV_LOG(WARNING,
+				      "port %u unsupported RSS hash algorithm %u, using Toeplitz",
+				      dev->data->port_id,
+				      dev->data->dev_conf.rx_adv_conf.rss_conf.algorithm);
+			rss_conf.algorithm = RTE_ETH_HASH_FUNCTION_TOEPLITZ;
+			break;
+		}
+	} else {
+		memcpy(rss_key, jmnd2_rss_hash_default_key, JMND2_RSS_HASH_KEY_LEN);
+		rss_conf.rss_hf = 0;
+		rss_conf.algorithm = RTE_ETH_HASH_FUNCTION_TOEPLITZ;
+	}
+	rss_conf.rss_key = rss_key;
+	rss_conf.rss_key_len = JMND2_RSS_HASH_KEY_LEN;
+	ret = jmnd2_rss_hash_update(dev, &rss_conf);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "JMND2 init rss failed, (dev-port: 0x%x-%u).",
+			      hw->device_id, dev->data->port_id);
+		return ret;
+	}
+	if (dev->data->dev_conf.rxmode.mq_mode & RTE_ETH_MQ_RX_RSS_FLAG)
+		dev->data->dev_conf.rxmode.offloads |= RTE_ETH_RX_OFFLOAD_RSS_HASH;
 	jmnd2_handle_offload_features(dev, &net_feature, &req_feature);
 	neo_feature = req_feature & hw->fs_cap.offloads;
 
@@ -1210,6 +1268,7 @@ jmnd2_allmulticast_disable(struct rte_eth_dev *dev)
 static int
 jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 {
+	uint64_t rss_hash_types = 0;
 	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
 
 	info->min_rx_bufsize = JMND2_MIN_RX_BUFSIZE;
@@ -1225,11 +1284,21 @@ jmnd2_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *info)
 	info->max_rx_queues = priv->max_queue_pairs;
 	info->max_tx_queues = priv->max_queue_pairs;
 	info->max_mac_addrs = priv->vport_info.uc_num;
+	info->hash_key_size = JMND2_RSS_HASH_KEY_LEN;
 	info->speed_capa = JMND2_SPEED_CAPA;
 
 	jmnd2_get_rte_offloads(dev, &info->rx_offload_capa);
 	info->tx_offload_capa |= RTE_ETH_TX_OFFLOAD_MULTI_SEGS;
 
+	jmnd2_get_default_rss_config(&rss_hash_types);
+	info->reta_size = RTE_MIN((uint32_t)priv->dev_attr.rss_max_ind_tbl_len,
+				  (uint32_t)RTE_ETH_RSS_RETA_SIZE_512);
+	info->flow_type_rss_offloads = rss_hash_types;
+	info->rss_algo_capa = RTE_ETH_HASH_ALGO_CAPA_MASK(DEFAULT) |
+			      RTE_ETH_HASH_ALGO_CAPA_MASK(TOEPLITZ) |
+			      RTE_ETH_HASH_ALGO_CAPA_MASK(SIMPLE_XOR) |
+			      RTE_ETH_HASH_ALGO_CAPA_MASK(SYMMETRIC_TOEPLITZ);
+
 	info->rx_desc_lim = (struct rte_eth_desc_lim) {
 		.nb_max = JMND2_MAX_QSIZE,
 		.nb_min = JMND2_MIN_QSIZE,
@@ -2090,6 +2159,10 @@ static const struct eth_dev_ops jmnd2_eth_ops = {
 	.mac_addr_add = jmnd2_mac_addr_add,
 	.mac_addr_remove = jmnd2_mac_addr_remove,
 	.set_mc_addr_list = jmnd2_mc_mac_addr_list_set,
+	.reta_update = jmnd2_rss_reta_update,
+	.reta_query = jmnd2_rss_reta_query,
+	.rss_hash_update = jmnd2_rss_hash_update,
+	.rss_hash_conf_get = jmnd2_rss_hash_conf_get,
 };
 
 static void
diff --git a/drivers/net/jmnd2/jmnd2_features.c b/drivers/net/jmnd2/jmnd2_features.c
index 7b3fad2ff4..01c1698c47 100644
--- a/drivers/net/jmnd2/jmnd2_features.c
+++ b/drivers/net/jmnd2/jmnd2_features.c
@@ -25,6 +25,8 @@ jmnd2_handle_offload_features(struct rte_eth_dev *dev, uint64_t *p_net_fs, uint6
 
 	if (rxmode->offloads & RTE_ETH_RX_OFFLOAD_KEEP_CRC)
 		*p_ol_fs |= JMND2_OFFLOAD_F_RX_KEEP_CRC;
+	if (rxmode->offloads & RTE_ETH_RX_OFFLOAD_RSS_HASH)
+		*p_ol_fs |= JMND2_OFFLOAD_F_RX_RSS_HASH;
 }
 
 void
@@ -39,6 +41,9 @@ jmnd2_get_rte_offloads(struct rte_eth_dev *dev, uint64_t *rx_offloads)
 
 	if (ol_fs & JMND2_OFFLOAD_F_RX_KEEP_CRC)
 		*rx_offloads |= RTE_ETH_RX_OFFLOAD_KEEP_CRC;
+
+	/* RSS hash is enabled by firmware by default. */
+	*rx_offloads |= RTE_ETH_RX_OFFLOAD_RSS_HASH;
 }
 
 int
diff --git a/drivers/net/jmnd2/jmnd2_features.h b/drivers/net/jmnd2/jmnd2_features.h
index 09d08d8fc8..779ad2ce25 100644
--- a/drivers/net/jmnd2/jmnd2_features.h
+++ b/drivers/net/jmnd2/jmnd2_features.h
@@ -39,7 +39,8 @@
 #define JMND2_OFFLOAD_F_TX_SEND_ON_TIMESTAMP	RTE_BIT64(43)
 
 #define JMND2_PMD_SUPPORTED_OFFLOAD_FEATURES	\
-	(JMND2_OFFLOAD_F_RX_KEEP_CRC)
+	(JMND2_OFFLOAD_F_RX_RSS_HASH | \
+	JMND2_OFFLOAD_F_RX_KEEP_CRC)
 
 #define JMND2_TEMPL_RX RTE_BIT32(0)
 #define JMND2_TEMPL_TX RTE_BIT32(1)
diff --git a/drivers/net/jmnd2/jmnd2_rss.c b/drivers/net/jmnd2/jmnd2_rss.c
new file mode 100644
index 0000000000..20510d6a06
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_rss.c
@@ -0,0 +1,382 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include <sys/queue.h>
+#include <stdio.h>
+#include <errno.h>
+#include <stdint.h>
+#include <stdarg.h>
+
+#include <rte_common.h>
+#include <rte_debug.h>
+#include <rte_eal.h>
+#include <rte_errno.h>
+#include <rte_ether.h>
+#include <ethdev_driver.h>
+#include <rte_dev.h>
+
+#include "jmnd2.h"
+#include "jmnd2_logs.h"
+#include "jmnd2_rss.h"
+#include "jmnd2_common_core.h"
+
+#define RSS_L3_SRC	0x8
+#define RSS_L3_DST	0x4
+#define RSS_L4_SRC	0x2
+#define RSS_L4_DST	0x1
+
+#define RSS_L2_TYPE	0x4
+#define RSS_L2_SRC	0x2
+#define RSS_L2_DST	0x1
+
+const uint8_t jmnd2_rss_hash_default_key[JMND2_RSS_HASH_KEY_LEN] = {
+	0xDA, 0x56, 0x5A, 0x6D,
+	0xC2, 0x0E, 0x5B, 0x25,
+	0x3D, 0x25, 0x67, 0x41,
+	0xB0, 0x8F, 0xA3, 0x43,
+	0xCB, 0x2B, 0xCA, 0xD0,
+	0xB4, 0x30, 0x7B, 0xAE,
+	0xA3, 0x2D, 0xCB, 0x77,
+	0x0C, 0xF2, 0x30, 0x80,
+	0x3B, 0xB7, 0x42, 0x6A,
+	0xFA, 0x01, 0xAC, 0xBE
+};
+
+static const uint64_t jmnd2_supported_hf =
+	RTE_ETH_RSS_IPV4 | RTE_ETH_RSS_FRAG_IPV4 | RTE_ETH_RSS_NONFRAG_IPV4_TCP |
+	RTE_ETH_RSS_NONFRAG_IPV4_UDP | RTE_ETH_RSS_NONFRAG_IPV4_SCTP |
+	RTE_ETH_RSS_NONFRAG_IPV4_OTHER | RTE_ETH_RSS_IPV6 | RTE_ETH_RSS_FRAG_IPV6 |
+	RTE_ETH_RSS_NONFRAG_IPV6_TCP | RTE_ETH_RSS_NONFRAG_IPV6_UDP |
+	RTE_ETH_RSS_NONFRAG_IPV6_SCTP | RTE_ETH_RSS_NONFRAG_IPV6_OTHER |
+	RTE_ETH_RSS_L2_PAYLOAD | RTE_ETH_RSS_PORT | RTE_ETH_RSS_ETH | RTE_ETH_RSS_L3_SRC_ONLY |
+	RTE_ETH_RSS_L3_DST_ONLY | RTE_ETH_RSS_L4_SRC_ONLY | RTE_ETH_RSS_L4_DST_ONLY |
+	RTE_ETH_RSS_L2_SRC_ONLY | RTE_ETH_RSS_L2_DST_ONLY | RTE_ETH_RSS_LEVEL_OUTERMOST |
+	RTE_ETH_RSS_IPV6_EX | RTE_ETH_RSS_IPV6_UDP_EX | RTE_ETH_RSS_IPV6_TCP_EX |
+	RTE_ETH_RSS_LEVEL_INNERMOST;
+
+int
+jmnd2_get_default_rss_config(uint64_t *rss_hf)
+{
+	*rss_hf = jmnd2_supported_hf;
+	return 0;
+}
+
+static uint64_t jmnd2_get_rss_hash_l3_mask(uint64_t rss_hash_types)
+{
+	uint64_t mask = 0;
+
+	if (rss_hash_types & RTE_ETH_RSS_L3_SRC_ONLY)
+		mask |= RSS_L3_SRC;
+	if (rss_hash_types & RTE_ETH_RSS_L3_DST_ONLY)
+		mask |= RSS_L3_DST;
+
+	if (mask == 0)
+		mask = RSS_L3_SRC | RSS_L3_DST;
+	return mask;
+}
+
+static uint64_t jmnd2_get_rss_hash_l4_mask(uint64_t rss_hash_types)
+{
+	uint64_t mask = 0;
+
+	if (rss_hash_types & RTE_ETH_RSS_L4_SRC_ONLY)
+		mask |= RSS_L4_SRC;
+	if (rss_hash_types & RTE_ETH_RSS_L4_DST_ONLY)
+		mask |= RSS_L4_DST;
+
+	if (mask == 0)
+		mask = RSS_L4_SRC | RSS_L4_DST;
+	return mask;
+}
+
+static uint64_t
+jmnd2_get_rss_hash_l3l4_mask(uint64_t rss_hash_types)
+{
+	return jmnd2_get_rss_hash_l3_mask(rss_hash_types) |
+	       jmnd2_get_rss_hash_l4_mask(rss_hash_types);
+}
+
+static uint64_t jmnd2_get_rss_hash_l2_mask(uint64_t rss_hash_types)
+{
+	uint64_t mask = 0;
+
+	if (rss_hash_types & RTE_ETH_RSS_L2_SRC_ONLY)
+		mask |= RSS_L2_SRC;
+	if (rss_hash_types & RTE_ETH_RSS_L2_DST_ONLY)
+		mask |= RSS_L2_DST;
+	if (rss_hash_types & RTE_ETH_RSS_L2_PAYLOAD)
+		mask |= RSS_L2_TYPE;
+
+	if (mask == 0)
+		mask = RSS_L2_SRC | RSS_L2_DST | RSS_L2_TYPE;
+	return mask;
+}
+
+static void
+jmnd2_get_rss_hash_mask(uint64_t *hash_mask, uint64_t rss_hash_types)
+{
+	uint64_t mask = 0;
+
+	if (rss_hash_types & RTE_ETH_RSS_IPV4 ||
+	    rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV4_OTHER) {
+		mask |= (jmnd2_get_rss_hash_l3_mask(rss_hash_types) << 12);
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV4_TCP;
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV4_UDP;
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV4_SCTP;
+	}
+
+	if (rss_hash_types & RTE_ETH_RSS_FRAG_IPV4)
+		mask |= (jmnd2_get_rss_hash_l3_mask(rss_hash_types) << 16);
+
+	if (rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV4_TCP)
+		mask |= (jmnd2_get_rss_hash_l3l4_mask(rss_hash_types) << 4);
+
+	if (rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV4_UDP)
+		mask |= (jmnd2_get_rss_hash_l3l4_mask(rss_hash_types));
+
+	if (rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV4_SCTP)
+		mask |= (jmnd2_get_rss_hash_l3l4_mask(rss_hash_types) << 8);
+
+	if (rss_hash_types & RTE_ETH_RSS_IPV6_EX)
+		rss_hash_types |= RTE_ETH_RSS_IPV6;
+
+	if (rss_hash_types & RTE_ETH_RSS_IPV6 ||
+	    rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV6_OTHER) {
+		mask |= (jmnd2_get_rss_hash_l3_mask(rss_hash_types) << 32);
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV6_TCP;
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV6_UDP;
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV6_SCTP;
+	}
+
+	if (rss_hash_types & RTE_ETH_RSS_FRAG_IPV6)
+		mask |= (jmnd2_get_rss_hash_l3_mask(rss_hash_types) << 36);
+
+	if (rss_hash_types & RTE_ETH_RSS_IPV6_TCP_EX)
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV6_TCP;
+
+	if (rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV6_TCP)
+		mask |= (jmnd2_get_rss_hash_l3l4_mask(rss_hash_types) << 24);
+
+	if (rss_hash_types & RTE_ETH_RSS_IPV6_UDP_EX)
+		rss_hash_types |= RTE_ETH_RSS_NONFRAG_IPV6_UDP;
+
+	if (rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV6_UDP)
+		mask |= (jmnd2_get_rss_hash_l3l4_mask(rss_hash_types) << 20);
+
+	if (rss_hash_types & RTE_ETH_RSS_NONFRAG_IPV6_SCTP)
+		mask |= (jmnd2_get_rss_hash_l3l4_mask(rss_hash_types) << 28);
+
+	if (rss_hash_types & RTE_ETH_RSS_L2_PAYLOAD ||
+	    rss_hash_types & RTE_ETH_RSS_ETH) {
+		mask |= (jmnd2_get_rss_hash_l2_mask(rss_hash_types) << 40);
+	}
+
+	if (rss_hash_types & RTE_ETH_RSS_PORT) {
+		mask |= (jmnd2_get_rss_hash_l4_mask(rss_hash_types));
+		mask |= (jmnd2_get_rss_hash_l4_mask(rss_hash_types) << 4);
+		mask |= (jmnd2_get_rss_hash_l4_mask(rss_hash_types) << 8);
+		mask |= (jmnd2_get_rss_hash_l4_mask(rss_hash_types) << 20);
+		mask |= (jmnd2_get_rss_hash_l4_mask(rss_hash_types) << 24);
+		mask |= (jmnd2_get_rss_hash_l4_mask(rss_hash_types) << 28);
+	}
+	*hash_mask = ~(mask);
+}
+
+int
+jmnd2_rss_hash_update(struct rte_eth_dev *dev,
+		      struct rte_eth_rss_conf *rss_conf)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_rss_info *priv_rss = &priv->rss_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_rss_info rss_info = {0};
+	int ret;
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	/* Check rss_hf. */
+	if ((rss_conf->rss_hf & ~jmnd2_supported_hf) != 0)
+		return -EINVAL;
+
+	/* Check rss_key. */
+	if (rss_conf->rss_key != NULL && rss_conf->rss_key_len != JMND2_RSS_HASH_KEY_LEN) {
+		JMND2_DRV_LOG(ERR, "invalid RSS key length:%u, should be:%u",
+			      rss_conf->rss_key_len, JMND2_RSS_HASH_KEY_LEN);
+		return -EINVAL;
+	}
+
+	/* Check if consistent with the previous */
+	if (rss_conf->rss_hf == priv_rss->rss_hf && rss_conf->algorithm == priv_rss->rss_htype) {
+		if (rss_conf->rss_key == NULL)
+			return 0;
+
+		ret = memcmp(rss_conf->rss_key, priv_rss->rss_key, JMND2_RSS_HASH_KEY_LEN);
+		if (ret == 0)
+			return 0;
+	}
+
+	rss_info.set_hash_mask_flag = 1;
+	rss_info.vport_id = priv->dev_attr.vnic_id;
+
+	switch (rss_conf->algorithm) {
+	case RTE_ETH_HASH_FUNCTION_TOEPLITZ:
+		rss_info.hash_alg = JMND_HASH_ALGO_TOEPLITZ;
+		break;
+	case RTE_ETH_HASH_FUNCTION_SIMPLE_XOR:
+		rss_info.hash_alg = JMND_HASH_ALGO_XOR;
+		break;
+	case RTE_ETH_HASH_FUNCTION_SYMMETRIC_TOEPLITZ:
+		rss_info.hash_alg = JMND_HASH_ALGO_SYMMETRIC_TOEPLITZ;
+		break;
+	default:
+		rss_info.hash_alg = JMND_HASH_ALGO_TOEPLITZ;
+		break;
+	}
+
+	switch (rss_conf->rss_hf & RTE_ETH_RSS_LEVEL_MASK) {
+	case RTE_ETH_RSS_LEVEL_OUTERMOST:
+		rss_info.ot_tunnel_num = JMND_HASH_LEVEL_OUTER_TUNNEL;
+		rss_info.it_tunnel_num = JMND_HASH_LEVEL_INNER_TUNNEL;
+		break;
+	case RTE_ETH_RSS_LEVEL_INNERMOST:
+		rss_info.ot_tunnel_num = JMND_HASH_LEVEL_INNER_PACKET;
+		rss_info.it_tunnel_num = JMND_HASH_LEVEL_INNER_PACKET;
+		break;
+	default:
+		rss_info.ot_tunnel_num = JMND_HASH_LEVEL_INNER_PACKET;
+		rss_info.it_tunnel_num = JMND_HASH_LEVEL_INNER_PACKET;
+		break;
+	}
+
+	if (rss_conf->rss_key != NULL) {
+		rss_info.set_key_flag = 1;
+		rss_info.key_len = rss_conf->rss_key_len;
+		memcpy(rss_info.key, rss_conf->rss_key, rss_conf->rss_key_len);
+	}
+
+	jmnd2_get_rss_hash_mask(&rss_info.hash_mask, rss_conf->rss_hf);
+
+	ret = jmnd2_cmd_set_rss(cmd_channel, &rss_info);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "Failed to apply new RSS config to the device, ret=%d", ret);
+		return ret;
+	}
+
+	priv_rss->rss_htype = rss_conf->algorithm;
+	priv_rss->rss_hf = rss_conf->rss_hf;
+	if (rss_conf->rss_key != NULL) {
+		priv_rss->rss_key_len = rss_conf->rss_key_len;
+		memcpy(priv_rss->rss_key, rss_conf->rss_key, rss_conf->rss_key_len);
+	}
+	return 0;
+}
+
+int
+jmnd2_rss_hash_conf_get(struct rte_eth_dev *dev,
+			struct rte_eth_rss_conf *rss_conf)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_rss_info *priv_rss = &priv->rss_info;
+
+	if (rss_conf == NULL)
+		return -EINVAL;
+
+	if (rss_conf->rss_key != NULL && rss_conf->rss_key_len >= priv_rss->rss_key_len)
+		memcpy(rss_conf->rss_key, priv_rss->rss_key, priv_rss->rss_key_len);
+
+	rss_conf->rss_key_len = priv_rss->rss_key_len;
+	rss_conf->rss_hf = priv_rss->rss_hf;
+	rss_conf->algorithm = priv_rss->rss_htype;
+	return 0;
+}
+
+int
+jmnd2_rss_reta_update(struct rte_eth_dev *dev,
+		      struct rte_eth_rss_reta_entry64 *reta_conf,
+		      uint16_t reta_size)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_rss_info *priv_rss = &priv->rss_info;
+	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
+	struct jmnd_rss_info rss_info = {0};
+	int ret;
+	uint32_t idx;
+	uint32_t shift;
+	uint32_t reta_size_max = RTE_MIN((uint32_t)priv->dev_attr.rss_max_ind_tbl_len,
+					 (uint32_t)RTE_ETH_RSS_RETA_SIZE_512);
+
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
+		return -E_RTE_SECONDARY;
+
+	if (reta_size == 0)
+		return 0;
+
+	if (reta_size > reta_size_max) {
+		JMND2_DRV_LOG(ERR, "reta_size should not exceed %u", reta_size_max);
+		return -EINVAL;
+	}
+
+	rss_info.vport_id = priv->dev_attr.vnic_id;
+	rss_info.set_reta_flag = 1;
+	rss_info.reta_table_size = reta_size;
+	memcpy(rss_info.reta_table, priv_rss->rss_ind_tbl, reta_size_max);
+
+	for (uint32_t i = 0; i < reta_size; i++) {
+		idx = i / RTE_ETH_RETA_GROUP_SIZE;
+		shift = i % RTE_ETH_RETA_GROUP_SIZE;
+		if ((reta_conf[idx].mask & RTE_BIT64(shift)) == 0)
+			continue;
+
+		if (reta_conf[idx].reta[shift] >= dev->data->nb_rx_queues) {
+			JMND2_DRV_LOG(ERR, "queue id(%u) should not exceed %u",
+				      reta_conf[idx].reta[shift], dev->data->nb_rx_queues);
+			return -EINVAL;
+		}
+
+		rss_info.reta_table[i] = reta_conf[idx].reta[shift];
+	}
+
+	ret = jmnd2_cmd_set_rss(cmd_channel, &rss_info);
+	if (ret != 0) {
+		JMND2_DRV_LOG(ERR, "Failed to apply new RSS config to the device, ret=%d", ret);
+		return ret;
+	}
+
+	priv_rss->rss_ind_tbl_len = reta_size;
+	for (uint32_t i = 0; i < reta_size; i++) {
+		idx = i / RTE_ETH_RETA_GROUP_SIZE;
+		shift = i % RTE_ETH_RETA_GROUP_SIZE;
+
+		if ((reta_conf[idx].mask & RTE_BIT64(shift)) != 0)
+			priv_rss->rss_ind_tbl[i] = reta_conf[idx].reta[shift];
+	}
+
+	return 0;
+}
+
+int
+jmnd2_rss_reta_query(struct rte_eth_dev *dev,
+		     struct rte_eth_rss_reta_entry64 *reta_conf,
+		     uint16_t reta_size)
+{
+	struct jmnd2_priv *priv = JMND2_DEV_PRIVATE(dev->data->dev_private);
+	struct jmnd2_rss_info *priv_rss = &priv->rss_info;
+	uint32_t idx;
+	uint32_t shift;
+	uint32_t reta_size_max = RTE_MIN((uint32_t)priv->dev_attr.rss_max_ind_tbl_len,
+					 (uint32_t)RTE_ETH_RSS_RETA_SIZE_512);
+
+	if (reta_size == 0 || reta_size > reta_size_max)
+		return -EINVAL;
+
+	for (uint32_t i = 0; i < reta_size; i++) {
+		idx = i / RTE_ETH_RETA_GROUP_SIZE;
+		shift = i % RTE_ETH_RETA_GROUP_SIZE;
+		if ((reta_conf[idx].mask & RTE_BIT64(shift)) != 0)
+			reta_conf[idx].reta[shift] = priv_rss->rss_ind_tbl[i];
+	}
+
+	return 0;
+}
diff --git a/drivers/net/jmnd2/jmnd2_rss.h b/drivers/net/jmnd2/jmnd2_rss.h
new file mode 100644
index 0000000000..da8725263d
--- /dev/null
+++ b/drivers/net/jmnd2/jmnd2_rss.h
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_RSS_H_
+#define _JMND2_RSS_H_
+
+#include <rte_ethdev.h>
+
+#define JMND2_RSS_HASH_KEY_LEN 40
+
+extern const uint8_t jmnd2_rss_hash_default_key[JMND2_RSS_HASH_KEY_LEN];
+
+struct jmnd2_rss_info {
+	uint64_t rss_hf;
+	uint8_t rss_htype;
+	uint8_t rss_key_len;
+	uint8_t rss_key[JMND2_RSS_HASH_KEY_LEN];
+	uint16_t rss_ind_tbl_len;
+	uint8_t rss_ind_tbl[RTE_ETH_RSS_RETA_SIZE_512];
+};
+
+enum jmnd2_hash_algo {
+	JMND_HASH_ALGO_TOEPLITZ = 0,
+	JMND_HASH_ALGO_SYMMETRIC_TOEPLITZ,
+	JMND_HASH_ALGO_XOR,
+};
+
+enum jmnd2_rss_hash_level {
+	/**
+	 * select inner packet
+	 */
+	JMND_HASH_LEVEL_INNER_PACKET = 0,
+
+	/**
+	 * when packet has two tunnel header, use inner tunnel
+	 * when has one tunnel, use tunnel
+	 */
+	JMND_HASH_LEVEL_INNER_TUNNEL,
+
+	/**
+	 * when packet has two tunnel, use outer tunnel
+	 */
+	JMND_HASH_LEVEL_OUTER_TUNNEL,
+};
+
+int
+jmnd2_rss_reta_update(struct rte_eth_dev *dev,
+		      struct rte_eth_rss_reta_entry64 *reta_conf,
+		      uint16_t reta_size);
+
+int
+jmnd2_rss_reta_query(struct rte_eth_dev *dev,
+		     struct rte_eth_rss_reta_entry64 *reta_conf,
+		     uint16_t reta_size);
+
+int
+jmnd2_rss_hash_update(struct rte_eth_dev *dev,
+		      struct rte_eth_rss_conf *rss_conf);
+
+int
+jmnd2_rss_hash_conf_get(struct rte_eth_dev *dev,
+			struct rte_eth_rss_conf *rss_conf);
+
+int
+jmnd2_get_default_rss_config(uint64_t *rss_hash_types);
+#endif
diff --git a/drivers/net/jmnd2/jmnd2_rxtx.c b/drivers/net/jmnd2/jmnd2_rxtx.c
index a85e732ec9..90aae8677b 100644
--- a/drivers/net/jmnd2/jmnd2_rxtx.c
+++ b/drivers/net/jmnd2/jmnd2_rxtx.c
@@ -1076,6 +1076,19 @@ jmnd2_handle_cqe_event(struct jnet_queue *jq, uint16_t index)
 	jnet_doorbell_evtq(jq, 1);
 }
 
+static inline void
+jmnd2_set_rx_offload(struct rte_mbuf *mbuf, const struct jmnd2_rq_cqe_32B *cqe)
+{
+	uint64_t ol_flags = 0;
+
+	if (cqe->rss_level != 0) {
+		ol_flags |= RTE_MBUF_F_RX_RSS_HASH;
+		mbuf->hash.rss = cqe->rss_hash;
+	}
+
+	mbuf->ol_flags |= ol_flags;
+}
+
 static inline void
 jmnd2_rx_reclaim_bufs(struct jnet_queue *jq, uint16_t start_id, uint16_t end_id)
 {
@@ -1250,6 +1263,7 @@ jmnd2_dequeue_burst_rx(struct jnet_queue *jq, struct rte_mbuf **rx_pkts, uint32_
 
 		rte_prefetch0(mbuf);
 		rte_prefetch1(rte_pktmbuf_mtod(mbuf, void *));
+		jmnd2_set_rx_offload(mbuf, &cqe[used_idx]);
 		rx_pkts[i] = mbuf;
 
 		jq->rxq.next_buf_id = (id + 1) & (jq->que_nentries - 1);
diff --git a/drivers/net/jmnd2/meson.build b/drivers/net/jmnd2/meson.build
index c94c6eb895..94a619b638 100644
--- a/drivers/net/jmnd2/meson.build
+++ b/drivers/net/jmnd2/meson.build
@@ -15,6 +15,7 @@ sources = files(
         'jmnd2_features.c',
         'jmnd2_hwrm.c',
         'jmnd2_logs.c',
+        'jmnd2_rss.c',
         'jmnd2_rxtx.c',
         'jmnd2_stats.c',
 )
-- 
2.43.0

