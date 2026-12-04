Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878BB606A32C
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 19:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lNbTW7Lu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6B60040DDD;
	Fri,  4 Dec 2026 20:50:04 +0100 (CET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 6D04D40DD0
 for <dev@dpdk.org>; Fri,  4 Dec 2026 20:50:03 +0100 (CET)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f045b921caso9635355ad.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 11:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796413802;
 x=1797018602; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1crJNLfjlZQWINJiX6c72WTFq4kfQvGsw5grbajKOVs=;
 b=lNbTW7LuzMqN1EkvCcko22OXsaQ1YZiZbOTdmKw3sC0La5y8t65IS1GkqiKJoIBq0U
 eX9acYyl9ffOvwmGREStKCGvj7SJHFH6ycywTP5c+L+2bcjtPudJxu0TkvPQFDCTEWSU
 x3+3pezGsTvoriRQgCWPzlfdMXawH0Mx/Bf6BUGvSvnypp1AYbNM4A/os9AJoUljJbTf
 GIL4UZhO+XJu+bfyBnU+wB8x3HfFpG0WE4gIwk7YJTD7c9ndXOgXpxPrgqhpCrLt8GXk
 raZ9LY+gi0lhPm4oKsU3h+8tBEpkJ7WN294zCAJO4Oj50bDoFxSuewucVKHjfK0xGLns
 1bJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796413802; x=1797018602;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1crJNLfjlZQWINJiX6c72WTFq4kfQvGsw5grbajKOVs=;
 b=sEBJvqSfQRC9cbcSx6GCNdQTTlLwDpo7IKIuQjmk/ixzhvEEJUMrG1/Ez1Feq6kpES
 EDzTC7RRObm679gYw3BHJmKD91Ak/BBlPHXfiqPANWRz2eOa/b9rntI1jWLwdlOvMSB2
 isFSU+iWGwFxK708U4U37RsvS+OGNuzdfX2JdEbA9F25V+89k4nQ4PYFkee3oAz+nsRf
 7VDm8kWl4h+l/GdUCrzKVlYVX93XSmU4g8RFBBB2CKs0taJeMK17d07qlpaM7UJf4KTE
 ouLlZcCAAEKpVnT/Uw0gDKfjQSzb6mF1bJew6coBg+SGExfpAIG9W04gYOKIG/TdDyco
 ZijA==
X-Gm-Message-State: AB4q+uESkKHl8V0HBu9rxEZaPTxgfu+7bvLAa2KFdNJH7V8d4NLlHywv
 qDEcfl10jaqh2ZFrFvBrnP3hfcXjoTxXEpXIXZ5vOt0PzUhGn9jijgvx7jWPTB3pODqGCFPR6VX
 k6FYE9jg=
X-Gm-Gg: AZFdTZepiZKItrAlEaZYic+rtMyQ++IJdms5ibZvyagz33Rk6n2XhgZbswdZWvWnE06
 YsqOyXoFrBlSp7DeNrgwFEz1NilvcY9+K+R2X70Q1Fe0vQhSZAJyDHk46iAxVG1c1XxegyFgq+m
 LOrFSW4ubFxu4tPin5RhliYAACvj0lLg1I/rsHKLFOp5VHxr09/qD1NEqQMYYQDS0ZZROtNVxYM
 psx+eTmRZmnAZydojaO1yhGkul7VLanjpuD8LEtQd7HRCNEeEHj3RmKcib8XG1U0Jpffmz2sBpG
 3I82Q2c3h+N/5SSmFlDLV4DA6gXGdTSC55evW8jcNHIOCPFXMNCppWdpC4kxxECiEUyn3cme9hb
 DUT4Kak3DCYdwVvOTGedZDdyWBhBIBFkT3Fbp6W20SZy6R7UnP+ZiJwqVG/Ge2KN3B6/SV+Jdwu
 kxxkcJRW0oixlQPqF8DNCEDxOduR5iNW50CbOuYVM7KPMNCgiNhqBB3fqHlQZbq0elJk1EHJhHZ
 AORgGtyz03T99ogT3lVnFZ75kJDTBikr/A2hpuH2VCJ2UUA4qKuGuDHqJcO+Oh2MBAlScfLg+OE
 iKu4M9X08PQ/r5TehXTIHcGo1azxLLmEVPO04CuZlP8qhw7nDA9V9isAg89rzs1eIIjZZg==
X-Received: by 2002:a17:903:2f83:b0:2f1:2d37:6e93 with SMTP id
 d9443c01a7336-2f1ba1bf696mr31836235ad.45.1796413801673; 
 Fri, 04 Dec 2026 11:50:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c186sm17627455ad.31.2026.12.04.11.50.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 11:50:01 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Aman Singh <aman.deep.singh@intel.com>
Subject: [PATCH v2 3/3] app/testpmd: add option to limit run time
Date: Fri,  4 Dec 2026 11:43:59 -0800
Message-ID: <20261204194956.803171-4-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204194956.803171-1-stephen@networkplumber.org>
References: <20261017194856.2950241-1-stephen@networkplumber.org>
 <20261204194956.803171-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When benchmarking it is useful to be able to run testpmd for
a fixed amount of time.  In non-interactive mode testpmd runs
until a signal arrives or something is read from stdin.

Add --run-time=N to stop forwarding and exit after N seconds,
printing the final statistics as on a normal exit.
The stats period loop is folded into the same wait.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test-pmd/parameters.c              | 18 +++++++++
 app/test-pmd/testpmd.c                 | 51 ++++++++++++++++----------
 app/test-pmd/testpmd.h                 |  1 +
 doc/guides/rel_notes/release_27_03.rst |  4 ++
 doc/guides/testpmd_app_ug/run_app.rst  |  6 +++
 5 files changed, 60 insertions(+), 20 deletions(-)

diff --git a/app/test-pmd/parameters.c b/app/test-pmd/parameters.c
index 34c9ce16b7..db94a477ed 100644
--- a/app/test-pmd/parameters.c
+++ b/app/test-pmd/parameters.c
@@ -61,6 +61,8 @@ enum {
 	TESTPMD_OPT_TX_FIRST_NUM,
 #define TESTPMD_OPT_STATS_PERIOD "stats-period"
 	TESTPMD_OPT_STATS_PERIOD_NUM,
+#define TESTPMD_OPT_RUN_TIME "run-time"
+	TESTPMD_OPT_RUN_TIME_NUM,
 #define TESTPMD_OPT_DISPLAY_XSTATS "display-xstats"
 	TESTPMD_OPT_DISPLAY_XSTATS_NUM,
 #define TESTPMD_OPT_NB_CORES "nb-cores"
@@ -282,6 +284,7 @@ static const struct option long_options[] = {
 	REQUIRED_ARG(TESTPMD_OPT_ETH_PEER),
 	NO_ARG(TESTPMD_OPT_TX_FIRST),
 	REQUIRED_ARG(TESTPMD_OPT_STATS_PERIOD),
+	REQUIRED_ARG(TESTPMD_OPT_RUN_TIME),
 	REQUIRED_ARG(TESTPMD_OPT_DISPLAY_XSTATS),
 	REQUIRED_ARG(TESTPMD_OPT_NB_CORES),
 	REQUIRED_ARG(TESTPMD_OPT_NB_PORTS),
@@ -408,6 +411,8 @@ usage(char* progname)
 	       "(only if interactive is disabled).\n");
 	printf("  --stats-period=PERIOD: statistics will be shown "
 	       "every PERIOD seconds (only if interactive is disabled).\n");
+	printf("  --run-time=N: stop forwarding and exit after N seconds "
+	       "(only if interactive is disabled).\n");
 	printf("  --display-xstats xstat_name1[,...]: comma-separated list of "
 	       "extended statistics to show. Used with --stats-period "
 	       "specified or interactive commands that show Rx/Tx statistics "
@@ -1000,6 +1005,19 @@ launch_args_parse(int argc, char** argv)
 				"packets first\n");
 			tx_first = 1;
 			break;
+		case TESTPMD_OPT_RUN_TIME_NUM: {
+			char *end = NULL;
+			unsigned long secs;
+
+			errno = 0;
+			secs = strtoul(optarg, &end, 10);
+			if (optarg[0] == '\0' || *end != '\0' || errno != 0 ||
+					secs == 0 || secs > INT32_MAX)
+				rte_exit(EXIT_FAILURE, "Invalid run-time value\n");
+
+			run_time = secs;
+			break;
+		}
 		case TESTPMD_OPT_STATS_PERIOD_NUM: {
 			char *end = NULL;
 
diff --git a/app/test-pmd/testpmd.c b/app/test-pmd/testpmd.c
index e1766eec72..ac0936796e 100644
--- a/app/test-pmd/testpmd.c
+++ b/app/test-pmd/testpmd.c
@@ -242,6 +242,7 @@ uint16_t mbuf_data_size[MAX_SEGS_BUFFER_SPLIT] = {
 uint32_t param_total_num_mbufs = 0;  /**< number of mbufs in all pools - if
                                       * specified on command-line. */
 uint16_t stats_period; /**< Period to show statistics (disabled by default) */
+uint32_t run_time; /**< Seconds to forward before exit (0 = no limit) */
 
 /** Extended statistics to show. */
 struct rte_eth_xstat_name *xstats_display;
@@ -4556,6 +4557,31 @@ disable_primary_monitor(void)
 }
 #endif
 
+/*
+ * Non-interactive wait: print stats every stats_period seconds
+ * and stop after run_time seconds, or on signal.
+ *
+ * Sleep in one second steps so that a signal is noticed promptly;
+ * sleep() returns early when interrupted, rte_delay_us_sleep() does not.
+ */
+static void
+forward_wait(void)
+{
+	unsigned int elapsed, next_stats = 0;
+
+	for (elapsed = 0; f_quit == 0; elapsed++) {
+		if (run_time != 0 && elapsed >= run_time)
+			break;
+
+		if (stats_period != 0 && elapsed >= next_stats) {
+			print_stats();
+			next_stats = elapsed + stats_period;
+		}
+
+		sleep(1);
+	}
+}
+
 int
 main(int argc, char** argv)
 {
@@ -4650,6 +4676,9 @@ main(int argc, char** argv)
 		rte_exit(EXIT_FAILURE, "--tx-first cannot be used on "
 				"interactive mode.\n");
 
+	if (run_time && interactive)
+		rte_exit(EXIT_FAILURE, "--run-time cannot be used on interactive mode.\n");
+
 	if (tx_first && lsc_interrupt) {
 		fprintf(stderr,
 			"Warning: lsc_interrupt needs to be off when using tx_first. Disabling.\n");
@@ -4755,26 +4784,8 @@ main(int argc, char** argv)
 	} else {
 		printf("No commandline core given, start packet forwarding\n");
 		start_packet_forwarding(tx_first);
-		if (stats_period != 0) {
-			uint64_t prev_time = 0, cur_time, diff_time = 0;
-			uint64_t timer_period;
-
-			/* Convert to number of cycles */
-			timer_period = stats_period * rte_get_timer_hz();
-
-			while (f_quit == 0) {
-				cur_time = rte_get_timer_cycles();
-				diff_time += cur_time - prev_time;
-
-				if (diff_time >= timer_period) {
-					print_stats();
-					/* Reset the timer */
-					diff_time = 0;
-				}
-				/* Sleep to avoid unnecessary checks */
-				prev_time = cur_time;
-				rte_delay_us_sleep(US_PER_S);
-			}
+		if (stats_period != 0 || run_time != 0) {
+			forward_wait();
 		} else {
 			char c;
 
diff --git a/app/test-pmd/testpmd.h b/app/test-pmd/testpmd.h
index 6d4c3e8f84..3c9c78a59c 100644
--- a/app/test-pmd/testpmd.h
+++ b/app/test-pmd/testpmd.h
@@ -625,6 +625,7 @@ extern uint16_t mbuf_data_size[MAX_SEGS_BUFFER_SPLIT];
 extern uint32_t param_total_num_mbufs;
 
 extern uint16_t stats_period;
+extern uint32_t run_time;
 
 extern struct rte_eth_xstat_name *xstats_display;
 extern unsigned int xstats_display_num;
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index bd772f3c03..f7893606c2 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -60,6 +60,10 @@ New Features
   Added an option ``flow-ctrl none|rx|tx|full`` to configure Ethernet link
   flow control.
 
+* **Added forwarding duration option to testpmd.**
+
+  Added an option ``run-time N`` to stop forwarding after N seconds.
+
 
 Removed Items
 -------------
diff --git a/doc/guides/testpmd_app_ug/run_app.rst b/doc/guides/testpmd_app_ug/run_app.rst
index 83a0482078..722c208ae0 100644
--- a/doc/guides/testpmd_app_ug/run_app.rst
+++ b/doc/guides/testpmd_app_ug/run_app.rst
@@ -64,6 +64,12 @@ The command line options are:
     Display statistics every PERIOD seconds, if interactive mode is disabled.
     The default value is 0, which means that the statistics will not be displayed.
 
+*   ``--run-time N``
+
+    Stop forwarding and exit after N seconds, if interactive mode is disabled.
+    Final statistics are displayed as on a normal exit.
+    By default there is no time limit and testpmd runs until interrupted.
+
 *   ``--display-xstats xstat_name1[,...]``
 
     Display comma-separated list of extended statistics every PERIOD seconds
-- 
2.53.0

