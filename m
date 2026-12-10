Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19491606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=lM/gSoMf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 34EDA42EFD;
	Thu, 10 Dec 2026 13:30:37 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id A29E142DCD
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:09 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 7C80D600028A;
 Thu, 10 Dec 2026 13:30:09 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UOTd1fzM7H69; Thu, 10 Dec 2026 13:30:08 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 7A0FA60014CB;
 Thu, 10 Dec 2026 13:30:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 7A0FA60014CB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905802;
 bh=BBgy+hYN/KXC+tUWurlOazKvjSSrhtOwXPmmTPu10Eo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=lM/gSoMfG0iF193kqw0fWSvDntuhLOqxAc4AhFxMPDnxjLws4abT4Ta68qvUhBbGI
 Hpk0jf/C9VbP0KS6tTHBsNzRshfu1QFC1q//nweKmmJd5g9wyYgDhsPtxKC2xJW6NO
 tY4c+68ygcx9229GnOUhO7qIZlbI2t7TKIA4OWkyAnCKDo/qNnPgq+DkxMoa3DP5UE
 GzttyCBocKhz4MARG16fkOcD/EOnRs/z0lpMGnZSxhbygXoC7pgarzVPwoiPCuOBC1
 s3W0vBu5em0CXIjPjGtWekKw75RbIBPwzmdIRwmN9R28qa5MItX+BdWJpYo3d0JLQc
 WKGnOzAnHfc+w==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A80D8180023B;
 Thu, 10 Dec 2026 20:30:01 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 40/60] event/dpaa2: honor configured dequeue timeout
Date: Thu, 10 Dec 2026 17:59:21 +0530
Message-ID: <20261210122942.1609436-41-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jun Yang <jun.yang@nxp.com>

The dequeue path used only the per-call timeout and ignored the
configured global dequeue timeout.

For nonzero per-call timeouts, select the supplied value when
RTE_EVENT_DEV_CFG_PER_DEQUEUE_TIMEOUT is enabled, otherwise use the
configured global timeout. Preserve zero as an explicit no-wait request.

Keep timeout ticks in milliseconds and round nonzero nanosecond values
up without overflowing. Retain the 100 ns default for a zero global
configuration, resulting in a 1 ms wait. Name internal timeout
parameters timeout_ms to make the unit explicit.

Preserve the event-port DPIO, pending DQRR consume flushing, INT_MAX
wait limit and existing epoll error handling.

Document timeout selection and resolution, and add selftest coverage
for conversion boundaries, including zero and UINT64_MAX.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst                | 19 +++++++++++++
 drivers/event/dpaa2/dpaa2_eventdev.c          | 28 ++++++++++++-------
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 28 +++++++++++++++++++
 3 files changed, 65 insertions(+), 10 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index 6967839fea..1794a5e6df 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -99,6 +99,25 @@ but this does not confirm that the hardware destination was reset.
 For crypto queue pairs, an MC detach error is returned and software attachment
 state is retained.
 
+Dequeue timeouts
+---------------
+
+The driver uses millisecond timeout ticks for interrupt waits.
+``rte_event_dequeue_timeout_ticks()`` rounds nonzero nanosecond requests up
+to the next whole millisecond; zero remains zero.
+
+A dequeue call with ``timeout_ticks == 0`` never waits.
+For a nonzero argument, ``RTE_EVENT_DEV_CFG_PER_DEQUEUE_TIMEOUT`` selects
+the supplied ticks. Otherwise, the driver uses the global
+``dequeue_timeout_ns`` configured for the device, rounded up to milliseconds.
+A global configuration of zero retains the 100 ns driver default, which
+rounds up to a 1 ms wait.
+
+Waiting occurs only when no event has been dequeued and the port is empty.
+Each wait is capped at ``INT_MAX`` milliseconds to avoid a negative
+``epoll_wait()`` timeout. Interrupts or signals may end the wait early,
+and system scheduling can delay its completion.
+
 Event ports and software portals
 --------------------------------
 
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index 0b2f46b1c9..433e034c34 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -784,8 +784,14 @@ dpaa2_eventdev_enqueue_burst(void *port, const struct rte_event ev[],
 	return num_tx;
 }
 
+static uint64_t
+dpaa2_eventdev_timeout_ns_to_ms(uint64_t ns)
+{
+	return ns / UINT64_C(1000000) + !!(ns % UINT64_C(1000000));
+}
+
 static void
