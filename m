Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA13606A335
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 16:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nn8gCmk7
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5C7B0401D2;
	Mon, 28 Dec 2026 17:22:38 +0100 (CET)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by mails.dpdk.org (Postfix) with ESMTPS id EDD70400E2
 for <dev@dpdk.org>; Mon, 28 Dec 2026 17:22:35 +0100 (CET)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f712c0186cso31578515ad.3
 for <dev@dpdk.org>; Mon, 28 Dec 2026 08:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798474954;
 x=1799079754; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4g3eLwUt4w9y79FTEsMK26hcdO6Fky4nEMY+l7odR3I=;
 b=nn8gCmk7MFRSuvQuuejVINYhYTz1zIpOJI0UDCTbEvHscSnhtUKpE9J8RtDdet79ga
 bNhCTsD01j34uy7Yso0y/N7Xzs/D8MrzcDifjN8Xq+WGPIzv/oeRTB8eXkg6ne64YUDS
 OhzEiQBSxIvOIbFfs3A5TyTctoWtWNkkgaN2PQvJpOTSTwzIidYBo//cIvy5/SOS7Rrk
 PDV9X2t9YLF+SaAmGv2zsODHXk6pZKjDmvjUhbhd0hoZ/9QoRk3/7jFQdz63DBEtrbqn
 rYXKljl/ATfX0OFNFixfHpNQ5fOonPeMeLZZxYBcSHXnkZ0H2lR5MlZeh2HVZccwwU5F
 QDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798474954; x=1799079754;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4g3eLwUt4w9y79FTEsMK26hcdO6Fky4nEMY+l7odR3I=;
 b=WmVW0FZpLD1aGQDANEmVLYmvfgVHhwBksNLOqDWKIMbB33h5KyWhQhbD0HLCrKgXrB
 MTiXahY/CJwqNn/jStMFlw0ujEbJVlyDo8aXvyXXSu7vucA11We1wtaSOrpVYIzxolDh
 9R9Q6vyFhiaYWlyqeyrj/cQP3kTCcyePj3FjoO1hEu7WGLlyxld/L1Aoe9oJO+xBsd4a
 9yJUFnnCzFQSg23XtGs8O1ifoqZFv77jK23GwfK35l+RZhLbeTp+q4ih17EhoH+h1W6R
 kXiIk/hT4kItwNKqitako54ceDx1GWFFolm4lWNIO22r++LBXOF7LNk1idzMuCQ9vcmj
 V1Xg==
X-Gm-Message-State: AB4q+uEJ4z11OtlRmGHO/fnNcpi0nAp3U5dzhIlUG53xvmaaN5FhAZAH
 TTG6kiVfOLDb8sAHo7VGv/X8cjb0/GpC9AlIsGos5xpez3T7YEzz8aKCQzWt9UOrmng=
X-Gm-Gg: AZFdTZcr0zWONq9y7XOMyNmRA7mbulhRA0oLxZWCIBsXCTPrz061VLmDs3P8yH0joE2
 EyqWC/XLKbuzESNxV4GzU7WzT1MA/be95hWY4NhjadcE0hVgbRCiq+VITmpriZ7Z/1s0WMNDEhX
 SFTRXvEil71tSblOfTtIMPJQqxfqZfJfgJ/f5RL56sFeRM8lnz4c7uytKXNgvf6QYoNoJTmWWs0
 sO37HnsaK10Cp/BLbmTlWjgV/QppofvpCPw054EXTudXbWZ7lb3Jq040SBggF0gSDaIUtdesJzb
 uJnyHTMZOOcudhekvUzPy65UHqTfYK2xZBgidLiUez7SNDOrDALzPimjSQSK4fuN5Cg1aZY9FiW
 DgXdmUva6VXHY67jue7M+2mrlpGpQHYnZgNoyt36phN8K5We8VVq4+rRDXh4W80r9Kll3XtUbv/
 IcHR3A7cXuU2RxRYAHao1k5vILIL6IqXErBxqLzd8nGN/CO5IT296+fN7SdcNtk6Ei7Yd/J0Eoq
 IrStitPlI728dY4AaDLvEZApBSheLZB+i30nrdCEaBW60hBcuATNMBO3ZrDYUp1JMDDrS6y+poz
 qoN7hyn1jA7tJB/OxJES/BdtPqWiEWBnRkANsdV1Cih3up+PIx6dXrAK1PcSeDVD52iyrctRH02
 F5FUQEZPNGn8kTd6bsb4Tq3N9+gGZa1lIDIlhcQ==
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id
 d9443c01a7336-2f7722fee26mr178072805ad.50.1798474954257; 
 Mon, 28 Dec 2026 08:22:34 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f756f6f561sm152147415ad.20.2026.12.28.08.22.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 08:22:34 -0800 (PST)
