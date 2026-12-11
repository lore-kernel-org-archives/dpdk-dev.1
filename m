Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5DA606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nugHup95
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4BA9F42E4B;
	Fri, 11 Dec 2026 19:48:51 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 448E942E24
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:45 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e9316550d7so84557b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014924;
 x=1797619724; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uJNwyLKINn/D6Q4Xru+5loUiPPRqYNDBmeeMg2BNJps=;
 b=nugHup95UU9jjwXQkQi1vWAOhadQPtW0Wfg5k7GZ95u83FJkAf+MEYZZYp1CA8nXqs
 +FFY8J8Fd2u/ZIupZyq2J0IEO9RKyRw5L1UjkHpzRP1PJdsdJplDNsAfC6TjlqtKMlO9
 94mQFOSQoAHieUWTUcnLyx+jIKAnbB2wYQcjUN9GT3TZko3xkyVNQLzhtCx4aJYObWfk
 JuS/i5Tb9EqS+k7hno9lUcR3UsVP87/GAtJrV3EGHQwN4Z+xIBlbMnpTccXUJpqxAxrZ
 aXdBGjJ6J8eNKJokuhQdgUENNWgzs4ZtTA4xorA9lNJvUXJBRb4ZJ0uzASuKy4caWfnh
 RdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014924; x=1797619724;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uJNwyLKINn/D6Q4Xru+5loUiPPRqYNDBmeeMg2BNJps=;
 b=wJPdTyZOytYbuDX5diBtYktI4RxZp2Yca0CDdQJczhnt1gijAKp1oWpGrOdQnBlKqh
 Asmyn0BgvoiPVT6DA0InJ4ekHQcuC63hNHrkb2VrgBfHEFMuwOY5cpOvo9/8Gjk2ABp9
 eDqXo5twULHWfhW/JG0E+C0wftHj0lBOIt1p2LEcXx7DfxgM7ZoThvc1aVF1rmGGDtut
 0kYG3Qms5Wq1kVn0bB+XZ7jLSYBt1iC2hKOgEu53//1YD5zSnATh9ggMgIWjGLwTssB3
 4B4r5CRGWamyREA0JrqJol6Kx1iDZnyTiJ1xdKz2EwDxvqv4diz8f2RGh3YLEq7FJ9FN
 1pUQ==
X-Gm-Message-State: AB4q+uGmMlh+cwvAYZh1hfXBQ/ccQ0aln3fheDl/s2URiNLUDFcmg7Ee
 P342B/Y9INUloltMube+0A8O0vPiJ+tophWDnmtEe0GvGYG0UBglsKQJnTHAWJHWB+LcKxYfPcE
 kHPHy4cc=
X-Gm-Gg: AZFdTZf8X3uwCly9QjAtwnrPM399EGeuR6v+l95NfpPV2EqpfXmAlPaV+2t99tWC131
 HQx6aRmnZvm3Td+98t42mmgmdC5X5pZzf3YV0lRrw+awoUFVhGRDqe5VwbejYDJZpUNhS8xzBda
 soZ4t+Mq+hq/7I9qO1xMYOzljk00UvKKa4SHxOlyRQGiCpAPE1dDOORTL9sST3tgulV0Mz89WeU
 FfMk5KAh4vFjwP/kwPR2RWdzUiRQutXyNTYb6fu3ImEXsFDbYNtxbAyMYdpOQi07KfREY8wl8dk
 OLJqsPa0m5d/fO1pqT2LyHCaYQHtSiE09OF3AE8G9APx84pBS58amQAIBFnCuvCSRyYEkalERRg
 58df8/lxQDHLfHnrPXL/lnp4wnlZ5fPr8Upi+SkK8MyQBfwC2uNOMZPSm0vbzzvaYFw3ZgfIbFx
 PZRexNF+XcZH1GmsADnIt+/TqNLPtqQ8T8iI4yWDSug5HyqQ1doJwk+Tz41hb1eaBYb3pQsjkj3
 mNuVX5vfn2l1mgOchYRQ3FOiXehAfzMxSmuFDtsaLHl1LfOJ0UoYtZsfwbYEjqvjSnsOxkkirgH
 ByuTiQMYanJOEVxP4gUWOPSnP8MBRRSLwaMWML6vp5PuBVLcA+bNyHNem9dlnJqMAMaU