-dpaa2_eventdev_dequeue_wait(struct dpaa2_dpio_dev *dpio, uint64_t timeout_ticks)
+dpaa2_eventdev_dequeue_wait(struct dpaa2_dpio_dev *dpio, uint64_t timeout_ms)
 {
 	struct epoll_event epoll_ev;
 	int ret;
@@ -793,7 +799,7 @@ dpaa2_eventdev_dequeue_wait(struct dpaa2_dpio_dev *dpio, uint64_t timeout_ticks)
 	qbman_swp_interrupt_clear_status(dpio->sw_portal, QBMAN_SWP_INTERRUPT_DQRI);
 
 	ret = epoll_wait(dpio->epoll_fd, &epoll_ev, 1,
-		RTE_MIN(timeout_ticks, (uint64_t)INT_MAX));
+		(int)RTE_MIN(timeout_ms, (uint64_t)INT_MAX));
 	if (ret < 0 && errno != EINTR)
 		DPAA2_EVENTDEV_ERR("Event wait failed: %s", strerror(errno));
 }
@@ -841,13 +847,14 @@ dpaa2_eventdev_process_atomic(struct dpaa2_dpio_dev *dpio_dev,
 
 static uint16_t
 dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
-	uint16_t nb_events, uint64_t timeout_ticks)
+	uint16_t nb_events, uint64_t timeout_ms)
 {
 	const struct qbman_result *dq;
 	struct dpaa2_dpio_dev *dpio_dev;
 	struct dpaa2_event_port *ev_port = port, *runtime;
 	struct qbman_swp *swp;
 	uint16_t num_pkts = 0;
+	uint64_t timeout_ns = ev_port->priv->dequeue_timeout_ns;
 
 	if (unlikely(ev_port->priv->quiesced)) {
 		rte_errno = EBUSY;
@@ -878,10 +885,13 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 		else
 			dq = qbman_swp_dqrr_next(swp);
 		if (!dq) {
-			if (!num_pkts && timeout_ticks) {
+			if (!num_pkts && timeout_ms) {
+				if (!(ev_port->priv->event_dev_cfg &
+					RTE_EVENT_DEV_CFG_PER_DEQUEUE_TIMEOUT))
+					timeout_ms = dpaa2_eventdev_timeout_ns_to_ms(timeout_ns);
 				qbman_swp_dqrr_consume(swp, NULL);
-				dpaa2_eventdev_dequeue_wait(dpio_dev, timeout_ticks);
-				timeout_ticks = 0;
+				dpaa2_eventdev_dequeue_wait(dpio_dev, timeout_ms);
+				timeout_ms = 0;
 				continue;
 			}
 			break;
@@ -1592,14 +1602,12 @@ dpaa2_eventdev_port_link(struct rte_eventdev *dev, void *port,
 
 static int
 dpaa2_eventdev_timeout_ticks(struct rte_eventdev *dev, uint64_t ns,
-	uint64_t *timeout_ticks)
+	uint64_t *timeout_ms)
 {
-	uint32_t scale = 1000*1000;
-
 	EVENTDEV_INIT_FUNC_TRACE();
 
 	RTE_SET_USED(dev);
-	*timeout_ticks = ns / scale;
+	*timeout_ms = dpaa2_eventdev_timeout_ns_to_ms(ns);
 
 	return 0;
 }
diff --git a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
index 5e9b99346f..e1bc5f603f 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev_selftest.c
@@ -837,6 +837,33 @@ test_reconfigure_unsetup_port(void)
 	return 0;
 }
 
+static int
+test_dequeue_timeout_conversion(void)
+{
+	static const struct {
+		uint64_t ns;
+		uint64_t ticks;
+	} cases[] = {
+		{0, 0},
+		{1, 1},
+		{999999, 1},
+		{1000000, 1},
+		{1000001, 2},
+		{UINT64_MAX, UINT64_C(18446744073710)},
+	};
+	uint64_t ticks;
+	uint32_t i;
+	int ret;
+
+	for (i = 0; i < RTE_DIM(cases); i++) {
+		ret = rte_event_dequeue_timeout_ticks(evdev, cases[i].ns, &ticks);
+		RTE_TEST_ASSERT_SUCCESS(ret, "Timeout conversion failed for case %u", i);
+		RTE_TEST_ASSERT_EQUAL(ticks, cases[i].ticks,
+			"Incorrect timeout rounding for case %u", i);
+	}
+	return 0;
+}
+
 static int
 test_port_capacity(void)
 {
@@ -1908,6 +1935,7 @@ test_eventdev_dpaa2(void)
 	}
 
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_port_capacity);
+	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_dequeue_timeout_conversion);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_native_binding_guards);
 	DPAA2_TEST_RUN(eventdev_setup, eventdev_teardown, test_native_binding_owners);
 	DPAA2_TEST_RUN(eventdev_setup_single_link_pair, eventdev_teardown,
-- 
2.43.0

