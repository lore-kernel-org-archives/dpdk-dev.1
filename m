Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE00606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=sqR4u3bJ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B1E7D40232;
	Thu, 31 Dec 2026 03:40:33 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023126.outbound.protection.outlook.com
 [40.107.44.126])
 by mails.dpdk.org (Postfix) with ESMTPS id 16A0240203
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:40:31 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HYarBL505i5VqXrVfixuPEZUrUSVcCkkS1OpXyCGGCQ8Bau8BVEhfUcVZxVeIE6bp1qIan4yWq/oOm70+Xh+vkWy4SKs8vzM7rj4TEkxzRHECoHfcfZxrKl6jdaS0pk0U4eeNgVO+PTMGpIIeRtLF6WrOwfRMd9Z9ayfuiqSS2rx/H3sMt0za3bxEfUMVxvBNTrZq65sFsexzA9cgTN/H7Jip7ijmJ7Rgf7cxDdqeC28mrVYjNZzVyZvO+NNLQElseiL3MnpUQRE0pq1u6S58TfIDtno+4NMlbJh6He/CKPGjEXfwLAwz5kORjIcslWfgb4FuV20Y5uJuWKcM09Q8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sL/wXAMihnOz4OenPSE4Htp3rLgtZzjxhPuQ75Vh39U=;
 b=zEzeqeQRoloxuAyvZl0ifvYFnWzCGngekNlBho4JkgdmPOZYo0xPZeDEhRE99IGfi6IXCwEjHJESlQj/jUbtIEDYRHDQpc4/dPANdP8lj75pEgUGhDuxgxZj7fQYZok0I6GE4XGr9MFrelaxlQ/TY/EaLCyMz2maHgyDRjUyh5KzX5LK2qFLd2R/RD2ImSwr2njwZOiWiwn/jFWjZJdZWlmIWqIokgf4WEFdi6nYKgNzBnQJuWr57qFeoYS+kv03sxTSl1KrO3IRuqYZc/8Bpoa9+rRobllBZA3VJUkYo2T/b645xe/pUAgYu6fKHtT4stYzCIPRS9vwVQ493JK0WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sL/wXAMihnOz4OenPSE4Htp3rLgtZzjxhPuQ75Vh39U=;
 b=sqR4u3bJOCO3GfOoE89FR48KmJjxCbaFw5W6Az3CXSLLXTT/IXKMW+0qZVp2e8jH9MDUEkacyeZtompyCfOAQc7Onr1pCFXvj+8Tj0KqdTTi9jZAgO5HPD8BHshUn7Aem8076ADdn9ejFHT5ovKo429zkr+1Pm4hVRdunYNnWg3kx884kpZD6h2ErNjcxX0S9tF9i2WGiSGnQE+lrHU6pMPVFOo7EDJMZDvnAiyicldX0q3akcAftEx30Ywye8mh/3KubTOm7UZ3p36lHmxc9gOjDIhlAJExFKICACmPjvVHHebn91Lg8pG0HMHwXaSN/IYRCyZNlZzu8IiAh/cBCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by KL1PR06MB6346.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:40:25 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:40:25 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 06/15] common/jmnd2: add device commands
Date: Thu, 31 Dec 2026 10:39:07 +0800
Message-ID: <20261231023917.245044-7-jayden.tian@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR03CA0110.apcprd03.prod.outlook.com
 (2603:1096:4:182::6) To TY0PR06MB5305.apcprd06.prod.outlook.com
 (2603:1096:400:210::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|KL1PR06MB6346:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4a8ce38a-5756-46e6-bcbb-ef7c1ece8928
request-id: 4e11eefc-601b-4a4a-f52e-08df66e76c61
X-MS-Office365-Filtering-Correlation-Id: 4e11eefc-601b-4a4a-f52e-08df66e76c61
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|52116014|376014|366016|23010399003|1800799024|56012099006|6133799003|3023799007|55112099003|22082099003|18002099003|261022075727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261021133027099003|261021135927099003|261021130227099003|261022113327099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261102130727099003|261009223027099003|261026135527099003|261026130827099003|261026121527099003|261022115727099003|38350700014|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: keb1mkRbvH7kKYJW+AOVZpMHQ6ej8o7LHaAfDIj57LrSGnlJDUa4UnBedt2iFwg4d6iROx/Qmge7TT1bxqWXj9SPf/pF5sdyXOATkAXZtufy0AfKZ38IbfQ1xVF9VrTGK+u21XArPvtPNb9fO1Vbi38XcpN5VWAUUZm1p8G4/qy43y8o5/BUeAXdDVGW7Q6DpZspNKwRcxBjGBFwoZWc6boJDH16lXfH1yPf9R4TZS1CwGNighexOi6z2F5eJFVILq0mJZhotFuetd5uO1ptPsSTbLOclPYLM/6kRV/9Yrm/rUfsYkahXjdbPOcd5ZUy9T77oigxGOfeB17joaSIFM/HaHeLXzlR/LItYYPxTLsfkhd/V1FAJEEK+N87dSs3Y07lgxUtS0Pbe+MFS8C2CFat65rls05lLAlolq03A5PbA+z0IBAyKm3tOrjb3E4ltGnrnXbUlHyu8GwGXyM6G2FUe+p42+D0Yqe1F9YazpQPs6eVaeXINJKtvaZ+4HzIVn76LbrGwoiyzJ8/78xhTHLgzBJlnB18qewKaf6m2xmYkxNGpx/GTIa/rWzh4owNWMS0ULXg/36akrZrmDnxcAaMp5aZnetSqe2iHh8ptA+1KZPVbIo6jTBXC6vpJ9G0m1eZ7ZodQnNAGlOz/naXfdmT43U1HK2KA1Cxnfz/XAQq7SrDBS6K19X7FKse6VbSKNyUfulR/+J4KydHdHgSqNR8Co5tcZLQI8JzTOMcIMo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(52116014)(376014)(366016)(23010399003)(1800799024)(56012099006)(6133799003)(3023799007)(55112099003)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021133027099003)(261021135927099003)(261021130227099003)(261022113327099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261102130727099003)(261009223027099003)(261026135527099003)(261026130827099003)(261026121527099003)(261022115727099003)(38350700014)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vS0SCaCL17egQPKrCaK1CiHmKoyDJ8m9dKoPiXxr0D1ycpdhjBgd0ks9HLJO?=
 =?us-ascii?Q?NdU8HVDk/Fs8ZSgRNUQMkvnVTMQOvCT6iiTsl58/D+e9aAm6aPhMc/8Kdovk?=
 =?us-ascii?Q?IEb4hDDY8MXiehVsZN1Fb0BHemWV7SBkJGmX/z6apFE7pPQUDmyblSxRrK9K?=
 =?us-ascii?Q?4YObvWZJpDCGXUwePgjwuEzel+t7p+pCga83gskkFPmWHx2cmOHCt8a8KwmS?=
 =?us-ascii?Q?q1qvqgxfjvM4yN9hyIR1d5saukP/vUC9ixLHLP/oE1sRNnfG7jKRo/7J+sRO?=
 =?us-ascii?Q?aSY6pyr1NN0dSlXyTiQ/HkpfZJ4GXavyNWvRV8nbKXKTRu188D4dw/1wUlHc?=
 =?us-ascii?Q?sainhSjVyh6FEf21wm0cqhDJi3YdXgFw2wn4lxG17u690FwpMoUTOFLTN7JB?=
 =?us-ascii?Q?F236K5tQ/nf29j2PqVV0Rmu7OZr+CC2hcYVIiTxk733IaOAFMI92mDQ2ftvN?=
 =?us-ascii?Q?VVPDfLEgjhehJ0kt9QGz9aohWyRm4VWVu9dvdn4gEbq3C3ZJYmLP7YQ8oJLZ?=
 =?us-ascii?Q?Ckd2ouJvStCVm8INaofKGGKWencytbFK20LSP7mXqIhUv5e2iwxk5XmejqOU?=
 =?us-ascii?Q?rTOTAuBf2KNwm3UV27JBDvEh5Cw0X8L0i6e8ZV26iOe6MyyYPsi+jbt5cYWi?=
 =?us-ascii?Q?j35UZKOueMsfTPyen5UggsQPsKyZjJYWZnyzQjGnDLbJVaeXLv5i45mxULka?=
 =?us-ascii?Q?yQqQJXMHHiLB295I4IDRRkGEIFfiDXQNqpzlmNr+zTeKSwH1hWVBcyWJlmc6?=
 =?us-ascii?Q?z7CnxM1Nl7xZFsZvdWMum+vUYcUd5PohaYIFLSSLy31IiwHZtyJEWWuSuivp?=
 =?us-ascii?Q?GNFVHnJlYO42pmuOa6WF9jr401yOlTbAm6WMyvCqedJY1lDukD/RyNByI07b?=
 =?us-ascii?Q?ttBO5YmuM/ZnSD/sugTF0QCaVJjurArAKjtH27dlcL1zB7XevbPW3yWbaJon?=
 =?us-ascii?Q?eJdH+iAELFHXEeK0AT816TlgUNFMB9Ita72iJvRmDoON9UQ0nNTlJdbVGVtY?=
 =?us-ascii?Q?yt2wOBqvVaHu6GOCpg7Q/FpoK5LR4OEgAUN0Sohx1+bqMCJFAYDdpdayaUil?=
 =?us-ascii?Q?LY61QyAmOVZyUpWtIxElyvRD8YKfCQhTKXtHoBEjCGO/JXLfs5KZ1VfStV6S?=
 =?us-ascii?Q?vDoLXhxKeZwWOhdNtVff4pEteFfQrgVlFB6GllYJnHrvKSNW9s4lz8UPWp/k?=
 =?us-ascii?Q?hV5bteHRDaEsCPCHZZUOzsi0IWPXMzYq2g+XlDDxxVtuDTpByYexrv1mlqN+?=
 =?us-ascii?Q?BjyHVH9ufWFL4r8YaQ4TdNe4NTWN8laILAWovucX9j2oVipIgcUtEEIEsdAS?=
 =?us-ascii?Q?mWB+863Z5ouoFwonuo9+A1dzVC/VTkf6DwsGyVOJHNN/+S2c5S7v6hjWAO85?=
 =?us-ascii?Q?/meGyGfxWHIghRcJPi26jm4+iIuZUjt/iFWbLDZEYyHPCssO/eaac3I6QWP1?=
 =?us-ascii?Q?h1xnU9tboSoNjvWSaE6oB0X6x4Dsft/lnnskNjJKssck7wvyavFdv0HCsnDy?=
 =?us-ascii?Q?wZPiLGGZhXsevSNvNYbz0TVfv7eDHb30JIsCaGk4v/uHgqbowiQNtwHuPbq5?=
 =?us-ascii?Q?XZqSrqsCnVA8xJ8G4AglwYax/HI6EcKPPWIoY+3S0fqIPdYQzQUAndK9uu74?=
 =?us-ascii?Q?VDc0XGyPi3K0a8zg1MahjETNmOE/o/HWdPTebsCQmtSYnLM1fEGAgEuCc5Wc?=
 =?us-ascii?Q?rd/Lp+ZBr0bza/2n7hMNBzAZWBas5uaoIc2RZdKy5Vrp+uXkTmSk3u4OLIca?=
 =?us-ascii?Q?KBHs0TPnKvMNNpv3kaTyJQSgmPTR/fg=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e11eefc-601b-4a4a-f52e-08df66e76c61
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:40:25.5604 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LnID9JeWVZMrZBgsox0E4ogTeVXVks8GdTF58+8kOTbhCuvc1S3qSHImQyewDg8dRRoEShc2+nzLYbnAKRqKJ9qN3k31ooBNDbj6QWpI730=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6346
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

