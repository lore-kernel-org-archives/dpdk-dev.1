Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D318C606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 17:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Wk4pSV69
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 34286401F3;
	Tue, 22 Dec 2026 18:32:49 +0100 (CET)
Received: from mail-pg1-x532.google.com (mail-pg1-x532.google.com
 [IPv6:2607:f8b0:4864:20::532])
 by mails.dpdk.org (Postfix) with ESMTPS id B033D401CC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 18:32:47 +0100 (CET)
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce1b324c772so574205a12.2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 09:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797960766;
 x=1798565566; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fYnPNm7R+NJPaaytIq3auHh57TF3hCkUnKQNmt6XZzY=;
 b=Wk4pSV69C9zJaM3svgl8J8b1qKJoT8Fe0il+pp+NmDt85arIfg1ldIjLxD5m7iGsC4
 1D/94ei0NyTFm8LKsjfyqZH+d5t1YYddoB+3V8Z34561/rRr7Mdj+zDsnXzKw5aRQ6C2
 RHphMqXD1pXe2twaANfbfkZrRRJGiQjyB28lqNw6bQTrPXcGjcPFb09gdoG3wiHS8eCe
 aVjNBucEE6Cmw8xL6dfv7XZhMIbmsFy29FkzbA3AVONppJJpAG6Ip0f8A7HkRBDZQ0O7
 sHHqOgYL/AXXeGJJo/YkNamevxokudfQSk036ZkiqO5k+4eo7hDC1fAaTkiq5M+ezTig
 8slQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797960766; x=1798565566;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fYnPNm7R+NJPaaytIq3auHh57TF3hCkUnKQNmt6XZzY=;
 b=ljPceleMgCJq+toTWCDujlW+WxlOeC4DLFo0fE1eO0f2/4aS8Bkt12aV4Ffzl7URa+
 CGnBH4PBhir+N7I431FGDYnJwvYWmyRmG5E8FVCX/ML9EaHGx+Z9QdLdMuCAm+MSaPBD
 X8w9euCTA/0yx5dO6s2zjI1aYgDHRMUrBjKDjGDVxF7AMYCGgq8WaslpgoqSyoIy4aSC
 2vVLT2UQWUYLELxekZChwV2q5dEt4TZLaCTQb0jl+wxdWh5TwMHpp1dFkYoznitUQLq+
 +DyyGpiz15CznPW1MOHNP5lyQPw4+pjnPLd2LuK7H6gVHkDwRh3Kq4DExzqXvbMjejll
 OhgA==
X-Gm-Message-State: AB4q+uFW2geDJeUXE6+xZ60+Non3GWMJbCFDcoqME9FPtKvmKN564vvR
 c7whon492mN3RSzQX7Yt6FM8vxPjoiotVSoCym8EDqn4y5k9uINh3KOznJqOmQOPZ00=
X-Gm-Gg: AZFdTZevx0AL+B0JrsrwvzApmePPd0YkOQptmHWU86fKPFg8BHrV8w1aA4WzjCUkSYy
 Y0Fglu6MYtT64QVmM6VlxTU+rGznW7JwZGo9nTZt77k8edpA2wf8a19qmwkQpNWxl6LvpsTpi0A
 S1fcOhfqt+gqgq5vpqQXCuE6DWaHNHjDVgUxcL0kvPKB1BrNEh4ZWWg4RT8GKElOovGSQG6hWm9
 gtlc0GWjkCL+j2sUfgcSI4iP/N13TYO07CglyAlMOnY+BdUtWf6irBVQlPvSzWbdIBjqpQj1sge
 AMtxuNQ1wzM9BiQyyaR/Bcs+a6iD2Qtxp/7JgUTefdjs2lM0ISc9bc/U/cDg3cpoKTgwG0RbGf5
 SvyJ0Ujs9f3ArwG9X+3iWrNwUF+GhjlLGMcNZV5I4IrwqdZKmMkTgfIdcorfpfRNXlrdcNwKZt0
 wzqpY6SxK2iCCZH6Pel/JN7264Fgankn36aAM0cMs5XhfD1xElp+wBVB7AcCVKGArEnYOmIIHrT
 HN1MSWcal/c1g3Rq7dg2TDyRXsFc+COuIWzy8r1/DKIXf6YoeJaUOFLQHQa87aXhUepKGVgggRn
 heROALAo483mpB0wVLr78ucjqO+b5vSrte7RpJBYlZH9YAvLQnQ5P4i7FO4m/zu1T8lk/1c7mO5
 PAgYoaP0Umrdgapsc
