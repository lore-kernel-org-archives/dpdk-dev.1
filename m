Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBEA606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nI2zNjko
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D709D42ECC;
	Fri, 11 Dec 2026 19:49:01 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 8D0CF42E48
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:53 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b8b7bc139fso442493a91.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014932;
 x=1797619732; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=nI2zNjkowCgzkRZX2WsuUvuxYz/oih4aUStZlGS0YB9o22OVZECmzbP2+CxGkD8NNa
 qlFUDT1PQ1BI23xwiEEGNKf58n0ysrhzNOlVymZ7uOpF8sEPJJXiewtGt6TVdBZ37eFI
 ibICHz5CVC/uEgVkVp78oK34PpD2vl93G+hM6PtrwyjXi1SGqpOq0mBepbMiYw3YeWdO
 HeOOgfW37Oxmp8pTAJ46m9Ylk8MUSaYFrERLRtYpHtWG7e23kB/BUfnxaIxzZeAy19Gb
 yUCCYphsEiSYXdlpjOgA5JVqg79fOLiKZax83AnTFzCBcdXDHrIjo54T39inGSoD+HmZ
 z1Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014932; x=1797619732;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=ru2inKDQ2fj3FJdhd1sRnTv6PIGh039WW7cBU5WDxdVhLQOmyLeTWLxhH9fP0nRmrJ
 qzo71aiIHvwKslxcyYFDnTthsKGjTPuOkGmUi/+8ZzcFk/gVLehc9wezAQYwxzx90P+C
 vDz70+qcdMAIz1y9mgEWnPO7iXVl+PT4aztsy+Lzyu2mNABLQIfNOFRGYcYlAaODWJ6f
 MGXq5XaR0NrHPVrF6wS2yWriX4/jsZhLBXsKhMrSr3KSaBY77OQWqGf1Wxs6T6+kCvuy
 U2WCoWtO7avDR3OCGOHBeBmOg8/hPzV0FRt3BvN/BGqkjlzofOqG2O00oNkp1y+fn9dm
 6cQA==
X-Gm-Message-State: AB4q+uF0QlJkrW7O2zjTT6kZO0+b3zUYhGCCZAPGEeP5r6MqRaicuQWw
 94p6Z5I+K7Z2Cr3VucoZb/jZoBo2UjKNYOtJcCO7rT3Z/XiYMCta+ybD03HxAbXpdZC1zQJjALz
 DfR2HjNE=
X-Gm-Gg: AZFdTZe6XeVBsmh5blsX/+fNpJB42GKPJHrtFd1w3gfTWFl3ttqzLGws4E6wMLOjNzR
 xCdYe7Sen+kNc8kpbw+Ze+99GduuPhNBnMidtaHZXt5aWYRcH4IltjOWbLAJkjbWzxj29JLQ2eA
 kec0RUr2tkfRCYC7KlBDcFUqaNrVwFU0ZNQ4dipD16vN7NZe29iw3GAuNUG6UIru/jQcU7ZvuEN
 QxZkQtkzEtcbd11KiMLxYOXGBQ/DthbAUVeADB+gh6QoQOa/vskWHrhzDh6pJ6pBPKk1mva/LDK
 74xEOk3v8ukT5NgEz09ZGqg/gc1ORoK+zeQl7di0fve27tftvOPGsQQRfLTF0EYqVAmHDH+8rrO
 4+gJrMHjC+SRrekuMhxLaOy15OaQJmLRLl+KXKBFdxeJLy31e9vwmycla6GvAedXEgPkNScTfh5
 9JQhk5klImlj9bYvStVN6pawa4Doz7+sOJvvaz0qpsVOi9RS5g7jZ7dt4T9Qwv4p/SFTn/j1WRZ
 OrwlqDTFP4N4XZK5G+wINZZ5Ij8iXXcw8x7Y8m2/ebzt5VjExcLx3PjqTfrSq9JexCc4T4b4Lol
 zRSJ/JLBQ/GLbx+gFHL1Q7gKI2/lvOnC5FxWJtDCCNyJRcN7lV5cR/Z6Y0gx52IXHkO/
X-Received: by 2002:a17:90b:1f86:b0:3ac:a521:953 with SMTP id
 98e67ed59e1d1-3b8ba857f37mr2910116a91.46.1797014931973; 
 Fri, 11 Dec 2026 10:48:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v7 24/69] net/ring: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:39 -0800
Message-ID: <20261211184829.1063545-25-stephen@networkplumber.org>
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

