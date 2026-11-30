Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AE2606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TOENn7Ud
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3A07C40A87;
	Mon, 30 Nov 2026 01:28:12 +0100 (CET)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 43F0B40A6B
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:09 +0100 (CET)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-cdadf7e248aso4322954a12.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998488;
 x=1796603288; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tbNcaFv4PQnltG6qP4yYdbfIjcxHOEelfHvsyyWTbgU=;
 b=TOENn7Udf/26TKOHfD/jT5bMT5puvZu61ZCt3SX7ftfEEasEC2VBswLUGQ4c3cjwBw
 7w14gbJw0q1pk/lXGC40gXCN4qBcOSnvQ3CKre3w+RZWcne/PVNA573qQnFhjIBKNwF0
 b/uYr5Mj2jHNCi7gMEY1OdORlgOKafmmKswDW2fqAfCSy2GyiwmKlQW91teP9LWt8xZK
 F5tPtZ6Iyax5ZEoXHaQMZqQ2sOCV5hLtXNlF402dBOxK3I6WQaeiouHNXeLu1i8COHB+
 bRAmn1wtAiRJR6vutFxMd/Bk9rEoP1yEhK7KJI3QBY0kamc66/kvs0/RXBxWpmUExhNg
 uNpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998488; x=1796603288;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tbNcaFv4PQnltG6qP4yYdbfIjcxHOEelfHvsyyWTbgU=;
 b=TwKTw/lc+rR50lWMVpR2n/+9L7dpFZVKN8RdaXks7OMsnew5oMds2rI1jWcIBEFUpx
 UqLm//cX4eT5sKsVQGJXqakzpKQgIG2ou/e3Mrk1IrD4Eq3VoJjOnJYwipo0qWV6U/Tj
 FtgfViOti+02HswrTq2+CyY8WN/VsOLdT1bDR8ZPpJXghKUp0NWIe+fAAZ16jpt5Diu0
 GIKaEwyZZKy2Nn0UfH+88za03reazqeaF3p80kN9s0SchbU71yyGL/bE6ezS+Vqdiij4
 eJPtzggXDz83PkuQGOZi5eEKN4Q6zb7m88CATFmGyHNmi43BsJsYzpgZIvq/RmVce/RD
 mPqg==
X-Gm-Message-State: APuU4Z+8btiSm2Iy6t1INyUALChokT3ZoLWTKSTerww7Ru8BkAKxhimD
 JOFq6+Z+LMCOJzw4v9KEP29GXtihKhUeNPwYLcCXkgGufMpltJ/RUlHE1oboS3hqhQfjDlCQpdi
 eOCsb794=
X-Gm-Gg: AZFdTZewUOdmx+dXtLoWefwnp115MsM3qKpNuqvaKFx0nwsDwN5UYQcDc/tObqKjeOr
 HWERDg2F3ANtkW867wo4VJ07F5RT2sdSuXerMSbI3+S3xaBREssfNopXfxWwq6auKlzOONzZhiL
 pHT7eErUJK5+YGQu/UbCCuuKsAXWdHI4zGAHLT2fRTYf2ilYdNQF4EK6vAY1obVo4ESWGNr05vC
 1fYKvWUn1YnKDQRKDfGHU65lmzpxuNF2skjVMeeRZIynuVKP7gh2Y6/hbNJvWg7DcoQ7xQtP5nO
 5sgabF4WJw9g3f+H6/beySq+VQ4FcygK7FKBAErW4chlAW0ZrZx4zny3V8M5iaEZ7hqbXlD2qMW
 2y8ZCKK7nejH+rr/NIkZthPRR43uRdkv+6n0OgKVqnfabj+Sx52av/+4hxt03gBWV/BhH/SqKpY
 9kggEExQJWNBag29MD82/HbDoDD1W90ko/a4AolPOemxv3G7dU/ddLAAt3Ff4gl6MCPjbdxT/3v
 +om86YVe59aYN5TItjH0e8x0nRZJvpR3ZLL9LBktvHg3SYQaYGHugsQTKNlLOMjKMObgHAfUcPQ
 biN3kFW0dezEtRSnFWb8MB5sHpeARl2gI4xXGLEi6xa+20AZuaBNvMv7NUOZleYicaF00DAf7jE
 ziYjWeLZxoPsDPg==
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id
 98e67ed59e1d1-3b41c8ff729mr32174779a91.14.1795998487704; 
 Sun, 29 Nov 2026 16:28:07 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:06 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 11/37] examples/service_cores: handle SIGINT and SIGTERM
Date: Sun, 29 Nov 2026 16:26:56 -0800
Message-ID: <20261130002752.2342213-12-stephen@networkplumber.org>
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

The profile display loop in main() never terminates, so the
rte_eal_cleanup() and return after it are unreachable. Clang
reports this with -Wunreachable-code.

Add a signal handler setting force_quit, as done by l2fwd and
others, and test it in the loop so that cleanup runs on exit.

Change the main loop to use sleep() which is interruptible
rather than rte_delay_us_sleep() which retries on EINTR.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 examples/service_cores/main.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/examples/service_cores/main.c b/examples/service_cores/main.c
index 9f52082254..2c7a3f7488 100644
--- a/examples/service_cores/main.c
+++ b/examples/service_cores/main.c
@@ -2,6 +2,8 @@
  * Copyright(c) 2017 Intel Corporation
  */
 
+#include <signal.h>
+#include <stdbool.h>
 #include <unistd.h>
 #include <stdio.h>
 #include <string.h>
@@ -163,6 +165,15 @@ apply_profile(int profile_id)
 	}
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
 int
 main(int argc, char **argv)
 {
@@ -172,6 +183,9 @@ main(int argc, char **argv)
 	if (ret < 0)
 		rte_panic("Cannot init EAL\n");
 
+	signal(SIGINT, signal_handler);
+	signal(SIGTERM, signal_handler);
+
 	uint32_t i;
 	for (i = 0; i < NUM_SERVICES; i++) {
 		services[i].callback_userdata = 0;
@@ -203,7 +217,7 @@ main(int argc, char **argv)
 	}
 
 	i = 0;
-	while (1) {
+	while (!force_quit) {
 		const char clr[] = { 27, '[', '2', 'J', '\0' };
 		const char topLeft[] = { 27, '[', '1', ';', '1', 'H', '\0' };
 		printf("%s%s", clr, topLeft);
@@ -211,10 +225,13 @@ main(int argc, char **argv)
 		apply_profile(i);
 		printf("\n==> Profile: %s\n\n", profiles[i].name);
 
-		rte_delay_us_sleep(1 * US_PER_S);
+		/* sleep() returns the time left if interrupted by a signal */
+		if (sleep(1) != 0)
+			break;
 		rte_service_dump(stdout, UINT32_MAX);
 
-		rte_delay_us_sleep(5 * US_PER_S);
+		if (sleep(5) != 0)
+			break;
 		rte_service_dump(stdout, UINT32_MAX);
 
 		i++;
-- 
2.53.0

