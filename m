Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11E3606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AKc7ldvQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5A70140A89;
	Mon, 30 Nov 2026 22:52:28 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 761DF40689
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:17 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so6526891b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075536;
 x=1796680336; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y+iKhxOox5EWMVeQFSnBtjvrmZ1huE/8b/14q0ZYlrM=;
 b=AKc7ldvQ5l8XtdkvvkYETmiD1z2+85KTyYGhezYhu08SK9v4aexbo6M0vWUJTyO4wA
 pkcyhq1oQ9XM4v/+1IE+qbqkK8waQVitLhu25svdV7GOYaAU6BZVX2BCRd63UA0TNEAX
 kF3+xwGufT55jjnNdOdpViFdoAmLhh+W+9scujsd2dSWzlrlG6XVSptIoERndTpyn2SG
 GWDI/z6a0r3KWskVu0A3mfb55WodFQ1CaBHVMptbk0ubqkwEx4FXAsF2FdR3BediJlKz
 J+P9uLjelxeD1HmuKjTMESS6YNh/6CSHkmYDNYb38RjiBXFguKQ4IfQCxRCWZn8EaYS8
 r6Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075536; x=1796680336;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y+iKhxOox5EWMVeQFSnBtjvrmZ1huE/8b/14q0ZYlrM=;
 b=0cUK8Uzmp2ls5Rn90bcKiIDfD9Vn+H9Rj3ZkoDm56B8i+Ip1RpaZjs8mbWyM8AvjXi
 hiZBKXHHlrdCAUYx0nHFEr8Ca88yd9dgos0+pDIz5FQBH5u8USyPciBuX49ao5SjYmXw
 60qLSKwac2dklUR5N7hnMLPs3C96CqzzmZw67T+tZcfKnfZJwnl9LiSy6FWwNmmaHre0
 RuR+Gpyn/OF7npdPz7hAIWL5Ok7GT39KRgBjcA8+7FY/ssax2jrD3cLjDnXXCn2WywgJ
 NuWOecLOv8m3TCrKk9zrzD66TVh1KnI+zMXF8xer6/bdmFSmLkxusBjPIh88Otv4sLvB
 +MXg==
X-Gm-Message-State: APuU4Z//fLkFMR9+J+D7UUsT1drDjp1aOREAJyhNTLAUDvZOPKsHJVLW
 EhuZ0JGWRySGkJzzTflG8mCqA/zzngr7DR07FtDbLj2Cy/mBzN6PTuGKxXSWHUxnGvLgkK/tEF7
 Rb4FUixI=
X-Gm-Gg: AZFdTZcmD6kiBksGi3V3wfG+KeYGPxwUjwecYjylIPn1ytJy66SPO9cb8s3WwjmP8MU
 I8ynvwHekvn+UoIe9mV9kKrA4jdOpa01Dlmq5sssfAGR8jlpSPxY1Om38UMUVhRoeO9A57C4/Ty
 Zb5WBlmNAMtwMN8XIa6kcAZLwjDH0/t8aAqbHCEEhN4Kc9O5oAc0H5fIm/Ozo/n8E7K687Lk+ZG
 yMBxTA08+Lj6nVL4O8T8ll5ehW5E0gLBY1RCz7+lotWb0WVLxSATuetTQB/qG6ZnAD8e7YFDaU3
 Dg+uUYqOfN06PjZ1l/NBSSMob4IGV4VXQ4zuXwkEuiraciZ5QHEs4p/uDXgUiQje2sZQceLXUAL
 CNnqgNCU+M+zyOzxMWVx5JcTr1I0aXM2NdlGLKlIfGvp9DvCM6q9RmXfWhypNkywyF3nGaHTPEO
 ahnlbkkpd/7cCR195EKox4ogtEa9hh7SgQp4E1CekbNRsB7oiDr3FXixMrrFC/pVphkP91S2nvs
 lC5TZq2v1YvkBu5AqRA5PGSIH+1RNDYWhVfq7WkajMapL3Hwpl0UXM8ryU3ZrGlZ3GEe5WcnMzk
 EogYoLLpQI26kgyHvneyjarjEXX78DGdBmoljSIjnlQ17vsx50Aa1qWHldt/ToVFRpXTvA==
X-Received: by 2002:aa7:9066:0:b0:890:9f61:6b21 with SMTP id
 d2e1a72fcca58-8c7de19fcd8mr26977202b3a.37.1796075535884; 
 Mon, 30 Nov 2026 13:52:15 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:15 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 15/38] examples/server_node_efd: handle SIGINT and SIGTERM
 in node
Date: Mon, 30 Nov 2026 13:49:21 -0800
Message-ID: <20261130215203.886245-16-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

