Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487C0606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=EORjGA8o
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7D87E42EF6;
	Thu, 10 Dec 2026 13:30:36 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id F2BA842DE3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:08 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id CF07F6000498;
 Thu, 10 Dec 2026 13:30:08 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aPDQChAf-FWJ; Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id BCB15600048C;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com BCB15600048C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905806;
 bh=Cyws2O9NP7EB3482FYCgBSmLyUPmaqlKu2gCCrAZiww=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=EORjGA8o7wDZWEN1d+19rNdnhPItE4p5J9Yl0A6IJj5Jv2GS2wt0UhAnEEU1es4LM
 r/0RCt8RqQu1qJKqapVCvHMG2c1byykRe3HHovOgCKc6d3zlJt86VQLy+VCVrhjvEt
 mxKSClnitqo8MB5UCshkPBxxk1cwD4nLb4mzoXajJAmLndtsEsEVX1VnYW2bjJV67y
 IL6NFiiRCColPQ3nVCQDDEPTF/uHG6djh6uJqais/15AVQjyjlGfox1BauWArAawXb
 TJ2R6pX2mQdv7WnWD0ZrmxomDlQWHSCsxJ22CuuTCVb1X3lApuocLhK0HtbfpPmsr0
 rZPF7PXUYsZUQ==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 3539818000B6;
 Thu, 10 Dec 2026 20:30:05 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 51/60] drivers: defer DPIO interrupts and bind DPAA2 event
 workers
Date: Thu, 10 Dec 2026 17:59:32 +0530
Message-ID: <20261210122942.1609436-52-prashant.gupta_3@nxp.com>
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

Create the DPIO eventfd on first interrupt initialization rather than
during device discovery. Retain the eventfd and selected VFIO IRQ index
across interrupt disable and re-enable, and close it at device teardown.

Validate IRQ capabilities and counts, preserve setup errors and close
new eventfds on handle setup failure. Keep DPNI link interrupts on their
fixed IRQ index and preserve retryable DPIO interrupt cleanup.

Bind non-shared event ports to the worker's physical CPU on first
dequeue. Cache successful IRQ affinity and stashing configuration and
rate-limit retries after failure. Use complete interrupt lines and exact
device-token matching when locating the IRQ.

Document eventfd ownership and worker affinity requirements.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/eventdevs/dpaa2.rst           |  10 ++
 drivers/bus/fslmc/fslmc_vfio.c           |  73 ++++----
 drivers/bus/fslmc/fslmc_vfio.h           |   4 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c | 208 +++++++++++++++--------
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h |  12 +-
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h  |   3 +
 drivers/event/dpaa2/dpaa2_eventdev.c     |  27 +++
 drivers/event/dpaa2/dpaa2_eventdev.h     |   2 +
 drivers/net/dpaa2/dpaa2_ethdev.c         |   2 +-
 9 files changed, 233 insertions(+), 108 deletions(-)

diff --git a/doc/guides/eventdevs/dpaa2.rst b/doc/guides/eventdevs/dpaa2.rst
index a3f2949fa2..d463328e73 100644
--- a/doc/guides/eventdevs/dpaa2.rst
+++ b/doc/guides/eventdevs/dpaa2.rst
@@ -168,6 +168,9 @@ Event-port DPIOs use a private epoll instance, DQRR interrupt threshold one,
 and zero holdoff. Polling/Tx portals and standalone push schedulers do not
 enable interrupts during allocation. Ethernet Rx queue interrupts are
 initialized on demand by the net driver and use the application's epoll.
+DPIO eventfds are created on first interrupt initialization, not discovery.
+The eventfd and selected VFIO IRQ index survive disable/re-enable and are
+released only when the DPIO is destroyed.
 ``DPAA2_PORTAL_INTR_THRESHOLD`` and ``DPAA2_PORTAL_INTR_TIMEOUT`` are no
 longer read.
 
@@ -199,6 +202,13 @@ calls from different processes as well as different threads.
 A blocking dequeue holds this lock until the call returns.
 Link changes and port configuration still require application serialization.
 
