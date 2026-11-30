Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5274606A334
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VPxmjlME
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BBC8840A6D;
	Mon, 30 Nov 2026 22:52:23 +0100 (CET)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 5DAF440656
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:14 +0100 (CET)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-cde84cb8803so3183025a12.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075533;
 x=1796680333; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/zdn2k76PIEt0DLf+d63aIyWha7ppZKg6JqRARmfntY=;
 b=VPxmjlMEoFq9rZljEjba7bBOq39+q4r7fzt6U//jTkn6j8udMmfhvUNsTGgdhnmiNZ
 465UNpB+NxAsq1HiE11HHQHyDSz20KNqRRoR2dGRzlIL5SNDiAL+MAKbCExIwLMKvdIu
 6kgkFtIYZzFSRu2BtRxKYbuKd1zLLDyBRT0dFJrvU7V/IsvC89Pw2sYAOAbDzKn6UuMu
 ie13/tASI9YFVYKaU17+MZN6WPy+6a7f27nLVWfNFtAWam/Ik++v67RxkYf34AuRDKAQ
 Hvw5Ix+z8+9uG1ZmKmMtHcqJlmcaj/u6oLpRzjFCaCsydtsZ2n+yu9D9BR3PwXOEyLlZ
 K9aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075533; x=1796680333;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/zdn2k76PIEt0DLf+d63aIyWha7ppZKg6JqRARmfntY=;
 b=hkRFGy/X/iWTUsg0qTElTl3lU+mwr/3w6lHixzpTxHl08BP7lFPBkrERp4OS/9ReuP
 rr7t7Hy6GDltqcJ4NIfJYYRDaXi2eTTefSvz3qKBooxLfA8ILqWVJPJRpPPAJr+I7UvO
 RoDzi0gAkuuTCzyJOKpF8F0fyyp2v0aM1RXm282U1KyyMKtZs0Jam/ExB/8OSNJanfTB
 OXjWTpalUNCpOZqG1rT2z7IH9ObQmezn9DJTEJdvLb5AZevdCnwy28IGrWzHB/VoF6ia
 HWI5tyDJfMFW/LTHUfIJtFpEUetbb6qV8oomt1Ez9FTSG++PfvuQJ3bJrm6hIaQOgSTC
 sLGw==
X-Gm-Message-State: APuU4Z/gNluDOnmJWhQmoHZ8WhvLmxvsRDjlDjaLD+YQs0CnQ1Sn/won
 kTd5mgfTWlKLFmZ93tQ5X/+8kDx2fk5XiOnYRrVdlgnaUYMaA7IZqcmfZJHZFP/WUJ5zyHSYWuu
 enHc/NoE=
X-Gm-Gg: AZFdTZckVaueIPDtPf4asDmejIw/8XkNLaxiF+Jck+QG+00i0kqRZtk5iNtYa4jhpPj
 A+DO9DU3HsWUzp4D2dTuXevsoaD2oq+rFSw84CjMVWyobXUskcWMwM1JlQ8fWC5JJI0YeAPyTG9
 jhuZDObs/dlG1X9x3VKJJZSUJL9fCkxcdKJ7193SdBTkt+4vokxYv8O5beUGNX6g+qRS1sav0Fj
 rtO/G1TCXqsUMSE+mO3DJ4X7TGApyDx3+t36DnD+XoLygqTWtXuQ1j6Mz8Bkzj/89ho3veHIymh
 j6AkEE/Q8Rp9jFvDvGEExWsBUdIHNVnR/wGE3YyHSpHuIBAgr2zCItuL6KjjORkF4WH3a6dssoO
 uP8LoiPkgs2Kwt6nAnslj3L2aiUZfFldLesuwpszeL2MEPqnfo9skqZi5BXxHUIM84EYB2tA1Rt
 wsIjGYd1cesaz70L+OPhlqv1ZkzRydcPQjsBikIRCX4OKFpNFsqlHqgs8nXRuLDqavBLS/0GBJf
 eZfsfy5Kr4Gfb9U3NCqt+4kAPm2PmTAgsyXE4Rn2OaU8wQyeP31d1CZVHGeK/9ESVYJRyIJcd5Y
 d+8fcHZuKuuTKNgrwgRUZld2MamsV1A1WP8Mn7vT8A3N6NH/bJaWjFLlbdN4Ww5+fbeOdKAphmD
 T4noICN1b5HdOdg==
X-Received: by 2002:a05:6a20:5491:b0:3e5:396d:1f89 with SMTP id
 adf61e73a8af0-40148fc2d8bmr38878356637.6.1796075532747; 
 Mon, 30 Nov 2026 13:52:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 10/38] examples/skeleton: handle SIGINT and SIGTERM
Date: Mon, 30 Nov 2026 13:49:16 -0800
Message-ID: <20261130215203.886245-11-stephen@networkplumber.org>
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
 examples/skeleton/basicfwd.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/examples/skeleton/basicfwd.c b/examples/skeleton/basicfwd.c
index ca433fc89e..a05c8ea381 100644
--- a/examples/skeleton/basicfwd.c
+++ b/examples/skeleton/basicfwd.c
@@ -2,6 +2,8 @@
  * Copyright(c) 2010-2015 Intel Corporation
  */
 
+#include <signal.h>
+#include <stdbool.h>
 #include <stdint.h>
 #include <stdlib.h>
 #include <inttypes.h>
@@ -18,6 +20,15 @@
 #define MBUF_CACHE_SIZE 250
 #define BURST_SIZE 32
 
+static volatile bool force_quit;
+
+static void
+signal_handler(int signum)
+{
+	if (signum == SIGINT || signum == SIGTERM)
+		force_quit = true;
+}
+
 /* basicfwd.c: Basic DPDK skeleton forwarding example. */
 
 /*
@@ -113,7 +124,7 @@ port_init(uint16_t port, struct rte_mempool *mbuf_pool)
  */
 
  /* Basic forwarding application lcore. 8< */
-static __rte_noreturn void
+static void
 lcore_main(void)
 {
 	uint16_t port;
@@ -134,7 +145,7 @@ lcore_main(void)
 			rte_lcore_id());
 
 	/* Main work of application loop. 8< */
-	for (;;) {
+	while (!force_quit) {
 		/*
 		 * Receive packets on a port and forward them on the paired
 		 * port. The mapping is 0 -> 1, 1 -> 0, 2 -> 3, 3 -> 2, etc.
@@ -182,6 +193,9 @@ main(int argc, char *argv[])
 		rte_exit(EXIT_FAILURE, "Error with EAL initialization\n");
 	/* >8 End of initializing the Environment Abstraction Layer (EAL). */
 
+	signal(SIGINT, signal_handler);
+	signal(SIGTERM, signal_handler);
+
 	argc -= ret;
 	argv += ret;
 
-- 
2.53.0

