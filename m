Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3F7606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 20:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tqN96TbI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A0A96410CF;
	Sun,  6 Dec 2026 20:59:52 +0100 (CET)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 673B240EE6
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:50 +0100 (CET)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so617650b3a.1
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587189;
 x=1797191989; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zz7Yr4L6xJWpb3IyGgnJLYMXFmp1GBlGrTCPRCACcxQ=;
 b=tqN96TbIrpKzP4QyBNAxAnizetEIid/M0yp2htvZUErh3Yo2ZeY6itjgFg+oQJjlrk
 b+9THGKbYVbQ5cCjYQ6EtmvGkdAPkfzTyjsXR13oZQ44L4KBuiUsvLmmAv8K9H/5GrVL
 /iabIPrfvjK1gFIY/S+rTlCx+2AjcEAfZ/X6kK/e006LlFHFazKn2t2PXNG+G6KJCFhA
 DiMMpAVANsGKKNLEiq4dxbCZ3Z22qAjZAwT1ssxWinvBfW3776+IBHqzVVzjIa/Wgzof
 FdLjfk8AxIZDPxGhm1Ef89FghWG+cPL4MU1Mnj4kjLEi12YbiYHk2u0pJd/Y1T21mwLJ
 ogZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587189; x=1797191989;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zz7Yr4L6xJWpb3IyGgnJLYMXFmp1GBlGrTCPRCACcxQ=;
 b=2Lu+qz612OwoeUUaT9LcE7luacoKP6UXZ7pNX3P0uZcRa+qYf4xwOeayAG4GbykXyJ
 WSwd7zCswaicFjk+VqKbO7I7X3Z0/M3F8aa6Fga5C62NAm4Cl4KeSrmsF3UZclGkFxOj
 eVNq4gILe+uT0doNJi21m2X2SpfsuPIcHgLiVCY5xqk9eQHUP2MMyH22iofhXGtciISd
 7bebysZ9BGvWbbvpXmIsbkfhHlmBBsprv/+UEQvNNXkSZZFfXgwgX9XrvvaYPnUZk904
 J3WLpNWffhHGpNOSeBLYQ9kleoq3o+F6PtHkIgwyfPthawnFgRIQ4s3MwbKIvjP9JcfY
 zGnQ==
X-Gm-Message-State: APuU4Z+hd7OMXzJSEpjQDks04pu9Is8FTVz9reh0C0vc2gxRMlzN7u4G
 MD6gMCBzm/q0+BGxac6XpHTs7voZ9W5kUdAa0ZGN0ArTCOZ5UDQ0FWd5CVvLW6wGsZpwaPQtPcF
 GHG49k4Y=
X-Gm-Gg: AZFdTZeWoqiwa1pDwvwrB2XPwwkLHBP2bMGcjs7do1y1fGx3Rfto2G9/op22H/LVEqq
 Od5y8DvKlaUn7zXhkQqmkqdcgkFQ77xdNYCp3xccLVRVP1DloI9DcHxprx+3V7lNYSl51ILyAPI
 Smyyj/e/OAUV13k1jUbzrnT0ci6ygtdT0VRPeUMydg+hB3gvob+mJ9+wjHP6y85CIUnvKwQWDAm
 54KBv1cKp+CUjncSOVqYqs4YvSO4BGHdyfVR2d2CbzKvcRTYNUIFq3kpU15srMrK9gtlGDlcdFZ
 9RMExuJ74z3dc0YNJb8M0A8cC7AOaOo5iJDJgRqVUull2VDeSsxzRYlS99F3GchO7kvUle1d8jw
 5lVm5W2BrB1icte/ahnioaJKVMPS7h1l6q0UTVYBjVxdUjeMMOeQF9lrYv1DnZdK5hXLWGjUVNX
 AIBkmc859KvOLhBAPEjFMGCfEed1fVKcthczWoiZNOV8VYyIaV+B79lH2d051kU5OuMPs45tyaq
 8sSboIYMuPZq6YFEBuRNsy1Emtd1sf2rh7kHtI23v0euhEq3YHNPhqVIg8+EP3ybSzLfhX0dMCA
 O/nBnUP5R2dLJV5VbI1QGIXRZsMdjEa90WjAoj7+tvwK2JNr6izOypk7SjDqHaV6hErG
X-Received: by 2002:a05:6a00:909b:b0:8a0:3ed7:93a3 with SMTP id
 d2e1a72fcca58-8de2d32fc75mr7747080b3a.29.1796587188952; 
 Sun, 06 Dec 2026 11:59:48 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:48 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH v5 6/8] test/mp: check request with no registered handler
