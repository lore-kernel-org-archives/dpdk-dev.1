Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E782606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aEhpF1is
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 17702406B6;
	Mon, 30 Nov 2026 01:28:16 +0100 (CET)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by mails.dpdk.org (Postfix) with ESMTPS id AA2AA40658
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:12 +0100 (CET)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso5731707a12.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998491;
 x=1796603291; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y+iKhxOox5EWMVeQFSnBtjvrmZ1huE/8b/14q0ZYlrM=;
 b=aEhpF1isULFS0vaRONMPXqw04MxnJX1sV/entlmTUcooC09eCcKG3Nvs5NxAGWXd7t
 uN7q+U7iBwZ1Ici5yy458wZ/vo+DoT98IChLwv4t+GK7uMUMHT9MFctckSLXQSFjb1b2
 fDEYWQtjQ521BF4DFZD2HNkojqu9OqHOBJnYBPdkcOuLa4szhf8whCpUS5Ts+21vr/hV
 lPHAuftnWK75408/HDn27120TLNBJTt4wnbJCH7Ax69sJu6002EIIuxqMnR/fJebZrMu
 kN8tljFc//gl7QAPC/NTuPPjNcr4QRLjXdcpz2kWZ/chXVg+zytHFQ92Cssz+MxvcnI2
 u99A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998491; x=1796603291;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y+iKhxOox5EWMVeQFSnBtjvrmZ1huE/8b/14q0ZYlrM=;
 b=wo6XwOmStzT6eLJsfXfcQtE9rXdUekhp2dpgqo8cpbCIkQj56s+ljN2GacjAmQFyfl
 UaEi0AR84pLEiwleIYtcrZdtOO4+Hl2zyQPK/vYOo7kMWEFX2cDaYI2NaZ9e8xE2H8je
 CULAN5gC5OFxiu2dAJJCXOqnZOD2nn9BS/8Vd0ucU5qrw3Hb/fwupdiyryJyz5LNbLq0
 0VVDrHZG4Up/jhNUV3Dr2lJVkrRg7qmQfgvD6V1Eq/MHA+vO3XNSvLt+Omqm+G6dYcPg
 2oditsYOLh+XqQynXmKNLlQrFvPufNe1yRjA57ldH9vcDK4HQicNswp1wzpYPFAdpuwN
 zU3g==
X-Gm-Message-State: APuU4Z/aAYUNwYylPBSnYtXbPfkIHthYUmqr+zco34pcl6s7tHrS9lpt
 nC8U8l7uiEtZiwwdJT1tIyfojiwVQNL4hi5F+QcBP4o/ta2s01KP0Nnyu2rD93i5nBy8jHk2ZGA
 B0BwhnWc=
X-Gm-Gg: AZFdTZeaWoH+lY41p/WuvfeYjSErjBrZQbK/GhuwIxd4tzos8GfMtmjsAf413Whso8O
 5gd8UleYURXXVmsJNMC33DRTJRmdh2fVGnDA/7PkJkDsN040Qjxwhd/+TenAcTohOIdB//8uLnh
 294RLW6KnN/589ZTshDXcYWQXESi7YTi0/hvT11C/WjEX+M8HDXy5PNn1L1KzFazV9STi05AxlJ
 RZ4HTDNNnr0s3tKWP+gM1Vwc9gxKkONqPNXzi3kqp39YmWJ6OmDuQD0uD0Pb+cRxEhaiJd6a4jj
 4tFM7TwcQ0kmp/Yzila/7tFkchcOFfTkPaLKMWfXmMa6omou7MBZ/jGmUzAwZtpYyiVJHitRHh8
 Q/IApiCyad5OChsHdDCPgWjz228BNg5A0S926jdOoz7rQ0HM0nb/+ZT1iKTD8PtUPRTbD8AXmSM
 IxIH8Rc6qAwkNMtlAx271LjO8OlxKtXJsCSeJ6ohYi5qujUhDpAmeLOc5zOJLgX0aFkqpUV58mP
 CU092XgVRxhEPu1mOYiOz0zJAbg020wldEDg6Z4Rlq8BcNTT49H63jNhHFPXGdYT70ht4eZwBIU
 PtAqSbZUWSZ4E8/sm2Ehdtc6eTZ41If/4GYBKfSqeWlHSTOKvEO+UZBK8e+1BTUiqka8Hw==
X-Received: by 2002:a17:90b:5287:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b41cafd797mr31860662a91.43.1795998491105; 
 Sun, 29 Nov 2026 16:28:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Yipeng Wang <yipeng1.wang@intel.com>
Subject: [PATCH 14/37] examples/server_node_efd: handle SIGINT and SIGTERM in
 node
Date: Sun, 29 Nov 2026 16:26:59 -0800
Message-ID: <20261130002752.2342213-15-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The packet handling loop in main() never terminates, so the
rte_eal_cleanup() after it is unreachable. Clang reports this
with -Wunreachable-code.

Add a signal handler setting force_quit, as done by l2fwd and
others, and test it in the loop so that cleanup runs on exit.
Return zero explicitly rather than falling off the end of main(),
and drop the "Never returns" comment which no longer applies.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 examples/server_node_efd/efd_node/node.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/examples/server_node_efd/efd_node/node.c b/examples/server_node_efd/efd_node/node.c
index fc2aa5ffef..94ff4e9e0e 100644
--- a/examples/server_node_efd/efd_node/node.c
+++ b/examples/server_node_efd/efd_node/node.c
@@ -2,6 +2,8 @@
  * Copyright(c) 2016-2017 Intel Corporation
  */
 
+#include <signal.h>
+#include <stdbool.h>
 #include <stdint.h>
 #include <stdio.h>
 #include <inttypes.h>
@@ -298,9 +300,18 @@ handle_packets(struct rte_hash *h, struct rte_mbuf **bufs, uint16_t num_packets)
 }
 /* >8 End of packets dequeuing. */
 
+static volatile bool force_quit;
+
+static void
+signal_handler(int signum)
+{
+	if (signum == SIGINT || signum == SIGTERM)
+		force_quit = true;
+}
+
 /*
  * Application main function - loops through
- * receiving and processing packets. Never returns
+ * receiving and processing packets until interrupted
  */
 int
 main(int argc, char *argv[])
@@ -318,6 +329,9 @@ main(int argc, char *argv[])
 	retval = rte_eal_init(argc, argv);
 	if (retval  < 0)
 		return -1;
+
+	signal(SIGINT, signal_handler);
+	signal(SIGTERM, signal_handler);
 	argc -= retval;
 	argv += retval;
 
@@ -356,7 +370,7 @@ main(int argc, char *argv[])
 	printf("\nNode process %d handling packets\n", node_id);
 	printf("[Press Ctrl-C to quit ...]\n");
 
-	for (;;) {
+	while (!force_quit) {
 		uint16_t  rx_pkts = PKT_READ_SIZE;
 		uint16_t port;
 
@@ -392,4 +406,6 @@ main(int argc, char *argv[])
 
 	/* clean up the EAL */
 	rte_eal_cleanup();
+
+	return 0;
 }
-- 
2.53.0

