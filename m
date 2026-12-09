Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66122606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VAaXTm6+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4156640B8F;
	Wed,  9 Dec 2026 17:10:23 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 34DBB4026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:10:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796832621;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CFEZWPEXM+LiUQsZR9nPNyxb6k4YipzPNGCPmJy47LE=;
 b=VAaXTm6+pOFBG90/wvUe4BVWJMP2DmBvQs8ZG1SSjalPgzuQVi+nC/neqR3viTKA2as3UM
 H4nj9gOURVXLxh8qddcdbyU5U9WbKecSD5WCWjT3zDeRW+scfRUs3yrKWx5VFVxdorR/19
 vMjXWMidyOtvikxfTvrobdNzB1FAq5o=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-602-NSeH_7FKN9efn_KY6zmR9g-1; Wed,
 9 Dec 2026 16:10:16 +0000
X-MC-Unique: NSeH_7FKN9efn_KY6zmR9g-1
X-Mimecast-MFC-AGG-ID: NSeH_7FKN9efn_KY6zmR9g_1796832615
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D160618DB421; Wed,  9 Dec 2026 16:10:14 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DCECE1956064; Wed,  9 Dec 2026 16:10:12 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Yipeng Wang <yipeng1.wang@intel.com>,
 Sameh Gobriel <sameh.gobriel@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>
Cc: stable@dpdk.org
Subject: [PATCH dpdk v2 2/5] hash: fix free slot cache access from non-EAL
 threads
Date: Wed,  9 Dec 2026 17:09:54 +0100
Message-ID: <20261209160951.504224-9-rjarry@redhat.com>
In-Reply-To: <20261209160951.504224-7-rjarry@redhat.com>
References: <20261209140808.476751-8-rjarry@redhat.com>
 <20261209160951.504224-7-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: J0Z4-MGnVg4BEVIpBu4I02vlgz3eBQjmTkmVv5to2h4_1796832615
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With RTE_HASH_EXTRA_FLAGS_MULTI_WRITER_ADD, key indexes are allocated
from and returned to a cache indexed by rte_lcore_id(). In threads which
have no lcore id, rte_lcore_id() returns LCORE_ID_ANY and the cache is
accessed far beyond its array.

Use the global free ring directly in these threads. Since EAL threads
may dequeue from it concurrently, use a multi-consumer dequeue.

Fixes: 5915699153d7 ("hash: fix scaling by reducing contention")
Cc: stable@dpdk.org

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---

Notes:
    v2: fix test on archs without CRC32 hash and on Windows where thread
        exit code is lost after join

 app/test/test_hash.c       | 65 ++++++++++++++++++++++++++++++++++++++
 lib/hash/rte_cuckoo_hash.c | 39 ++++++++++++++++-------
 2 files changed, 92 insertions(+), 12 deletions(-)

diff --git a/app/test/test_hash.c b/app/test/test_hash.c
index f8ee3035f954..c4bf161df2c7 100644
--- a/app/test/test_hash.c
+++ b/app/test/test_hash.c
@@ -18,6 +18,7 @@
 #include <rte_eal.h>
 #include <rte_ip.h>
 #include <rte_string_fns.h>
+#include <rte_thread.h>
 
 #include "test.h"
 
@@ -2517,6 +2518,69 @@ test_hash_rcu_qsbr_dq_reclaim_concurrent(void)
 	return ret;
 }
 
+#define NON_EAL_KEYS 256
+
+/* The thread exit code is not reliable on Windows once the thread is gone. */
+static RTE_ATOMIC(uint32_t) non_eal_result;
+
+static uint32_t
+test_hash_non_eal_writer(void *arg)
+{
+	struct rte_hash *h = arg;
+	uint32_t key, ret = 0;
+
+	for (key = 0; ret == 0 && key < NON_EAL_KEYS; key++) {
+		if (rte_hash_add_key(h, &key) < 0)
+			ret = 1;
+	}
+	for (key = 0; ret == 0 && key < NON_EAL_KEYS; key++) {
+		if (rte_hash_lookup(h, &key) < 0)
+			ret = 2;
+	}
+	for (key = 0; ret == 0 && key < NON_EAL_KEYS; key++) {
+		if (rte_hash_del_key(h, &key) < 0)
+			ret = 3;
+	}
+	rte_atomic_store_explicit(&non_eal_result, ret, rte_memory_order_release);
+
+	return ret;
+}
+
+/*
+ * Multi-writer tables keep a cache of free key indexes per lcore. Threads
+ * which have no lcore id must not use it.
+ */
+static int
+test_hash_multi_writer_non_eal(void)
+{
+	struct rte_hash_parameters params = {
+		.name = "test_hash_mw_non_eal",
+		/* Leave room so that cuckoo insertion never fails. */
+		.entries = 2 * NON_EAL_KEYS,
+		.key_len = sizeof(uint32_t),
+		.socket_id = SOCKET_ID_ANY,
+		.extra_flag = RTE_HASH_EXTRA_FLAGS_MULTI_WRITER_ADD,
+	};
+	struct rte_hash *h;
+	rte_thread_t thread;
+	uint32_t ret;
+
+	h = rte_hash_create(&params);
+	TEST_ASSERT_NOT_NULL(h, "hash creation failed");
+
+	rte_atomic_store_explicit(&non_eal_result, UINT32_MAX, rte_memory_order_relaxed);
+	if (rte_thread_create(&thread, NULL, test_hash_non_eal_writer, h) != 0) {
+		rte_hash_free(h);
+		TEST_ASSERT(false, "thread creation failed");
+	}
+	rte_thread_join(thread, NULL);
+	ret = rte_atomic_load_explicit(&non_eal_result, rte_memory_order_acquire);
+	rte_hash_free(h);
+	TEST_ASSERT_EQUAL(ret, 0, "non-EAL writer failed at step %u", ret);
+
+	return TEST_SUCCESS;
+}
+
 static void *old_data;
 
 static void
