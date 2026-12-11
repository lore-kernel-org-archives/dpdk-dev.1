Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31550606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDlxPOOV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6E44D40E01;
	Fri, 11 Dec 2026 18:29:15 +0100 (CET)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mails.dpdk.org (Postfix) with ESMTP id 0429040DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:29:12 +0100 (CET)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3EDB11476
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:29:09 -0800 (PST)
Received: from [10.122.4.67] (unknown [10.122.4.67])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BC0DE3F7B4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797010151; bh=LdDY5+bTGL1wDyv54b/V4asVcRSFRm616IcRYyitxyo=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=tDlxPOOVAjPzDOPSTkjqrhZ7wVEucVZmiJ8fmJ3Toqjr6NSyNI2PjBgJHG36fDbgi
 NPXpudgdqWv3Dt5k5rls2uUgqQPb86L92EmXvshlGSljH+rZ/B4Uq3UITvws4H9yzK
 fx5nyc0qnRPHsq6NVi8f+fKdXSyk0j68KFAO9yno=
Message-ID: <6e680825-cc4d-4f74-a72b-8ae9c52d41f8@arm.com>
Date: Fri, 11 Dec 2026 11:29:10 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH dpdk v2 2/5] hash: fix free slot cache access from non-EAL
 threads
To: dev@dpdk.org
References: <20261209140808.476751-8-rjarry@redhat.com>
 <20261209160951.504224-7-rjarry@redhat.com>
 <20261209160951.504224-9-rjarry@redhat.com>
Content-Language: en-US
From: Wathsala Vithanage <wathsala.vithanage@arm.com>
In-Reply-To: <20261209160951.504224-9-rjarry@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Wathsala Vithanage <wathsala.vithanage@arm.com>

