Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501AB606A321
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 20:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dcrNVUH0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 948C440EF0;
	Sun,  6 Dec 2026 20:59:51 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id DE0D240E4F
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:48 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so470917b3a.0
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587187;
 x=1797191987; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2jAJx0KaIuO5C7zMRKgHrgqFUXEnIkwvOZLq1hDsGt8=;
 b=dcrNVUH0OCdSVRHcKRT0H/stvaD5nDfJ4xC0jHlxBu+qvsWQYx7z6hOgD6lHLMCuqr
 FtWyGVGcJZ7g5H+CA3IsSK1aG2cfFSteA0XWvDhrlP0mHU0Dip4fnnneMyPhvolbDpCG
 f8HJ5I1BMNpOLtfWPTC68rnpZ5jBCiNomSZ7p8STZgeWGP+0tnTOQjowIdgRT6NxwjDe
 tu+59rdggdNU8TAimVOsGNT5s9aCdY/RNAN+dXueIa6wvIs4uaqdPgHz8+cZWNVsFrbL
 3dwMhkCmGnyZ0OlS9GjG5VL/Te4Ii+1EHXxvOiNPOHy0w972TpAJJYnCgB4QTT2bypai
 qoig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587187; x=1797191987;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2jAJx0KaIuO5C7zMRKgHrgqFUXEnIkwvOZLq1hDsGt8=;
 b=xSXmNpe08ASy1vwrY90e8OKIuk6hhPD9T+34tax1x3TUhjrWI5slmmH2SL7aeOnKgl
 Zv68i+fQWNxsidJ0qFulra1VW24NymyBK9xSpqPoVQuIMsyTaPoI+4MUfVK56zxnA5Ow
 OykikSHzG2ykRqumQI8utm5i34O1cpePqwNfywIDoOgXvmsciimpsdn1kl9/IgIai7sc
 XcRASa6xMAsalkuvb0/Nqfz5aMfTlrfazApmO2LHTmoyMccqr8x3egT6tgmYekJrdjIe
 rqMvJpe5PmpRPxpO4gJmpG8HrLoGHORXvGapYAE7NtR/l+G7p7RFdx9DaMKxzI/7En+P
 dGPQ==
X-Gm-Message-State: AB4q+uHRy8/+/tY9mYgWMihWweYT9yVcUtlGAfjsq16Fvv3CqDhjmVgq
 VgsB7QpMOPPyRrnbL0V7/vDNBslOHh9/I18Hgnrv/1suvHEqrm3jpHjI0ENxc5IPZUvqmQD4dIT
 /gIgp
X-Gm-Gg: AZFdTZewzhroES6pNZ1CbkdnLik3g6TVhTBZVDxgayj9FHnsHGDMeYwHDSHYoNUWtSy
 jUxXWz7sV8Qk8OWYokW9k4r0GF0oGxf8cvQZNnvVJTurECAHCr2wICYrHdKz/Jxd4Rzippn3OIX
 VwBgqUbe8drAVPtVdO7OG4tQ9trT6LftQt43yWomHiRYarCfhiI3P7Nc0HHUacwclISET067s31
 9IwzVzIstj2yzoes3DFBjaDUusCdHUYpsbbcOLqaPAWcdLzpGB0o3vuWgnR72Xda1n9fQRQ9yij
 /C6iOnWBNmZNSQBer9T/KfnpamxId33K986CgKXryXvML9bnXmYjo93WrW6Fg2uqbaCz9y0DqMG
 1gyOpifAqAWYw9YTmGhaZPzi50YsVE5J6U9FNtfDdf1esXXFAr4CGM+MO7hE+QW6eSlTkQywgUx
 S6yYgQORfmJcGez7HX1um0p+iwR9Zv+o2mImAbBAxG775wjcSsSDcM0Ftt4pgDDYjrJU8/lnyjj
 D32R3VOHqT/z2sGmBQCtiyEZlp1h8HZBGQEna4I7tqxRggioqzZEuxn4mFqZ01PFnBPJ5r+DUeA
 wJLmcYu/7Ed/IQ0TUqnmwiBSFqyXlRQR+IjzJJgL8EhiyHcMr5rKi44VblryUl0sNEr8