+On the first nonzero dequeue request, a non-serialized port attempts to bind
+its process-local DPIO's stashing and IRQ affinity to the worker's physical CPU.
+Pin the worker to one CPU; an EAL lcore ID is not a physical CPU ID.
+Failures are logged and retried at most once per second without stopping Rx.
+Successful binding lasts until DPIO release; tear down and set up the port
+before changing worker CPU. Serialized ports skip this binding.
+
 Serialization applies to individual calls, not the entire event-processing
 interval between dequeue and forward or release.
 Atomic contexts remain local to their portal and do not extend across
diff --git a/drivers/bus/fslmc/fslmc_vfio.c b/drivers/bus/fslmc/fslmc_vfio.c
index 93d4dd7d99..90944bcdfc 100644
--- a/drivers/bus/fslmc/fslmc_vfio.c
+++ b/drivers/bus/fslmc/fslmc_vfio.c
@@ -14,6 +14,7 @@
 #include <stdlib.h>
 #include <fcntl.h>
 #include <errno.h>
+#include <limits.h>
 #include <sys/ioctl.h>
 #include <sys/stat.h>
 #include <sys/mman.h>
@@ -1505,9 +1506,10 @@ int rte_dpaa2_intr_enable(struct rte_intr_handle *intr_handle, int index)
 	vfio_dev_fd = rte_intr_dev_fd_get(intr_handle);
 	ret = ioctl(vfio_dev_fd, VFIO_DEVICE_SET_IRQS, irq_set);
 	if (ret) {
+		ret = -errno;
 		DPAA2_BUS_ERR("Error:dpaa2 SET IRQs fd=%d, err = %d(%s)",
-			      rte_intr_fd_get(intr_handle), errno,
-			      strerror(errno));
+			      rte_intr_fd_get(intr_handle), -ret,
+			      strerror(-ret));
 		return ret;
 	}
 
@@ -1532,65 +1534,73 @@ int rte_dpaa2_intr_disable(struct rte_intr_handle *intr_handle, int index)
 
 	vfio_dev_fd = rte_intr_dev_fd_get(intr_handle);
 	ret = ioctl(vfio_dev_fd, VFIO_DEVICE_SET_IRQS, irq_set);
-	if (ret)
+	if (ret) {
+		ret = -errno;
 		DPAA2_BUS_ERR("Error disabling dpaa2 interrupts for fd %d",
 			rte_intr_fd_get(intr_handle));
+	}
 
 	return ret;
 }
 
