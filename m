Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307F8606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PiHKgEwI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D1EBF40B92;
	Mon, 30 Nov 2026 01:28:13 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 078A340285
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:11 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so3612080a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998489;
 x=1796603289; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RvnTuB1WZqYgQ27pLSdsYK9ueD/MaeU285prjtF8SoU=;
 b=PiHKgEwIe29GHNk9A10WsQw6I7mYA1kZPMp9rj3+fQjKJwd9X5KrkcAlQt+Vx3iY5A
 +V+TSMffN2tl0QnZGGZlEW3DI7zLkQlOnsmNZi4nhZc8QV0HnYgRZHXCS4JkWudNB/0K
 ummL+OFjfpWOS0l1tqOeKR8SV7hgeJULmMChbx6V8LrRD9gcAnXAgGXTvNyki2901FPE
 XTQDhLV2uFHp352v04p6ndfBkdQRw7J50IXWkp63Fahem/BlgU4rmIkN4TwvTqAP5QeH
 hBO53bhdbTlALpsjaOtV7QFt+KNPjz//oMBi4S97RpzcoMzCLHP3X0/BqGNqirNB3AR2
 hWfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998489; x=1796603289;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RvnTuB1WZqYgQ27pLSdsYK9ueD/MaeU285prjtF8SoU=;
 b=HNY/1+InPcCVAWq24AryHEkp6Cfe8Ob9XnAWJl0yONPBf0CfWgMNxpJVJVPPIQWIxY
 nbUtobXFMWJ8sR+5+3CR5BTs/nAmAwK6NXEi3/ZKXDgaogQVJE7mTBYmcISTG1q6ByZi
 3U8ad5V87jGns8hVS684az99iZdmHcM9pAlztZNwdPaGI5vBWehHiTnqLlIR7K0ZykfK
 4eJeQE16ecQQ744NRQboi99eVqOJSJQkWJor4gsEcA8fJnNXMUmdR0CxYpmARHwQHVsN
 dSTAOyRYrCWkMRGaZUB/qcUzeZmZ6hJadwcdhlbRlQtu2j9ZIi8cy56csZFTX03eLMDo
 JXEA==
X-Gm-Message-State: APuU4Z+MA7zctBtRsHjDrHO5zk30PZF3vKUcz/tvbH9miUSkhwgawGmK
 r3uD7wBxIwR4/tKi5NR9icj8QO941PTqWUo5MGZpx39C6G5NHOSCdpETx8w9CP4E4RIlAjqZbxd
 0aVvUZF8=
X-Gm-Gg: AZFdTZej8D6GjAEKkBIqyAmOiEKFwVCK5JxHTCHQbMIh3LSDeJcg5pIXX7JO/xP6vDg
 P4a4zT9jaMHdpXP20JbAC7AEnSXbLQTrtXJ/ZjXj8ZnqrxfWlxiYN3SaHxTcf1p8JvY34d5gGjj
 BIpS8SfhdpyF3wR9B2Ifv05mYFxshCQUtygzqTUz0iI2MSxXKMlh4BkPxhr/decj9Ot7KlAAzkV
 kcxoouKET23K3IHix8JvuFK3spEo9knuETQGVqbELCmE9hAUQB7r6sX8Yv8kmq173x7DY534Rr+
 vlO7C0bSaEIm9E+KYBGe75/kelc5GZnlkiYySy7aG062vBNg/RfANNN5eZhZUU7h+SIg90TYk6g
 7xJJqZLhU+SZbJC1UAlJUgqlcpJSuhUcbaC05fovW5FC7gS0dE+rnjK+tSLsD2S2+Al7H4lpiwO
 o5i8jtBsRgSTh+kf+T0l2FXYFeweCN6TXZ+iep4GEWzDpcfY6T1j63c4gpmqAe2o+fkRqABpbHx
 JJgZweLzwuoLyKDp2NLyoh552L+G1vIKCZ4Yn/dfzemFKftITU4AkA8tEAdOVI1O6wU1M6humns
 YcR7aV43fQUTKV8azSAvl7pzONwqqOqoiMF0+QLTyLoVCwtsvNNv05I+lzOsyk7+ppe3
X-Received: by 2002:a17:90b:3810:b0:3b1:bee2:223d with SMTP id
 98e67ed59e1d1-3b41c9bc27emr30701221a91.53.1795998489368; 
 Sun, 29 Nov 2026 16:28:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH 13/37] examples/multi_process: handle SIGINT and SIGTERM in
 client
Date: Sun, 29 Nov 2026 16:26:58 -0800
Message-ID: <20261130002752.2342213-14-stephen@networkplumber.org>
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

Add a signal handler setting force_quit, as done by the server
process and others, and test it in the loop so that cleanup runs
on exit. Return zero explicitly rather than falling off the end
of main().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 .../client_server_mp/mp_client/client.c       | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/examples/multi_process/client_server_mp/mp_client/client.c b/examples/multi_process/client_server_mp/mp_client/client.c
index 087c38ef73..2916881541 100644
--- a/examples/multi_process/client_server_mp/mp_client/client.c
+++ b/examples/multi_process/client_server_mp/mp_client/client.c
@@ -2,6 +2,8 @@
  * Copyright(c) 2010-2016 Intel Corporation
  */
 
+#include <signal.h>
+#include <stdbool.h>
 #include <stdint.h>
 #include <stdio.h>
 #include <inttypes.h>
@@ -195,9 +197,18 @@ handle_packet(struct rte_mbuf *buf)
 
 }
 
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
@@ -213,6 +224,9 @@ main(int argc, char *argv[])
 
 	if ((retval = rte_eal_init(argc, argv)) < 0)
 		return -1;
+
+	signal(SIGINT, signal_handler);
+	signal(SIGTERM, signal_handler);
 	argc -= retval;
 	argv += retval;
 
@@ -243,7 +257,7 @@ main(int argc, char *argv[])
 	printf("\nClient process %d handling packets\n", client_id);
 	printf("[Press Ctrl-C to quit ...]\n");
 
-	for (;;) {
+	while (!force_quit) {
 		uint16_t i, rx_pkts;
 
 		rx_pkts = rte_ring_dequeue_burst(rx_ring, pkts,
@@ -270,4 +284,6 @@ main(int argc, char *argv[])
 
 	/* clean up the EAL */
 	rte_eal_cleanup();
+
+	return 0;
 }
-- 
2.53.0