X-Received: by 2002:a17:90b:570d:b0:3b3:cb22:72d0 with SMTP id
 98e67ed59e1d1-3b5e0636a23mr7562641a91.29.1796587187221; 
 Sun, 06 Dec 2026 11:59:47 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:46 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Anatoly Burakov <anatoly.burakov@intel.com>,
 Jianfeng Tan <jianfeng.tan@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v5 5/8] eal: fix IPC request when no handler is registered
Date: Sun,  6 Dec 2026 11:59:10 -0800
Message-ID: <20261206195937.3185438-6-stephen@networkplumber.org>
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

Packet capture fails with a timeout if any running secondary process
has not called rte_pdump_init(), and the capture is left enabled in
the primary.

The receiving process drops it silently unless its EAL init is still
in progress, so the requester waits for the full timeout and then
sees ETIMEDOUT. A broadcast cannot tell a process that does not use
a feature from one that has hung.

Handle a request with no registered action as follows:

 - Secondary -> Primary
   Primary sends response with new MP_ERR code indicating
   that this action was not supported. This matches dumpcap or pdump
   being run where primary never called rte_pdump_init().

   The init_complete check is not needed here. A secondary
   waits for the primary to finish init before it can send
   a request.

 - Primary -> Secondary
   Secondary sends response with MP_IGN.
   This is the case where primary is handling request from dumpcap
   or pdump and request was forwarded to active secondary process
   that did not call rte_pdump_init().

The async path counts an MP_ERR as processed so the callback still
runs. No in tree user can reach that case today, since the only
async requests go from primary to secondary, but rte_mp_request_async
is public and dropping the reply would leave its callback pending.

Callers are told to treat ENOTSUP from rte_mp_request_sync() as IPC
being unavailable, which several use to carry on as if the request
had succeeded. They are all primary broadcasts and never see MP_ERR,
but note the added meaning so a secondary to primary caller does not
make the same assumption.

Fixes: 783b6e54971d ("eal: add synchronous multi-process communication")
Fixes: 579a4ccc345c ("eal: ignore IPC messages until init is complete")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/eal/common/eal_common_proc.c | 55 ++++++++++++++++++++------------
 lib/eal/include/rte_eal.h        |  2 ++
 2 files changed, 37 insertions(+), 20 deletions(-)

diff --git a/lib/eal/common/eal_common_proc.c b/lib/eal/common/eal_common_proc.c
index b70e9189a4..65dceed1b6 100644
--- a/lib/eal/common/eal_common_proc.c
+++ b/lib/eal/common/eal_common_proc.c
@@ -32,7 +32,6 @@
 #include "eal_memcfg.h"
 #include "eal_private.h"
 #include "eal_filesystem.h"
-#include "eal_internal_cfg.h"
 
 static RTE_ATOMIC(int) mp_fd = -1;
 static rte_thread_t mp_handle_tid;
@@ -58,6 +57,7 @@ enum mp_type {
 	MP_REQ, /* Request for information, Will block for a reply */
 	MP_REP, /* Response to previously-received request */
 	MP_IGN, /* Response telling requester to ignore this response */
+	MP_ERR, /* Response telling requester that request not handled */
 };
 
 /* Message sent from primary EAL to secondary EAL */
