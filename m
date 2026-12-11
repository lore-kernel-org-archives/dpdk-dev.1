Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DE4606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Yx3iz8dK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A40F942E91;
	Fri, 11 Dec 2026 19:48:53 +0100 (CET)
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com
 [209.85.216.51])
 by mails.dpdk.org (Postfix) with ESMTPS id ABAE242E4B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:46 +0100 (CET)
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso610682a91.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014925;
 x=1797619725; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9YMyE1LpuO9TQ7SYhvNGSaO+0HBmOit0PxGpqWPWS5U=;
 b=Yx3iz8dKkYoaOSZY7XonH0pyZmHfo/LGtasf+JMw8K4jKtLYsw8Pbvw5D3GDPE1mso
 dBqlOWISTjtm0o82ZQalsmH7a65iMCByu8M+OAAmwcxBmzQiV3n9/LRLYVfTxY72635v
 YQ3lOkhyx6xfhR+nAv0a43kBwndhnpN1Pj/SLTdbVdMAJ2XIrI6nn3FLIcqx0296aYtw
 gNsG/fGKcOsUOGgykVQ0xH9EkvjBp2XKBNBnbniNTnIztjj2qInYCRHhxwQZdJ3C0kOA
 yHX4dgebXWRMoBgvu1u5GGJDXHhuIhpVlNpH7pKybbK0GZZh6cDk/i5DmhxUt5lDXXs9
 GV2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014925; x=1797619725;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9YMyE1LpuO9TQ7SYhvNGSaO+0HBmOit0PxGpqWPWS5U=;
 b=dC8lV0O9NxFwCWeIrIlqkftEhD3zrDy5rGxeupH23CRDlIQ0z+kdGFpLPHk3SZDOSC
 pERWiFqVAzRfdRm/bCxgT1ChpcP2lbNL2eXtSDtK0T4pNRmDMD6tn2+zzWH3cUc7t0eZ
 jBEUlvM7Ndrk3ElURqP2jhvet9Ge004H6xfrbLxQ6uqHbkNwfOilt1S6WTsRTfi7oszJ
 mZaN2iPxGLlDKJNEufvDb9Y2A3EH1mhYdcgCQNqWuzF7aXHQf3EwqcngCy8cna/v8mir
 3BBJUIoAriizQevfKCeT5p8aoxEeOSssufpRsQYjBhcT5TpIQph4hqQ82H8Bc122e+Xh
 VBeQ==
X-Gm-Message-State: AB4q+uFxiwkHi5w/S4FVr2jNg9PVbNYyW8YOzMlgedQM/Q13W4oNpwWX
 Q/yQ4V+rbVdVXxRbzRgbME/fZeCV3VTz51rRZe7vQvCnSbCmyAmmSyTuLlxQ/IETlM7fx087S3H
 +Q8J+hNA=
X-Gm-Gg: AZFdTZdsvtwlpU6SSN8aXsouET1Ivy+ZQfYmwVXftE/hkY69FXfCRoyqeLIQZ4CO3fl
 /II2M+HmC2fUm2cexvFJKpGDZ3QA+88uQUzFVREjW1l1KcwrHzwfzyaoKinyyv9ktO3hosNs5X6
 b9ValxyB7qWXpDHClhM1mnK1FXOauzcRz13kqq2UUNX+4fn1rtayv/hZoPmbh3HHNE8kUM9v0oI
 UEzba8lW1qaeHIvh+xqUGZO0BdRprD7BsAW5sTkIWEz1vY6caPBccaU33FLguMB5zNyPF1gBEqe
 aqphAztSY9epb+404Wcs3EStPDxXjld4zfdQCfwWTCrszn8qV1n7fcDLwo8ByXSFNUDAYD2Zjco
 +2rd9vHV7OUONEgRiiXrhHenHS/ch3yIJw0CprASiF0nSoTLr5U8UHAICZ54bR3PkTBB05svRQ9
 RH8PS+Zi5frjmfkYfYNE7CpP+6K8gdpAAuh7230Pc0zvXbCO13WCxx9/j7jILK7KkoJp/8kYqiT
 R6hUCJpJN7TEOGFb9CBffJxEStGr/ahfpDQeOIGAXdA8FnUsRPP81R3qr8phDv/1s7+9grrxdgR
 h1Pf1//L4mGc2H0VcVRKziauvHJwlBqLcnOxZnY4tI1bKVaWjgcI/CZqi35f1CxPNU1o
X-Received: by 2002:a17:90b:4acc:b0:3ab:2d17:51c5 with SMTP id
 98e67ed59e1d1-3b8ba1c30a2mr3051804a91.6.1797014925120; 
 Fri, 11 Dec 2026 10:48:45 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>
Subject: [PATCH v7 15/69] net/vhost: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:30 -0800
Message-ID: <20261211184829.1063545-16-stephen@networkplumber.org>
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

