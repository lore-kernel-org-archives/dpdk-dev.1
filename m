Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F85606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XIBP/M/C
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1DC1842E80;
	Fri, 11 Dec 2026 19:48:52 +0100 (CET)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 0857C42E48
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:46 +0100 (CET)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so770518b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014924;
 x=1797619724; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xJq5GxqsghmXGTUte96o0KN1rFX3EcSI+PXElBWMvA4=;
 b=XIBP/M/CHbJ+hk4K0yUKTtvciRpL8tC5q/lVW++e1FoxNruS5Zc1lz1Cd6Infsn2qH
 VFgyiWNq/2gAowWVev86wysi6ja/+RsXhZvJyqsbypyBaZvT3P6eTSza1UUruOWYJhZT
 1/2ur8H+2CR1MdO6aNYPkDKmzPS6scwBxquMGPkyn+NYrHetkPQIsQ2tjXNHgdvvAi4m
 UJFKY39INYpkRZv3ntoUAHo/1hx3IgKYDRNMpH3eD9M12fUeqwZuKPg0EODUCZDqODo3
 1d92QnrHJ3etkzg3Uiw84ns3MYYPHnLMPpTufcLHlqJXkzbEsgZ2aF7bBrV5oz3FIvyb
 CZyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014924; x=1797619724;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xJq5GxqsghmXGTUte96o0KN1rFX3EcSI+PXElBWMvA4=;
 b=qyKb5IkDAGFPteKOz7VFPg4gUOTZrdYhDj7iebTiP71rz0gTv9UfOKixE1SqBPUKfO
 qaQl0VDjlkEgWMY9883E3BW9+2J6LbClv4/jbbQnbNBXsQVzOmT7TT9DKYZWooOpVblg
 zzedXio+hKBD0Jen+Gw8qmRIFg3SXJ1WEiv31VJFtlFT57ebZDTOC/HcJUH9Ms8fyw0t
 GadeLKd909auGatmwThCg4OjV8R3GtgMe5fSlgX2aOR4BI6jkylJOiB0F59osNj5F7eb
 CX+WQVN9ivqKQoHumlTGAkEYlxaPxXJ0Fjmy1K08ZPELQcD9mWHBMf+xNZSDoWlke/YZ
 DY2Q==
X-Gm-Message-State: AB4q+uGCKqM8csNK9w0A5CFaHLelOdDPl6Z/Zy0njrnOKzaBiX7KaBrI
 1v90xLMkAjGRWB29rYM7OXmIZygU413cL8on+rI1CUk74O+H14k3FQ8qEw5cGZpVwJDrRyGD4au
 G7FpKbYI=
X-Gm-Gg: AZFdTZd2fkindgA+eBWLuJEB664VSBT5iXrJNO1Ejqg+0o3397Qxu492pNnE/gqQSOA
 h6z55N8M11YXBhckWvQizoIwUYhD5K8J4zHdqj7PzSvVPhRa3hNGJDTjFAv3x+Bq7P1BMDSREn9
 SpBqcQcYsgRDIySxvBnsXv5dlo2B3g7CjRf+OkpNe+MKRRn4tQqRU/bVpsFZZxEONsYnC1HZ4iK
 0qoGDGB+FHtnPLomcztxKRWFIe75SVZViI2/6NUVZgiJkt4eYGDBzZMGDCDCbYTdzpIBfMpJn8Z
 qJL6LLS86LY26y2F+3lrIoHRFl1Pkp4L17vdcY6VPOdA7YVfbjlzczKo5Qax1ff10CJITNlhJXE
 tHkAMnGg5zLzjQ1JmBCWnCVK+QQAUiwak5t2t5EMGzND7QZ3zWFRMOzdcm04VR5SyGIZ00qj9a8
 +RMcNhv+5Tf2OgvD7/UFm3GS9Z65aGtErJ9TwvNK22EUu9E8cF/Vjn86YzWXonPurGMC+UN6V4E
 8HjCxpJEiBxW3ibIFBv5UPeqIJAUqGUgeU3g/IX0U0qLXuHpz+dSWfXUDnDnDeyUttkMCg/gZBZ
 UW+JbMMO2qT7KdFhHO/W8Fma5DqliCrQeh009Ovz+n5RJBxXtdXQ8h4UmqptQwpz61gP
X-Received: by 2002:a05:6a00:27a0:b0:8e0:91dc:994c with SMTP id
 d2e1a72fcca58-8e7c47962a3mr3774892b3a.22.1797014924362; 
 Fri, 11 Dec 2026 10:48:44 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Tetsuya Mukawa <mtetsuyah@gmail.com>
Subject: [PATCH v7 14/69] net/null: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:29 -0800
Message-ID: <20261211184829.1063545-15-stephen@networkplumber.org>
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

