Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5E2606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 14:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HJZCthDD
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A3B46427C0;
	Wed,  9 Dec 2026 15:08:55 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 9818E427A3
 for <dev@dpdk.org>; Wed,  9 Dec 2026 15:08:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796825334;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rXSEIj0fclxCNBu6Qbvfr4npe9UxEOdrdi+3KW8GJG8=;
 b=HJZCthDDu8IBvsvF+AhpHSA6vvcK5mpnUW2kEQulY286hFeenIsNj/zacP7gh0qKM7mQwZ
 FztbKjllxZoJSoDNVhU/41X9f/xn/Zbv/cU1taZhVIDinJXkHHGNWbCt4ATFba2ggSPQU2
 oEsWQ4nCvMPxiYA3paaJImxKcUPji4s=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-302-dcAP6UOrMtGumpO5RMc9tQ-1; Wed,
 9 Dec 2026 14:08:51 +0000
X-MC-Unique: dcAP6UOrMtGumpO5RMc9tQ-1
X-Mimecast-MFC-AGG-ID: dcAP6UOrMtGumpO5RMc9tQ_1796825329
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 974AF180AB15; Wed,  9 Dec 2026 14:08:48 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 321BDBA8; Wed,  9 Dec 2026 14:08:46 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Yipeng Wang <yipeng1.wang@intel.com>,
 Sameh Gobriel <sameh.gobriel@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Ray Kinsella <mdr@ashroe.eu>, Ruifeng Wang <ruifeng.wang@arm.com>,
 Dharmik Thakkar <dharmikjayesh.thakkar@arm.com>
Cc: stable@dpdk.org
Subject: [PATCH dpdk 5/5] hash: fix double free on delete with RCU
Date: Wed,  9 Dec 2026 15:08:15 +0100
Message-ID: <20261209140808.476751-13-rjarry@redhat.com>
In-Reply-To: <20261209140808.476751-8-rjarry@redhat.com>
References: <20261209140808.476751-8-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rtzfSxnXwTclm8372NxbDVyPe-Yd3e2BW52i_oYCC7E_1796825329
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

When integrated RCU is enabled on a table without lock free read/write
concurrency nor RTE_HASH_EXTRA_FLAGS_NO_FREE_ON_DEL, deleting a key
frees its index and the emptied ext bucket immediately. Both are also
put in the RCU defer queue and freed again on reclaim. The same index is
then given to two different keys and an ext bucket in use can be linked
twice.

With integrated RCU, only free deleted key indexes and ext buckets on
reclaim, like it is done with lock free concurrency.

Fixes: 769b2de7fb52 ("hash: implement RCU resources reclamation")
Cc: stable@dpdk.org

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---
 app/test/test_hash.c       | 84 ++++++++++++++++++++++++++++++++++++++
 lib/hash/rte_cuckoo_hash.c |  2 +
 2 files changed, 86 insertions(+)

diff --git a/app/test/test_hash.c b/app/test/test_hash.c
index bb36c17107c5..3336907e40ba 100644
--- a/app/test/test_hash.c
+++ b/app/test/test_hash.c
@@ -2927,6 +2927,89 @@ test_hash_rcu_qsbr_sync_no_lock(void)
 	return ret;
 }
 
+/* Matches RTE_HASH_BUCKET_ENTRIES in rte_cuckoo_hash.h. */
+#define HASH_BUCKET_ENTRIES 8
+
+static uint32_t
+test_hash_same_hash(const void *key __rte_unused, uint32_t len __rte_unused,
+	uint32_t init_val __rte_unused)
+{
+	return 0;
+}
+
+/*
+ * Without lock free concurrency, delete must not free the key index and the
+ * empty extendable bucket both immediately and on RCU reclaim.
+ */
+static int
+test_hash_rcu_qsbr_del_free_once(void)
+{
+	struct rte_hash_rcu_config rcu = {
+		.mode = RTE_HASH_QSBR_MODE_DQ,
+	};
+	struct rte_hash_parameters params = {
+		.name = "test_del_free_once",
+		.entries = 64,
+		.key_len = sizeof(uint32_t),
+		.hash_func = test_hash_same_hash,
+		.socket_id = SOCKET_ID_ANY,
+		.extra_flag = RTE_HASH_EXTRA_FLAGS_EXT_TABLE,
+	};
+	int32_t pos[64];
+	struct rte_hash *hash;
+	uint32_t key, n, i;
+	int ret = -1;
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
+	/* All keys go in the same bucket, then in ext buckets. The last key
+	 * is alone in the second ext bucket.
+	 */
+	for (key = 0; key < 2 * HASH_BUCKET_ENTRIES + 1; key++) {
+		if (rte_hash_add_key(hash, &key) < 0)
+			goto end;
+	}
+	key--;
+	if (rte_hash_del_key(hash, &key) < 0 ||
+			rte_hash_rcu_qsbr_dq_reclaim(hash, NULL, NULL, NULL) != 0)
+		goto end;
+
+	/* Fill the table: every key needs a distinct index. */
+	for (n = 0, key = 100; n < RTE_DIM(pos); n++, key++) {
+		pos[n] = rte_hash_add_key(hash, &key);
+		if (pos[n] == -ENOSPC)
+			break;
+		if (pos[n] < 0) {
+			printf("add %u failed: %d\n", n, pos[n]);
+			goto end;
+		}
+		for (i = 0; i < n; i++) {
+			if (pos[i] == pos[n]) {
+				printf("keys %u and %u share index %d\n", i, n, pos[n]);
+				goto end;
+			}
+		}
+	}
+	if (rte_hash_count(hash) != (int32_t)params.entries) {
+		printf("count %d, expected %u\n", rte_hash_count(hash), params.entries);
+		goto end;
+	}
+
+	ret = 0;
+end:
+	rte_hash_free(hash);
+	rte_free(rcu.v);
+
+	return ret;
+}
+
 /*
  * Wrapper functions for tests that take parameters.
  */
@@ -3027,6 +3110,7 @@ static struct unit_test_suite hash_test_suite = {
 		TEST_CASE(test_hash_rcu_qsbr_replace_auto_free),
 		TEST_CASE(test_hash_rcu_qsbr_replace_no_block),
 		TEST_CASE(test_hash_rcu_qsbr_sync_no_lock),
+		TEST_CASE(test_hash_rcu_qsbr_del_free_once),
 		TEST_CASES_END()
 	}
 };
diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
index 7d7455b5d42f..69ef2c1920ff 100644
--- a/lib/hash/rte_cuckoo_hash.c
+++ b/lib/hash/rte_cuckoo_hash.c
@@ -1972,6 +1972,8 @@ rte_hash_rcu_qsbr_add(struct rte_hash *h, struct rte_hash_rcu_config *cfg)
 	hash_rcu_cfg->free_key_data_func = cfg->free_key_data_func;
 	hash_rcu_cfg->key_data_ptr = cfg->key_data_ptr;
 
+	/* Deleted key indexes and ext buckets are freed by RCU only. */
+	h->no_free_on_del = 1;
 	h->hash_rcu_cfg = hash_rcu_cfg;
 
 	return 0;
-- 
2.56.1

