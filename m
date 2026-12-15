Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A5D606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=QlIPeGCr
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 691A340169;
	Tue, 15 Dec 2026 11:39:13 +0100 (CET)
Received: from forward504a.mail.yandex.net (forward504a.mail.yandex.net
 [37.230.174.44])
 by mails.dpdk.org (Postfix) with ESMTPS id 1C395400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 11:39:12 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-38
 (mail-nwsmtp-smtp-production-main-38.yp-c.yandex.net)
 by forward504a.mail.yandex.net (postfix) with ESMTPS id 4731FC00FA;
 Tue, 15 Dec 2026 13:39:11 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-38 with ESMTPSA id
 7dVanjEWEuQ0-W6gh5JGG; Tue, 15 Dec 2026 13:39:10 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797331150; bh=aCBXciN2q/KPvK1FIB0lhOotHZnT/AkxdkGZbVmzD+Y=;
 h=In-Reply-To:From:Date:References:To:Subject:Message-ID;
 b=QlIPeGCreYAma/s8/X6cq9AeHurZuUsMvEbXgHQvSMtNRIb5ebcavtwTiNitIs1QB
 tI+JxLlPqpE0j1zuD15Z0XVwJHGl5hoQEfAPDOQVBfLO5o+UhIX9ugcTh16X2+Pl/e
 eq0U3rHGAjXMfwnjgJSVIIbUx1OsunZtJwKAG2Rk=
Authentication-Results: mail-nwsmtp-smtp-production-main-38;
 dkim=pass header.i=@yandex.ru
Message-ID: <c755fddf-1345-4008-aaf5-1fa099a78252@yandex.ru>
Date: Tue, 15 Dec 2026 10:39:07 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ring: finalize last stage in soring dequeue start
To: racehunt <racehunt@iftodo.ai>, dev@dpdk.org
References: <010201a2766faf15-de99dcb7-f42d-493c-a125-4fbe87f2caa8-000000@eu-west-1.amazonses.com>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <010201a2766faf15-de99dcb7-f42d-493c-a125-4fbe87f2caa8-000000@eu-west-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>  From 077ad951173aa595dee9c80ca535941ed780790e Mon Sep 17 00:00:00 2001
> From: SLIME <37593074+viftode4@users.noreply.github.com>
> Date: Sun, 13 Dec 2026 16:33:17 +0000
> Subject: [PATCH] ring: finalize last stage in soring dequeue start
>
> __rte_soring_stage_finalize() is a try-lock: if another thread holds
> the stage tail sync, a releaser returns without merging its FINISH
> state, and relies on a later caller to finalize. soring_acquire() and
> soring_dequeue() retry finalize when nothing is available, but
> soring_dequeue_start() did not. A consumer using only the
> dequeue_start/finish API can therefore miss the last released
> elements until some other release happens.
>
> Retry finalize on the last stage in soring_dequeue_start() when no
> elements are available, as soring_dequeue() does.
>
> Signed-off-by: SLIME <37593074+viftode4@users.noreply.github.com>
> ---
> Note: found by schedule-control (a delay injected inside __rte_soring_stage_finalize): with it, dequeue_bulk_start(2) returns 0 forever while plain dequeue_burst returns 2; with this patch it returns 2. Threaded repro: 2 stalls in ~6000 rounds without, 0 with. Only built, not run through the DPDK unit tests. Made by SLIME.
>   lib/ring/soring.c | 49 +++++++++++++++++++++++++++++++----------------
>   1 file changed, 33 insertions(+), 16 deletions(-)

Actually it is a good catch: the problem is real and the fix looks correct.

Though, AFAIK we accept patches only from humans.

Is there any human behind that would be interested in actual work on the 
patch?

If not, that's fine too - I can submit next version myself while 
preserving 'SLIME' as the original author.


>
> diff --git a/lib/ring/soring.c b/lib/ring/soring.c
> index 45292c0..db53729 100644
> --- a/lib/ring/soring.c
> +++ b/lib/ring/soring.c
> @@ -409,13 +409,33 @@ soring_dequeue(struct rte_soring *r, void *objs, void *meta,
>   	return n;
>   }
>   
> +static inline uint32_t
> +soring_dequeue_move_head(struct rte_soring *r, uint32_t ns, enum rte_ring_sync_type st,
> +	uint32_t num, enum rte_ring_queue_behavior behavior,
> +	uint32_t *head, uint32_t *next, uint32_t *avail)
> +{
> +	switch (st) {
> +	case RTE_RING_SYNC_ST:
> +		return __rte_ring_headtail_move_head_st(&r->cons.ht, &r->stage[ns].ht,
> +			0, num, behavior, head, next, avail);
> +	case RTE_RING_SYNC_MT_HTS:
> +		return __rte_ring_hts_move_head(&r->cons.hts, &r->stage[ns].ht,
> +			0, num, behavior, head, avail);
> +	default:
> +		/* unsupported mode, shouldn't be here */
> +		RTE_ASSERT(0);
> +		*avail = 0;
> +		return 0;
> +	}
> +}
> +
>   static inline uint32_t
>   soring_dequeue_start(struct rte_soring *r, void *objs, void *meta,
>   	uint32_t num, enum rte_ring_queue_behavior behavior,
>   	uint32_t *available)
>   {
>   	enum rte_ring_sync_type st;
> -	uint32_t avail, head, next, n, ns;
> +	uint32_t avail, head, next, n, ns, reqn;
>   
>   	RTE_ASSERT(r != NULL && r->nb_stage > 0);
>   	RTE_ASSERT(meta == NULL || r->meta != NULL);
> @@ -423,21 +443,18 @@ soring_dequeue_start(struct rte_soring *r, void *objs, void *meta,
>   	ns = r->nb_stage - 1;
>   	st = r->cons.ht.sync_type;
>   
> -	switch (st) {
> -	case RTE_RING_SYNC_ST:
> -		n = __rte_ring_headtail_move_head_st(&r->cons.ht, &r->stage[ns].ht,
> -			0, num, behavior, &head, &next,
> -			&avail);
> -		break;
> -	case RTE_RING_SYNC_MT_HTS:
> -		n = __rte_ring_hts_move_head(&r->cons.hts, &r->stage[ns].ht,
> -			0, num, behavior, &head, &avail);
> -		break;
> -	default:
> -		/* unsupported mode, shouldn't be here */
> -		RTE_ASSERT(0);
> -		avail = 0;
> -		n = 0;
> +	n = soring_dequeue_move_head(r, ns, st, num, behavior, &head, &next, &avail);
> +	if (n == 0) {
> +		/* try to finalize some elems from the last stage, same as soring_dequeue() */
> +		n = __rte_soring_stage_finalize(&r->stage[ns].sht, ns,
> +			r->state, r->mask, 2 * num);
> +		avail += n;
> +		reqn = (behavior == RTE_RING_QUEUE_FIXED) ? num : 0;
> +		if (avail >= reqn)
> +			n = soring_dequeue_move_head(r, ns, st, num, behavior,
> +				&head, &next, &avail);
> +		else
> +			n = 0;
>   	}
>   
>   	/* we have some elems to consume */