X-Received: by 2002:a05:6a00:1f19:b0:8e3:c2d5:4ccc with SMTP id
 d2e1a72fcca58-8e7c555094amr3367509b3a.41.1797014923572; 
 Fri, 11 Dec 2026 10:48:43 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:43 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 13/69] eal: validate memory size arguments
Date: Fri, 11 Dec 2026 10:45:28 -0800
Message-ID: <20261211184829.1063545-14-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

The -m, -n and -r options are converted with atoi(), which does not
detect any error: it returns zero for a string that is not a number at
all, and its behaviour on overflow is undefined.

So "-m foo" is silently taken as zero rather than rejected, and
"-m 99999999999999999999" is undefined. The -n and -r cases are partly
covered by their existing checks for zero, but only because a garbage
value happens to convert to zero; "-n 4x" is accepted as four.

The -m value is also scaled by 1024 * 1024 with no check, so a large
enough value wraps around and asks for a small amount of memory.

Use rte_kvargs_to_uint() for the three options, which converts the
whole string and checks it against a range. EAL already depends on
kvargs, so no new dependency is introduced. Note that this now bounds
-m so that the scaled value cannot overflow size_t, which on a 32-bit
build limits it to just under 4G; previously such a value was accepted
and wrapped.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/eal/common/eal_common_options.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/lib/eal/common/eal_common_options.c b/lib/eal/common/eal_common_options.c
index b2c0744447..6d809912ff 100644
--- a/lib/eal/common/eal_common_options.c
+++ b/lib/eal/common/eal_common_options.c
@@ -9,6 +9,7 @@
 #include <ctype.h>
 #include <limits.h>
 #include <errno.h>
+#include <stdint.h>
 #include <getopt.h>
 #include <sys/queue.h>
 #ifndef RTE_EXEC_ENV_WINDOWS
@@ -29,6 +30,7 @@
 #include <rte_tailq.h>
 #include <rte_version.h>
 #include <rte_devargs.h>
+#include <rte_kvargs.h>
 #include <rte_memcpy.h>
 #ifndef RTE_EXEC_ENV_WINDOWS
 #include <rte_telemetry.h>
@@ -2209,23 +2211,34 @@ eal_parse_args(void)
 
 	/* memory options */
 	if (args.memory_size != NULL) {
-		int_cfg->memory = atoi(args.memory_size);
-		int_cfg->memory *= 1024ULL;
-		int_cfg->memory *= 1024ULL;
+		uint64_t mem;
+
+		/* value is in megabytes, and must not overflow when scaled */
+		if (rte_kvargs_to_uint(args.memory_size, 0,
+				       SIZE_MAX / (1024 * 1024), &mem) < 0) {
+			EAL_LOG(ERR, "invalid memory size parameter");
+			return -1;
+		}
+		int_cfg->memory = (size_t)mem * 1024 * 1024;
 	}
 	if (args.memory_channels != NULL) {
-		int_cfg->force_nchannel = atoi(args.memory_channels);
-		if (int_cfg->force_nchannel == 0) {
+		uint64_t channels;
+
+		if (rte_kvargs_to_uint(args.memory_channels, 1, UINT_MAX,
+				       &channels) < 0) {
 			EAL_LOG(ERR, "invalid memory channel parameter");
 			return -1;
 		}
+		int_cfg->force_nchannel = channels;
 	}
 	if (args.memory_ranks != NULL) {
-		int_cfg->force_nrank = atoi(args.memory_ranks);
-		if (int_cfg->force_nrank == 0 || int_cfg->force_nrank > 16) {
+		uint64_t ranks;
+
+		if (rte_kvargs_to_uint(args.memory_ranks, 1, 16, &ranks) < 0) {
 			EAL_LOG(ERR, "invalid memory rank parameter");
 			return -1;
 		}
+		int_cfg->force_nrank = ranks;
 	}
 	if (args.no_huge) {
 		int_cfg->no_hugetlbfs = 1;
-- 
2.53.0

