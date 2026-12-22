Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764DE606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kZwF0gId
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3CA08401CC;
	Tue, 22 Dec 2026 04:46:09 +0100 (CET)
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com
 [IPv6:2607:f8b0:4864:20::1036])
 by mails.dpdk.org (Postfix) with ESMTPS id 285D8401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:46:08 +0100 (CET)
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3bb70e0be6fso191691a91.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 19:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797911166;
 x=1798515966; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3ycXCr7LRGVEyrPC1oLLMNNdgbuX9t2nKV6Wj7D21kY=;
 b=kZwF0gIdozg5m6w7iFtnQYal5YAR3FLRK6YjFQh9NfSnrIBxkJtJZo+wS/m7YOulw6
 cPtElw4tcEyLhflRXu01cWwatROyC/dW+Jvq36LXgkLfMLkNmRBvVzod05ysulQIn8eH
 zDFJAekBSX6yebQHVzVsTqjKbV9w89CXrG/KLiX88ACO4EtYMh4DykkAESGpim8vWPYl
 Rlev3e8eQDXU3zhqzety3LyFfG4PL//jzkTus8raGQSgVk+7ZpofZ7gAhGEoyNiPOoYy
 y3Mo5P89khO9ED4kGfJjKzr/5LlW7p6okOyEDvMjVd5o7V6QSdRPWP7m8/ke2OyIcV8D
 RlTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797911166; x=1798515966;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3ycXCr7LRGVEyrPC1oLLMNNdgbuX9t2nKV6Wj7D21kY=;
 b=jaHsxfjjj+RCpsCwALiRDKzVbHLKRzsiVv2LwHkW8iGG+oAOer8zHaKm/gfnj5WkOz
 Qb17c+Ke1/vGFvQGDFDV27mkZZoKaB5xOy3kRPMKRz2EmaZTWW4WJKxQ0rPyEUeqZ+jO
 M1+iDghU2jEzf5WCbAqgKX+7J4O24HBBfEMxldE1PnFxmFJ57UCl/UVc5YrXZFk1P0f3
 R/hlJ8ZCcmk3eBIuTgSMlifbKh0XSPhl6uNXLhs7j9Jlw97+Z+eGY2YHZ8LnHOGMAt66
 KCgZ2ds+G/qxh/fP71Dq4P8ImjAxcga8VR4q1ualKIsyzfLfZIpbthodoZ8XUK66xvzS
 QzcQ==
X-Gm-Message-State: AB4q+uG30Q7Z+LH1HaWn3S/m1XTgrV+K7w1dQqWIN8QsW+VE6rOP2orB
 bz/dPDRHbsYgYOWdr75L1d+HS0MjU1UMTmmsSJFPSNAsj3h7fqCBBO1F0zcMP4hBa6g=
X-Gm-Gg: AZFdTZc4ltit1S9jBxRMUt4SGWMr+yfsqNA/DYv/e3yh3UUl5tRUaCHHHwYlLPFDeMD
 YY/1wf0Sa70FtQxxbVdQa67UvcYIuE1sWDLwebvhhhw9+sPPnwtXBYDY57dJq20cn4NcT4m8ibX
 GeYtouGQpBOxSEeA0dhqy2INwSDngzqvF6Q/HrHdJcu3u7E4capFf/EJDdL6hWVNS682Wx98CY8
 hzcKMAd0J3rRieX3ii9EScRlnSHME+RoEz1ufVlRzNCxBHSIaASI+muaRV1oKQsfc59oX86o7bL
 PDK41f39tcQJWl9Z9rcFXl3KSuI/nZuT03YzKxrK2ac26HSh8xTF0VQrNmHd9B3baLyOMMROL/b
 EsRME56zGkVlZMYXZBFhUXQYkY+ejPvnNGy3RVaRD3bkI8TmuvU5GCl1L8JAOi7x7/qBSzWI6dQ
 rHwrJgzJvuVuPxmWeI695cQqswmk3pIGwMQ+ahMcCOac7+TlE4VPnx1ZePfzCS7ZKifQAwY7B8Q
 2x17hqrvzVn52joSNm6lXf0jSwwzoUmb4wu2Xn/4ljZAwpJXc+8ViB0LYGv1+MZNfaxqWTgR7Kc
 +X1QohZ7eaUWvqrGQarUYNAlrMg2dNeXxk6eezpxRpYBG7Wg1utDALPeywqy1sgrPQz6XqtQ0P/
 wUwetaY2TP5CtnTgy