Date: Sun,  6 Dec 2026 11:59:11 -0800
Message-ID: <20261206195937.3185438-7-stephen@networkplumber.org>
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

The test suite never covered a request for an action the peer has not
registered. Check from the secondary that a request to the primary
for an unregistered action fails with ENOTSUP instead of blocking
until the timeout.

The async form of the same request is checked as well. Its callback
has to run even though no reply comes back, reporting the request as
sent and nothing received.

The MP_IGN direction is not covered here. That needs a primary
broadcasting to a secondary which did not register the action, and
the test primary is blocked waiting for the secondary to exit.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/test_mp_secondary.c | 85 +++++++++++++++++++++++++++++++++++-
 1 file changed, 84 insertions(+), 1 deletion(-)

diff --git a/app/test/test_mp_secondary.c b/app/test/test_mp_secondary.c
index d89419c253..8101c2cafc 100644
--- a/app/test/test_mp_secondary.c
+++ b/app/test/test_mp_secondary.c
@@ -53,6 +53,7 @@ test_mp_secondary(void)
 #endif /* RTE_LIB_LPM */
 
 #include <rte_string_fns.h>
+#include <rte_cycles.h>
 
 #include "process.h"
 
@@ -197,6 +198,85 @@ run_object_creation_tests(void)
 	return 0;
 }
 
+#define NO_SUCH_ACTION "test_mp_no_action"
+#define MP_WAIT_S 5
+
+static int async_replied;
+static int async_nb_sent;
+static int async_nb_received;
+
+static int
+unsupported_async_reply(const struct rte_mp_msg *request __rte_unused,
+			const struct rte_mp_reply *reply)
+{
+	async_nb_sent = reply->nb_sent;
+	async_nb_received = reply->nb_received;
+	async_replied = 1;
+	return 0;
+}
+
+/*
+ * Run in the secondary to check requests the primary has no handler for.
+ * The primary answers MP_ERR, so the request fails right away instead of
+ * waiting for the timeout.
+ */
+static int
+run_unsupported_request_tests(void)
+{
+	struct timespec ts = { .tv_sec = MP_WAIT_S, .tv_nsec = 0 };
+	struct rte_mp_msg msg = { .len_param = 0, .num_fds = 0 };
+	struct rte_mp_reply reply = { };
+	time_t start;
+	int ret;
+
+	printf("### Testing request with no handler in primary:\n");
+
+	strlcpy(msg.name, NO_SUCH_ACTION, sizeof(msg.name));
+
+	start = time(NULL);
+	ret = rte_mp_request_sync(&msg, &reply, &ts);
+	if (ret == 0 || rte_errno != ENOTSUP) {
+		printf("Error: rte_mp_request_sync() returned %d errno %d, expected -1/ENOTSUP\n",
+		       ret, rte_errno);
+		free(reply.msgs);
+		return -1;
+	}
+	/* a dropped request would have cost the full timeout */
+	if (time(NULL) - start >= MP_WAIT_S) {
+		printf("Error: rte_mp_request_sync() waited for the timeout\n");
+		return -1;
+	}
+	printf("# Checked rte_mp_request_sync() returns ENOTSUP\n");
+
+	async_replied = 0;
+	if (rte_mp_request_async(&msg, &ts, unsupported_async_reply) != 0) {
+		printf("Error: rte_mp_request_async() failed: %s\n",
+		       rte_strerror(rte_errno));
+		return -1;
+	}
+
+	/* the callback runs on the interrupt thread */
+	for (int i = 0; i < MP_WAIT_S * 10 && !async_replied; i++)
+		rte_delay_ms(100);
+
+	if (!async_replied) {
+		printf("Error: rte_mp_request_async() callback never ran\n");
+		return -1;
+	}
+	/*
+	 * The request was sent and answered with an error, so the callback
+	 * must see it as sent but carrying no reply.
+	 */
+	if (async_nb_sent != 1 || async_nb_received != 0) {
+		printf("Error: async reply sent %d received %d, expected 1/0\n",
+		       async_nb_sent, async_nb_received);
+		return -1;
+	}
+	printf("# Checked rte_mp_request_async() callback runs with no reply\n");
+
+	return 0;
+}
+
 /* if called in a primary process, just spawns off a secondary process to
  * run validation tests - which brings us right back here again...
  * if called in a secondary process, this runs a series of API tests to check
@@ -211,7 +291,10 @@ test_mp_secondary(void)
 
 	printf("IN SECONDARY PROCESS\n");
 
-	return run_object_creation_tests();
+	if (run_object_creation_tests() < 0)
+		return -1;
+
+	return run_unsupported_request_tests();
 }
 
 #endif /* !RTE_EXEC_ENV_WINDOWS */
-- 
2.53.0

