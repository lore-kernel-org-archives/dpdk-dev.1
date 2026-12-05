Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AC2606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TSp8LP9y
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1B6A142E65;
	Sat,  5 Dec 2026 21:53:35 +0100 (CET)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by mails.dpdk.org (Postfix) with ESMTPS id 8DB9342E54
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:33 +0100 (CET)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso1220225a91.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504012;
 x=1797108812; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=guZ8S4azmX4NrZUpbSMHrMvCp0ZPWqAiivaQCxy68pQ=;
 b=TSp8LP9yoJUjxcu17trhmehz3iSh6CYmQtuqEfKM8QheCD86KoX6vLZBAHRcn62M4t
 X41Q4SvF0tXQupULOtRFll4/i0y3tFJ/aXUaVnMvrGe5UbRPGUn2/OOZd0NRCPi3E3a4
 B8EfqFP3OnSZCT+L83FJYt32ptYfPlJPx843PQXQA3WzIMiVyMnKW4JN9QjuKzAN2QI1
 w5z8FhyCV411y+O9sTxN1kkN6bHghPHt9kNOHdE5xYKQ9m9ZviGKU5Xc++BW9cFXnSmV
 4NcRn+bQAJo1c+GwM6d65gtJ4mioHiHBHu0yBzRk1fUoyssPYQp998ylLml7Me8zRq/F
 STaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504012; x=1797108812;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=guZ8S4azmX4NrZUpbSMHrMvCp0ZPWqAiivaQCxy68pQ=;
 b=b4o+b4xLFeCN2S9waexQEhqCRRf/GQ57Dsip23/R9Z3stx8DHjOXJVJN2TYL97MWSQ
 YdyVcYyxBpLZgy7nykWhYm/mZ+L8Khv61Dfb7LHgzWxBTgQi3DYwbS2xfajlqum/a//r
 T9Pxn0vytf1pKp0nZTVCZtndlhBRmtm0AQPNE/fud+XtPdmIUC9sa9wA5zi/KXq8SPjz
 s2aEsFSA7JtCI+WkX6ZUBBOqOPQi3q4c7hZsaHHEn1+KeO7xAM7M9vTGOb+lvzgIRCUv
 tYSOyXk70sA721OQ7iSWzhN0oHxfqwk9dhK3XwL4QWRHtlohxvSZUYH56WF1mf9s9eQI
 IoFA==
X-Gm-Message-State: AB4q+uG8lSptHXcCRrxSCCMGzMMHaYyQlwSyqOXY5oPMlhXXnOnnsYSX
 YsvYmGNGISyZE5G5x2z1Qwspu4z8jzOgnegjjFR+r8I5/tutaNuP1E9GvGbnd50vXBki52jgVlS
 hIOPu
X-Gm-Gg: AZFdTZd7NDc2Fg7ffLvKG48E/qH88CgbHi+Q2ox/pBnMk500dPQvYykuoLQ0nAAiYDB
 MPUcSY2J23gfXNl0SMNUu+7DKMmaA2M4Lnm9xVusWIaIcfEJMgkiWf+khsv8q7tmEyFLR1I2ieJ
 HOkiUXZxTTNYigzFHtDYJ5MvWPGVeakOslpLDMmwOE4qS9EOEZpnKZwI1RJo+dT8vmYaTv+Ldtk
 /Lsg5BxZLCYJFQ61LzCNB27ybXUwOl5U7kp6te9WtftPLKVwsX6zFN28yMbLJgoIc6U4EUos7Kr
 JJhGSlHFxngU8RhyHfhsEtQFGkgmkKCXimsoZZPn/CgK7OSOntCCwppgxp4HLpReBqfkHGfY6BZ
 2dE/GfecysGkWmfyBfISA4X+KC1zXP2wsgqnDPSaEVEyhLzL/nld7pNqn3wj+87U+8O/LeNdosK
 idDIwcPQdKiLdAuo4rYeS2EAwJgSsWMuDMw7uOq63mv6HafB4GkXqgn8w3Kbl6w9HPN0KtSQ2SG
 8F07y38F/2kwYRySoqzSWiuzDXCWTFOr0nnn9e4zdDQre8HPDCIUJvKGstbRbVMpgHQ7BMLN3hC
 U5RutImD8MrvnhJU5b+MRgH8f4IUux+9yWWzO+47SqxH+77KFCodtQSjcUftaJpduJQd
X-Received: by 2002:a17:90b:5108:b0:3ab:f2a9:cacd with SMTP id
 98e67ed59e1d1-3b5e0697c2amr6298982a91.49.1796504012097; 
 Sat, 05 Dec 2026 12:53:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH v5 59/68] event/octeontx: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:30 -0800
Message-ID: <20261205205221.1131118-60-stephen@networkplumber.org>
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

