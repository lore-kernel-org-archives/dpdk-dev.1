Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FC8606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 14:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=biblOTQ+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0145B40A8B;
	Wed,  9 Dec 2026 15:08:47 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id F246C40A7F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 15:08:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796825326;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pd0bcEzUuWMEypdMbMHlKJ9oo/G9uLNbJm/5wLPYFj4=;
 b=biblOTQ+UZjoeRGuXeJwLWRSImPmvX7Pzg2MgmlW2qe/vgtPTzqJFi2wqtH86eq0m7CYWF
 TZd4j6GjjMXznI4RkDy+MH+O09e+s9FCyZPmMzqD1MLHKZ6F9lJQBjgPeudnu5ueHqHHDV
 ZKWRrQUtThP96y0zGBQZ0HkhZ53mAwI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-480-fm24N_46NtOXT2w_piQNzg-1; Wed,
 9 Dec 2026 14:08:39 +0000
X-MC-Unique: fm24N_46NtOXT2w_piQNzg-1
X-Mimecast-MFC-AGG-ID: fm24N_46NtOXT2w_piQNzg_1796825318
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9457118FC150; Wed,  9 Dec 2026 14:08:37 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BADE3BA4; Wed,  9 Dec 2026 14:08:34 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Yipeng Wang <yipeng1.wang@intel.com>,
 Sameh Gobriel <sameh.gobriel@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Honnappa Nagarahalli <honnappa.nagarahalli@arm.com>,
 =?UTF-8?q?Abdullah=20=C3=96mer=20Yama=C3=A7?= <omer.yamac@ceng.metu.edu.tr>
Cc: stable@dpdk.org
Subject: [PATCH dpdk 1/5] hash: fix concurrent reclaim of RCU defer queue
Date: Wed,  9 Dec 2026 15:08:11 +0100
Message-ID: <20261209140808.476751-9-rjarry@redhat.com>
In-Reply-To: <20261209140808.476751-8-rjarry@redhat.com>
References: <20261209140808.476751-8-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Fo4M0DvVCLBl7rhfaLfxGi4tJ9xGdSOdubBwdDnplJ0_1796825318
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

rte_hash_rcu_qsbr_dq_reclaim() does not take the writer lock. It can
run while a writer reclaims from rte_hash_del_key() or when no free key
index is left. Both return key indexes and extendable buckets to their
free rings with single producer enqueues, which corrupts the rings when
done concurrently. Key indexes are lost until the table is full.

The rings are created multi-producer. Use multi-producer enqueues when
returning key indexes and buckets.

Fixes: 567bb951716f ("hash: reclaim RCU defer queue")
Cc: stable@dpdk.org

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---
 app/test/test_hash.c       | 91 ++++++++++++++++++++++++++++++++++++++
 lib/hash/rte_cuckoo_hash.c |  8 ++--
 2 files changed, 95 insertions(+), 4 deletions(-)

diff --git a/app/test/test_hash.c b/app/test/test_hash.c
index 640a33e16cde..f8ee3035f954 100644
--- a/app/test/test_hash.c
+++ b/app/test/test_hash.c
@@ -2427,6 +2427,96 @@ test_hash_rcu_qsbr_dq_reclaim(void)
 	return 0;
 }
 
