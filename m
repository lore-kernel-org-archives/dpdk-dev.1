Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F122B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 01:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CAmdxCiz
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4702340192;
	Tue, 15 Dec 2026 02:39:35 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id A24EF40192
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:39:33 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f49818eabfso2471965ad.0
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797298772;
 x=1797903572; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oNl8lPFPCho9KDc7tVLBpdluYpevjm8OXj/A8+mDhj4=;
 b=CAmdxCizYSWfQWs+A/rBtumMiAnzban487hsLrg5XYVH8+X5HwTVRSwZRlp0yGQN6s
 PYqNTbhQQAwOmMXcsUJVMS138/zZ1AAP9k1oUy5F/cV8KtwC7MXytu6Aj8nNkWFUwT4b
 faI8xALyeDruuJuGrql/KDwTeDY5T3jivnI2sKU64UM29h9jfDgjNJRjQd5ZSLL52a/W
 1I8WMwDSpZ89sg9SIJwh2Qj6nUDWBFssO8EzWLnah/HZkdkq57BO1LyVnBlS2N7FI30E
 F7bZu3//czMyM9hkoSuAw4Nw2YHH2nOYGI4udno9pC2mPTPtOunCcvq3/3aoRaxlY7u8
 mRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298772; x=1797903572;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oNl8lPFPCho9KDc7tVLBpdluYpevjm8OXj/A8+mDhj4=;
 b=P2Fathdq/tW6xDtbCL6J86hhzftIJBEWE9EU9DD5eopAgHUyrtV7kN9Ln6/M6TA2uP
 HgFiAn0zMBm3LD2aRqJNc6vC3seGsr1QPI850o2YtuMH1bm/mMK7uo1+X1JVDmDup0LY
 wKV8AYlFiqsuJYvHzrcBrRgof9MUa0TlhleJm3EfWOqk28tR5KaghRcFPtPT/Z/BeNoP
 /17nqnoKXZl5hjE9oAd0NFhKubK/kjUupDZAoHlnPVhx3e63SjKKsrjzwYP/P3EKpyv8
 FE2LNBhvf4/3oxtqUce9DyvbmndlviG3nAoEP8FtiRiXX/mM9oZYqOxsEHy7kIfLrsKB
 sHdQ==
X-Gm-Message-State: AB4q+uEaHHe754mNmusS0P7wCu0sSI8XgblvuVGVYBJhJoYqG1LY4R6V
 ra5v1b1yPKTzNQnI7kfFWtVcHZHjxWA/Y6TAv/KqNwbCV8fGRIUaX4eBKybaXALFEHc=
X-Gm-Gg: AZFdTZfaVMij9WZXhJLDt1kznKtNdTrIVVNWs05p3ot9dz1N9yN1Uw0JQUPCoFQgMjO
 KC+unJz0pw+mWsNzV/S/GwG6TkUjRwTcspAHfpLzR2d3ujpdKpRD0XwbKvIgM237yAwD3+UJhrY
 O3DYoaDDRzhCPraKkORQn5xkeAR83CgTjXQ3ESslL8as4g4V8ceTIftlNcXUhXCmTzMv4YIbVWd
 BUrr/2/igVkcgjUdh/hmioypbq/R5cFZJrjMWyHda/Y17s5h62WqLJ7Hds2dx4zkHuPrAHZ8/ne
 TZr0DMMoWX8ZVK9fhPjw5fMaBbdO+/hw0SOBkGecBZicaB5QW6Vc8XhnoAF2iDE0oIruqk6a3rN
 w25o6M0WWvG3jALQwDODNJIgZ0sLLLJ/lNhdxneyzc8dDlE6usz1/banTXVyHj8Nu0f3Obf0YXZ
 3IOz28VbkgfNNC3Ymx09rHxrC7MzQYcXjszANYEIJJZivRUVvaXaLEWM+ptgsLDIIj4IbuUkADV
 ASn/SFL/XHLLIHAE4OE6KXVNq+7AI/RTp023hnOTrH7a7vSGbqO6Kqv+bjaz4QGFpn3A43BslwS
 v0xVAQ2X46D1256+XB7TuGbOggS4xaupTgvlJ9eN15bV1JIunjE4SJ3ZCky60VuzUyJKun8=
