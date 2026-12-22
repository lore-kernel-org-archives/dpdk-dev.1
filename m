Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF6C606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pQHzi3yf
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 54234401CA;
	Tue, 22 Dec 2026 04:28:41 +0100 (CET)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com
 [IPv6:2607:f8b0:4864:20::432])
 by mails.dpdk.org (Postfix) with ESMTPS id 69C59401BD
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:28:39 +0100 (CET)
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so178977b3a.3
 for <dev@dpdk.org>; Mon, 21 Dec 2026 19:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797910117;
 x=1798514917; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5BK3iCf0yWeXULvzfkrddKMTwz6hYDVMCKvjukt+TOQ=;
 b=pQHzi3yfxC07l45kyrqkSHwrdpt/Rm3vnff6S7ifzLUfvu03GO6pDqwjW7e/rFrFEK
 CvpPSX8B9Oy+EEBcg8EtmKVfcujKSJxB+7QbxRbpgs3RTVNI+ll7m89SI1gnt9X4N4jO
 OVbgexPiNsEKhuR5s3vS4ChqzrbZHoVqInJmbJI54FT4kjATSmXg1nQBMWfJELkaVPX6
 2HcRpw1hwW36OK2c766AW4gSkRf/ikXJBFRWHG5bb71Phu6wLydU+0ddOjLhRqlo3Een
 NI8NzqmYtkdjIx2umg536E20Vjr0kf7qo5H9HnVSoLaogFtqeybkvZ8/R9OsKDS0TGC9
 JP5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797910117; x=1798514917;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5BK3iCf0yWeXULvzfkrddKMTwz6hYDVMCKvjukt+TOQ=;
 b=FZN2oztqADaDNbNSVCzFkwM2MnQgzXEQaNWn5CcHp8JaIzIlJpuL11sEm87/ps3wrB
 Z/WHR9MOW47A/GrHKZUXw7aQVqbFq5oJGtYliUWAmqp+jfWnkvvacA5GILOHlOTLraEl
 NxXBQR5N842mkRZCs/EBfjga6ljZsm/QhX0AK9D8wy/wJylfba9XuWB89ebtT4M73CaH
 GIOPIVVW1/iYHZXmPGJ5TNHqwfyA19a+Ve2b7Yq1oJFeH8b3LbtuYxFUanmfmnYyvOvX
 VmhUD/qaoswej2N34/+z4pzWmCyOGwoD5uU8CpRIAtIDPx2zL6VrY6UqilbPxeYXnV+C
 B0WA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWFoj967Xn8phMBuL7rQSgc43RdKQT0MPKOR3NBG6jlLbZzUD4G5IQ/RfhJxbBS6YC62k=@dpdk.org
X-Gm-Message-State: AB4q+uHix6jR6rmNHQAEmFKWLEjWPxuxOtcBL8hM1ZhSLDVXW1aU5GHi
 XrFrVHX9r5gsF2NeF8/Q0/3qDDdRXy06q1ejX0lQ1dqDK7XgphgRcnJ7gb6PNGa0x28=
X-Gm-Gg: AZFdTZd1NKNNtLtmbyD9TLnt1ADE7ml6KmEq2D5qv8I/corOuIZPZOmgFDUaH00ACI0
 jdAR4xxcHR2k7cQ5YYDEdNofWsfVACb3lKtMx9wgnFEye4nwjVakQIV2naFGhxvCBqugVe1elig
 jiduO8f9HiytlrfCEfcc9385DDdc6xp6nMJSY95dNb4kbtq3K7FgfG0O6p0q13su5lMTJ1p5Hhd
 irt2faOI71BO+dNrF/tRIXzRb89mqHli+PMNyX/iNnzwxRWL0p0pxAt8/eM55TzIl9qIfGflirH
 KTLV3WgVETSP1PIQa8YiW41y+Im+0+02BCNxjPqr5KkHy9G65QxOIGCBHSy5SoUcnYetkc88cK3
 lQutrU4nlQ6bZ1nOTogruVRaA92QJrk50mtKKxJkGAEcVIhVfxqLuCUlB3iPsdVNvqpXLJBlnV8
 Xrx1oVZEtbouounrl8NKUSzLdS46aYVRB1Fq/Yuoj20arRIhWME1xebY5O5qV3qVnCmH4mmO/5K
 iKQABbgjf/5TzM2ai5DinSey01uhaNCAQebfs4hrZXABmU44RXhMa8dObmUYmAe25VJTD6dc5ld
 nqVvWu/IExAWy6YCz1WUhTtpf/41PAa/W5P7DjTOQVEZqJ9u0Mxl+J7TOKaFrKtHEi5CAi6pmkl
 6by2ZfDqL9ZQeZHf5