+#define RECLAIM_CONCURRENT_ENTRIES 64
+#define RECLAIM_CONCURRENT_ITERATIONS 2000000
+
+static RTE_ATOMIC(bool) reclaim_concurrent_done;
+
+static int
+test_hash_reclaim_concurrent_writer(void *arg)
+{
+	struct rte_hash *h = arg;
+	int ret = 0;
+
+	for (uint32_t i = 0; i < RECLAIM_CONCURRENT_ITERATIONS; i++) {
+		uint32_t key = i % RECLAIM_CONCURRENT_ENTRIES;
+
+		if (rte_hash_add_key(h, &key) < 0 || rte_hash_del_key(h, &key) < 0) {
+			ret = -1;
+			break;
+		}
+	}
+	rte_atomic_store_explicit(&reclaim_concurrent_done, true, rte_memory_order_release);
+
+	return ret;
+}
+
+/*
+ * Reclaim the defer queue while a writer adds and deletes keys. The writer
+ * also reclaims from rte_hash_del_key(). Check that no key index is lost or
+ * handed out twice.
+ */
+static int
+test_hash_rcu_qsbr_dq_reclaim_concurrent(void)
+{
+	struct rte_hash_parameters params = {
+		.name = "test_hash_reclaim_concurrent",
+		.entries = RECLAIM_CONCURRENT_ENTRIES,
+		.key_len = sizeof(uint32_t),
+		.socket_id = SOCKET_ID_ANY,
+		.extra_flag = RTE_HASH_EXTRA_FLAGS_RW_CONCURRENCY_LF,
+	};
+	struct rte_hash_rcu_config rcu_cfg = {.mode = RTE_HASH_QSBR_MODE_DQ};
+	uint8_t seen[RECLAIM_CONCURRENT_ENTRIES + 1] = {0};
+	struct rte_rcu_qsbr *qsv = NULL;
+	struct rte_hash *h = NULL;
+	unsigned int lcore;
+	int ret = -1;
+	int32_t pos;
+
+	lcore = rte_get_next_lcore(-1, 1, 0);
+	if (lcore >= RTE_MAX_LCORE) {
+		printf("Not enough lcores, skipping\n");
+		return TEST_SKIPPED;
+	}
+
+	h = rte_hash_create(&params);
+	if (h == NULL)
+		goto end;
+	qsv = rte_zmalloc(NULL, rte_rcu_qsbr_get_memsize(RTE_MAX_LCORE), RTE_CACHE_LINE_SIZE);
+	if (qsv == NULL || rte_rcu_qsbr_init(qsv, RTE_MAX_LCORE) != 0)
+		goto end;
+	rcu_cfg.v = qsv;
+	if (rte_hash_rcu_qsbr_add(h, &rcu_cfg) != 0)
+		goto end;
+
+	rte_atomic_store_explicit(&reclaim_concurrent_done, false, rte_memory_order_relaxed);
+	rte_eal_remote_launch(test_hash_reclaim_concurrent_writer, h, lcore);
+	while (!rte_atomic_load_explicit(&reclaim_concurrent_done, rte_memory_order_acquire))
+		rte_hash_rcu_qsbr_dq_reclaim(h, NULL, NULL, NULL);
+	if (rte_eal_wait_lcore(lcore) != 0) {
+		printf("writer failed\n");
+		goto end;
+	}
+	rte_hash_rcu_qsbr_dq_reclaim(h, NULL, NULL, NULL);
+
+	/* All key indexes must be available exactly once. */
+	for (uint32_t key = 0; key < RECLAIM_CONCURRENT_ENTRIES; key++) {
+		pos = rte_hash_add_key(h, &key);
+		if (pos < 0 || pos > RECLAIM_CONCURRENT_ENTRIES || seen[pos]) {
+			printf("key %u: invalid position %d\n", key, pos);
+			goto end;
+		}
+		seen[pos] = 1;
+	}
+
+	ret = 0;
+end:
+	rte_hash_free(h);
+	rte_free(qsv);
+	return ret;
+}
+
 static void *old_data;
 
 static void
@@ -2653,6 +2743,7 @@ static struct unit_test_suite hash_test_suite = {
 		TEST_CASE(test_hash_rcu_qsbr_sync_mode_no_ext),
 		TEST_CASE(test_hash_rcu_qsbr_sync_mode_ext),
 		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim),
+		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim_concurrent),
 		TEST_CASE(test_hash_rcu_qsbr_replace_auto_free),
 		TEST_CASES_END()
 	}
diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
index 5d495ae973a4..a83ec07da921 100644
--- a/lib/hash/rte_cuckoo_hash.c
+++ b/lib/hash/rte_cuckoo_hash.c
@@ -981,7 +981,7 @@ enqueue_slot_back(const struct rte_hash *h,
 		cached_free_slots->objs[cached_free_slots->len] = slot_id;
 		cached_free_slots->len++;
 	} else
-		rte_ring_sp_enqueue_elem(h->free_slots, &slot_id,
+		rte_ring_mp_enqueue_elem(h->free_slots, &slot_id,
 						sizeof(uint32_t));
 }
 
@@ -1836,7 +1836,7 @@ __hash_rcu_qsbr_free_resource(void *p, void *e, unsigned int n)
 
 	if (h->ext_table_support && rcu_dq_entry.ext_bkt_idx != EMPTY_SLOT)
 		/* Recycle empty ext bkt to free list. */
-		rte_ring_sp_enqueue_elem(h->free_ext_bkts,
+		rte_ring_mp_enqueue_elem(h->free_ext_bkts,
 			&rcu_dq_entry.ext_bkt_idx, sizeof(uint32_t));
 
 	/* Return key indexes to free slot ring */
@@ -2119,7 +2119,7 @@ __rte_hash_del_key_with_hash(const struct rte_hash *h, const void *key,
 			if (h->hash_rcu_cfg == NULL)
 				h->ext_bkt_to_free[ret] = index;
 		} else
-			rte_ring_sp_enqueue_elem(h->free_ext_bkts, &index,
+			rte_ring_mp_enqueue_elem(h->free_ext_bkts, &index,
 							sizeof(uint32_t));
 	}
 
@@ -2201,7 +2201,7 @@ rte_hash_free_key_with_position(const struct rte_hash *h,
 		uint32_t index = h->ext_bkt_to_free[position];
 		if (index) {
 			/* Recycle empty ext bkt to free list. */
-			rte_ring_sp_enqueue_elem(h->free_ext_bkts, &index,
+			rte_ring_mp_enqueue_elem(h->free_ext_bkts, &index,
 							sizeof(uint32_t));
 			h->ext_bkt_to_free[position] = 0;
 		}
-- 
2.56.1