Add the firmware command definitions and the wrappers used by the
net driver: device attributes and capabilities, feature negotiation,
CQE and interrupt aggregation templates, queue management, MTU, RSS,
link, L2 filter and vport context.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 drivers/common/jmnd2/jmnd2_common_chl.c       |  87 +++
 drivers/common/jmnd2/jmnd2_common_chl.h       |  24 +
 drivers/common/jmnd2/jmnd2_dev_cmds.c         | 701 ++++++++++++++++++
 drivers/common/jmnd2/jmnd2_dev_cmds.h         | 203 +++++
 .../common/jmnd2/jnet_channel/jmnd2_cmd_api.c |  15 +
 .../common/jmnd2/jnet_channel/jmnd2_cmd_api.h |  18 +
 drivers/common/jmnd2/jnet_cmd/jnet_cmd_enum.h | 114 +++
 .../common/jmnd2/jnet_cmd/jnet_cmd_struct.h   | 407 ++++++++++
 drivers/common/jmnd2/meson.build              |   4 +-
 9 files changed, 1572 insertions(+), 1 deletion(-)
 create mode 100644 drivers/common/jmnd2/jmnd2_common_chl.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_chl.h
 create mode 100644 drivers/common/jmnd2/jmnd2_dev_cmds.c
 create mode 100644 drivers/common/jmnd2/jmnd2_dev_cmds.h
 create mode 100644 drivers/common/jmnd2/jnet_cmd/jnet_cmd_enum.h
 create mode 100644 drivers/common/jmnd2/jnet_cmd/jnet_cmd_struct.h

