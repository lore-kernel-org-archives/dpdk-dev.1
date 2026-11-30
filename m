Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3712A606A329
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JjWNA5wx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 99C4340A76;
	Mon, 30 Nov 2026 22:52:25 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id A343F402E3
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:15 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso6368324a12.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075534;
 x=1796680334; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tbNcaFv4PQnltG6qP4yYdbfIjcxHOEelfHvsyyWTbgU=;
 b=JjWNA5wxojcgoWGJepT1C2t5FA9sa29tblOblbuNAA7aUzAYLeD7VSli8s1k99Tasr
 fud7Lx8iPlPs8SKcMJJfcS4cSixuHMX+cROfvwVCINehUT6zxf4PTaaDCNFAcfaojjDl
 CZ6Zd0zvuUaLyZSHrCfab+oD97MV+v+rdGdwFKp/X8XQY2hRcpV9badfjrNKfVL58a/t
 aucv07u9sPqnJ2hyo8HCeuyEobbVCVz8GeDRB18Z/y2TGbdbo01hfxrMQ0y3Jb0mhbum
 VeEENN9wtaKt0zFS8x5xpgD+tRTWvoiG7NtOUmFrWWKG+2XaIGb7vazWnEP4O+TJ2tLK
 YGrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075534; x=1796680334;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tbNcaFv4PQnltG6qP4yYdbfIjcxHOEelfHvsyyWTbgU=;
 b=DUycfzNy0763oFGqKLlXyYcF0ONM6CZQtF0ZRcDmOx2RRgS56i2K7ExK9i9bUPr67u
 LRBOM406Sjhgwvv6Zvej4FmFXjR86km/vNkFaBbTQNP4ZRRveb8GyvuT19p7OYpxM04u
 aHkLM6H7tBHV8IKA+PztOvBxL/CPODIJjcb3/uSlmfz3WwZnfW2oB9GRjQb0OKNUNB6E
 Hoyj0h1Z4TV22+2n+/LfENKSUBDXHGDqj0PS1r/4P7BQKI7kxDTUut1w15eSWOkMfGay
 YUEsQhVrImygnmuJOdzM/e3OjJSlW9RS1dy/f0oCRfJqBn13naQXrk+5KJamDuR8s5Dz
 sjhQ==
X-Gm-Message-State: APuU4Z+ExRpQgIz4rlrDh5AHGnunWn2tKTUvnieAjVmyRBttNC1JLSMT
 I8yjeTj5S0789u+cv16uuD01UEZvUzPt0kM5J3C7KuGLS6gdfuUGXtO6TS3OECNkN+OkV9ojoAX
 /4ypfNiU=
X-Gm-Gg: AZFdTZeQ/KxQIqssCNVub0sYNgGdfbiMgmBerxtceKoDqjIHixKIAd9GVc4jVtr4gnp
 +Ud8eT4r5EFz0no0U5YiqBmnmfH5L6HOsVR/wV+NSschT2Vuo1Fe5jsUvljyTRUwO66zSgqHlKe
 cD+34A0Boya0fWlV4HqwZPlWPGsa6X7s3TxN9rXMEpjqA2TAvGlbLaA9ta9p8dNTyEEpxKPvdYW
 jh7SJzEqKN84VhjEXkX3rdTu/xy8sYxVI/ytiFCGcd841do5fsZipotmZ5gKKhVEeDcKtWZe2Ub
 sWWdvddbr7gAiyjELF3LZgqfvYdOzCIreX2INS4j1XCmy39qqjlrn9D6XvG27uEIAU3SczvsznQ
 EXc53lMFho97Y4Xuby2q9Rj67w6HqgZQtwYTY81aaar1pNkcIGJLsw3XOVa+AYkERzZQbmG5+Nk
 xaBRStZofh8DnWOVdjFcHed+/KJ8ufBqvNAq2rCDFsn6d+d5FBYawHIpq3V5bR0n64a3wVUc3hu
 nlUHIqdxtO/hL08yarLQ+gv4zH1dwkcoc97Oc1Id0CBvI9sPdph6hrcqeJtplHvtmWIOVHFVO6p
 rQQMlu2lXt6UgcZJPJrT9OUtws7kDuJE52Qy1rrAf9+Do8O3JRUoRMbu1VzggHS7SuM4
X-Received: by 2002:a05:6a20:2449:b0:3c3:a3f4:5485 with SMTP id
 adf61e73a8af0-401493a6677mr42189014637.6.1796075534147; 
 Mon, 30 Nov 2026 13:52:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 12/38] examples/service_cores: handle SIGINT and SIGTERM
Date: Mon, 30 Nov 2026 13:49:18 -0800
Message-ID: <20261130215203.886245-13-stephen@networkplumber.org>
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

