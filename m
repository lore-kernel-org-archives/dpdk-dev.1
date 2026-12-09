Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00F5606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Bp8dgC4u
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 44959427A5;
	Wed,  9 Dec 2026 17:10:26 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id C50AF40B9E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:10:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796832623;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=q5NvnajCdvMRXWYn/UTL/7pUEdJPf200tT8ScPptCjg=;
 b=Bp8dgC4uW1qRFadXLCanvqFvsEHcjwHpIdmeYX0nQ3Fdj/sY8wpq0lNuCR8ZqVZjwXccLf
 trXncmPrT6lflUR9jq0eRCJP30t1N8+p5cvR6m/iR9IbW14/k4FdP+H/+55WdJBF+EoPFn
 fqgMXf0u2WH7HsyyqN5aarw2dQVxzXc=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-648-_xB2Ls0xMfm1gOxSnEx2LA-1; Wed,
 9 Dec 2026 16:10:18 +0000
X-MC-Unique: _xB2Ls0xMfm1gOxSnEx2LA-1
X-Mimecast-MFC-AGG-ID: _xB2Ls0xMfm1gOxSnEx2LA_1796832617
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 24399184552F; Wed,  9 Dec 2026 16:10:17 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 45A201956064; Wed,  9 Dec 2026 16:10:15 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Yipeng Wang <yipeng1.wang@intel.com>,
 Sameh Gobriel <sameh.gobriel@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Cc: stable@dpdk.org
Subject: [PATCH dpdk v2 3/5] hash: do not wait for readers when replacing data
Date: Wed,  9 Dec 2026 17:09:55 +0100
Message-ID: <20261209160951.504224-10-rjarry@redhat.com>
In-Reply-To: <20261209160951.504224-7-rjarry@redhat.com>
References: <20261209140808.476751-8-rjarry@redhat.com>
 <20261209160951.504224-7-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: sHDD65tLSDxNUylpUWgXI2uiDjSXy52F3gVx6SpKm1E_1796832617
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

When RCU is configured with a free_key_data_func callback, overwriting
the data of an existing key puts the old data pointer in the RCU defer
queue. The queue is sized for one entry per key index, but the number
of replaced data pointers is not bounded. Once the queue is full,
rte_rcu_qsbr_synchronize() is called while holding the writer lock. If
the calling thread is a registered reader, it waits for itself forever.
Other writers are blocked meanwhile.

Do not update the data in place. Store a copy of the key with the new
data in a new key index, replace the current index in the bucket and
reclaim the old one like a deleted key. The defer queue then holds at
most one entry per key index and can never be full. Readers always find
a key with its matching data.

The key position changes on overwrite and rte_hash_add_key_data() may
fail with -ENOSPC when no free key index is left, like for a new key.
Overwriting with the same data pointer no longer frees it.

Fixes: 50d943929acf ("hash: free replaced data on overwrite when RCU is configured")
Cc: stable@dpdk.org

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---
 app/test/test_hash.c                   |  96 ++++++++++++++++++++
 doc/guides/rel_notes/release_27_03.rst |   5 ++
 lib/hash/rte_cuckoo_hash.c             | 118 ++++++++++++++-----------
 lib/hash/rte_hash.h                    |  12 ++-
 4 files changed, 176 insertions(+), 55 deletions(-)

diff --git a/app/test/test_hash.c b/app/test/test_hash.c
index c4bf161df2c7..85cdd2354685 100644
--- a/app/test/test_hash.c
+++ b/app/test/test_hash.c
@@ -2712,6 +2712,101 @@ test_hash_rcu_qsbr_replace_auto_free(void)
 	return ret;
 }
 