X-Received: by 2002:a05:6a21:8210:b0:42e:8e41:3897 with SMTP id
 adf61e73a8af0-430dda1c82dmr2921857637.40.1797960765842; 
 Tue, 22 Dec 2026 09:32:45 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4534dde92sm36180a12.0.2026.12.22.09.32.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:32:45 -0800 (PST)
Date: Tue, 22 Dec 2026 09:32:44 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Roman Khromenok <roma55592@yandex.ru>
Cc: dev@dpdk.org, skori@marvell.com, stable@dpdk.org
Subject: Re: [PATCH] net/tap: set dummy fast-path ops in secondary process
Message-ID: <20261222093244.2fd5cf43@phoenix.local>
In-Reply-To: <20261222143704.973282-1-roma55592@yandex.ru>
References: <20261222143704.973282-1-roma55592@yandex.ru>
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

On Tue, 22 Dec 2026 16:37:04 +0200
Roman Khromenok <roma55592@yandex.ru> wrote:

> In a secondary process, rte_eth_dev_attach_secondary() does not call
> eth_dev_set_dummy_fops(). The per-process rte_eth_dev fast-path
> function pointers therefore stay NULL.
> 
> TAP secondary probe sets only rx_pkt_burst and tx_pkt_burst. TUN
> secondary probe sets none of the fast-path pointers.
> rte_eth_dev_probing_finish() then copies those pointers into
> rte_eth_fp_ops. After ethdev stopped checking callbacks for NULL,
> rte_eth_tx_prepare() and the queue/descriptor helpers crash in the
> secondary process. TUN secondary also crashes on the first Rx/Tx
> burst.
> 
> Set the TAP/TUN burst functions and the ethdev dummy callbacks for
> the remaining fast-path ops in both secondary probe paths.
> 
> Fixes: 066f3d9cc21c ("ethdev: remove callback checks from fast path")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Roman Khromenok <roma55592@yandex.ru>
> ---

Further AI review noticed a better way and issues around TUN.
At this point, I never heard of a user of TUN so we should think
about deprecating it.


Subject: Re: [PATCH] net/tap: set dummy fast-path ops in secondary process

The bug is real, but this does not fix TUN, and the general problem
belongs in ethdev.

Error:

1. TUN secondary still crashes on Rx/Tx burst.

   rte_pmd_tun_probe() never allocates eth_dev->process_private in the
   secondary and never gets the queue fds from the primary. Installing
   pmd_rx_burst/pmd_tx_burst turns a call through a NULL function
   pointer into a NULL data dereference:

     pmd_rx_burst():     readv(process_private->fds[rxq->queue_id], ...)
     tap_write_mbufs():  writev(process_private->fds[txq->queue_id], ...)

   Do not install the real burst functions for TUN unless the fds are
   attached. With the ethdev change below TUN gets dummy bursts, which
   is safe but passes no traffic.

   Real TUN secondary support needs the same setup as TAP: allocate
   process_private, call tap_mp_attach_queues() and register
   TAP_MP_REQ_START_RXTX. The primary side needs work too, since only
   rte_pmd_tap_probe() registers the TAP_MP_KEY handler. That should be
   a separate patch.

Warning:

2. Fix this in rte_eth_dev_attach_secondary(), not in the driver.

   The commit message already names the root cause: attach_secondary
   does not set the dummy ops. The same NULL tx_pkt_prepare, queue count
   and descriptor status pointers exist in the secondary for af_packet,
   af_xdp, bonding, failsafe, memif, null, pcap and ring. af_packet also
   leaves both burst pointers NULL.

   One line covers all of them:

   --- a/lib/ethdev/ethdev_driver.c
   +++ b/lib/ethdev/ethdev_driver.c
   @@ rte_eth_dev_attach_secondary(const char *name)
    	} else {
    		eth_dev = eth_dev_get(i);
   +		eth_dev_set_dummy_fops(eth_dev);
    		RTE_ASSERT(eth_dev->data->port_id == i);
    	}

   Drivers set their own ops after attach, so those still override the
   dummies. The Fixes: tag stays correct, and tap needs no change. It
   also avoids another copy of the dummy list that has to be updated
   whenever a fast-path op is added. Commit 9abca3e47032 ("ethdev: keep
   fast-path operations valid after stop") fixed the stop/release side
   of this in ethdev the same way.

Info (pre-existing, not introduced by this patch):

3. tap_mp_req_start_rxtx() does not check process_private. If a
   secondary has both a TAP and a TUN port, rte_eth_dev_start() on the
   TUN port in the primary sends the message and the secondary handler
   writes through a NULL process_private.

4. tap_dev_close() decrements tap_devices_count for TUN ports, but
   rte_pmd_tun_probe() never increments it. After closing a TUN port the
   count can be -1, and the next TAP probe then skips registering its
   IPC handler.

Review-Result: ERROR