diff --git a/drivers/common/jmnd2/jmnd2_common_chl.c b/drivers/common/jmnd2/jmnd2_common_chl.c
new file mode 100644
index 0000000000..f8b289a354
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_chl.c
@@ -0,0 +1,87 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+
+#include <errno.h>
+#include <string.h>
+
+#include <eal_export.h>
+#include <rte_spinlock.h>
+
+#include "jmnd2_common_chl.h"
+#include "jmnd2_common_logs.h"
+
+/* jmnd cmd send
+ * b: block
+ * c: copy
+ * r: raw
+ */
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_send_bcr)
+int
+jmnd2_cmd_send_bcr(struct jmnd_cmd_channel *channel,
+		  void *input, uint32_t input_len,
+		  void *output, uint32_t *out_len)
+{
+	int32_t ret;
+
+	rte_spinlock_lock(&channel->lock);
+
+	ret = jmnd2_cmd_send(channel, input, input_len, *out_len);
+
+	if (ret != 0) {
+		JMND2_COMMON_LOG(WARNING, "cmd send error!");
+		rte_spinlock_unlock(&channel->lock);
+		jmnd2_cmd_set_status_and_error_type(output,
+						   CMD_SEND_STAT_SEND_ERR, 0);
+		return -EIO;
+	}
+	ret = jmnd2_cmd_poll_result(channel, output, (int32_t *)out_len);
+	if (ret != 0) {
+		JMND2_COMMON_LOG(WARNING, "cmd poll result err %d!", ret);
+		ret = -EIO;
+	}
+
+	rte_spinlock_unlock(&channel->lock);
+
+	return ret;
+}
+
+int
+jmnd2_cmd_internal(struct jmnd_cmd_channel *cmd_channel,
+		  uint16_t cmd_id, uint16_t cmd_op,
+		  void *input, uint32_t input_len,
+		  void *output, uint32_t expect_out_len)
+{
+	int ret;
+	uint32_t out_len = expect_out_len;
+	struct jmnd_cmd_input_header *in_hdr = NULL;
+	struct jmnd_cmd_output_header *out_hdr = NULL;
+
+	in_hdr = (struct jmnd_cmd_input_header *)input;
+	out_hdr = (struct jmnd_cmd_output_header *)output;
+
+	memset(output, 0, expect_out_len);
+	in_hdr->command_id = cmd_id;
+	in_hdr->command_op = cmd_op;
+
+	ret = jmnd2_cmd_send_bcr(cmd_channel, input, input_len, output, &out_len);
+	if (ret) {
+		JMND2_COMMON_LOG(WARNING, "send cmd 0x%x, op %u err %d", cmd_id, cmd_op, ret);
+		return ret;
+	}
+
+	if (out_hdr->status) {
+		JMND2_COMMON_LOG(WARNING, "cmd 0x%x, op %u return status %u, err_type %u",
+			     cmd_id, cmd_op, out_hdr->status, out_hdr->error_type);
+		return -EIO;
+	}
+
+	if (out_len != expect_out_len) {
+		JMND2_COMMON_LOG(WARNING, "cmd 0x%x, op %u out len %u != expected len %u",
+			     cmd_id, cmd_op, out_len, expect_out_len);
+		return -EBADMSG;
+	}
+
+	return 0;
+}
diff --git a/drivers/common/jmnd2/jmnd2_common_chl.h b/drivers/common/jmnd2/jmnd2_common_chl.h
new file mode 100644
index 0000000000..fcbc0413a7
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_common_chl.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_COMMON_CHL_H_
+#define _JMND2_COMMON_CHL_H_
+
+#include <stdint.h>
+
+#include <rte_compat.h>
+
+#include "jmnd2_cmd_api.h"
+
+__rte_internal
+int
+jmnd2_cmd_send_bcr(struct jmnd_cmd_channel *channel, void *input, uint32_t input_len, void *output,
+		uint32_t *out_len);
+
+int
+jmnd2_cmd_internal(struct jmnd_cmd_channel *cmd_channel,
+		  uint16_t cmd_id, uint16_t cmd_op,
+		  void *input, uint32_t input_len,
+		  void *output, uint32_t expect_out_len);
+#endif
diff --git a/drivers/common/jmnd2/jmnd2_dev_cmds.c b/drivers/common/jmnd2/jmnd2_dev_cmds.c
new file mode 100644
index 0000000000..a1887fd56e
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_dev_cmds.c
@@ -0,0 +1,701 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#include <errno.h>
+#include <stdint.h>
+#include <string.h>
+
+#include <eal_export.h>
+
+#include "jmnd2_common_chl.h"
+#include "jmnd2_common_logs.h"
+#include "jmnd2_dev_cmds.h"
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_dev_attr)
+int
+jmnd2_cmd_get_dev_attr(struct jmnd_cmd_channel *cmd_channel,
+			  struct jmnd_input_dev_attr *cmd_in,
+			  struct jmnd_output_dev_attr *cmd_out)
+{
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_GET_DEV_ATTR, 0,
+				 cmd_in,
+				 sizeof(struct jmnd_input_dev_attr),
+				 cmd_out,
+				 sizeof(struct jmnd_output_dev_attr));
+
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_dev_link_attr)
+int
+jmnd2_cmd_get_dev_link_attr(struct jmnd_cmd_channel *cmd_channel,
+			       struct jmnd_input_dev_attr *cmd_in,
+			       struct jmnd_output_dev_attr *cmd_out)
+{
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_GET_DEV_ATTR, 1,
+				 cmd_in,
+				 sizeof(struct jmnd_input_dev_attr),
+				 cmd_out,
+				 sizeof(struct jmnd_output_dev_attr));
+
+}
+
+static bool
+jmnd_dev_cap_type_valid(enum jmnd_dev_cap_type type)
+{
+	return (unsigned int)type <= JMND_DEV_CAP_IPSEC;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_dev_cap)
+int
+jmnd2_cmd_get_dev_cap(struct jmnd_cmd_channel *cmd_channel,
+		     enum jmnd_dev_cap_type type, uint16_t sfi,
+		     uint32_t cap_len, uint8_t *cap)
+{
+	struct jmnd_dev_cap_get_cmd_in cmd_in = {0};
+	struct jmnd_dev_cap_get_cmd_out cmd_out = {0};
+	uint32_t expect_out_size;
+	uint32_t out_size;
+	int ret;
+
+	if (cmd_channel == NULL || !jmnd_dev_cap_type_valid(type) || cap == NULL ||
+	    cap_len == 0 || cap_len > JMND_DEV_CAP_MAX_LEN)
+		return -EINVAL;
+
+	memset(cap, 0, cap_len);
+
+	cmd_in.header.command_id = JMND_OPC_DEV_CAPABILITY;
+	cmd_in.header.command_op = JMND_DEV_CAP_OP_GET;
+	cmd_in.info.type_id = type;
+	cmd_in.info.sfi = sfi;
+	expect_out_size = sizeof(cmd_out) - sizeof(cmd_out.cap) + cap_len;
+	out_size = expect_out_size;
+
+	ret = jmnd2_cmd_send_bcr(cmd_channel, &cmd_in, sizeof(cmd_in),
+				&cmd_out, &out_size);
+	if (ret != 0 || cmd_out.header.status != 0) {
+		JMND2_COMMON_LOG(DEBUG,
+				"get dev cap failed: type=%u sfi=%u ret=%d status=%u err_type=%u",
+				type, sfi, ret, cmd_out.header.status,
+				cmd_out.header.error_type);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	if (out_size != expect_out_size || cmd_out.len != cap_len) {
+		JMND2_COMMON_LOG(DEBUG,
+				"get dev cap length mismatch: type=%u expect=%u actual_out=%u actual_cap=%u",
+				type, expect_out_size, out_size, cmd_out.len);
+		return -EBADMSG;
+	}
+
+	memcpy(cap, cmd_out.cap, cap_len);
+
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_dev_data)
+int
+jmnd2_cmd_set_dev_data(struct jmnd_cmd_channel *cmd_channel,
+			  void *in_mem, void *out_mem,
+			  uint16_t cmd_id, uint16_t cmd_op,
+			  void *cmd_data, uint32_t cmd_len)
+{
+	uint32_t cmd_in_size;
+	uint32_t out_size = sizeof(struct jmnd_cmd_output_header);
+	struct jmnd_cmd_input_header *cmd_in = in_mem;
+	struct jmnd_cmd_output_header *cmd_out = out_mem;
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_COMMON_LOG(ERR, "invalid cmd buffer (in_null=%d, out_null=%d)",
+				 cmd_in == NULL, cmd_out == NULL);
+		return -EINVAL;
+	}
+
+	if ((cmd_len > 0 && cmd_data == NULL) ||
+	    cmd_len > UINT32_MAX - sizeof(struct jmnd_cmd_input_header)) {
+		JMND2_COMMON_LOG(ERR, "invalid cmd_len %u", cmd_len);
+		return -EINVAL;
+	}
+	cmd_in_size = sizeof(struct jmnd_cmd_input_header) + cmd_len;
+
+	cmd_in->command_id = cmd_id;
+	cmd_in->command_op = cmd_op;
+	if (cmd_len > 0 && cmd_data != NULL)
+		memcpy(jmnd_cmd_in_data(cmd_in), cmd_data, cmd_len);
+	ret = jmnd2_cmd_send_bcr(cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+				cmd_in->command_id, cmd_in->command_op,
+				ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	JMND2_COMMON_LOG(DEBUG, "cmd set dev! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+			cmd_in->command_id, cmd_in->command_op,
+			ret, cmd_out->status);
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_dev_data)
+int
+jmnd2_cmd_get_dev_data(struct jmnd_cmd_channel *cmd_channel,
+			  void *in_mem, void *out_mem,
+			  uint16_t cmd_id, uint16_t cmd_op,
+			  uint32_t out_len, void *out_data)
+{
+	uint32_t cmd_in_size = sizeof(struct jmnd_cmd_input_header);
+	uint32_t expect_out_size;
+	uint32_t out_size;
+	struct jmnd_cmd_input_header *cmd_in = in_mem;
+	struct jmnd_cmd_output_header *cmd_out = out_mem;
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_COMMON_LOG(ERR, "invalid cmd buffer (in_null=%d, out_null=%d)",
+				 cmd_in == NULL, cmd_out == NULL);
+		return -EINVAL;
+	}
+
+	if ((out_len > 0 && out_data == NULL) ||
+	    out_len > UINT32_MAX - sizeof(struct jmnd_cmd_output_header)) {
+		JMND2_COMMON_LOG(ERR, "invalid out_len %u", out_len);
+		return -EINVAL;
+	}
+	expect_out_size = sizeof(struct jmnd_cmd_output_header) + out_len;
+	out_size = expect_out_size;
+
+	cmd_in->command_id = cmd_id;
+	cmd_in->command_op = cmd_op;
+	ret = jmnd2_cmd_send_bcr(cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+				cmd_in->command_id, cmd_in->command_op,
+				ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	if (out_size < expect_out_size) {
+		JMND2_COMMON_LOG(ERR, "cmd %u short response: out_size=%u expect=%u",
+				cmd_in->command_id, out_size, expect_out_size);
+		return -EBADMSG;
+	}
+
+	if (out_len > 0)
+		memcpy(out_data, jmnd_cmd_out_data(cmd_out), out_len);
+	JMND2_COMMON_LOG(DEBUG, "cmd get dev! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+			cmd_in->command_id, cmd_in->command_op,
+			ret, cmd_out->status);
+
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_dev_val)
+int
+jmnd2_cmd_get_dev_val(struct jmnd_cmd_channel *cmd_channel,
+			 void *in_mem, void *out_mem,
+			 uint16_t cmd_id, uint16_t cmd_op,
+			 uint32_t *in_val, uint32_t *out_val)
+{
+	uint32_t cmd_in_size = sizeof(struct jmnd_cmd_input_header) + sizeof(*in_val);
+	uint32_t expect_out_size = sizeof(struct jmnd_cmd_output_header) + sizeof(*out_val);
+	uint32_t out_size = expect_out_size;
+	struct jmnd_cmd_input_header *cmd_in = in_mem;
+	struct jmnd_cmd_output_header *cmd_out = out_mem;
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL || in_val == NULL || out_val == NULL) {
+		JMND2_COMMON_LOG(ERR,
+				 "invalid cmd buffer (in=%d, out=%d, in_val=%d, out_val=%d)",
+				 cmd_in == NULL, cmd_out == NULL,
+				 in_val == NULL, out_val == NULL);
+		return -EINVAL;
+	}
+
+	cmd_in->command_id = cmd_id;
+	cmd_in->command_op = cmd_op;
+	memcpy(jmnd_cmd_in_data(cmd_in), in_val, sizeof(*in_val));
+	ret = jmnd2_cmd_send_bcr(cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd=%u,op=%u, get_val err(%d,%d).", cmd_id,
+				cmd_op, ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	if (out_size < expect_out_size) {
+		JMND2_COMMON_LOG(ERR, "cmd %u short response: out_size=%u expect=%u",
+				cmd_in->command_id, out_size, expect_out_size);
+		return -EBADMSG;
+	}
+
+	memcpy(out_val, jmnd_cmd_out_data(cmd_out), sizeof(*out_val));
+
+	JMND2_COMMON_LOG(DEBUG, "cmd=%u,op=%u, get_val success val=%u.", cmd_id,
+			cmd_op, *out_val);
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_net_feature)
+int
+jmnd2_cmd_get_net_feature(struct jmnd_cmd_channel *cmd_channel, uint16_t sfi,
+			 uint16_t cmd_op, uint16_t *en)
+{
+	int ret;
+	struct jmnd_cmd_dev_feature_input cmd_in = {0};
+	struct jmnd_cmd_dev_feature_output cmd_out = {0};
+
+	cmd_in.sfi = sfi;
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_GET_FEATURE_STATE, cmd_op, &cmd_in,
+				sizeof(struct jmnd_cmd_dev_feature_input), &cmd_out,
+				sizeof(struct jmnd_cmd_dev_feature_output));
+	if (ret != 0)
+		return ret;
+
+	*en = cmd_out.en;
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_dev_cqe_templ)
+int
+jmnd2_cmd_set_dev_cqe_templ(struct jmnd_cmd_channel *cmd_channel, uint16_t cmd_op,
+			   struct jmnd_set_cqe_agg_templ *cqe_templ)
+{
+	struct jmnd_cmd_set_cqe_agg_templ_input cmd_in = {0};
+	struct jmnd_cmd_set_agg_templ_output cmd_out = {0};
+
+	memcpy(&cmd_in.cqe_templ, cqe_templ, sizeof(struct jmnd_set_cqe_agg_templ));
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_SETUP_CQE_AGG_TEMPL, cmd_op, &cmd_in,
+				 sizeof(struct jmnd_cmd_set_cqe_agg_templ_input), &cmd_out,
+				 sizeof(struct jmnd_cmd_set_agg_templ_output));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_dev_intr_templ)
+int
+jmnd2_cmd_set_dev_intr_templ(struct jmnd_cmd_channel *cmd_channel, uint16_t cmd_op,
+			    struct jmnd_set_intr_agg_templ *intr_templ)
+{
+	struct jmnd_cmd_set_intr_agg_templ_input cmd_in = {0};
+	struct jmnd_cmd_set_agg_templ_output cmd_out = {0};
+
+	memcpy(&cmd_in.intr_templ, intr_templ, sizeof(struct jmnd_set_intr_agg_templ));
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_SETUP_INTR_AGG_TEMPL, cmd_op, &cmd_in,
+				 sizeof(struct jmnd_cmd_set_intr_agg_templ_input), &cmd_out,
+				 sizeof(struct jmnd_cmd_set_agg_templ_output));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_dev_unbind_templates)
+int
+jmnd2_cmd_dev_unbind_templates(struct jmnd_cmd_channel *cmd_channel, uint16_t cmd_id,
+			      uint16_t cmd_op, uint16_t sfi)
+{
+	struct jmnd_cmd_unbind_agg_templ_input cmd_in = { 0 };
+	struct jmnd_cmd_output_header cmd_out = { 0 };
+
+	cmd_in.sfi = sfi;
+	return jmnd2_cmd_internal(cmd_channel, cmd_id, cmd_op, &cmd_in,
+				 sizeof(struct jmnd_cmd_unbind_agg_templ_input), &cmd_out,
+				 sizeof(struct jmnd_cmd_output_header));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_mtu)
+int
+jmnd2_cmd_set_mtu(struct jmnd_cmd_channel *cmd_channel,
+		     struct jmnd_cmd_mtu_set_info *mtu_info)
+{
+	struct jmnd_mtu_set_cmd_in cmd_in = {0};
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	memcpy(&cmd_in.mtu_info, mtu_info, sizeof(struct jmnd_cmd_mtu_set_info));
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_MTU, 0, &cmd_in, sizeof(cmd_in),
+				 &cmd_out, sizeof(cmd_out));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_traffic_en)
+int
+jmnd2_cmd_set_traffic_en(struct jmnd_cmd_channel *cmd_channel,
+			    struct jmnd_cmd_traffic_en_set_info *traffic_en_info)
+{
+	struct jmnd_traffic_en_set_cmd_in cmd_in = {0};
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	memcpy(&cmd_in.traffic_en_info, traffic_en_info,
+		   sizeof(struct jmnd_cmd_traffic_en_set_info));
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_PORT_TRAFFIC_EN, 0,
+			     &cmd_in, sizeof(cmd_in), &cmd_out, sizeof(cmd_out));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_speed_duplex)
+int
+jmnd2_cmd_set_speed_duplex(struct jmnd_cmd_channel *cmd_channel,
+			      struct jmnd_cmd_speed_duplex_set_info *speed_duplex_info)
+{
+	struct jmnd_speed_duplex_set_cmd_in cmd_in = {0};
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	memcpy(&cmd_in.speed_duplex_info, speed_duplex_info,
+		   sizeof(struct jmnd_cmd_speed_duplex_set_info));
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_PORT_SPEED_DUPLEX, 0, &cmd_in,
+			     sizeof(cmd_in), &cmd_out, sizeof(cmd_out));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_speed_duplex)
+int
+jmnd2_cmd_get_speed_duplex(struct jmnd_cmd_channel *cmd_channel,
+			      void *in_mem, void *out_mem,
+			      struct jmnd_in_ctx_speed_duplex *in_info,
+			      struct jmnd_out_ctx_speed_duplex *out_info)
+{
+	uint32_t cmd_in_size = sizeof(struct jmnd_cmd_input_header) + sizeof(*in_info);
+	uint32_t expect_out_size = sizeof(struct jmnd_cmd_output_header) + sizeof(*out_info);
+	uint32_t out_size = expect_out_size;
+	struct jmnd_cmd_input_header *cmd_in = in_mem;
+	struct jmnd_cmd_output_header *cmd_out = out_mem;
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_COMMON_LOG(ERR, "invalid cmd buffer (in_null=%d, out_null=%d)",
+				 cmd_in == NULL, cmd_out == NULL);
+		return -EINVAL;
+	}
+
+	cmd_in->command_id = JMND_OPC_GET_PORT_SPEED_DUPLEX;
+	cmd_in->command_op = 0;
+	memcpy(jmnd_cmd_in_data(cmd_in), in_info, sizeof(*in_info));
+
+	ret = jmnd2_cmd_send_bcr(cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+				cmd_in->command_id, cmd_in->command_op,
+				ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	if (out_size < expect_out_size) {
+		JMND2_COMMON_LOG(ERR, "cmd %u short response: out_size=%u expect=%u",
+				cmd_in->command_id, out_size, expect_out_size);
+		return -EBADMSG;
+	}
+
+	memcpy(out_info, jmnd_cmd_out_data(cmd_out), sizeof(*out_info));
+	JMND2_COMMON_LOG(DEBUG, "cmd speed_duplex! [cmd_id=%u,op=%u] ret=%d,status=%d.",
+			cmd_in->command_id, cmd_in->command_op,
+			ret, cmd_out->status);
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_fw_queue_enable)
+int
+jmnd2_cmd_fw_queue_enable(struct jmnd_cmd_channel *cmd_channel,
+			     void *in_mem, void *out_mem,
+			     uint16_t vnic_id, uint16_t qid, uint16_t enable)
+{
+	uint32_t input_size = sizeof(struct jmnd_cmd_input_header) +
+			      sizeof(struct jmnd_cmd_qid_set_info);
+	uint32_t expect_out_size = sizeof(struct jmnd_cmd_output_header) +
+				   sizeof(struct jmnd_cmd_io_queue_result);
+	uint32_t out_size = expect_out_size;
+	struct jmnd_cmd_input_header *cmd_in = in_mem;
+	struct jmnd_cmd_output_header *cmd_out = out_mem;
+	struct jmnd_cmd_io_queue_result *out_result;
+	struct jmnd_cmd_qid_set_info qid_set_info = {0};
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_COMMON_LOG(ERR, "invalid cmd buffer (in_null=%d, out_null=%d)",
+				 cmd_in == NULL, cmd_out == NULL);
+		return -EINVAL;
+	}
+
+	if (enable)
+		cmd_in->command_id = JMND_OPC_ENABLE_QUEUE;
+	else
+		cmd_in->command_id = JMND_OPC_DISABLE_QUEUE;
+	cmd_in->command_op = 1;
+	qid_set_info.sfi = vnic_id;
+	qid_set_info.qid = qid;
+	memcpy(jmnd_cmd_in_data(cmd_in), &qid_set_info, sizeof(qid_set_info));
+
+	ret = jmnd2_cmd_send_bcr(cmd_channel, cmd_in, input_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0) {
+		JMND2_COMMON_LOG(ERR, "set queue_enable failed ret=%d, status=%d",
+				ret, cmd_out->status);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	if (out_size < expect_out_size) {
+		JMND2_COMMON_LOG(ERR, "cmd %u short response: out_size=%u expect=%u",
+				cmd_in->command_id, out_size, expect_out_size);
+		return -EBADMSG;
+	}
+
+	out_result = (struct jmnd_cmd_io_queue_result *)jmnd_cmd_out_data(cmd_out);
+	if (out_result->op_result != JMND_QUEUE_OP_SUCCESS) {
+		JMND2_COMMON_LOG(ERR, "in_qid:%u, cmd=0x%x err!out_result=%u,q=%u,state=%u.",
+				qid, cmd_in->command_id, out_result->op_result,
+				out_result->qid, out_result->state);
+		return -EIO;
+	}
+
+	JMND2_COMMON_LOG(DEBUG, "in_qid:%u, cmd=0x%x success!out_result=%u,q=%u,state=%u.",
+			qid, cmd_in->command_id, out_result->op_result,
+			out_result->qid, out_result->state);
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_rss)
+int
+jmnd2_cmd_set_rss(struct jmnd_cmd_channel *cmd_channel,
+		     struct jmnd_rss_info *rss)
+{
+	struct jmnd_input_rss cmd_in = {0};
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	memcpy(&cmd_in.rss, rss, sizeof(struct jmnd_rss_info));
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_RX_RSS, 0,
+				 &cmd_in,
+				 sizeof(struct jmnd_input_rss),
+				 &cmd_out,
+				 sizeof(struct jmnd_cmd_output_header));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_get_permanent_mac)
+int
+jmnd2_cmd_get_permanent_mac(struct jmnd_cmd_channel *cmd_channel,
+			       struct jmnd_input_get_permanet_mac *in,
+			       struct jmnd_output_get_permanet_mac *out)
+{
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_GET_PERMANET_MAC, 0,
+				 in,
+				 sizeof(struct jmnd_input_get_permanet_mac),
+				 out,
+				 sizeof(struct jmnd_output_get_permanet_mac));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_rx_mode)
+int
+jmnd2_cmd_set_rx_mode(struct jmnd_cmd_channel *cmd_channel,
+			 struct jmnd_rx_mode *rx_mode,
+			 uint16_t op)
+{
+	struct jmnd_input_rx_mode cmd_in = {0};
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	memcpy(&cmd_in.rx_mode, rx_mode, sizeof(struct jmnd_rx_mode));
+	return jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_VPORT_RX_MODE, op,
+				 &cmd_in,
+				 sizeof(struct jmnd_input_rx_mode),
+				 &cmd_out,
+				 sizeof(struct jmnd_cmd_output_header));
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_l2_filter)
+int
+jmnd2_cmd_set_l2_filter(struct jmnd_cmd_channel *cmd_channel,
+			 struct jmnd_l2_filter_data *l2_filter)
+{
+	int ret;
+	struct jmnd_cmd_l2_filter cmd_in = {0};
+	struct jmnd_cmd_l2_filter_out cmd_out = {0};
+
+	memcpy(&cmd_in.data, l2_filter, sizeof(struct jmnd_l2_filter_data));
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_L2_FILETER,
+				 JMND_MAC_ADD,
+				 &cmd_in,
+				 sizeof(struct jmnd_cmd_l2_filter),
+				 &cmd_out,
+				 sizeof(cmd_out));
+	if (ret != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%u.",
+				JMND_OPC_SET_L2_FILETER, JMND_MAC_ADD,
+				ret, cmd_out.header.status);
+		return ret;
+	}
+
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_l2_filter_rx_flag)
+int
+jmnd2_cmd_set_l2_filter_rx_flag(struct jmnd_cmd_channel *cmd_channel,
+				   struct jmnd_cmd_l2filter_rx_flag *rx_flag)
+{
+	int ret;
+	struct jmnd_cmd_l2_filter_rx_flag cmd_in = {0};
+	struct jmnd_cmd_l2_filter_rx_flag_out cmd_out = {0};
+
+	memcpy(&cmd_in.data, rx_flag, sizeof(struct jmnd_cmd_l2filter_rx_flag));
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_L2_FILETER,
+				 JMND_SET_RX_FLAG,
+				 &cmd_in,
+				 sizeof(struct jmnd_cmd_l2_filter_rx_flag),
+				 &cmd_out,
+				 sizeof(cmd_out));
+	if (ret != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%u.",
+				JMND_OPC_SET_L2_FILETER, JMND_SET_RX_FLAG,
+				ret, cmd_out.header.status);
+		return ret;
+	}
+
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_reset_l2_filter)
+int
+jmnd2_cmd_reset_l2_filter(struct jmnd_cmd_channel *cmd_channel,
+			 struct jmnd_l2_filter_reset_t *l2_reset)
+{
+	int ret;
+	struct jmnd_cmd_l2_filter_reset cmd_in = {0};
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	memcpy(&cmd_in.reset, l2_reset, sizeof(struct jmnd_l2_filter_reset_t));
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_RESET_L2_FILETER,
+				 0,
+				 &cmd_in,
+				 sizeof(struct jmnd_cmd_l2_filter_reset),
+				 &cmd_out,
+				 sizeof(struct jmnd_cmd_output_header));
+	if (ret != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%u.",
+				JMND_OPC_RESET_L2_FILETER, 0,
+				ret, cmd_out.status);
+		return ret;
+	}
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_del_l2_filter)
+int
+jmnd2_cmd_del_l2_filter(struct jmnd_cmd_channel *cmd_channel,
+			 struct jmnd_l2_filter_data *l2_filter)
+{
+	int ret;
+	struct jmnd_cmd_l2_filter cmd_in = {0};
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	memcpy(&cmd_in.data, l2_filter, sizeof(struct jmnd_l2_filter_data));
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_L2_FILETER,
+				 JMND_MAC_DEL,
+				 &cmd_in,
+				 sizeof(struct jmnd_cmd_l2_filter),
+				 &cmd_out,
+				 sizeof(struct jmnd_cmd_output_header));
+	if (ret != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%u.",
+				JMND_OPC_SET_L2_FILETER, JMND_MAC_DEL,
+				ret, cmd_out.status);
+		return ret;
+	}
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_vport_context)
+int
+jmnd2_cmd_set_vport_context(struct jmnd_cmd_channel *cmd_channel,
+			 struct jmnd_cmd_vport_ctx_upd *vport_ctx,
+			uint32_t len)
+{
+	int ret;
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_VPORT_CTX_UPD,
+				 JMND_VPORT_CONTEXT_OP_USER,
+				 (void *)vport_ctx,
+				 len,
+				 &cmd_out,
+				 sizeof(struct jmnd_cmd_output_header));
+	if (ret != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%u.",
+				JMND_OPC_SET_VPORT_CTX_UPD, JMND_VPORT_CONTEXT_OP_USER,
+				ret, cmd_out.status);
+		return ret;
+	}
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_clean_vport_context)
+int
+jmnd2_cmd_clean_vport_context(struct jmnd_cmd_channel *cmd_channel,
+				 struct jmnd_cmd_vport_ctx_upd *vport_ctx,
+				 uint32_t len)
+{
+	int ret;
+	struct jmnd_cmd_output_header cmd_out = {0};
+
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_VPORT_CTX_UPD,
+				 JMND_VPORT_CONTEXT_OP_CLEAN,
+				 (void *)vport_ctx,
+				 len,
+				 &cmd_out,
+				 sizeof(struct jmnd_cmd_output_header));
+	if (ret != 0) {
+		JMND2_COMMON_LOG(ERR, "cmd error! [cmd_id=%u,op=%u] ret=%d,status=%u.",
+				JMND_OPC_SET_VPORT_CTX_UPD, JMND_VPORT_CONTEXT_OP_CLEAN,
+				ret, cmd_out.status);
+		return ret;
+	}
+	return 0;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_set_eswitch_mode)
+int
+jmnd2_cmd_set_eswitch_mode(struct jmnd_cmd_channel *cmd_channel,
+			  struct jmnd_set_eswitch *in,
+			  struct jmnd_set_eswitch_mode_out *out,
+			  uint16_t op)
+{
+	int ret;
+	struct jmnd_set_eswitch_mode_in cmd_in;
+
+	memcpy(&cmd_in.set_eswitch, in, sizeof(*in));
+	ret = jmnd2_cmd_internal(cmd_channel, JMND_OPC_SET_ESWITCH_MODE, op,
+				&cmd_in,
+				sizeof(cmd_in),
+				out,
+				sizeof(*out));
+
+	return ret;
+}
+
+RTE_EXPORT_INTERNAL_SYMBOL(jmnd2_cmd_fw_qp_set)
+int
+jmnd2_cmd_fw_qp_set(struct jmnd_cmd_channel *cmd_channel,
+		       void *in_mem, void *out_mem,
+		       uint16_t vnic_id, uint32_t qp_num)
+{
+	uint32_t cmd_in_size = sizeof(struct jmnd_cmd_input_header) +
+			       sizeof(struct jmnd_cmd_qp_num_set_info);
+	uint32_t out_size = sizeof(struct jmnd_cmd_output_header);
+	struct jmnd_cmd_input_header *cmd_in = (struct jmnd_cmd_input_header *)in_mem;
+	struct jmnd_cmd_output_header *cmd_out = (struct jmnd_cmd_output_header *)out_mem;
+	struct jmnd_cmd_qp_num_set_info qp_num_info = {0};
+	int ret;
+
+	if (cmd_in == NULL || cmd_out == NULL) {
+		JMND2_COMMON_LOG(ERR, "invalid cmd buffer (in_null=%d, out_null=%d)",
+				 cmd_in == NULL, cmd_out == NULL);
+		return -EINVAL;
+	}
+
+	cmd_in->command_id = JMND_OPC_SET_QP_NUM;
+	cmd_in->command_op = 0;
+	qp_num_info.sfi = vnic_id;
+	qp_num_info.qp_num = qp_num;
+	memcpy(jmnd_cmd_in_data(cmd_in), &qp_num_info, sizeof(qp_num_info));
+
+	ret = jmnd2_cmd_send_bcr(cmd_channel, cmd_in, cmd_in_size,
+				cmd_out, &out_size);
+	if (ret != 0 || cmd_out->status != 0)
+		ret = ret < 0 ? ret : -EIO;
+
+	JMND2_COMMON_LOG(DEBUG, "fw_qp_set: cmd=0x%x,qp_num=%u,ret=%d,state=%u.",
+			cmd_in->command_id, qp_num, ret, cmd_out->status);
+
+	return ret;
+}
diff --git a/drivers/common/jmnd2/jmnd2_dev_cmds.h b/drivers/common/jmnd2/jmnd2_dev_cmds.h
new file mode 100644
index 0000000000..134bcdced5
--- /dev/null
+++ b/drivers/common/jmnd2/jmnd2_dev_cmds.h
@@ -0,0 +1,203 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_DEV_CMDS_H_
+#define _JMND2_DEV_CMDS_H_
+
+#include <stdint.h>
+
+#include <rte_compat.h>
+
+#include "jmnd2_cmd_api.h"
+#include "jnet_cmd_enum.h"
+#include "jnet_cmd_struct.h"
+
+#define JMND_FW_VERSION_LEN	32
+
+#define JMND_RX_MODE_VLAN_RANGE_SET          RTE_BIT32(5)
+#define JMND_RX_MODE_VLAN_FILTER_EN          RTE_BIT32(7)
+#define JMND_RX_MODE_VLAN_STRIP_EN           RTE_BIT32(8)
+
+#define JMND_DEV_CAP_MAX_LEN 128
+
+enum jmnd_dev_cap_op {
+	JMND_DEV_CAP_OP_GET = 1,
+	JMND_DEV_CAP_OP_SET,
+};
+
+enum jmnd_dev_cap_type {
+	JMND_DEV_CAP_COMMON = 0,
+	JMND_DEV_CAP_OFFLOADS,
+	JMND_DEV_CAP_ROCE,
+	JMND_DEV_CAP_FLOW_TABLE,
+	JMND_DEV_CAP_ESWTICH,
+	JMND_DEV_CAP_QOS,
+	JMND_DEV_CAP_IPSEC,
+};
+
+enum {
+	JMND_QUEUE_OP_SUCCESS = 0, /* hw q is enabled and ready to send/recv packets */
+	JMND_QUEUE_OP_FAILED, /* hw q is disabled and ready to reset */
+	JMND_QUEUE_OP_NB_MAX,
+};
+
+struct __rte_packed_begin jmnd_cmd_dev_cap_get_info {
+	uint16_t type_id;
+	uint16_t rsv0;
+	uint16_t sfi;
+	uint16_t rsv1;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_dev_cap_get_cmd_in {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_cmd_dev_cap_get_info info;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_dev_cap_get_cmd_out {
+	struct jmnd_cmd_output_header header;
+	uint16_t rsv0;
+	uint16_t len;
+	uint8_t cap[JMND_DEV_CAP_MAX_LEN];
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_dev_common_cap {
+	uint32_t rsv0;
+	uint32_t link_force_down_supported : 1;
+	uint32_t rsv1 : 31;
+	uint32_t rsv2;
+	uint32_t mru_frag_supported : 1;
+	uint32_t rsv3 : 31;
+	uint32_t rsv4[28];
+} __rte_packed_end;
+
+__rte_internal
+int
+jmnd2_cmd_get_dev_attr(struct jmnd_cmd_channel *cmd_channel, struct jmnd_input_dev_attr *cmd_in,
+		struct jmnd_output_dev_attr *cmd_out);
+
+__rte_internal
+int
+jmnd2_cmd_get_dev_cap(struct jmnd_cmd_channel *cmd_channel, enum jmnd_dev_cap_type type,
+		uint16_t sfi, uint32_t cap_len, uint8_t *cap);
+
+__rte_internal
+int
+jmnd2_cmd_get_dev_link_attr(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_input_dev_attr *cmd_in, struct jmnd_output_dev_attr *cmd_out);
+
+__rte_internal
+int
+jmnd2_cmd_set_dev_data(struct jmnd_cmd_channel *cmd_channel, void *in_mem, void *out_mem,
+		uint16_t cmd_id, uint16_t cmd_op, void *cmd_data, uint32_t cmd_len);
+
+__rte_internal
+int
+jmnd2_cmd_get_dev_data(struct jmnd_cmd_channel *cmd_channel, void *in_mem, void *out_mem,
+		uint16_t cmd_id, uint16_t cmd_op, uint32_t out_len, void *out_data);
+
+__rte_internal
+int
+jmnd2_cmd_get_net_feature(struct jmnd_cmd_channel *cmd_channel, uint16_t sfi, uint16_t cmd_op,
+		uint16_t *en);
+
+__rte_internal
+int
+jmnd2_cmd_get_dev_val(struct jmnd_cmd_channel *cmd_channel, void *in_mem, void *out_mem,
+		uint16_t cmd_id, uint16_t cmd_op, uint32_t *in_val, uint32_t *out_val);
+
+__rte_internal
+int
+jmnd2_cmd_set_mtu(struct jmnd_cmd_channel *cmd_channel, struct jmnd_cmd_mtu_set_info *mtu_info);
+
+__rte_internal
+int
+jmnd2_cmd_set_traffic_en(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_cmd_traffic_en_set_info *traffic_en_info);
+
+__rte_internal
+int
+jmnd2_cmd_set_speed_duplex(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_cmd_speed_duplex_set_info *speed_duplex_info);
+
+__rte_internal
+int
+jmnd2_cmd_get_speed_duplex(struct jmnd_cmd_channel *cmd_channel, void *in_mem, void *out_mem,
+		struct jmnd_in_ctx_speed_duplex *in_info,
+		struct jmnd_out_ctx_speed_duplex *out_info);
+
+__rte_internal
+int
+jmnd2_cmd_fw_queue_enable(struct jmnd_cmd_channel *cmd_channel, void *in_mem, void *out_mem,
+		uint16_t vnic_id, uint16_t qid, uint16_t enable);
+
+__rte_internal
+int
+jmnd2_cmd_set_rss(struct jmnd_cmd_channel *cmd_channel, struct jmnd_rss_info *rss);
+
+__rte_internal
+int
+jmnd2_cmd_set_rx_mode(struct jmnd_cmd_channel *cmd_channel, struct jmnd_rx_mode *rx_mode,
+		uint16_t op);
+
+__rte_internal
+int
+jmnd2_cmd_set_l2_filter(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_l2_filter_data *l2_filter);
+
+__rte_internal
+int
+jmnd2_cmd_del_l2_filter(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_l2_filter_data *l2_filter);
+
+__rte_internal
+int
+jmnd2_cmd_set_l2_filter_rx_flag(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_cmd_l2filter_rx_flag *l2_filter);
+
+__rte_internal
+int
+jmnd2_cmd_reset_l2_filter(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_l2_filter_reset_t *l2_reset);
+
+__rte_internal
+int
+jmnd2_cmd_set_vport_context(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_cmd_vport_ctx_upd *vport_ctx, uint32_t len);
+
+__rte_internal
+int
+jmnd2_cmd_get_permanent_mac(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_input_get_permanet_mac *in, struct jmnd_output_get_permanet_mac *out);
+
+__rte_internal
+int
+jmnd2_cmd_set_eswitch_mode(struct jmnd_cmd_channel *cmd_channel, struct jmnd_set_eswitch *in,
+		struct jmnd_set_eswitch_mode_out *out, uint16_t op);
+
+__rte_internal
+int
+jmnd2_cmd_set_dev_cqe_templ(struct jmnd_cmd_channel *cmd_channel, uint16_t cmd_op,
+		struct jmnd_set_cqe_agg_templ *cqe_templ);
+
+__rte_internal
+int
+jmnd2_cmd_set_dev_intr_templ(struct jmnd_cmd_channel *cmd_channel, uint16_t cmd_op,
+		struct jmnd_set_intr_agg_templ *intr_templ);
+
+__rte_internal
+int
+jmnd2_cmd_dev_unbind_templates(struct jmnd_cmd_channel *cmd_channel, uint16_t cmd_id,
+		uint16_t cmd_op, uint16_t sfi);
+
+__rte_internal
+int
+jmnd2_cmd_fw_qp_set(struct jmnd_cmd_channel *cmd_channel, void *in_mem, void *out_mem,
+		uint16_t vnic_id, uint32_t qp_num);
+
+__rte_internal
+int
+jmnd2_cmd_clean_vport_context(struct jmnd_cmd_channel *cmd_channel,
+		struct jmnd_cmd_vport_ctx_upd *vport_ctx, uint32_t len);
+
+#endif /* _JMND2_DEV_CMDS_H_ */
diff --git a/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c
index bde89fd9a2..fdef4214d6 100644
--- a/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c
+++ b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c
@@ -98,3 +98,18 @@ jmnd2_cmd_channel_destroy(struct jmnd_cmd_channel *channel)
 	free(channel);
 	return ret;
 }
+
+int32_t
+jmnd2_cmd_send(struct jmnd_cmd_channel *channel, char *cmd_data,
+	      int32_t cmd_data_size, int32_t result_buf_size)
+{
+	return channel->ops.send_cpy(channel, cmd_data, cmd_data_size, result_buf_size);
+}
+
+int32_t
+jmnd2_cmd_poll_result(struct jmnd_cmd_channel *channel, char *result_addr,
+		     int32_t *result_length)
+{
+	/* The command path has a single entry, its ID is always 0. */
+	return channel->ops.poll_result(channel, 0, result_addr, result_length);
+}
diff --git a/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h
index 9c9f7506b2..36b62746b2 100644
--- a/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h
+++ b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h
@@ -26,6 +26,17 @@ enum jmnd_cmd_send_status {
 	CMD_SEND_STAT_OUT_BUF_ERR = -4,
 };
 
+struct jmnd_cmd_input_header {
+	uint16_t command_op;
+	uint16_t command_id;
+};
+
+static inline void *
+jmnd_cmd_in_data(struct jmnd_cmd_input_header *hdr)
+{
+	return hdr + 1;
+}
+
 struct jmnd_cmd_output_header {
 	uint32_t error_type : 24;
 	uint32_t status : 8;
@@ -220,6 +231,13 @@ jmnd2_cmd_channel_create(const char *name, struct jmnd_cmd_channel_param *param)
 int32_t
 jmnd2_cmd_channel_destroy(struct jmnd_cmd_channel *channel);
 
+int32_t
+jmnd2_cmd_send(struct jmnd_cmd_channel *channel, char *cmd_data,
+	       int32_t cmd_data_size, int32_t result_buf_size);
+int32_t
+jmnd2_cmd_poll_result(struct jmnd_cmd_channel *channel, char *result_addr,
+		     int32_t *result_length);
+
 void
 jmnd2_cmd_set_status_and_error_type(void *out_data,
 				   uint8_t status,
diff --git a/drivers/common/jmnd2/jnet_cmd/jnet_cmd_enum.h b/drivers/common/jmnd2/jnet_cmd/jnet_cmd_enum.h
new file mode 100644
index 0000000000..656bea2696
--- /dev/null
+++ b/drivers/common/jmnd2/jnet_cmd/jnet_cmd_enum.h
@@ -0,0 +1,114 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+
+#ifndef JNET_CMD_ENUM_H
+#define JNET_CMD_ENUM_H
+
+/* ==== Device commands ==== */
+enum jmnd_opcode_type {
+	JMND_OPC_GET_STATUS = 0x100,
+	JMND_OPC_SET_STATUS = 0x101,
+	JMND_OPC_GET_FEATURES = 0x102,
+	JMND_OPC_SET_FEATURES = 0x103,
+	JMND_OPC_GET_DEV_TYPE = 0x104,
+	JMND_OPC_SET_DEV_TYPE = 0x105,
+	JMND_OPC_SET_QP_NUM = 0x10a,
+	JMND_OPC_GET_DEV_SFI = 0x110,
+	JMND_OPC_GET_DEV_TSE_QNUM = 0x111,
+	JMND_OPC_SET_VPORT_CTX_UPD = 0x118,
+	JMND_OPC_GET_QP_CAP = 0x300,
+	JMND_OPC_CREATE_QP = 0x301,
+	JMND_OPC_DESTROY_QP = 0x302,
+	JMND_OPC_CREATE_QUEUE = 0x303,
+	JMND_OPC_DESTROY_QUEUE = 0x304,
+	JMND_OPC_ENABLE_QUEUE = 0x305,
+	JMND_OPC_DISABLE_QUEUE = 0x306,
+	JMND_OPC_RESET_QUEUE = 0x309,
+	JMND_OPC_GET_QUEUE_STATE = 0x30a,
+	JMND_OPC_SET_QUEUE_VEC = 0x30b,
+	JMND_OPC_DIAG_GET_QUE_INFO = 0x3a0,
+	JMND_OPC_GET_FEATURE_STATE = 0x402,
+	JMND_OPC_SETUP_INTR_AGG_TEMPL = 0x403,
+	JMND_OPC_GET_INTR_AGG_TEMPL_CFG = 0x404,
+	JMND_OPC_DEV_BIND_INTR_AGG_TEMPL = 0x405,
+	JMND_OPC_DEV_UNBIND_INTR_AGG_TEMPL = 0x406,
+	JMND_OPC_SETUP_CQE_AGG_TEMPL = 0x407,
+	JMND_OPC_GET_CQE_AGG_TEMPL_CFG = 0x408,
+	JMND_OPC_DEV_BIND_CQE_AGG_TEMPL = 0x409,
+	JMND_OPC_DEV_UNBIND_CQE_AGG_TEMPL = 0x40a,
+	JMND_OPC_DEV_ENABLE_UMB_STATS = 0x40b,
+	JMND_OPC_DEV_DISABLE_UMB_STATS = 0x40c,
+	JMND_OPC_GET_DEV_UMB_STATS = 0x40d,
+	JMND_OPC_CLEAR_DEV_UMB_STATS = 0x40e,
+	JMND_OPC_SET_CACHELINE_SIZE = 0x414,
+	JMND_OPC_DIAG_GET_DEV_INFO = 0x4a0,
+	JMND_OPC_DIAG_GET_INTR_DFX_INFO = 0x4a2,
+	JMND_OPC_SET_VPORT_RX_MODE = 0x500,
+	JMND_OPC_SET_ESWITCH_MODE = 0x501,
+	JMND_OPC_GET_DEV_ATTR = 0x502,
+	JMND_OPC_GET_BOND_CAP = 0x503,
+	JMND_OPC_SET_BOND_CONF = 0x504,
+	JMND_OPC_SET_VF_LINK_STATE = 0x505,
+	JMND_OPC_SET_MTU = 0x506,
+	JMND_OPC_SET_INPUT_TX = 0x507,
+	JMND_OPC_SET_TRUST = 0x508,
+	JMND_OPC_GET_PORT_PKT_STATS = 0x509,
+	JMND_OPC_SET_ESWITCH_UPLINK_GRP = 0x50a,
+	JMND_OPC_SET_RX_RSS = 0x50b,
+	JMND_OPC_SET_TSO = 0x50d,
+	JMND_OPC_SET_P4_PRESET_TABLE = 0x50f,
+	JMND_OPC_SET_BATCH_DATA = 0x510,
+	JMND_OPC_SET_RX_TIMESTAMP_EN = 0x512,
+	JMND_OPC_GET_ESW_UPLINK_GRP_MODE = 0x51f,
+	JMND_OPC_SET_L2_FILETER = 0x522,
+	JMND_OPC_RESET_L2_FILETER = 0x523,
+	JMND_OPC_SET_SHAPER = 0x556,
+	JMND_OPC_GET_SHAPER = 0x557,
+	JMND_OPC_SET_TCP_LRO = 0x558,
+	JMND_OPC_GET_PORT_SPEED_DUPLEX = 0x80b,
+	JMND_OPC_SET_PORT_SPEED_DUPLEX = 0x80c,
+	JMND_OPC_SET_PTP_TIMER = 0x812,
+	JMND_OPC_GET_PTP_TIMER = 0x813,
+	JMND_OPC_SET_PORT_TRAFFIC_EN = 0x817,
+	JMND_OPC_GET_DIAG_STATISTIC = 0xa00,
+	JMND_OPC_GET_DIAG_BP = 0xa01,
+	JMND_OPC_GET_SOFT_INTR = 0xa02,
+	JMND_OPC_SET_SDMA_PT_PARAMS = 0xb00,
+	JMND_OPC_SET_PERMANET_MAC = 0x8100,
+	JMND_OPC_GET_PERMANET_MAC = 0x8101,
+	JMND_OPC_DEV_CAPABILITY = 0x117,
+	JMND_OPC_TO_BE_DEFINED = 0x600,
+	JMND_OPC_VPORT_MAX = 0x559,
+};
+
+/* ==== Command operation enums ==== */
+/* GET_DEV_SFI; side: dpdk */
+enum jmnd_get_sfi_op {
+	JMND_GET_DEV_SFI_OP_SELF = 0,
+	JMND_GET_DEV_SFI_OP_BDF = 1,
+	JMND_GET_DEV_SFI_OP_VF_ID = 2,
+	JMND_GET_DEV_SFI_OP_SID = 3,
+};
+
+/* SET_VPORT_CONTEXT_UPDATE; side: dpdk */
+#define JMND_VPORT_CONTEXT_OP_NORMAL 0
+#define JMND_VPORT_CONTEXT_OP_TRUST 1
+#define JMND_VPORT_CONTEXT_OP_CLEAN 2
+#define JMND_VPORT_CONTEXT_OP_USER 3
+
+/* SET_ESWITCH_MODE; side: dpdk */
+#define JMND_DPE_ESWTICH_MODE_SET 0
+#define JMND_DPE_ESWTICH_UPLINK_UPDATE 1
+#define JMND_DPE_UPLINK_PREL2_SET 2
+#define JMND_DPE_UPLINK_PREL2_RESET 3
+
+/* SET_L2_FILTER; side: dpdk */
+enum jmnd_l2filter_op_cmd {
+	JMND_MAC_ADD = 1,
+	JMND_MAC_DEL = 2,
+	JMND_SET_RX_FLAG = 3,
+};
+
+#endif /* JNET_CMD_ENUM_H */
diff --git a/drivers/common/jmnd2/jnet_cmd/jnet_cmd_struct.h b/drivers/common/jmnd2/jnet_cmd/jnet_cmd_struct.h
new file mode 100644
index 0000000000..1b286b7e00
--- /dev/null
+++ b/drivers/common/jmnd2/jnet_cmd/jnet_cmd_struct.h
@@ -0,0 +1,407 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+
+#ifndef JNET_CMD_STRUCT_H
+#define JNET_CMD_STRUCT_H
+
+#include <stdint.h>
+
+#include <rte_common.h>
+
+#include "jmnd2_cmd_api.h"
+
+#define JMND_MAC_LEN				(6)
+#define JMND_UC_MAC_MAX				(4)
+#define JMND_MC_MAC_MAX				(8)
+#define JMND_VLAN_RANGE_MAX			(4)
+
+/* ==== Shared inner structs ==== */
+struct jmnd_cmd_io_queue_result {
+	uint16_t qid;
+	uint8_t op_result;
+	uint8_t state;
+};
+
+struct __rte_packed_begin jmnd_cmd_dev_feature_input {
+	struct jmnd_cmd_input_header header;
+	uint16_t sfi;
+	uint16_t rsv;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_queue_umb_stats_input_para {
+	uint16_t sfi;
+	uint16_t qp_id;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_umb_stats {
+	uint64_t rx_ucast_pkt;
+	uint64_t rx_mcast_pkt;
+	uint64_t rx_bcast_pkt;
+	uint64_t rx_drop_pkt;
+	uint64_t rx_ucast_byte;
+	uint64_t rx_mcast_byte;
+	uint64_t rx_bcast_byte;
+	uint64_t tx_ucast_pkt;
+	uint64_t tx_mcast_pkt;
+	uint64_t tx_bcast_pkt;
+	uint64_t tx_ucast_byte;
+	uint64_t tx_mcast_byte;
+	uint64_t tx_bcast_byte;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_cmd_unbind_agg_templ_input {
+	struct jmnd_cmd_input_header header;
+	uint16_t sfi;
+	uint16_t rsv;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_rss_hash_mask {
+	uint32_t non_frag_ipv4_udp : 4;
+	uint32_t non_frag_ipv4_tcp : 4;
+	uint32_t non_frag_ipv4_sctp : 4;
+	uint32_t non_frag_ipv4_other : 4;
+	uint32_t frag_ipv4 : 4;
+	uint32_t non_frag_ipv6_udp : 4;
+	uint32_t non_frag_ipv6_tcp : 4;
+	uint32_t non_frag_ipv6_sctp : 4;
+	uint32_t non_frag_ipv6_other : 4;
+	uint32_t frag_ipv6 : 4;
+	uint32_t l2_pkt : 4;
+	uint32_t rsv2 : 20;
+} __rte_packed_end;
+
+/* DPDK RSS config info */
+struct __rte_packed_begin jmnd_rss_info {
+	uint16_t vport_id;
+	uint16_t rsv;
+	uint16_t reta_table_size;
+	uint8_t key_len;
+	uint8_t hash_alg : 2;
+	uint8_t set_reta_flag : 1;
+	uint8_t set_key_flag : 1;
+	uint8_t ot_tunnel_num : 2;
+	uint8_t it_tunnel_num : 1;
+	uint8_t set_hash_mask_flag : 1;
+	union {
+		struct jmnd_rss_hash_mask detail;
+		uint64_t hash_mask;
+	};
+	uint8_t key[40];
+	uint8_t reta_table[512];
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_input_dev_attr {
+	struct jmnd_cmd_input_header header;
+	uint16_t vnic_id;
+} __rte_packed_end;
+
+struct jmnd_l2_filter_reset_t {
+	uint16_t svport_id;
+	uint16_t eswitch_reset;
+	uint32_t rsv;
+};
+
+struct jmnd_cmd_l2_filter_reset {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_l2_filter_reset_t reset;
+};
+
+struct jmnd_mac {
+	uint8_t mac[JMND_MAC_LEN];
+};
+
+struct jmnd_l2_filter_data {
+	uint16_t svport_id;
+	uint16_t destination;
+	struct jmnd_mac mac;
+	uint16_t rsvd1;
+	uint32_t rsvd2;
+};
+
+struct jmnd_cmd_l2_filter {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_l2_filter_data data;
+};
+
+struct jmnd_cmd_l2_filter_out {
+	struct jmnd_cmd_output_header header;
+};
+
+struct jmnd_cmd_l2filter_rx_flag {
+	uint16_t svport_id;
+	uint16_t dvport_id;
+	uint8_t bc_flag : 1;
+	uint8_t allmulticast_flag : 1;
+	uint8_t promisc_flag : 1;
+	uint8_t bc_on : 1;
+	uint8_t allmulticast_on : 1;
+	uint8_t promisc_on : 1;
+	uint8_t rsv : 2;
+	uint8_t rsv1[3];
+};
+
+struct jmnd_cmd_traffic_en_set_info {
+	uint16_t vport_id;
+	uint16_t enable;
+};
+
+struct __rte_packed_begin jmnd_traffic_en_set_cmd_in {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_cmd_traffic_en_set_info traffic_en_info;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_dev_umb_stats_output_para {
+	uint16_t group_id;
+	uint16_t rsv;
+} __rte_packed_end;
+
+struct jmnd_cmd_qp_num_set_info {
+	uint16_t sfi;
+	uint16_t rsv;
+	uint32_t qp_num;
+};
+
+struct jmnd_input_get_permanet_mac {
+	struct jmnd_cmd_input_header header;
+};
+
+struct jmnd_vlan_range {
+	uint16_t start_vlan;
+	uint16_t end_vlan;
+};
+
+struct jmnd_l2_filter_index_list {
+	uint16_t priv_index_num;
+	uint16_t priv_index_valid;
+	uint16_t priv_index_list[8];
+};
+
+struct jmnd_cmd_vport_ctx_upd_info {
+	uint16_t vport_id;
+	uint8_t uc_chg_flag : 1;
+	uint8_t mc_chg_flag : 1;
+	uint8_t allmulticast_chg_flag : 1;
+	uint8_t promisc_chg_flag : 1;
+	uint8_t bc_chg_flag : 1;
+	uint8_t allmulticast_on : 1;
+	uint8_t promisc_on : 1;
+	uint8_t bc_on : 1;
+	uint8_t rsv;
+	uint16_t uc_list_num;
+	uint16_t mc_list_num;
+	struct jmnd_mac mac_list[];
+};
+
+struct __rte_packed_begin jmnd_cmd_qp_capbility_result {
+	uint8_t ctrl_queue_size;
+	uint8_t max_qp_num;
+	uint16_t max_queue_size;
+	uint16_t rdma_vec;
+	uint16_t rsv;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_cmd_io_q_context {
+	uint16_t qid;
+	uint16_t event_credit;
+	uint16_t queue_size;
+	uint16_t cq_size;
+	uint16_t rsv;
+	uint16_t queue_vec;
+	uint64_t sq_base;
+	uint64_t cq_base;
+} __rte_packed_end;
+
+struct jmnd_cmd_qid_set_info {
+	uint16_t sfi;
+	uint16_t rsv;
+	uint32_t qid;
+};
+
+struct __rte_packed_begin jmnd_set_intr_agg_templ {
+	uint16_t templ_id;
+	uint16_t sfi;
+	uint16_t intr_timer_min;
+	uint16_t intr_timer_max;
+	uint16_t coalesced_frames;
+	uint16_t dir : 1;
+	uint16_t rsv : 15;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_set_cqe_agg_templ {
+	uint16_t templ_id;
+	uint16_t sfi;
+	uint16_t agg_timeout;
+	uint16_t agg_count;
+	uint32_t dir : 1;
+	uint32_t rsv : 31;
+} __rte_packed_end;
+
+struct jmnd_rx_mode {
+	uint16_t svport_id;
+	uint16_t dvport_id;
+	uint8_t mc_list_num;
+	uint8_t uc_list_num;
+	uint8_t multicast : 1;
+	uint8_t rsv : 6;
+	uint8_t vlan_insert : 1;
+	uint8_t vst_flag : 1;
+	uint8_t vlan_filter_mode : 2;
+	uint8_t vlan_strip : 1;
+	uint8_t vlan_filter : 1;
+	uint8_t promiscuous : 1;
+	uint8_t broadcast : 1;
+	uint8_t all_multicast : 1;
+	uint16_t vlan_tp_id;
+	uint8_t rsvd2;
+	uint8_t vlan_range_num;
+	struct jmnd_mac uc_mac_list[JMND_UC_MAC_MAX];
+	struct jmnd_mac mc_mac_list[JMND_MC_MAC_MAX];
+	struct jmnd_vlan_range vlan_range_list[JMND_VLAN_RANGE_MAX];
+};
+
+struct jmnd_set_eswitch {
+	uint16_t vport_id;
+	uint16_t eswitch_mode;
+};
+
+struct __rte_packed_begin jmnd_dev_attr {
+	uint16_t vnic_id;
+	uint16_t flow_ver;
+	uint32_t fw_uc_list_num : 8;
+	uint32_t fw_vst_vlan_layer : 4;
+	uint32_t fw_vgt_vlan_layer : 4;
+	uint32_t fw_mtu_max_size : 16;
+	uint32_t eswitch_uc_mac_num;
+	uint32_t eswitch_mc_mac_num;
+	uint32_t rsvd1[5];
+	uint8_t default_mac[JMND_MAC_LEN];
+	uint16_t is_pf : 1;
+	uint16_t is_trust : 1;
+	uint16_t mac_port_id : 3;
+	uint16_t lag_id : 3;
+	uint16_t lag_enable : 1;
+	uint16_t link_state : 1;
+	uint16_t is_sriov : 1;
+	uint16_t is_vf0 : 1;
+	uint16_t allmulticast_en : 1;
+	uint16_t promisc_en : 1;
+	uint16_t allmulticast_chg_flag : 1;
+	uint16_t promisc_chg_flag : 1;
+	uint32_t fw_mc_mac_list_num : 8;
+	uint32_t rss_max_ind_tbl_len : 16;
+	uint32_t rss_max_key_len : 8;
+} __rte_packed_end;
+
+struct jmnd_cmd_mtu_set_info {
+	uint16_t svport_id;
+	uint16_t dvport_id;
+	uint32_t mtu;
+};
+
+struct jmnd_in_ctx_speed_duplex {
+	uint16_t vport_id;
+	uint16_t rsvd;
+};
+
+struct jmnd_out_ctx_speed_duplex {
+	uint16_t speed;
+	uint16_t duplex_mode;
+	uint32_t duplex_cap;
+	uint32_t speed_cap;
+};
+
+struct jmnd_cmd_speed_duplex_set_info {
+	uint16_t vport_id;
+	uint16_t auto_neg;
+	uint16_t speed;
+	uint16_t duplex_mode;
+};
+
+struct jmnd_get_permanet_mac {
+	uint8_t mac[JMND_MAC_LEN];
+	uint16_t rsv;
+};
+
+/* ==== Shared wrapper structs ==== */
+struct jmnd_cmd_l2_filter_rx_flag {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_cmd_l2filter_rx_flag data;
+};
+
+/* DPDK outer wrapper for RX_RSS_SET (0x50b) */
+struct jmnd_input_rss {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_rss_info rss;
+};
+
+struct jmnd_cmd_vport_ctx_upd {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_cmd_vport_ctx_upd_info data;
+};
+
+struct __rte_packed_begin jmnd_cmd_dev_feature_output {
+	struct jmnd_cmd_output_header header;
+	uint16_t en;
+	uint16_t rsv;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_cmd_set_intr_agg_templ_input {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_set_intr_agg_templ intr_templ;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_cmd_set_cqe_agg_templ_input {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_set_cqe_agg_templ cqe_templ;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_cmd_set_agg_templ_output {
+	struct jmnd_cmd_output_header header;
+	uint16_t templ_id;
+	uint16_t rsv;
+} __rte_packed_end;
+
+struct jmnd_input_rx_mode {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_rx_mode rx_mode;
+};
+
+struct jmnd_set_eswitch_mode_in {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_set_eswitch set_eswitch;
+};
+
+struct __rte_packed_begin jmnd_output_dev_attr {
+	struct jmnd_cmd_output_header header;
+	struct jmnd_dev_attr output;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_mtu_set_cmd_in {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_cmd_mtu_set_info mtu_info;
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_speed_duplex_set_cmd_in {
+	struct jmnd_cmd_input_header header;
+	struct jmnd_cmd_speed_duplex_set_info speed_duplex_info;
+} __rte_packed_end;
+
+struct jmnd_output_get_permanet_mac {
+	struct jmnd_cmd_output_header header;
+	struct jmnd_get_permanet_mac get_mac;
+};
+
+/* ==== Per-command structs ==== */
+/* 0x501 SET_ESWITCH_MODE - output */
+struct jmnd_set_eswitch_mode_out {
+	struct jmnd_cmd_output_header header;
+};
+
+/* 0x522 SET_L2_FILTER - output */
+struct jmnd_cmd_l2_filter_rx_flag_out {
+	struct jmnd_cmd_output_header header;
+};
+
+#endif /* JNET_CMD_STRUCT_H */
diff --git a/drivers/common/jmnd2/meson.build b/drivers/common/jmnd2/meson.build
index 8d77a177f7..0754317065 100644
--- a/drivers/common/jmnd2/meson.build
+++ b/drivers/common/jmnd2/meson.build
@@ -8,12 +8,14 @@ if not is_linux
     subdir_done()
 endif
 
-includes += include_directories('jnet_channel')
+includes += include_directories('jnet_channel', 'jnet_cmd')
 deps += ['bus_pci', 'pci']
 sources = files(
         'jnet_channel/jmnd2_cmd_api.c',
         'jnet_channel/jmnd2_cmdpath.c',
+        'jmnd2_common_chl.c',
         'jmnd2_common_core.c',
         'jmnd2_common_logs.c',
         'jmnd2_common_pci.c',
+        'jmnd2_dev_cmds.c',
 )
-- 
2.43.0

