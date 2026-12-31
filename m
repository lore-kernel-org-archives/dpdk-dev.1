Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E544606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=qfdbvsnQ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 790AD40239;
	Thu, 31 Dec 2026 03:40:25 +0100 (CET)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023083.outbound.protection.outlook.com [52.101.127.83])
 by mails.dpdk.org (Postfix) with ESMTPS id BBD5440117
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:40:22 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R2ClE6hOMurJCHnpYwAPu85p2BklLOI/gsjBVv97tvgXp2nMcLtQofiAAdqy6c/aJkHMB+j0FPaUHc9pyz7sjlOpWJVqfNJC9+74nE4xOcUrWZYRHj+E4cufJvfcqrSQFqZ3msvvqcV+3uZcm7R1cLBfjch0d+Nk4S1a1Y5QKAjcq4bKD2o5BzUREktjnPQCNdb/SHZl4w7Smv7A53Uye083WBmHmr5O/gqVZ1pCdif67TtxnWhXBUcAAiWbPKrAxyUpqlA5++hotlwbTAX4UXzOExp/cDH3LH3r8yZPVfekMd0haUrYJawyVKzhvXgdTvilefN0cM96L5OhderaXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ffL7mcG/d4jNFmyYR8dInm7DCrehFR8abfPiXJN/Wl4=;
 b=IPa2VV5A+N0PrutfMF9/s1gNF8d7BMYgzQji3r1FlODjs8cv9smF4tCUguDIcrFKa6SGa/QnL8Sg/7m1nnkhRfu0798svLrNtBhjrjODmj5L+6rdbCR5c7ry/7EuUWaLyH9MHmy473j7bl40ioX46tFaUaK7CoIY8U+HpSH47Y0E4iKKZjtwPimoZqtJtq1okOJi6VVRhjyye3YvbuJOqyab+N1s+NYNUyispZ3Scms7xF4RD8JV3UZmsl5T/EbHQWDL4CR17QKC2S1X3CGtHheTiENaExWKZeNzq3FoIYy9hAMoe+TLW3nsU6VC+PfRmMd9BaL06UJAKTwmGieTmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ffL7mcG/d4jNFmyYR8dInm7DCrehFR8abfPiXJN/Wl4=;
 b=qfdbvsnQR6DjXp3/+1rA+FZGFD6++5eZ6vcinIdK5VHVQxW4uYR4p6/yqzknt1pWEw87jkR1P11bMIG5AhySaHNJ1gp21zuNuvypg9RYnzNs2U96n14Gqk6b/GEb4m0VXXIBXAb1wA88a8b0cC0D7DY9y6wT23v7Fh98EHld1LWdFqK1QtIehPf6NyG35aOyTbYu0ooG7lLG0W4Yx5OhmoEzTCjEUYnJwilHKUwgAdFMTyeqlJfsLwwgMsOfC6yXtnxrt1zL6d2kfpVzGHl1mCRZGP+QAoo/0QwjRDRPXlIH2YjrggS97yEWnubP7B7PAg1soBls8h3C442MrjBg9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by KL1PR06MB6044.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:40:17 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:40:17 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 05/15] common/jmnd2: add command path
