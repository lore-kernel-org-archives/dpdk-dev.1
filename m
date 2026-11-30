Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE74606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ARSwp3U/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A8B2340A75;
	Mon, 30 Nov 2026 01:28:10 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 22FDC4067A
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:07 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2efe591a1f6so31170665ad.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998485;
 x=1796603285; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/zdn2k76PIEt0DLf+d63aIyWha7ppZKg6JqRARmfntY=;
 b=ARSwp3U/lKKil0lC0ft770rqQ1NsbPrYNLpLuJcat+JVwIw3/6KF8uWPB43wZkcTtL
 cPwWP3qsk7crVPWoiC+pAadigLwIc+KdSeCJ3r6kKJ7zOZ9xCSjjTfn5oQGwYa0mSH+q
 ykamX799RjeUxlfPHXu+9tg6WA7EGBspiBbMjvXjFoeIJXMDc77BGhHRNBXlY8twfg6Y
 fab3Q65CTIQrXRB2rE72eho8yY3H1TtaJyONLQ/TkrTqEem6by4fsobDmCYON5yIp5TW
 JUH2FQinr/3x7ocpwiJ3cnWJomt/3rl9uzCHpDoNPNeCjRXdA9gCI1C3WXaW7UtONKkI
 QOTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998485; x=1796603285;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/zdn2k76PIEt0DLf+d63aIyWha7ppZKg6JqRARmfntY=;
 b=vlmqPRbZdwbwpSRld7gg/4rjBpTIDsUtBLmkOlkgEePqdVPiJeAKaPAVGHh8i9Fv1F
 EpRpQycfLUmm+1NXf9RzKqVX4LSRoH5E63zSaSASSA2QIKSpMO0XyYeERxhA7cAZHL0O
 wtlsiLxG3fNccQ6oHDX8obfmOJocBXsXhijkPdm21yxgU5F3kXlnTFV9yP04iOEJtYxm
 JD+yb8vCp5/Vv50RucnpChPQIHunAhg/Tzz8DFwCNpO330BD3EaHtY4dE6MXIKAFnfO8
 aDJ58KQMWEHZvPKl2XKB2g0tRW+NrxLwq6lWpgQliO2w9qQnhoobDVgIPj6RBs6KAfGz
 yOtQ==
X-Gm-Message-State: APuU4Z8jNMTmjOUu6NlPYE7TLpn4khnG7+f0yJ3BPxPnU+hpVnBryxzK
 1/8So4b7Mk0pUMDlmzXYyCBVobiMOgouokB1eRDTiOBofj5BWXfUZbYWCvLaZbwLvIwo3vSBmDA
 oCyngG5M=
X-Gm-Gg: AZFdTZegN5OW6AOzTI68A6lvOnD3fpCB99c0n5s7vtFoYHaNvE0CCbXGmaxs1YNxygS
 iPRG8g6nZtER7DZGyef0xUScB3WPHit2v8XFkNkwvVdG0XW1oIupnZBA92c6yLy7RyLLaSFQRUn
 c9UW/Lg75xLfEE2fkOEYE4j7Z+VHfsXcoI5W49TWu1IXjZ00txeynlKcNAm3XIZO3IguPVrEsrK
 f/dtmIlEQ5YyngQ8366D/+MVm+bYvQYyWUQOFDpAFHotgP5dksZHMFC5IfqIWZpWPxGAujWjL0w
 drjf2hcHWMIPn0JQ1QLQEzangpY47kYiFs5ZA+wBoUHBjM1oyaCnAvhDwUMMLP7Zk/THQPrq27K
 NsE3d5G42NoBseL7jqsC55Op/mSoLPbk/RZwI593lGpNKsK11a5K+VJD/634wfUNtuqqMKdyn8n
 KiTmxMf5AB2n/1c49wBZNRDWKPTKQWFTEfRqAjxWGz0HollosBUNj3WAyVIjWO8qHndoiiD0LZr
 FwSstkz20sVu+occVt2z6LaGKQrwl3DO5SIPoJBN488peb5RZGinSVvijTNjbEJkh2KHwG6E0Xa
 vXDcggCha+ogZBWSjLLEtPGorPjFSmrWTZTwKLb/HSDmfkDauzcp+UcKCU8FWxoLEo/L
X-Received: by 2002:a17:90b:3cc7:b0:3b1:8300:f48e with SMTP id
 98e67ed59e1d1-3b41c9715a7mr33277365a91.49.1795998485516; 
 Sun, 29 Nov 2026 16:28:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>,
 John McNamara <john.mcnamara@intel.com>
Subject: [PATCH 09/37] examples/skeleton: handle SIGINT and SIGTERM
Date: Sun, 29 Nov 2026 16:26:54 -0800
Message-ID: <20261130002752.2342213-10-stephen@networkplumber.org>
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

