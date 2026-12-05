Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FC2606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b5v7R9B9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E472242794;
	Sat,  5 Dec 2026 21:52:54 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 5A6B940EE6
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:52 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso1352126a91.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503971;
 x=1797108771; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=b5v7R9B9C6VpoAzfEqc0ITlPVCeryvogb9OBYry3HuadYLRpFRyq2iDiGqSKI1DpR2
 Dxutmjn4dOmF04sXysfDqhJ9sNYXo4RpfZ2zYpCvBlbQuSbZG1LqD3wAtVI0vb6M2jZm
 LhxFWZNlAusnF9PH4h4Lu7ZKrB0e5BAlvbG3NXOSKowk5hNFToBrrFRSgZX6m7+KVmHf
 e7IhFuZqC0opp3gF9cqHwPIELOVdUoa3/k+CvCBtV+PZ3/225pkfE7O/LE0znl7X8PNb
 U/9UprFOYjwzrqwYpwCLUVoykoTMbYCggJzOvSFirt33CFimntf3DbnpGyxAgbke1aD+
 Lxbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503971; x=1797108771;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=HXbwLw3tk8kZ0pK1G0XF/5NxBpIBRRxNBv9iWeZvjOyGQhjxiBgeGj7FjR2dSgYFSP
 N/BSyYJYhPGXGjPs+2tBffj/lLfhKxQ6izWX7x2JuvhkdfD86ucM8HEDJrzcKX5kr1om
 BQEhnzvrGLH1wjPLbqu/tDxbWyHc6p5HG14kFK8WpvLFHBOjSPU2jNr9OJ0G8HXXUsD+
 /ukhOpzM0yWP4ekfA9R43cmf9w+sNAIaazl23y3GOltIi8IxpVd+kRPwdfjPu9SovP3/
 qUYXTHT7ubOOFdDfFKyWBSg7iEr3heB8KTC/lAifLksash+Ez9iP6X/CCvyuzVu0zbO1
 giRA==
X-Gm-Message-State: AB4q+uHBoaiAzFALxqtbM4MbI606o27MA+D++iDvNqP9bI0sRGIaWg73
 LOajTbik/gG+nPdCgLbiokCz+89TNMpeiA1TUOh/b7HDznTisNAr8DRgEnmqlwhZqkjal3757RD
 6kLFBmCA=
X-Gm-Gg: AZFdTZf89Cko4atzlWscLytgp3ytzmsGEvIUAyS0omVMiLAbi+lyqp7TW3oKVXAZj10
 e7UkfSRlcmZQMv/Bh8xHnybmoQTzr9+3n1W3pvCQsXO979l+LlfwmsKIgNXpipjb/P+YSbvnYbK
 iIBaE9BAOIu7NUVGn573ZHK+qa3wOWLHHRhdXJZnrSX542rwE+VHMfy0T0XiBpBLcbgSnQk4t+7
 iLkvIKvqrC7o4CPcPX1YszU/GLf3uZWjTGL0e8qyaJj5/Z12kKBbOizqi2vma3wh+cOCYUzJxnK
 3AlCO+HpZJMO6ITB0y5Dzjnf3Vx8oilNajUd864RS6ew+sXSZX/oRsgiY7P6/rK8Y2ZZs8nM1qW
 4Cg7gIMritSauijgyTbKKbqa+WT+yd0HtydOeL9WtwerZLDBVfawW9tYjP+wSjK9TU6zrj+xV88
 yRk6Rm22vNIWpswc1ub0uZ7dLF+RcMURsxv79+SzMiJV5NY7EoJbOTKWPlFSymytH6Vp7jnTnw3
 ApIxkKneeV2zZ+7l1G+d6iIhTSki1lqHSHGoDpBpePLyiDuBl2hRUzCidADTbFqKNCVGESMGiuM
 KzCDsAofoBluob5XBDpU28xorqd6SPwuXw2iKk+rk7/w6hVINme21a5Pkro+Ez/rDt5tUItl5Q/
 0QcSmzs7tk1KFug==
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id
 98e67ed59e1d1-3b5e06a46b0mr5986100a91.52.1796503970866; 
 Sat, 05 Dec 2026 12:52:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v5 23/68] net/ring: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:54 -0800
Message-ID: <20261205205221.1131118-24-stephen@networkplumber.org>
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

The node number was converted with strtol() and checked only for
trailing garbage, so any value in range was taken. A socket id above
RTE_MAX_NUMA_NODES was accepted and failed later in the allocation.

Convert with rte_kvargs_to_int() over the same range as
rte_kvargs_handle_socket_id(), so -1 keeps meaning SOCKET_ID_ANY and
anything above the last socket is rejected where it is parsed. The
handler cannot be used directly since the value is one field of
"name:node:action" rather than the whole devarg.

Report a strdup() failure as -ENOMEM instead of reusing the empty
parameter message.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/ring/rte_eth_ring.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ring/rte_eth_ring.c b/drivers/net/ring/rte_eth_ring.c
index 4204e1d661..974c5f0f97 100644
--- a/drivers/net/ring/rte_eth_ring.c
+++ b/drivers/net/ring/rte_eth_ring.c
@@ -579,21 +579,25 @@ static int parse_kvlist(const char *key __rte_unused,
 			const char *value, void *data)
 {
 	struct node_action_list *info = data;
+	int64_t socket_val;
 	int ret;
-	char *name;
+	char *name = NULL;
 	char *action;
 	char *node;
-	char *end;
-
-	name = strdup(value);
 
 	ret = -EINVAL;
 
-	if (!name) {
+	if (value == NULL) {
 		PMD_LOG(WARNING, "command line parameter is empty for ring pmd!");
 		goto out;
 	}
 
+	name = strdup(value);
+	if (!name) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
 	node = strchr(name, ':');
 	if (!node) {
 		PMD_LOG(WARNING, "could not parse node value from %s",
@@ -625,14 +629,13 @@ static int parse_kvlist(const char *key __rte_unused,
 	else
 		goto out;
 
-	errno = 0;
-	info->list[info->count].socket_id = strtol(node, &end, 10);
-
-	if ((errno != 0) || (*end != '\0')) {
+	/* -1 is SOCKET_ID_ANY, the range rte_kvargs_handle_socket_id() takes. */
+	if (rte_kvargs_to_int(node, -1, RTE_MAX_NUMA_NODES - 1, &socket_val) < 0) {
 		PMD_LOG(WARNING,
-			"node value %s is unparseable as a number", node);
+			"node value %s is not a valid socket id", node);
 		goto out;
 	}
+	info->list[info->count].socket_id = socket_val;
 
 	strlcpy(info->list[info->count].name, name,
 		sizeof(info->list[info->count].name));
-- 
2.53.0