Date: Thu, 31 Dec 2026 10:39:06 +0800
Message-ID: <20261231023917.245044-6-jayden.tian@jaguarmicro.com>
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
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|KL1PR06MB6044:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0bdd724a-8482-49f0-aad7-47feabe083c4
request-id: 5e95d419-8cc2-46b5-ca0e-08df66e76751
X-MS-Office365-Filtering-Correlation-Id: 5e95d419-8cc2-46b5-ca0e-08df66e76751
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|261223233116899003|18002099003|22082099003|55112099003|38350700014|10067099003|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261022113327099003|261022115727099003|261022075727099003|261021133027099003|261021121427099003|261021135927099003|261021130227099003|261021123027099003|261009223027099003|261102130727099003|261102123227099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Q20jDia1iN6WaAx58gL9wkV7h+cvHnB8FRhzJMX+eaCSxoyYbYa+zAdtis1xd/BI/8soAZneaeZi0UQAo58S9qsBwbHzbW7Vkodntvh/F89/e0vkJcveUytCF378d8WmkIKT22qyNYaZ9Om4FjBxSTaT2Hg7TvpUmjyAB6htBkO37RG1RDnWTfq2PGribmjg2Pqib7n2PEDl8wi3nkpVMnm8fwMCCxKj7p+NTSPb8cUjqXtGOBkWGDm0OgfeLH2p5kVUKip8OSn2yWHymZzCyX5FbRSD5MSEbkyAFeqZ1hgBJsp3QEAHIT6JcEPUol4Z2bcHemdb2K+InSqTApuE/0Mxsfzlan/VFPYQcWy9czV485/e3v15vc1QqrhSYX90x7LeVdsSDL4yh2/4hpYE/KZhYf3+agylQ34COnTRqkJZ5MoHxhev2tnt0XH1NL0tOACy4YFAj2xyudJ29iZDSkXUH83t24XTsXc/Oj67HzTyx5vZeW0rHLwECDyejt5Q9vygc4tB0YcbrUnkFLMSR2sT7muw/2DMPgtnrDM/9OX4+8Y56Uq4MfGAohh2aYXfH4TMXVuvmgbR/1iVhOMTrOjaR+o+L/ywZ4PncvDTwE/GlLJvn2TVbtvn09xwjgpOuse2fmlfx/rqQRZjHSRU55/JRfYEvLESkMd1NAe4YRZPpxH1wrDYrAlVEUWJEKkKQSh2u3V4+kJTdcsA7zf/0pvPD4U4a5FAIHGoXqfodP0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(261223233116899003)(18002099003)(22082099003)(55112099003)(38350700014)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261022113327099003)(261022115727099003)(261022075727099003)(261021133027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261021123027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0d0sQfq2QRZQCLewvB6zO6DV3rnuv4Eqm3BP5ITSoFXdvHPXgvnYmw0JusJv?=
 =?us-ascii?Q?tNwNjfWYBfAfPHm76BY1sVvpdNltUuV6CZ6tc50Y92ef1m7f7J4Ln/DOSfVR?=
 =?us-ascii?Q?eUQRgdjGYkmtp4pFhioPFBxrhu6nPKPPF//bjLqgNLCPoutrM/Taee0ul/cq?=
 =?us-ascii?Q?udeRXrlAmtU/kwWzfuvAfPy5DMvQ2YnewaCgTs8UpgCP9x1jTT0KZyZiaTG/?=
 =?us-ascii?Q?Yj7ycEXyaGRC9Iorr6AVKNo60ZBb+PZYBd9YxYWVTQ18IMAMpnpTlhIqBIKD?=
 =?us-ascii?Q?CtcLNA+dLFjxCFueaeFEsZ6IEq2SbKe7vj5yUeWmdoZEOxKMMbLHLqRKEbIc?=
 =?us-ascii?Q?abP1HsW1m9ah4CdJhRfQUwYqsrawckqubxZmuaeDJzyy4HCpZmHszXRH5jY/?=
 =?us-ascii?Q?2Wg8w3dmFmt2ZXGScQ0ScCV+IH8DYSe4dhbdD51Rr9Zbxgy5gc+mlfa0rxbI?=
 =?us-ascii?Q?Bvk1iWn209/zvPajcjOYPo1imxHjDeWjv/87oSYA8gYOVGxY2WZ/wBLBqDJU?=
 =?us-ascii?Q?pKZRRn94x+p2Gf4qRSJ/0XqRtsyEYBQWtalccHBXv4qY0Vlp2VxeYtOr8W96?=
 =?us-ascii?Q?fM5glZIGIHase5ncnXBYHIMsE+h3lwZ2elQp8uAyPBC7Vh853bLU8bva7Tp+?=
 =?us-ascii?Q?yHJS1KMg1hsOmgu2vdIAFre4eK+SDYrj2U3iyataSxPsHJxa4wpWEC+JwNGA?=
 =?us-ascii?Q?PKWgvoP1X8xQR1PDNT0jVQCWhcUFYizR/Ij5j9GL7chgHaD67UISyxxQHO+F?=
 =?us-ascii?Q?2ZHlXb21gdYhfymXMgmJ4ou869bq5029xElroNIF/MYPH5XmSzdzYPHGI8Zs?=
 =?us-ascii?Q?o/bo2YEMsVQqqt7L6zWHDf6vOdOrOegfzu/S3ECbuZs0f8nhN+dxayb8wb/N?=
 =?us-ascii?Q?s1s3KwtTLWxebewdbLpYpHeH38lU5bUgV0JGTYKznjQPLpiLthYwfN4jSSQA?=
 =?us-ascii?Q?muz7PjGpTC+sS42v00zHo927jnbUCR9lDmhX4209LsIb11VYYLaGu07dnD1G?=
 =?us-ascii?Q?Dn9lIF00BnorexrcpxCOZbfwHT1GildZ1/agh1bE3SG9Iy/EYqQ1lPb7WH9A?=
 =?us-ascii?Q?otm+2u1j8Atwgjjgu1G2CRjsrjqdDNN/x5yDxRX1ASau+UUhK9laXWFYeKv1?=
 =?us-ascii?Q?h02DEYSLX/ACmFcgCWXofYNXmez2ZvU3ZSevzdK5tsPoreOIJg0/7KW7Wh5W?=
 =?us-ascii?Q?sQWvE/ap5raMTgJIUY5+WWpIMOY3MmndFDrXtMx2WK/uzFkgSyOIchaXJCEE?=
 =?us-ascii?Q?baC0O0PMbh1UlEL0EfeiPw+ws9yZTj3kIEAzgTZkPdk5A9c6+rSFSt90EadS?=
 =?us-ascii?Q?5Z6nT7fSWdN6TF588tHWrYVgqbrgYxr216C+zumz6uPwfxsovvAoEK7ITc8i?=
 =?us-ascii?Q?nYZbJS5+mh6Dv2RvkDGzHwzUA+Wrl/+nx2ODn7uLbaU/XEClT03W2ZdIKyGE?=
 =?us-ascii?Q?PfB7aDi2ubPG0gmG6dqJH4TBMX0OJlLv1ipc3IFyV/G4HheJHiRg5KRy+vme?=
 =?us-ascii?Q?J/NOlCe4c7/hJclbWFE9A8lSEtufwHJQl0wA+FZjv6TjeP1o0Ja3HMSK1B71?=
 =?us-ascii?Q?Z6RQJQPu53IjoUQoz3BNyPfJX9453ntcFlMm4aEbZXiOGxuvk7Pf9BY3WEeY?=
 =?us-ascii?Q?wEP8KH2Xn0SyKlo1Xn/i5mcts8Ucm+a8/psC0Zxl8FR2s++X4Kbbe3QJLu9H?=
 =?us-ascii?Q?mGMpdpP4jKxQUdSg7svhBEGHSmmwF+DDWqkM6FR5iPVcmq6z9XVFbrV6lG6w?=
 =?us-ascii?Q?FDah9YesIc2cv9c2isX6x13atZnnRaI=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e95d419-8cc2-46b5-ca0e-08df66e76751
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:40:17.1015 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6UWcOy7pa6Ze9R4ySDOlxxLB5DW8NGyDhPltPGBrYq+3Mc029a1BlrYZJtdaiN2F0hhl8zw518YTgo/joHvz7URjvSIkY+Zx9NjuJgX2g1k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6044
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

The firmware is controlled through a command path located in the
common configuration space of BAR0. Commands are written into a ring
of BD entries shared with the firmware, and the result is polled
from the same entry.

At probe the driver resets the function, walks the capability
descriptors at the start of BAR0 to locate the configuration spaces,
and creates the command channel if the firmware reports it.
The command channel is only used by the primary process.

Add the command channel abstraction, the command path backend
and the capability negotiation which creates the channel.

Signed-off-by: Jayden Tian <jayden.tian@jaguarmicro.com>
---
 drivers/common/jmnd2/jmnd2_common_core.c      | 232 ++++++
 drivers/common/jmnd2/jmnd2_common_core.h      |   2 +
 drivers/common/jmnd2/jmnd2_common_priv.h      |  76 ++
 .../common/jmnd2/jnet_channel/jmnd2_cmd_api.c | 100 +++
 .../common/jmnd2/jnet_channel/jmnd2_cmd_api.h | 232 ++++++
 .../common/jmnd2/jnet_channel/jmnd2_cmdpath.c | 723 ++++++++++++++++++
 drivers/common/jmnd2/meson.build              |   3 +
 7 files changed, 1368 insertions(+)
 create mode 100644 drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c
 create mode 100644 drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h
 create mode 100644 drivers/common/jmnd2/jnet_channel/jmnd2_cmdpath.c

diff --git a/drivers/common/jmnd2/jmnd2_common_core.c b/drivers/common/jmnd2/jmnd2_common_core.c
index 35d7bfa3e7..ca27518a9c 100644
--- a/drivers/common/jmnd2/jmnd2_common_core.c
+++ b/drivers/common/jmnd2/jmnd2_common_core.c
@@ -13,8 +13,11 @@
 #include <bus_pci_driver.h>
 #include <eal_export.h>
 #include <rte_common.h>
+#include <rte_cycles.h>
 #include <rte_errno.h>
+#include <rte_io.h>
 
+#include "jmnd2_cmd_api.h"
 #include "jmnd2_common_core.h"
 
 static pthread_mutex_t devices_list_lock = PTHREAD_MUTEX_INITIALIZER;
@@ -28,6 +31,30 @@ static TAILQ_HEAD(jmnd_drivers, jmnd_class_driver) drivers_list =
 static TAILQ_HEAD(jmnd_devices, jmnd_common_device) devices_list =
 				TAILQ_HEAD_INITIALIZER(devices_list);
 
+/* Read a structure from the BAR with 32-bit accesses. */
+static void
+jmnd_bar_read(const void *addr, void *dst, size_t len)
+{
+	const uint8_t *src = addr;
+	uint8_t *out = dst;
+	uint32_t val;
+	size_t i;
+
+	for (i = 0; i + sizeof(val) <= len; i += sizeof(val)) {
+		val = rte_read32(src + i);
+		memcpy(out + i, &val, sizeof(val));
+	}
+
+	for (; i < len; i++)
+		out[i] = rte_read8(src + i);
+}
+
+static void
+jmnd_dev_status_set(struct jmnd_common_space *space, uint8_t status)
+{
+	rte_write8(rte_read8(&space->dev_status) | status, &space->dev_status);
+}
+
 /* Match the PCI Driver and Device using the ID Table */
 static bool
 jmnd_pci_match(const struct rte_pci_id *id_table_map,
@@ -196,6 +223,201 @@ drivers_probe(uint32_t user_classes, struct jmnd_common_device *cdev)
 	return ret;
 }
 
+static int
+jmnd_cap_get(struct jmnd_public_data *pub_data, struct jmnd_desc_header *desc_header,
+	     uint64_t bar0_len)
+{
+	uint8_t *p = NULL;
+	struct jmnd_desc_body_type desc_body = { 0 };
+	uint8_t *space_addr = NULL;
+	uint64_t desc_end;
+	uint64_t cap_offset;
+
+	if (desc_header->magic_num != JMND_MAGIC_NUM) {
+		JMND2_COMMON_LOG(ERR, "invalid desc!");
+		return INIT_DESC_HEADER_ERR;
+	}
+
+	desc_end = (uint64_t)JMND_BAR0_FOR_VIRTIO + sizeof(struct jmnd_desc_header) +
+		(uint64_t)desc_header->cap_cnt * JMND_CAP_DESC_LEN;
+	if (desc_end > bar0_len) {
+		JMND2_COMMON_LOG(ERR, "cap desc table (cnt %u) exceeds bar0!",
+				desc_header->cap_cnt);
+		return INIT_DESC_HEADER_ERR;
+	}
+
+	p = (uint8_t *)pub_data->bar_addr[0] +
+		JMND_BAR0_FOR_VIRTIO + sizeof(struct jmnd_desc_header);
+	for (uint16_t i = 0; i < desc_header->cap_cnt; i++) {
+		jmnd_bar_read(p, &desc_body, sizeof(desc_body));
+		JMND2_COMMON_LOG(DEBUG, "cap type %u, offset %u, len %u", desc_body.cap_type,
+				desc_body.offset, desc_body.length);
+		cap_offset = (uint64_t)desc_body.offset * 4096;
+		if (cap_offset >= bar0_len) {
+			JMND2_COMMON_LOG(ERR, "cap offset %u exceeds bar0!",
+					desc_body.offset);
+			return INIT_DESC_HEADER_ERR;
+		}
+		space_addr = (uint8_t *)pub_data->bar_addr[0] + cap_offset;
+		if (desc_body.cap_type == JMND_NET_SPACE_TYPE) {
+			if (sizeof(struct jmnd_net_cfg_space) > bar0_len - cap_offset) {
+				JMND2_COMMON_LOG(ERR, "net cfg space exceeds bar0!");
+				return INIT_DESC_HEADER_ERR;
+			}
+			pub_data->cfg.p_net_cfg_space =
+				(struct jmnd_net_cfg_space *)space_addr;
+		}
+		p += JMND_CAP_DESC_LEN;
+	}
+
+	if (!pub_data->cfg.p_net_cfg_space) {
+		JMND2_COMMON_LOG(ERR, "no net cfg space!");
+		return INIT_NO_NET_CAP_ERR;
+	}
+
+	return INIT_NO_ERR;
+}
+
+static int
+jmnd_event_path_setup(struct jmnd_public_data *pub_data)
+{
+	struct jmnd_common_space *p_com_space = pub_data->cfg.p_common_cfg_space;
+
+	rte_write16(JMND_MSI_NO_VECTOR, &p_com_space->event_vector);
+
+	return INIT_NO_ERR;
+}
+
+static int
+jmnd_cmd_path_setup(struct jmnd_common_device *cdev)
+{
+	char name[JMND_CMD_CHANNEL_NAME_SIZE] = {0};
+	char devname[PCI_PRI_STR_SIZE];
+	struct rte_pci_device *pci_dev = RTE_BUS_DEVICE(cdev->dev, struct rte_pci_device);
+	struct jmnd_cmd_channel_param param = {};
+	struct jmnd_public_data *pub_data = &cdev->pub_data;
+
+	/* The name is used for memzones, it must be unique across PCI domains. */
+	rte_pci_device_name(&pci_dev->addr, devname, sizeof(devname));
+	snprintf(name, sizeof(name), "%s_cmdp", devname);
+	param.channel_type = JMND_CMD_CHANNEL_CMD_PATH;
+	param.param.adminq.cfg = pub_data->cfg.p_common_cfg_space;
+	param.param.adminq.entry_num = 1;
+	pub_data->cmd_channel = jmnd2_cmd_channel_create(name, &param);
+
+	if (pub_data->cmd_channel == NULL)
+		return -1;
+	return 0;
+}
+
+static int
+jmnd_cap_nego(struct jmnd_common_device *cdev, uint64_t bar0_len)
+{
+	uint8_t *p = NULL;
+	struct jmnd_desc_header desc_header = { 0 };
+	struct jmnd_common_space *space;
+	uint32_t wait_times = 0;
+	uint8_t dev_status;
+	int ret;
+	uint8_t ctrl_path_caps = 0;
+	uint8_t ctrl_path_status = 0;
+	struct jmnd_public_data *pub_data = &cdev->pub_data;
+	uint64_t common_offset;
+
+	if (pub_data->bar_addr[0] == NULL ||
+	    bar0_len < JMND_BAR0_FOR_VIRTIO + sizeof(desc_header)) {
+		JMND2_COMMON_LOG(ERR, "invalid bar0 addr or len!");
+		return INIT_DESC_HEADER_ERR;
+	}
+
+	/* load the descriptor header */
+	p = (uint8_t *)pub_data->bar_addr[0] + JMND_BAR0_FOR_VIRTIO;
+	jmnd_bar_read(p, &desc_header, sizeof(desc_header));
+	JMND2_COMMON_LOG(DEBUG, "desc header magic num 0x%x", desc_header.magic_num);
+	JMND2_COMMON_LOG(DEBUG, "cap_count = %#x len = %#x offset = %#x",
+			desc_header.cap_cnt, desc_header.config_len, desc_header.config_offset);
+
+	if (desc_header.magic_num != JMND_MAGIC_NUM) {
+		JMND2_COMMON_LOG(ERR, "invalid desc magic 0x%x!", desc_header.magic_num);
+		return INIT_DESC_HEADER_ERR;
+	}
+
+	/* the offset is in units of 4 bytes */
+	common_offset = (uint64_t)desc_header.config_offset * sizeof(uint32_t);
+	if (common_offset >= bar0_len ||
+	    sizeof(struct jmnd_common_space) > bar0_len - common_offset) {
+		JMND2_COMMON_LOG(ERR, "common cfg space offset %u exceeds bar0!",
+				desc_header.config_offset);
+		return INIT_DESC_HEADER_ERR;
+	}
+	space = (struct jmnd_common_space *)((uint32_t *)pub_data->bar_addr[0] +
+					     desc_header.config_offset);
+	pub_data->cfg.p_common_cfg_space = space;
+
+	/* reset the device and wait for dev_status to be cleared */
+	rte_write8(JMND_DEV_RESET, &space->reset_dev);
+	do {
+		rte_delay_us_sleep(100);
+		wait_times++;
+		dev_status = rte_read8(&space->dev_status);
+	} while (wait_times < JMND_WAIT_DEV_STATUS_TO_INIT_TIMES &&
+		 dev_status != JMND_DEV_STATUS_INIT);
+
+	if (dev_status != JMND_DEV_STATUS_INIT) {
+		JMND2_COMMON_LOG(ERR, "device reset(%d) failed!", dev_status);
+		jmnd_dev_status_set(space, JMND_DEV_STATUS_FAIL);
+		return INIT_RESET_FAIL;
+	}
+
+	jmnd_dev_status_set(space, JMND_DEV_STATUS_ACK | JMND_DEV_STATUS_DRIVER);
+	JMND2_COMMON_LOG(DEBUG, "set common config space dev status to ACK and DRIVER");
+	ret = jmnd_cap_get(pub_data, &desc_header, bar0_len);
+	if (ret < 0) {
+		JMND2_COMMON_LOG(ERR, "get cap err! ret = %d", ret);
+		return ret;
+	}
+
+	jmnd_dev_status_set(space, JMND_DEV_STATUS_CAPS_OK);
+	JMND2_COMMON_LOG(DEBUG, "set common config space dev status to CAPS OK");
+
+	/* read ctrl path caps and config path */
+	ctrl_path_caps = rte_read8(&space->ctrl_path_caps);
+
+	if (ctrl_path_caps & JMND_COMMAND_PATH) {
+		JMND2_COMMON_LOG(DEBUG, "need init command path!");
+		ret = jmnd_cmd_path_setup(cdev);
+	} else {
+		JMND2_COMMON_LOG(ERR, "need cap command path!");
+		return -1;
+	}
+
+	if (ret < 0) {
+		JMND2_COMMON_LOG(ERR, "cmd path setup err! ret = %d", ret);
+		return ret;
+	}
+
+	if (ctrl_path_caps & JMND_EVENT_PATH) {
+		ret = jmnd_event_path_setup(pub_data);
+		if (ret < 0) {
+			JMND2_COMMON_LOG(ERR, "event_path setup err! ret = %d", ret);
+			return ret;
+		}
+	}
+
+	ctrl_path_status = rte_read8(&space->ctrl_path_status);
+
+	if (!(ctrl_path_status & JMND_COMMAND_PATH_OK) && !(ctrl_path_status & JMND_ADMIN_Q_OK)) {
+		JMND2_COMMON_LOG(ERR, "ctrl path status err! (%d)", ctrl_path_status);
+		jmnd_dev_status_set(space, JMND_DEV_STATUS_FAIL);
+		return INIT_CTRL_PATH_ERR;
+	}
+
+	jmnd_dev_status_set(space, JMND_DEV_STATUS_CTRL_PATH_OK);
+	JMND2_COMMON_LOG(DEBUG, "ctrl path(%d) init success!", ctrl_path_status);
+
+	return INIT_NO_ERR;
+}
+
 static struct jmnd_common_device *
 to_jmnd_device(struct rte_device *dev)
 {
@@ -220,6 +442,8 @@ jmnd_common_dev_release(struct jmnd_common_device *cdev)
 	TAILQ_REMOVE(&devices_list, cdev, next);
 	pthread_mutex_unlock(&devices_list_lock);
 
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY && cdev->pub_data.cmd_channel != NULL)
+		jmnd2_cmd_channel_destroy(cdev->pub_data.cmd_channel);
 	free(cdev);
 }
 
