Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA005606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 19:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IKumOMuB
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5FA8540203;
	Thu, 31 Dec 2026 20:16:27 +0100 (CET)
Received: from mail-pg1-x535.google.com (mail-pg1-x535.google.com
 [IPv6:2607:f8b0:4864:20::535])
 by mails.dpdk.org (Postfix) with ESMTPS id 91CC0401F4
 for <dev@dpdk.org>; Thu, 31 Dec 2026 20:16:25 +0100 (CET)
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ce3ef8368d2so4824469a12.0
 for <dev@dpdk.org>; Thu, 31 Dec 2026 11:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798744584;
 x=1799349384; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cFB/8zENCyweD3ncnYLsHVDM0jseFHxGrmpSBa7mb18=;
 b=IKumOMuBMzGiUFbBXMy4P2Mm4ECn0eHvrw5EeR4LTg1d+IelNZHPgpACAwrVpEdi+a
 xKfYO+WgaS6Lp6robFsWFJ58Z6/uG8vGKdZwba8Ax7MrqP9+24SHbVMhtd1wXf4ennbO
 KfRrtYJoNO4+ly3+Pw7moo5TkiIMvCi/US+y4R6Z6IvrnRYbcPgLsWvZSikoUzk9W/Up
 kGmpImMffEUYditbUt2wlfx8J5LH2Arp/tiN6f6I03ere1G35x5A+8Kvcig+pTNj8CWP
 uVcpxQCloUCqP+2uc2akUjoJ8eEpT2eswl4sqsS+mO/GHkI7+lCR2zwQ/1YCKiuHekuu
 nX5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798744584; x=1799349384;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cFB/8zENCyweD3ncnYLsHVDM0jseFHxGrmpSBa7mb18=;
 b=SN25krcOKpo3wpBbl+PZ8cMQzUICrUkYq0cci/9ipVcRsfBcvMHI0jJ2nQMJyQGgJ9
 n4jqKIpc7j+mup02WPTgeR2i07jGScEDKAbYNH6IW4yUSFK7KnjYIqmXI2HhYRTETom7
 XCIJh2gYX5EsPte23PIrb3AlXxV7JYVMvUjFzS7ZZ7B4jzNA/CNRB0/X+MvP5EOhKv4P
 o2emZ1+56QJJrIRtW86ogXeojCTnhhxwbYQQ256ICGdUlyCGHTcOIRyIIKrpP5wLlYrR
 b/Ffe6dTJbU/n6GDzCUia9QU3QK55TK1qc+Uo2ozCP/IaNmcvLG01Ms0cy3UTQbYLsc8
 1WQg==
X-Gm-Message-State: AB4q+uFMDId/yzn52IGIhQySIcuG5xc4GJLQMIkacUWJ15tonaeXht7C
 9kDVQoznIDNwX+NL8l6bKDRgK63e43JJj8Xg1pi05QM+LgYzd0VTXNnAqjCYU2Vajxw=
X-Gm-Gg: AZFdTZdNgCJGPZyZNXpD9qWR9Nv5c19lALXc66685iSbwl46j1rYaXEpLWAK31q0wg6
 52/Ak8h58fX2xpQN7fGFfbP4ZVdnipFlgcB+DWkgwBw5p9yPq0wTcjmTBc+hlEusJ2cX3j5IYYS
 GnuEMHIe2vkv/xxILaQML0IJBfhWxSkg1ENnkx3s28o7uv2ReYffpQdQQ8qQZgvfYYFrQD8XF0d
 4uby3vMqJLcPQ7ONOXfKyhoCu7otxhQQU/sbI9A0qsPsgh4qvs8tBKX4Wd+sZm/en5t7xA/p/7N
 TCl/HVuuMZhTp90kCgb5ppdjNnd5ftRFwlFFKxXwE1yc1v6JVxmWctYEBbm3qOTAladnQfufMhK
 mkckzxiINHendXD1ZEID+ddDR8LTuS6fe1Ar9/qPAVDAXb5ARhFO3uT4wsuA0LVyWSpnFMVI0Ud
 lZt8ISUoynNgxS3CsRjQvKmbsXgggKV6PK72eFRQbj9i7t4r0yhO1Q9ELXG9P5TBIGzNx8R60PT
 0IlYljxN69IwlrS8s1UVwtmOTofabwwgvG2ygC/wNRfTMfGNyJYla0EStsZR7q9OGHVsP/Jt9b4
 dt5wNeJOPSIgWr95UsVzGpshTMmENnhXkudk0bYbLvWAthvDJuOvPG7HLDez0clFvB5N+3JTB85
 wU/WvtYGvUz1ORbFydw==