@@ -2744,6 +2808,7 @@ static struct unit_test_suite hash_test_suite = {
 		TEST_CASE(test_hash_rcu_qsbr_sync_mode_ext),
 		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim),
 		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim_concurrent),
+		TEST_CASE(test_hash_multi_writer_non_eal),
 		TEST_CASE(test_hash_rcu_qsbr_replace_auto_free),
 		TEST_CASES_END()
 	}
diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
index a83ec07da921..ab8c8211fc70 100644
--- a/lib/hash/rte_cuckoo_hash.c
+++ b/lib/hash/rte_cuckoo_hash.c
@@ -967,6 +967,22 @@ rte_hash_reset(struct rte_hash *h)
 	__hash_rw_writer_unlock(h);
 }
 
+/* Threads which have no lcore id do not use a local cache. */
+static inline struct lcore_cache *
+get_local_cache(const struct rte_hash *h)
+{
+	unsigned int lcore_id;
+
+	if (!h->use_local_cache)
+		return NULL;
+
+	lcore_id = rte_lcore_id();
+	if (lcore_id == LCORE_ID_ANY)
+		return NULL;
+
+	return &h->local_free_slots[lcore_id];
+}
+
 /*
  * Function called to enqueue back an index in the cache/ring,
  * as slot has not being used and it can be used in the
@@ -977,7 +993,7 @@ enqueue_slot_back(const struct rte_hash *h,
 		struct lcore_cache *cached_free_slots,
 		uint32_t slot_id)
 {
-	if (h->use_local_cache) {
+	if (cached_free_slots != NULL) {
 		cached_free_slots->objs[cached_free_slots->len] = slot_id;
 		cached_free_slots->len++;
 	} else
@@ -1300,7 +1316,7 @@ alloc_slot(const struct rte_hash *h, struct lcore_cache *cached_free_slots)
 	unsigned int n_slots;
 	uint32_t slot_id;
 
-	if (h->use_local_cache) {
+	if (cached_free_slots != NULL) {
 		/* Try to get a free slot from the local cache */
 		if (cached_free_slots->len == 0) {
 			/* Need to get another burst of free slots from global ring */
@@ -1317,6 +1333,11 @@ alloc_slot(const struct rte_hash *h, struct lcore_cache *cached_free_slots)
 		/* Get a free slot from the local cache */
 		cached_free_slots->len--;
 		slot_id = cached_free_slots->objs[cached_free_slots->len];
+	} else if (h->use_local_cache) {
+		/* Other threads may dequeue concurrently */
+		if (rte_ring_mc_dequeue_elem(h->free_slots, &slot_id,
+						sizeof(uint32_t)) != 0)
+			return EMPTY_SLOT;
 	} else {
 		if (rte_ring_sc_dequeue_elem(h->free_slots, &slot_id,
 						sizeof(uint32_t)) != 0)
@@ -1337,7 +1358,6 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 	uint32_t ext_bkt_id = 0;
 	uint32_t slot_id;
 	int ret;
-	unsigned lcore_id;
 	unsigned int i;
 	struct lcore_cache *cached_free_slots = NULL;
 	int32_t ret_val;
@@ -1371,10 +1391,7 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 	__hash_rw_writer_unlock(h);
 
 	/* Did not find a match, so get a new slot for storing the new key */
-	if (h->use_local_cache) {
-		lcore_id = rte_lcore_id();
-		cached_free_slots = &h->local_free_slots[lcore_id];
-	}
+	cached_free_slots = get_local_cache(h);
 	slot_id = alloc_slot(h, cached_free_slots);
 	if (slot_id == EMPTY_SLOT) {
 		if (h->dq) {
@@ -1782,13 +1799,11 @@ rte_hash_lookup_data(const struct rte_hash *h, const void *key, void **data)
 static int
 free_slot(const struct rte_hash *h, uint32_t slot_id)
 {
-	unsigned lcore_id, n_slots;
-	struct lcore_cache *cached_free_slots = NULL;
+	struct lcore_cache *cached_free_slots = get_local_cache(h);
+	unsigned int n_slots;
 
 	/* Return key indexes to free slot ring */
-	if (h->use_local_cache) {
-		lcore_id = rte_lcore_id();
-		cached_free_slots = &h->local_free_slots[lcore_id];
+	if (cached_free_slots != NULL) {
 		/* Cache full, need to free it. */
 		if (cached_free_slots->len == LCORE_CACHE_SIZE) {
 			/* Need to enqueue the free slots in global ring. */
-- 
2.56.1

