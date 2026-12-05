Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B36606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IhRdxEZw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D82640DC9;
	Sat,  5 Dec 2026 07:26:18 +0100 (CET)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by mails.dpdk.org (Postfix) with ESMTPS id A741340E96
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:13 +0100 (CET)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso752250a12.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451972;
 x=1797056772; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=IhRdxEZwROZCrrWRJpYIGQO4eCmEKzFu6wctzMiXexq3+U0upA+pUDf14ceM8cuiln
 pBxw/sQKmxlBzn+VkJCxKhbIkVpeUBhb2avSbDvxuIa1ZTdpr+9dBl8gXM2Sfk1E0PvO
 hILXdtJFI79VuwBoZqIDQTFnyv+yJia+wOno72ipw8MXEXOzrJZY8fU7GYAsCOlRCkgS
 RjuNwaG5mpqfUCrPDbVaaU2YvCv7OKfpgX1lnyMrulrKq3XSIuojk/Cy6KoOe9aJ1TCW
 viwhvczo5xHlRtgsmXA5l3GklgJcYF4j1O6XM+FcRm/gn64AqZQaBGyQPlgURxV2t5Zw
 ly8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451972; x=1797056772;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=Ps2qa7TlgGmj9b1QsKvcyUbRPtLUU5azNW5oPT28VsahAAndoR6yKPH1IAYy7E+o2h
 7OHRmjg/KF/fKafmZkG670Qi+WvUzHm4SL2YJdpTGxh6oZm+NFKVEdOW+3fdIhF5d6dB
 t73vW4iv06w3qlLzGw/AY2/HqZeqrZWeYh5N4QPv3LyHR8gAMKmfoyXcj1aLmE0jcULA
 p8IttDUoljeqwNhJi3X0S4jq0Ms09+bgxDQnjRnNgaGoJ5CXFvmeH2wXSNOyn/ZOJ2Wc
 nUep6PQkqLBS40nNz7aJNMba2vp0y/cbAvSuBAjjyhyUhZ78zlppL0Bg1cUasheHmG0b
 Bepg==
X-Gm-Message-State: AB4q+uHoRudRfLqLzBUHztKKZWdPMNAjK5pNEvTBHPMUrpN+y2VhxVN2
 opA0H148/9zSuA1eTfsF69OWu42hMpPntsck3uMx+mVa6DTQRmOsLKhsNTNEwq4AMcotgb//d0O
 a5gVko/w=
X-Gm-Gg: AZFdTZedlCDVVB/NiOOuV+rv/d/V869qEcOe8WE9WinDX1pROuEM68HRi34D2N3Sd8V
 jX3vg3P8J66hNJQXxbodNv8KWOuykhheqdjVbbgWjsEQyzybuHIl+ZeJwhGWn0XR4qDxLIMG78P
 bPy0BtLsL7sWzJQXN7rJROIUZfJhGRtgrXgzP8gkYfH5zDxe+Adm1CXfFBfic81Z6rGtlD2Ii+Y
 iNYP4sko4Qc/8Qw9SfH6Kd5fWyX+8PG+VXbjCMuW0mHsgMgbOHHUvlyWLPHwhDjQbv6qSK2ZyOl
 gur96HNP6jHbo59IYUKPkmwi4zOgw0VwD8WLRqNb/cQ0GC+t2dLyAMK/ryD3zNui7lHGB0lTfZ9
 /oaFBGB7BU4h5bo13CLegbMx0HQTUZ6vsoCwf6ZvtZDSqr9isdgH/W++uK126TOkMN2/J/iqyj7
 e2romdQWPY+JYhQvk82NAznajPDx7VwH5h71h3VcCdIJJ25oCUuhCYNm/kW69FAn0Pkz7EG6C1P
 XoPVhLKdk7OHUOlExeP8haZr3IMl61hUsgxHv7W+OPP4nfaI+Es594B6xe12diHYpOLH5eEPovL
 OyOAjJsY4QckfzRcbcVVp2k8rIqe1lFWG+J8ozwr92TeliVqN6yCKvO5zEhNF1CzSPy3v32drzB
 wBBijxs5AfZFDgA==
X-Received: by 2002:a17:90b:4c41:b0:3b4:97f:8fc7 with SMTP id
 98e67ed59e1d1-3b5e05d78a4mr3948617a91.12.1796451972093; 
 Fri, 04 Dec 2026 22:26:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v4 23/68] net/ring: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:00 -0800
Message-ID: <20261205062551.19553-24-stephen@networkplumber.org>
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

