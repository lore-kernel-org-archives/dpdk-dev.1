Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC07606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RsEH/QiN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 568B0427E5;
	Wed,  9 Dec 2026 00:04:12 +0100 (CET)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 80CEE427DB
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:11 +0100 (CET)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so2286455ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771050;
 x=1797375850; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xJq5GxqsghmXGTUte96o0KN1rFX3EcSI+PXElBWMvA4=;
 b=RsEH/QiN9Lt6kO0Chsw7ZJigpmWzWsijj4xIY6AnKxA8GyJ/ZdOYV07RnNvcG4qsOk
 u343qW+U2smKm+i8BsQZfqUqrPBEE/oFSLbijpuyebJGsdHmFcbZLOAvzMptuecZ0CuD
 780l1x5IcYdzJmtTK+99NbkFOmSXdy1F+Q0yV/mUntWSSIk1dSb7Uu9k0WknPnAo6CI3
 a1TwuByCtp59sMYtdSNO7RUXKC+qwpc8Op9sl/794Ipy8AOAh9zMOY2HgnBch3oftIry
 3lcaRN0cPy8acDE+eSTQ/DTmeAVS/W/J4pK9YxIaddpIpuWZCuv1mmuaYUX3dC8x1anU
 qtBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771050; x=1797375850;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xJq5GxqsghmXGTUte96o0KN1rFX3EcSI+PXElBWMvA4=;
 b=U5UrBtNfpW79Ew4ypLyfMBhkvWB9Io0mTVdjGbGFZtgO4ViTW8ZIF+//9xYvB68b6I
 RMoWFxIC5LeHqCL4G06z4TGeD15f4PiEsIVllwEc0EQg6og3AqN9t8l7/xgeOKlfyTK/
 CQNt4WmyLC/MBARCXgMrgYrum3o2bJ645OohNjPCZjCzjPT9xZxhctkHxFBMzwkmZD7Z
 aZD92yvKYr71ujoGnn26TouMDaakqfLbES5lzjpl4fobBKY2Ak4O/gDRa5XrICNX5Aa/
 xHM1lvQXTUdzmGFhkXjnXVzSTGk1/+70DdqHYRSc3cr39lGRRXB0P60N9O6PiaR9Z38H
 WCmg==
X-Gm-Message-State: AB4q+uHiwor9AptI4QwXMU3P8e5xe7wjUP9sZbLdlTqX1HedJsyR6Em+
 OaATaAGDCEZLSab2+88f00mYRbSFSW5A1VmSSCSUFG78/Tm0LlX3YeSi+so7a6crkfC+aqwNaqS
 mQ+ScM3k=
X-Gm-Gg: AZFdTZf4vLKz3vvKaybw4nLwW3ZUsCEEQE32rCgQH4h6+91BeN4L1F3N6cQyk1ppZd2
 OnGXygiw9qe0LCE9d5aYpKflF6TUxGHJEHtY/DxoMtkq3MyhwL/d+N8UDgA/N0fdk8hckaI3OxN
 2p4sVezr/sE2moaIZT6Q4gFZXWpjp3SnZkVXTdnTDmviPolmEcJomWAEjnCXMhiXOL8Pt83Sm8T
 iJTJj2Q3nbsEGGdvE9J95s7XiMyNKP0m40ePvjlhLdqpP1ahlv5o3KgqMnikExow7mWmb3balsH
 1hjjfOY/E/qobIJo+v6YIjew7R0UO4yhGfbkdLEBk/wRIXsIBnRH1DJuxP/Tp6ymPHRdv2SRliG
 PjiNENkP3r946xVJk/UKyrKzIrTNWSQoR4jUAfSE+C2rFYY8EbEe4Xdlpttf6Wqv3jOyLEPgyvb
 lTNOG4hw8eSR8z1G+HIi1lU+sYe+A8NKxHp5+W2FX2kvTnRF15Ydwiip0qmVdVfdBrdnwV4qrDP
 Egf1KWIN4xuOtdhtHY5IC2OBcPJLlofNK20T2IkOVUrPnV71K6hFpfcFH3XM8DlJnPXSv5txUPO
 GfZ52tmFzhKKSU4YY5Fte7DNoQaJZbWvlGa+s00khCHfY0x7PZ6zZiVO9xUc51u237p0
X-Received: by 2002:a17:903:240a:b0:2e5:54c6:e5c9 with SMTP id
 d9443c01a7336-2f42c34109cmr9087005ad.2.1796771049866; 
 Tue, 08 Dec 2026 15:04:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Tetsuya Mukawa <mtetsuyah@gmail.com>
Subject: [PATCH v6 13/68] net/null: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:01:57 -0800
Message-ID: <20261208230338.1352062-14-stephen@networkplumber.org>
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

The three device argument handlers each convert with strtoul() and
check neither errno nor the end pointer, so "size=foo" is silently
taken as zero and "size=99999999999999999999" as ULONG_MAX truncated
to unsigned int. The checks for UINT_MAX that follow only catch the
truncated overflow case on a 32 bit build.

A zero packet size was accepted, and the value is later cast to the
16 bit mbuf data length, so anything above 65535 was silently
truncated. Convert with an explicit 1..UINT16_MAX range instead.

The copy and no-rx arguments are booleans, so store them as bool and
use rte_kvargs_handle_bool. This also means they now accept the word
forms such as "copy=on", not only 0 and 1.

While here, set an error code when copy and no-rx are both given.
The error was logged but the zero return from the last successful
rte_kvargs_process() was returned, so probe reported success without
ever creating the device.

