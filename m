Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6034A606A33E
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 18:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DUu6F30V
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8D35A40EE3;
	Thu, 10 Dec 2026 19:46:14 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 894414029E
 for <dev@dpdk.org>; Thu, 10 Dec 2026 19:46:13 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so83521a91.1
 for <dev@dpdk.org>; Thu, 10 Dec 2026 10:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796928372;
 x=1797533172; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2hKtZT8qjqemBn0RzutE1Fmi11PPwOFn/qkCkbiRt+8=;
 b=DUu6F30VsfnmsDVdzyAWkD1Lq/la/0Y2uCYE1qafDvdNpDuQ2X7f+SfREeCoBLiJYQ
 uAC2y1X9xfO22/tyXZLAWbmJAcxOOtw3Y3ANEpGvXRvvkPD0sqe9ahlflnp/vA/+U9BO
 v2R6YeM7oGTuder7lsE66ZXZkSvHtX0aqc2gSn2hpTCVc0USHvpRJJex/ul0f5eAKlBH
 hgy9l7mf0hMHba4mjOjQ6sCvM5zL68Q91T1fD4MrfdxgjnlQ14lSGjd4vURP/WVGoysf
 xxakwHIKCeB64YUdqfzf990Key8juRRkXWbv2MwL482F3pT1hshFW15c80mSYKYa8sfY
 F3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796928372; x=1797533172;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2hKtZT8qjqemBn0RzutE1Fmi11PPwOFn/qkCkbiRt+8=;
 b=XSxdEk0WFrbZSCG4SZ6+DGuHbN9HJxXmWCUoY1GZOT2WgqQI7LsQ5v30eBLrRIHG/g
 Py5MbbCOi+Kv6yxpGQ+QY5XxW5L0XLQVzb4pTSZUUVJr5j/17rwqD8cMpU2jX8Sxq31G
 yYaSaJBtDG9xL/6DqwVD53mRu47dpwCF1V1At9l9B7tlMQH1V8Mr/LU8yVlkWequrUCd
 mcJQ1edJBWcqjoH06OAUmy59WIexqJAZ0j/qpzf47oB9KIjUMIrCeTtGSqB+sGIXJKYO
 mbY8utsStJcZn+kehzaURegKkZEsl6+12c2IJJ3the8e7qSXF+m3tg5HIlSvIK4npOEX
 3AkA==
X-Gm-Message-State: AB4q+uGcs+aJ9CMIH2956RP7ir6f94BpluQ4hAUIsnQGQOSFv/FrhPBn
 RY/PyulNDf9EUUf5EP23isOcly9I7FGLqoE6kctr06RHmM1PIsftSyAiNDh+3N89ZQI=
X-Gm-Gg: AZFdTZdTHVv5FwcD+iTNgLvQdH0I/Pqfi0uiLVueFaGY1N0lKSeF8X8nwVOTkITT66g
 Om1BGM/n1leHPQURMKTOyJv20DLrE7n5dmzJi4bJmTxkTmSLmMvPMjKL4Oyb1JaqE4xDi+IMiJX
 KH0BNx1qvTLUmgLPIE+sjU9Vpe5g5AEC6ltZCza2pfUkpCmgrE2+eKh5rvEKYs1EpQh5LyOb5zM
 H5BmrfDK3isMwcn124C4g3EnPUbwtkDINmVdUoG6nB5pW8Tq59IT4BU4ZsyFhD9hNSrr61HsC6e
 IH8F71mAFgq5RiMJVhPCve9AuUeTuYWgBBbGWqYkFuNeXNZlG+7MDbb24WmXCD48GEmn3xE+f92
 NUfuktDMlJiGCRS8O66kRtoIscmxHkCEP5UmPic3nqb5l0Ef09CaE4YHjqvc/o3+AOg/L2TVEcD
 55PkCuMalyXEtPXcylHcdvxAVzfh4xrKlpsaVESrrrSm5KNBN0DFawMPB71AGRpQOLOrCh1wMKN
 cw2nCGvledW7acD4qJAwBt+i7kxKqEYi4hWxW+vaQ/RcHgbwoW3j/yMgfB/VYy2AmQYAsiYsPln
 pc6jm3kqv9b7tovjfo0KoJvhWo6AeVR6hiTfgGY+CipQNuwXK0MzJNqmmzBzmlCxEPDtO9Q=
