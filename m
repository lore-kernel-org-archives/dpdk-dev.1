Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10420606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oAV5GcUb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1BA22427E9;
	Wed,  9 Dec 2026 00:04:15 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 3E285427E9
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:13 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so2438455ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771052;
 x=1797375852; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9YMyE1LpuO9TQ7SYhvNGSaO+0HBmOit0PxGpqWPWS5U=;
 b=oAV5GcUbRsShnDFK4RicDtuCsY2gSDd9vJ4QST0tMD0rGBYWMb7T7wOu3l+EDXjE9z
 Jd0c/2kuFrT2TUcQPlHYJ4c4xeprEw2kfknzu+R+OPCQZXyJTiW8X9Ub+ngdPP6BE2sr
 xXgpmcXulcZ1R68PYQ+0chkNXnUZBmd1QryX8fHgC+tryQHS+ZYxXphDWhRbFV5a7c2N
 FPqq6gXUfYJJU0iMQuotWoMeLWYuRNEopO/+UfiUBy6T4T8KYJ000ZQ6m9rEeYqeoPWb
 tF2qMkwms+GqTMKlNMaBO1bYN6RhYOtX3DwzXGAoVG+MMmUUSRj0oyCyeA9WdGkKLiuN
 q7kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771052; x=1797375852;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9YMyE1LpuO9TQ7SYhvNGSaO+0HBmOit0PxGpqWPWS5U=;
 b=xn5VYagPefwyWYMzPZdx1++0U8eHdXbOQGkvAvn01T6YR7BfULaqCEz22fMrtVwrfy
 ZxfCQrIQF2BA+WoHWjf1tK4EVwGghLZT/s7bjwZRstxKL+PwXrTjnvlaNkypLEjq8fmP
 durRyt0IuQNyuOlTtQSzzaHmrAGPlIFaOUb9TQM99UC6SdWU0TTsXhFtf+kudknwXTT0
 7M+5IV02JwPe7O/3tcq0x4tB45TN+y1ULjnKw+nCO75osUxxxfTWuarrteof9dc3jLAv
 FJ+77IlcEzD5QqeLt+EgcNQthbH5tVIxclbTJ2cNSUtThZD4Tk7eFwyRqrLX7xJPy6Ny
 sXhA==
X-Gm-Message-State: AB4q+uENyeLnruQr831WaXdXo977oXF51L5AGJUXgjGJSWjgUZbb6m0c
 qjjtyqQpCDWPC5CXkY0VpmJOHivCn3Vr2sBKwpPBnEj1myNARupFQiGQSG6tD2P4bEsU+RLvzT/
 5lGFHqMQ=
X-Gm-Gg: AZFdTZcjS1Kfx/sYpwTxf0KBLCywllc1pF2LWqAqIICooKaeOXTnJA9pqGnXxQeugvB
 eYKdWiHpWj+Wk2dBhKFJUgqdvIZ55QqO7MMkKvXBc/GNYA4xBiboMXaURS/bUUxaOy1i9DQLd+U
 hlUZ9GDtsPqn+1MWNenJ+Hlr8pqOOi/7NdQnUabPXL319HYKFnz6R45L/hbiD5FKvlT4tvMBL+M
 +OcOp3qc+TUevru4Z6SlpraVqR8shC7mzLx2k4IiZ4JfR/KsQrx+3vzhi/q6VGQs6bcMKYRnyj1
 JoJEJxRANgx9v4XmC22/wqrM7F/ExVssZK6zHGdegEBmamVErR+qd23x2yk113nq0d0CY3aQgmF
 HUTRDrfoYrZZfl24fdjVGeNBb0ZPt0VbXrQiu6RfMDC1r8mcfJPZt7l+WbY2hR5qAkRIbAgSj66
 xtIJ4GMUdCCWmz5rOQJifdC0cYB+V5ZOU08ZcsC0h8H9AHh62EWnPzA6pofLJJtK/Gd1faFuo5K
 DIHJo/Xw5SF9gfu2r9YXFLwl43H++6gkFn8Jgk3wPoZP5fIOg4QK7gVMX4PMBi+1uSVjcjEPYOD
 PqzYaqwkzYjIsyC98Pjifpu36Z+ljqJfpOXXhTytv9lpIrkR9qnK/a+3c6F+l8Re8Fkt
