Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331F0606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 22:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=QJiDn2Mh
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2594340237;
	Tue, 15 Dec 2026 23:04:03 +0100 (CET)
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by mails.dpdk.org (Postfix) with ESMTPS id D2D8340238;
 Tue, 15 Dec 2026 23:04:01 +0100 (CET)
Received: from [127.0.1.1] (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 8966AB00572;
 Tue, 15 Dec 2026 23:03:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797372241;
 bh=u90WWdjeWpLFxSTQPKJ+GmAB45vhFB4yQ1IuKt6/Izs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=QJiDn2Mh6x6fP9zgGks+yA7usAys+F+92sizdYkLJtchqvrW4kLEJ/ibwH3TjLX7u
 NTSYg2kQ2mwyxmozO+zV4ERxCDxLpwlX11zLNIybm1z2WfOW7RHwkbtiM3fIyvFod6
 r9LGb8msPY3PbKyGXTs9FDv3kiwwDCNcg/FVP4FjKiRnN0mYr6ohVhZXsvwTzNMxu6
 +h6BpFNWWzT0yLnSVUm+L2tRRvZtTWZT1FUvZmE5KnZjRGhGHeEkbGLpnNxH9pdSP1
 3W2ByfFx2e+FrXJtqW/KrjXxlLQu3dNAOby8I3SfZshnDxmkoNmEYDAixxWei+k5qC
 nXcWxdecthWSA==
From: Vincent Jardin <vjardin@free.fr>
Date: Tue, 15 Dec 2026 23:03:29 +0100
Subject: [PATCH 1/2] interrupts: report a vector in another epoll instance
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-intr-rx-ctl-epfd-v1-1-c66172ce00a5@free.fr>
References: <20261215-intr-rx-ctl-epfd-v1-0-c66172ce00a5@free.fr>
In-Reply-To: <20261215-intr-rx-ctl-epfd-v1-0-c66172ce00a5@free.fr>
To: dev@dpdk.org
Cc: Harman Kalra <hkalra@marvell.com>, 
 Nicolas Chautru <nicolas.chautru@intel.com>, 
 Thomas Monjalon <thomas@monjalon.net>, 
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>, 
 Cunming Liang <cunming.liang@intel.com>, Danny Zhou <danny.zhou@intel.com>, 
 Maxime Leroy <maxime@leroys.fr>, David Marchand <david.marchand@redhat.com>, 
 Robin Jarry <rjarry@redhat.com>, Vincent Jardin <vjardin@free.fr>, 
 stable@dpdk.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797372213; l=8832;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=u90WWdjeWpLFxSTQPKJ+GmAB45vhFB4yQ1IuKt6/Izs=;
 b=v1N7Dm9W6s4WE0dOTFM7idwM9dBgbdOf4uwLN+9V79wJWtnSSFKYsZ/puu8SwFMI271ciTDRY
 +k4BVDnN5XPCwdLy8cuplONaILeHP4ITb/FQ+Tm2ByY0EXlNklOXg3i
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding a vector that is already in an epoll instance returns -EEXIST,
which ethdev and bbdev take as success. An Rx queue that moved to a
thread with its own epoll instance was then left in the instance of the
former thread, and the new one never woke up for it.

Return -EBUSY when the vector is in another epoll instance, and let
ethdev and bbdev return it without an error log: the caller deletes the
vector first, which removes it from the instance it was added to, from
any thread.

Fixes: c9f3ec1a0f3f ("eal/linux: add Rx interrupt control function")
Fixes: a201b45fb878 ("ethdev: add Rx interrupt control functions")
Cc: stable@dpdk.org

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 app/test/test_interrupts.c             | 87 ++++++++++++++++++++++++++++++++++
 doc/guides/rel_notes/release_27_03.rst |  8 ++++
 lib/bbdev/rte_bbdev.c                  |  7 +--
 lib/bbdev/rte_bbdev.h                  |  2 +
 lib/eal/include/rte_interrupts.h       |  3 ++
 lib/eal/linux/eal_interrupts.c         |  7 +++
 lib/ethdev/rte_ethdev.c                |  7 +--
 lib/ethdev/rte_ethdev.h                |  2 +
 8 files changed, 117 insertions(+), 6 deletions(-)

diff --git a/app/test/test_interrupts.c b/app/test/test_interrupts.c
index 2d63a2fd98..cc619a8790 100644
--- a/app/test/test_interrupts.c
+++ b/app/test/test_interrupts.c
@@ -4,9 +4,14 @@
 
 #define ALLOW_INTERNAL_API
 
+#include <errno.h>
 #include <stdio.h>
 #include <stdint.h>
 #include <unistd.h>
+#ifdef RTE_EXEC_ENV_LINUX
+#include <sys/epoll.h>
+#include <sys/eventfd.h>
+#endif
 
 #include <rte_common.h>
 #include <rte_cycles.h>
@@ -233,6 +238,76 @@ test_interrupt_close(void)
 	return 0;
 }
 
