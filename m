Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A87606A680
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fP+u5BN+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F022F40B8F;
	Wed,  9 Dec 2026 18:34:11 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id D5F9F402DF
 for <dev@dpdk.org>; Wed,  9 Dec 2026 18:34:10 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so618214b3a.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 09:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796837649;
 x=1797442449; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ti8ijm+ke2JEn3vfsNNmxGRVd6zzX3GuptM8O70nN6g=;
 b=fP+u5BN+XXsGLQXS+eGg54S7MRw/gcu1/uK4WLoVBTLB5Eik5rfzv/Nwc2LOR+GNMj
 bmeVqwMOa05+eQoM3nQEwCn00alqleKMi2LdGHYeOmHnpWw1+lgQGRzzkxdErnqN+EG0
 26GkfW5zK619ViGBMeG97PT6c6HXmuAMkZj6y6KVttJmW//HAyI11La8tF+pX3TjbciQ
 9Zvv6qDy5PH+eAT0LJzQIvkyKgW3McStipVG/B3oKh1/ngF2hZQ4c4gKI9JmhIHwMNV0
 MeQMdVdyzCKXFruA899BZSbTk98RRWFgRchgkJ5CMVdp/xL9Yh+OhmCfipXtUYHejU78
 Bi0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796837649; x=1797442449;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ti8ijm+ke2JEn3vfsNNmxGRVd6zzX3GuptM8O70nN6g=;
 b=bxYwZ2bwMTj5XsPtHPhClTcyZTq3CBLyoGH7+LdZ4IVwumAYTypjIPW8Gjegs89yvF
 XwC44AfIcYBj/X6yEey4U0l6DyyQmEpUXd+K/KDf65cFbAQwAoxEgOdRGQbduWvcitXk
 3Z3Zh2Ii0xN2Kcuby/WvXCVsj0aE/+XaWH9B5evddx1vRuEgDbtmWPdfkEiilWIsc726
 DFQkj9SUNrDpcYrrbFs1ySzWEwMlAMyJw9oDcq4WgGkGl1wziEIlQDvGSndVLkZgLFGI
 HljJ0RfbQqInMFTHJyd6cp5xgALa9/r4lWjWcvfHQiyR8AGPt4rQF4Hzbv4vN/pFbEss
 soNw==
X-Gm-Message-State: AB4q+uFFWlBf7cbh/CkdvO3Qnh2WPJF5bgXadtYjducc6Ygz2c6iWfEu
 tQIDLKdI0KjjJNYOq166MblhG85ScFyGjk+ecR3vDKT+HBQC0dFhtwj1kE+uhoWK4u0=
X-Gm-Gg: AZFdTZeD80RMPHmmB5isTZQbWcwVkYGa5oZ8nqIGbMT/Mj5+SjHEJCJnkghD4YCl3fZ
 q2oxohNMKcf0fSQaLhNcLIe5xAHwjUoztgthC/n8CbQiufZz20IbuI8tSZ0jGHK6FM8qb5n4ivX
 pi6GHo4uddS3Th8A0IhUKcBfltRSSr48r4cnDCQ2ZKHoLlEsheaQXFBa3sWcw05gLyZr8Gtruyf
 QdEOlFsECOdh8Ct63bbH4IiXn9oQW0FvHF+FyoDrGZQn0L5wX97KQRVOJAe81Dey3eAav2mExRI
 iSp7wR3GGQh4zFYkGnxMvPYQrWtuoemM2eLTgrnGoKQoLqzqdnWIGn0Sw9G9flZj6iptf1y0Ui4
 RodjEltjEv17EMcjGqjNUzMMm0U4IUx3VL8LIgdtEFKF8fXWJ5pWQkHdVAywyfRmS4UiBCsI0gz
 /YqnCkUmLvZeF1GiFMPAhRHKF3dWADUIGwFe7gv+vtMWASKsljAAJFnb3OngSiyp1NzUcCLWI5B
 6YMIxpsfLZ08K2n6GHYO9HePVaQclF/ZXqHDAj8WkakRXZpHyiHjEXlVTVgu1dvFcC6NXg0CB8o
 /iZO/KAwT5T14Lf0OOdgylqyty4GdgCtuZ83L6UUv8EUQaAmEV92jI71k/Z2PZ0ucepXgw==
X-Received: by 2002:a05:6a00:1ca0:b0:89d:f19f:5dc5 with SMTP id
 d2e1a72fcca58-8e4fef06da7mr3789411b3a.13.1796837649100; 
 Wed, 09 Dec 2026 09:34:09 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fb7ba51esm2179452b3a.28.2026.12.09.09.34.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:34:08 -0800 (PST)
Date: Wed, 9 Dec 2026 09:34:07 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
Cc: <dev@dpdk.org>, Jakub Grajciar <jgrajcia@cisco.com>, David Marchand
 <david.marchand@redhat.com>, Thomas Monjalon <thomas@monjalon.net>,
 <stable@dpdk.org>
Subject: Re: [PATCH v4] net/memif: fix control channel teardown races
Message-ID: <20261209093407.01c76460@phoenix.local>
In-Reply-To: <20261209120143.215741-1-sriram.yagnaraman@ericsson.com>
References: <20261208132306.3009514-1-sriram.yagnaraman@ericsson.com>
 <20261209120143.215741-1-sriram.yagnaraman@ericsson.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 13:01:43 +0100
Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> wrote:

