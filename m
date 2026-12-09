Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EDE606A32E
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=eHV8lo5g
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2305F40B9E;
	Wed,  9 Dec 2026 19:05:14 +0100 (CET)
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by mails.dpdk.org (Postfix) with ESMTPS id B19CA4028E;
 Wed,  9 Dec 2026 19:05:12 +0100 (CET)
Received: from [127.0.1.1] (unknown [88.175.0.64])
 (Authenticated sender: vjardin@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPSA id A5C7E19F72F;
 Wed,  9 Dec 2026 19:05:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796839512;
 bh=E2nlOSXSM9WEBCL9awvbu5QWx+QRqZ/7MC1/u17OQPo=;
 h=From:Date:Subject:To:Cc:From;
 b=eHV8lo5giW6hwRtM7xeYaXAXo/oXL1NEEr+TH3lz5N2aeZStfmbCQivkxnHojYECo
 Wu2V1x+Qm79M+VpyW6I5kkp5gE66OPA59W8H71p/pS9oma2yOFktx0t8Cx1JUacZFk
 y61oAW6vr+ER5GNkW1aWZurXUngDLoipYfzv7sE6gI5+ndQtA1M/fI02QzP2z1YfZ2
 WhUpqZfvnM9TIx/9Tw1PFE0tWaur94q0di+8w1MnEgra5qH3O0oZD951dJZjkyeqsr
 m5hIQeDKZnbGmOfW2NBPvzddBcRApr/vP1XlD6CB6sjuvOAkcA1DS9hZDmQxvzE7lF
 haeoGmtd0OlZg==
From: Vincent Jardin <vjardin@free.fr>
Date: Wed, 09 Dec 2026 19:04:55 +0100
Subject: [PATCH] hash: fix C23 build with Clang 16 and 17
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
X-B4-Tracking: v=1; b=H4sIAEaYGWsC/x3M0QrCMAyF4VcZubbQZiLqq4iULE1thlZpYQzG3
 t3o5cfh/Bt0aSodrsMGTRbt+q6GcBiAC9WHOE1mQI+ngP7iljnOhXqJ/LQ5Mo7ueM45jOgThwR
 2/DTJuv6jt7t5oi5ualS5/FIv0gr7/gXjLdCRewAAAA==
To: Yipeng Wang <yipeng1.wang@intel.com>, 
 Sameh Gobriel <sameh.gobriel@intel.com>, 
 Bruce Richardson <bruce.richardson@intel.com>, 
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>, 
 Pablo de Lara <pablo.de.lara.guarch@intel.com>
Cc: dev@dpdk.org, stable@dpdk.org, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796839504; l=1390;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=E2nlOSXSM9WEBCL9awvbu5QWx+QRqZ/7MC1/u17OQPo=;
 b=Ewgqv5REiVxgh9ul+KA8QoekKZiVV33BIBgk2wmdnjaLzldliHk9wKv3CPh+PT+/KNmHfKMhm
 o5JfrNfa6HyAYy+m3j6fycY5yXfcd5xGPk37EJKom5F+lDkMC4fMaQ9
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

As the right operand of ||, Clang 16 and 17 report a constant that is
not a bool, a rule of C++ that they also apply to C23: but an application
built with -Werror cannot include rte_jhash.h.

Fixes: 49361c3f3cfa ("hash: remove duplicated code")
Cc: stable@dpdk.org

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 lib/hash/rte_jhash.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/hash/rte_jhash.h b/lib/hash/rte_jhash.h
index b70799d209..e9e5bf4af8 100644
--- a/lib/hash/rte_jhash.h
+++ b/lib/hash/rte_jhash.h
@@ -11,6 +11,7 @@
  * jhash functions.
  */
 
+#include <stdbool.h>
 #include <stdint.h>
 #include <string.h>
 #include <limits.h>
@@ -98,7 +99,7 @@ __rte_jhash_2hashes(const void *key, uint32_t length, uint32_t *pc,
 	const uint32_t *k = (uint32_t *)((uintptr_t)key & (uintptr_t)~3);
 	const uint32_t s = ((uintptr_t)key & 3) * CHAR_BIT;
 #endif
-	if (!check_align || s == 0) {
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