+static unsigned int replace_freed;
+
+static void
+test_hash_replace_free_func(void *p __rte_unused, void *key_data __rte_unused)
+{
+	replace_freed++;
+}
+
+/*
+ * Replacing data must not wait for readers, even when it is done by a reader
+ * which does not report a quiescent state. It may fail with -ENOSPC instead.
+ */
+static int
+test_hash_rcu_qsbr_replace_no_block(void)
+{
+	struct rte_hash_rcu_config rcu = {
+		.mode = RTE_HASH_QSBR_MODE_DQ,
+		.free_key_data_func = test_hash_replace_free_func,
+	};
+	struct rte_hash_parameters params = {
+		.name = "test_replace_no_block",
+		.entries = 16,
+		.key_len = sizeof(uint32_t),
+		.socket_id = SOCKET_ID_ANY,
+		.extra_flag = RTE_HASH_EXTRA_FLAGS_RW_CONCURRENCY_LF,
+	};
+	unsigned int replaced = 0;
+	uintptr_t last = 1;
+	struct rte_hash *hash;
+	uint32_t key = 55;
+	int ret = -1;
+	void *data;
+	int status;
+
+	hash = rte_hash_create(&params);
+	if (hash == NULL)
+		goto end;
+	rcu.v = rte_zmalloc(NULL, rte_rcu_qsbr_get_memsize(RTE_MAX_LCORE), RTE_CACHE_LINE_SIZE);
+	if (rcu.v == NULL || rte_rcu_qsbr_init(rcu.v, RTE_MAX_LCORE) != 0)
+		goto end;
+	if (rte_hash_rcu_qsbr_add(hash, &rcu) != 0)
+		goto end;
+
+	/* This thread is a reader which never reports a quiescent state. */
+	if (rte_rcu_qsbr_thread_register(rcu.v, 0) != 0)
+		goto end;
+	rte_rcu_qsbr_thread_online(rcu.v, 0);
+	replace_freed = 0;
+
+	if (rte_hash_add_key_data(hash, &key, (void *)last) != 0)
+		goto end;
+
+	for (uintptr_t i = 2; i < 1000; i++) {
+		status = rte_hash_add_key_data(hash, &key, (void *)i);
+		if (status == 0) {
+			last = i;
+			replaced++;
+		} else if (status != -ENOSPC) {
+			printf("replace failed: %d\n", status);
+			goto end;
+		}
+	}
+	if (replaced == 0 || replace_freed != 0) {
+		printf("replaced %u, freed %u\n", replaced, replace_freed);
+		goto end;
+	}
+	if (rte_hash_lookup_data(hash, &key, &data) < 0 || data != (void *)last) {
+		printf("wrong data after replace\n");
+		goto end;
+	}
+
+	/* Replaced data is freed once readers are quiescent. */
+	rte_rcu_qsbr_quiescent(rcu.v, 0);
+	rte_hash_rcu_qsbr_dq_reclaim(hash, NULL, NULL, NULL);
+	if (replace_freed != replaced) {
+		printf("replaced %u, freed %u\n", replaced, replace_freed);
+		goto end;
+	}
+	if (rte_hash_add_key_data(hash, &key, (void *)(last + 1)) != 0) {
+		printf("replace after reclaim failed\n");
+		goto end;
+	}
+
+	ret = 0;
+end:
+	if (rcu.v != NULL) {
+		rte_rcu_qsbr_thread_offline(rcu.v, 0);
+		rte_rcu_qsbr_thread_unregister(rcu.v, 0);
+	}
+	rte_hash_free(hash);
+	rte_free(rcu.v);
+
+	return ret;
+}
+
 /*
  * Wrapper functions for tests that take parameters.
  */
@@ -2810,6 +2905,7 @@ static struct unit_test_suite hash_test_suite = {
 		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim_concurrent),
 		TEST_CASE(test_hash_multi_writer_non_eal),
 		TEST_CASE(test_hash_rcu_qsbr_replace_auto_free),
+		TEST_CASE(test_hash_rcu_qsbr_replace_no_block),
 		TEST_CASES_END()
 	}
 };
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca6e..33302389b64d 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -84,6 +84,11 @@ API Changes
    Also, make sure to start the actual text at the margin.
    =======================================================
 
+* hash: When RCU is configured with a ``free_key_data_func`` callback,
+  overwriting the data of an existing key with ``rte_hash_add_key_data()``
+  moves the key to a new position instead of waiting for readers.
+  It may fail with ``-ENOSPC`` if no free position is available.
+
 
 ABI Changes
 -----------
diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
index ab8c8211fc70..aae75b5a7951 100644
--- a/lib/hash/rte_cuckoo_hash.c
+++ b/lib/hash/rte_cuckoo_hash.c
@@ -298,7 +298,6 @@ EAL_REGISTER_TAILQ(rte_hash_tailq)
 struct __rte_hash_rcu_dq_entry {
 	uint32_t key_idx;
 	uint32_t ext_bkt_idx;
-	void *old_data;
 };
 
 RTE_EXPORT_SYMBOL(rte_hash_find_existing)
@@ -1001,56 +1000,87 @@ enqueue_slot_back(const struct rte_hash *h,
 						sizeof(uint32_t));
 }
 