-/* set up interrupt support (but not enable interrupts) */
+/* Set up one eventfd; the caller retains it until device teardown. */
 int
 rte_dpaa2_vfio_setup_intr(struct rte_intr_handle *intr_handle,
-			  int vfio_dev_fd,
-			  int num_irqs)
+	int vfio_dev_fd, uint32_t num_irqs, uint32_t flag)
 {
-	int i, ret;
+	uint32_t i;
+	int ret, fd;
+
+	if (!intr_handle || num_irqs > INT_MAX) {
+		DPAA2_BUS_ERR("Invalid VFIO interrupt setup parameters");
+		return -EINVAL;
+	}
 
-	/* start from MSI-X interrupt type */
+	/* Find an eventfd-capable interrupt with the requested flags. */
 	for (i = 0; i < num_irqs; i++) {
 		struct vfio_irq_info irq_info = { .argsz = sizeof(irq_info) };
-		int fd = -1;
 
 		irq_info.index = i;
 
 		ret = ioctl(vfio_dev_fd, VFIO_DEVICE_GET_IRQ_INFO, &irq_info);
 		if (ret < 0) {
-			DPAA2_BUS_ERR("Cannot get IRQ(%d) info, error %i (%s)",
-				      i, errno, strerror(errno));
+			ret = -errno;
+			DPAA2_BUS_ERR("Failed(%d) to get IRQ(%u) info (%s)",
+				ret, i, strerror(-ret));
 			return ret;
 		}
 
-		/* if this vector cannot be used with eventfd,
-		 * fail if we explicitly
-		 * specified interrupt type, otherwise continue
-		 */
-		if ((irq_info.flags & VFIO_IRQ_INFO_EVENTFD) == 0)
+		if (!irq_info.count || !(irq_info.flags & VFIO_IRQ_INFO_EVENTFD) ||
+			(irq_info.flags & flag) != flag)
 			continue;
 
 		/* set up an eventfd for interrupts */
 		fd = eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
 		if (fd < 0) {
-			DPAA2_BUS_ERR("Cannot set up eventfd, error %i (%s)",
-				errno, strerror(errno));
-			return fd;
+			ret = -errno;
+			DPAA2_BUS_ERR("Cannot set up eventfd, error %d (%s)",
+				ret, strerror(-ret));
+			return ret;
 		}
 
-		if (rte_intr_fd_set(intr_handle, fd) ||
-				rte_intr_type_set(intr_handle, RTE_INTR_HANDLE_VFIO_MSI) ||
-				rte_intr_dev_fd_set(intr_handle, vfio_dev_fd)) {
-			int error = -rte_errno;
-
-			close(fd);
-			rte_intr_fd_set(intr_handle, -1);
-			rte_intr_dev_fd_set(intr_handle, -1);
-			return error;
+		ret = rte_intr_type_set(intr_handle, RTE_INTR_HANDLE_VFIO_MSI);
+		if (!ret)
+			ret = rte_intr_dev_fd_set(intr_handle, vfio_dev_fd);
+		/* Publish the fd after all other fallible setup is complete. */
+		if (!ret)
+			ret = rte_intr_fd_set(intr_handle, fd);
+		if (ret) {
+			DPAA2_BUS_ERR("Failed to configure interrupt handle: %d", ret);
+			if (close(fd))
+				DPAA2_BUS_ERR("Failed to close new eventfd: %s", strerror(errno));
+			return ret;
 		}
 
-		return 0;
+		return i;
 	}
 
 	/* if we're here, we haven't found a suitable interrupt vector */
+	DPAA2_BUS_ERR("No usable VFIO eventfd interrupt vector");
 	return -EIO;
 }
 
@@ -1609,9 +1619,10 @@ fslmc_vfio_dev_setup(struct rte_dpaa2_device *dev)
 	}
 
 	if (dev->dev_type == DPAA2_ETH) {
+		/* DPNI link interrupts use fixed IRQ index zero. */
 		ret = rte_dpaa2_vfio_setup_intr(dev->intr_handle, dev_fd,
-						device_info.num_irqs);
-		if (ret) {
+			RTE_MIN(device_info.num_irqs, 1U), VFIO_IRQ_INFO_EVENTFD);
+		if (ret < 0) {
 			DPAA2_BUS_ERR("Interrupt setup failed for %s: %d",
 				      dev->device.name, ret);
 			fslmc_vfio_dev_close(dev);
diff --git a/drivers/bus/fslmc/fslmc_vfio.h b/drivers/bus/fslmc/fslmc_vfio.h
index 766d91bbd9..f08c0da15e 100644
--- a/drivers/bus/fslmc/fslmc_vfio.h
+++ b/drivers/bus/fslmc/fslmc_vfio.h
@@ -25,9 +25,9 @@ int rte_dpaa2_intr_enable(struct rte_intr_handle *intr_handle, int index);
 __rte_internal
 int rte_dpaa2_intr_disable(struct rte_intr_handle *intr_handle, int index);
 
+/* Returns the selected IRQ index or a negative error; call once per handle. */
 int rte_dpaa2_vfio_setup_intr(struct rte_intr_handle *intr_handle,
-			      int vfio_dev_fd,
-			      int num_irqs);
+	int vfio_dev_fd, uint32_t num_irqs, uint32_t flag);
 
 int fslmc_vfio_core_cluster_sdest(uint32_t cpu_id, uint32_t svr);
 
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index 6ea577a0a6..6eda22cd28 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -12,6 +12,8 @@
 #include <stdlib.h>
 #include <fcntl.h>
 #include <errno.h>
+#include <ctype.h>
+#include <limits.h>
 #include <stdarg.h>
 #include <inttypes.h>
 #include <signal.h>
@@ -131,14 +133,14 @@ dpaa2_get_core_id(void)
 	rte_cpuset_t cpuset;
 	int i, ret, cpu_id = -1;
 
-	ret = pthread_getaffinity_np(pthread_self(), sizeof(cpu_set_t),
+	ret = pthread_getaffinity_np(pthread_self(), sizeof(cpuset),
 		&cpuset);
 	if (ret) {
 		DPAA2_BUS_ERR("pthread_getaffinity_np() failed");
-		return ret;
+		return -ret;
 	}
 
-	for (i = 0; i < RTE_MAX_LCORE; i++) {
+	for (i = 0; i < CPU_SETSIZE; i++) {
 		if (CPU_ISSET(i, &cpuset)) {
 			if (cpu_id == -1)
 				cpu_id = i;
@@ -151,59 +153,94 @@ dpaa2_get_core_id(void)
 	return cpu_id;
 }
 
-static void
-dpaa2_affine_dpio_intr_to_respective_core(int32_t dpio_id, int cpu_id)
+static int
+dpaa2_dpio_irq_number(const char *line, const char *match)
 {
-#define STRING_LEN	28
-#define AFFINITY_LEN	128
-	uint32_t cpu_mask = 1;
-	size_t len = 0;
-	char *temp = NULL, *token = NULL;
-	char string[STRING_LEN];
-	char smp_affinity[AFFINITY_LEN];
-	FILE *file;
-
-	snprintf(string, STRING_LEN, "dpio.%d", dpio_id);
-	file = fopen("/proc/interrupts", "r");
-	if (!file) {
-		DPAA2_BUS_WARN("Failed to open /proc/interrupts file");
-		return;
-	}
-	while (getline(&temp, &len, file) != -1) {
-		if ((strstr(temp, string)) != NULL) {
-			token = strtok(temp, ":");
+	const char *p = line;
+	char *end;
+	size_t len = strlen(match);
+	long irq;
+	unsigned char before, after;
+
+	while ((p = strstr(p, match))) {
+		before = p == line ? ' ' : p[-1];
+		after = p[len];
+		if (!(isalnum(before) || before == '_' || before == '.' || before == '-') &&
+			!(isalnum(after) || after == '_' || after == '.' || after == '-'))
 			break;
-		}
+		p += len;
 	}
+	if (!p)
+		return -ENOENT;
 
-	if (!token) {
-		DPAA2_BUS_WARN("Failed to get interrupt id for dpio.%d",
-			       dpio_id);
-		free(temp);
-		fclose(file);
-		return;
-	}
+	while (isspace((unsigned char)*line))
+		line++;
+	if (!isdigit((unsigned char)*line))
+		return -EINVAL;
+	errno = 0;
+	irq = strtol(line, &end, 10);
+	if (errno || *end != ':' || irq > INT_MAX)
+		return -EINVAL;
+	return irq;
+}
 
-	cpu_mask = cpu_mask << cpu_id;
-	snprintf(smp_affinity, AFFINITY_LEN, "/proc/irq/%s/smp_affinity", token);
-	free(temp);
-	fclose(file);
+static int
+dpaa2_dpio_intr_affinity_set(struct dpaa2_dpio_dev *dpio_dev, int cpu_id)
+{
+	char *line = NULL, match[32], path[64];
+	size_t capacity = 0;
+	FILE *fp;
+	int irq = -ENOENT, ret = 0;
 
-	file = fopen(smp_affinity, "w");
-	if (file == NULL) {
-		DPAA2_BUS_WARN("Failed to open %s", smp_affinity);
-		return;
+	if (cpu_id < 0 || cpu_id >= CPU_SETSIZE) {
+		DPAA2_BUS_ERR("Invalid physical CPU %d", cpu_id);
+		return -EINVAL;
 	}
-	fprintf(file, "%X\n", cpu_mask);
-	fflush(file);
 
-	if (ferror(file)) {
-		fclose(file);
-		DPAA2_BUS_WARN("Failed to write to %s", smp_affinity);
-		return;
+	snprintf(match, sizeof(match), "dpio.%d", dpio_dev->hw_id);
+	fp = fopen("/proc/interrupts", "r");
+	if (!fp) {
+		ret = -errno;
+		DPAA2_BUS_ERR("Failed to open /proc/interrupts: %d", ret);
+		return ret;
+	}
+	for (;;) {
+		errno = 0;
+		if (getline(&line, &capacity, fp) < 0) {
+			if (!feof(fp))
+				ret = errno ? -errno : -EIO;
+			break;
+		}
+		irq = dpaa2_dpio_irq_number(line, match);
+		if (irq != -ENOENT)
+			break;
+	}
+	free(line);
+	if (fclose(fp) && !ret)
+		ret = -errno;
+	if (!ret && irq < 0)
+		ret = irq;
+	if (ret) {
+		DPAA2_BUS_ERR("Failed to find IRQ for %s: %d", match, ret);
+		return ret;
 	}
 
-	fclose(file);
+	snprintf(path, sizeof(path), "/proc/irq/%d/smp_affinity_list", irq);
+	fp = fopen(path, "w");
+	if (!fp) {
+		ret = -errno;
+		DPAA2_BUS_ERR("Failed to open %s: %d", path, ret);
+		return ret;
+	}
+	if (fprintf(fp, "%d\n", cpu_id) < 0 || fflush(fp))
+		ret = errno ? -errno : -EIO;
+	if (fclose(fp) && !ret)
+		ret = -errno;
+	if (ret)
+		DPAA2_BUS_ERR("Failed to write %s: %d", path, ret);
+	else
+		DPAA2_BUS_DEBUG("%s IRQ %d affined to CPU %d", match, irq, cpu_id);
+	return ret;
 }
 
 /* Pin the dpio's MSI IRQ to the calling lcore's core (best-effort), so a
@@ -211,12 +248,15 @@ dpaa2_affine_dpio_intr_to_respective_core(int32_t dpio_id, int cpu_id)
  */
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_affine_intr_to_core)
 void
-dpaa2_dpio_affine_intr_to_core(int32_t dpio_id)
+dpaa2_dpio_affine_intr_to_core(struct dpaa2_dpio_dev *dpio_dev)
 {
-	int cpu_id = dpaa2_get_core_id();
+	int cpu_id = dpaa2_get_core_id(), ret;
 
-	if (cpu_id >= 0)
-		dpaa2_affine_dpio_intr_to_respective_core(dpio_id, cpu_id);
+	if (cpu_id >= 0) {
+		ret = dpaa2_dpio_intr_affinity_set(dpio_dev, cpu_id);
+		if (ret)
+			DPAA2_BUS_ERR("Failed(%d) to affinity interrupt on core.%d", ret, cpu_id);
+	}
 }
 
 /* threshold: DQRR fill raising DQRI (< ring depth); timeout: holdoff in ITP units.
@@ -242,6 +282,13 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 		DPAA2_BUS_ERR("DPIO.%d has pending epoll cleanup", dpio_dev->hw_id);
 		return -EBUSY;
 	}
+	if (dpio_dev->intr_index < 0) {
+		ret = rte_dpaa2_vfio_setup_intr(dpio_dev->intr_handle,
+			dpio_dev->vfio_fd, dpio_dev->num_irqs, VFIO_IRQ_INFO_EVENTFD);
+		if (ret < 0)
+			return ret;
+		dpio_dev->intr_index = ret;
+	}
 
 	/* The event PMD dequeues by sleeping on a private epoll instance owned
 	 * by the portal, so build it here. The net rx-queue-interrupt path
@@ -282,7 +329,7 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 		}
 	}
 
-	ret = rte_dpaa2_intr_enable(dpio_dev->intr_handle, 0);
+	ret = rte_dpaa2_intr_enable(dpio_dev->intr_handle, dpio_dev->intr_index);
 	if (ret) {
 		DPAA2_BUS_ERR("Failed(%d) to enable dpio interrupt", ret);
 		goto cleanup;
@@ -311,7 +358,7 @@ int dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev)
 
 	if (dpio_dev->intr_enabled) {
 		qbman_swp_interrupt_set_inhibit(dpio_dev->sw_portal, 1);
-		ret = rte_dpaa2_intr_disable(dpio_dev->intr_handle, 0);
+		ret = rte_dpaa2_intr_disable(dpio_dev->intr_handle, dpio_dev->intr_index);
 		if (ret) {
 			DPAA2_BUS_ERR("DPIO interrupt disable failed: %d", ret);
 			return ret;
@@ -373,6 +420,24 @@ dpaa2_configure_stashing(struct dpaa2_dpio_dev *dpio_dev, int cpu_id)
 	return 0;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_dpio_bind_to_current_cpu)
+int
+dpaa2_dpio_bind_to_current_cpu(struct dpaa2_dpio_dev *dpio_dev)
+{
+	int cpu = dpaa2_get_core_id();
+	int ret;
+
+	if (cpu < 0) {
+		DPAA2_BUS_WARN("DPIO.%d worker is not pinned to one physical CPU",
+			dpio_dev->hw_id);
+		return -EINVAL;
+	}
+	ret = dpaa2_configure_stashing(dpio_dev, cpu);
+	if (ret)
+		return ret;
+	return dpaa2_dpio_intr_affinity_set(dpio_dev, cpu);
+}
+
 static int dpaa2_put_qbman_swp(struct dpaa2_dpio_dev *dpio_dev, bool orphan)
 {
 	int ret;
@@ -611,8 +676,11 @@ rte_dpaa2_alloc_dpio_device(bool interrupt, uint32_t threshold, int32_t cpu)
 			DPAA2_BUS_ERR("DPIO.%d interrupt setup failed: %d", dpio_dev->hw_id, ret);
 			goto release;
 		}
-		if (cpu >= 0)
-			dpaa2_affine_dpio_intr_to_respective_core(dpio_dev->hw_id, cpu);
+		if (cpu >= 0) {
+			ret = dpaa2_dpio_intr_affinity_set(dpio_dev, cpu);
+			if (ret)
+				goto release;
+		}
 	}
 
 	return dpio_dev;
@@ -658,7 +726,8 @@ dpaa2_close_dpio_device(int object_id)
 			rte_free(dpio_dev->dpio);
 		}
 		TAILQ_REMOVE(&dpio_dev_list, dpio_dev, next);
-		rte_intr_fd_close(dpio_dev->intr_handle);
+		if (dpio_dev->intr_index >= 0)
+			rte_intr_fd_close(dpio_dev->intr_handle);
 		/* dev_fd is closed by caller, clear reference here. */
 		rte_intr_dev_fd_set(dpio_dev->intr_handle, -1);
 		rte_intr_instance_free(dpio_dev->intr_handle);
@@ -712,6 +781,9 @@ dpaa2_create_dpio_device(int vdev_fd,
 
 	dpio_dev->dpio = NULL;
 	dpio_dev->epoll_fd = -1;
+	dpio_dev->intr_index = -1;
+	dpio_dev->vfio_fd = vdev_fd;
+	dpio_dev->num_irqs = obj_info->num_irqs;
 	dpio_dev->hw_id = object_id;
 	if (soc_family == SVR_LX2160A) {
 		dpio_dev->max_pull_size = DPAA2_LX2_DQRR_RING_SIZE;
@@ -731,6 +803,11 @@ dpaa2_create_dpio_device(int vdev_fd,
 		DPAA2_BUS_ERR("Failed to allocate intr handle");
 		goto err;
 	}
+	ret = rte_intr_fd_set(dpio_dev->intr_handle, -1);
+	if (ret) {
+		DPAA2_BUS_ERR("Failed to initialize DPIO interrupt fd: %d", ret);
+		goto err;
+	}
 
 	dpio_dev->dpio = rte_zmalloc(NULL, sizeof(struct fsl_mc_io),
 				     RTE_CACHE_LINE_SIZE);
@@ -740,8 +817,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 	}
 
 	dpio_dev->dpio->regs = dpio_dev->mc_portal;
-	if (dpio_open(dpio_dev->dpio, CMD_PRI_LOW, dpio_dev->hw_id,
-		      &dpio_dev->token)) {
+	if (dpio_open(dpio_dev->dpio, CMD_PRI_LOW, dpio_dev->hw_id, &dpio_dev->token)) {
 		DPAA2_BUS_ERR("Failed to allocate IO space");
 		goto err;
 	}
@@ -756,8 +832,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 		goto err;
 	}
 
-	if (dpio_get_attributes(dpio_dev->dpio, CMD_PRI_LOW,
-				dpio_dev->token, &attr)) {
+	if (dpio_get_attributes(dpio_dev->dpio, CMD_PRI_LOW, dpio_dev->token, &attr)) {
 		DPAA2_BUS_ERR("DPIO Get attribute failed");
 		goto err;
 	}
@@ -774,8 +849,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 
 	dpio_dev->ce_size = reg_info.size;
 	dpio_dev->qbman_portal_ce_paddr = (size_t)mmap(NULL, reg_info.size,
-				PROT_WRITE | PROT_READ, MAP_SHARED,
-				vdev_fd, reg_info.offset);
+		PROT_WRITE | PROT_READ, MAP_SHARED, vdev_fd, reg_info.offset);
 
 	reg_info.index = DPAA2_SWP_CINH_REGION;
 	if (ioctl(vdev_fd, VFIO_DEVICE_GET_REGION_INFO, &reg_info)) {
@@ -785,8 +859,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 
 	dpio_dev->ci_size = reg_info.size;
 	dpio_dev->qbman_portal_ci_paddr = (size_t)mmap(NULL, reg_info.size,
-				PROT_WRITE | PROT_READ, MAP_SHARED,
-				vdev_fd, reg_info.offset);
+		PROT_WRITE | PROT_READ, MAP_SHARED, vdev_fd, reg_info.offset);
 
 	/* Configure & setup SW portal */
 	p_des.block = NULL;
@@ -809,12 +882,6 @@ dpaa2_create_dpio_device(int vdev_fd,
 	io_space_count++;
 	dpio_dev->index = io_space_count;
 
-	if (rte_dpaa2_vfio_setup_intr(dpio_dev->intr_handle, vdev_fd, 1)) {
-		DPAA2_BUS_ERR("Fail to setup interrupt for %d",
-			      dpio_dev->hw_id);
-		goto err;
-	}
-
 	dpio_dev->eqresp = rte_zmalloc(NULL, MAX_EQ_RESP_ENTRIES *
 				     (sizeof(struct qbman_result) +
 				     sizeof(struct eqresp_metadata)),
@@ -827,8 +894,6 @@ dpaa2_create_dpio_device(int vdev_fd,
 				MAX_EQ_RESP_ENTRIES);
 
 
-	TAILQ_INSERT_TAIL(&dpio_dev_list, dpio_dev, next);
-
 	if (!dpaa2_portal_key) {
 		/* create the key, supplying a function that'll be invoked
 		 * when a portal affined thread will be deleted.
@@ -842,6 +907,7 @@ dpaa2_create_dpio_device(int vdev_fd,
 		}
 	}
 
+	TAILQ_INSERT_TAIL(&dpio_dev_list, dpio_dev, next);
 	return 0;
 
 err:
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 8a13b7b6ec..0c588d4e12 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -77,7 +77,7 @@ int dpaa2_affine_qbman_swp(void);
 __rte_internal
 int dpaa2_affine_qbman_ethrx_swp(void);
 
-/* set up / tear down a DPIO portal's DQRI interrupt (rx-queue interrupt mode) */
+/* Lazily create the eventfd once per DPIO lifetime and arm its DQRI interrupt. */
 __rte_internal
 int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 	uint32_t timeout, bool build_epoll);
@@ -86,9 +86,15 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, uint32_t threshold,
 __rte_internal
 int dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev);
 
-/* pin a DPIO's MSI IRQ to the calling lcore's core (rx-queue interrupt mode) */
+/* Pin a DPIO's MSI IRQ to the caller's physical CPU (rx-queue interrupt mode). */
 __rte_internal
-void dpaa2_dpio_affine_intr_to_core(int32_t dpio_id);
+void dpaa2_dpio_affine_intr_to_core(struct dpaa2_dpio_dev *dpio_dev);
+
+/* Bind stashing and IRQ affinity; caller must exclusively own the portal.
+ * Requires a thread pinned to one physical CPU. Returns 0 or a negative error.
+ */
+__rte_internal
+int dpaa2_dpio_bind_to_current_cpu(struct dpaa2_dpio_dev *dpio_dev);
 
 /* Allocate FQ dequeue storage for the largest supported pull, before DPIO binding. */
 __rte_internal
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index 0effc51ea9..dbd867dd10 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -137,6 +137,9 @@ struct dpaa2_dpio_dev {
 		/**< Physical address of Cache Inhibit Area */
 	uintptr_t ci_size; /**< Size of the CI region */
 	struct rte_intr_handle *intr_handle; /* Interrupt related info */
+	int32_t vfio_fd;
+	uint32_t num_irqs;
+	int32_t intr_index; /**< Selected IRQ index, or -1 before eventfd setup */
 	int32_t	epoll_fd; /**< Owned private epoll fd, or -1; excludes application epoll */
 	int32_t hw_id; /**< An unique ID of this DPIO device instance */
 	uint8_t intr_enabled; /**< DQRI portal interrupt already set up */
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.c b/drivers/event/dpaa2/dpaa2_eventdev.c
index af843b176d..e637da6d02 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.c
+++ b/drivers/event/dpaa2/dpaa2_eventdev.c
@@ -235,6 +235,9 @@ dpaa2_eventdev_port_lookup(struct dpaa2_event_port *ev_port, bool create,
 		if (!runtime->dpio_dev) {
 			DPAA2_EVENTDEV_ERR("No local DPIO for event port%u", ev_port->port_id);
 			rte_errno = ENODEV;
+		} else {
+			runtime->worker_bound = false;
+			runtime->bind_retry_tsc = 0;
 		}
 	}
 	if (runtime && !runtime->dpio_dev)
@@ -398,6 +401,8 @@ dpaa2_eventdev_runtime_cleanup(struct dpaa2_event_port *runtime)
 	if (ret)
 		return ret;
 	runtime->dpio_dev = NULL;
+	runtime->worker_bound = false;
+	runtime->bind_retry_tsc = 0;
 	return 0;
 }
 
@@ -424,6 +429,8 @@ dpaa2_eventdev_process_cleanup(const struct rte_eventdev_data *data, int port_id
 				ev_port->pending_dq = NULL;
 				ev_port->channel_mask = 0;
 				ev_port->push_enabled = false;
+				ev_port->worker_bound = false;
+				ev_port->bind_retry_tsc = 0;
 			} else {
 				ret = dpaa2_eventdev_runtime_cleanup(ev_port);
 				if (ret)
@@ -840,6 +847,24 @@ dpaa2_eventdev_process_atomic(struct dpaa2_dpio_dev *dpio_dev,
 	ev->impl_opaque = qbman_get_dqrr_idx(dq) + 1;
 }
 
+static void
+dpaa2_eventdev_bind_worker(struct dpaa2_event_port *runtime)
+{
+	uint64_t now = rte_get_timer_cycles();
+	int ret;
+
+	if (now < runtime->bind_retry_tsc)
+		return;
+	ret = dpaa2_dpio_bind_to_current_cpu(runtime->dpio_dev);
+	if (ret) {
+		DPAA2_EVENTDEV_WARN("Event port%u worker binding failed: %d; will retry",
+			runtime->port_id, ret);
+		runtime->bind_retry_tsc = now + rte_get_timer_hz();
+		return;
+	}
+	runtime->worker_bound = true;
+}
+
 static uint16_t
 dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 	uint16_t nb_events, uint64_t timeout_ms)
@@ -872,6 +897,8 @@ dpaa2_eventdev_dequeue_burst(void *port, struct rte_event ev[],
 		dpaa2_dq_atomic_release(dpio_dev);
 	if (!nb_events)
 		goto flush;
+	if (unlikely(!ev_port->port_atomic && !runtime->worker_bound))
+		dpaa2_eventdev_bind_worker(runtime);
 
 	do {
 		dq = runtime->pending_dq;
diff --git a/drivers/event/dpaa2/dpaa2_eventdev.h b/drivers/event/dpaa2/dpaa2_eventdev.h
index c4f755aca7..cd06cde51c 100644
--- a/drivers/event/dpaa2/dpaa2_eventdev.h
+++ b/drivers/event/dpaa2/dpaa2_eventdev.h
@@ -81,6 +81,8 @@ struct dpaa2_event_port {
 	bool port_atomic;
 	bool cleanup_pending;
 	bool push_enabled;
+	bool worker_bound;
+	uint64_t bind_retry_tsc;
 	rte_spinlock_t port_lock;
 	uint32_t channel_mask;
 	uint32_t linked_queues;
diff --git a/drivers/net/dpaa2/dpaa2_ethdev.c b/drivers/net/dpaa2/dpaa2_ethdev.c
index e9b7c1f37a..b9eec185b2 100644
--- a/drivers/net/dpaa2/dpaa2_ethdev.c
+++ b/drivers/net/dpaa2/dpaa2_ethdev.c
@@ -3706,7 +3706,7 @@ dpaa2_napi_subscribe(struct rte_eth_dev *dev, uint16_t queue_id,
 	/* pin this portal's MSI to the worker's core: a CDAN wake then lands on
 	 * the same core the worker sleeps on, instead of the default spread.
 	 */
-	dpaa2_dpio_affine_intr_to_core(dpio->hw_id);
+	dpaa2_dpio_affine_intr_to_core(dpio);
 	return ret;
 }
 
-- 
2.43.0