The booleans use rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 doc/guides/nics/null.rst        |  2 +-
 drivers/net/null/rte_eth_null.c | 78 ++++++++++-----------------------
 2 files changed, 24 insertions(+), 56 deletions(-)

diff --git a/doc/guides/nics/null.rst b/doc/guides/nics/null.rst
index c0e3199102..fd8d685d83 100644
--- a/doc/guides/nics/null.rst
+++ b/doc/guides/nics/null.rst
@@ -30,7 +30,7 @@ Runtime Configuration
 
 - ``size`` [optional, default=64 bytes]
 
- Custom packet length value to use.r
+ Custom packet length value to use, from 1 to 65535.
  If ``copy`` is enabled, this is the length of copy operation.
 
 .. code-block:: console
diff --git a/drivers/net/null/rte_eth_null.c b/drivers/net/null/rte_eth_null.c
index a2f70fee79..f99f062798 100644
--- a/drivers/net/null/rte_eth_null.c
+++ b/drivers/net/null/rte_eth_null.c
@@ -3,7 +3,8 @@
  *  All rights reserved.
  */
 
-#include <stdlib.h>
+#include <stdbool.h>
+#include <stdint.h>
 
 #include <rte_mbuf.h>
 #include <ethdev_driver.h>
@@ -19,8 +20,8 @@
 #define ETH_NULL_PACKET_NO_RX_ARG	"no-rx"
 
 static unsigned int default_packet_size = 64;
-static unsigned int default_packet_copy;
-static unsigned int default_no_rx;
+static bool default_packet_copy;
+static bool default_no_rx;
 
 static const char *valid_arguments[] = {
 	ETH_NULL_PACKET_SIZE_ARG,
@@ -45,15 +46,15 @@ struct null_queue {
 };
 
 struct pmd_options {
-	unsigned int packet_copy;
+	bool packet_copy;
 	unsigned int packet_size;
-	unsigned int no_rx;
+	bool no_rx;
 };
 
 struct pmd_internals {
 	unsigned int packet_size;
-	unsigned int packet_copy;
-	unsigned int no_rx;
+	bool packet_copy;
+	bool no_rx;
 	uint16_t port_id;
 
 	struct null_queue rx_null_queues[RTE_MAX_QUEUES_PER_PORT];
@@ -606,55 +607,22 @@ eth_dev_null_create(struct rte_vdev_device *dev, struct pmd_options *args)
 	return 0;
 }
 
-static inline int
-get_packet_size_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	const char *a = value;
-	unsigned int *packet_size = extra_args;
-
-	if ((value == NULL) || (extra_args == NULL))
-		return -EINVAL;
-
-	*packet_size = (unsigned int)strtoul(a, NULL, 0);
-	if (*packet_size == UINT_MAX)
-		return -1;
-
-	return 0;
-}
-
-static inline int
-get_packet_copy_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	const char *a = value;
-	unsigned int *packet_copy = extra_args;
-
-	if ((value == NULL) || (extra_args == NULL))
-		return -EINVAL;
-
-	*packet_copy = (unsigned int)strtoul(a, NULL, 0);
-	if (*packet_copy == UINT_MAX)
-		return -1;
-
-	return 0;
-}
-
+/* Packet size is stored in a 16 bit mbuf data length, and must not be zero. */
 static int
-get_packet_no_rx_arg(const char *key __rte_unused,
+get_packet_size_arg(const char *key __rte_unused,
 		const char *value, void *extra_args)
 {
-	const char *a = value;
-	unsigned int no_rx;
+	uint64_t packet_size;
+	int ret;
 
-	if (value == NULL || extra_args == NULL)
+	if (extra_args == NULL)
 		return -EINVAL;
 
-	no_rx = (unsigned int)strtoul(a, NULL, 0);
-	if (no_rx != 0 && no_rx != 1)
-		return -1;
+	ret = rte_kvargs_to_uint(value, 1, UINT16_MAX, &packet_size);
+	if (ret < 0)
+		return ret;
 
-	*(unsigned int *)extra_args = no_rx;
+	*(unsigned int *)extra_args = packet_size;
 	return 0;
 }
 
@@ -714,16 +682,15 @@ rte_pmd_null_probe(struct rte_vdev_device *dev)
 		if (ret < 0)
 			goto free_kvlist;
 
-
-		ret = rte_kvargs_process(kvlist,
+		ret = rte_kvargs_process_opt(kvlist,
 				ETH_NULL_PACKET_COPY_ARG,
-				&get_packet_copy_arg, &args.packet_copy);
+				rte_kvargs_handle_bool, &args.packet_copy);
 		if (ret < 0)
 			goto free_kvlist;
 
-		ret = rte_kvargs_process(kvlist,
+		ret = rte_kvargs_process_opt(kvlist,
 				ETH_NULL_PACKET_NO_RX_ARG,
-				&get_packet_no_rx_arg, &args.no_rx);
+				rte_kvargs_handle_bool, &args.no_rx);
 		if (ret < 0)
 			goto free_kvlist;
 
@@ -732,11 +699,12 @@ rte_pmd_null_probe(struct rte_vdev_device *dev)
 				"Both %s and %s arguments at the same time not supported",
 				ETH_NULL_PACKET_COPY_ARG,
 				ETH_NULL_PACKET_NO_RX_ARG);
+			ret = -EINVAL;
 			goto free_kvlist;
 		}
 	}
 
-	PMD_LOG(INFO, "Configure pmd_null: packet size is %d, "
+	PMD_LOG(INFO, "Configure pmd_null: packet size is %u, "
 			"packet copy is %s", args.packet_size,
 			args.packet_copy ? "enabled" : "disabled");
 
-- 
2.53.0

