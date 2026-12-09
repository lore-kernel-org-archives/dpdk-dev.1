Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B0C606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ericsson.com header.i=@ericsson.com header.a=rsa-sha256 header.s=selector2 header.b=b3pru9+7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2AAE040276;
	Wed,  9 Dec 2026 13:02:00 +0100 (CET)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010013.outbound.protection.outlook.com [52.101.84.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 9A9AB4026D;
 Wed,  9 Dec 2026 13:01:58 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VBJMciNOwXfxjFzbHCx2EkxccdrQK0+80bqmFAkkHIOetQfCgzJ1sr7LknDfduVnbjLjJExPAFGCMwgVRmJbhKAtgY6CQjqeWkkBL2AufRNL21zheojRB0Hyu3TlLiL+J7O6NuVVVexrmc7S0oh6tIzRPouA1ZA6IcYp0WFIpTrZIopmzqhC3ud1SAiRrXkJBOiLZkU+igBdKyQ0IUBdrqc6UjFqBiNwkFAhohJ3wrWMLiPIReFm+PKDnUB6XT+9zF4So/xvngMrHYCUsUQZduPZ7vwaCwIObFLT6ZPYl0CgkwhIU3tKepSeaI1Sr7QwgqyCx3NC8Q/MnCDB9yCZsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u8KNf1wfurmBSLZgZg8cxEbvP9tud0/eJkuP60TEyic=;
 b=rKa5nZB7n2BkzITNQ9So7nK+/dfD6+q19KANxtIAPHXwP8Q2SVChoRaFvgVbb8as/jGT/KtrUvkS45ail53ki8hRjJWZfRRDmo0r958vtfW78EDi/0MTHDgaxkQ/00FUGq/CaxBztMruISVCN6QBD3aV2LW9JbiqGyn2uCofmWqHIdToOO4hoompm2wfk98hYOI+MhUcAL41sbU7hxfJdFFctx87vgYzcHxoAuC+IuZ+Xtvv+HP0x7K3GJduLmDsqd06K3+abnuEly7GtXeuLxF0NQ6clcbC2ddOSrPyH40hR+9TESTgIU9L3FC/PqRDoNxvvi96TetARgB8VeATGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 192.176.1.74) smtp.rcpttodomain=cisco.com smtp.mailfrom=ericsson.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=ericsson.com; 
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u8KNf1wfurmBSLZgZg8cxEbvP9tud0/eJkuP60TEyic=;
 b=b3pru9+75W1/G20tWcGmph0GgHyRMwrkxQFebiljmmBnab85AdQ2TWkd4BBEVApdn2PmoB5uaak9LOkbbTi0knEZfWUmyxyUkTMJtYC4stu+Qwu9twnP0W79psNM72OVEtFI7ve//VftSZMYbPSYhqHW7+eM+UgPiFPgh1wEtHvl87bWcbGig/hFTmiwMDu6Rr/DbWm7CcdpGopnaTL7uFpPBvz2yuTEDDO3TeCFJBUwlLdMhiUKSfeF+aRDgFDRBht8+GpkwC5k+dOUmrNXj3PkGS36mYHNFtYV/whXghhZ15PteYsQcrvX5tlbtJ9RXzlOtkhz2AB3xLTMR06zSg==