X-Received: by 2002:a17:902:ce09:b0:2ef:d9b8:469 with SMTP id
 d9443c01a7336-2f42c54f6e1mr6627715ad.43.1796771051645; 
 Tue, 08 Dec 2026 15:04:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>
Subject: [PATCH v6 14/68] net/vhost: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:01:58 -0800
Message-ID: <20261208230338.1352062-15-stephen@networkplumber.org>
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

open_int() converts with strtoul() and checks errno without resetting
it first, so an unrelated earlier failure makes a valid value fail,
and an overflow which does not happen to produce USHRT_MAX is accepted.
The end pointer is not checked at all, so "queues=foo" is silently
taken as zero.

The boolean arguments only ever get compared against 0 and 1, so make
them bool and parse them with rte_kvargs_handle_bool(). A bare key now
enables the option, and the usual spellings are accepted.

queues keeps a handler of its own, since its range is 1..
RTE_MAX_QUEUES_PER_PORT rather than the whole of uint16_t.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/vhost/rte_eth_vhost.c | 69 ++++++++++++++++---------------
 1 file changed, 35 insertions(+), 34 deletions(-)

diff --git a/drivers/net/vhost/rte_eth_vhost.c b/drivers/net/vhost/rte_eth_vhost.c
index e4e90e7a5c..eabbb7833f 100644
--- a/drivers/net/vhost/rte_eth_vhost.c
+++ b/drivers/net/vhost/rte_eth_vhost.c
@@ -1644,17 +1644,18 @@ open_iface(const char *key __rte_unused, const char *value, void *extra_args)
 	return 0;
 }
 
-static inline int
-open_int(const char *key __rte_unused, const char *value, void *extra_args)
+static int
+open_queues(const char *key, const char *value, void *extra_args)
 {
-	uint16_t *n = extra_args;
+	uint64_t queues;
 
-	if (value == NULL || extra_args == NULL)
+	if (rte_kvargs_to_uint(value, 1, RTE_MAX_QUEUES_PER_PORT, &queues) < 0) {
+		VHOST_LOG_LINE(ERR, "invalid %s, must be 1..%u", key,
+			       RTE_MAX_QUEUES_PER_PORT);
 		return -EINVAL;
+	}
 
-	*n = (uint16_t)strtoul(value, NULL, 0);
-	if (*n == USHRT_MAX && errno == ERANGE)
-		return -1;
+	*(uint16_t *)extra_args = queues;
 
 	return 0;
 }
@@ -1668,13 +1669,13 @@ rte_pmd_vhost_probe(struct rte_vdev_device *dev)
 	uint16_t queues;
 	uint64_t flags = RTE_VHOST_USER_NET_STATS_ENABLE;
 	uint64_t disable_flags = 0;
-	uint16_t client_mode = 0;
-	uint16_t iommu_support = 0;
-	uint16_t postcopy_support = 0;
-	uint16_t tso = 0;
-	uint16_t linear_buf = 0;
-	uint16_t ext_buf = 0;
-	uint16_t legacy_ol_flags = 0;
+	bool client_mode = false;
+	bool iommu_support = false;
+	bool postcopy_support = false;
+	bool tso = false;
+	bool linear_buf = false;
+	bool ext_buf = false;
+	bool legacy_ol_flags = false;
 	struct rte_eth_dev *eth_dev;
 	const char *name = rte_vdev_device_name(dev);
 
