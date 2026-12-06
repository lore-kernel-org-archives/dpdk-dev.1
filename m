Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26128606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 20:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XmYfrxWP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 82F6C40ED9;
	Sun,  6 Dec 2026 20:59:54 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id 6A31F40F1C
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:52 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b51a9606e8so1866823a91.3
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587191;
 x=1797191991; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ysFRpeSySdmPaUIjD2OCFwarCQSYKi8e3wyr0oA/mJs=;
 b=XmYfrxWPoQqy2XFzTK/v2uJh7qmipTeaGS6EPbz8uh79smTTL2N6+EVFmW2b2Mf4Jq
 YdHivVts9DMdzmnqy8QPBZECDi0JJhljLaH2C6FjUljF9DLcF1wmM2SjWy93EVgv6HRD
 nPFF+cB1MgR1n0A9fOPCkLc/OtCqkwMvlI4iYiWroE8w9ZFq6vgVBpwAecATKD0xobH8
 FyrCgWn2/yC+Lv0YHQf8YPw6OaxvQUv3PDhAoPSuOHp/0rYXLMdhp4i2eOe/RpKgmkQh
 L9hvx+n6NWrAbSiCPFUdevnHVIICuQSWTKrMUfBtLr1zkBzr6IU7a2i9wTm+NrViNzwe
 GwWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587191; x=1797191991;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ysFRpeSySdmPaUIjD2OCFwarCQSYKi8e3wyr0oA/mJs=;
 b=nrxqW+3fEi1BogHCrdQPFcWo7O93MGv/EcukaNEm1kDn2ORKChBag24b+VUXwvgIaO
 XfPuqMklrmgBl3e0aAtcu1MhA+OrGVJYd5ZV/exflAxaWDmX9RpSZm9F+cYAthl7xmIS
 EVlXCqfJBjCxj72AVYpjRw4QdfLWuYpxLQR9EG8z9XQh9oQnTqyE5TBozjGfnLI83DHo
 9N9VSEJgta9Ajnkz2IVQ3KCNORGdCPOuqTQq3leyCpb0llVU996c+iy49W+R7TqtDD50
 nVx/a6HPtofZ7xdeiTjYx8bV5OeRp2a1pnuex4yggXXwLjRJpbuiC/U/RdtUZhg098yw
 R3NQ==
X-Gm-Message-State: AB4q+uFRNOHlYAcv892Hiat4oR71OfsqCw6FJScaJsZ3GPyZl9HF/krz
 rci5GFUFFzEutxAtvDbCkURP2NoLnuWyGxl7z+nglIB1Ao35JGKBU3fvh2UtIjzDADABRXVRsWg
 NDrs4
X-Gm-Gg: AZFdTZfH71jsugW015XYJYTe8CB608SXOV7gb1LxN+x7OX1gF4IV8tk15hYa9huuVzJ
 sSzyAe6oaau3bNHRzTmwWggcVuL2YBLEw/K5+0dCtr2aUudTcxce4AmufL5Jx9wKdV4njEUoO/S
 hDjJyLCSAT8gTG6QCJsW5ITtpFCkNySLagbDOLCcYjaqMvvAG+nj/aH13+9vbajDS0zzx7ma4AO
 qLq1HSF+avhfQtMuuqk3zDDuk9RmKjYtQ0YcZzwXIgbNTdBUd8x7LEKq8HlLqBXwiZED1ptQ+GK
 /dlvBz7e2qHSL6QCDibEmUTxnwIXFeCVVbmRJtHDR6DrsArtZfncdHx5Tzc9Ch/PRaXuNOA7t60
 xDBFE8H7YdsLiZrXj/0NgdQiBwQKCgId3MrB3vHmmQK7SOrPDvTrSAXi27+0FpkmrDx22yb2z7G
 Bqv8Xs4hnxm+dECxovXLoqhRzYGNb+wqzH2uj05awZf/o76fZgMDONYhluf/dMyUsrjhCrbzaeP
 quJe5iKTx/VIJ3ryborx0GqInrt4J/FJzctpX4aFbIHQb3o9akySQg73paBzdgrRnoTxOaK9ZrH
 WQfTKrIdX8geB1lOTBu8ciQ/KHfQ3ewwyJefMNXGdHabomYuIB4XgEg8yKeIGPRZPwOJ