X-Received: by 2002:a17:90b:2252:b0:3b9:5105:634c with SMTP id
 98e67ed59e1d1-3bbbb6bdd30mr16982847a91.28.1798744583711; 
 Thu, 31 Dec 2026 11:16:23 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb8c08bab0sm34401098a91.3.2026.12.31.11.16.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 11:16:23 -0800 (PST)
Date: Thu, 31 Dec 2026 11:16:21 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Junlong Wang <wang.junlong1@zte.com.cn>
Cc: dev@dpdk.org
Subject: Re: [PATCH v2 0/2] net/zxdh: zero reply buffer and fix NP stats
Message-ID: <20261231111621.4abc6b7d@phoenix.local>
In-Reply-To: <20261230085717.578890-1-wang.junlong1@zte.com.cn>
References: <20261228111635.547575-1-wang.junlong1@zte.com.cn>
 <20261230085717.578890-1-wang.junlong1@zte.com.cn>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 16:57:15 +0800
Junlong Wang <wang.junlong1@zte.com.cn> wrote:

> The v1 patch only changed the mailbox reply allocation. Review noted that
> rte_malloc() normally returns cleared memory, so the v1 commit message
> overstated that case, and that zxdh_vf_np_stats_update() never copies the
> unicast, multicast and broadcast counters into the reply while setting the
> reply length to the full structure.
> 
> v2:
>   - Reword the commit message to state the conditions where rte_malloc()
>     can return non-zero memory, without implying that zeroing the buffer
>     fixes unwritten reply fields. The code comment is updated to match.
>   - Add a patch copying the unicast, multicast and broadcast counters into
>     the NP statistics reply, and clearing stats_data before the TX egress
>     reads.
> 
> The zxdh_bar_irq_recv() leak mentioned in the review was already fixed in
> next-net by commit aca2266747 ("net/zxdh: free receive buffer on the async
> no-ack exit").
> 
> Junlong Wang (2):
>   net/zxdh: zero mailbox reply buffer
>   net/zxdh: fix VF NP statistics reply
> 
>  drivers/net/zxdh/zxdh_msg.c | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
> 

Patch 1 is fine.

Patch 2 has issues found by AI.

On Wed, 30 Dec 2026 16:57:17 +0800
Junlong Wang <wang.junlong1@zte.com.cn> wrote:

> Also clear stats_data before the TX egress reads, like the ingress and
> drop-counter groups already do, so a partial 64-bit read cannot leave
> stale bytes in the second counter of a pair.

Patch 2/2

Error: unicast, multicast and broadcast are read in the wrong mode

  The third argument here is 0, which is ZXDH_STAT_64_MODE:

	ret = zxdh_np_dtb_stats_get(pf_hw->dev_id,
			pf_hw->dev_sd->dtb_sd.queueid,
			0, idx, (uint32_t *)&stats_data);

  That has two effects:

  1. Only 8 bytes are copied, so n_bytes_dropped is always the zero
     from the memset. The new code
	ZXDH_SET(hw_np_stats, hw_stats_addr, tx_unicast_bytes,
		 stats_data.n_bytes_dropped);
     always stores 0. All six byte counters still read zero.

  2. In 64 bit mode the ERAM row is index >> 1. For the unicast egress
     base 0x94C1 that reads row 0x4A60. zxdh_hw_np_stats_pf_reset()
     uses the same index in 128 bit mode, which is row 0x94C1. Read
     and reset do not access the same counter, so the packet counts
     are wrong as well.

  The table bases are 128 bit indexes. They are spaced 0x500 apart
  from 0x8FC1 up to ZXDH_FLOW_STATS_INGRESS_BASE, which is read in
  128 bit mode. Commit 258471636d2e changed the broadcast bases to
  this layout but left the read mode at 0.

  Use 128 bit mode for all six groups, as MTU and meter already do:

	ret = zxdh_np_dtb_stats_get(pf_hw->dev_id,
			pf_hw->dev_sd->dtb_sd.queueid,
			ZXDH_STAT_128_MODE, idx,
			(uint32_t *)&stats_data);

  zxdh_np_stats_get() has the same bug for the PF's own statistics,
  from the same commit. Please fix both in this patch, and drop the
  "partial 64-bit read" text from the commit message.

  The review of v1 missed this.

  Please test with real traffic: compare np_* xstats on PF and VF
  with the number of packets and bytes sent, then check that they go
  to zero after a stats reset. Say in the commit message what was
  tested.

Review-Result: ERROR