@@ -1712,16 +1713,16 @@ rte_pmd_vhost_probe(struct rte_vdev_device *dev)
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_QUEUES_ARG) == 1) {
 		ret = rte_kvargs_process(kvlist, ETH_VHOST_QUEUES_ARG,
-					 &open_int, &queues);
-		if (ret < 0 || queues > RTE_MAX_QUEUES_PER_PORT)
+					 &open_queues, &queues);
+		if (ret < 0)
 			goto out_free;
 
 	} else
 		queues = 1;
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_CLIENT_ARG) == 1) {
-		ret = rte_kvargs_process(kvlist, ETH_VHOST_CLIENT_ARG,
-					 &open_int, &client_mode);
+		ret = rte_kvargs_process_opt(kvlist, ETH_VHOST_CLIENT_ARG,
+					     rte_kvargs_handle_bool, &client_mode);
 		if (ret < 0)
 			goto out_free;
 
@@ -1730,8 +1731,8 @@ rte_pmd_vhost_probe(struct rte_vdev_device *dev)
 	}
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_IOMMU_SUPPORT) == 1) {
-		ret = rte_kvargs_process(kvlist, ETH_VHOST_IOMMU_SUPPORT,
-					 &open_int, &iommu_support);
+		ret = rte_kvargs_process_opt(kvlist, ETH_VHOST_IOMMU_SUPPORT,
+					     rte_kvargs_handle_bool, &iommu_support);
 		if (ret < 0)
 			goto out_free;
 
@@ -1740,8 +1741,8 @@ rte_pmd_vhost_probe(struct rte_vdev_device *dev)
 	}
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_POSTCOPY_SUPPORT) == 1) {
-		ret = rte_kvargs_process(kvlist, ETH_VHOST_POSTCOPY_SUPPORT,
-					 &open_int, &postcopy_support);
+		ret = rte_kvargs_process_opt(kvlist, ETH_VHOST_POSTCOPY_SUPPORT,
+					     rte_kvargs_handle_bool, &postcopy_support);
 		if (ret < 0)
 			goto out_free;
 
@@ -1750,49 +1751,49 @@ rte_pmd_vhost_probe(struct rte_vdev_device *dev)
 	}
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_VIRTIO_NET_F_HOST_TSO) == 1) {
-		ret = rte_kvargs_process(kvlist,
+		ret = rte_kvargs_process_opt(kvlist,
 				ETH_VHOST_VIRTIO_NET_F_HOST_TSO,
-				&open_int, &tso);
+				rte_kvargs_handle_bool, &tso);
 		if (ret < 0)
 			goto out_free;
 	}
 
-	if (tso == 0) {
+	if (!tso) {
 		disable_flags |= (1ULL << VIRTIO_NET_F_HOST_TSO4);
 		disable_flags |= (1ULL << VIRTIO_NET_F_HOST_TSO6);
 	}
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_LINEAR_BUF) == 1) {
-		ret = rte_kvargs_process(kvlist,
+		ret = rte_kvargs_process_opt(kvlist,
 				ETH_VHOST_LINEAR_BUF,
-				&open_int, &linear_buf);
+				rte_kvargs_handle_bool, &linear_buf);
 		if (ret < 0)
 			goto out_free;
 
-		if (linear_buf == 1)
+		if (linear_buf)
 			flags |= RTE_VHOST_USER_LINEARBUF_SUPPORT;
 	}
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_EXT_BUF) == 1) {
-		ret = rte_kvargs_process(kvlist,
+		ret = rte_kvargs_process_opt(kvlist,
 				ETH_VHOST_EXT_BUF,
-				&open_int, &ext_buf);
+				rte_kvargs_handle_bool, &ext_buf);
 		if (ret < 0)
 			goto out_free;
 
-		if (ext_buf == 1)
+		if (ext_buf)
 			flags |= RTE_VHOST_USER_EXTBUF_SUPPORT;
 	}
 
 	if (rte_kvargs_count(kvlist, ETH_VHOST_LEGACY_OL_FLAGS) == 1) {
-		ret = rte_kvargs_process(kvlist,
+		ret = rte_kvargs_process_opt(kvlist,
 				ETH_VHOST_LEGACY_OL_FLAGS,
-				&open_int, &legacy_ol_flags);
+				rte_kvargs_handle_bool, &legacy_ol_flags);
 		if (ret < 0)
 			goto out_free;
 	}
 
-	if (legacy_ol_flags == 0)
+	if (!legacy_ol_flags)
 		flags |= RTE_VHOST_USER_NET_COMPLIANT_OL_FLAGS;
 
 	if (dev->device.numa_node == SOCKET_ID_ANY)
-- 
2.53.0

