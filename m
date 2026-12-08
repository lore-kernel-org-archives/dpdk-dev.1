Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61DD606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JqPR1S6/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5A4EE427D9;
	Wed,  9 Dec 2026 00:04:11 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id A3A97427D3
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:09 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo3382335ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771048;
 x=1797375848; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uJNwyLKINn/D6Q4Xru+5loUiPPRqYNDBmeeMg2BNJps=;
 b=JqPR1S6/LwUXUudV/lU2KrQPIvMDDIyr+MRpoirHQZkAbP9/ZFU/srD3T23DUb+m7R
 L+3X63Ut3PUZL12FTLYQM/dpoS5UGYd7PJ6Y5zDgVOB4sTO5hkFfq25PmzpugBkCoDK5
 2FruuW5UBV8Zgkt1KSgEpzgYGZNwDO9E/nS5VgEQbeutJ9NJTd0DDACuS57ZjC3B9thB
 EF6IA7SOIOSytkT5b++3aLbZTAeMK4X5GqjKBefUGkzKQKyo4JvxYE/z6X426aMSmnrj
 BNLRwxSTQGWLaiM33ivGdQ+Sj9KovunT9WK65weexqdtwGXk9vzW6D/oijpUcjmUChud
 iDUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771048; x=1797375848;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uJNwyLKINn/D6Q4Xru+5loUiPPRqYNDBmeeMg2BNJps=;
 b=ajyjpc5LNe/2dhF603vb9eNVDkrFQqw0ysQXhMiPQWBSNVCu+eAc0EqaWa9/fFzf7M
 WF1irL7ZG4m20KqfQJrIRkCpDyejZjmM7/MgnPa7ck/8HXf2dDSDhJKG+oqWr11b5Ent
 B2zp/8nSUyZby2kyWLvo5QEzIIbbUvGanN7HXXgfWgMb0gr/O9dyhE21DK7YBX9X/lll
 wNBwkM0Z/Oj5UPNylzhoxpu9NTLv6+Ub2yhoZvmMKZRK3pdbQOf/obsUI1s7a36EU3Yw
 GpggsXv3YSB6mpgCBJmXtz+E6EmVWORntfCYD4uyZsIyLfeQ/SVSp7ZlZkPIo9rqQp7s
 ze0Q==
X-Gm-Message-State: AB4q+uGO80niC2bEfr1xIZGbSKkjNrfvqQksjQ7DXM6XPIcsKsHEg8BI
 0QmzSUsrtTcg1AMtu1IYGvdp5p5roU5/WM34op0zLWzhUq7Y+MORkCUegDXMZ7TQQyRB/k21i8z
 BRnXTfnE=
X-Gm-Gg: AZFdTZe9WxWGjqQTt+/GHYfMYyls/SE+Cp8V5kEf43EMlMfZIo9GvMxVUmmarvZf6iz
 bQeCtRi7qGKI6XvCbeSO9PyyxwQtjY/P2u5MaE8+5v34cn7s18harOh7Utm8qKXQR8qiUrnLnXp
 2Sjwj//STsgljyL4MvUfUg+sdzhTnfovf4JE57Ekldt0YPzoCweN5d67UwJqnbsTTkA5x6jiXv/
 9u5/WLAOjSOTd0kjjwK0f40gsfH3oCJLloZHi5yD3NJcseKy0t/B6WIT8rpQ6U7EMLEf4m0Dxfq
 acXDkyXsnoCPyrAOPEmFklGVmC4luBchxanmB3v5aQrGyTrtjYs7c4EOg56YBdqwwwXoialXUHX
 g2LN3jD8IPNmxk+v8g+2V5STnp27OLwSGPdPfNkyoH2yuu446yEYvBPCVvfNnS1ZJgTcgJxFc1e
 9wmN0Flxm9ofvF2EdLC2Oeb30IQ/EOHY8Za6Oe0KonXaP80qjy1gsBxChxxPwfCmVo/PCjmnVF4
 JbfqbbWi5pFQBWRE0xYCGyEmZGwDDLsyrNFd2gOWElWhq+ek14lHj2cRuV1cJjfXL+u877Riien
 6k9HK3zquSmuvjkwr4Ykv8zbqkOrJAHDVIxuGme99KKJ7wwMrRaIZqHRPrpYpAWvoso+
X-Received: by 2002:a17:903:4b2b:b0:2ed:1ef3:9ec with SMTP id
 d9443c01a7336-2f42c41e94emr7904685ad.14.1796771048103; 
 Tue, 08 Dec 2026 15:04:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 12/68] eal: validate memory size arguments
Date: Tue,  8 Dec 2026 15:01:56 -0800
Message-ID: <20261208230338.1352062-13-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

