Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC910606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DJhs3CG5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B5A7840659;
	Tue,  1 Dec 2026 23:43:06 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id E2A77402E3
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:43:04 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdb2dfcca94so5321846a12.1
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796164983;
 x=1796769783; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gO4/VIaa3P2Uy67+iiRdoJuee+gozqIzvOQ3MxfbzIM=;
 b=DJhs3CG5nZJUWZweGR8lw9e/KK6v5VAk1iw2InnX6kIxDR29VIhsgo4E1kz69MERFT
 g+8AWmDL9P9PTdM4r5ni/ZzA8WhcJAjhNMltc5uVzuI2uptnrNui9G9WovEmjEYFzY3p
 Lyj0treHpvIkqnRLY/buR5AslZipd9KiVuNVTfRN9redDwJaQkTLh/HmrVCzPjPGSXaQ
 kCd+pSmsCLF3iWdmKeRThVp3KGWHLLIIpfUCwLtgSxUctLb8xI0SXzv9tNEMnvjhgW3J
 St3eBR3Xo/P1oZOM+MfPqiQdVOHWxijPD2N2/clsFVDS0BXM5dAkXMNjh0NaNxe+RQmz
 zfhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164983; x=1796769783;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gO4/VIaa3P2Uy67+iiRdoJuee+gozqIzvOQ3MxfbzIM=;
 b=n2Vxc1ne/BDhRm/nxNqmqdc6r5tSWoyDdaWNLApPPipOTXYuZAIottzRp133ZMabqg
 70O/Fjjo/A36wtpka8hWwBw/P9TCpdeIuVn2yhwZZ5VSupgOokxybekh3TVRDZKjUJZv
 YK1htCQfeYzyfuGDlCxpDiyfoeabBxAwSllk96PaI+2bNctKlgXiXD2s2OJbCrb5B0iq
 jVCf8nCmvfzktt6OJkjyGnSJGoAKZdDKLXGqSNpNN1eYsGQzBKBVXkdd21J2opwUcF2n
 9Xi11RWWKh8WSjRD00EJ7/nrYcnjMuyh4Fal1BymzNZkhsgGAnKMvgejKUCmnSR7849d
 ShSQ==
X-Gm-Message-State: APuU4Z/tzf/fWaQLDiaWCdVQiofBqMAy/9EaNKPPumRfLJcIniIHn9NK
 7jURc4ZJh3uEwArMVPTidBv3tgBRVS4BnCNhFCal5hYWnt5N512CFe6efrs7oEwH6LlECOJapU9
 kMAx3
X-Gm-Gg: AZFdTZd5dUYL/WKZG74zaKLhdlK9qLeV7Z1wzH2Nbu/T+/XYxq0e+tCukR5mUcSTYEF
 u8lzIowD19y3IuP2xDuzsB2z8tTjxZ7FvFX9DqyJmezHBNzsRVheDpvFm+yQni2f2XAxlWzwyV/
 J8TN/UslnC+i/uIIxHyMljQKgdBP2xqebAeKy8fiq5VKDd2/8B4EvDKCXRtGqeRmB9vNCsVZMsA
 FdcJviZ4czQtJMbu/B3jI2GIHHQSyPyytzHH6I/MqDyRkq4SSvK1JoUsksD/4EohfPPJ12UFPY/
 ablRLLYSuGJ3MsHPksaNKjRvwoZXDsy5vsr64iz4pFf2a0QPcbDO4uoh1H5n4+SWbCcUXwTpRyi
 DvhGjT5l234woDfsI690PkXCREY4J6QD7kyDUTIjKKj9wKQqCq5xH0lo/Bk6Un8fUali7BbEs/j
 0OG8RBHUob8nFkpU2CSiCzIeIrj2r2yEN3GI8DdT9U4uWUOaj0L08MpeQiwyMRW5gdvGxf+EWGY
 KD1pJ6iNS9VmnE6S05gajkkeTpGtaZT3SYNY1eu5Op5F98Sw+PCrlx8Gq4mCeWW/Q/ZQ6BgOfTr
 09ee5PH9KqMpFQ8nXWyt3utICYy9GmZAXhCwSuKqsbi0uDcZhSY/RFWJk29XY4T+D0zU
X-Received: by 2002:a17:90a:d2cf:b0:3b4:12a9:2dc with SMTP id
 98e67ed59e1d1-3b41c7abf82mr39940581a91.8.1796164983330; 
 Tue, 01 Dec 2026 14:43:03 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfebdbasm20739684a12.13.2026.12.01.14.43.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:43:03 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 3/7] eal: add function to convert TSC to epoch time
Date: Tue,  1 Dec 2026 14:41:36 -0800
Message-ID: <20261201224258.1962108-4-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201224258.1962108-1-stephen@networkplumber.org>
References: <20261201224258.1962108-1-stephen@networkplumber.org>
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

