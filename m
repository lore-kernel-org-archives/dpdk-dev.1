Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B51606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uX6DX+v6
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6C5D340E01;
	Fri, 11 Dec 2026 18:34:14 +0100 (CET)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mails.dpdk.org (Postfix) with ESMTP id E66FC40DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:34:12 +0100 (CET)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 598711476
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:34:08 -0800 (PST)
Received: from [10.122.4.67] (unknown [10.122.4.67])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D43A03F7B4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797010451; bh=rXPJrB3lt0P5m75PlTEEKqnHxByYkIEynm9HQYXxUpw=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=uX6DX+v6yRrB4JdBbSqWoElmjDEFdmUQfplCiL4gsXpem6TKtBtdeaDQPfzIieiB/
 NGiRPJvthKR6CRuw5ZElw9VH/rHmWBXJOl9kKQcSG2k3WqIjhawzGDwJ+XaxHg/OrQ
 DPCIi6YGjB29OMWIkUddim0DXUcXm0MSCPNG/asU=
Message-ID: <8bae8708-4a8e-4197-8972-307cfb992edb@arm.com>
Date: Fri, 11 Dec 2026 11:34:08 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH dpdk v2 5/5] hash: fix double free on delete with RCU
To: dev@dpdk.org
References: <20261209140808.476751-8-rjarry@redhat.com>
 <20261209160951.504224-7-rjarry@redhat.com>
 <20261209160951.504224-12-rjarry@redhat.com>
Content-Language: en-US
From: Wathsala Vithanage <wathsala.vithanage@arm.com>
In-Reply-To: <20261209160951.504224-12-rjarry@redhat.com>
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
> When integrated RCU is enabled on a table without lock free read/write
> concurrency nor RTE_HASH_EXTRA_FLAGS_NO_FREE_ON_DEL, deleting a key
> frees its index and the emptied ext bucket immediately. Both are also
> put in the RCU defer queue and freed again on reclaim. The same index is
> then given to two different keys and an ext bucket in use can be linked
> twice.
>
> With integrated RCU, only free deleted key indexes and ext buckets on
> reclaim, like it is done with lock free concurrency.
>
> Fixes: 769b2de7fb52 ("hash: implement RCU resources reclamation")
> Cc: stable@dpdk.org
>
> Signed-off-by: Robin Jarry <rjarry@redhat.com>
> ---
>   app/test/test_hash.c       | 84 ++++++++++++++++++++++++++++++++++++++
>   lib/hash/rte_cuckoo_hash.c |  2 +
>   2 files changed, 86 insertions(+)
>
> diff --git a/app/test/test_hash.c b/app/test/test_hash.c
> index a4db64324e50..840d81f69455 100644
> --- a/app/test/test_hash.c
> +++ b/app/test/test_hash.c
> @@ -2940,6 +2940,89 @@ test_hash_rcu_qsbr_sync_no_lock(void)
>   	return ret;
>   }
>   
> +/* Matches RTE_HASH_BUCKET_ENTRIES in rte_cuckoo_hash.h. */
> +#define HASH_BUCKET_ENTRIES 8
> +
> +static uint32_t
> +test_hash_same_hash(const void *key __rte_unused, uint32_t len __rte_unused,
> +	uint32_t init_val __rte_unused)
> +{
> +	return 0;
> +}
> +
> +/*
> + * Without lock free concurrency, delete must not free the key index and the
> + * empty extendable bucket both immediately and on RCU reclaim.
> + */
> +static int
> +test_hash_rcu_qsbr_del_free_once(void)
> +{
> +	struct rte_hash_rcu_config rcu = {
> +		.mode = RTE_HASH_QSBR_MODE_DQ,
> +	};
> +	struct rte_hash_parameters params = {
> +		.name = "test_del_free_once",
> +		.entries = 64,
> +		.key_len = sizeof(uint32_t),
> +		.hash_func = test_hash_same_hash,
> +		.socket_id = SOCKET_ID_ANY,
> +		.extra_flag = RTE_HASH_EXTRA_FLAGS_EXT_TABLE,
> +	};
> +	int32_t pos[64];
> +	struct rte_hash *hash;
> +	uint32_t key, n, i;
> +	int ret = -1;
> +
> +	hash = rte_hash_create(&params);
> +	if (hash == NULL)
> +		goto end;
> +	rcu.v = rte_zmalloc(NULL, rte_rcu_qsbr_get_memsize(RTE_MAX_LCORE), RTE_CACHE_LINE_SIZE);
> +	if (rcu.v == NULL || rte_rcu_qsbr_init(rcu.v, RTE_MAX_LCORE) != 0)
> +		goto end;
> +	if (rte_hash_rcu_qsbr_add(hash, &rcu) != 0)
> +		goto end;
> +
> +	/* All keys go in the same bucket, then in ext buckets. The last key
> +	 * is alone in the second ext bucket.
> +	 */
> +	for (key = 0; key < 2 * HASH_BUCKET_ENTRIES + 1; key++) {
> +		if (rte_hash_add_key(hash, &key) < 0)
> +			goto end;
> +	}
> +	key--;
> +	if (rte_hash_del_key(hash, &key) < 0 ||
> +			rte_hash_rcu_qsbr_dq_reclaim(hash, NULL, NULL, NULL) != 0)
> +		goto end;
> +
> +	/* Fill the table: every key needs a distinct index. */
> +	for (n = 0, key = 100; n < RTE_DIM(pos); n++, key++) {
> +		pos[n] = rte_hash_add_key(hash, &key);
> +		if (pos[n] == -ENOSPC)
> +			break;
> +		if (pos[n] < 0) {
> +			printf("add %u failed: %d\n", n, pos[n]);
> +			goto end;
> +		}
> +		for (i = 0; i < n; i++) {
> +			if (pos[i] == pos[n]) {
> +				printf("keys %u and %u share index %d\n", i, n, pos[n]);
> +				goto end;
> +			}
> +		}
> +	}
> +	if (rte_hash_count(hash) != (int32_t)params.entries) {
> +		printf("count %d, expected %u\n", rte_hash_count(hash), params.entries);
> +		goto end;
> +	}
> +
> +	ret = 0;
> +end:
> +	rte_hash_free(hash);
> +	rte_free(rcu.v);
> +
> +	return ret;
> +}
> +
>   /*
>    * Wrapper functions for tests that take parameters.
>    */
> @@ -3040,6 +3123,7 @@ static struct unit_test_suite hash_test_suite = {
>   		TEST_CASE(test_hash_rcu_qsbr_replace_auto_free),
>   		TEST_CASE(test_hash_rcu_qsbr_replace_no_block),
>   		TEST_CASE(test_hash_rcu_qsbr_sync_no_lock),
> +		TEST_CASE(test_hash_rcu_qsbr_del_free_once),
>   		TEST_CASES_END()
>   	}
>   };
> diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
> index 7d7455b5d42f..69ef2c1920ff 100644
> --- a/lib/hash/rte_cuckoo_hash.c
> +++ b/lib/hash/rte_cuckoo_hash.c
> @@ -1972,6 +1972,8 @@ rte_hash_rcu_qsbr_add(struct rte_hash *h, struct rte_hash_rcu_config *cfg)
>   	hash_rcu_cfg->free_key_data_func = cfg->free_key_data_func;
>   	hash_rcu_cfg->key_data_ptr = cfg->key_data_ptr;
>   
> +	/* Deleted key indexes and ext buckets are freed by RCU only. */
> +	h->no_free_on_del = 1;
>   	h->hash_rcu_cfg = hash_rcu_cfg;
>   
>   	return 0;
