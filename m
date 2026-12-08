Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BF0606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GUIJdfD0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1F0FE42DCA;
	Wed,  9 Dec 2026 00:04:26 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id C5BB342DA1
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:24 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f402a5e13bso888065ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771063;
 x=1797375863; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=GUIJdfD0+VJBmQrVGWZpYaj2PQ5f8XmY7m2iNL2EqzpRZk/rRu24WO87yH7wHtfsaV
 0wQ30XB7xXxA34MaYhlPTUSr8CjDeTzJFTByv/VVZF6i91NJZqWh1xFm8ugguDL2TlUL
 Cdjh5zLP2RNvqGGIpBcr/1YIGZNY9zm/xZc0BOny3Rf34FWvGptwvIIHenWfA18Bqknc
 pSOuCjy/8otGzoos5HbGeef2OOjhANtOY4kj4FJ8umZ0Sq2m3ec3PaJRerUda4bTXDHk
 LoPT3ddsPKoXHlw9w167AO4M1uPRG4PIrEMbnsOlLCpvmEHrU/rSeYlRBGlG4GmgjDhN
 YfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771063; x=1797375863;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8wgtM622FVDAx+Z/+fdZY+r6BkHMhX85MFwLv3lu5WE=;
 b=eohOLnOcu+CKfOX89bv6fzM1pOfd5DW0j82u8FDzz8SEojwaQ7CTf1WdV0wJDI9R9B
 K0a/dFtmgMrybnooBu02ncDovYFkq3Lsr0Z0jc7EB9uK2k38bBcS3+vadgVvna5+gph8
 +dgNPM8lJ6GRWVPbBV1uyb7A0/rUoHrbYHggq4+pnJC4auOP7xiCfBN3pXEpZH5BVM33
 Jet9VRZT7e2isrQJSmgCOtulfT8GQJ+iAoDXxCD5DwZYgktxB6ZM1B3NIoq9+PFhdbGP
 R1lG1cRtADd5FoYJbbWMe9dUkqHjQOvbMzo8bDsMh+E9QcWX41ZIWU6BxJi3sXdbmjuI
 sPgw==
X-Gm-Message-State: AB4q+uEus2IrwLcWFX2+5MxwIHCgNym8e56/mfVqBQEZlaMGviGCNYM8
 JqHd2oHvNzLTpMwy5bZd28+1spY81xnfLBhRjjVSPgq5I4S3VgEJ+YEn6gXETPvNf/rkrFC3E40
 /i5nOocU=
X-Gm-Gg: AZFdTZcG2gyQLAEwxB+X1sn6DFgWdwq217K+g/IrfLizllWjPjADyYjjBKNQtzEBbKk
 gVApztrVBaJs/TskCLDrejX4MI+lfQsuE1l6EPWCPX9P1gAbRqpEv+QZeI6fxTyfJpMIs63ZbB6
 ESq+Xm0JNeMEzFEeWKPgki2xH/qkyJf6HQB4Jc+L63R765zHCRDjOb7YaeX9Kg6fqCixXYLzvyi
 zrD6N0RWVQ7rY3KC4UmlKg9ibyrnlTuUjEqOLCf8OX+vS1YMNf9glp7vVVa8YrHysP6rgxOZxvJ
 xKTrBzIc+LnLaoaIG5c6ZskPs/zphE2cXC8Z2jUJL2p0pp8mU3TZvr545M/gz1QLFBaArrX0G/S
 PNzLvVUxkh7kiYTjL+sUG1pVch2OGuSkkIH9zcdD1L20gOSBa0ciOrPiIoN4svexJ6fBi5eVsCg
 yEY3blUoUJAE3NO1+Oh0ZPPsb7s/ymmF6oxngy1aUWFDca1JzUgD9pOdTIqXl0S+zNbiRVX01/B
 1LfZ8lxzTIoxlM8MgoZrJgDCgjfrM9AwFo/yf6DWGfPQldkFVLIEDvCKLMiwwu/CGbV0W9J36Hq
 ozR0RGyOMhN5KFkSGv2mPDR1ju/IfbJaXny8+9fVk4V+kaNtg7GnsAwfm1X6YgnnAtfB
X-Received: by 2002:a17:902:dacc:b0:2ef:d981:9576 with SMTP id
 d9443c01a7336-2f42c53b6f4mr8339645ad.54.1796771063272; 
 Tue, 08 Dec 2026 15:04:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v6 23/68] net/ring: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:07 -0800
Message-ID: <20261208230338.1352062-24-stephen@networkplumber.org>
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

