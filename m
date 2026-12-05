Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713AC606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=komp7dAr
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8D2DD410D9;
	Sat,  5 Dec 2026 21:52:43 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 5603540EE6
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:41 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso19181195ad.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503960;
 x=1797108760; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uJNwyLKINn/D6Q4Xru+5loUiPPRqYNDBmeeMg2BNJps=;
 b=komp7dArOtJ8jNn5W3yk+jz0Pxlrsx5uAEycHwqlpI94dHQZa1OE5K7Y7J5dO1caYJ
 iga9650lFVgg544wjVBOfwpU/BP/GKKx7fNEYhT8AVBJe50kztGMIWrYohIhRpRSrIEq
 jeDbVeNY3ZB+mWhEDk1sSTtx4r83cMhoI+fMWZB3D5Z35O5b5doUT2MbWO+t9zsNxr/B
 xKi0pMYvgm+ngZwfuEDUNY7WsGLaMYgSakunic+A8CjqRSyV9nz+887F6uSTPWCPIMWL
 o1aU/S8sZiw/K80/i1BpmJqR7opP9K1rIoblQE/7JFh4oQhiDZ16slTPUwD41Gbws50+
 N73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503960; x=1797108760;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uJNwyLKINn/D6Q4Xru+5loUiPPRqYNDBmeeMg2BNJps=;
 b=qq2B6BUP1ylbLCoYE6jsLALEOs1OuLJz7yZ57pez5bKPSR9N5lCORIqKIQ/EjiwACp
 pyp09mVnap8k7oA3NiJqwIIoB9bv7iTKgR/whyZV3BGkDcyD4ZkNhIHfdsjsllEN0NEf
 sZAQBvO5l59NqMn/Gf7t8xFiOwSIZot+6hOpJkq5lrt4ymdyvNi+fXGb8ekKqM/2cddf
 GrKsIMOirft0phDgVg56vYDNwy3FFDK9xCAX0myHxiNzw4TC0uBWbS5wIXV8NzxusaF1
 ktUgwJGzgFm6ZsnKkfWYZLyrlEHx1CICGY3pfoB0by+ax+HI+qgmWDPHgADg8gnnPBby
 O7xA==
X-Gm-Message-State: AB4q+uEQegaXaddCinPdyk2VWPvfapJ+w+FJ5cZ/swb6VADpquhMrgoR
 Oyrik6028Irg2HJqbAA0UkPdmVE7vthDi3NoJCylYn5b4DsHQo03MaMrBJV1v/JBgEoy4nBm/qc
 MtY2COV4=
X-Gm-Gg: AZFdTZeYYkElXHPFzkq6m4mAdVYRpkmQjOwSIQwv8H1KQlLf1fCrHDeOGN/9t/PY1Ja
 kVgKz2q8WlIvw/qpshI27qr3SRrJJVtLi96cadE4oVyjjzS7CAK/Bdanc5I35wToiV5hvW/9Sbq
 fI5T9Sw0LeYag5blS3CtQJCYqSlDOniG9eAympXPLpcDeE5eqTLpyRScsNoemveiwi8rVspz0h/
 usoHtQAayRhNIhTv2zA0cu7WGcI0To9l7iT6mk8R9D+TPZmDY9Ba0NbvwzQ5/cEe4ldrbQ3Cv6y
 fGqJdoFsm8KSTcGkf+d3NsrK8fUYaglOgru8G4LTDU7vNM4Wyd+gWx3nIMMN9rSjBAqhCHq9oJz
 Q3zEh1YXUp2fdlKNHmUERi1KVeW54pB27q0rHTxSQU/Cmkq9aZS4cCkTdKWA96Pc80XjqykPMVK
 bAidDvMQtvRZwPiC0c2TOQWHHA9aQQ1JPC3WErziNPwINkd16bcc0KWl02AiGyVwmIVwaEQVu6M
 L1IIdXO0+4qmRyaw9NWDnyCuA1kUJ8UHXD9qGYKQrcbeLQjjdjdo8bakQ5v5YMVx9JaToKQnJc3
 cvChu49iAsWx0mR+KdaBdzV5HsnEyk7fD0WefGi53v/eIABWOhWBzrbDG+L7oLAEv/G1
X-Received: by 2002:a17:90b:2b4d:b0:3ab:3384:1a44 with SMTP id
 98e67ed59e1d1-3b5e063eb61mr5203934a91.12.1796503959805; 
 Sat, 05 Dec 2026 12:52:39 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:39 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 12/68] eal: validate memory size arguments
Date: Sat,  5 Dec 2026 12:49:43 -0800
Message-ID: <20261205205221.1131118-13-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