> The control channel is torn down from two threads: the EAL interrupt
> thread (memif_intr_handler() on peer hang-up, peer disconnect or
> protocol error, and the bad descriptor alarm) and an application thread
> (dev_stop/dev_close -> memif_disconnect()). Both race to unregister the
> callback and free the channel and the device resources, which
> memif_pmd_autotest hit as a SIGSEGV during teardown.
> 
> Give the channel a single owner and serialize the device teardown:
> 
>   - Whoever clears pmd->cc under cc_lock owns the channel and is the
>     only one that frees it.
>   - The device teardown (link, flags, queue eventfds, regions) is done
>     under cc_lock by both the handler and memif_disconnect(), so the
>     two can not overlap. After unlocking the handler touches only the
>     channel, as the device may be closed and freed.
>   - memif_cc_release() queues the optional disconnect reason, flushes
>     the disconnect message and frees the channel, once no other thread
>     can touch it. On the interrupt thread it tries a plain unregister
>     first and defers the free only from the channel's own handler; on
>     an application thread it waits the handler out.
>   - memif_disconnect() takes the reason, so dev_close and the bad
>     descriptor alarm no longer queue a message on pmd->cc themselves.
>   - A peer disconnect goes through the handler's own release path
>     instead of a nested memif_disconnect().
>   - A handler that does not own the channel drops its callback so the
>     EOF fd (level-triggered) can not re-fire and starve the owner.
>   - Handlers use the channel they run on instead of re-reading pmd->cc,
>     which the application thread may have cleared.
>   - pmd->flags is written under cc_lock wherever the interrupt thread
>     can run, so the server's DISABLED re-check when it publishes
>     pmd->cc for a new peer can not be defeated by a lost update.
>   - Only the primary process connects, stops or tears down the
>     connection: the control channel lives in shared memory but its
>     callback is registered in the primary only, so a secondary
>     dev_start/dev_stop must not create or free it.
> 
> Fixes: 09c7e63a71f9 ("net/memif: introduce memory interface PMD")
> Cc: stable@dpdk.org
> 
> Reported-by: Stephen Hemminger <stephen@networkplumber.org>
> Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
> Signed-off-by: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
> ---
> v4:
>   - Write pmd->flags under cc_lock everywhere the interrupt thread can
>     run (dev_stop, INIT, memif_connect, dev_start), so the DISABLED
>     re-check can not be lost to a concurrent read-modify-write.
>   - Bad descriptor alarm passes its reason to memif_disconnect().
>     This also fixes the old self-copy of local_disc_string onto itself.
>   - Drop the unreachable "never registered" branch in memif_cc_release().
>   - Note in memif_disconnect_queues() that work is done under the lock.
>   - Make dev_start and dev_stop connect and tear down only in the
>     primary process. A secondary dev_stop got -ENOENT from the unregister
>     (the callback is registered in the primary only) and v3 then freed
>     the primary's channel.


Still a warning from AI review
Re: [PATCH v4] net/memif: fix control channel teardown races

Applied to main (4822740), builds with -Dwerror=true
-Denable_drivers=net/memif. Compile only, not run.

v3 comments are addressed:

  - Every write to pmd->flags after probe is now under cc_lock
    (dev_stop, INIT, memif_connect, connect_server/client,
    disconnect_queues). The memif_connect() update sits inside the
    existing primary-only block, so the secondary path through
    memif_mp_request_regions() does not take the lock.
  - CONNECTING set before the mode/secret checks is fine: those
    failures go to the handler's disconnect path, which owns cc and
    clears it.
  - Bad descriptor alarm uses the reason argument.
  - Dead fd < 0 branch gone.

No errors.

Warning
-------

1. Secondary dev_start/dev_stop return 0 without doing anything.

   Keeping the secondary away from the channel is right, v3 would have
   closed a stray fd and freed the primary's cc there. But success is
   the wrong answer. rte_eth_dev_stop() does:

	ret = dev->dev_ops->dev_stop(dev);
	if (ret == 0)
		dev->data->dev_started = 0;

   and dev_started is shared. After a secondary stop the port is still
   connected in the primary but marked stopped, so the primary's own
   rte_eth_dev_stop() returns early and never reaches memif_dev_stop():
   DISABLED is not set, the bad descriptor alarm is not cancelled, and
   pmd->cc stays live. A following rte_eth_dev_start() in the primary
   then runs memif_connect_client() and overwrites pmd->cc, leaving
   the old channel registered and unowned. The same function also
   marks the shared queue states STOPPED/STARTED from the secondary.

   Refuse instead, at the top of both functions:

	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
		return -ENOTSUP;

   This also drops the extra indent level and most of the churn in
   those two hunks, which helps the stable backport.

Info
----

2. With the secondary case refused, memif_dev_close() is the only
   teardown that does not cancel the bad descriptor alarm. It relies
   on ethdev having called dev_stop first. Moving

	rte_eal_alarm_cancel(memif_bad_desc_disconnect, dev);

   into memif_dev_close() as well costs one line and removes the
   dependency.

3. Still open from v3, not introduced here: memif_msg_receive_init()
   walks cc->socket->dev_queue on the interrupt thread unlocked while
   memif_socket_remove_device() frees entries and the socket.
   Follow-up patch.
