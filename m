Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA36606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 22:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hn3QATmb
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 11C59401EA;
	Tue, 15 Dec 2026 23:04:19 +0100 (CET)
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by mails.dpdk.org (Postfix) with ESMTPS id CFBB6401BC;
 Tue, 15 Dec 2026 23:04:16 +0100 (CET)
Received: from [127.0.1.1] (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 0035BB00571;
 Tue, 15 Dec 2026 23:04:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797372256;
 bh=k8PHsDf4OTs5i7mW84TFh+qov1PNErSPNSarWMF6n+0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=hn3QATmbq/y836ubYE0BdTeXZp4tl5bhun0JDqp6HllNEHVGXUFQF5lFa+YD7E6/x
 xbZr0mAIHOO69oJbUtbh0rOQSn2rR1ZCrAKMZ13nv0PEqwvPFPD8+dHhFNsaKdynru
 nRMJJNq8Kg17iIZAW96KEvSggFigQT01KGoFJlLHF8rj8Gelvsd9EUu4ZXsVRkhaNi
 2MGzcoJDEySSMatrBX0W9/GizW5MZ8pgM7M/nKFDjDfvF0FF/iFjB5orbA8K5p20I1
 cFHeHuPbysQAhQJm78J2QkK/sg5VjpaptkjQqVGKGsL+ts0A0BRzySNpFoZYg9L025
 XbEjfpXnEex1A==
From: Vincent Jardin <vjardin@free.fr>
Date: Tue, 15 Dec 2026 23:03:30 +0100
Subject: [PATCH 2/2] interrupts: keep the vectors that share an FD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-intr-rx-ctl-epfd-v1-2-c66172ce00a5@free.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797372213; l=10874;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=k8PHsDf4OTs5i7mW84TFh+qov1PNErSPNSarWMF6n+0=;
 b=TgWUr3rsTa6wPbnA+Sed3UudjdChtX+kpv7m8gZ454nsaDWzrpH0seJGVxAWfjv7U6FQOxu1t
 ccsO3oNHvKqDWxga/RPEYZ6V/IzDk0m4bv/jpUu/xxQbZLbJ8sxU0Ee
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
 app/test/test_interrupts.c             | 21 ++++++++++--
 lib/eal/common/eal_common_interrupts.c | 48 +++++++++++++++++++++++++++
 lib/eal/common/eal_interrupts.h        |  1 +
 lib/eal/common/eal_private.h           | 18 +++++++++++
 lib/eal/linux/eal_interrupts.c         | 59 +++++++++++++++++++++++++++++-----
 5 files changed, 136 insertions(+), 11 deletions(-)

diff --git a/app/test/test_interrupts.c b/app/test/test_interrupts.c
index cc619a8790..1e3c0807c3 100644
--- a/app/test/test_interrupts.c
+++ b/app/test/test_interrupts.c
@@ -239,7 +239,8 @@ test_interrupt_close(void)
 }
 
 /**
- * Tests for rte_intr_rx_ctl() with two epoll instances.
+ * Tests for rte_intr_rx_ctl() with two epoll instances and with two
+ * vectors that share their fd.
  */
 static int
 test_interrupt_rx_ctl(void)
@@ -259,8 +260,9 @@ test_interrupt_rx_ctl(void)
 	fd = eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
 	if (epfd < 0 || fd < 0 ||
 			rte_intr_type_set(intr_handle, RTE_INTR_HANDLE_EXT) ||
-			rte_intr_nb_efd_set(intr_handle, 1) ||
-			rte_intr_efds_index_set(intr_handle, 0, fd))
+			rte_intr_nb_efd_set(intr_handle, 2) ||
+			rte_intr_efds_index_set(intr_handle, 0, fd) ||
+			rte_intr_efds_index_set(intr_handle, 1, fd))
 		goto out;
 
 	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
@@ -279,11 +281,23 @@ test_interrupt_rx_ctl(void)
 		goto out;
 	}
 
+	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
+			RTE_INTR_EVENT_ADD, vec + 1, NULL) != 0) {
+		printf("fail to add a vector that shares its fd\n");
+		goto out;
+	}
 	if (rte_intr_rx_ctl(intr_handle, RTE_EPOLL_PER_THREAD,
 			RTE_INTR_EVENT_DEL, vec, NULL) != 0) {
 		printf("fail to delete a vector\n");
 		goto out;
 	}
+	if (write(fd, &count, sizeof(count)) != sizeof(count) ||
+			rte_epoll_wait(RTE_EPOLL_PER_THREAD, &event, 1,
+				TEST_INTERRUPT_CHECK_INTERVAL) != 1) {
+		printf("a vector lost the fd that it shares\n");
+		goto out;
+	}
+
 	if (rte_intr_rx_ctl(intr_handle, epfd, RTE_INTR_EVENT_ADD, vec,
 			NULL) != 0) {
 		printf("fail to add a vector to another epoll instance\n");
@@ -300,6 +314,7 @@ test_interrupt_rx_ctl(void)
 out:
 	rte_intr_free_epoll_fd(intr_handle);
 	rte_intr_efds_index_set(intr_handle, 0, -1);
+	rte_intr_efds_index_set(intr_handle, 1, -1);
 	if (fd >= 0)
 		close(fd);
 	if (epfd >= 0)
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
index 2a35440e4d..aa31015170 100644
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
@@ -1514,15 +1558,17 @@ rte_intr_rx_ctl(struct rte_intr_handle *intr_handle, int epfd,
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
@@ -1530,7 +1576,7 @@ rte_intr_rx_ctl(struct rte_intr_handle *intr_handle, int epfd,
 			return -EPERM;
 		}
 
-		rc = rte_epoll_ctl(rev->epfd, epfd_op, rev->fd, rev);
+		rc = eal_intr_rx_del(intr_handle, efd_idx, rev);
 		break;
 	default:
 		EAL_LOG(ERR, "event op type mismatch");
@@ -1552,10 +1598,7 @@ rte_intr_free_epoll_fd(struct rte_intr_handle *intr_handle)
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
 

-- 
2.43.0

