Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B89606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 18:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j/NaiK5e
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 28F904028D;
	Tue,  8 Dec 2026 19:38:24 +0100 (CET)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 0B64D4028D
 for <dev@dpdk.org>; Tue,  8 Dec 2026 19:38:23 +0100 (CET)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-cde0daf3a2aso10487a12.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 10:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796755101;
 x=1797359901; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+p7DHRZqkixVN9CSQhMU9nMXArhesmA+duCOMX+iqsE=;
 b=j/NaiK5eKDGX+h9D0tKgsUxwva2h283Z3MfURiez9s+c9G5zvFVmHmQtoL+8DijU84
 SaWwfMDZIfKzkL/l59EGHW81vFJPC8L+7eLsWkMq+H6Wxy0OBw9gY1jCG5yWj7nBOZPv
 zdX53BLDDMRpBoH7pVVhNA6I/TLvAAzgXYr4yL6Jo5fjbtIl7IqwJo2LRSDgQRGTiW9x
 5rL6fi4u/ih9pjB/tYw/a8dlNKlDozpwrl1sPpKSbHfkNo1t9tOIhGI8SYNGbURojoc3
 ubCPNpZtOoQnz3EpmGc5DdqwQ0MrS7GL49vBcBCsR851RVRs5XXf1N863r+Gf1C0NDzv
 6Gdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755101; x=1797359901;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+p7DHRZqkixVN9CSQhMU9nMXArhesmA+duCOMX+iqsE=;
 b=KQI+F2Z++OEOpiERfdIw9w8xtjkpeSskrk2Ehx9sE7sdb2snCLKu46O74VF7bmuGUO
 j/du1OahWUrZon46Pxkky7eurnx5aRnp2aLyADe6UQWG5tMMXTdUQpOttNOxjVohOW5S
 kTV+kBViFL1bmRUHjQLxWa34IW3i8iJ8KoweoNdpiyV+nlRHxDby0gkM1c8jZN/sI3bE
 CYYsTY3tlK4iWZPGJXtJJTvJYE/dSXObSdbS8aYKs9mbQogi5qEla1AXAY33bItNoFca
 wQRw/omF3kNzlNacU2RoRTJolJmxsPVz/qZOIShljv53R4KHJc5uS32CylP5eo6CEFm0
 H8CA==
X-Gm-Message-State: APuU4Z/FT1kkzY8REwhvJP0f7D0SdGxwhgNakJVOSTWfMofpwF7JxNsR
 Xl2atXZHHJpQ/XauDR3/Y4VbHam3yEEFpQWkkf2XrVsJw52d+3m+yQ1pPPwaIoRrmus=
X-Gm-Gg: AZFdTZdIl4PSvMIzZxQXcDbw3HTX465J3OA35bzVycWVZTL7PEz+WaAmv+9c0Xt/Ze6
 t55JpVeRwUa8sCwedme9FRmoT05cNhrQXZZdfpWSgxezwnKJOskyCUtkkYAxMLSy2qUTquoQDSU
 IKi5dyu+lG5ETMBdF1dEICe/xpfrEZn0KickxAm3jZTio90rHmdbxEjLNPC+m2nJhws6dHL/Rks
 3IsxHJYl1X5IfmCjK97Nrp6zRhWgaZlwZxYPMClvfbggV6+ZHCxqWuXPIyd30fVZod9cDdHvEkC
 zzzSC47WLP73x8al1Vlrnmi6z5D1gDbJ6SAn2y7g4W6eGrPbOMlkbTE+YfWPz632Ow4gzh8CdDY
 CSgtzznP/mkJOqGPEpbRVbi7hsyIyhm6psuP2mmpW4g4LPs8aTONlKiY2PeK+WuOeO9tLv/kyRl
 FwsKS8osQUZQgN+ehVRwyyy8jMjP4gAlTUPamfv5+PpKK9ofqD1f1LY8TSAA1gd1KnwvWK2LDkR
 63gW1XFsy3Aq/e43+iJ+LkZJWddaXUBP7kAWHbm6sLvottDuj3Y42aPtFtJkn05v1WxYn7oxpGD
 ZELreOlQirJ1g6nlC2P6E+n3/M/HNqnCx9+0dAbPC5rBxeavpKPUZaarMPO+O6xoPfcyFg==
X-Received: by 2002:a05:6a21:6b85:b0:414:a186:d31f with SMTP id
 adf61e73a8af0-41c5c6a7ed5mr47932637.88.1796755101258; 
 Tue, 08 Dec 2026 10:38:21 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce17475cfd8sm16744a12.29.2026.12.08.10.38.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:38:21 -0800 (PST)
Date: Tue, 8 Dec 2026 10:38:18 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
Cc: <dev@dpdk.org>, Jakub Grajciar <jgrajcia@cisco.com>, David Marchand
 <david.marchand@redhat.com>, Thomas Monjalon <thomas@monjalon.net>,
 <stable@dpdk.org>
