Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4854B606A33F
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 18:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=KedzhiWe
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7EF5C40204;
	Tue, 22 Dec 2026 19:25:38 +0100 (CET)
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by mails.dpdk.org (Postfix) with ESMTPS id 98ABE401CC;
 Tue, 22 Dec 2026 19:25:36 +0100 (CET)
Received: from [127.0.1.1] (unknown [88.175.0.64])
 (Authenticated sender: vjardin@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPSA id 9C08719F732;
 Tue, 22 Dec 2026 19:25:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797963936;
 bh=lNY4QBkRBwdkJHIlU36EM6rAntzNY83RlHPgu1LOA9Y=;
 h=From:Date:Subject:In-Reply-To:References:To:Cc:From;
 b=KedzhiWe7ivByJPJkJAbWyJWLpLbU1qxDwEqJ5Y+7Jy/6YtE2F8cjsTmEGBoUzvKO
 P4HLmXp7kbOPiA0/IJ4h/sl5LwJeAmHdKefvyLP9aQbOKDQ0RxaLhdHWrJyX/0cLPy
 aPUxGHb2jBggLGYTEEqq5thXgEdSKPZ0RWbUVBayvppbb5lsIlCxVm1D/mFDqSb3xr
 mOCawKwadK/V+wTUXVVKzRr02RLJGIii1hOjuuN4qM+uMZrsKueiHGi7+/uNNZRa9J
 mNMn2qkYb7QDmqYpxSFJZoNwiV1FA5y4WK9h7nFy5Fc7+cEp8tXwJGq1H2mTGN3khF
 PQxn/ezJQmHcA==
From: Vincent Jardin <vjardin@free.fr>
Date: Tue, 22 Dec 2026 19:25:22 +0100
Subject: [PATCH v2] interrupts: keep the vectors that share an FD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-intr-rx-ctl-epfd-v2-1-81f93f0b1744@free.fr>
X-B4-Tracking: v=1; b=H4sIAJHAKmsC/32NQQ6CMBBFr0Jm7Zh2IsW48h6EBZSpjDFAppVgC
 HcXcO/yJe+/v0BkFY5wyxZQniTK0G9Apwx8V/cPRmk3BjLkLNkcpU+KOqNPL+QxtFhQ42qXX+h
 qCthmo3KQ+UiW1Y/ju3myT3tnNzqJadDP8TnZ3fuTnywa9M7ZgjwbU+f3oMznoFCt6/oFu+lDR
 8AAAAA=
In-Reply-To: <20261215-intr-rx-ctl-epfd-v1-0-c66172ce00a5@free.fr>
References: <20261215-intr-rx-ctl-epfd-v1-0-c66172ce00a5@free.fr>
To: dev@dpdk.org
Cc: Harman Kalra <hkalra@marvell.com>, Thomas Monjalon <thomas@monjalon.net>, 
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>, 
 Cunming Liang <cunming.liang@intel.com>, Danny Zhou <danny.zhou@intel.com>, 
 Maxime Leroy <maxime@leroys.fr>, David Marchand <david.marchand@redhat.com>, 
 Robin Jarry <rjarry@redhat.com>, stable@dpdk.org, 
 Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797963924; l=13377;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=lNY4QBkRBwdkJHIlU36EM6rAntzNY83RlHPgu1LOA9Y=;
 b=vubYKCg9AtBgma1/RaPEyp+wTMntv7f0fEzfDKg/moJ6/su8O01wyBck+p+4ZQp6lXVg4Sq+O
 gLdqUBFlTL4AFMt8h3erFBdYq5roO4GbJrCsh2uvWb6UOwR03S2JdlM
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Vectors can share one fd, such as the Rx queues that a dpaa2 portal
serves. The second one added to an epoll instance had no entry of its
own: deleting the first vector removed the fd for both, and deleting the
second one then failed and left it registered for good.

Add a dup of a shared fd to the epoll instance: each vector has its own
entry, which deleting the vector removes and closes. A delete that epoll
refuses still frees the vector.

Fixes: 25c7aba07e92 ("interrupts: propagate epoll error")
Cc: stable@dpdk.org

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
grout, a router built on DPDK (https://github.com/DPDK/grout), has an
adaptive mode in which an idle worker sleeps in epoll on the Rx
interrupts of its queues. A worker now deletes the vectors of its
queues from its own epoll instance before another worker may take
them, so the -EBUSY patch of v1 is not needed any more.

What is left is the case of vectors that share an fd, such as the Rx
queues of a dpaa2 portal: deleting one vector must leave the others
registered. Thanks Maxime Leroy for those comments.

See: https://github.com/DPDK/grout/pull/838
---
Changes in v2: see https://github.com/DPDK/grout/pull/838
- Drop "interrupts: report a vector in another epoll instance" (Maxime Leroy).
- The test of the vectors that share an fd no longer depends on -EBUSY.
- Link to v1: https://inbox.dpdk.org/dev/20261215-intr-rx-ctl-epfd-v1-0-c66172ce00a5@free.fr/
---
 app/test/test_interrupts.c             | 97 ++++++++++++++++++++++++++++++++++
 lib/eal/common/eal_common_interrupts.c | 48 +++++++++++++++++
 lib/eal/common/eal_interrupts.h        |  1 +
 lib/eal/common/eal_private.h           | 18 +++++++
 lib/eal/linux/eal_interrupts.c         | 59 ++++++++++++++++++---
 5 files changed, 215 insertions(+), 8 deletions(-)

diff --git a/app/test/test_interrupts.c b/app/test/test_interrupts.c
index 2d63a2fd98..7618679f7f 100644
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
@@ -233,6 +238,86 @@ test_interrupt_close(void)
 	return 0;
 }
 
+/**
+ * Tests for rte_intr_rx_ctl() with two epoll instances and with two
+ * vectors that share their fd.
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
+			rte_intr_nb_efd_set(intr_handle, 2) ||
+			rte_intr_efds_index_set(intr_handle, 0, fd) ||
+			rte_intr_efds_index_set(intr_handle, 1, fd))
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
+
+	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
+			RTE_INTR_EVENT_ADD, vec + 1, NULL) != 0) {
+		printf("fail to add a vector that shares its fd\n");
+		goto out;
+	}
+	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
+			RTE_INTR_EVENT_DEL, vec, NULL) != 0) {
+		printf("fail to delete a vector\n");
+		goto out;
+	}
+	if (write(fd, &count, sizeof(count)) != sizeof(count) ||
+			rte_epoll_wait(RTE_EPOLL_PER_THREAD, &event, 1,
+				TEST_INTERRUPT_CHECK_INTERVAL) != 1) {
+		printf("a vector lost the fd that it shares\n");
+		goto out;
+	}
+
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
+	rte_intr_efds_index_set(intr_handle, 1, -1);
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
@@ -276,6 +361,12 @@ test_interrupt_close(void)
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
@@ -643,6 +734,12 @@ test_interrupt(void)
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
diff --git a/lib/eal/common/eal_common_interrupts.c b/lib/eal/common/eal_common_interrupts.c
index f3eee636df..9a3cb882e5 100644
--- a/lib/eal/common/eal_common_interrupts.c
+++ b/lib/eal/common/eal_common_interrupts.c
@@ -86,6 +86,19 @@ struct rte_intr_handle *rte_intr_instance_alloc(uint32_t flags)
 		goto fail;
 	}
 
+	if (uses_rte_memory) {
+		intr_handle->elist_dup = rte_zmalloc(NULL,
+			RTE_MAX_RXTX_INTR_VEC_ID * sizeof(bool), 0);
+	} else {
+		intr_handle->elist_dup = calloc(RTE_MAX_RXTX_INTR_VEC_ID,
+			sizeof(bool));
+	}
+	if (intr_handle->elist_dup == NULL) {
+		EAL_LOG(ERR, "fail to allocate event dup list");
+		rte_errno = ENOMEM;
+		goto fail;
+	}
+
 	intr_handle->fd = -1;
 	intr_handle->dev_fd = -1;
 	intr_handle->alloc_flags = flags;
@@ -95,9 +108,11 @@ struct rte_intr_handle *rte_intr_instance_alloc(uint32_t flags)
 fail:
 	if (uses_rte_memory) {
 		rte_free(intr_handle->efds);
+		rte_free(intr_handle->elist);
 		rte_free(intr_handle);
 	} else {
 		free(intr_handle->efds);
+		free(intr_handle->elist);
 		free(intr_handle);
 	}
 	return NULL;
@@ -108,6 +123,7 @@ int rte_intr_event_list_update(struct rte_intr_handle *intr_handle, int size)
 {
 	struct rte_epoll_event *tmp_elist;
 	bool uses_rte_memory;
+	bool *tmp_dup;
 	int *tmp_efds;
 
 	CHECK_VALID_INTR_HANDLE(intr_handle);
@@ -149,6 +165,21 @@ int rte_intr_event_list_update(struct rte_intr_handle *intr_handle, int size)
 	}
 	intr_handle->elist = tmp_elist;
 
+	if (uses_rte_memory) {
+		tmp_dup = rte_realloc(intr_handle->elist_dup,
+			size * sizeof(bool), 0);
+	} else {
+		tmp_dup = realloc(intr_handle->elist_dup, size * sizeof(bool));
+	}
+	if (tmp_dup == NULL) {
+		EAL_LOG(ERR, "Failed to realloc the event dup list");
+		rte_errno = ENOMEM;
+		goto fail;
+	}
+	intr_handle->elist_dup = tmp_dup;
+	for (int i = intr_handle->nb_intr; i < size; i++)
+		intr_handle->elist_dup[i] = false;
+
 	intr_handle->nb_intr = size;
 
 	return 0;
@@ -175,10 +206,12 @@ void rte_intr_instance_free(struct rte_intr_handle *intr_handle)
 	if (RTE_INTR_INSTANCE_USES_RTE_MEMORY(intr_handle->alloc_flags)) {
 		rte_free(intr_handle->efds);
 		rte_free(intr_handle->elist);
+		rte_free(intr_handle->elist_dup);
 		rte_free(intr_handle);
 	} else {
 		free(intr_handle->efds);
 		free(intr_handle->elist);
+		free(intr_handle->elist_dup);
 		free(intr_handle);
 	}
 }
@@ -435,6 +468,21 @@ int rte_intr_elist_index_set(struct rte_intr_handle *intr_handle,
 	return -rte_errno;
 }
 
+bool
+eal_intr_elist_dup_get(const struct rte_intr_handle *intr_handle, int index)
+{
+	return intr_handle != NULL && index >= 0 &&
+		index < intr_handle->nb_intr && intr_handle->elist_dup[index];
+}
+
+void
+eal_intr_elist_dup_set(struct rte_intr_handle *intr_handle, int index,
+		bool dup)
+{
+	if (intr_handle != NULL && index >= 0 && index < intr_handle->nb_intr)
+		intr_handle->elist_dup[index] = dup;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_vec_list_alloc)
 int rte_intr_vec_list_alloc(struct rte_intr_handle *intr_handle,
 	const char *name, int size)
diff --git a/lib/eal/common/eal_interrupts.h b/lib/eal/common/eal_interrupts.h
index c9d674471f..83f05af565 100644
--- a/lib/eal/common/eal_interrupts.h
+++ b/lib/eal/common/eal_interrupts.h
@@ -22,6 +22,7 @@ struct rte_intr_handle {
 		/**< Max vector count, default RTE_MAX_RXTX_INTR_VEC_ID */
 	int *efds;  /**< intr vectors/efds mapping */
 	struct rte_epoll_event *elist; /**< intr vector epoll event */
+	bool *elist_dup; /**< elist fd is a dup that EAL closes */
 	uint16_t vec_list_size;
 	int *intr_vec;                 /**< intr vector number array */
 };
