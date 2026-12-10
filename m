Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B100606A69E
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=LxzkatDJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 49C7740DDA;
	Thu, 10 Dec 2026 11:05:52 +0100 (CET)
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by mails.dpdk.org (Postfix) with ESMTPS id BA60E40150;
 Thu, 10 Dec 2026 11:05:50 +0100 (CET)
Received: from [127.0.1.1] (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 95885B0053D;
 Thu, 10 Dec 2026 11:05:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796897150;
 bh=Wus82pOuIeYpw2nMrzthMiu4airMA/iC8cv8m03QtM4=;
 h=From:Date:Subject:In-Reply-To:References:To:Cc:From;
 b=LxzkatDJQtmEK7N4IZM0T+mr8zNWzfixnOATQFBtihjyhxeXO0klGc8rZgRuteqJo
 sOdFuEoPCpXJt55XAoY6KRbInBgz4aZM7YxQybN3UOFSO9D79Hw2xz7mRDP9qJI/UF
 Uyx7kRy6twuCLana6AxGWt2ac9uSAIty6W0IQ/d47wwKK10p2c9EKkchAqPtUV+T9k
 3nqIqL+uixM+J2X2skAqpfCMVG3PgWoTukBEtKi8k1eJdO8kT+AHgicI9ncInyMQgj
 UsRTn/g/QPIY+iyLbhgcDFGcmNONqVYxPxeRanQk03GvVsKtRyqh3BIYHMueN698s5
 D/LwYtTEf5R4A==
From: Vincent Jardin <vjardin@free.fr>
Date: Thu, 10 Dec 2026 11:05:35 +0100
Subject: [PATCH v2] hash: fix C23 build with Clang 15 to 17
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-vj_jhash_clang_c23-v2-1-e8bc404aceb5@free.fr>
X-B4-Tracking: v=1; b=H4sIAG55GmsC/32NTQ6CMBBGr0JmbQ0tRMUV9zCkacvUDtFipqbRE
 O5u4QAuX76ft0BCJkxwrRZgzJRojgXUoQIXTLyjoLEwqFqdpKo7kSc9BZOCdo8Sa6ca0V68l42
 qRydHKMMXo6fPfnobCluTUFg20YXt6mkobrVA6T3zd1dnuZX/WrIUUpzRYtt0FrEzvWfEo2cY1
 nX9ASMmMgnJAAAA
In-Reply-To: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
To: Yipeng Wang <yipeng1.wang@intel.com>, 
 Sameh Gobriel <sameh.gobriel@intel.com>, 
 Bruce Richardson <bruce.richardson@intel.com>, 
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>, 
 Pablo de Lara <pablo.de.lara.guarch@intel.com>
Cc: dev@dpdk.org, Stephen Hemminger <stephen@networkplumber.org>, 
 =?utf-8?q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>, stable@dpdk.org, 
 Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897139; l=1760;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=Wus82pOuIeYpw2nMrzthMiu4airMA/iC8cv8m03QtM4=;
 b=rLqG/4F7siVDK1pJPfjSaryni7JrV8csWKA5zkyQ8ny0xCvhXgV0n8VMRezRveXrzp1NTOVa2
 LTA/3bobobmDbZyAyQLATUnZuqUtbQM2uTRgj06d7qS+6B204wMz4Zz
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

s is the misalignment of the key, which the header defines as 0 on x86,
where it does not matter: "s == 0" is then a constant, of type int as
any comparison in C.

As the right operand of ||, Clang 15 to 17 report a constant that is
not a bool, a rule of C++ that they also apply to C23: but an application
built with -Werror cannot include rte_jhash.h.

Fixes: 49361c3f3cfa ("hash: remove duplicated code")
Cc: stable@dpdk.org

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
Changes in v2:
- Keep the cast but comment (Bruce, Morten).
- Clang 15 is affected too!
- Link to v1: https://lore.kernel.org/r/20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr
---
 lib/hash/rte_jhash.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/hash/rte_jhash.h b/lib/hash/rte_jhash.h
index b70799d209..ab8baf9193 100644
--- a/lib/hash/rte_jhash.h
+++ b/lib/hash/rte_jhash.h
@@ -11,6 +11,7 @@
  * jhash functions.
  */
 
+#include <stdbool.h>
 #include <stdint.h>
 #include <string.h>
 #include <limits.h>
@@ -98,7 +99,11 @@ __rte_jhash_2hashes(const void *key, uint32_t length, uint32_t *pc,
 	const uint32_t *k = (uint32_t *)((uintptr_t)key & (uintptr_t)~3);
 	const uint32_t s = ((uintptr_t)key & 3) * CHAR_BIT;
 #endif
-	if (!check_align || s == 0) {
+	/*
+	 * bool cast is superfluous, workaround of Clang versions 15 to 17 in C23 mode:
+	 * on x86, it report a constant of "s == 0" with -Wconstant-logical-operand
+	 */
+	if (!check_align || (bool)(s == 0)) {
 		while (length > 12) {
 			a += k[0];
 			b += k[1];

---
base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
change-id: 20261209-vj_jhash_clang_c23-48ff1320dc1d

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>

