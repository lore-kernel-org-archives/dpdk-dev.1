Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7510C606A695
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K7/t16Xw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AD42140A4B;
	Mon, 30 Nov 2026 22:52:24 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 13F21402E3
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:15 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8b66d1a08ccso7678104b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075533;
 x=1796680333; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ch+g9cDJseKod0tdesAnpNvbN7alBSraB3LkNzhYzjw=;
 b=K7/t16XwHBEFU3w57HRDo/ZrHt3tCIg24SVCrK6fGhtWOkCjmzIBcTrMZmtuxx+URU
 9flm/ZjSWCUJ3HGIejmZLyQpNoceK+46DQ/fJur284sj72dAFCRFgGhgRIHrbA4a7S9q
 tLodgIpI3DW9h5QeoUESxPFQP2STNvgkQABQLqO5Xyadox8Sz7XB45nT7+rBz2fAcS8F
 QwRS+bN55q7ukS3E6YPaG+M9GpxKZwDgxwD/+VJZfvHL4xbWd4Du92lqRXO6A1EoU/Oe
 rqMbVqw9FQtK9Fw8uU27YJ3gXRbYImeyPOX8maHhMPJNEGwiY5NwSmsW7Nl6lW4Qlttq
 0/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075533; x=1796680333;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ch+g9cDJseKod0tdesAnpNvbN7alBSraB3LkNzhYzjw=;
 b=eeBDUkn+3Hxj/NewkDNeeBzTK4kFO+TX/L0gD24JaoN23zN+S51AzqC1w4+xR/eaoA
 b1chcHFhuVW+eA8HvyPftqTebJF1BNtCf/76O5lbDti3mHv5WXXBEt6i7uKwvduGTxtw
 IkbnXKaWBs5ZmCyAOb/ZuENaB8ltUZ1VROp5ZAZJG2FmPa+1kzJ/lBJYImbUVGK00wXJ
 AGOvuQ2bEjLVVSBuU4BjHlztMWyLYoddVCkG2pQXW8vTydY4puC2Ptrq2YcsTCs9ehtv
 s2SzlBkWsdtcmG9iRmUTO1hb+q5dv3/dzIx7fJoLZYTS2t1d21g7/E/u2dbSHKhVwDYB
 Gz+A==
X-Gm-Message-State: APuU4Z90HjkQ4oqrzmF3IzDTAC8teX33CdFj2dslHenmL+/d48ysRPv3
 vwZPJIOTbhU8wnIbyIXLRHLU27hxAIc5qqpvwPwMRkXVFAX7PO5PKLpdFQCN7QCbM8Qvh3vrOf0
 2f+h78os=
X-Gm-Gg: AZFdTZe4Htbl65qCxbrV1sC29Ni9YEAGkcY3rDJ0pnrQEHD9rzPFos5q/2Eo9PLXwNa
 dUIvRMC6YrfWASVke3HzxLtLNQDbXTG2Jk5sEd58FuWKxkgQKmvtAH2woA3zGmi7StCLCII49No
 Jc9eHrz/aLp4xLVL83dh2tAfW/A6WCVvf1lMY2D57iTTwsv+YPbh4YwfRO31FsIunPu9SzbqK1G
 S8PPMlEdkT75bpZpZPJ2c9GUuDPMIrdGuanp7qBf6uOiBhcKiDbIGZq0lMlE7o5lGkD2xPQ/78F
 BSn6BUfcv0MuZXn7w9JKdPDoEwDtVwSd2ge7xP1LbPQDJPHZJ3OT8gVotiK3QzpgfMuQrRizTrt
 DRLEsdpASEqNuN96PCmhHGofnlPRXoCZIddz/f12r8mWUJ0PTSPGQVBC//1gYh3nTNX3JHSF+Yq
 MJLhfMEElivr6q1FneSjZ5H21UWkVbC2SAneK7suJmQHSfAO9rMwLB9UBRcyJwnvzM3C5DOLUWE
 RcTrfa5lDmZW6WF2a4jhH7byIzNUHewmXkIhOFxx+/PZziuygaWHIHl13EZ8ee2tFVjY/DRGwyX
 ip1Zk3q35qTXs+InPYIuShLYpwiYhmqEchrAP9X9XRHRszzbkHKckq0Q0zF6FaPV2fT2GAzTDol
 riGwyWTANIqAhUw==
X-Received: by 2002:a05:6a21:6b0d:b0:3fb:6e73:ce42 with SMTP id
 adf61e73a8af0-4014d56b3f9mr37483113637.74.1796075533561; 
 Mon, 30 Nov 2026 13:52:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 11/38] examples/rxtx_callbacks: handle SIGINT and SIGTERM
Date: Mon, 30 Nov 2026 13:49:17 -0800
Message-ID: <20261130215203.886245-12-stephen@networkplumber.org>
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

The forwarding loop in lcore_main() never terminates, so the
rte_eal_cleanup() and return in main() are unreachable. Clang
reports this with -Wunreachable-code.

Add a signal handler setting force_quit, as done by l2fwd and
others, and test it in the loop. The function is no longer
__rte_noreturn, so the existing cleanup now runs on exit.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 examples/rxtx_callbacks/main.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/examples/rxtx_callbacks/main.c b/examples/rxtx_callbacks/main.c
index 4682921285..fe26e7cde2 100644
--- a/examples/rxtx_callbacks/main.c
+++ b/examples/rxtx_callbacks/main.c
@@ -2,7 +2,9 @@
  * Copyright(c) 2010-2015 Intel Corporation
  */
 
+#include <signal.h>
 #include <stdalign.h>
+#include <stdbool.h>
 #include <stdint.h>
 #include <stdlib.h>
 #include <inttypes.h>
@@ -23,6 +25,15 @@
 
 static int hwts_dynfield_offset = -1;
 
+static volatile bool force_quit;
+
+static void
+signal_handler(int signum)
+{
+	if (signum == SIGINT || signum == SIGTERM)
+		force_quit = true;
+}
+
 static inline rte_mbuf_timestamp_t *
 hwts_field(struct rte_mbuf *mbuf)
 {
@@ -244,7 +255,7 @@ port_init(uint16_t port, struct rte_mempool *mbuf_pool)
  * Main thread that does the work, reading from INPUT_PORT
  * and writing to OUTPUT_PORT
  */
-static  __rte_noreturn void
+static void
 lcore_main(void)
 {
 	uint16_t port;
@@ -259,7 +270,7 @@ lcore_main(void)
 
 	printf("\nCore %u forwarding packets. [Ctrl+C to quit]\n",
 			rte_lcore_id());
-	for (;;) {
+	while (!force_quit) {
 		RTE_ETH_FOREACH_DEV(port) {
 			struct rte_mbuf *bufs[BURST_SIZE];
 			const uint16_t nb_rx = rte_eth_rx_burst(port, 0,
@@ -301,6 +312,10 @@ main(int argc, char *argv[])
 
 	if (ret < 0)
 		rte_exit(EXIT_FAILURE, "Error with EAL initialization\n");
+
+	signal(SIGINT, signal_handler);
+	signal(SIGTERM, signal_handler);
+
 	argc -= ret;
 	argv += ret;
 
-- 
2.53.0