+/**
+ * Tests for rte_intr_rx_ctl() with two epoll instances.
+ */
+static int
+test_interrupt_rx_ctl(void)
+{
+	struct rte_intr_handle *intr_handle;
+	struct rte_epoll_event event;
+	uint64_t count = 1;
+	unsigned int vec = RTE_INTR_VEC_RXTX_OFFSET;
+	int ret = -1;
+	int epfd;
+	int fd;
+
+	intr_handle = rte_intr_instance_alloc(RTE_INTR_INSTANCE_F_PRIVATE);
+	if (intr_handle == NULL)
+		return -1;
+	epfd = epoll_create1(EPOLL_CLOEXEC);
+	fd = eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
+	if (epfd < 0 || fd < 0 ||
+			rte_intr_type_set(intr_handle, RTE_INTR_HANDLE_EXT) ||
+			rte_intr_nb_efd_set(intr_handle, 1) ||
+			rte_intr_efds_index_set(intr_handle, 0, fd))
+		goto out;
+
+	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
+			RTE_INTR_EVENT_ADD, vec, NULL) != 0) {
+		printf("fail to add a vector\n");
+		goto out;
+	}
+	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
+			RTE_INTR_EVENT_ADD, vec, NULL) != -EEXIST) {
+		printf("a vector added again is not reported as there\n");
+		goto out;
+	}
+	if (rte_intr_rx_ctl(intr_handle, epfd, RTE_INTR_EVENT_ADD, vec,
+			NULL) != -EBUSY) {
+		printf("a vector of another epoll instance is added\n");
+		goto out;
+	}
+
+	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
+			RTE_INTR_EVENT_DEL, vec, NULL) != 0) {
+		printf("fail to delete a vector\n");
+		goto out;
+	}
+	if (rte_intr_rx_ctl(intr_handle, epfd, RTE_INTR_EVENT_ADD, vec,
+			NULL) != 0) {
+		printf("fail to add a vector to another epoll instance\n");
+		goto out;
+	}
+	if (write(fd, &count, sizeof(count)) != sizeof(count) ||
+			rte_epoll_wait(epfd, &event, 1,
+				TEST_INTERRUPT_CHECK_INTERVAL) != 1) {
+		printf("no event in the other epoll instance\n");
+		goto out;
+	}
+
+	ret = 0;
+out:
+	rte_intr_free_epoll_fd(intr_handle);
+	rte_intr_efds_index_set(intr_handle, 0, -1);
+	if (fd >= 0)
+		close(fd);
+	if (epfd >= 0)
+		close(epfd);
+	rte_intr_instance_free(intr_handle);
+	return ret;
+}
+
 #else
 /* to be implemented for bsd later */
 static inline int
@@ -276,6 +351,12 @@ test_interrupt_close(void)
 {
 	return 0;
 }
+
+static int
+test_interrupt_rx_ctl(void)
+{
+	return 0;
+}
 #endif /* RTE_EXEC_ENV_LINUX */
 
 /**
@@ -643,6 +724,12 @@ test_interrupt(void)
 	}
 	rte_delay_ms(TEST_INTERRUPT_CHECK_INTERVAL);
 
+	printf("start Rx interrupt control test\n");
+	if (test_interrupt_rx_ctl() < 0) {
+		printf("fail to check Rx interrupt control\n");
+		goto out;
+	}
+
 	ret = 0;
 
 out:
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..006dbddebf 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -84,6 +84,14 @@ API Changes
    Also, make sure to start the actual text at the margin.
    =======================================================
 
+* ethdev: ``rte_eth_dev_rx_intr_ctl_q()`` returns ``-EBUSY`` when adding
+  a queue that was added to another epoll instance.
+  It returned 0 without adding it.
+
+* bbdev: ``rte_bbdev_queue_intr_ctl()`` returns ``-EBUSY`` when adding
+  a queue that was added to another epoll instance.
+  It returned 0 without adding it.
+
 
 ABI Changes
 -----------
diff --git a/lib/bbdev/rte_bbdev.c b/lib/bbdev/rte_bbdev.c
index 6674e67dcd..55ab86f2ae 100644
--- a/lib/bbdev/rte_bbdev.c
+++ b/lib/bbdev/rte_bbdev.c
@@ -1186,9 +1186,10 @@ rte_bbdev_queue_intr_ctl(uint16_t dev_id, uint16_t queue_id, int epfd, int op,
 	vec = rte_intr_vec_list_index_get(intr_handle, queue_id);
 	ret = rte_intr_rx_ctl(intr_handle, epfd, op, vec, data);
 	if (ret && (ret != -EEXIST)) {
-		rte_bbdev_log(ERR,
-				"dev %u q %u int ctl error op %d epfd %d vec %u",
-				dev_id, queue_id, op, epfd, vec);
+		if (ret != -EBUSY)
+			rte_bbdev_log(ERR,
+					"dev %u q %u int ctl error op %d epfd %d vec %u",
+					dev_id, queue_id, op, epfd, vec);
 		return ret;
 	}
 
diff --git a/lib/bbdev/rte_bbdev.h b/lib/bbdev/rte_bbdev.h
index 9fcfbf4c69..ca5b5ae1c6 100644
--- a/lib/bbdev/rte_bbdev.h
+++ b/lib/bbdev/rte_bbdev.h
@@ -1090,6 +1090,8 @@ rte_bbdev_queue_intr_disable(uint16_t dev_id, uint16_t queue_id);
  * @return
  *   - 0 on success
  *   - ENOTSUP if interrupts are not supported by the identified device
+ *   - (-EBUSY) if the queue was added to another epoll instance:
+ *     RTE_INTR_EVENT_DEL removes it from there.
  *   - negative value on failure - as returned from PMD
  */
 int