X-Received: by 2002:a17:90b:3849:b0:3bb:7551:85ce with SMTP id
 98e67ed59e1d1-3bbbb420f74mr678826a91.23.1797910117534; 
 Mon, 21 Dec 2026 19:28:37 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b060bc78sm14374633a91.6.2026.12.21.19.28.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:28:37 -0800 (PST)
Date: Mon, 21 Dec 2026 19:28:35 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Maxime Gouin <maxime.gouin@6wind.com>
Cc: shaibran@amazon.com, evgenys@amazon.com, amitbern@amazon.com,
 atrwajee@amazon.com, dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH v2] net/ena: create Tx queues before Rx queues on start
Message-ID: <20261221192835.2d0ceea5@phoenix.local>
In-Reply-To: <20261221155646.12411-1-maxime.gouin@6wind.com>
References: <20261218104440.257682-1-maxime.gouin@6wind.com>
 <20261221155646.12411-1-maxime.gouin@6wind.com>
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

On Mon, 21 Dec 2026 16:56:39 +0100
Maxime Gouin <maxime.gouin@6wind.com> wrote:

> On AWS m8i instances, the device stops delivering packets after a port
> restart: after dev_stop and dev_start, the Rx queues get no packet and
> rx_missed_errors increases, with no error reported by the driver. The
> first start after the probe works. The state persists across a probe of
> the DPDK driver, only a probe of the Linux ena driver recovers it. The
> same driver works on m6i instances, and the Linux driver survives an
> ip link down/up on m8i.
> 
> It can be reproduced with testpmd: port stop, then port start.
> 
> The driver starts the Rx queues, which posts their buffers and writes
> the Rx doorbells, then creates the Tx queues. Writing the Rx doorbell
> again after the creation of the Tx queues, with the same tail, restores
> the reception: the device seems to lose the Rx doorbell value when a Tx
> queue is created afterwards.
> 
> The Linux driver creates the Tx queues first, and posts the Rx buffers
> once all the queues are created. With testpmd on m8i, either creating
> the Tx queues first or posting the Rx buffers after the creation of all
> the queues keeps the Rx working after a restart.
> 
> Create the Tx queues before the Rx queues.
> 
> Fixes: df238f84c0a2 ("net/ena: recreate HW IO rings on start and stop")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Maxime Gouin <maxime.gouin@6wind.com>
> ---

This needs review from ENA maintainer.

The AI review also said:

On Mon, 21 Dec 2026 16:56:39 +0100
Maxime Gouin <maxime.gouin@6wind.com> wrote:

> Create the Tx queues before the Rx queues.

The reordering and the error unwind look correct.

Info:

1. Multiple Rx queues

ena_queue_start() creates one Rx queue, posts its buffers and rings its
doorbell before the next Rx queue is created. So with more than one Rx
queue there are still queue creations after a doorbell write. Linux
avoids that by posting only after all queues exist.

The commit message does not say how many Rx queues were tested, and
testpmd defaults to one. Was this tested on m8i with --rxq=4 --txq=4,
with traffic seen on every Rx queue after the restart? If so, please
add that to the commit message.

If later Rx queues do break earlier ones, the fix is to move
ena_populate_rx_queue() out of ena_queue_start() and call it in a
second loop once all the queues are created.

It would also help if the Amazon maintainers could confirm the device
behavior, since the doorbell loss is inferred from testing.

2. Pre-existing, not introduced by this patch

In ena_queue_start(), a partial Rx fill leaks the mbufs that were
already posted. The queue is destroyed but its buffers are not freed,
and the unwind in ena_queue_start_all() skips the failing queue.
For a separate patch:

	if (rc != bufs_num) {
		ena_com_destroy_io_queue(&ring->adapter->ena_dev,
					 ENA_IO_RXQ_IDX(ring->id));
		ena_rx_queue_release_bufs(ring);

Reviewed-by: Stephen Hemminger <stephen@networkplumber.org>