The pcapng library converts the TSC into nanoseconds since 1/1/1970,
because that is what the pcapng file format records. Nothing about
that conversion is specific to packet capture: it needs the TSC
frequency and a reference point relating the TSC to the wall clock,
both of which EAL already has or can take at init.

Record the TSC alongside a CLOCK_REALTIME reading while the TSC
frequency is being determined, and add rte_tsc_to_ns() to convert any
TSC value using that reference point. The seconds are computed before
the remainder is scaled, so the multiply by NS_PER_S cannot overflow.
A test converts values up to ten days out, where scaling the whole
cycle count would wrap.

The reference point is taken per process rather than shared through the
memory config, so a secondary process may differ from the primary by
the sampling error.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/test_cycles.c                 | 34 +++++++++++++++
 doc/api/doxy-api-index.md              |  1 +
 doc/guides/rel_notes/release_27_03.rst |  6 +++
 lib/eal/common/eal_common_timer.c      | 59 ++++++++++++++++++++++++++
 lib/eal/include/rte_time.h             | 34 +++++++++++++++
 5 files changed, 134 insertions(+)

diff --git a/app/test/test_cycles.c b/app/test/test_cycles.c
index 68a31ac450..84ecd09fdb 100644
--- a/app/test/test_cycles.c
+++ b/app/test/test_cycles.c
@@ -2,11 +2,13 @@
  * Copyright(c) 2010-2014 Intel Corporation
  */
 
+#include <inttypes.h>
 #include <stdio.h>
 #include <stdint.h>
 
 #include <rte_common.h>
 #include <rte_cycles.h>
+#include <rte_time.h>
 
 #include "test.h"
 
@@ -54,3 +56,35 @@ test_user_delay_us(void)
 }
 
 REGISTER_FAST_TEST(user_delay_us, NOHUGE_OK, ASAN_OK, test_user_delay_us);
+
+/*
+ * Scaling a cycle count by NS_PER_S overflows past a few seconds worth
+ * of cycles, so check that converting a TSC value well into the future
+ * still advances by the expected amount.
+ */
+static int
+test_tsc_to_ns(void)
+{
+	static const unsigned int offsets[] = { 1, 8, 3600, 10 * 86400 };
+	uint64_t hz = rte_get_tsc_hz();
+	uint64_t tsc = rte_get_tsc_cycles();
+	uint64_t base = rte_tsc_to_ns(tsc);
+	unsigned int i;
+
+	TEST_ASSERT(hz != 0, "TSC frequency is zero");
+
+	for (i = 0; i < RTE_DIM(offsets); i++) {
+		uint64_t want = (uint64_t)offsets[i] * NS_PER_S;
+		uint64_t got = rte_tsc_to_ns(tsc +
+				(uint64_t)offsets[i] * hz) - base;
+
+		/* Allow a nanosecond either way for the division. */
+		TEST_ASSERT(got + 1 >= want && got <= want + 1,
+			    "+%u s: got %"PRIu64" want %"PRIu64,
+			    offsets[i], got, want);
+	}
+
+	return 0;
+}
+
+REGISTER_FAST_TEST(tsc_to_ns_autotest, NOHUGE_OK, ASAN_OK, test_tsc_to_ns);
diff --git a/doc/api/doxy-api-index.md b/doc/api/doxy-api-index.md
index 974f2d48ab..62d5db1b3b 100644
--- a/doc/api/doxy-api-index.md
+++ b/doc/api/doxy-api-index.md
@@ -81,6 +81,7 @@ The public API headers are grouped by topics:
 
 - **timers**:
   [cycles](@ref rte_cycles.h),
+  [time](@ref rte_time.h),
   [timer](@ref rte_timer.h),
   [alarm](@ref rte_alarm.h)
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..63bb5ad42d 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,12 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added API to convert TSC to epoch time.**
+
+  Added the experimental ``rte_tsc_to_ns()`` function in ``rte_time.h``
+  to convert a TSC value into nanoseconds since 1/1/1970,
+  using a reference point recorded during EAL initialization.
+
 
 Removed Items
 -------------
diff --git a/lib/eal/common/eal_common_timer.c b/lib/eal/common/eal_common_timer.c
index 67ede70c62..e1871189ea 100644
--- a/lib/eal/common/eal_common_timer.c
+++ b/lib/eal/common/eal_common_timer.c
@@ -8,8 +8,10 @@
 #include <rte_common.h>
 #include <rte_log.h>
 #include <rte_cycles.h>
+#include <rte_os_shim.h>
 #include <rte_pause.h>
 #include <rte_eal.h>
+#include <rte_time.h>
 
 #include <eal_export.h>
 #include "eal_private.h"
@@ -18,6 +20,10 @@
 /* The frequency of the RDTSC timer resolution */
 static uint64_t eal_tsc_resolution_hz;
 