X-Received: by 2002:a17:90b:268a:b0:3b4:bef:9bc7 with SMTP id
 98e67ed59e1d1-3bbbaf8e1c3mr910284a91.7.1797911166500; 
 Mon, 21 Dec 2026 19:46:06 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b5c49esm15137847a91.16.2026.12.21.19.46.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:46:06 -0800 (PST)
Date: Mon, 21 Dec 2026 19:46:04 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Soumyadeep Hore <soumyadeep.hore@intel.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com, manoj.kumar.subbarao@intel.com, stable@dpdk.org
Subject: Re: [PATCH v2 1/2] app/testpmd: fix Rx timestamp index in ieee1588
 mode
Message-ID: <20261221194604.61e68038@phoenix.local>
In-Reply-To: <270a076e5d96e275352929d694c2f27ac05e81bf.1797358328.git.soumyadeep.hore@intel.com>
References: <cover.1797358328.git.soumyadeep.hore@intel.com>
 <270a076e5d96e275352929d694c2f27ac05e81bf.1797358328.git.soumyadeep.hore@intel.com>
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

On Fri, 18 Dec 2026 15:38:14 +0530
Soumyadeep Hore <soumyadeep.hore@intel.com> wrote:

> The index passed to rte_eth_timesync_read_rx_timestamp() was masked to
> two bits, matching the four Rx timestamp registers of i40e. The ice and
> igc drivers set the mbuf timesync field to the Rx queue id and use the
> index to select the queue, so for PTP packets received on queue 4 or
> higher the timestamp of another queue was read.
> 
> Pass the timesync value unmasked. i40e already limits it to two bits.
> 
> Fixes: 646dcbe6c701 ("net/ice: support IEEE 1588 PTP")
> Fixes: 4f6fbbf6f17d ("net/igc: support IEEE 1588 PTP")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---

AI review spotted possible issues on other drivers.

On Fri, 18 Dec 2026 15:38:14 +0530
Soumyadeep Hore <soumyadeep.hore@intel.com> wrote:

> The index passed to rte_eth_timesync_read_rx_timestamp() was masked to
> two bits, matching the four Rx timestamp registers of i40e. The ice and
> igc drivers set the mbuf timesync field to the Rx queue id and use the
> index to select the queue, so for PTP packets received on queue 4 or
> higher the timestamp of another queue was read.

The change is right for ice, but there are problems with igc and idpf.

Warning: igc does not have this bug

igc has at most four Rx queues:

	#define IGC_QUEUE_PAIRS_NUM		4

so the queue id is 0..3 and the mask never changed it. igc also never
sets RTE_MBUF_F_RX_IEEE1588_TMST, so ieee1588_packet_fwd() drops the
packet as "not timestamped by hardware" before it gets to this code.

Please drop igc from the commit message, and drop

	Fixes: 4f6fbbf6f17d ("net/igc: support IEEE 1588 PTP")

Warning: idpf uses the index but never sets mb->timesync

> +	/* Register index for i40e, Rx queue id for ice and igc. */
> +	timesync_index = mb->timesync;

idpf_timesync_read_rx_timestamp() also uses it as a queue id:

	rxq = dev->data->rx_queues[flags];
	ts_ns = idpf_tstamp_convert_32b_64b(adapter, 1, true, rxq->time_high);

but nothing in the idpf Rx path writes mb->timesync, and
rte_pktmbuf_reset() does not clear it. The usual result is the
timestamp of queue 0, whichever queue the packet arrived on.

The field can also be stale. testpmd ports on a socket share a mempool,
so an mbuf last used by ice queue 9 can be received by idpf with
timesync still 9. The mask kept that below 4. Without it, an idpf port
with 8 queues dereferences a NULL rx_queues[9].

Please add a patch before this one that sets timesync in all three idpf
receive functions wherever RTE_MBUF_F_RX_IEEE1588_TMST is set. Do not
copy the ice code as is; the idpf queue_id is not the ethdev queue
index:

	rxq->queue_id = vport->chunks_info.rx_start_qid + queue_idx;

Save queue_idx in the queue at setup and use that. The comment here
should then list idpf too.

Info: pre-existing, not from this patch

- ice sets RTE_MBUF_F_RX_IEEE1588_TMST only in ice_rx_scan_hw_ring().
  ice_recv_pkts() and ice_recv_scattered_pkts() set timesync and
  RTE_MBUF_F_RX_IEEE1588_PTP but not TMST, so ieee1588 mode rejects
  every PTP packet on those paths.

- The rte_eth_timesync_read_rx_timestamp() documentation describes
  flags only as the i40e register index. It should say to pass
  mbuf->timesync, since ice, igc and idpf take a queue id.

Review-Result: WARNING