@@ -357,25 +357,27 @@ cleanup_msg_fds(const struct rte_mp_msg *msg)
 static void
 process_msg(struct mp_msg_internal *m, struct sockaddr_un *s)
 {
-	struct pending_request *pending_req;
 	struct action_entry *entry;
 	struct rte_mp_msg *msg = &m->msg;
 	rte_mp_t action = NULL;
-	const struct internal_config *internal_conf =
-		eal_get_internal_configuration();
 
 	EAL_LOG(DEBUG, "msg: %s", msg->name);
 
-	if (m->type == MP_REP || m->type == MP_IGN) {
+	if (m->type == MP_REP || m->type == MP_IGN || m->type == MP_ERR) {
+		struct pending_request *pending_req;
 		struct pending_request *req = NULL;
 
 		pthread_mutex_lock(&pending_requests.lock);
 		pending_req = find_request_by_name(s->sun_path, msg->name);
 		if (pending_req) {
 			memcpy(pending_req->reply, msg, sizeof(*msg));
-			/* -1 indicates that we've been asked to ignore */
-			pending_req->reply_received =
-				m->type == MP_REP ? 1 : -1;
+
+			if (m->type == MP_REP)
+				pending_req->reply_received = 1;
+			else if (m->type == MP_IGN)
+				pending_req->reply_received = -1;
+			else /* MP_ERR */
+				pending_req->reply_received = -2;
 
 			if (pending_req->type == REQUEST_TYPE_SYNC)
 				pthread_cond_signal(&pending_req->sync.cond);
@@ -398,18 +400,20 @@ process_msg(struct mp_msg_internal *m, struct sockaddr_un *s)
 		action = entry->action;
 	pthread_mutex_unlock(&mp_mutex_action);
 
-	if (!action) {
-		if (m->type == MP_REQ && !internal_conf->init_complete) {
-			/* if this is a request, and init is not yet complete,
-			 * and callback wasn't registered, we should tell the
-			 * requester to ignore our existence because we're not
-			 * yet ready to process this request.
+	if (action == NULL) {
+		if (m->type == MP_REQ) {
+			/*
+			 * No handler is registered, either because init is not
+			 * complete or because this process does not use the
+			 * feature. A secondary only gets broadcasts from the
+			 * primary and can ignore them. A primary must tell the
+			 * requester it is unsupported.
 			 */
-			struct rte_mp_msg dummy;
+			struct rte_mp_msg dummy = { 0 };
 
-			memset(&dummy, 0, sizeof(dummy));
 			strlcpy(dummy.name, msg->name, sizeof(dummy.name));
-			mp_send(&dummy, s->sun_path, MP_IGN);
+			mp_send(&dummy, s->sun_path,
+				rte_eal_process_type() == RTE_PROC_PRIMARY ? MP_ERR : MP_IGN);
 		} else {
 			EAL_LOG(ERR, "Cannot find action: %s",
 				msg->name);
@@ -501,6 +505,13 @@ process_async_request(struct pending_request *sr, const struct timespec *now)
 	} else if (sr->reply_received == -1) {
 		/* we were asked to ignore this process */
 		reply->nb_sent--;
+	} else if (sr->reply_received == -2) {
+		/*
+		 * peer has no handler for this request. Count it as
+		 * processed so the callback still runs, but not as
+		 * received since there is no reply to pass up.
+		 */
+		param->n_responses_processed++;
 	} else if (timeout) {
 		/* count it as processed response, but don't increment
 		 * nb_received.
@@ -1019,19 +1030,23 @@ mp_request_sync(const char *dst, struct rte_mp_msg *req,
 
 	TAILQ_REMOVE(&pending_requests.requests, &pending_req, next);
 
-	if (pending_req.reply_received == 0) {
+	switch (pending_req.reply_received) {
+	case 0:
 		EAL_LOG(ERR, "Fail to recv reply for request %s:%s",
 			dst, req->name);
 		rte_errno = ETIMEDOUT;
 		return -1;
-	}
-	if (pending_req.reply_received == -1) {
+	case -1:
 		EAL_LOG(DEBUG, "Asked to ignore response");
 		/* not receiving this message is not an error, so decrement
 		 * number of sent messages
 		 */
 		reply->nb_sent--;
 		return 0;
+	case -2:
+		EAL_LOG(DEBUG, "Request not supported");
+		rte_errno = ENOTSUP;
+		return -1;
 	}
 
 	tmp = realloc(reply->msgs, sizeof(msg) * (reply->nb_received + 1));
diff --git a/lib/eal/include/rte_eal.h b/lib/eal/include/rte_eal.h
index 7241f3be5d..eb1f534a02 100644
--- a/lib/eal/include/rte_eal.h
+++ b/lib/eal/include/rte_eal.h
@@ -273,6 +273,8 @@ rte_mp_sendmsg(struct rte_mp_msg *msg);
  *
  * @note IPC may be unsupported in certain circumstances, so caller should check
  *    for ENOTSUP error.
+ *    A secondary also gets ENOTSUP if the primary has no action
+ *    registered for the request.
  *
  * @param req
  *   The req argument contains the customized request message.
-- 
2.53.0

