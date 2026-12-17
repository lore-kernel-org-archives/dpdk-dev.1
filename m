Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7D1606A323
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 18:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B76W9st6
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 31D3D402C4;
	Thu, 17 Dec 2026 19:20:58 +0100 (CET)
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com
 [IPv6:2607:f8b0:4864:20::1035])
 by mails.dpdk.org (Postfix) with ESMTPS id C4B52402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 19:20:56 +0100 (CET)
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b955c296b6so554889a91.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 10:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531655;
 x=1798136455; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RyDCks8f/0eL9wx0/i+66aG+qDvn8cr+j+SdOEOSZq8=;
 b=B76W9st6EACP8TBeGWjFNGbgnm8i+xSKC5Vn5D2M7mZGjpHieVhPYaRfet7mGfCmUo
 veB7mUu7Gsc6PL1yh3H8q4jlI535Vtu3xc5dkzvjSGMBSrosaxCVv9dwgtgnVCKqlNE/
 SV0feFd/xOMnfg7Ziw3u1wU2HXUtxoQiwjvszVH7U/yiJMMpX6HHpmVlbT9U21os53xY
 V9axSgNF+P7Cxnmjhbiej8Rm50kyGIMBtMRxaafgkZ0KO7iuo0TM1yoNsNFMb9EHyhHl
 +OhsimlPKxabUeHIuq0FyL7BJ7LDgwO3KCi3kIoOV5NdR0iu5k8gVLRINY1Yv32kOREC
 uQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797531655; x=1798136455;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RyDCks8f/0eL9wx0/i+66aG+qDvn8cr+j+SdOEOSZq8=;
 b=HpjuddJZJEleK3lrmF8DjiTI1CsMPQ3MZqdIydvuTo33GFBlvITTAx/R18TYv1u4Dl
 ovvK8Tg6/MDX63M/A6MbWOTv71UMsoKH4PNQjvNULese3VtEtF3TTJHDXmPeWwuLnAn7
 skP4Kf9FDAKIaxoSDekxDO/TYh8E3v23NgMLkfWkDL/1pebYtZvcRoKWTqINsvFMbFGg
 f9DhaOAqMSIWu0EdXfTT1/twNi7ePdFsPftoJtGUJWB1SqcpFgx9wnvsi8APx9zCejgc
 +myDZnACHthdT778K/pMNPHYJY09TZadTk/0sfam+epIyasAFpsCTfe+J5NEzpinsNLZ
 tffg==
X-Gm-Message-State: AB4q+uFB7i0uOxlyR1dxNH1x/WrIkso/Y6kU+JtBl+8G6+yKO2euonUZ
 Mg7+HFrgJDIHa6f9bZoSJ4cNNnoQWwzbrwBIFBMU5sqXwkWpy70lTT1vSHCEnZ1peuyhmfchnAQ
 zHtgbX14=
X-Gm-Gg: AZFdTZf+n/t1JF3KsYs2s+P0HXFnofpjXAjrC7XXFwU3A6YqHQYBPDNRgNv7nqG/Yj+
 kvD9LWMBttCpTDKO090NUyIJrycq1fd585mOwS/Y1NTaPYfj8Mq00MjCq4JoP1eQWq7SYFs22Uc
 zQNRk3+FNnSK36rBEsMPNENnMlfuOev3yKY/eZUhUgS2yyoYWjplA4oDoA6M4mAluEz3UaLhi7B
 +GZpa6qcuBRAwVeHiODtggYU3JN45CzsO2ka0rRuSwd15XE4Rc1Bm+c46tBI52wSlJkK68pJBtE
 n91b6pNwijDcm/6qh8qE5EN2AVSHzy+1qtyffIn80H02cKtYlKSqNlbv/RylVBkfEVY3QSRnHip
 BDdgoi97UcMjsG/EW17EshuYDwUYpVzZfmUvGxHN9+PwpRj6WlVa3t8hIaGM/pfIjF5PuRSCqcT
 xYvjhBbIJsEoB9wOF1K1+G6FvXmEDR9oFi1T/qZZHRxwZ0laZ73vQnZfPKT6owF2v8hNw03FfPL
 r0cmnGDZoGXJKHjS6YOt4z2H0w4NJxmO0Rwws2HQdzV5V+coCBIHwOUNWAyflznz6jBwtYIgg0z
 c4YvII+h+OBAi1ZcIhXWnlvpWlG0GpyOJKls/YyZzGDOqVNL0wQqoBpehjNJzlLhq++akYlkjRi
 e6hiuLDityI4AYN5fVQ==
X-Received: by 2002:a17:90b:1fc8:b0:3b9:4c7d:82b9 with SMTP id
 98e67ed59e1d1-3b97000e2ebmr2252531a91.52.1797531654720; 
 Thu, 17 Dec 2026 10:20:54 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934e35153sm17943860a91.1.2026.12.17.10.20.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:20:54 -0800 (PST)
Date: Thu, 17 Dec 2026 10:20:52 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v6 00/11] net/nbl: add Draco support
Message-ID: <20261217102052.06042745@phoenix.local>
In-Reply-To: <20261217081529.2670430-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261217081529.2670430-1-dimon.zhao@nebula-matrix.com>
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