diff --git a/lib/eal/common/eal_private.h b/lib/eal/common/eal_private.h
index 60441ac0f2..109e755cdc 100644
--- a/lib/eal/common/eal_private.h
+++ b/lib/eal/common/eal_private.h
@@ -185,6 +185,24 @@ int rte_eal_tailqs_init(void);
  */
 int rte_eal_intr_init(void);
 
+struct rte_intr_handle;
+
+/**
+ * Tell whether the fd of an Rx interrupt event is a dup that EAL closes.
+ *
+ * This function is private to EAL.
+ */
+bool eal_intr_elist_dup_get(const struct rte_intr_handle *intr_handle,
+	int index);
+
+/**
+ * Record whether the fd of an Rx interrupt event is a dup that EAL closes.
+ *
+ * This function is private to EAL.
+ */
+void eal_intr_elist_dup_set(struct rte_intr_handle *intr_handle, int index,
+	bool dup);
+
 /**
  * Init alarm mechanism. This is to allow a callback be called after
  * specific time.
diff --git a/lib/eal/linux/eal_interrupts.c b/lib/eal/linux/eal_interrupts.c
index c63956cde5..c916595961 100644
--- a/lib/eal/linux/eal_interrupts.c
+++ b/lib/eal/linux/eal_interrupts.c
@@ -4,6 +4,7 @@
 
 #include <uapi/linux/vfio.h>
 
+#include <fcntl.h>
 #include <stdio.h>
 #include <stdint.h>
 #include <stdlib.h>
@@ -1471,6 +1472,48 @@ rte_epoll_ctl(int epfd, int op, int fd,
 	return 0;
 }
 
+static int
+eal_intr_rx_add_dup(struct rte_intr_handle *intr_handle, unsigned int efd_idx,
+		int epfd, int fd, struct rte_epoll_event *rev)
+{
+	int dup_fd;
+	int rc;
+
+	dup_fd = fcntl(fd, F_DUPFD_CLOEXEC, 0);
+	if (dup_fd < 0)
+		rc = -errno;
+	else
+		rc = rte_epoll_ctl(epfd, EPOLL_CTL_ADD, dup_fd, rev);
+	if (rc != 0) {
+		rte_atomic_store_explicit(&rev->status, RTE_EPOLL_INVALID,
+			rte_memory_order_relaxed);
+		if (dup_fd >= 0)
+			close(dup_fd);
+		return rc;
+	}
+
+	eal_intr_elist_dup_set(intr_handle, efd_idx, true);
+	return 0;
+}
+
+static int
+eal_intr_rx_del(struct rte_intr_handle *intr_handle, unsigned int efd_idx,
+		struct rte_epoll_event *rev)
+{
+	int fd = rev->fd;
+	int rc;
+
+	rc = rte_epoll_ctl(rev->epfd, EPOLL_CTL_DEL, fd, rev);
+	if (rc != 0)
+		eal_epoll_data_safe_free(rev);
+	if (eal_intr_elist_dup_get(intr_handle, efd_idx)) {
+		eal_intr_elist_dup_set(intr_handle, efd_idx, false);
+		close(fd);
+	}
+
+	return rc;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_rx_ctl)
 int
 rte_intr_rx_ctl(struct rte_intr_handle *intr_handle, int epfd,
@@ -1481,6 +1524,7 @@ rte_intr_rx_ctl(struct rte_intr_handle *intr_handle, int epfd,
 	int epfd_op;
 	unsigned int efd_idx;
 	int rc = 0;
+	int fd;
 
 	efd_idx = (vec >= RTE_INTR_VEC_RXTX_OFFSET) ?
 		(vec - RTE_INTR_VEC_RXTX_OFFSET) : vec;
@@ -1507,15 +1551,17 @@ rte_intr_rx_ctl(struct rte_intr_handle *intr_handle, int epfd,
 		epdata->data   = data;
 		epdata->cb_fun = (rte_intr_event_cb_t)eal_intr_proc_rxtx_intr;
 		epdata->cb_arg = (void *)intr_handle;
-		rc = rte_epoll_ctl(epfd, epfd_op,
-			rte_intr_efds_index_get(intr_handle, efd_idx), rev);
+		fd = rte_intr_efds_index_get(intr_handle, efd_idx);
+		rc = rte_epoll_ctl(epfd, epfd_op, fd, rev);
+		if (rc == -EEXIST)
+			rc = eal_intr_rx_add_dup(intr_handle, efd_idx, epfd, fd,
+				rev);
 		if (!rc)
 			EAL_LOG(DEBUG,
 				"efd %d associated with vec %d added on epfd %d",
 				rev->fd, vec, epfd);
 		break;
 	case RTE_INTR_EVENT_DEL:
-		epfd_op = EPOLL_CTL_DEL;
 		rev = rte_intr_elist_index_get(intr_handle, efd_idx);
 		if (rte_atomic_load_explicit(&rev->status,
 				rte_memory_order_relaxed) == RTE_EPOLL_INVALID) {
@@ -1523,7 +1569,7 @@ rte_intr_rx_ctl(struct rte_intr_handle *intr_handle, int epfd,
 			return -EPERM;
 		}
 
-		rc = rte_epoll_ctl(rev->epfd, epfd_op, rev->fd, rev);
+		rc = eal_intr_rx_del(intr_handle, efd_idx, rev);
 		break;
 	default:
 		EAL_LOG(ERR, "event op type mismatch");
@@ -1545,10 +1591,7 @@ rte_intr_free_epoll_fd(struct rte_intr_handle *intr_handle)
 		if (rte_atomic_load_explicit(&rev->status,
 				rte_memory_order_relaxed) == RTE_EPOLL_INVALID)
 			continue;
-		if (rte_epoll_ctl(rev->epfd, EPOLL_CTL_DEL, rev->fd, rev)) {
-			/* force free if the entry valid */
-			eal_epoll_data_safe_free(rev);
-		}
+		eal_intr_rx_del(intr_handle, i, rev);
 	}
 }
 

---
base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
change-id: 20261215-intr-rx-ctl-epfd-72b6a6542807

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>

