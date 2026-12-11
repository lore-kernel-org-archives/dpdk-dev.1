Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF16606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 02:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=okYgrhEg
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D0A33402A4;
	Fri, 11 Dec 2026 03:09:18 +0100 (CET)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mails.dpdk.org (Postfix) with ESMTP id BF86C4027C
 for <dev@dpdk.org>; Fri, 11 Dec 2026 03:09:16 +0100 (CET)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A27B1476
 for <dev@dpdk.org>; Thu, 10 Dec 2026 18:09:13 -0800 (PST)
Received: from [10.122.3.206] (unknown [10.122.3.206])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EF31F3F86F
 for <dev@dpdk.org>; Thu, 10 Dec 2026 18:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796954956; bh=JOZb3AZt/xtObsjizy2MseJmGBGDNYvqooJrPbOtf6Q=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=okYgrhEggkuTA5+VCp4c6V4b+39iB0dHCnXCcvaRWBmSchfUTvWH4aUw63d5OwUPh
 rBd4gWl6mOv2pxn9BFO6zpz7zbL4aAJTbi59dYs6B+yHmYgE59NhwXBQH4GGrazQr9
 UBfOjyFtZoSEJuYGuJqXsc4SAFLbi+qs90EuYHsk=
Message-ID: <54de4396-e492-4a46-8d57-9c9752d754c5@arm.com>
Date: Thu, 10 Dec 2026 20:09:15 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH dpdk v2 1/5] hash: fix concurrent reclaim of RCU defer
 queue
To: dev@dpdk.org
References: <20261209140808.476751-8-rjarry@redhat.com>
 <20261209160951.504224-7-rjarry@redhat.com>
 <20261209160951.504224-8-rjarry@redhat.com>