Received: from FR3P281CA0094.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:a1::9) by
 AM0PR07MB299244.eurprd07.prod.outlook.com (2603:10a6:208:a0::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 12:01:52 +0000
Received: from ZR1PEPF0000E45D.eurprd04.prod.outlook.com
 (2603:10a6:d10:a1:cafe::2) by FR3P281CA0094.outlook.office365.com
 (2603:10a6:d10:a1::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 12:01:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 192.176.1.74)
 smtp.mailfrom=ericsson.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ericsson.com;
Received-SPF: Pass (protection.outlook.com: domain of ericsson.com designates
 192.176.1.74 as permitted sender)
 receiver=protection.outlook.com; 
 client-ip=192.176.1.74; helo=oa.msg.ericsson.com; pr=C
Received: from oa.msg.ericsson.com (192.176.1.74) by
 ZR1PEPF0000E45D.mail.protection.outlook.com (10.167.241.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 12:01:52 +0000
Received: from seliius19819.seli.gic.ericsson.se (153.88.142.248) by
 smtp-central.internal.ericsson.com (100.87.178.61) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:01:44 +0100
Received: from seliiuvd10563.seli.gic.ericsson.se
 (seliiuvd10563.seli.gic.ericsson.se [10.120.141.220])
 by seliius19819.seli.gic.ericsson.se (Postfix) with ESMTP id 8B5AF4020B7C;
 Wed,  9 Dec 2026 13:01:43 +0100 (CET)
Received: by seliiuvd10563.seli.gic.ericsson.se (Postfix, from userid 93258)
 id 4D60D60B11F5; Wed,  9 Dec 2026 13:01:43 +0100 (CET)
From: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
To: <dev@dpdk.org>, Jakub Grajciar <jgrajcia@cisco.com>
CC: Stephen Hemminger <stephen@networkplumber.org>, David Marchand
 <david.marchand@redhat.com>, Thomas Monjalon <thomas@monjalon.net>,
 <stable@dpdk.org>, Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
Subject: [PATCH v4] net/memif: fix control channel teardown races
Date: Wed, 9 Dec 2026 13:01:43 +0100
Message-ID: <20261209120143.215741-1-sriram.yagnaraman@ericsson.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208132306.3009514-1-sriram.yagnaraman@ericsson.com>
References: <20261208132306.3009514-1-sriram.yagnaraman@ericsson.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45D:EE_|AM0PR07MB299244:EE_
X-MS-Office365-Filtering-Correlation-Id: 976df5a9-23a3-4609-2c99-08df55ec368d
X-SMTP-Server: smtp-central.internal.ericsson.com
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|11063799006|6133799003|18002099003|22082099003|3023799007|261022105027099003|10067099003|261022075727099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: A2blZLP9lXTlzUbyr9S670HSRNVIinWEAHOj8GiRo+7J9tR4l5yzCThIWUKR3ukRKLU9aWSmtO+3WGkBcnygVXWPlWnOTO+m2Ps2acqoADwRsshKWJyfNT787o70SYl/zUMCHzfJTSnNt7ha/EhosfbnDNH6FUikSxG6a0zol3DFx0/5Nb2YOQZcggZ0Lw4f9EKiad+0wDOjCX5FrpoyPYQj2nRGYnU1/+Z2nFom3DHeT5bNS/FI/QFDP4lNlTVN0eq1mR+Df0i0txzEBMyY1aoixkvog9QbzY6OpxENyykxElxdCio4QET1y6tmZA6e8mP8YpFOK3/wCWhTaiINJM8vXKnaFpn0kiXG3L5Its2uWy1i4yItu7IEoco4SRnj1UHuSLO9o5rTdRiycRdhPH8ffejBctPpbLGtcXFD1BPuNOl0f1y0RFS7tj1Wt7XUunk/y/vPPQgXc2DL6JDUNzHmXdGzDsTp9RiPnHkAAViNyCZ8+RNllxSB6o5fPzI4mG7WYOH7NAwKjJwl2NgT6lgaYE/CUw+losPpILAGs0nwmrskMSou+7hoLaeJfl7YDcAyWwn06yr1ZOxKNVAV3ZP6QdFtuD4YdHZ9D5qAl2+Kw+6EOGchZMfINqHbxR9RoznLc/T57kqnv6IZ4DG01eLtfd5Vm48EY0oD53BMs6RX1IsQ+c9kXbSl8KmvRNPWYHvuGS7O2N1mtd2z7G1TZA==
X-Forefront-Antispam-Report: CIP:192.176.1.74; CTRY:SE; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:oa.msg.ericsson.com; PTR:office365.se.ericsson.net;
 CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: H4blevQY8WxY6wBDpCka6l5enXJshHmaDC7Jc+6g+QRkoDgfIUFjGLHr8Yzcjbb3jO3WH2t/qUclBhA5t+ph62bMuudcnZB/pOW/GI9Rb5xPkzqFhZ4ExRLt7XIiRUEABHC+I1y5ylN3bSKECx3IsjXyd447pIGedjGRgdHsDqZ0EKvOFY+wOGB0qZK4YBlN4kT+kEFO5VVUCCxopCJu35QxITbQBkNKv78DZVpFXBOu5+VY5dHtMMq9KzCyrr6l8aiVJsFYI9Skb0eyKqgKBACXlct995ohhjyS80Sqsff7tYP3q2IzM24C+XYIDN33s9WTA8OoDkLqVp8NEM9hBC4+KpeeBK53AcW1kb5Lq59JqGyqlq0ngxLQi9kk3xMykLEdwiKEtM3mwjQSZDMIy0LY+mf9qhx1auNFIAEWgy0ncjSjRPK7rIwTmbqaRvkC
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:52.5008 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 976df5a9-23a3-4609-2c99-08df55ec368d
X-MS-Exchange-CrossTenant-Id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=92e84ceb-fbfd-47ab-be52-080c6b87953f; Ip=[192.176.1.74];
 Helo=[oa.msg.ericsson.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E45D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR07MB299244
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

The control channel is torn down from two threads: the EAL interrupt
thread (memif_intr_handler() on peer hang-up, peer disconnect or
protocol error, and the bad descriptor alarm) and an application thread
(dev_stop/dev_close -> memif_disconnect()). Both race to unregister the
callback and free the channel and the device resources, which
memif_pmd_autotest hit as a SIGSEGV during teardown.

Give the channel a single owner and serialize the device teardown:

  - Whoever clears pmd->cc under cc_lock owns the channel and is the
    only one that frees it.
  - The device teardown (link, flags, queue eventfds, regions) is done
    under cc_lock by both the handler and memif_disconnect(), so the
    two can not overlap. After unlocking the handler touches only the
    channel, as the device may be closed and freed.
  - memif_cc_release() queues the optional disconnect reason, flushes
    the disconnect message and frees the channel, once no other thread
    can touch it. On the interrupt thread it tries a plain unregister
    first and defers the free only from the channel's own handler; on
    an application thread it waits the handler out.
  - memif_disconnect() takes the reason, so dev_close and the bad
    descriptor alarm no longer queue a message on pmd->cc themselves.
  - A peer disconnect goes through the handler's own release path
    instead of a nested memif_disconnect().
  - A handler that does not own the channel drops its callback so the
    EOF fd (level-triggered) can not re-fire and starve the owner.
  - Handlers use the channel they run on instead of re-reading pmd->cc,
    which the application thread may have cleared.
  - pmd->flags is written under cc_lock wherever the interrupt thread
    can run, so the server's DISABLED re-check when it publishes
    pmd->cc for a new peer can not be defeated by a lost update.
  - Only the primary process connects, stops or tears down the
    connection: the control channel lives in shared memory but its
    callback is registered in the primary only, so a secondary
    dev_start/dev_stop must not create or free it.

Fixes: 09c7e63a71f9 ("net/memif: introduce memory interface PMD")
Cc: stable@dpdk.org

Reported-by: Stephen Hemminger <stephen@networkplumber.org>
Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
Signed-off-by: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
---
v4:
  - Write pmd->flags under cc_lock everywhere the interrupt thread can
    run (dev_stop, INIT, memif_connect, dev_start), so the DISABLED
    re-check can not be lost to a concurrent read-modify-write.
  - Bad descriptor alarm passes its reason to memif_disconnect().
    This also fixes the old self-copy of local_disc_string onto itself.
  - Drop the unreachable "never registered" branch in memif_cc_release().
  - Note in memif_disconnect_queues() that work is done under the lock.
  - Make dev_start and dev_stop connect and tear down only in the
    primary process. A secondary dev_stop got -ENOENT from the unregister
    (the callback is registered in the primary only) and v3 then freed
    the primary's channel.

v3:
  - Device teardown under cc_lock in both paths; handler touches only cc
    after unlocking.
  - Pass the channel to the handler helpers instead of re-reading pmd->cc.
  - On the interrupt thread try a plain unregister first (alarm path).
  - Flush the disconnect reason on every path.
  - memif_disconnect() takes the reason; peer DISCONNECT handled by the
    handler's own release path.
  - Publish pmd->cc under cc_lock in INIT, re-checking DISABLED.
  - Treat -EPIPE from the unregister as removed.
  - Restore Fixes and Cc: stable.

v2:
  - Redesign: single owner for the control channel; handler
    self-unregisters so the EOF fd can not re-fire.
---
 drivers/net/memif/memif_socket.c  | 306 +++++++++++++++++++-----------
 drivers/net/memif/memif_socket.h  |   4 +-
 drivers/net/memif/rte_eth_memif.c |  66 +++----
 3 files changed, 233 insertions(+), 143 deletions(-)

diff --git a/drivers/net/memif/memif_socket.c b/drivers/net/memif/memif_socket.c
index b3cd84bf21..33252ec372 100644
--- a/drivers/net/memif/memif_socket.c
+++ b/drivers/net/memif/memif_socket.c
@@ -159,13 +159,13 @@ memif_msg_enq_hello(struct memif_control_channel *cc)
 }
 
 static int
-memif_msg_receive_hello(struct rte_eth_dev *dev, memif_msg_t *msg)
+memif_msg_receive_hello(struct memif_control_channel *cc, memif_msg_t *msg)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
+	struct pmd_internals *pmd = cc->dev->data->dev_private;
 	memif_msg_hello_t *h = &msg->hello;
 
 	if (h->min_version > MEMIF_VERSION || h->max_version < MEMIF_VERSION) {
-		memif_msg_enq_disconnect(pmd->cc, "Incompatible memif version", 0);
+		memif_msg_enq_disconnect(cc, "Incompatible memif version", 0);
 		return -1;
 	}
 
@@ -216,12 +216,24 @@ memif_msg_receive_init(struct memif_control_channel *cc, memif_msg_t *msg)
 				return -1;
 			}
 
-			/* assign control channel to device */
+			/*
+			 * Publish under cc_lock and re-check DISABLED, so a
+			 * dev_stop that has already set DISABLED is not given
+			 * a new channel.
+			 */
+			rte_spinlock_lock(&pmd->cc_lock);
+			if (pmd->flags & ETH_MEMIF_FLAG_DISABLED) {
+				rte_spinlock_unlock(&pmd->cc_lock);
+				break;
+			}
 			cc->dev = dev;
 			pmd->cc = cc;
+			/* Cleared again by the handler if the checks below fail. */
+			pmd->flags |= ETH_MEMIF_FLAG_CONNECTING;
+			rte_spinlock_unlock(&pmd->cc_lock);
 
 			if (i->mode != MEMIF_INTERFACE_MODE_ETHERNET) {
-				memif_msg_enq_disconnect(pmd->cc,
+				memif_msg_enq_disconnect(cc,
 							 "Only ethernet mode supported",
 							 0);
 				return -1;
@@ -232,19 +244,18 @@ memif_msg_receive_init(struct memif_control_channel *cc, memif_msg_t *msg)
 
 			if (*pmd->secret != '\0') {
 				if (*i->secret == '\0') {
-					memif_msg_enq_disconnect(pmd->cc,
+					memif_msg_enq_disconnect(cc,
 								 "Secret required", 0);
 					return -1;
 				}
 				if (strncmp(pmd->secret, (char *)i->secret,
 						ETH_MEMIF_SECRET_SIZE) != 0) {
-					memif_msg_enq_disconnect(pmd->cc,
+					memif_msg_enq_disconnect(cc,
 								 "Incorrect secret", 0);
 					return -1;
 				}
 			}
 
-			pmd->flags |= ETH_MEMIF_FLAG_CONNECTING;
 			return 0;
 		}
 	}
@@ -256,10 +267,10 @@ memif_msg_receive_init(struct memif_control_channel *cc, memif_msg_t *msg)
 }
 
 static int
-memif_msg_receive_add_region(struct rte_eth_dev *dev, memif_msg_t *msg,
+memif_msg_receive_add_region(struct memif_control_channel *cc, memif_msg_t *msg,
 			     int fd)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
+	struct rte_eth_dev *dev = cc->dev;
 	struct pmd_process_private *proc_private = dev->process_private;
 	memif_msg_add_region_t *ar = &msg->add_region;
 	struct memif_region *r;
@@ -267,20 +278,20 @@ memif_msg_receive_add_region(struct rte_eth_dev *dev, memif_msg_t *msg,
 	int seals;
 
 	if (fd < 0) {
-		memif_msg_enq_disconnect(pmd->cc, "Missing region fd", 0);
+		memif_msg_enq_disconnect(cc, "Missing region fd", 0);
 		return -1;
 	}
 
 	if (ar->index >= ETH_MEMIF_MAX_REGION_NUM ||
 			ar->index != proc_private->regions_num ||
 			proc_private->regions[ar->index] != NULL) {
-		memif_msg_enq_disconnect(pmd->cc, "Invalid region index", 0);
+		memif_msg_enq_disconnect(cc, "Invalid region index", 0);
 		goto error;
 	}
 
 	/* The client is not trusted to describe the region it shares. */
 	if (ar->size == 0 || fstat(fd, &st) < 0 || (uint64_t)st.st_size < ar->size) {
-		memif_msg_enq_disconnect(pmd->cc, "Invalid region size", 0);
+		memif_msg_enq_disconnect(cc, "Invalid region size", 0);
 		goto error;
 	}
 
@@ -299,7 +310,7 @@ memif_msg_receive_add_region(struct rte_eth_dev *dev, memif_msg_t *msg,
 
 	r = rte_zmalloc("region", sizeof(struct memif_region), 0);
 	if (r == NULL) {
-		memif_msg_enq_disconnect(pmd->cc, "Failed to alloc memif region.", 0);
+		memif_msg_enq_disconnect(cc, "Failed to alloc memif region.", 0);
 		goto error;
 	}
 
@@ -317,8 +328,9 @@ memif_msg_receive_add_region(struct rte_eth_dev *dev, memif_msg_t *msg,
 }
 
 static int
-memif_msg_receive_add_ring(struct rte_eth_dev *dev, memif_msg_t *msg, int fd)
+memif_msg_receive_add_ring(struct memif_control_channel *cc, memif_msg_t *msg, int fd)
 {
+	struct rte_eth_dev *dev = cc->dev;
 	struct pmd_internals *pmd = dev->data->dev_private;
 	struct pmd_process_private *proc_private = dev->process_private;
 	memif_msg_add_ring_t *ar = &msg->add_ring;
@@ -327,7 +339,7 @@ memif_msg_receive_add_ring(struct rte_eth_dev *dev, memif_msg_t *msg, int fd)
 	uint64_t ring_size;
 
 	if (fd < 0) {
-		memif_msg_enq_disconnect(pmd->cc, "Missing interrupt fd", 0);
+		memif_msg_enq_disconnect(cc, "Missing interrupt fd", 0);
 		return -1;
 	}
 
@@ -335,31 +347,31 @@ memif_msg_receive_add_ring(struct rte_eth_dev *dev, memif_msg_t *msg, int fd)
 	if (ar->flags & MEMIF_MSG_ADD_RING_FLAG_C2S) {
 		if (ar->index >= pmd->cfg.num_c2s_rings ||
 				ar->index != pmd->run.num_c2s_rings) {
-			memif_msg_enq_disconnect(pmd->cc, "Invalid ring index", 0);
+			memif_msg_enq_disconnect(cc, "Invalid ring index", 0);
 			goto error;
 		}
 	} else {
 		if (ar->index >= pmd->cfg.num_s2c_rings ||
 				ar->index != pmd->run.num_s2c_rings) {
-			memif_msg_enq_disconnect(pmd->cc, "Invalid ring index", 0);
+			memif_msg_enq_disconnect(cc, "Invalid ring index", 0);
 			goto error;
 		}
 	}
 
 	if (ar->log2_ring_size > ETH_MEMIF_MAX_LOG2_RING_SIZE) {
-		memif_msg_enq_disconnect(pmd->cc, "Invalid ring size", 0);
+		memif_msg_enq_disconnect(cc, "Invalid ring size", 0);
 		goto error;
 	}
 
 	/* private headers are not supported */
 	if (ar->private_hdr_size != 0) {
-		memif_msg_enq_disconnect(pmd->cc, "Unsupported private header", 0);
+		memif_msg_enq_disconnect(cc, "Unsupported private header", 0);
 		goto error;
 	}
 
 	if (ar->region >= proc_private->regions_num ||
 			proc_private->regions[ar->region] == NULL) {
-		memif_msg_enq_disconnect(pmd->cc, "Invalid region index", 0);
+		memif_msg_enq_disconnect(cc, "Invalid region index", 0);
 		goto error;
 	}
 
@@ -373,7 +385,7 @@ memif_msg_receive_add_ring(struct rte_eth_dev *dev, memif_msg_t *msg, int fd)
 		sizeof(memif_desc_t) * ((uint64_t)1 << ar->log2_ring_size);
 	if ((ar->offset & (sizeof(uint64_t) - 1)) != 0 ||
 			ar->offset + ring_size > r->region_size) {
-		memif_msg_enq_disconnect(pmd->cc, "Invalid ring offset", 0);
+		memif_msg_enq_disconnect(cc, "Invalid ring offset", 0);
 		goto error;
 	}
 
@@ -448,15 +460,14 @@ memif_msg_receive_disconnect(struct rte_eth_dev *dev, memif_msg_t *msg)
 	MIF_LOG(INFO, "Disconnect received: %s", pmd->remote_disc_string);
 
 	memset(pmd->local_disc_string, 0, 96);
-	memif_disconnect(dev);
-	return 0;
+	/* Let memif_intr_handler() release the channel it runs on. */
+	return -1;
 }
 
 static int
-memif_msg_enq_ack(struct rte_eth_dev *dev)
+memif_msg_enq_ack(struct memif_control_channel *cc)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
-	struct memif_msg_queue_elt *e = memif_msg_enq(pmd->cc);
+	struct memif_msg_queue_elt *e = memif_msg_enq(cc);
 	if (e == NULL)
 		return -1;
 
@@ -466,10 +477,10 @@ memif_msg_enq_ack(struct rte_eth_dev *dev)
 }
 
 static int
-memif_msg_enq_init(struct rte_eth_dev *dev)
+memif_msg_enq_init(struct memif_control_channel *cc)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
-	struct memif_msg_queue_elt *e = memif_msg_enq(pmd->cc);
+	struct pmd_internals *pmd = cc->dev->data->dev_private;
+	struct memif_msg_queue_elt *e = memif_msg_enq(cc);
 	memif_msg_init_t *i;
 
 	if (e == NULL)
@@ -489,11 +500,10 @@ memif_msg_enq_init(struct rte_eth_dev *dev)
 }
 
 static int
-memif_msg_enq_add_region(struct rte_eth_dev *dev, uint8_t idx)
+memif_msg_enq_add_region(struct memif_control_channel *cc, uint8_t idx)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
-	struct pmd_process_private *proc_private = dev->process_private;
-	struct memif_msg_queue_elt *e = memif_msg_enq(pmd->cc);
+	struct pmd_process_private *proc_private = cc->dev->process_private;
+	struct memif_msg_queue_elt *e = memif_msg_enq(cc);
 	memif_msg_add_region_t *ar;
 	struct memif_region *mr = proc_private->regions[idx];
 
@@ -510,11 +520,11 @@ memif_msg_enq_add_region(struct rte_eth_dev *dev, uint8_t idx)
 }
 
 static int
-memif_msg_enq_add_ring(struct rte_eth_dev *dev, uint8_t idx,
+memif_msg_enq_add_ring(struct memif_control_channel *cc, uint8_t idx,
 		       memif_ring_type_t type)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
-	struct memif_msg_queue_elt *e = memif_msg_enq(pmd->cc);
+	struct rte_eth_dev *dev = cc->dev;
+	struct memif_msg_queue_elt *e = memif_msg_enq(cc);
 	struct memif_queue *mq;
 	memif_msg_add_ring_t *ar;
 
@@ -538,10 +548,9 @@ memif_msg_enq_add_ring(struct rte_eth_dev *dev, uint8_t idx,
 }
 
 static int
-memif_msg_enq_connect(struct rte_eth_dev *dev)
+memif_msg_enq_connect(struct memif_control_channel *cc)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
-	struct memif_msg_queue_elt *e = memif_msg_enq(pmd->cc);
+	struct memif_msg_queue_elt *e = memif_msg_enq(cc);
 	memif_msg_connect_t *c;
 
 	if (e == NULL)
@@ -549,16 +558,15 @@ memif_msg_enq_connect(struct rte_eth_dev *dev)
 
 	c = &e->msg.connect;
 	e->msg.type = MEMIF_MSG_TYPE_CONNECT;
-	strlcpy((char *)c->if_name, dev->data->name, sizeof(c->if_name));
+	strlcpy((char *)c->if_name, cc->dev->data->name, sizeof(c->if_name));
 
 	return 0;
 }
 
 static int
-memif_msg_enq_connected(struct rte_eth_dev *dev)
+memif_msg_enq_connected(struct memif_control_channel *cc)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
-	struct memif_msg_queue_elt *e = memif_msg_enq(pmd->cc);
+	struct memif_msg_queue_elt *e = memif_msg_enq(cc);
 	memif_msg_connected_t *c;
 
 	if (e == NULL)
@@ -566,7 +574,7 @@ memif_msg_enq_connected(struct rte_eth_dev *dev)
 
 	c = &e->msg.connected;
 	e->msg.type = MEMIF_MSG_TYPE_CONNECTED;
-	strlcpy((char *)c->if_name, dev->data->name, sizeof(c->if_name));
+	strlcpy((char *)c->if_name, cc->dev->data->name, sizeof(c->if_name));
 
 	return 0;
 }
@@ -590,67 +598,25 @@ memif_intr_unregister_handler(const struct rte_intr_handle *intr_handle, void *a
 	rte_free(cc);
 }
 
-void
-memif_disconnect(struct rte_eth_dev *dev)
+/*
+ * Device-level teardown: mark the link down, close the per-queue interrupt
+ * eventfds and release the shared-memory regions. Must be called with
+ * pmd->cc_lock held so the handler and an application thread can not run it
+ * concurrently; a second call on a torn down device is a no-op. This unmaps,
+ * closes and frees under the spinlock, which is acceptable as only the
+ * interrupt thread and one control thread contend for it.
+ */
+static void
+memif_disconnect_queues(struct rte_eth_dev *dev)
 {
 	struct pmd_internals *pmd = dev->data->dev_private;
-	struct memif_msg_queue_elt *elt, *next;
 	struct memif_queue *mq;
-	struct rte_intr_handle *ih;
 	int i;
-	int ret;
 
 	dev->data->dev_link.link_status = RTE_ETH_LINK_DOWN;
 	pmd->flags &= ~ETH_MEMIF_FLAG_CONNECTING;
 	pmd->flags &= ~ETH_MEMIF_FLAG_CONNECTED;
 
-	rte_spinlock_lock(&pmd->cc_lock);
-	if (pmd->cc != NULL) {
-		/* Clear control message queue (except disconnect message if any). */
-		for (elt = TAILQ_FIRST(&pmd->cc->msg_queue); elt != NULL; elt = next) {
-			next = TAILQ_NEXT(elt, next);
-			if (elt->msg.type != MEMIF_MSG_TYPE_DISCONNECT) {
-				TAILQ_REMOVE(&pmd->cc->msg_queue, elt, next);
-				rte_free(elt);
-			}
-		}
-		/* send disconnect message (if there is any in queue) */
-		memif_msg_send_from_queue(pmd->cc);
-
-		/* at this point, there should be no more messages in queue */
-		if (TAILQ_FIRST(&pmd->cc->msg_queue) != NULL) {
-			MIF_LOG(WARNING,
-				"Unexpected message(s) in message queue.");
-		}
-
-		ih = pmd->cc->intr_handle;
-		if (rte_intr_fd_get(ih) >= 0) {
-			ret = rte_intr_callback_unregister(ih,
-							memif_intr_handler,
-							pmd->cc);
-			/*
-			 * If callback is active (disconnecting based on
-			 * received control message).
-			 */
-			if (ret == -EAGAIN) {
-				ret = rte_intr_callback_unregister_pending(ih,
-							memif_intr_handler,
-							pmd->cc,
-							memif_intr_unregister_handler);
-			} else if (ret > 0) {
-				rte_intr_fd_close(ih);
-				rte_intr_instance_free(ih);
-				rte_free(pmd->cc);
-			}
-			pmd->cc = NULL;
-			if (ret <= 0)
-				MIF_LOG(WARNING,
-					"Failed to unregister control channel callback.");
-		}
-	}
-	rte_spinlock_unlock(&pmd->cc_lock);
-
-	/* unconfig interrupts */
 	for (i = 0; i < pmd->cfg.num_c2s_rings; i++) {
 		if (pmd->role == MEMIF_ROLE_CLIENT) {
 			if (dev->data->tx_queues != NULL)
@@ -697,6 +663,90 @@ memif_disconnect(struct rte_eth_dev *dev)
 		(pmd->role == MEMIF_ROLE_SERVER) ? "server" : "client");
 }
 
+/* Send the queued DISCONNECT, if any, and drop the other queued messages. */
+static void
+memif_cc_flush(struct memif_control_channel *cc)
+{
+	struct memif_msg_queue_elt *elt, *next;
+
+	for (elt = TAILQ_FIRST(&cc->msg_queue); elt != NULL; elt = next) {
+		next = TAILQ_NEXT(elt, next);
+		if (elt->msg.type != MEMIF_MSG_TYPE_DISCONNECT) {
+			TAILQ_REMOVE(&cc->msg_queue, elt, next);
+			rte_free(elt);
+		}
+	}
+	memif_msg_send_from_queue(cc);
+	if (TAILQ_FIRST(&cc->msg_queue) != NULL)
+		MIF_LOG(WARNING, "Unexpected message(s) in message queue.");
+}
+
+/*
+ * Flush and free a control channel. The caller must have cleared pmd->cc
+ * under cc_lock, which makes it the only thread allowed to free cc. The
+ * optional reason is queued once no other thread can touch cc.
+ *
+ * The callback can not be removed while its handler runs: from the handler
+ * itself the free is deferred until it returns, from an application thread
+ * the handler is waited out first.
+ */
+static void
+memif_cc_release(struct memif_control_channel *cc, const char *reason)
+{
+	struct rte_intr_handle *ih = cc->intr_handle;
+	int ret;
+
+	if (rte_thread_is_intr()) {
+		/* The handler, if running, is this thread: cc is ours. */
+		if (reason != NULL)
+			memif_msg_enq_disconnect(cc, reason, 0);
+		memif_cc_flush(cc);
+		ret = rte_intr_callback_unregister(ih, memif_intr_handler, cc);
+		if (ret == -EAGAIN) {
+			ret = rte_intr_callback_unregister_pending(ih,
+					memif_intr_handler, cc,
+					memif_intr_unregister_handler);
+			if (ret > 0)
+				return;
+		}
+	} else {
+		ret = rte_intr_callback_unregister_sync(ih,
+				memif_intr_handler, cc);
+		if (reason != NULL)
+			memif_msg_enq_disconnect(cc, reason, 0);
+		memif_cc_flush(cc);
+	}
+
+	/*
+	 * -ENOENT: the handler already dropped the callback.
+	 * -EPIPE: removed, only the EAL wake-up write failed.
+	 */
+	if (ret > 0 || ret == -ENOENT || ret == -EPIPE)
+		memif_intr_unregister_handler(ih, cc);
+	else
+		MIF_LOG(WARNING, "Failed to unregister control channel callback.");
+}
+
+void
+memif_disconnect(struct rte_eth_dev *dev, const char *reason)
+{
+	struct pmd_internals *pmd = dev->data->dev_private;
+	struct memif_control_channel *cc;
+
+	/* Whoever clears pmd->cc owns the channel; it may already be gone. */
+	rte_spinlock_lock(&pmd->cc_lock);
+	cc = pmd->cc;
+	pmd->cc = NULL;
+	rte_spinlock_unlock(&pmd->cc_lock);
+
+	if (cc != NULL)
+		memif_cc_release(cc, reason);
+
+	rte_spinlock_lock(&pmd->cc_lock);
+	memif_disconnect_queues(dev);
+	rte_spinlock_unlock(&pmd->cc_lock);
+}
+
 static int
 memif_msg_receive(struct memif_control_channel *cc)
 {
@@ -766,35 +816,35 @@ memif_msg_receive(struct memif_control_channel *cc)
 	case MEMIF_MSG_TYPE_ACK:
 		break;
 	case MEMIF_MSG_TYPE_HELLO:
-		ret = memif_msg_receive_hello(cc->dev, &msg);
+		ret = memif_msg_receive_hello(cc, &msg);
 		if (ret < 0)
 			goto exit;
 		ret = memif_init_regions_and_queues(cc->dev);
 		if (ret < 0)
 			goto exit;
-		ret = memif_msg_enq_init(cc->dev);
+		ret = memif_msg_enq_init(cc);
 		if (ret < 0)
 			goto exit;
 		pmd = cc->dev->data->dev_private;
 		proc_private = cc->dev->process_private;
 		for (i = 0; i < proc_private->regions_num; i++) {
-			ret = memif_msg_enq_add_region(cc->dev, i);
+			ret = memif_msg_enq_add_region(cc, i);
 			if (ret < 0)
 				goto exit;
 		}
 		for (i = 0; i < pmd->run.num_c2s_rings; i++) {
-			ret = memif_msg_enq_add_ring(cc->dev, i,
+			ret = memif_msg_enq_add_ring(cc, i,
 						     MEMIF_RING_C2S);
 			if (ret < 0)
 				goto exit;
 		}
 		for (i = 0; i < pmd->run.num_s2c_rings; i++) {
-			ret = memif_msg_enq_add_ring(cc->dev, i,
+			ret = memif_msg_enq_add_ring(cc, i,
 						     MEMIF_RING_S2C);
 			if (ret < 0)
 				goto exit;
 		}
-		ret = memif_msg_enq_connect(cc->dev);
+		ret = memif_msg_enq_connect(cc);
 		if (ret < 0)
 			goto exit;
 		break;
@@ -806,27 +856,27 @@ memif_msg_receive(struct memif_control_channel *cc)
 		ret = memif_msg_receive_init(cc, &msg);
 		if (ret < 0)
 			goto exit;
-		ret = memif_msg_enq_ack(cc->dev);
+		ret = memif_msg_enq_ack(cc);
 		if (ret < 0)
 			goto exit;
 		break;
 	case MEMIF_MSG_TYPE_ADD_REGION:
 		/* The handler owns the fd from here, on success and on error. */
-		ret = memif_msg_receive_add_region(cc->dev, &msg, afd);
+		ret = memif_msg_receive_add_region(cc, &msg, afd);
 		afd = -1;
 		if (ret < 0)
 			goto exit;
-		ret = memif_msg_enq_ack(cc->dev);
+		ret = memif_msg_enq_ack(cc);
 		if (ret < 0)
 			goto exit;
 		break;
 	case MEMIF_MSG_TYPE_ADD_RING:
 		/* The handler owns the fd from here, on success and on error. */
-		ret = memif_msg_receive_add_ring(cc->dev, &msg, afd);
+		ret = memif_msg_receive_add_ring(cc, &msg, afd);
 		afd = -1;
 		if (ret < 0)
 			goto exit;
-		ret = memif_msg_enq_ack(cc->dev);
+		ret = memif_msg_enq_ack(cc);
 		if (ret < 0)
 			goto exit;
 		break;
@@ -834,7 +884,7 @@ memif_msg_receive(struct memif_control_channel *cc)
 		ret = memif_msg_receive_connect(cc->dev, &msg);
 		if (ret < 0)
 			goto exit;
-		ret = memif_msg_enq_connected(cc->dev);
+		ret = memif_msg_enq_connected(cc);
 		if (ret < 0)
 			goto exit;
 		break;
@@ -868,6 +918,8 @@ static void
 memif_intr_handler(void *arg)
 {
 	struct memif_control_channel *cc = arg;
+	struct pmd_internals *pmd;
+	bool owned;
 	int ret;
 
 	ret = memif_msg_receive(cc);
@@ -898,7 +950,37 @@ memif_intr_handler(void *arg)
 		MIF_LOG(WARNING, "eth dev not allocated");
 		return;
 	}
-	memif_disconnect(cc->dev);
+
+	/*
+	 * Whoever clears pmd->cc under cc_lock owns cc. The device teardown is
+	 * done under the same lock so it can not overlap an application thread
+	 * in memif_disconnect(); after the unlock only cc may be touched, as
+	 * the device may be closed and freed.
+	 */
+	pmd = cc->dev->data->dev_private;
+	rte_spinlock_lock(&pmd->cc_lock);
+	owned = (pmd->cc == cc);
+	if (owned) {
+		pmd->cc = NULL;
+		memif_disconnect_queues(cc->dev);
+	}
+	rte_spinlock_unlock(&pmd->cc_lock);
+
+	if (owned) {
+		memif_cc_release(cc, NULL);
+		return;
+	}
+
+	/*
+	 * The thread that cleared pmd->cc waits for this handler and frees cc.
+	 * Drop the callback now so the EOF fd (level-triggered) can not keep
+	 * re-firing and starve it.
+	 */
+	ret = rte_intr_callback_unregister_pending(cc->intr_handle,
+			memif_intr_handler, cc, NULL);
+	if (ret < 0)
+		MIF_LOG(WARNING,
+			"Failed to defer control channel callback unregister.");
 }
 
 static void
@@ -1214,7 +1296,9 @@ memif_connect_server(struct rte_eth_dev *dev)
 
 	memset(pmd->local_disc_string, 0, ETH_MEMIF_DISC_STRING_SIZE);
 	memset(pmd->remote_disc_string, 0, ETH_MEMIF_DISC_STRING_SIZE);
+	rte_spinlock_lock(&pmd->cc_lock);
 	pmd->flags &= ~ETH_MEMIF_FLAG_DISABLED;
+	rte_spinlock_unlock(&pmd->cc_lock);
 	return 0;
 }
 
@@ -1229,7 +1313,9 @@ memif_connect_client(struct rte_eth_dev *dev)
 
 	memset(pmd->local_disc_string, 0, ETH_MEMIF_DISC_STRING_SIZE);
 	memset(pmd->remote_disc_string, 0, ETH_MEMIF_DISC_STRING_SIZE);
+	rte_spinlock_lock(&pmd->cc_lock);
 	pmd->flags &= ~ETH_MEMIF_FLAG_DISABLED;
+	rte_spinlock_unlock(&pmd->cc_lock);
 
 	sockfd = socket(AF_UNIX, SOCK_SEQPACKET, 0);
 	if (sockfd < 0) {
diff --git a/drivers/net/memif/memif_socket.h b/drivers/net/memif/memif_socket.h
index b0decbb0a2..ce39b7a65f 100644
--- a/drivers/net/memif/memif_socket.h
+++ b/drivers/net/memif/memif_socket.h
@@ -48,8 +48,10 @@ int memif_socket_init(struct rte_eth_dev *dev, const char *socket_filename);
  *
  * @param dev
  *   memif device
+ * @param reason
+ *   Reason sent to the peer in a disconnect message, or NULL.
  */
-void memif_disconnect(struct rte_eth_dev *dev);
+void memif_disconnect(struct rte_eth_dev *dev, const char *reason);
 
 /**
  * If device is properly configured, enable connection establishment.
diff --git a/drivers/net/memif/rte_eth_memif.c b/drivers/net/memif/rte_eth_memif.c
index 0680dc3947..554841a18c 100644
--- a/drivers/net/memif/rte_eth_memif.c
+++ b/drivers/net/memif/rte_eth_memif.c
@@ -324,12 +324,7 @@ memif_bad_desc_disconnect(void *arg)
 	strlcpy(pmd->local_disc_string, "bad descriptor",
 		sizeof(pmd->local_disc_string));
 
-	rte_spinlock_lock(&pmd->cc_lock);
-	if (pmd->cc != NULL)
-		memif_msg_enq_disconnect(pmd->cc, pmd->local_disc_string, 0);
-	rte_spinlock_unlock(&pmd->cc_lock);
-
-	memif_disconnect(dev);
+	memif_disconnect(dev, "bad descriptor");
 }
 
 /*
@@ -1649,8 +1644,10 @@ memif_connect(struct rte_eth_dev *dev)
 				ring->flags = MEMIF_RING_FLAG_MASK_INT;
 		}
 
+		rte_spinlock_lock(&pmd->cc_lock);
 		pmd->flags &= ~ETH_MEMIF_FLAG_CONNECTING;
 		pmd->flags |= ETH_MEMIF_FLAG_CONNECTED;
+		rte_spinlock_unlock(&pmd->cc_lock);
 		dev->data->dev_link.link_status = RTE_ETH_LINK_UP;
 	}
 	MIF_LOG(INFO, "Connected.");
@@ -1664,17 +1661,20 @@ memif_dev_start(struct rte_eth_dev *dev)
 	int ret = 0;
 	uint16_t i;
 
-	switch (pmd->role) {
-	case MEMIF_ROLE_CLIENT:
-		ret = memif_connect_client(dev);
-		break;
-	case MEMIF_ROLE_SERVER:
-		ret = memif_connect_server(dev);
-		break;
-	default:
-		MIF_LOG(ERR, "Unknown role: %d.", pmd->role);
-		ret = -1;
-		break;
+	/* Only the primary owns the connection to the peer. */
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
+		switch (pmd->role) {
+		case MEMIF_ROLE_CLIENT:
+			ret = memif_connect_client(dev);
+			break;
+		case MEMIF_ROLE_SERVER:
+			ret = memif_connect_server(dev);
+			break;
+		default:
+			MIF_LOG(ERR, "Unknown role: %d.", pmd->role);
+			ret = -1;
+			break;
+		}
 	}
 
 	if (ret == 0) {
@@ -1693,17 +1693,23 @@ memif_dev_stop(struct rte_eth_dev *dev)
 	struct pmd_internals *pmd = dev->data->dev_private;
 	uint16_t i;
 
-	/* Drop any deferred bad descriptor disconnect, this supersedes it. */
-	rte_eal_alarm_cancel(memif_bad_desc_disconnect, dev);
-	rte_atomic_store_explicit(&pmd->bad_desc, false, rte_memory_order_relaxed);
+	/* Only the primary owns the connection to the peer. */
+	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
+		/* Drop any deferred bad descriptor disconnect, this supersedes it. */
+		rte_eal_alarm_cancel(memif_bad_desc_disconnect, dev);
+		rte_atomic_store_explicit(&pmd->bad_desc, false, rte_memory_order_relaxed);
 
-	/* Refuse peers while stopped: a server must not accept a connection
-	 * after dev_stop, which would leave a live control channel on a
-	 * stopped port.
-	 */
-	pmd->flags |= ETH_MEMIF_FLAG_DISABLED;
+		/* Refuse peers while stopped: a server must not accept a
+		 * connection after dev_stop, which would leave a live control
+		 * channel on a stopped port. pmd->flags is shared with the
+		 * interrupt thread.
+		 */
+		rte_spinlock_lock(&pmd->cc_lock);
+		pmd->flags |= ETH_MEMIF_FLAG_DISABLED;
+		rte_spinlock_unlock(&pmd->cc_lock);
 
-	memif_disconnect(dev);
+		memif_disconnect(dev, NULL);
+	}
 
 	for (i = 0; i < dev->data->nb_rx_queues; i++)
 		dev->data->rx_queue_state[i] = RTE_ETH_QUEUE_STATE_STOPPED;
@@ -1716,15 +1722,11 @@ memif_dev_stop(struct rte_eth_dev *dev)
 static int
 memif_dev_close(struct rte_eth_dev *dev)
 {
-	struct pmd_internals *pmd = dev->data->dev_private;
 	int i;
 
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
-		memif_msg_enq_disconnect(pmd->cc, "Device closed", 0);
-		/* Flush the disconnect and tear down the control channel;
-		 * memif_disconnect() is idempotent if dev_stop already ran.
-		 */
-		memif_disconnect(dev);
+		/* Tell the peer and tear down the control channel. */
+		memif_disconnect(dev, "Device closed");
 
 		for (i = 0; i < dev->data->nb_rx_queues; i++)
 			memif_rx_queue_release(dev, i);
-- 
2.43.7