Subject: Re: [PATCH v3] net/memif: fix control channel teardown races
Message-ID: <20261208103818.3f23982f@phoenix.local>
In-Reply-To: <20261208132306.3009514-1-sriram.yagnaraman@ericsson.com>
References: <20261105112026.432015-1-sriram.yagnaraman@ericsson.com>
 <20261208132306.3009514-1-sriram.yagnaraman@ericsson.com>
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

On Tue, 8 Dec 2026 14:23:06 +0100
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
>   - memif_disconnect() takes the reason, so dev_close no longer queues
>     a message while the handler may be using the queue.
>   - A peer disconnect goes through the handler's own release path
>     instead of a nested memif_disconnect().
>   - A handler that does not own the channel drops its callback so the
>     EOF fd (level-triggered) can not re-fire and starve the owner.
>   - Handlers use the channel they run on instead of re-reading pmd->cc,
>     which the application thread may have cleared.
>   - The server publishes pmd->cc under cc_lock and re-checks DISABLED.
> 
> Fixes: 09c7e63a71f9 ("net/memif: introduce memory interface PMD")
> Cc: stable@dpdk.org
> 
> Reported-by: Stephen Hemminger <stephen@networkplumber.org>
> Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
> Signed-off-by: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
> ---

Still some AI review warnings.

Re: [PATCH v3] net/memif: fix control channel teardown races

Applied to main (4822740), builds with -Dwerror=true
-Denable_drivers=net/memif. Compile only, not run.

The single-owner scheme holds. Checked against post-apply source and
lib/eal/linux/eal_interrupts.c:

  - Handler owns cc: plain unregister returns -EAGAIN (source active),
    the pending variant frees cc after the handler returns.
  - App thread owns cc: unregister_sync waits the handler out. A
    non-owning handler sets pending_delete with no ucb; EAL removes the
    callback and source in the same intr_lock section that clears
    active, so sync sees -EAGAIN then -ENOENT and frees.
  - Bad descriptor alarm owns cc: cc's source is not active, plain
    unregister removes it, cc freed directly.
  - Handler-owned path after unlock touches only cc (flush, send,
    unregister); nothing reaches cc->dev.
  - Second memif_disconnect_queues() is a no-op: rte_intr_fd_close()
    resets the fd, memif_free_regions() zeroes regions_num.

No errors.

Warning
-------

1. pmd->flags is still written without a common lock, so the new
   DISABLED re-check in memif_msg_receive_init() can be defeated.

   memif_dev_stop() does "pmd->flags |= ETH_MEMIF_FLAG_DISABLED"
   unlocked. The interrupt thread does read-modify-write on the same
   word in memif_disconnect_queues() (under cc_lock), in
   memif_msg_receive_init() ("|= CONNECTING", after the unlock) and in
   memif_connect().

   Peer hang-up racing dev_stop:

     intr thread                      app thread
     disconnect_queues: load flags
                                      flags |= DISABLED
     store flags & ~CONNECTED         (DISABLED lost)

   The port is now stopped with DISABLED clear, and the server accepts
   the next INIT and publishes pmd->cc on it. In dev_close the same
   thing can happen between memif_disconnect() and
   memif_socket_remove_device(), attaching a channel to a device that
   is about to be freed.

   Put all writers of flags under cc_lock:

	/* memif_dev_stop() */
	rte_spinlock_lock(&pmd->cc_lock);
	pmd->flags |= ETH_MEMIF_FLAG_DISABLED;
	rte_spinlock_unlock(&pmd->cc_lock);

	/* memif_msg_receive_init() */
	cc->dev = dev;
	pmd->cc = cc;
	pmd->flags |= ETH_MEMIF_FLAG_CONNECTING;
	rte_spinlock_unlock(&pmd->cc_lock);

   (the mode/secret failures that follow go through the handler's
   disconnect path, which clears CONNECTING again), and take cc_lock
   around the CONNECTING -> CONNECTED update in memif_connect().

Info
----

2. memif_bad_desc_disconnect() can use the new argument and lose its
   own lock/enqueue, which is the last pmd->cc user outside
   memif_socket.c:

	strlcpy(pmd->local_disc_string, "bad descriptor",
		sizeof(pmd->local_disc_string));
	memif_disconnect(dev, pmd->local_disc_string);

3. The "rte_intr_fd_get(ih) < 0 /* Never registered */" branch in
   memif_cc_release() is unreachable. The client error path frees its
   own cc and clears pmd->cc; a server cc always carries the accept()
   fd. Drop it.

4. memif_disconnect_queues() now runs munmap(), close(), rte_free() and
   a log call under a spinlock. Only the interrupt thread and one
   control thread contend, so it is tolerable, but worth a word in the
   function comment.

5. Not introduced here, same two threads: memif_msg_receive_init()
   walks cc->socket->dev_queue on the interrupt thread with no lock
   while memif_socket_remove_device() (dev_close) removes and frees
   elements, and frees the socket that unassigned channels still
   reference through cc->socket. Candidate for a follow-up patch.
