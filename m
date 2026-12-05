Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35684606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e+lc8wEn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BBFCD40EE1;
	Sat,  5 Dec 2026 07:26:10 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 9C91940E49
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:06 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so1108823a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451965;
 x=1797056765; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9YMyE1LpuO9TQ7SYhvNGSaO+0HBmOit0PxGpqWPWS5U=;
 b=e+lc8wEn/JZBALTcmA7/09mNMSp1x4mLm8KLGdTG1eLFY4DXc4JPuuDKEtY+6+Kc0o
 tAAHSk0Z+XQyU+O4yeko+LSgOt4fXZ+jeV4t2xXN9txS+WDsAcNGk2N6QbzMNDthVAwJ
 Uu8m5oGYwiflQq+xL76LFVXxpHE/Wl3QxcT6YFSBK/U2J8G5yJeQ81AbOLkhau4x/m+I
 44sLw8fIlVGl2l1Dhnuwby1f8xh798BiYaOBwKW9dk28lk3ps+TFsYlgEJma/drohp3Y
 Y03K6jLRZJS+M5PamjyNSoyriadU9ZnsqybQz/ZouLWERvzta+em4q3goxTh9fEDjbCA
 +LkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451965; x=1797056765;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9YMyE1LpuO9TQ7SYhvNGSaO+0HBmOit0PxGpqWPWS5U=;
 b=CirDFOii/aHw08yhSZK0ru9F7pOjx0jqRcHMnABf30SPbfxiCYW81FkwWEZyFoh/jQ
 5rrhXaVtqM8CUmyw4l2emZvXG0HJV0yqcNQzwnluX3yQSfMsyAmUyc2rCerGOrL4BuXB
 CwjKyusouBvCBP9RuX5Ry2tbLDj7kiqseyT74bJmgmXxigDMqeXRKrI4sza6fPoKDInV
 VOAJ300HdKLt3KgK8EXpom4x/N4qVZvYAJP/q51E4sjwAYOSkRBztus0mbqnmnnLg3aj
 MdSSa5hPqcd/VE8MrSfCilUIq4hfVLgYUmlYIm7eJDNyd8xgYxZ5ugaMIajLXHq6nDS1
 +16Q==
X-Gm-Message-State: AB4q+uE4yOUHAk4rO/PaWQIVOPnOvkBrsyVcf/qtKAyXtlwLYvHsDX21
 0zpb+WozrLzVPlqJkPOZ7eUfwc1IPuZdgyvZHuf+osVrM3dkyoVO7aV77WqpK1Ur/rPM9Q+aiQo
 ZwZ8T77M=
X-Gm-Gg: AZFdTZfBWx8PM+zwd64E66gIOM//1jkM8ePZZgnhj9d9URmLDwhc0Lmh75a3pfcb3jf
 01CewDxGcX8wx0LDgq9/+PDhxHAiewNI+fMG6iRgtVYxmJ8fNAb3Ej0ZW9HqUask8JNUE4Kdis3
 lxm2h+hXyALX29wTQu/2sePBOyManflrp4NAiiTq04SSBJpXKc79dEOA++zmR6MC5i/dHeE3C+O
 /q0eeFqdbq7ixMz2aXY1v4fcR0dvgbhiXMcg8wFw13KYH/zuH/vkVSXlW3AW6ope34nbaqfDOcZ
 6ZKfk5udo5oSqXIqf07/j3hKduNGqaQIQ/02bptseqMA89XEerfPwJfbKZbbSb7IEq+Pupf9Dkt
 RTa8wShSc7xDY2LbOu9+RnNpQTNLs6KuCsT/tjhv8PKi4Nb9X3Xj5rICTwmE9hvDOWSGxmkDdoM
 ln/Vj9W5aL4d/B2OkCM3J03GChbbPDFlox33H40dKnJPcaZWGv+BbQtnmw9+OfUn9H424tXhIDR
 aXf1Nkj0wNjRab5h84S+IL9YJz5MWlufGCZRh7iTXdgKQPBUk2jnH9qk9WrSHvxo6SAsHeu1GE6
 lH2/J5eG7H47OiVD6CHZ8FeBVORaYnzw5tiEjRQ4fsBB6jCBYpTr0xrgX2EpETjB9S6W
X-Received: by 2002:a17:90b:3eca:b0:3b1:82fb:7e03 with SMTP id
 98e67ed59e1d1-3b5e0653a1bmr4062706a91.11.1796451965070; 
 Fri, 04 Dec 2026 22:26:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>
Subject: [PATCH v4 14/68] net/vhost: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:51 -0800
Message-ID: <20261205062551.19553-15-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