@@ -306,6 +530,14 @@ jmnd2_common_dev_probe(struct rte_device *dev, uint32_t dev_class)
 		cdev->pub_data.bar_addr[0] = (void *)pci_dev->mem_resource[0].addr;
 		JMND2_COMMON_LOG(DEBUG, "bar0 mapped, len=%zu",
 				 (size_t)pci_dev->mem_resource[0].len);
+		/* The command channel is only used by the primary process. */
+		if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
+			ret = jmnd_cap_nego(cdev, pci_dev->mem_resource[0].len);
+			if (ret < 0) {
+				JMND2_COMMON_LOG(ERR, "cap nego or channel init failed");
+				goto class_err;
+			}
+		}
 	}
 
 	/* load the class drivers */
diff --git a/drivers/common/jmnd2/jmnd2_common_core.h b/drivers/common/jmnd2/jmnd2_common_core.h
index f9eb652532..f08f70ff11 100644
--- a/drivers/common/jmnd2/jmnd2_common_core.h
+++ b/drivers/common/jmnd2/jmnd2_common_core.h
@@ -13,6 +13,8 @@
 #include "jmnd2_common_logs.h"
 #include "jmnd2_common_priv.h"
 
+#define JMND_MAGIC_NUM		0xdeadbeef
+
 bool
 jmnd2_dev_is_pci(const struct rte_device *dev);
 
diff --git a/drivers/common/jmnd2/jmnd2_common_priv.h b/drivers/common/jmnd2/jmnd2_common_priv.h
index dc55a16e22..5b5d469cf2 100644
--- a/drivers/common/jmnd2/jmnd2_common_priv.h
+++ b/drivers/common/jmnd2/jmnd2_common_priv.h
@@ -13,10 +13,20 @@
 #include <rte_bitops.h>
 #include <rte_pci.h>
 