Date: Mon, 28 Dec 2026 08:22:32 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Junlong Wang <wang.junlong1@zte.com.cn>
Cc: dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH v1] net/zxdh: zero mailbox reply buffer
Message-ID: <20261228082232.0b03397b@phoenix.local>
In-Reply-To: <20261228111635.547575-1-wang.junlong1@zte.com.cn>
References: <20261228111635.547575-1-wang.junlong1@zte.com.cn>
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 19:16:35 +0800
Junlong Wang <wang.junlong1@zte.com.cn> wrote:

> zxdh_bar_msg_sync_msg_proc() allocates the reply buffer with rte_malloc()
> and passes it to the registered receive handler, which is expected to
> fill in the reply and set its length. A handler that sets a length
> covering bytes it did not write leaves the stale heap contents of that
> allocation in the reply, and the whole declared length is then copied
> into the BAR channel and read by the peer.
> 
> zxdh_vf_np_stats_update() does exactly that: it fetches each counter
> group into a local struct and byte-swaps the reply in place with
> zxdh_data_hi_to_lo(), but never copies the fetched values into the reply
> body, yet still reports sizeof(struct zxdh_hw_np_stats). On a PF the peer
> is a VF, so a VF asking for its NP statistics gets back whatever was last
> in that part of the PF heap.
> 
> Allocate the buffer zeroed so an incompletely written reply discloses
> nothing. The missing copy in the statistics handler is a separate bug and
> is not addressed here.
> 
> Fixes: 3630ac8bd81f ("net/zxdh: configure interrupt")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Junlong Wang <wang.junlong1@zte.com.cn>
> ---
On Mon, 28 Dec 2026 19:16:35 +0800
Junlong Wang <wang.junlong1@zte.com.cn> wrote:

> A handler that sets a length
> covering bytes it did not write leaves the stale heap contents of that
> allocation in the reply

The code change is OK, but the commit message is wrong in two places
and the real bug is left unfixed.

Warning: rte_malloc() does not normally return stale data

  In a normal build malloc_elem_free() clears memory on free, and
  rte_zmalloc() depends on that; it only does a memset if the element
  is dirty. Dirty elements only exist with --huge-unlink=never.
  With default EAL options the VF already gets zeros, and this patch
  changes nothing. With RTE_MALLOC_DEBUG it can get the 0x6b poison.

  Using rte_zmalloc() is still right, since rte_malloc() does not
  promise zeroed memory. Please describe when the leak can happen
  instead of "whatever was last in that part of the PF heap".

Warning: description of zxdh_vf_np_stats_update() is not accurate

> but never copies the fetched values into the reply body

  The MTU drop and meter drop counters are copied with ZXDH_SET().
  The unicast, multicast and broadcast counters are not, and
  tx_ssvpc_pkts is never set.

Info: fix the statistics handler in the same series (pre-existing)

  After this patch a VF still reports zero for all unicast, multicast
  and broadcast NP counters. That is the bug users see. Please send
  v2 as a series with that fix included. It is the same thing the MTU
  case already does, for each of the six groups:

	ZXDH_SET(hw_np_stats, hw_stats_addr, tx_unicast_pkts,
		 stats_data.n_pkts_dropped);
	ZXDH_SET(hw_np_stats, hw_stats_addr, tx_unicast_bytes,
		 stats_data.n_bytes_dropped);
	zxdh_data_hi_to_lo(tx_unicast_pkts_addr);
	zxdh_data_hi_to_lo(tx_unicast_bytes_addr);

  That patch needs:

  Fixes: 258471636d2e ("net/zxdh: optimize basic statistics")
  Cc: stable@dpdk.org

Info: memory leak in zxdh_bar_irq_recv() (pre-existing)

  For an async message without ack, the function does "return 0"
  after the ack check and skips the rte_free(recved_msg) at exit.
  Every such message leaks the buffer. Falling through to the exit
  label fixes it. Should be a separate patch.

Review-Result: WARNING