Content-Language: en-US
From: Wathsala Vithanage <wathsala.vithanage@arm.com>
In-Reply-To: <20261209160951.504224-8-rjarry@redhat.com>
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
> rte_hash_rcu_qsbr_dq_reclaim() does not take the writer lock. It can
> run while a writer reclaims from rte_hash_del_key() or when no free key
> index is left. Both return key indexes and extendable buckets to their
> free rings with single producer enqueues, which corrupts the rings when
> done concurrently. Key indexes are lost until the table is full.
>
> The rings are created multi-producer. Use multi-producer enqueues when
> returning key indexes and buckets.
>
> Fixes: 567bb951716f ("hash: reclaim RCU defer queue")
> Cc: stable@dpdk.org
>
> Signed-off-by: Robin Jarry <rjarry@redhat.com>
> ---
>   app/test/test_hash.c       | 91 ++++++++++++++++++++++++++++++++++++++
>   lib/hash/rte_cuckoo_hash.c |  8 ++--
>   2 files changed, 95 insertions(+), 4 deletions(-)
>
> diff --git a/app/test/test_hash.c b/app/test/test_hash.c
> index 640a33e16cde..f8ee3035f954 100644
> --- a/app/test/test_hash.c
> +++ b/app/test/test_hash.c
> @@ -2427,6 +2427,96 @@ test_hash_rcu_qsbr_dq_reclaim(void)
>   	return 0;
>   }
>   
> +#define RECLAIM_CONCURRENT_ENTRIES 64
> +#define RECLAIM_CONCURRENT_ITERATIONS 2000000
> +
> +static RTE_ATOMIC(bool) reclaim_concurrent_done;
> +
> +static int
> +test_hash_reclaim_concurrent_writer(void *arg)
> +{
> +	struct rte_hash *h = arg;
> +	int ret = 0;
> +
> +	for (uint32_t i = 0; i < RECLAIM_CONCURRENT_ITERATIONS; i++) {
> +		uint32_t key = i % RECLAIM_CONCURRENT_ENTRIES;
> +
> +		if (rte_hash_add_key(h, &key) < 0 || rte_hash_del_key(h, &key) < 0) {
> +			ret = -1;
> +			break;
> +		}
> +	}
> +	rte_atomic_store_explicit(&reclaim_concurrent_done, true, rte_memory_order_release);
> +
> +	return ret;
> +}
> +
> +/*
> + * Reclaim the defer queue while a writer adds and deletes keys. The writer
> + * also reclaims from rte_hash_del_key(). Check that no key index is lost or
> + * handed out twice.
> + */
> +static int
> +test_hash_rcu_qsbr_dq_reclaim_concurrent(void)
> +{
> +	struct rte_hash_parameters params = {
> +		.name = "test_hash_reclaim_concurrent",
> +		.entries = RECLAIM_CONCURRENT_ENTRIES,
> +		.key_len = sizeof(uint32_t),
> +		.socket_id = SOCKET_ID_ANY,
> +		.extra_flag = RTE_HASH_EXTRA_FLAGS_RW_CONCURRENCY_LF,
> +	};
> +	struct rte_hash_rcu_config rcu_cfg = {.mode = RTE_HASH_QSBR_MODE_DQ};
> +	uint8_t seen[RECLAIM_CONCURRENT_ENTRIES + 1] = {0};
> +	struct rte_rcu_qsbr *qsv = NULL;
> +	struct rte_hash *h = NULL;
> +	unsigned int lcore;
> +	int ret = -1;
> +	int32_t pos;
> +
> +	lcore = rte_get_next_lcore(-1, 1, 0);
> +	if (lcore >= RTE_MAX_LCORE) {
> +		printf("Not enough lcores, skipping\n");
> +		return TEST_SKIPPED;
> +	}
> +
> +	h = rte_hash_create(&params);
> +	if (h == NULL)
> +		goto end;
> +	qsv = rte_zmalloc(NULL, rte_rcu_qsbr_get_memsize(RTE_MAX_LCORE), RTE_CACHE_LINE_SIZE);
> +	if (qsv == NULL || rte_rcu_qsbr_init(qsv, RTE_MAX_LCORE) != 0)
> +		goto end;
> +	rcu_cfg.v = qsv;
> +	if (rte_hash_rcu_qsbr_add(h, &rcu_cfg) != 0)
> +		goto end;
> +
> +	rte_atomic_store_explicit(&reclaim_concurrent_done, false, rte_memory_order_relaxed);
> +	rte_eal_remote_launch(test_hash_reclaim_concurrent_writer, h, lcore);
> +	while (!rte_atomic_load_explicit(&reclaim_concurrent_done, rte_memory_order_acquire))
> +		rte_hash_rcu_qsbr_dq_reclaim(h, NULL, NULL, NULL);
> +	if (rte_eal_wait_lcore(lcore) != 0) {
> +		printf("writer failed\n");
> +		goto end;
> +	}
> +	rte_hash_rcu_qsbr_dq_reclaim(h, NULL, NULL, NULL);
> +
> +	/* All key indexes must be available exactly once. */
> +	for (uint32_t key = 0; key < RECLAIM_CONCURRENT_ENTRIES; key++) {
> +		pos = rte_hash_add_key(h, &key);
> +		if (pos < 0 || pos > RECLAIM_CONCURRENT_ENTRIES || seen[pos]) {
> +			printf("key %u: invalid position %d\n", key, pos);
> +			goto end;
> +		}
> +		seen[pos] = 1;
> +	}
> +
> +	ret = 0;
> +end:
> +	rte_hash_free(h);
> +	rte_free(qsv);
> +	return ret;
> +}
> +
>   static void *old_data;
>   
>   static void
> @@ -2653,6 +2743,7 @@ static struct unit_test_suite hash_test_suite = {
>   		TEST_CASE(test_hash_rcu_qsbr_sync_mode_no_ext),
>   		TEST_CASE(test_hash_rcu_qsbr_sync_mode_ext),
>   		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim),
> +		TEST_CASE(test_hash_rcu_qsbr_dq_reclaim_concurrent),
>   		TEST_CASE(test_hash_rcu_qsbr_replace_auto_free),
>   		TEST_CASES_END()
>   	}
> diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
> index 5d495ae973a4..a83ec07da921 100644
> --- a/lib/hash/rte_cuckoo_hash.c
> +++ b/lib/hash/rte_cuckoo_hash.c
> @@ -981,7 +981,7 @@ enqueue_slot_back(const struct rte_hash *h,
>   		cached_free_slots->objs[cached_free_slots->len] = slot_id;
>   		cached_free_slots->len++;
>   	} else
> -		rte_ring_sp_enqueue_elem(h->free_slots, &slot_id,
> +		rte_ring_mp_enqueue_elem(h->free_slots, &slot_id,
>   						sizeof(uint32_t));
>   }
>   
> @@ -1836,7 +1836,7 @@ __hash_rcu_qsbr_free_resource(void *p, void *e, unsigned int n)
>   
>   	if (h->ext_table_support && rcu_dq_entry.ext_bkt_idx != EMPTY_SLOT)
>   		/* Recycle empty ext bkt to free list. */
> -		rte_ring_sp_enqueue_elem(h->free_ext_bkts,
> +		rte_ring_mp_enqueue_elem(h->free_ext_bkts,
>   			&rcu_dq_entry.ext_bkt_idx, sizeof(uint32_t));
>   
>   	/* Return key indexes to free slot ring */
> @@ -2119,7 +2119,7 @@ __rte_hash_del_key_with_hash(const struct rte_hash *h, const void *key,
>   			if (h->hash_rcu_cfg == NULL)
>   				h->ext_bkt_to_free[ret] = index;
>   		} else
> -			rte_ring_sp_enqueue_elem(h->free_ext_bkts, &index,
> +			rte_ring_mp_enqueue_elem(h->free_ext_bkts, &index,
>   							sizeof(uint32_t));
>   	}
>   
> @@ -2201,7 +2201,7 @@ rte_hash_free_key_with_position(const struct rte_hash *h,
>   		uint32_t index = h->ext_bkt_to_free[position];
>   		if (index) {
>   			/* Recycle empty ext bkt to free list. */
> -			rte_ring_sp_enqueue_elem(h->free_ext_bkts, &index,
> +			rte_ring_mp_enqueue_elem(h->free_ext_bkts, &index,
>   							sizeof(uint32_t));
>   			h->ext_bkt_to_free[position] = 0;
>   		}