+static void
+__hash_rcu_qsbr_free_resource(void *p, void *e, unsigned int n);
+
 /*
- * When RCU is configured with a free function, auto-free the overwritten
- * data pointer via RCU.
+ * When RCU is configured with a free function, the data of an existing key is
+ * not updated in place. A copy of the key with the new data is stored in a new
+ * key index which replaces the current one in the bucket. The current index is
+ * then reclaimed like a deleted key, along with its data. Readers always find
+ * a key with its matching data and the defer queue holds at most one entry per
+ * key index.
  */
-static inline void
-__rte_hash_rcu_auto_free_old_data(const struct rte_hash *h, void *d)
+static inline bool
+replace_key_index(const struct rte_hash *h)
+{
+	return h->hash_rcu_cfg != NULL && h->hash_rcu_cfg->free_key_data_func != NULL;
+}
+
+/*
+ * Free a key index unlinked from its bucket after readers stop using it.
+ * Writer holds the lock before calling this.
+ */
+static void
+rcu_free_key_index(const struct rte_hash *h, uint32_t key_idx, uint32_t ext_bkt_idx)
 {
 	struct __rte_hash_rcu_dq_entry rcu_dq_entry = {
-		.key_idx = EMPTY_SLOT, /* sentinel value for __hash_rcu_qsbr_free_resource */
-		.old_data = d,
+		.key_idx = key_idx,
+		.ext_bkt_idx = ext_bkt_idx,
 	};
 
-	if (d == NULL || h->hash_rcu_cfg == NULL || h->hash_rcu_cfg->free_key_data_func == NULL)
-		return;
-
 	if (h->dq == NULL || rte_rcu_qsbr_dq_enqueue(h->dq, &rcu_dq_entry) != 0) {
-		/* SYNC mode or enqueue failed in DQ mode */
+		/* Wait for quiescent state change if using
+		 * RTE_HASH_QSBR_MODE_SYNC or if RCU enqueue failed.
+		 */
 		rte_rcu_qsbr_synchronize(h->hash_rcu_cfg->v, RTE_QSBR_THRID_INVALID);
-		h->hash_rcu_cfg->free_key_data_func(h->hash_rcu_cfg->key_data_ptr, d);
+		__hash_rcu_qsbr_free_resource((void *)((uintptr_t)h), &rcu_dq_entry, 1);
 	}
 }
 
 /* Search a key from bucket and update its data.
  * Writer holds the lock before calling this.
+ * If replace_key_index(), new_idx holds a copy of the key with the new data
+ * and replaces the current key index. If new_idx is EMPTY_SLOT, the key is
+ * reported as not found so that the caller allocates one.
+ * Returns the index where the key is stored or -1 if not found.
  */
 static inline int32_t
 search_and_update(const struct rte_hash *h, void *data, const void *key,
-	struct rte_hash_bucket *bkt, uint16_t sig)
+	struct rte_hash_bucket *bkt, uint16_t sig, uint32_t new_idx)
 {
 	int i;
 	struct rte_hash_key *k, *keys = h->key_store;
-	void *old_data;
+	uint32_t old_idx;
 
 	for (i = 0; i < RTE_HASH_BUCKET_ENTRIES; i++) {
 		if (bkt->sig_current[i] == sig) {
 			k = (struct rte_hash_key *) ((char *)keys +
 					bkt->key_idx[i] * (size_t)h->key_entry_size);
 			if (rte_hash_cmp_eq(key, k->key, h) == 0) {
+				if (replace_key_index(h) && rte_atomic_load_explicit(&k->pdata,
+						rte_memory_order_relaxed) != data) {
+					if (new_idx == EMPTY_SLOT)
+						return -1;
+					/* The store to the new key and data
+					 * should not leak after the store to
+					 * key_idx. Release them to the readers.
+					 */
+					old_idx = bkt->key_idx[i];
+					rte_atomic_store_explicit(&bkt->key_idx[i],
+						new_idx, rte_memory_order_release);
+					rcu_free_key_index(h, old_idx, EMPTY_SLOT);
+					return new_idx - 1;
+				}
 				/* The store to application data at *data
 				 * should not leak after the store to pdata
 				 * in the key store. i.e. pdata is the guard
 				 * variable. Release the application data
 				 * to the readers.
 				 */
-				old_data = rte_atomic_exchange_explicit(&k->pdata,
+				rte_atomic_store_explicit(&k->pdata,
 					data,
 					rte_memory_order_release);
-
-				__rte_hash_rcu_auto_free_old_data(h, old_data);
-
 				/*
 				 * Return index where key is stored,
 				 * subtracting the first dummy index
@@ -1083,7 +1113,7 @@ rte_hash_cuckoo_insert_mw(const struct rte_hash *h,
 	/* Check if key was inserted after last check but before this
 	 * protected region in case of inserting duplicated keys.
 	 */
-	ret = search_and_update(h, data, key, prim_bkt, sig);
+	ret = search_and_update(h, data, key, prim_bkt, sig, new_idx);
 	if (ret != -1) {
 		__hash_rw_writer_unlock(h);
 		*ret_val = ret;
@@ -1091,7 +1121,7 @@ rte_hash_cuckoo_insert_mw(const struct rte_hash *h,
 	}
 
 	FOR_EACH_BUCKET(cur_bkt, sec_bkt) {
-		ret = search_and_update(h, data, key, cur_bkt, sig);
+		ret = search_and_update(h, data, key, cur_bkt, sig, new_idx);
 		if (ret != -1) {
 			__hash_rw_writer_unlock(h);
 			*ret_val = ret;
@@ -1158,7 +1188,7 @@ rte_hash_cuckoo_move_insert_mw(const struct rte_hash *h,
 	/* Check if key was inserted after last check but before this
 	 * protected region.
 	 */
-	ret = search_and_update(h, data, key, bkt, sig);
+	ret = search_and_update(h, data, key, bkt, sig, new_idx);
 	if (ret != -1) {
 		__hash_rw_writer_unlock(h);
 		*ret_val = ret;
@@ -1166,7 +1196,7 @@ rte_hash_cuckoo_move_insert_mw(const struct rte_hash *h,
 	}
 
 	FOR_EACH_BUCKET(cur_bkt, alt_bkt) {
-		ret = search_and_update(h, data, key, cur_bkt, sig);
+		ret = search_and_update(h, data, key, cur_bkt, sig, new_idx);
 		if (ret != -1) {
 			__hash_rw_writer_unlock(h);
 			*ret_val = ret;
@@ -1373,7 +1403,7 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 
 	/* Check if key is already inserted in primary location */
 	__hash_rw_writer_lock(h);
-	ret = search_and_update(h, data, key, prim_bkt, short_sig);
+	ret = search_and_update(h, data, key, prim_bkt, short_sig, EMPTY_SLOT);
 	if (ret != -1) {
 		__hash_rw_writer_unlock(h);
 		return ret;
@@ -1381,7 +1411,7 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 
 	/* Check if key is already inserted in secondary location */
 	FOR_EACH_BUCKET(cur_bkt, sec_bkt) {
-		ret = search_and_update(h, data, key, cur_bkt, short_sig);
+		ret = search_and_update(h, data, key, cur_bkt, short_sig, EMPTY_SLOT);
 		if (ret != -1) {
 			__hash_rw_writer_unlock(h);
 			return ret;
@@ -1424,7 +1454,8 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 	if (ret == 0)
 		return slot_id - 1;
 	else if (ret == 1) {
-		enqueue_slot_back(h, cached_free_slots, slot_id);
+		if (ret_val != (int32_t)slot_id - 1)
+			enqueue_slot_back(h, cached_free_slots, slot_id);
 		return ret_val;
 	}
 
@@ -1434,7 +1465,8 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 	if (ret == 0)
 		return slot_id - 1;
 	else if (ret == 1) {
-		enqueue_slot_back(h, cached_free_slots, slot_id);
+		if (ret_val != (int32_t)slot_id - 1)
+			enqueue_slot_back(h, cached_free_slots, slot_id);
 		return ret_val;
 	}
 
@@ -1445,7 +1477,8 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 	if (ret == 0)
 		return slot_id - 1;
 	else if (ret == 1) {
-		enqueue_slot_back(h, cached_free_slots, slot_id);
+		if (ret_val != (int32_t)slot_id - 1)
+			enqueue_slot_back(h, cached_free_slots, slot_id);
 		return ret_val;
 	}
 
@@ -1460,16 +1493,18 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
 	 */
 	__hash_rw_writer_lock(h);
 	/* We check for duplicates again since could be inserted before the lock */
-	ret = search_and_update(h, data, key, prim_bkt, short_sig);
+	ret = search_and_update(h, data, key, prim_bkt, short_sig, slot_id);
 	if (ret != -1) {
-		enqueue_slot_back(h, cached_free_slots, slot_id);
+		if (ret != (int32_t)slot_id - 1)
+			enqueue_slot_back(h, cached_free_slots, slot_id);
 		goto failure;
 	}
 
 	FOR_EACH_BUCKET(cur_bkt, sec_bkt) {
-		ret = search_and_update(h, data, key, cur_bkt, short_sig);
+		ret = search_and_update(h, data, key, cur_bkt, short_sig, slot_id);
 		if (ret != -1) {
-			enqueue_slot_back(h, cached_free_slots, slot_id);
+			if (ret != (int32_t)slot_id - 1)
+				enqueue_slot_back(h, cached_free_slots, slot_id);
 			goto failure;
 		}
 	}
@@ -1832,14 +1867,6 @@ __hash_rcu_qsbr_free_resource(void *p, void *e, unsigned int n)
 
 	RTE_SET_USED(n);
 
-	if (rcu_dq_entry.key_idx == EMPTY_SLOT) {
-		/* Overwrite case: free old data only, do not recycle slot */
-		RTE_ASSERT(h->hash_rcu_cfg->free_key_data_func != NULL);
-		h->hash_rcu_cfg->free_key_data_func(h->hash_rcu_cfg->key_data_ptr,
-						    rcu_dq_entry.old_data);
-		return;
-	}
-
 	keys = h->key_store;
 
 	k = (struct rte_hash_key *) ((char *)keys +
@@ -2067,7 +2094,6 @@ __rte_hash_del_key_with_hash(const struct rte_hash *h, const void *key,
 	int32_t ret, i;
 	uint16_t short_sig;
 	uint32_t index = EMPTY_SLOT;
-	struct __rte_hash_rcu_dq_entry rcu_dq_entry;
 
 	short_sig = get_short_sig(sig);
 	prim_bucket_idx = get_prim_bucket_index(h, sig);
@@ -2142,17 +2168,7 @@ __rte_hash_del_key_with_hash(const struct rte_hash *h, const void *key,
 	/* Using internal RCU QSBR */
 	if (h->hash_rcu_cfg) {
 		/* Key index where key is stored, adding the first dummy index */
-		rcu_dq_entry.key_idx = ret + 1;
-		rcu_dq_entry.ext_bkt_idx = index;
-		if (h->dq == NULL || rte_rcu_qsbr_dq_enqueue(h->dq, &rcu_dq_entry) != 0) {
-			/* Wait for quiescent state change if using
-			 * RTE_HASH_QSBR_MODE_SYNC or if RCU enqueue failed.
-			 */
-			rte_rcu_qsbr_synchronize(h->hash_rcu_cfg->v,
-						 RTE_QSBR_THRID_INVALID);
-			__hash_rcu_qsbr_free_resource((void *)((uintptr_t)h),
-						      &rcu_dq_entry, 1);
-		}
+		rcu_free_key_index(h, ret + 1, index);
 	}
 	__hash_rw_writer_unlock(h);
 	return ret;
diff --git a/lib/hash/rte_hash.h b/lib/hash/rte_hash.h
index e33f0aea0f5e..44eb06bc674b 100644
--- a/lib/hash/rte_hash.h
+++ b/lib/hash/rte_hash.h
@@ -227,8 +227,10 @@ rte_hash_max_key_id(const struct rte_hash *h);
  * table creation.
  * If the key exists already in the table, this API updates its value
  * with 'data' passed in this API. If RCU is configured with a
- * free_key_data_func callback, the old data is automatically
- * deferred-freed via RCU. Otherwise, it is the responsibility of
+ * free_key_data_func callback, the key is moved to a new position
+ * along with 'data' and the old data is automatically deferred-freed
+ * via RCU. In that case, this API may fail with -ENOSPC if no free
+ * position is available. Otherwise, it is the responsibility of
  * the application to manage any memory associated with the old value.
  * The readers might still be using the old value even after this API
  * has returned.
@@ -256,8 +258,10 @@ rte_hash_add_key_data(const struct rte_hash *h, const void *key, void *data);
  * table creation.
  * If the key exists already in the table, this API updates its value
  * with 'data' passed in this API. If RCU is configured with a
- * free_key_data_func callback, the old data is automatically
- * deferred-freed via RCU. Otherwise, it is the responsibility of
+ * free_key_data_func callback, the key is moved to a new position
+ * along with 'data' and the old data is automatically deferred-freed
+ * via RCU. In that case, this API may fail with -ENOSPC if no free
+ * position is available. Otherwise, it is the responsibility of
  * the application to manage any memory associated with the old value.
  * The readers might still be using the old value even after this API
  * has returned.
-- 
2.56.1