X-Received: by 2002:a17:90b:1b08:b0:3a0:cca0:4a8c with SMTP id
 98e67ed59e1d1-3b89ce21506mr2292586a91.7.1796928371741; 
 Thu, 10 Dec 2026 10:46:11 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b998d441sm123850a91.6.2026.12.10.10.46.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:46:11 -0800 (PST)
Date: Thu, 10 Dec 2026 10:46:09 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Aditya Garg <gargaditya@linux.microsoft.com>
Cc: dev@dpdk.org, weh@microsoft.com, thomas@monjalon.net,
 anatoly.burakov@intel.com, stable@dpdk.org, gargaditya@microsoft.com,
 ssengar@linux.microsoft.com
Subject: Re: [PATCH 0/2] net/mana: fix recovery from long device resets
Message-ID: <20261210104609.32058c3d@phoenix.local>
In-Reply-To: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
References: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 02:56:14 -0800
Aditya Garg <gargaditya@linux.microsoft.com> wrote:

> When the MANA device is serviced, the kernel reports a fatal event and
> the PMD tears down its verbs resources, waits 15 seconds, then probes
> the device again. If servicing takes longer than that, the single
> probe fails with ENODEV and the port never recovers, even after the
> hardware comes back.
> 
> Patch 1 keeps retrying the probe every 15 seconds while it returns
> ENODEV, aborting if the port is stopped, closed or removed meanwhile.
> It also stops announcing a new ethdev when re-probing an existing port,
> which otherwise prevented testpmd from resuming forwarding.
> 
> Patch 2 fixes recovery when more than one port is affected. Each
> recovery worker previously probed every configured port, so with N
> ports each was probed N times and one port could overwrite another's
> verbs resources. Workers are now restricted to their own port, and
> several teardown/restart races found while testing are fixed.
> 
> Tested on Azure VMs with MANA, single port and multiport, using
> testpmd. After device reset, forwarding resumed on all ports in the
> same testpmd process, with no errors.

Some errors from AI review.

Subject: Re: [PATCH 0/2] net/mana: device reset recovery fixes

Both patches build cleanly at each commit (net/mana, -Werror,
rdma-core main).


[PATCH 1/2] net/mana: retry probe during device reset

Error: dev_stop during the new retry wait dereferences a NULL
interrupt handle.

mana_reset_exit() frees priv->intr_handle before calling
mana_reset_exit_delay(). Before this patch, reset_ops_lock stayed
held until the handler was reinstalled or the state was
RESET_FAILED. The retry now drops the lock while intr_handle is
NULL and the state is RESET_EXIT:

	pthread_mutex_unlock(&priv->reset_ops_lock);
	if (mana_reset_wait(priv))
		return 0;

dev_stop_lock() -> mana_join_reset_thread() sets ACTIVE, so
mana_dev_stop() calls rxq_intr_disable() -> rx_intr_vec_disable()
-> rte_intr_free_epoll_fd(NULL). rte_intr_nb_efd_get(NULL) returns
-EINVAL, the loop bound becomes ~4G, rte_intr_elist_index_get()
returns NULL and rev->status is dereferenced.

Patch 2 adds the NULL check to rx_intr_vec_disable(). Move that
hunk into this patch so this commit is not broken.

Error: dev_start after a stop that aborted recovery dereferences
NULL verbs objects.

