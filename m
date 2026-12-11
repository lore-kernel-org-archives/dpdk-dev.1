Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46A8606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lxg59xAI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8544F43257;
	Fri, 11 Dec 2026 19:49:35 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 96D4F42FA1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:23 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so809392b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014962;
 x=1797619762; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=guZ8S4azmX4NrZUpbSMHrMvCp0ZPWqAiivaQCxy68pQ=;
 b=lxg59xAIOMHEFou9WAHaVKx6n1aAiI1aHF8GsizGUPiZca9k1LbCLuWkv0qnG35Hdr
 kjL8muuC95460frrZQUz6StW80erU4KoH1GEdWhaw7C1JNw578BgDdAxahwH6St6MmTU
 q3X+t5olPHymw/Wnj7Kqix3KAwYBCxKZC2PKwDUtNZssIoif9OJ/6PJou7mfIjrCflSB
 S0fyTGyeYz/F/LMeNmIK9K3MH+URyWpKuehcBG6KKojLuTEuxhifYyRMKILapJKAEprx
 vuP7HvDSV3+lE6VgRyTUuSrBl3bShw9ZuIl3fuiiPt4hW/FR+QJ1ce69xORyoB0HtHaG
 cmpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014962; x=1797619762;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=guZ8S4azmX4NrZUpbSMHrMvCp0ZPWqAiivaQCxy68pQ=;
 b=mXFkD/V1+XRTnjm+Pm2C+fwz/VbZudd5zkBG5Y76kyVnl8yZ+oqMTuanm9nxd8I8de
 xwo4x/If98A5Im6q0ooXVrLnbJ5sY52N74xc6KjBzXwhOokyxNJUKxvVWw98Jfm2rL42
 UgZkQK3SEA9a6LXPUNsmMT3xiFTC5YWVM4w5GwkuGGq3WWq1/LNg4OHg3e8nKv74ORW7
 +i4ckJ5T3h1phc3rJRjz/6Ob/GZqZUhTtc5YUWBSXrRh9OFp/KTl7mIjqxZ4EcKRwUnW
 P0E5YTEmWWlMI6GRLIX098Za3Y7Dz2wZ6RvOvivEZ7OQBIRDKed8NN5QyzQdtP8uGZvj
 brwQ==
X-Gm-Message-State: AB4q+uFBwXBw/fYsWyhC5cMaXnEyXeEkfHmjImLXpE49pO6knMcy55+I
 0Vzz5o4Xgly7iGQhdKEfaa+PKb0koIJTuVoy8j/G/J5ObVezQsIDVf5sFifMC1Wcze3eR+90Ggr
 kPHNt500=
X-Gm-Gg: AZFdTZeHChp3sJuT/9g9Lqjleel41SN3LlFoQr+lzMuZIwtcMttzMN8DS0YLZXMvwxQ
 kEqLQwisdfGWQMIYY9v4NX4t8Y6BIVyr/76quCxndymUlhlZkZsObGFd5SDx5BGhIN0Zi06Ko/w
 SV2hDiMd+Qrc6Zam/sLuFoQfxQe5sFsMbdVt7cVrEfrsjS/tdQXjYlxHoJ527YR3WRz7i83vhJI
 CdSauZlosqnXBqQyOKtF0n7xH8OidiQkCulWnX98nhhAqxRF7I6oaBlEkjmFEObGtJfkGt+eBRo
 rBT5p5gYhAAg9+/m9eG8GSpbp0jvuMjw+Vkml5UYh4tExv6sX5ErGn5RTwLDcwHm1/xUrcDFMIJ
 Xl88wSV52rra43YzXGuOuBZc/AJQ9UtDKyCmxfglVna+M7ZMZkdGW/Syi695oJMPSYR8Ev7Un8H
 Ydb9k7IDIYh9JUiDyd6bNT918T770Alcucl/QzCkl5OuV13vYXzPx0WPji4KfDq3J8lWOtjGFjS
 u6elcueai8iE1mVqiIIywFdemP8Z9gk2RXQOqgdLJmgQN1wCx+fr1XMVtz4ixU8JiTSj2/B2KOZ
 WqdQ90zP3f76led+pIw3VsMBBgJDvOSa31Qh/hlhYbGXk/FPcK1pSswjRYv8YFN9fL3D
X-Received: by 2002:a05:6a00:39a3:b0:8e0:5ce4:8088 with SMTP id
 d2e1a72fcca58-8e7c469c2a3mr3589758b3a.6.1797014961924; 
 Fri, 11 Dec 2026 10:49:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH v7 60/69] event/octeontx: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:15 -0800
Message-ID: <20261211184829.1063545-61-stephen@networkplumber.org>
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

ssovf_parsekv() open coded the errno, end pointer and range checks, and
the value it parsed was only ever used as a boolean.

Use rte_kvargs_handle_bool() and make the flag a bool to match. The
documented "=1" form still works, and the usual spellings such as "on"
and "true" are now accepted as well.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/event/octeontx/ssovf_evdev.c | 25 ++++---------------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/drivers/event/octeontx/ssovf_evdev.c b/drivers/event/octeontx/ssovf_evdev.c
index 957fcab04e..4a56d91bf2 100644
--- a/drivers/event/octeontx/ssovf_evdev.c
+++ b/drivers/event/octeontx/ssovf_evdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <inttypes.h>
+#include <stdbool.h>
 #include <stdlib.h>
 
 #include <rte_common.h>
@@ -23,7 +24,7 @@
 #include "timvf_evdev.h"
 #include "otx_cryptodev_hw_access.h"
 
-static uint8_t timvf_enable_stats;
+static bool timvf_enable_stats;
 
 RTE_LOG_REGISTER_DEFAULT(otx_logtype_ssovf, NOTICE);
 
@@ -716,24 +717,6 @@ ssovf_close(struct rte_eventdev *dev)
 	return 0;
 }
 
-static int
-ssovf_parsekv(const char *key, const char *value, void *opaque)
-{
-	uint8_t *flag = opaque;
-	uint64_t v;
-	char *end;
-
-	errno = 0;
-	v = strtoul(value, &end, 0);
-	if ((errno != 0) || (value == end) || *end != '\0' || v > 1) {
-		ssovf_log_err("invalid %s value %s", key, value);
-		return -EINVAL;
-	}
-
-	*flag = !!v;
-	return 0;
-}
-
 static int
 ssovf_timvf_caps_get(const struct rte_eventdev *dev, uint64_t flags,
 		     uint32_t *caps, const struct event_timer_adapter_ops **ops)
@@ -879,8 +862,8 @@ ssovf_vdev_probe(struct rte_vdev_device *vdev)
 				"Ignoring unsupported params supplied '%s'",
 				name);
 		} else {
-			ret = rte_kvargs_process(kvlist, TIMVF_ENABLE_STATS_ARG,
-						 ssovf_parsekv,
+			ret = rte_kvargs_process_opt(kvlist, TIMVF_ENABLE_STATS_ARG,
+						     rte_kvargs_handle_bool,
 						 &timvf_enable_stats);
 			if (ret != 0) {
 				ssovf_log_err("%s: Error in timvf stats", name);
-- 
2.53.0

