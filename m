Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8D3606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=DTF0091C
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EAB6340DD5;
	Wed,  9 Dec 2026 13:06:17 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id D5A16406BA;
 Wed,  9 Dec 2026 13:06:14 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id AAC6F6000096;
 Wed,  9 Dec 2026 13:06:14 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Sg1Meg2x9dU; Wed,  9 Dec 2026 13:06:12 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 3B613600009B;
 Wed,  9 Dec 2026 13:06:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 3B613600009B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817972;
 bh=LrJDzACsn0q4rzR5rhpck7caF8QimMdJ+iLFN+FjzXw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=DTF0091Cx3oa/FcCN3tW+lRAsXVNnmAXuxJDvT18KvVM789OIs20wEYAeu2ZXhNvH
 54thmwNnjCIuVNeF0pvSbsdPnhp+cpedeoJkUwe+3su1l0+zRAV2Nf2SBuCpV4HcVf
 AerBfskDOFdPMwa0kwSBukBElA0j43fOwixW8AsvyMsMlxl63XVdT0Y9WWIy7YKdqP
 jCUaKbx0gdsxY4mrgpGwiHctm/3f9Q1cMXf1aFiJuIbJYfPLXZlRUZTvAnTJMk7Wn8
 Q1jhVxjfDmI68HF2rFZfhy3ndwxGUJfSPqqXuJ57LcRItqUZ6oGRpvwpjnTmnY6Cx9
 sWn6oY34+xy5Q==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 5E1C71800224;
 Wed,  9 Dec 2026 20:06:11 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH 1/9] eventdev: fix port link and unlink callback documentation
Date: Wed,  9 Dec 2026 17:36:00 +0530
Message-ID: <20261209120608.1859214-2-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209120608.1859214-1-prashant.gupta_3@nxp.com>
References: <20261209120608.1859214-1-prashant.gupta_3@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

From: Jun Yang <jun.yang@nxp.com>

The PMD port link and unlink callbacks return a count, not zero on
success. Correct the return documentation for both the default and
profile-specific callbacks.

Clarify that a non-negative return value applies to the corresponding
prefix of the input arrays, as required by the core link-map updates.
A short return indicates partial success.

Describe unlink counts as successfully requested operations rather
than completed operations, since unlinking may be asynchronous.
Refer to rte_event_port_unlinks_in_progress() for completion checks.

No functional change.

Fixes: 5223a1f3b8de ("eventdev: define southbound driver interface")
Fixes: d007a7f39de3 ("eventdev: introduce link profiles")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 lib/eventdev/eventdev_pmd.h | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/lib/eventdev/eventdev_pmd.h b/lib/eventdev/eventdev_pmd.h
index 9309dce5e1..9c2ef5286f 100644
--- a/lib/eventdev/eventdev_pmd.h
+++ b/lib/eventdev/eventdev_pmd.h
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  * Copyright(c) 2016 Cavium, Inc
+ * Copyright 2026 NXP
  */
 
 #ifndef _RTE_EVENTDEV_PMD_H_
@@ -441,7 +442,10 @@ typedef void (*eventdev_port_quiesce_t)(struct rte_eventdev *dev, void *port,
  *   The number of links to establish
  *
  * @return
- *   Returns 0 on success.
+ *   Number of links successfully established, or a negative value on failure.
+ *   A non-negative return value N applies to the first N entries in queues
+ *   and priorities. If N is less than nb_links, the remaining links were not
+ *   established.
  */
 typedef int (*eventdev_port_link_t)(struct rte_eventdev *dev, void *port,
 		const uint8_t queues[], const uint8_t priorities[],
@@ -467,7 +471,10 @@ typedef int (*eventdev_port_link_t)(struct rte_eventdev *dev, void *port,
  *   The profile ID to associate the links.
  *
  * @return
- *   Returns 0 on success.
+ *   Number of links successfully established, or a negative value on failure.
+ *   A non-negative return value N applies to the first N entries in queues
+ *   and priorities. If N is less than nb_links, the remaining links were not
+ *   established.
  */
 typedef int (*eventdev_port_link_profile_t)(struct rte_eventdev *dev, void *port,
 					    const uint8_t queues[], const uint8_t priorities[],
@@ -486,7 +493,11 @@ typedef int (*eventdev_port_link_profile_t)(struct rte_eventdev *dev, void *port
  *   The number of unlinks to establish
  *
  * @return
- *   Returns 0 on success.
+ *   Number of unlinks successfully requested, or a negative value on failure.
+ *   A non-negative return value N applies to the first N entries in queues.
+ *   If N is less than nb_unlinks, the remaining unlinks were not requested.
+ *   Accepted requests may still be in progress; use
+ *   rte_event_port_unlinks_in_progress() to check for completion.
  */
 typedef int (*eventdev_port_unlink_t)(struct rte_eventdev *dev, void *port,
 		uint8_t queues[], uint16_t nb_unlinks);
@@ -507,7 +518,11 @@ typedef int (*eventdev_port_unlink_t)(struct rte_eventdev *dev, void *port,
  *   The profile ID of the associated links.
  *
  * @return
- *   Returns 0 on success.
+ *   Number of unlinks successfully requested, or a negative value on failure.
+ *   A non-negative return value N applies to the first N entries in queues.
+ *   If N is less than nb_unlinks, the remaining unlinks were not requested.
+ *   Accepted requests may still be in progress; use
+ *   rte_event_port_unlinks_in_progress() to check for completion.
  */
 typedef int (*eventdev_port_unlink_profile_t)(struct rte_eventdev *dev, void *port,
 					      uint8_t queues[], uint16_t nb_unlinks,
-- 
2.43.0