The new abort point is reached after "priv->ib_ctx = NULL;", and
the teardown has already freed ib_pd and ib_parent_pd. After
mana_join_reset_thread() the port is ACTIVE and dev_stop succeeds.
A later dev_start then calls:

	manadv_set_context_attr(priv->ib_ctx, ...
	txq->cq = ibv_create_cq(priv->ib_ctx, ...
	txq->qp = ibv_create_qp(priv->ib_parent_pd, &qp_attr);

with NULL pointers. The same thing happens today if the stop lands
in the first 15 s wait (ib_parent_pd is already NULL). This patch
turns that window into an unbounded one and documents stop as the
way out of it.

There are two ways to fix this. Either let dev_stop leave recovery
running, since the dev_started check in patch 2 already restores a
stopped port correctly, or refuse to start a port that has no verbs
context:

	/* in mana_dev_start() */
	if (priv->ib_ctx == NULL || priv->ib_parent_pd == NULL)
		return -EIO;

The guard also covers RESET_FAILED, where dev_stop_lock() resets
the state to ACTIVE while ib_ctx is NULL.

Warning: the retry has no upper bound.

While the probe returns -ENODEV, the thread loops forever, logs a
WARNING every 15 s and never sends RECOVERY_FAILED. It exits only
on stop or close, or on the PCI remove event. The remove event is
delivered only if the application called
rte_dev_event_monitor_start(). An application that waits for a
RECOVERY_SUCCESS or RECOVERY_FAILED event after ERR_RECOVERING
never gets one. Cap the total wait and fail recovery when the cap
is reached:

	#define MANA_RESET_MAX_RETRIES 20	/* 5 minutes */
	...
	if (ret == -ENODEV && ++retries < MANA_RESET_MAX_RETRIES) {

Warning: mana_reset_wait() returns with reset_ops_lock held on
success and released on failure. Conditional locking like this is
error-prone and defeats static analysis. Limit the helper to the
condvar wait, and have the caller take the lock and check the
state:

	mana_reset_wait(priv);		/* void, no lock change */
	pthread_mutex_lock(&priv->reset_ops_lock);
	if (rte_atomic_load_explicit(&priv->dev_state,
			rte_memory_order_acquire) != MANA_DEV_RESET_EXIT) {
		pthread_mutex_unlock(&priv->reset_ops_lock);
		return 0;
	}

Info (pre-existing, code moved here): the deadline comes from
CLOCK_REALTIME, and reset_cond uses the default clock. If the guest
clock steps after host servicing (Hyper-V time sync), the wait gets
longer or shorter. Call pthread_condattr_setclock(&cattr,
CLOCK_MONOTONIC) in mana_probe_port() and use CLOCK_MONOTONIC in
clock_gettime().


[PATCH 2/2] net/mana: fix multiport recovery resource handling

Warning: patch 1 says other probe errors stay terminal, but at
that commit every per-port failure was reported as no match and
retried. This patch returns the first per-device error instead:

	ret = -errno;
	if (first_error == 0)
		first_error = ret;
	...
	return count > 0 ? count : first_error;

Now an IB device that is listed but fails ibv_open_device() or
ibv_query_device_ex() with anything other than ENODEV while the
function comes back ends recovery for good. Decide which errors
mean "not ready yet" and retry those in mana_reset_exit_delay().
For example, treat open/query failures in the device-list loop as
retryable and keep only mana_probe_port() errors terminal.

Warning: this is too much for one stable fix. The patch covers
per-vport re-probe, errno propagation, MP request serialization,
PCI remove callback lifetime, interrupt unregister handling, MR
btree lifetime, NULL queue handling in the stop paths, and
preserving reset state. Each change has its own failure mode, and
stable maintainers will want to take or drop them separately. At
minimum, split out the mp.c serialization, the MR cache lifetime
and the rx/tx stop changes.

Info: mana_reset_exit() now fails recovery permanently on -EAGAIN
from rte_intr_callback_unregister(), which only means the handler
is running at that moment. Outside ACTIVE, mana_intr_handler() does
not take reset_ops_lock, so rte_intr_callback_unregister_sync()
can be used here without deadlock.

Info: the mana.rst additions describe internals: EBUSY from
replacing a sibling's PD, MP request serialization and per-vport
doorbell remap. Keep the MAC assumption and the note that bursts
stay blocked after a failure, and drop the rest.

Review-Result: ERROR