On Thu, 17 Dec 2026 16:15:16 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> This series adds support for Nebulamatrix Draco adapters to the NBL PMD.
> 
> All supported features in this series were tested on physical Leonis and
> Draco adapters. The tests covered PF and VF operation, packet forwarding
> with 1024 descriptors, four-queue RSS, stats and xstats, VLAN offloads,
> MTU through 9000, promiscuous mode, and device information.
> 
> Changes in v6:
> - Rebase on dpdk-next-net for-main with the Leonis mailbox leak fix,
>   mailbox table readback, and Rx startup tail encoding. Use the
>   upstream mailbox write and delay sequence in the shared HW layer.
> - Use the same Tx and Rx doorbell writes for Draco and Leonis, and
>   skip the Tx doorbell when a burst queues no packets.
> - Log ACK payload length mismatches at debug level.
> - Share the SNIC hardware and resource layers between Leonis and Draco,
>   with optional BDF capture and product-specific xstats tables.
> - Drop the unused standalone Draco PF branch from dispatch setup.
>   Draco PFs and VFs send resource management requests to their
>   managing kernel PF.
> - Document compatibility with legacy Leonis GET_VSI_ID handling.
> - Add compile-time size checks for the Draco extension headers and
>   document the sampling interval required by the narrow xstats counters.
> - Wait for the Rx VLAN parse ACK and restore kernel network mode if
>   configuring the Draco Rx extension header, VLAN strip, or queues fails.


Still lots of AI feedback to address.

Review: [PATCH v6 00/11] net/nbl: add Draco support

Applied to the current next-net nbl tree (base blobs match the series).
Every commit builds with -Dwerror=true. PCI IDs are only registered in
08/11, so the earlier patches bisect cleanly.

Series-level
------------

Warning: the commit messages only mention testing on Leonis (08/11).
Nothing says the Draco PF and VF paths were run on Draco hardware:
probe, Tx/Rx, VLAN strip/insert, and xstats across a counter wrap. If
that is in the cover letter, fine. Otherwise add it.

[08/11] net/nbl: support draco Tx and Rx burst

Warning: this patch changes the Leonis datapath too: the Tx doorbell
now carries tail and wrap, Rx refill now rings a doorbell, and the Tx
doorbell is skipped when nothing was sent. Put that in its own patch
ahead of the Draco patches ("net/nbl: publish producer index in
doorbells") so a Leonis regression bisects to it rather than to a
Draco enablement patch. The text explaining that Leonis ignores the
new fields belongs there as well.

Info: nbl_res_txrx_update_rx_ring() (initial Rx doorbell) still
builds the value through hw_ops->update_tail_ptr() with the wrap bit
at bit 15. The refill path uses nbl_res_txrx_notify_value(). The two
give the same value, but use the helper in both places:

  rte_write32(nbl_res_txrx_notify_value(rx_ring->notify_qid,
  				      rx_ring->next_to_use,
  				      rx_ring->avail_used_flags),
  	    rx_ring->notify);

[09/11] net/nbl: support draco stats and xstats

Warning: extending the narrow Draco counters depends on the alarm
plus the driver's private nbl_hw_stats_thread. That breaks in three
ways:

  - The alarm only runs while the port is started. Draco PFs are
    coexistence only, so the kernel still passes traffic while the
    DPDK port is stopped. A stop of more than ~29 s at 100G loses
    whole wraps of the 32-bit packet counters.
  - nbl_dev_hw_stats_start() returns 0 without arming the alarm if
    get_ustore_total_pkt_drop_stats() fails. After that, no sampling
    happens at all.
  - Drivers should not depend on their own threads for correctness.

The managing PF is the kernel driver answering
NBL_CHAN_MSG_GET_ETH_STATS. It already has to extend these counters
for ethtool. Have it return 64-bit totals. That removes the sampler,
the condition variable and the bits table, and leaves Draco on the
same simple baseline-subtract path as Leonis.

Warning: if you do keep PMD-side sampling, simplify the locking. The
sampling flag plus pthread_cond_wait() exists only so the hardware
read can happen outside the mutex. Holding hw_xstats_lock across
get_private_stat_data() is simpler and correct, since the call is a
synchronous ioctl or mailbox round trip on a control path. Also,
hw_xstats_lock and hw_xstats_cond are embedded in net_dev, which is
rte_zmalloc() memory, and are initialized without
PTHREAD_PROCESS_SHARED. Either move this state to the process heap,
as was done for the counter arrays, or set the shared attribute.

[10/11] net/nbl: support draco hardware VLAN offload

Warning: nbl_disp_chan_cfg_rx_vlan_parse_req() maps a positive ack
error to -EIO, but nbl_disp_chan_cfg_rss_hash_req() returns send_msg()
unchanged. In coexistence mode that is msg.ack_err from the kernel,
which can be positive. nbl_dev_port_start() would then return a
positive value to ethdev. Use the same mapping in both:

  	ret = chan_ops->send_msg(NBL_DISP_MGT_TO_CHAN_PRIV(disp_mgt),
  				 &chan_send);
  	return ret > 0 ? -EIO : ret;