X-Received: by 2002:a17:90b:5886:b0:3b0:9a2e:b494 with SMTP id
 98e67ed59e1d1-3b5e0699908mr7882245a91.54.1796587190809; 
 Sun, 06 Dec 2026 11:59:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:49 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v5 7/8] pdump: report secondary process failures
Date: Sun,  6 Dec 2026 11:59:12 -0800
Message-ID: <20261206195937.3185438-8-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206195937.3185438-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261206195937.3185438-1-stephen@networkplumber.org>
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

The primary broadcasts an enable to every secondary but ignored the
replies, so a secondary that could not install its callbacks only
logged the error. The client was told the enable succeeded and had
no reason to clean up.

Return the first error from the enable replies. Disable the
processes that did enable, so a failed request leaves nothing
holding the ring. The undo carries the request's ring, so it only
removes the callbacks that this request installed, and a secondary
with none left is not an error.

A secondary need not own every port. Report a missing port as ENODEV
and let the secondary handler treat that as nothing to do, otherwise
a process started with a different set of devices would fail the
enable for the processes that did install callbacks.

The client has to wait longer than the primary can take, which is
the enable broadcast plus the undo broadcast.

A disable reply is not propagated. The primary has already removed
its own callbacks and a secondary started after the enable never
had any.

This depends on the IPC change earlier in this series. Without it a
secondary that never called rte_pdump_init() does not reply at all,
the broadcast times out, and every enable fails. Both patches have
to be backported together.

Fixes: 278f945402c5 ("pdump: add new library for packet capture")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/pdump/rte_pdump.c | 85 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 71 insertions(+), 14 deletions(-)