diff --git a/lib/eal/include/rte_interrupts.h b/lib/eal/include/rte_interrupts.h
index 85b5546dee..f043972440 100644
--- a/lib/eal/include/rte_interrupts.h
+++ b/lib/eal/include/rte_interrupts.h
@@ -348,6 +348,9 @@ rte_intr_tls_epfd(void);
  *   User raw data.
  * @return
  *   - On success, zero.
+ *   - (-EEXIST) if the vector was already added to this epoll instance.
+ *   - (-EBUSY) if the vector was added to another epoll instance:
+ *     RTE_INTR_EVENT_DEL removes it from there.
  *   - On failure, a negative value.
  */
 __rte_internal
diff --git a/lib/eal/linux/eal_interrupts.c b/lib/eal/linux/eal_interrupts.c
index c63956cde5..2a35440e4d 100644
--- a/lib/eal/linux/eal_interrupts.c
+++ b/lib/eal/linux/eal_interrupts.c
@@ -1494,9 +1494,16 @@ rte_intr_rx_ctl(struct rte_intr_handle *intr_handle, int epfd,
 	switch (op) {
 	case RTE_INTR_EVENT_ADD:
 		epfd_op = EPOLL_CTL_ADD;
+		if (epfd == RTE_EPOLL_PER_THREAD)
+			epfd = rte_intr_tls_epfd();
 		rev = rte_intr_elist_index_get(intr_handle, efd_idx);
 		if (rte_atomic_load_explicit(&rev->status,
 				rte_memory_order_relaxed) != RTE_EPOLL_INVALID) {
+			if (rev->epfd != epfd) {
+				EAL_LOG(INFO, "Event already added to epfd %d.",
+					rev->epfd);
+				return -EBUSY;
+			}
 			EAL_LOG(INFO, "Event already been added.");
 			return -EEXIST;
 		}
diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 13c82a2783..9341f84bd6 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -6100,9 +6100,10 @@ rte_eth_dev_rx_intr_ctl_q(uint16_t port_id, uint16_t queue_id,
 	rte_ethdev_trace_rx_intr_ctl_q(port_id, queue_id, epfd, op, data, rc);
 
 	if (rc && rc != -EEXIST) {
-		RTE_ETHDEV_LOG_LINE(ERR,
-			"p %u q %u Rx ctl error op %d epfd %d vec %u",
-			port_id, queue_id, op, epfd, vec);
+		if (rc != -EBUSY)
+			RTE_ETHDEV_LOG_LINE(ERR,
+				"p %u q %u Rx ctl error op %d epfd %d vec %u",
+				port_id, queue_id, op, epfd, vec);
 		return rc;
 	}
 
diff --git a/lib/ethdev/rte_ethdev.h b/lib/ethdev/rte_ethdev.h
index 599299a781..5e00ef9ebb 100644
--- a/lib/ethdev/rte_ethdev.h
+++ b/lib/ethdev/rte_ethdev.h
@@ -4276,6 +4276,8 @@ int rte_eth_dev_rx_intr_ctl(uint16_t port_id, int epfd, int op, void *data);
  *   User raw data.
  * @return
  *   - On success, zero.
+ *   - (-EBUSY) if the queue was added to another epoll instance:
+ *     RTE_INTR_EVENT_DEL removes it from there.
  *   - On failure, a negative value.
  */
 int rte_eth_dev_rx_intr_ctl_q(uint16_t port_id, uint16_t queue_id,

-- 
2.43.0