X-Received: by 2002:a17:902:d512:b0:2ed:916:2a98 with SMTP id
 d9443c01a7336-2f4a973d410mr70750035ad.45.1797298772129; 
 Mon, 14 Dec 2026 17:39:32 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509207c24sm2054105ad.0.2026.12.14.17.39.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:39:31 -0800 (PST)
Date: Mon, 14 Dec 2026 17:37:28 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Anurag Mandal <anurag.mandal@intel.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: Re: [PATCH v3 1/3] ethdev: fix event dispatch after port release
Message-ID: <20261214173728.750f62e2@phoenix.local>
In-Reply-To: <6226e479216df37e938a469fc1569da0999d6c26.1797245083.git.anurag.mandal@intel.com>
References: <cover.1797245083.git.anurag.mandal@intel.com>
 <6226e479216df37e938a469fc1569da0999d6c26.1797245083.git.anurag.mandal@intel.com>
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

On Mon, 14 Dec 2026 10:51:34 +0000
Anurag Mandal <anurag.mandal@intel.com> wrote:

> An application may close or detach a port from
> one of its event callbacks, for example on
> RTE_ETH_EVENT_INTR_RESET.
> The port is then released, which clears its data
> and sets the data pointer to NULL, but
> rte_eth_dev_callback_process() goes on to the next
> matching callback and reads the port ID through
> that pointer.
> 
> Stop calling callbacks once the port data pointer
> has been cleared.
> The port state cannot be used for this, as it is
> also RTE_ETH_DEV_UNUSED while the port is probed,
> when RTE_ETH_EVENT_NEW is reported.
> 
> Fixes: 36c46e738120 ("ethdev: cleanup shared data with the last port")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---

More complete AI review:

[PATCH v3 1/3] ethdev: fix event dispatch after port release

Fix verified against main (27.03-rc0). rte_eth_dev_release_port()
does memset() and then sets eth_dev->data = NULL in the primary.
The NULL store came in with 36c46e738120, so the Fixes tag is
right. The callback list is not touched by release (TAILQ_INIT runs
only once, in eth_dev_init_cb_lists), and the running entry is
pinned by cb_lst->active, so the loop does not walk freed memory
up to the break.

Info

1. The check does nothing in a secondary process. In secondary,
   release_port() leaves eth_dev->data pointing into the shared
   memzone:

	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
		...
		eth_dev->data = NULL;

   So a secondary that closes or detaches a port from a callback
   still runs the rest of the matching callbacks for that port.
   This is not a crash, because port_id is still readable, but the
   behaviour differs from the primary. The commit message says the
   release "sets the data pointer to NULL"; adding "in the primary
   process" would make that accurate.

2. Pre-existing, not introduced here: dev->data is read after
   rte_spinlock_unlock(&eth_dev_cb_lock), and release_port() runs
   under the mcfg ethdev lock, not eth_dev_cb_lock:

		rc = dev_cb.cb_fn(dev->data->port_id, dev_cb.event,

   If another thread releases the port (a hotplug thread while the
   interrupt thread is dispatching LSC), that read can still see
   NULL. The patch fixes the same-thread case it describes. Passing
   a port_id copied before the loop would remove the dereference
   altogether:

	uint16_t port_id = dev->data->port_id;
	...
		rc = dev_cb.cb_fn(port_id, dev_cb.event,
				dev_cb.cb_arg, dev_cb.ret_param);

3. A NULL data pointer only shows that the port was released and
   not allocated again. If a callback detaches the device and then
   probes it again before returning, eth_dev_find_free_port() takes
   the first free slot, which is the same one, and sets

	eth_dev->data = &eth_dev_shared_data->data[port_id];

   so the remaining INTR_RESET callbacks run against the newly
   attached port. This is outside the case the patch fixes and
   needs a generation count to detect. Saying "released" rather
   than "released and not reallocated" in the comment is fine.

4. A regression test would help: two callbacks registered for
   RTE_ETH_EVENT_INTR_RESET on a net_null vdev, the first one calls
   rte_eth_dev_close(), and the test checks that the second is not
   called. app/test/test_ethdev_api.c or test_link_bonding_*
   already create null vdevs.

Reviewed-by: Stephen Hemminger <stephen@networkplumber.org>