diff --git a/lib/pdump/rte_pdump.c b/lib/pdump/rte_pdump.c
index 6b1de5c3ad..b57e4a7a33 100644
--- a/lib/pdump/rte_pdump.c
+++ b/lib/pdump/rte_pdump.c
@@ -261,7 +261,7 @@ pdump_tx(uint16_t port, uint16_t queue,
  */
 static int
 pdump_check_queues(uint16_t port, uint16_t queue, uint16_t end_q,
-		   bool rx, uint16_t operation)
+		   bool rx, uint16_t operation, const struct rte_ring *ring)
 {
 	struct rte_eth_dev *dev = &rte_eth_devices[port];
 	bool all = queue == RTE_PDUMP_ALL_QUEUES;
@@ -297,7 +297,11 @@ pdump_check_queues(uint16_t port, uint16_t queue, uint16_t end_q,
 			return -EEXIST;
 		}
 		if (operation == DISABLE && cbs->cb == NULL) {
-			if (all)
+			/*
+			 * An undo carries the ring of the failed request and
+			 * only has to remove what that request installed.
+			 */
+			if (all || ring != NULL)
 				continue;
 			PDUMP_LOG_LINE(ERR,
 				"no existing %s callback for port=%u queue=%u",
@@ -486,7 +490,7 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 		PDUMP_LOG_LINE(ERR,
 			  "failed to get port id for device id=%s",
 			  p->device);
-		ret = -EINVAL;
+		ret = -ENODEV;
 		goto free_filter;
 	}
 
@@ -534,13 +538,13 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 	/* check all queues before changing any */
 	nb_queues = 0;
 	if (flags & RTE_PDUMP_FLAG_RX) {
-		ret = pdump_check_queues(port, queue, nb_rx_q, true, operation);
+		ret = pdump_check_queues(port, queue, nb_rx_q, true, operation, ring);
 		if (ret < 0)
 			goto free_filter;
 		nb_queues += ret;
 	}
 	if (flags & RTE_PDUMP_FLAG_TX) {
-		ret = pdump_check_queues(port, queue, nb_tx_q, false, operation);
+		ret = pdump_check_queues(port, queue, nb_tx_q, false, operation, ring);
 		if (ret < 0)
 			goto free_filter;
 		nb_queues += ret;
@@ -602,12 +606,13 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 	return ret;
 }
 
-static void
+static int
 pdump_request_to_secondary(const struct pdump_request *req)
 {
 	struct rte_mp_msg mp_req = { };
 	struct rte_mp_reply mp_reply;
 	struct timespec ts = {.tv_sec = MP_TIMEOUT_S, .tv_nsec = 0};
+	int ret = 0, i;
 
 	PDUMP_LOG_LINE(DEBUG, "forward req %s to secondary", pdump_opname(req->op));
 
@@ -615,14 +620,34 @@ pdump_request_to_secondary(const struct pdump_request *req)
 	strlcpy(mp_req.name, PDUMP_MP, sizeof(mp_req.name));
 	mp_req.len_param = sizeof(*req);
 
-	if (rte_mp_request_sync(&mp_req, &mp_reply, &ts) != 0)
-		PDUMP_LOG_LINE(ERR, "rte_mp_request_sync failed");
+	if (rte_mp_request_sync(&mp_req, &mp_reply, &ts) != 0) {
+		PDUMP_LOG_LINE(ERR, "rte_mp_request_sync failed: %s",
+			       rte_strerror(rte_errno));
+		return -rte_errno;
+	}
 
-	else if (mp_reply.nb_sent != mp_reply.nb_received)
-		PDUMP_LOG_LINE(ERR, "not all secondary's replied (sent %u recv %u)",
-			       mp_reply.nb_sent, mp_reply.nb_received);
+	/*
+	 * A secondary that failed has already undone its own callbacks.
+	 * A process without pdump registered is skipped by the IPC layer
+	 * rather than counted as a reply, so every reply here is from a
+	 * process that ran the request.
+	 */
+	for (i = 0; i < mp_reply.nb_received; i++) {
+		const struct pdump_response *resp =
+			(const struct pdump_response *)mp_reply.msgs[i].param;
+
+		if (resp->err_value != 0) {
+			PDUMP_LOG_LINE(ERR, "secondary failed to %s: %s",
+				       pdump_opname(req->op),
+				       rte_strerror(-resp->err_value));
+			if (ret == 0)
+				ret = resp->err_value;
+		}
+	}
 
 	free(mp_reply.msgs);
+
+	return ret;
 }
 
 /* Allocate temporary storage for passing state to the alarm thread for deferred handling */
@@ -682,6 +707,17 @@ pdump_handle_primary_request(const struct rte_mp_msg *mp_msg, const void *peer)
 
 		/* Can just do it now, no need for interrupt thread */
 		ret = set_pdump_rxtx_cbs(req);
+
+		/*
+		 * Not every secondary owns every port. A process that does
+		 * not have this one has nothing to install and must not fail
+		 * the request for the processes that do.
+		 */
+		if (ret == -ENODEV) {
+			PDUMP_LOG_LINE(DEBUG, "port %s not present, nothing to do",
+				       req->device);
+			ret = 0;
+		}
 	}
 
 	return pdump_send_response(req, ret, peer);
@@ -701,10 +737,30 @@ __pdump_request(void *param)
 	PDUMP_LOG_LINE(DEBUG, "primary pdump %s", pdump_opname(req->op));
 
 	ret = set_pdump_rxtx_cbs(req);
+	if (ret != 0)
+		goto respond;
 
 	/* Primary process is responsible for broadcasting request to all secondaries */
-	if (ret == 0)
-		pdump_request_to_secondary(req);
+	ret = pdump_request_to_secondary(req);
+
+	if (req->op != ENABLE) {
+		/*
+		 * The primary already removed its callbacks. A secondary
+		 * started after the enable never had any, so its failure
+		 * does not mean the capture is still live.
+		 */
+		ret = 0;
+	} else if (ret != 0) {
+		/* Undo the processes that did enable, the rest have nothing */
+		struct pdump_request undo = *req;
+
+		undo.op = DISABLE;
+		undo.prm = NULL;	/* no filter needed to remove callbacks */
+		set_pdump_rxtx_cbs(&undo);
+		pdump_request_to_secondary(&undo);
+	}
+
+respond:
 
 	pdump_send_response(req, ret, bundle->peer);
 	free(bundle);
@@ -883,7 +939,8 @@ pdump_prepare_client_request(const char *device, uint16_t queue,
 	int ret = -1;
 	struct rte_mp_msg mp_req, *mp_rep;
 	struct rte_mp_reply mp_reply;
-	struct timespec ts = {.tv_sec = MP_TIMEOUT_S, .tv_nsec = 0};
+	/* the primary may broadcast an enable and then an undo */
+	struct timespec ts = {.tv_sec = 2 * MP_TIMEOUT_S + 1, .tv_nsec = 0};
 	struct pdump_request *req = (struct pdump_request *)mp_req.param;
 	struct pdump_response *resp;
 
-- 
2.53.0