+#include "jmnd2_cmd_api.h"
+
 #ifdef __cplusplus
 extern "C" {
 #endif /* __cplusplus */
 
+#define JMND_CAP_DESC_LEN         8
+#define JMND_DEV_RESET            1
+
+#define JMND_BAR0_FOR_VIRTIO 0
+#define JMND_MSI_NO_VECTOR 0xFFFF
+
+#define JMND_WAIT_DEV_STATUS_TO_INIT_TIMES 1000
+
 #define PCI_MAX_BAR_NUM 6
 
 #define PCI_VENDOR_ID_JMND			0x1F53
@@ -27,6 +37,61 @@ enum jmnd_eswitch_mode {
 	JMND_ESWITCH_LEGACY,
 };
 
+enum jmnd_dev_status {
+	JMND_DEV_STATUS_INIT            = (0),
+	JMND_DEV_STATUS_ACK             = (1 << 0),
+	JMND_DEV_STATUS_DRIVER          = (1 << 1),
+	JMND_DEV_STATUS_CAPS_OK         = (1 << 2),
+	JMND_DEV_STATUS_CTRL_PATH_OK    = (1 << 3),
+	JMND_DEV_STATUS_FAIL            = (1 << 7),
+	JMND_DEV_STATUS_INITING         = (0xFF),
+};
+
+enum jmnd_space_type {
+	JMND_COMMON_SPACE_TYPE = 1,
+	JMND_NET_SPACE_TYPE,
+	JMND_RDMA_SPACE_TYPE,
+	JMND_OFFLOAD_SPACE_TYPE,
+	JMND_RESOURCE_SPACE_TYPE,
+};
+
+enum jmnd_ctrl_path_cap {
+	JMND_COMMAND_PATH = 1 << 0,
+	JMND_ADMIN_Q      = 1 << 1,
+	JMND_EVENT_PATH   = 1 << 2,
+	JMND_EVENT_CQ     = 1 << 3,
+};
+
+enum jmnd_ctrl_path_status {
+	JMND_COMMAND_PATH_OK = 1 << 0,
+	JMND_ADMIN_Q_OK      = 1 << 1,
+	JMND_EVENT_PATH_OK   = 1 << 2,
+	JMND_EVENT_CQ_OK     = 1 << 3,
+};
+
+enum jmnd_init_code {
+	INIT_NO_ERR,
+	INIT_NO_NET_CAP_ERR = -2,
+	INIT_RESET_FAIL = -3,
+	INIT_CTRL_PATH_ERR = -4,
+	INIT_DESC_HEADER_ERR = -5,
+};
+
+struct jmnd_desc_header {
+	uint32_t magic_num;
+	uint32_t cap_cnt : 8;
+	uint32_t config_len : 12;
+	uint32_t config_offset : 12;
+};
+
+struct jmnd_desc_body_type {
+	uint32_t cap_type:8;
+	uint32_t ru_size:12;
+	uint32_t ru_max:12;
+	uint32_t length:12;
+	uint32_t offset:20;
+};
+
 enum e_jmnd_evt_entry_type {
 	E_EVT_ENTRY_LSC = 0x201,
 };
@@ -56,12 +121,23 @@ struct jmnd_evt_buff {
 	uint8_t event_entries[JMND_EVT_ENTRY_LEN_MAX * 4];
 };
 
+struct jmnd_net_cfg_space {
+	uint32_t doorbell;
+};
+
+struct jmnd_p_cfg {
+	struct jmnd_common_space *p_common_cfg_space;
+	struct jmnd_net_cfg_space *p_net_cfg_space;
+};
+
 enum jmnd_class {
 	JMND_CLASS_ETH = RTE_BIT32(0),
 };
 
 struct jmnd_public_data {
 	void *bar_addr[PCI_MAX_BAR_NUM];
+	struct jmnd_cmd_channel *cmd_channel;
+	struct jmnd_p_cfg cfg;
 };
 
 struct jmnd_common_device {
diff --git a/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c
new file mode 100644
index 0000000000..bde89fd9a2
--- /dev/null
+++ b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c
@@ -0,0 +1,100 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+
+#include <stdio.h>
+#include <stdlib.h>
+
+#include <rte_spinlock.h>
+#include <rte_string_fns.h>
+
+#include "jmnd2_cmd_api.h"
+#include "jmnd2_common_logs.h"
+
+void
+jmnd2_cmd_set_status_and_error_type(void *out_data,
+				   uint8_t status,
+				   uint32_t error_type)
+{
+	struct jmnd_cmd_output_header *out_header;
+
+	out_header = (struct jmnd_cmd_output_header *)out_data;
+	out_header->status = status;
+	out_header->error_type = error_type;
+}
+
+static const struct jmnd_cmd_channel_ops *g_ops_table[JMND_CMD_CHANNEL_MAX];
+
+void
+jmnd2_cmd_channel_register(jmnd_cmd_channel_type_t type,
+			  const struct jmnd_cmd_channel_ops *ops)
+{
+	if (type >= JMND_CMD_CHANNEL_MAX)
+		return;
+
+	g_ops_table[type] = ops;
+}
+
+static const struct jmnd_cmd_channel_ops *
+jmnd_cmd_get_channel_ops(jmnd_cmd_channel_type_t type)
+{
+	if (type >= JMND_CMD_CHANNEL_MAX || !g_ops_table[type]) {
+		JMND2_COMMON_LOG(WARNING, "unsupported channel type %u!", type);
+		return NULL;
+	}
+
+	return g_ops_table[type];
+}
+
+struct jmnd_cmd_channel *
+jmnd2_cmd_channel_create(const char *name,
+			struct jmnd_cmd_channel_param *param)
+{
+	const struct jmnd_cmd_channel_ops *ops = jmnd_cmd_get_channel_ops(param->channel_type);
+	struct jmnd_cmd_channel *channel = NULL;
+	int ret;
+
+	if (ops == NULL)
+		return NULL;
+
+	channel = calloc(1, sizeof(*channel));
+	if (channel == NULL) {
+		JMND2_COMMON_LOG(WARNING, "failed to alloc memory for channel %s", name);
+		return NULL;
+	}
+
+	if (strlcpy(channel->name, name, sizeof(channel->name)) >=
+	    sizeof(channel->name)) {
+		JMND2_COMMON_LOG(WARNING, "channel %s namesize err", name);
+		goto ERR;
+	}
+
+	channel->type = param->channel_type;
+	ret = ops->init(channel, param);
+	if (ret)
+		goto ERR;
+	channel->ops = *ops;
+	rte_spinlock_init(&channel->lock);
+	return channel;
+
+ERR:
+	free(channel);
+	return NULL;
+}
+
+int32_t
+jmnd2_cmd_channel_destroy(struct jmnd_cmd_channel *channel)
+{
+	struct jmnd_cmd_channel_ops *ops = NULL;
+	int32_t ret;
+
+	if (!channel) {
+		JMND2_COMMON_LOG(WARNING, "cannot destroy NULL channel");
+		return -1;
+	}
+	ops = &channel->ops;
+	ret = ops->cleanup(channel);
+	free(channel);
+	return ret;
+}
diff --git a/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h
new file mode 100644
index 0000000000..9c9f7506b2
--- /dev/null
+++ b/drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h
@@ -0,0 +1,232 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+#ifndef _JMND2_CMD_API_H_
+#define _JMND2_CMD_API_H_
+
+#include <stdint.h>
+
+#include <rte_common.h>
+#include <rte_memzone.h>
+#include <rte_spinlock.h>
+
+#define JMND_DESC_CMD_DATA_LEN		1024
+
+#define JMND_ADMIN_Q_ENTRY_NUM_MAX	32
+#define JMND_CMD_PATH_ENTRY_NUM_MAX	1
+#define JMND_INLINE_CMD_DATA_LEN_MAX	36 /* in bytes */
+#define JMND_CMD_POLL_MAX_NUM		(1000000)
+
+#define JMND_CMD_DATA_DIRECTION_INPUT	0
+#define JMND_CMD_DATA_DIRECTION_OUTPUT	1
+
+enum jmnd_cmd_send_status {
+	CMD_SEND_STAT_SEND_ERR = -2,
+	CMD_SEND_STAT_OUT_BUF_ERR = -4,
+};
+
+struct jmnd_cmd_output_header {
+	uint32_t error_type : 24;
+	uint32_t status : 8;
+};
+
+static inline void *
+jmnd_cmd_out_data(struct jmnd_cmd_output_header *hdr)
+{
+	return hdr + 1;
+}
+
+struct jmnd_channel_mem {
+	void *addr;
+	rte_iova_t iova;
+	const struct rte_memzone *mz;
+	uint32_t len;
+};
+
+struct jmnd_cmd_channel;
+struct jmnd_cmd_channel_param;
+
+/*
+ * OPs
+ */
+typedef int32_t (*jmnd_cmd_channel_init_t)(struct jmnd_cmd_channel *channel,
+					   struct jmnd_cmd_channel_param *param);
+typedef int32_t (*jmnd_cmd_channel_cleanup_t)(struct jmnd_cmd_channel *channel);
+typedef int32_t (*jmnd_cmd_send_cpy_t)(struct jmnd_cmd_channel *channel, char *cmd_data,
+				       int32_t cmd_data_size, int32_t result_buf_size);
+typedef int32_t (*jmnd_cmd_poll_result_t)(struct jmnd_cmd_channel *channel, uint8_t cid,
+					  char *result_addr, int32_t *result_length);
+
+struct jmnd_cmd_channel_ops {
+	jmnd_cmd_channel_init_t init;
+	jmnd_cmd_channel_cleanup_t cleanup;
+	jmnd_cmd_send_cpy_t send_cpy;
+	jmnd_cmd_poll_result_t poll_result;
+};
+
+/*
+ * Data Structures
+ */
+/*Command Transport Layer - Mem Entry*/
+struct __rte_packed_begin jmnd_cmd_bd {
+	uint8_t signature;
+	uint8_t block_num;
+	uint8_t reserved;
+	uint8_t cid;
+	uint32_t cmd_data_length;
+	uint64_t next_pointer;
+	uint32_t next_length;
+	char cmd_data[];
+} __rte_packed_end;
+
+struct __rte_packed_begin jmnd_cmd_entry {
+	uint32_t input_length;
+	uint32_t output_length;
+	uint32_t input_bd_iova_lo;
+	uint32_t input_bd_iova_hi;
+	uint32_t output_bd_iova_lo;
+	uint32_t output_bd_iova_hi;
+	uint32_t inline_cmd_data[9];
+	uint8_t owner:1;
+	uint8_t output_inline:1;
+	uint8_t input_inline:1;
+	uint8_t event_notify:1;
+	uint8_t status:4;
+	uint8_t signature;
+#define JMND_CMD_PROTOCOL_RAW 0
+	uint8_t cmd_encap_type;
+	uint8_t cid;
+} __rte_packed_end;
+
+enum cmd_entry_owner {
+	CMD_ENTRY_DRV_PROCESSING,
+	CMD_ENTRY_DEV_PROCESSING = 1,
+};
+
+enum jmnd_cmd_entry_status {
+	CMD_ENTRY_NO_ERR,
+	CMD_ENTRY_DEV_CHECK_ERR = 1,
+	CMD_ENTRY_CMD_BD_CID_ERR = 2,
+	CMD_ENTRY_CMD_BD_FORMAT_ERR = 3,
+	CMD_ENTRY_OUT_BUF_ERR = 4,
+	CMD_ENTRY_OWNER_BIT_ERR = 5,
+};
+
+/*Command Channel Layer - Common*/
+typedef enum {
+	JMND_CMD_CHANNEL_CMD_PATH = 0,
+	JMND_CMD_CHANNEL_MAX,
+} jmnd_cmd_channel_type_t;
+
+#define JMND_CMD_CHANNEL_NAME_SIZE 32
+
+struct jmnd_cmd_channel {
+	char name[JMND_CMD_CHANNEL_NAME_SIZE];
+	jmnd_cmd_channel_type_t type;
+	/* Serializes channel send/poll access; held by callers (e.g. jmnd2_cmd_send_bcr()). */
+	rte_spinlock_t lock;
+	struct jmnd_cmd_channel_ops ops;
+	void *info;
+};
+
+/*Command Channel Layer - Adminq & Cmd Path*/
+union jmnd_evt_path_status {
+	struct {
+		uint8_t event_busy : 1;
+		uint8_t event_inline : 1;
+		uint8_t reserved2 : 6;
+	};
+	uint8_t event_path_status;
+};
+
+struct jmnd_common_space {
+	uint16_t fw_ver_minor;
+	uint16_t fw_ver_major;
+	uint16_t fw_revision;
+	uint16_t cmd_interface_rev;
+	uint8_t ctrl_path_status;
+	uint8_t ctrl_path_caps;
+	uint8_t dev_status;
+	uint8_t reset_dev;
+	union {
+		uint32_t cmd_doorbell;
+		struct {
+			uint32_t cmd_path_doorbell : 1;
+			uint32_t reserved0 : 31;
+		};
+	};
+
+	uint8_t cmd_path_entry[64];
+	uint8_t reserved1[32];
+	uint8_t event_buffer[32];
+	uint32_t event_buffer_base_addr_low;
+	uint32_t event_buffer_base_addr_high;
+	union jmnd_evt_path_status evt_status;
+	uint8_t event_buffer_size;
+	uint16_t event_vector;
+	uint16_t event_credit_doorbell;
+	uint16_t reserved3;
+	uint16_t reserved4;
+	uint16_t admin_queue_size;
+	uint32_t admin_queue_doorbell;
+	uint32_t admin_queue_base_addr_low;
+	uint32_t admin_queue_base_addr_high;
+	uint32_t shared_resource_lock;
+	uint32_t shared_resource_doorbell;
+	uint32_t extra_admin_doorbell;
+	uint8_t reserved5[52];
+	uint64_t timestamp;
+	uint8_t debug_info[64];
+};
+
+struct jmnd_cmd_param_adminq {
+	uint32_t entry_num;
+	struct jmnd_common_space *cfg;
+};
+
+struct jmnd_cmd_entry_item {
+	int16_t entry_id;
+	struct jmnd_cmd_channel *channel;
+	volatile struct jmnd_cmd_entry *entry; /*VA*/
+	struct jmnd_cmd_bd *input_bd; /*VA*/
+	struct jmnd_cmd_bd *output_bd; /*VA*/
+	struct jmnd_cmd_entry_item *next;
+};
+
+struct jmnd_cmd_channel_adminq {
+	struct jmnd_channel_mem **entry_input_bd_mems;
+	struct jmnd_channel_mem **entry_output_bd_mems;
+	struct jmnd_cmd_entry *entry_base;
+	int32_t entry_num;
+	void *doorbell_addr;
+	struct jmnd_cmd_entry_item *entry_items;
+	struct jmnd_cmd_entry_item *free_entry_head;
+	struct jmnd_cmd_entry_item *busy_entry_head;
+};
+
+struct jmnd_cmd_channel_param {
+	jmnd_cmd_channel_type_t channel_type;
+	union {
+		struct jmnd_cmd_param_adminq adminq;
+	} param;
+};
+
+/*
+ * APIs
+ */
+struct jmnd_cmd_channel *
+jmnd2_cmd_channel_create(const char *name, struct jmnd_cmd_channel_param *param);
+int32_t
+jmnd2_cmd_channel_destroy(struct jmnd_cmd_channel *channel);
+
+void
+jmnd2_cmd_set_status_and_error_type(void *out_data,
+				   uint8_t status,
+				   uint32_t error_type);
+
+void
+jmnd2_cmd_channel_register(jmnd_cmd_channel_type_t type,
+			   const struct jmnd_cmd_channel_ops *ops);
+
+#endif /* _JMND2_CMD_API_H_ */
diff --git a/drivers/common/jmnd2/jnet_channel/jmnd2_cmdpath.c b/drivers/common/jmnd2/jnet_channel/jmnd2_cmdpath.c
new file mode 100644
index 0000000000..f046ab6479
--- /dev/null
+++ b/drivers/common/jmnd2/jnet_channel/jmnd2_cmdpath.c
@@ -0,0 +1,723 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Shenzhen Yunbao Microsystems Co., Ltd.
+ * All rights reserved.
+ */
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <rte_common.h>
+#include <rte_cycles.h>
+#include <rte_io.h>
+#include <rte_lcore.h>
+#include <rte_memzone.h>
+
+#include "jmnd2_cmd_api.h"
+#include "jmnd2_common_logs.h"
+
+#define JMND_BYTE2DW(x) ((uint32_t)(((uint64_t)(x) + 3) >> 2))
+#define JMND_DW2BYTE(x) ((x) << 2)
+
+static uint8_t
+jmnd_xor(const uint8_t *start, uint32_t size)
+{
+	uint8_t result = start[0];
+
+	for (uint32_t i = 1; i < size; i++)
+		result = result ^ start[i];
+
+	return result;
+}
+
+/* sub func */
+static void
+jmnd_bar_write_by_8bytes(const void *from, volatile void *to, size_t size)
+{
+	const uint8_t *src = from;
+	volatile uint8_t *dest = to;
+	uint64_t val;
+	size_t i;
+
+	for (i = 0; i + sizeof(val) <= size; i += sizeof(val)) {
+		memcpy(&val, src + i, sizeof(val));
+		rte_write64(val, dest + i);
+	}
+
+	for (; i < size; i++)
+		rte_write8(src[i], dest + i);
+}
+
+static void
+jmnd_bar_read_by_8bytes(const volatile void *from, void *to, size_t size)
+{
+	const volatile uint8_t *src = from;
+	uint8_t *dest = to;
+	uint64_t val;
+	size_t i;
+
+	for (i = 0; i + sizeof(val) <= size; i += sizeof(val)) {
+		val = rte_read64(src + i);
+		memcpy(dest + i, &val, sizeof(val));
+	}
+
+	for (; i < size; i++)
+		dest[i] = rte_read8(src + i);
+}
+
+static void
+jmnd_memset_zero_by_8bytes(volatile void *to, size_t size)
+{
+	volatile uint8_t *dest = to;
+	size_t i;
+
+	for (i = 0; i + sizeof(uint64_t) <= size; i += sizeof(uint64_t))
+		rte_write64(0, dest + i);
+
+	for (; i < size; i++)
+		rte_write8(0, dest + i);
+}
+
+static struct jmnd_cmd_entry_item *
+jmnd_entry_list_init(struct jmnd_cmd_entry *entry_base,
+		     struct jmnd_cmd_channel *channel, int32_t entry_num)
+{
+	struct jmnd_cmd_entry_item *head_item = NULL;
+	struct jmnd_cmd_entry_item *tail = NULL;
+
+	if (entry_num < JMND_CMD_PATH_ENTRY_NUM_MAX ||
+	    entry_num > JMND_ADMIN_Q_ENTRY_NUM_MAX) {
+		JMND2_COMMON_LOG(WARNING, "unsupport entry number %d", entry_num);
+		goto ERR;
+	}
+
+	head_item = calloc(entry_num, sizeof(struct jmnd_cmd_entry_item));
+	if (head_item == NULL) {
+		JMND2_COMMON_LOG(WARNING, "Failed to alloc memory for entry_list");
+		goto ERR;
+	}
+
+	/* the command path entry is in the BAR, access it 8 bytes at a time */
+	jmnd_memset_zero_by_8bytes(entry_base, entry_num * sizeof(struct jmnd_cmd_entry));
+
+	tail = head_item;
+	for (int32_t i = 0; i < entry_num; i++) {
+		struct jmnd_cmd_entry_item *entry_item = head_item + i;
+
+		entry_item->channel = channel;
+		entry_item->entry_id = i;
+		entry_item->entry = (struct jmnd_cmd_entry *)(entry_base + i);
+		entry_item->next = NULL;
+
+		if (i != 0) {
+			while (tail->next != NULL)
+				tail = tail->next;
+
+			tail->next = entry_item;
+		}
+	}
+
+	return head_item;
+
+ERR:
+	free(head_item);
+
+	return NULL;
+}
+
+static struct jmnd_cmd_entry_item *
+jmnd_cmd_entry_alloc(struct jmnd_cmd_channel_adminq *info)
+{
+	struct jmnd_cmd_entry_item *current_item = NULL;
+
+	if (info->free_entry_head == NULL) {
+		JMND2_COMMON_LOG(WARNING, "free entry list null!");
+		return NULL;
+	}
+
+	current_item = info->free_entry_head;
+
+	info->free_entry_head = current_item->next;
+	current_item->next = NULL;
+
+	return current_item;
+}
+
+static void
+jmnd_reset_entry_item(struct jmnd_cmd_entry_item *entry_item)
+{
+	volatile struct jmnd_cmd_entry *entry = entry_item->entry;
+
+	entry_item->input_bd = NULL;
+	entry_item->output_bd = NULL;
+	entry_item->next = NULL;
+
+	if (entry)
+		jmnd_memset_zero_by_8bytes(entry, sizeof(struct jmnd_cmd_entry));
+}
+
+static int32_t
+jmnd_cmd_entry_free(struct jmnd_cmd_entry_item *entry_item)
+{
+	struct jmnd_cmd_channel_adminq *info = NULL;
+	struct jmnd_cmd_channel *channel = entry_item->channel;
+	struct jmnd_cmd_entry_item *last_item = NULL;
+
+	info = (struct jmnd_cmd_channel_adminq *)channel->info;
+	if (entry_item->next) {
+		JMND2_COMMON_LOG(WARNING, "entry item not in inflight, can't free");
+		return -1;
+	}
+	jmnd_reset_entry_item(entry_item);
+
+	last_item = info->free_entry_head;
+
+	if (last_item == NULL) {
+		info->free_entry_head = entry_item;
+	} else {
+		/* To be optimized */
+		while (last_item->next != NULL)
+			last_item = last_item->next;
+		last_item->next = entry_item;
+	}
+
+	return 0;
+}
+
+static int32_t
+jmnd_build_cmd_bd(void *bd_ptr, char *cmd_data,
+		  int32_t cmd_data_size, uint8_t is_input)
+{
+	struct jmnd_cmd_bd *cmd_bd;
+	uint8_t signature;
+
+	cmd_bd = (struct jmnd_cmd_bd *)bd_ptr;
+
+	memset(cmd_bd, 0, cmd_data_size + sizeof(struct jmnd_cmd_bd));
+	cmd_bd->block_num = 0;
+	cmd_bd->cmd_data_length = JMND_BYTE2DW(cmd_data_size);
+	cmd_bd->next_pointer = 0;
+	cmd_bd->next_length = 0;
+	if (is_input && cmd_data) {
+		memcpy(cmd_bd->cmd_data, cmd_data, cmd_data_size);
+		signature = jmnd_xor((uint8_t *)cmd_bd, cmd_data_size + sizeof(struct jmnd_cmd_bd));
+		cmd_bd->signature = ~signature;
+	}
+
+	return 0;
+}
+
+static inline void
+jmnd_set_entry_parameter(struct jmnd_cmd_entry *entry,
+			 int32_t cmd_data_size, int32_t result_buf_size)
+{
+	entry->cmd_encap_type = JMND_CMD_PROTOCOL_RAW;
+	entry->input_inline = cmd_data_size <= JMND_INLINE_CMD_DATA_LEN_MAX;
+	entry->output_inline = result_buf_size <= JMND_INLINE_CMD_DATA_LEN_MAX;
+	entry->input_length = JMND_BYTE2DW(cmd_data_size);
+	entry->output_length = JMND_BYTE2DW(JMND_INLINE_CMD_DATA_LEN_MAX);
+	entry->status = CMD_ENTRY_NO_ERR;
+	entry->owner = CMD_ENTRY_DEV_PROCESSING;
+}
+
+static inline int32_t
+jmnd_entry_indata_prepare(struct jmnd_cmd_entry *entry,
+			  struct jmnd_cmd_entry_item *entry_item,
+			  struct jmnd_channel_mem *input_mem,
+			  char *cmd_data, int32_t cmd_data_size)
+{
+	if (entry->input_inline) {
+		if (cmd_data_size > 0)
+			memcpy(entry->inline_cmd_data, cmd_data, cmd_data_size);
+	} else if (input_mem != NULL) {
+		if ((uint64_t)cmd_data_size + sizeof(struct jmnd_cmd_bd) > input_mem->len) {
+			JMND2_COMMON_LOG(WARNING, "cmd len %d exceeds max supported %u",
+					cmd_data_size, input_mem->len);
+			return -1;
+		}
+		jmnd_build_cmd_bd(input_mem->addr, cmd_data, cmd_data_size, true);
+		entry->input_bd_iova_lo = (uint32_t)input_mem->iova & 0xFFFFFFFF;
+		entry->input_bd_iova_hi = (uint32_t)(input_mem->iova >> 32) & 0xFFFFFFFF;
+		entry->input_length += JMND_BYTE2DW(sizeof(struct jmnd_cmd_bd));
+		entry_item->input_bd = input_mem->addr;
+	} else {
+		JMND2_COMMON_LOG(WARNING, "no suitable bd mem for no-inline input cmd");
+		return -1;
+	}
+	return 0;
+}
+
+static inline int32_t
+jmnd_entry_outdata_prepare(struct jmnd_cmd_entry *entry,
+			   struct jmnd_cmd_entry_item *entry_item,
+			   struct jmnd_channel_mem *output_mem,
+			   int32_t result_buf_size)
+{
+	if (entry->output_inline)
+		return 0;
+
+	if (output_mem != NULL) {
+		if ((uint64_t)result_buf_size + sizeof(struct jmnd_cmd_bd) > output_mem->len) {
+			JMND2_COMMON_LOG(WARNING, "result len %d exceeds max supported %u",
+					result_buf_size, output_mem->len);
+			return -1;
+		}
+		jmnd_build_cmd_bd(output_mem->addr, NULL,
+				  output_mem->len - sizeof(struct jmnd_cmd_bd), false);
+		entry->output_bd_iova_lo = (uint32_t)output_mem->iova & 0xFFFFFFFF;
+		entry->output_bd_iova_hi = (uint32_t)(output_mem->iova >> 32) & 0xFFFFFFFF;
+		entry->output_length = JMND_BYTE2DW(output_mem->len);
+		entry_item->output_bd = output_mem->addr;
+	} else {
+		JMND2_COMMON_LOG(WARNING, "no suitable bd mem for no-inline result");
+		return -1;
+	}
+	return 0;
+}
+
+static struct jmnd_cmd_entry_item *
+jmnd_data_copy_build_entry(struct jmnd_cmd_channel_adminq *info,
+			   char *cmd_data, int32_t cmd_data_size,
+			   int32_t result_buf_size)
+{
+	struct jmnd_cmd_entry_item *entry_item;
+	struct jmnd_cmd_entry entry = {0};
+	struct jmnd_channel_mem *input_mem, *output_mem;
+	uint8_t signature;
+	int16_t entry_id = 0;
+
+	entry_item = jmnd_cmd_entry_alloc(info);
+	if (!entry_item) {
+		JMND2_COMMON_LOG(WARNING, "entry item alloc fail!");
+		return NULL;
+	}
+
+	entry_id = entry_item->entry_id;
+	input_mem = info->entry_input_bd_mems[entry_id];
+	output_mem = info->entry_output_bd_mems[entry_id];
+
+	jmnd_set_entry_parameter(&entry, cmd_data_size, result_buf_size);
+
+	if (jmnd_entry_indata_prepare(&entry, entry_item, input_mem,
+				      cmd_data, cmd_data_size))
+		goto ERR;
+
+	if (jmnd_entry_outdata_prepare(&entry, entry_item, output_mem,
+				       result_buf_size))
+		goto ERR;
+
+	signature = jmnd_xor((const uint8_t *)&entry, sizeof(struct jmnd_cmd_entry));
+	entry.signature = ~signature;
+	jmnd_bar_write_by_8bytes(&entry, entry_item->entry, sizeof(struct jmnd_cmd_entry));
+
+	return entry_item;
+
+ERR:
+	jmnd_cmd_entry_free(entry_item);
+
+	return NULL;
+}
+
+static inline int32_t
+jmnd_channel_doorbell(struct jmnd_cmd_channel_adminq *info,
+		      struct jmnd_cmd_entry_item *send_item)
+{
+	uint32_t entry_mask = 0;
+	int32_t ret = 0;
+
+	entry_mask |= RTE_BIT32(send_item->entry_id);
+	/* the command path doorbell bit is followed by a 31-bit reserved field */
+	rte_write32(entry_mask, info->doorbell_addr);
+	return ret;
+}
+
+static void
+jmnd_entry_link_busy(struct jmnd_cmd_channel_adminq *info,
+		     struct jmnd_cmd_entry_item *entry_item)
+{
+	struct jmnd_cmd_entry_item *last_item = info->busy_entry_head;
+
+	if (last_item == NULL) {
+		info->busy_entry_head = entry_item;
+	} else {
+		while (last_item->next != NULL)
+			last_item = last_item->next;
+
+		last_item->next = entry_item;
+	}
+}
+
+static struct jmnd_cmd_entry_item *
+jmnd_entry_free_busy(struct jmnd_cmd_channel_adminq *info, uint8_t entry_id)
+{
+	struct jmnd_cmd_entry_item *current_item = info->busy_entry_head;
+	struct jmnd_cmd_entry_item *prev_item = NULL;
+
+	while (current_item != NULL) {
+		if (current_item->entry_id == entry_id)
+			break;
+
+		prev_item = current_item;
+		current_item = current_item->next;
+	}
+
+	if (current_item != NULL) {
+		if (prev_item == NULL)
+			info->busy_entry_head = current_item->next;
+		else
+			prev_item->next = current_item->next;
+		current_item->next = NULL;
+	}
+
+	return current_item;
+}
+
+static struct jmnd_cmd_entry_item *
+jmnd_cmd_entry_poll_busy(struct jmnd_cmd_channel_adminq *info, uint8_t cid)
+{
+	struct jmnd_cmd_entry_item *current_item = info->busy_entry_head;
+	struct jmnd_cmd_entry_item *prev_item = NULL;
+	volatile struct jmnd_cmd_entry *entry = NULL;
+
+	while (current_item != NULL) {
+		if (current_item->entry_id == cid) {
+			entry = current_item->entry;
+			if (entry->owner == CMD_ENTRY_DRV_PROCESSING) {
+				/* need driver process */
+				rte_io_rmb();
+				break;
+			}
+			return NULL;
+		}
+
+		prev_item = current_item;
+		current_item = current_item->next;
+	}
+
+	if (current_item != NULL) {
+		if (prev_item == NULL)
+			info->busy_entry_head = current_item->next;
+		else
+			prev_item->next = current_item->next;
+		current_item->next = NULL;
+	}
+
+	return current_item;
+}
+
+static volatile void *
+jmnd_cmd_entry_get_data(struct jmnd_cmd_entry_item *entry_item,
+			int32_t direction, uint32_t *data_length)
+{
+	volatile void *data_ptr = NULL;
+	volatile struct jmnd_cmd_entry *entry = entry_item->entry;
+
+	if (direction == JMND_CMD_DATA_DIRECTION_INPUT) {
+		if (entry->input_inline)
+			data_ptr = entry->inline_cmd_data;
+		else
+			data_ptr = entry_item->input_bd->cmd_data;
+
+		*data_length = JMND_DW2BYTE(entry->input_length);
+	}
+
+	if (direction == JMND_CMD_DATA_DIRECTION_OUTPUT) {
+		if (entry->output_inline)
+			data_ptr = entry->inline_cmd_data;
+		else
+			data_ptr = entry_item->output_bd->cmd_data;
+
+		*data_length = JMND_DW2BYTE(entry->output_length);
+	}
+
+	return data_ptr;
+}
+
+static struct jmnd_channel_mem *
+jmnd_cmd_alloc_bd_mem(char *name, uint32_t bd_size)
+{
+	struct jmnd_channel_mem *mem = NULL;
+	const struct rte_memzone *mz = NULL;
+
+	mem = calloc(1, sizeof(struct jmnd_channel_mem));
+	if (mem == NULL)
+		return NULL;
+
+	mem->len = bd_size;
+	mz = rte_memzone_reserve_aligned(name,
+					 bd_size, rte_socket_id(),
+					 RTE_MEMZONE_IOVA_CONTIG,
+					 RTE_CACHE_LINE_SIZE);
+	if (mz == NULL) {
+		free(mem);
+		return NULL;
+	}
+
+	mem->addr = mz->addr;
+	mem->iova = mz->iova;
+	mem->mz = mz;
+	return mem;
+}
+
+static void
+jmnd_cmd_free_bd_mem(struct jmnd_channel_mem *bd_mem)
+{
+	rte_memzone_free(bd_mem->mz);
+	free(bd_mem);
+}
+
+static struct jmnd_channel_mem **
+jmnd_cmd_alloc_entrybd_mem(char *name, int32_t entry_num)
+{
+	char mem_name[RTE_MEMZONE_NAMESIZE] = {0};
+	struct jmnd_channel_mem **entry = NULL;
+	uint32_t bd_mem_size = sizeof(struct jmnd_cmd_bd) + JMND_DESC_CMD_DATA_LEN + 512;
+	int32_t i;
+
+	entry = calloc(entry_num, sizeof(struct jmnd_channel_mem *));
+	if (!entry) {
+		JMND2_COMMON_LOG(WARNING, "alloc mem for entry array failed");
+		return NULL;
+	}
+
+	for (i = 0; i < entry_num; i++) {
+		snprintf(mem_name, sizeof(mem_name), "mz_%s_%d", name, i);
+		entry[i] = jmnd_cmd_alloc_bd_mem(mem_name, bd_mem_size);
+		if (entry[i] == NULL) {
+			JMND2_COMMON_LOG(WARNING, "alloc mem for entry failed");
+			goto ERR;
+		}
+	}
+
+	return entry;
+
+ERR:
+	for (; i > 0; i--) {
+		if (entry[i - 1] != NULL)
+			jmnd_cmd_free_bd_mem(entry[i - 1]);
+	}
+
+	free(entry);
+	return NULL;
+}
+
+static void
+jmnd_cmd_free_entrybd_mem(struct jmnd_channel_mem **input_mem,
+			  struct jmnd_channel_mem **output_mem, int32_t entry_num)
+{
+	int32_t i = 0;
+
+	if (input_mem) {
+		for (i = 0; i < entry_num; i++) {
+			if (input_mem[i])
+				jmnd_cmd_free_bd_mem(input_mem[i]);
+		}
+		free(input_mem);
+	}
+
+	if (output_mem) {
+		for (i = 0; i < entry_num; i++) {
+			if (output_mem[i])
+				jmnd_cmd_free_bd_mem(output_mem[i]);
+		}
+		free(output_mem);
+	}
+}
+
+/* ops */
+static int32_t
+jmnd_cmdpath_channel_init(struct jmnd_cmd_channel *channel,
+			  struct jmnd_cmd_channel_param *channel_param)
+{
+	struct jmnd_cmd_param_adminq *param = &channel_param->param.adminq;
+	struct jmnd_cmd_channel_adminq *cmdpath = NULL;
+	char in_name[RTE_MEMZONE_NAMESIZE] = {0};
+	char out_name[RTE_MEMZONE_NAMESIZE] = {0};
+
+	cmdpath = calloc(1, sizeof(*cmdpath));
+	if (cmdpath == NULL) {
+		JMND2_COMMON_LOG(WARNING, "Failed to alloc memory for cmdpath %s", channel->name);
+		return -1;
+	}
+	cmdpath->entry_num = param->entry_num;
+	cmdpath->doorbell_addr = &param->cfg->cmd_doorbell;
+	cmdpath->entry_base = (struct jmnd_cmd_entry *)param->cfg->cmd_path_entry;
+
+	snprintf(in_name, sizeof(in_name), "%s_in", channel->name);
+	snprintf(out_name, sizeof(out_name), "%s_out", channel->name);
+
+	cmdpath->entry_input_bd_mems =
+		jmnd_cmd_alloc_entrybd_mem(in_name, cmdpath->entry_num);
+	cmdpath->entry_output_bd_mems =
+		jmnd_cmd_alloc_entrybd_mem(out_name, cmdpath->entry_num);
+
+	if (cmdpath->entry_input_bd_mems == NULL ||
+	    cmdpath->entry_output_bd_mems == NULL) {
+		JMND2_COMMON_LOG(WARNING, "Failed to init bd mems");
+		goto ERR;
+	}
+	cmdpath->entry_items =
+		jmnd_entry_list_init(cmdpath->entry_base, channel, cmdpath->entry_num);
+	if (cmdpath->entry_items == NULL) {
+		JMND2_COMMON_LOG(WARNING, "Failed to init entry list");
+		goto ERR;
+	}
+	cmdpath->free_entry_head = cmdpath->entry_items;
+	channel->info = cmdpath;
+
+	return 0;
+
+ERR:
+	jmnd_cmd_free_entrybd_mem(cmdpath->entry_input_bd_mems,
+				  cmdpath->entry_output_bd_mems,
+				  cmdpath->entry_num);
+	free(cmdpath);
+	return -1;
+}
+
+static int32_t
+jmnd_cmdpath_channel_cleanup(struct jmnd_cmd_channel *channel)
+{
+	int32_t entry_num;
+	struct jmnd_channel_mem **input_mem, **output_mem;
+	struct jmnd_cmd_channel_adminq *info = NULL;
+
+	info = (struct jmnd_cmd_channel_adminq *)channel->info;
+	if (info == NULL)
+		return 0;
+
+	entry_num = info->entry_num;
+	input_mem = info->entry_input_bd_mems;
+	output_mem = info->entry_output_bd_mems;
+
+	jmnd_cmd_free_entrybd_mem(input_mem, output_mem, entry_num);
+	free(info->entry_items);
+	free(info);
+	channel->info = NULL;
+	return 0;
+}
+
+static int32_t
+jmnd_cmdpath_send_copy(struct jmnd_cmd_channel *channel, char *cmd_data,
+		       int32_t cmd_data_size, int32_t result_buf_size)
+{
+	struct jmnd_cmd_entry_item *entry_send = NULL;
+	int32_t ret = 0;
+	struct jmnd_cmd_channel_adminq *info = NULL;
+
+	info = (struct jmnd_cmd_channel_adminq *)channel->info;
+	if (cmd_data_size < 0 || result_buf_size < 0 ||
+	    (cmd_data_size > 0 && cmd_data == NULL)) {
+		JMND2_COMMON_LOG(WARNING, "invalid cmd size(%d) or result size(%d)!",
+				 cmd_data_size, result_buf_size);
+		return -1;
+	}
+
+	entry_send = jmnd_data_copy_build_entry(info, cmd_data, cmd_data_size,
+						result_buf_size);
+	if (!entry_send) {
+		JMND2_COMMON_LOG(WARNING, "entry to send NULL!");
+		return -1;
+	}
+	jmnd_entry_link_busy(info, entry_send);
+	ret = jmnd_channel_doorbell(info, entry_send);
+	if (ret) {
+		JMND2_COMMON_LOG(WARNING, "channel kick doorbell fail! ret:%d", ret);
+		goto ERR;
+	}
+
+	return 0;
+ERR:
+	jmnd_entry_free_busy(info, entry_send->entry_id);
+	jmnd_cmd_entry_free(entry_send);
+	return ret;
+}
+
+static int32_t
+jmnd_cmdpath_poll_result(struct jmnd_cmd_channel *channel, uint8_t cid,
+			 char *result_addr, int32_t *result_length)
+{
+	int32_t poll_num = JMND_CMD_POLL_MAX_NUM;
+	uint32_t outlen = 0;
+	uint32_t expect_outlen;
+	uint32_t max_src_len;
+	struct jmnd_cmd_entry_item *polled_item = NULL;
+	volatile void *data;
+	struct jmnd_cmd_channel_adminq *info = NULL;
+
+	if (result_length == NULL || *result_length < 0 ||
+	    (*result_length > 0 && result_addr == NULL)) {
+		JMND2_COMMON_LOG(WARNING, "invalid result buffer parameters!");
+		return -1;
+	}
+
+	expect_outlen = (uint32_t)*result_length;
+	info = (struct jmnd_cmd_channel_adminq *)channel->info;
+	while (1) {
+		polled_item = jmnd_cmd_entry_poll_busy(info, cid);
+		if (polled_item != NULL)
+			break;
+		rte_delay_us(1);
+		poll_num--;
+		if (poll_num == 0) {
+			JMND2_COMMON_LOG(WARNING, "msg timeout!");
+			goto ERR;
+		}
+	}
+
+	data = jmnd_cmd_entry_get_data(polled_item, JMND_CMD_DATA_DIRECTION_OUTPUT,
+				       &outlen);
+	if (polled_item->entry->output_inline) {
+		max_src_len = JMND_INLINE_CMD_DATA_LEN_MAX;
+	} else {
+		struct jmnd_channel_mem *output_mem =
+			info->entry_output_bd_mems[polled_item->entry_id];
+
+		if (output_mem == NULL || polled_item->output_bd == NULL ||
+		    output_mem->len < sizeof(struct jmnd_cmd_bd)) {
+			*result_length = 0;
+			jmnd_cmd_entry_free(polled_item);
+			return -1;
+		}
+		max_src_len = output_mem->len - sizeof(struct jmnd_cmd_bd);
+	}
+	if (outlen > max_src_len || outlen > expect_outlen) {
+		JMND2_COMMON_LOG(WARNING,
+				 "result buf size %u invalid (max_src %u, expect %u)!",
+				 outlen, max_src_len, expect_outlen);
+		if (expect_outlen >= sizeof(struct jmnd_cmd_output_header))
+			jmnd2_cmd_set_status_and_error_type(result_addr,
+							   CMD_SEND_STAT_OUT_BUF_ERR, 0);
+		*result_length = 0;
+		jmnd_cmd_entry_free(polled_item);
+		return -1;
+	}
+	*result_length = outlen;
+	if (outlen > 0) {
+		if (polled_item->entry->output_inline)
+			jmnd_bar_read_by_8bytes(data, result_addr, outlen);
+		else
+			memcpy(result_addr, polled_item->output_bd->cmd_data, outlen);
+	}
+	jmnd_cmd_entry_free(polled_item);
+	return 0;
+ERR:
+	polled_item = jmnd_entry_free_busy(info, cid);
+	if (polled_item)
+		jmnd_cmd_entry_free(polled_item);
+	else
+		JMND2_COMMON_LOG(WARNING, "cid %u is not in busy list", cid);
+	return -1;
+}
+
+static const struct jmnd_cmd_channel_ops jmnd_cmdpath_ops = {
+	.init = jmnd_cmdpath_channel_init,
+	.cleanup = jmnd_cmdpath_channel_cleanup,
+	.send_cpy = jmnd_cmdpath_send_copy,
+	.poll_result = jmnd_cmdpath_poll_result,
+};
+
+RTE_INIT(jmnd_cmdpath_register)
+{
+	jmnd2_cmd_channel_register(JMND_CMD_CHANNEL_CMD_PATH, &jmnd_cmdpath_ops);
+}
diff --git a/drivers/common/jmnd2/meson.build b/drivers/common/jmnd2/meson.build
index 84a851e890..8d77a177f7 100644
--- a/drivers/common/jmnd2/meson.build
+++ b/drivers/common/jmnd2/meson.build
@@ -8,8 +8,11 @@ if not is_linux
     subdir_done()
 endif
 
+includes += include_directories('jnet_channel')
 deps += ['bus_pci', 'pci']
 sources = files(
+        'jnet_channel/jmnd2_cmd_api.c',
+        'jnet_channel/jmnd2_cmdpath.c',
         'jmnd2_common_core.c',
         'jmnd2_common_logs.c',
         'jmnd2_common_pci.c',
-- 
2.43.0

