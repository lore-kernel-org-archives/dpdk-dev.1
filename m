Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07F2606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 03:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CXOAaT+k
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0EA8B402C5;
	Mon, 14 Dec 2026 04:07:04 +0100 (CET)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by mails.dpdk.org (Postfix) with ESMTPS id F1CE5400D5;
 Mon, 14 Dec 2026 04:07:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=bw
 TgFB57VSpFY0aSqpWuOYiCdeT6DseDcAD5zBU8PPQ=; b=CXOAaT+k1KcaM76ANy
 t9SsGLSRk8UQs9gmLrrj41jpfTbnaQZuccILcj04glPJsag62zKYtYN53sQXVE43
 guMCZsgU460JvGKMv/mdxlMNgEqF6UJn61UnQS6rqwqzH4SZJ9mY6Q1wMtVdKShS
 hQgaD31+kGbdILy5GY1o4vT+c=
Received: from ubuntu.localdomain (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wCna8tFXR9rfhguOQ--.34417S2; 
 Mon, 14 Dec 2026 11:06:57 +0800 (CST)
From: Soren Chen <terriblewin@163.com>
To: Naga Harish K S V <s.v.naga.harish.k@intel.com>,
 Jerin Jacob <jerinj@marvell.com>,
 Jay Jayatheerthan <jay.jayatheerthan@intel.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>
Cc: Stephen Hemminger <stephen@networkplumber.org>, dev@dpdk.org,
 Soren Chen <terriblewin@163.com>, stable@dpdk.org
Subject: [PATCH v2] eventdev/eth_rx: fix uninitialized vector limit flag
Date: Sun, 13 Dec 2026 19:06:42 -0800
Message-Id: <20261214030642.54682-1-terriblewin@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261213053914.36630-1-terriblewin@163.com>
References: <20261213053914.36630-1-terriblewin@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wCna8tFXR9rfhguOQ--.34417S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWftFyUKF4DZF4fGrW7Jwb_yoW8AFWrpa
 nrG3sxKF1Yqa42ga15Jwn2yr15Ga95GrWDGF1xZw47uFZrWw17Wa43K345tFyfua18W3s8
 ta1jvasIy347u3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEL0e9UUUUU=
X-CM-SenderInfo: xwhu2x5eoh4xrq6rljoofrz/xtbC6REOL2sfXVHawAAA37
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rxa_sw_vector_limits() does not initialize log2_sz. When the software
Rx adapter is used, rte_event_eth_rx_adapter_vector_limits_get() leaves
this field undefined. The field is also passed to the trace point, and
applications may use it to validate vector size, potentially rejecting
sizes that are not powers of 2.

The software Rx adapter does not require vector size to be powers of 2,
so initialize log2_sz to zero.

Bugzilla ID: 2109
Fixes: d7c428e557ba ("eventdev: support Rx adapter event vector")
Cc: pbhagavatula@marvell.com
Cc: stable@dpdk.org

Signed-off-by: Soren Chen <terriblewin@163.com>
---
 .mailmap                                | 1 +
 lib/eventdev/rte_event_eth_rx_adapter.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.mailmap b/.mailmap
index a7f57978ad..ce134ea7de 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1627,6 +1627,7 @@ Song Jiale <songx.jiale@intel.com>
 Song Yoong Siang <yoong.siang.song@intel.com>
 Song Zhu <song.zhu@arm.com>
 Sony Chacko <sony.chacko@qlogic.com>
+Soren Chen <terriblewin@163.com>
 Sotiris Salloumis <sotiris.salloumis@ericsson.com>
 Soumyadeep Hore <soumyadeep.hore@intel.com>
 Souvik Dey <sodey@rbbn.com> <sodey@sonusnet.com>
diff --git a/lib/eventdev/rte_event_eth_rx_adapter.c b/lib/eventdev/rte_event_eth_rx_adapter.c
index 26c0a26db1..645f4fbb79 100644
--- a/lib/eventdev/rte_event_eth_rx_adapter.c
+++ b/lib/eventdev/rte_event_eth_rx_adapter.c
@@ -2962,6 +2962,7 @@ rxa_sw_vector_limits(struct rte_event_eth_rx_adapter_vector_limits *limits)
 {
 	limits->max_sz = MAX_VECTOR_SIZE;
 	limits->min_sz = MIN_VECTOR_SIZE;
+	limits->log2_sz = 0;
 	limits->max_timeout_ns = MAX_VECTOR_NS;
 	limits->min_timeout_ns = MIN_VECTOR_NS;
 
-- 
2.25.1