On 12/9/26 10:09, Robin Jarry wrote:
> With RTE_HASH_EXTRA_FLAGS_MULTI_WRITER_ADD, key indexes are allocated
> from and returned to a cache indexed by rte_lcore_id(). In threads which
> have no lcore id, rte_lcore_id() returns LCORE_ID_ANY and the cache is
> accessed far beyond its array.
>
> Use the global free ring directly in these threads. Since EAL threads
> may dequeue from it concurrently, use a multi-consumer dequeue.
>
> Fixes: 5915699153d7 ("hash: fix scaling by reducing contention")
> Cc: stable@dpdk.org
>
> Signed-off-by: Robin Jarry <rjarry@redhat.com>
> ---
>
> Notes:
>      v2: fix test on archs without CRC32 hash and on Windows where thread
>          exit code is lost after join
>
>   app/test/test_hash.c       | 65 ++++++++++++++++++++++++++++++++++++++
>   lib/hash/rte_cuckoo_hash.c | 39 ++++++++++++++++-------
>   2 files changed, 92 insertions(+), 12 deletions(-)
>
> diff --git a/app/test/test_hash.c b/app/test/test_hash.c
> index f8ee3035f954..c4bf161df2c7 100644
> --- a/app/test/test_hash.c
> +++ b/app/test/test_hash.c
> @@ -18,6 +18,7 @@
>   #include <rte_eal.h>
>   #include <rte_ip.h>
>   #include <rte_string_fns.h>
> +#include <rte_thread.h>
>   
>   #include "test.h"
>   
> @@ -2517,6 +2518,69 @@ test_hash_rcu_qsbr_dq_reclaim_concurrent(void)
>   	return ret;
>   }
>   
> +#define NON_EAL_KEYS 256
> +
> +/* The thread exit code is not reliable on Windows once the thread is gone. */
> +static RTE_ATOMIC(uint32_t) non_eal_result;
> +
> +static uint32_t
> +test_hash_non_eal_writer(void *arg)
> +{
> +	struct rte_hash *h = arg;
> +	uint32_t key, ret = 0;
> +
> +	for (key = 0; ret == 0 && key < NON_EAL_KEYS; key++) {
> +		if (rte_hash_add_key(h, &key) < 0)
> +			ret = 1;
> +	}
> +	for (key = 0; ret == 0 && key < NON_EAL_KEYS; key++) {
> +		if (rte_hash_lookup(h, &key) < 0)
> +			ret = 2;
> +	}
> +	for (key = 0; ret == 0 && key < NON_EAL_KEYS; key++) {
> +		if (rte_hash_del_key(h, &key) < 0)
> +			ret = 3;
> +	}
> +	rte_atomic_store_explicit(&non_eal_result, ret, rte_memory_order_release);
> +
> +	return ret;
> +}
> +
> +/*
> + * Multi-writer tables keep a cache of free key indexes per lcore. Threads
> + * which have no lcore id must not use it.
> + */
> +static int
> +test_hash_multi_writer_non_eal(void)
> +{
> +	struct rte_hash_parameters params = {
> +		.name = "test_hash_mw_non_eal",
> +		/* Leave room so that cuckoo insertion never fails. */
> +		.entries = 2 * NON_EAL_KEYS,
> +		.key_len = sizeof(uint32_t),
> +		.socket_id = SOCKET_ID_ANY,
> +		.extra_flag = RTE_HASH_EXTRA_FLAGS_MULTI_WRITER_ADD,
> +	};
> +	struct rte_hash *h;
> +	rte_thread_t thread;
> +	uint32_t ret;
> +
> +	h = rte_hash_create(&params);
> +	TEST_ASSERT_NOT_NULL(h, "hash creation failed");
> +
> +	rte_atomic_store_explicit(&non_eal_result, UINT32_MAX, rte_memory_order_relaxed);
> +	if (rte_thread_create(&thread, NULL, test_hash_non_eal_writer, h) != 0) {
> +		rte_hash_free(h);
> +		TEST_ASSERT(false, "thread creation failed");
> +	}
> +	rte_thread_join(thread, NULL);
> +	ret = rte_atomic_load_explicit(&non_eal_result, rte_memory_order_acquire);
> +	rte_hash_free(h);
> +	TEST_ASSERT_EQUAL(ret, 0, "non-EAL writer failed at step %u", ret);
> +
> +	return TEST_SUCCESS;
> +}
> +
>   static void *old_data;
>   
>   static void
> @@ -2744,6 +2808,7 @@ static struct unit_test_suite hash_test_suite = {
>   		TEST_CASE(test_hash_rcu_qsbr_sync_mode_ext),
>   		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim),
>   		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim_concurrent),
> +		TEST_CASE(test_hash_multi_writer_non_eal),
>   		TEST_CASE(test_hash_rcu_qsbr_replace_auto_free),
>   		TEST_CASES_END()
>   	}
> diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
> index a83ec07da921..ab8c8211fc70 100644
> --- a/lib/hash/rte_cuckoo_hash.c
> +++ b/lib/hash/rte_cuckoo_hash.c
> @@ -967,6 +967,22 @@ rte_hash_reset(struct rte_hash *h)
>   	__hash_rw_writer_unlock(h);
>   }
>   
> +/* Threads which have no lcore id do not use a local cache. */
> +static inline struct lcore_cache *
> +get_local_cache(const struct rte_hash *h)
> +{
> +	unsigned int lcore_id;
> +
> +	if (!h->use_local_cache)
> +		return NULL;
> +
> +	lcore_id = rte_lcore_id();
> +	if (lcore_id == LCORE_ID_ANY)
> +		return NULL;
> +
> +	return &h->local_free_slots[lcore_id];
> +}
> +
>   /*
>    * Function called to enqueue back an index in the cache/ring,
>    * as slot has not being used and it can be used in the
> @@ -977,7 +993,7 @@ enqueue_slot_back(const struct rte_hash *h,
>   		struct lcore_cache *cached_free_slots,
>   		uint32_t slot_id)
>   {
> -	if (h->use_local_cache) {
> +	if (cached_free_slots != NULL) {
>   		cached_free_slots->objs[cached_free_slots->len] = slot_id;
>   		cached_free_slots->len++;
>   	} else
> @@ -1300,7 +1316,7 @@ alloc_slot(const struct rte_hash *h, struct lcore_cache *cached_free_slots)
>   	unsigned int n_slots;
>   	uint32_t slot_id;
>   
> -	if (h->use_local_cache) {
> +	if (cached_free_slots != NULL) {
>   		/* Try to get a free slot from the local cache */
>   		if (cached_free_slots->len == 0) {
>   			/* Need to get another burst of free slots from global ring */
> @@ -1317,6 +1333,11 @@ alloc_slot(const struct rte_hash *h, struct lcore_cache *cached_free_slots)
>   		/* Get a free slot from the local cache */
>   		cached_free_slots->len--;
>   		slot_id = cached_free_slots->objs[cached_free_slots->len];
> +	} else if (h->use_local_cache) {
> +		/* Other threads may dequeue concurrently */
> +		if (rte_ring_mc_dequeue_elem(h->free_slots, &slot_id,
> +						sizeof(uint32_t)) != 0)
> +			return EMPTY_SLOT;
>   	} else {
>   		if (rte_ring_sc_dequeue_elem(h->free_slots, &slot_id,
>   						sizeof(uint32_t)) != 0)
> @@ -1337,7 +1358,6 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
>   	uint32_t ext_bkt_id = 0;
>   	uint32_t slot_id;
>   	int ret;
> -	unsigned lcore_id;
>   	unsigned int i;
>   	struct lcore_cache *cached_free_slots = NULL;
>   	int32_t ret_val;
> @@ -1371,10 +1391,7 @@ __rte_hash_add_key_with_hash(const struct rte_hash *h, const void *key,
>   	__hash_rw_writer_unlock(h);
>   
>   	/* Did not find a match, so get a new slot for storing the new key */
> -	if (h->use_local_cache) {
> -		lcore_id = rte_lcore_id();
> -		cached_free_slots = &h->local_free_slots[lcore_id];
> -	}
> +	cached_free_slots = get_local_cache(h);
>   	slot_id = alloc_slot(h, cached_free_slots);
>   	if (slot_id == EMPTY_SLOT) {
>   		if (h->dq) {
> @@ -1782,13 +1799,11 @@ rte_hash_lookup_data(const struct rte_hash *h, const void *key, void **data)
>   static int
>   free_slot(const struct rte_hash *h, uint32_t slot_id)
>   {
> -	unsigned lcore_id, n_slots;
> -	struct lcore_cache *cached_free_slots = NULL;
> +	struct lcore_cache *cached_free_slots = get_local_cache(h);
> +	unsigned int n_slots;
>   
>   	/* Return key indexes to free slot ring */
> -	if (h->use_local_cache) {
> -		lcore_id = rte_lcore_id();
> -		cached_free_slots = &h->local_free_slots[lcore_id];
> +	if (cached_free_slots != NULL) {
>   		/* Cache full, need to free it. */
>   		if (cached_free_slots->len == LCORE_CACHE_SIZE) {
>   			/* Need to enqueue the free slots in global ring. */