+/* Reference point relating the TSC to the wall clock, taken at init */
+static uint64_t eal_tsc_base;
+static uint64_t eal_epoch_ns;
+
 /* Pointer to user delay function */
 RTE_EXPORT_SYMBOL(rte_delay_us)
 void (*rte_delay_us)(unsigned int) = NULL;
@@ -39,6 +45,36 @@ rte_get_tsc_hz(void)
 	return eal_tsc_resolution_hz;
 }
 
+/*
+ * Convert a count of cycles to nanoseconds.
+ *
+ * Compute the whole seconds first, so that the remainder is always
+ * less than the frequency and scaling it by NS_PER_S cannot overflow.
+ */
+static uint64_t
+cycles_to_ns(uint64_t cycles)
+{
+	uint64_t secs = cycles / eal_tsc_resolution_hz;
+	uint64_t rem = cycles % eal_tsc_resolution_hz;
+
+	return secs * NS_PER_S + (rem * NS_PER_S) / eal_tsc_resolution_hz;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_tsc_to_ns, 27.03)
+uint64_t
+rte_tsc_to_ns(uint64_t tsc)
+{
+	/*
+	 * A caller may convert a TSC value sampled before the reference
+	 * point was taken, so handle both directions on an unsigned
+	 * magnitude.
+	 */
+	if (unlikely(tsc < eal_tsc_base))
+		return eal_epoch_ns - cycles_to_ns(eal_tsc_base - tsc);
+
+	return eal_epoch_ns + cycles_to_ns(tsc - eal_tsc_base);
+}
+
 static uint64_t
 estimate_tsc_freq(void)
 {
@@ -52,6 +88,27 @@ estimate_tsc_freq(void)
 	return RTE_ALIGN_MUL_NEAR(rte_rdtsc() - start, CYC_PER_10MHZ);
 }
 
+/*
+ * Record the TSC value matching a wall clock reading, so that any TSC
+ * value can later be expressed as nanoseconds since the Unix epoch.
+ * Read the TSC either side of the clock to halve the sampling error.
+ */
+static void
+init_tsc_base(void)
+{
+	struct timespec ts;
+	uint64_t cycles;
+
+	cycles = rte_get_tsc_cycles();
+	if (clock_gettime(CLOCK_REALTIME, &ts) < 0) {
+		EAL_LOG(WARNING, "Could not read wall clock,"
+			" TSC to epoch conversion unavailable");
+		return;
+	}
+	eal_tsc_base = (cycles + rte_get_tsc_cycles()) / 2;
+	eal_epoch_ns = rte_timespec_to_ns(&ts);
+}
+
 int
 init_tsc_freq(void)
 {
@@ -71,6 +128,7 @@ init_tsc_freq(void)
 		}
 
 		eal_tsc_resolution_hz = mcfg->tsc_hz;
+		init_tsc_base();
 		return 0;
 	}
 
@@ -87,6 +145,7 @@ init_tsc_freq(void)
 	EAL_LOG(DEBUG, "TSC frequency is ~%" PRIu64 " KHz", freq / 1000);
 	eal_tsc_resolution_hz = freq;
 	mcfg->tsc_hz = freq;
+	init_tsc_base();
 	return 0;
 }
 
diff --git a/lib/eal/include/rte_time.h b/lib/eal/include/rte_time.h
index c5c3a233e4..3122e062ab 100644
--- a/lib/eal/include/rte_time.h
+++ b/lib/eal/include/rte_time.h
@@ -5,9 +5,17 @@
 #ifndef _RTE_TIME_H_
 #define _RTE_TIME_H_
 
+/**
+ * @file
+ *
+ * Time and cycle counter conversion.
+ */
+
 #include <stdint.h>
 #include <time.h>
 
+#include <rte_compat.h>
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -102,6 +110,32 @@ rte_ns_to_timespec(uint64_t nsec)
 	return ts;
 }
 
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Convert a TSC value into nanoseconds since the Unix epoch.
+ *
+ * EAL records the TSC alongside a CLOCK_REALTIME reading during
+ * initialization, and this converts using that reference point and the
+ * TSC frequency.  Values sampled before initialization are also handled,
+ * and the result tracks the wall clock as it was at init: later changes
+ * to the system time are not reflected.
+ *
+ * Each process takes its own reference point, so values converted in a
+ * secondary process may differ from the primary by the sampling error.
+ *
+ * Must be called after rte_eal_init(), which fails if the TSC frequency
+ * cannot be determined.
+ *
+ * @param tsc
+ *   A value read from rte_get_tsc_cycles() or rte_rdtsc().
+ * @return
+ *   Nanoseconds since 1/1/1970.
+ */
+__rte_experimental
+uint64_t rte_tsc_to_ns(uint64_t tsc);
+
 #ifdef __cplusplus
 }
 #endif
-- 
2.53.0

