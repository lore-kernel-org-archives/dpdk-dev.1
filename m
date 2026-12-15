Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A197606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 01:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tZG9BKyQ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 69030400FE;
	Tue, 15 Dec 2026 02:08:29 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id 5E0B7400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:08:27 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b83df6b9baso63017a91.3
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797296906;
 x=1797901706; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8qx27mwpa2iNKJEI+AVchirlJF8Cu6toxU9TKz79TwU=;
 b=tZG9BKyQOEApUGRpTDO+DEQqF8AvuTaxXIThyALGnJqzLTKyh7UD1utblRCPsrsRmW
 ArY4Qa0IENV+anM1WX3gZsnOP0YatnPVjPB1gtAfQax4+hIYT/rVs5OcmNwBWbUa1B7J
 71VBwWaFFz+6OoSdPRjUlofMOavheVht8Aq604oZFbXTI2lhvdcq9q+svn5xrKeOi5jF
 EDC/8vuwxscaTTg4DOnelyPdu00LBQCkxe5NuJRdAXqBy3gbk3A+9ijsRFrD5j3BqqfB
 o0uNdv98rH2/p2VAVOV5lcOKaZD1DK7/+H53V95K/7Uej2CsgBcxs/AUNLVeLUoa/eVB
 rjPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797296906; x=1797901706;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8qx27mwpa2iNKJEI+AVchirlJF8Cu6toxU9TKz79TwU=;
 b=vZy90CLqUHpl6lZPKvX7TVZdDYKHzSJDdLBLb3zcj6jl6F0sooGD1wWFhlZ2CIj8Jf
 7YATkpnu7tp7705bHH6rnbBuI5egTANV0yM1K727+YIFDfBmhnSsX4FU1DZpmGiQZecq
 zxrGuoiPyJPhkyMF1qKC1XffUvdHThKssMXoIVyZGv/ymJt2rMAcEjv793JwcPLCUS3c
 0yBz3EQY4OBzJw7UOUFktiq+8UZUG3ZPCMUURcLUcLK9ufUaMFn6HdYN8jBQsF0KCh4s
 3mGu1TEtmTo74ys8d1C1mgLZgolU5wrRcucFh0IzaQ4k/e/RnxJg2gjzQhXFYnIXi4Ta
 RN2Q==
X-Gm-Message-State: AB4q+uFyacwE9CQlNKq92NIGFrH0bQGgZUrjlMwAelsXZf8lY2K9hlsh
 W7na2rvSlBrxdqiegQ5/otxDwlrvHD3XorinMpZQQkTrB7dttToSkn/UglFHdX5EB5Q=
X-Gm-Gg: AZFdTZdAcgzlq1OcCAZMXfe+UGy/PmJ70O4Mp1eLp+sdne1+G606vQ6Zw9bpEXEvjJz
 Y3chkeX3vOlGbdv0jb5W5Ei33p6XsQZBFfCMCU9Ynu/mLHwst14vrqk8IopkXXeGorEZvcLrK9S
 iY/yOk7vG1+xwUHgF0dDW/Z+3SLIEHH9qw2MC4ba5WLbIGsyBmtb4J7vHmmUdCeXtZ8U9W6xJWD
 Q/rduU7hdFV316j8GskoBUIKqmL3LH+YA8QsBqdxWGytoTg/NzSkGndAME0/UHNqmYiqKMjB26B
 kZzZurKwhRlz6/fssPl2PCrrbU1VUP7yj4S8/AR+89+7wdT9INOmf+JlNsU6vhaROwZx0rGI98T
 m6Jy8Fl880FLA5h96nNIfhOAfNHEixbe0HytDvigV68Ag5MT+olTJTGiM6cXMo90kn+J46KD7uf
 D+ZH6LSzGsS6ftpvQhhae9IyB1MK09wpTAJxiZClZdnIg4L6ct10qPwbCcAvDOVdRbEcerMP1Nf
 DqNWQafGzuikx6rBfsoefmv1K7P/kZRdhO4bmq9ou69aBGodq18cTjr7OF8ruqHSWEIDFNWwOAU
 2dOv1kHEshdU4UbYaPwcRUFtwdt20lzvHpMlMJrRtZzoUgRIv0ugRSe1aOZ5VbKE2wCR5cI=
X-Received: by 2002:a17:90b:2e0c:b0:3b4:ca86:8bc4 with SMTP id
 98e67ed59e1d1-3b8e9fecc17mr6642342a91.46.1797296905591; 
 Mon, 14 Dec 2026 17:08:25 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm244895a91.3.2026.12.14.17.08.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:08:25 -0800 (PST)
Date: Mon, 14 Dec 2026 17:08:23 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Cc: dev@dpdk.org, longli@microsoft.com, weh@microsoft.com, stable@dpdk.org
Subject: Re: [PATCH] net/mana: fix null dereference on VF removal
Message-ID: <20261214170823.55a304ec@phoenix.local>
In-Reply-To: <20261214055653.33015-1-amiyaranjan.mohakud@gmail.com>
References: <20261214055653.33015-1-amiyaranjan.mohakud@gmail.com>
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

On Mon, 14 Dec 2026 11:26:53 +0530
Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com> wrote:

> When a MANA PCI device is removed (e.g. VF hotplug via net_netvsc),
> mana_pci_remove() frees the shared memzone and sets mana_shared_data
> to NULL. If a delayed callback such as hn_remove_delayed() fires
> after this point and calls rte_eth_dev_stop() -> mana_dev_stop() ->
> mana_mp_req_on_rxtx(), the function dereferences the now-NULL
> mana_shared_data pointer at the secondary_cnt check, causing a
> segfault.
> 
> Add a NULL guard on mana_shared_data before accessing secondary_cnt.
> 
> Fixes: 57aa3ec91ecf ("net/mana: fix multi-process tracking")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
> ---

TLDR; yes this is real bug but fix is wrong.

AI analysis

Subject: Re: [PATCH] net/mana: fix null dereference on VF removal

Warning

The NULL check hides the symptom; the bug is that mana_pci_remove()
never tears down its ports.

mana_pci_probe_mac() names ports "%s_port%d" (mana.c:2180), but
mana_pci_remove() ends with rte_eth_dev_pci_generic_remove(), which
looks up rte_eth_dev_allocated(pci_dev->device.name). That name never
matches a mana port, so generic_remove returns 0 without calling
mana_dev_uninit() or releasing anything.

When the PCI remove runs first (EAL hotplug / rte_dev_remove() before
the netvsc alarm fires), the result is: memzone freed,
mana_shared_data NULL, and every mana port still valid, possibly
started, with its queues, MRs, interrupt handler and ib_ctx still
in place. hn_remove_delayed() then stops a port that should no longer
exist. The netvsc path itself does stop -> close -> rte_dev_remove(),
so it cannot hit this unless the PCI remove ran first; the commit
message should give the actual ordering.

With this patch stop no longer crashes, but the port is still alive
after its device is gone. The reset thread (mana.c:1469, 1719) also
calls mana_mp_req_on_rxtx() and can run in the same window.

Fix the teardown order in mana_pci_remove(): release the ports of
this device before dropping the counters and freeing the memzone.
Something like:

	uint16_t port_id;

	RTE_ETH_FOREACH_DEV_OF(port_id, &pci_dev->device) {
		struct rte_eth_dev *eth_dev = &rte_eth_devices[port_id];

		if (eth_dev->data->dev_started)
			rte_eth_dev_stop(port_id);
		mana_dev_uninit(eth_dev);
		rte_eth_dev_release_port(eth_dev);
	}

	rte_spinlock_lock(&mana_shared_data_lock);
	... existing counter/memzone teardown ...
	rte_spinlock_unlock(&mana_shared_data_lock);

	return 0;

and drop the rte_eth_dev_pci_generic_remove() call. Then
mana_shared_data cannot be NULL while a port exists and the guard
is not needed. Check the return value of mana_dev_uninit() if you
want to report it.

Fixes: should point at the commit that added the per-port naming /
multi-port probe, not only 57aa3ec91ecf, which made the NULL
visible.

Info

As written the guard is a TOCTOU. mana_shared_data is cleared under
mana_shared_data_lock and the memzone is freed on another thread
(the hotplug thread vs. the alarm thread). An unlocked load followed
by a dereference can still use a freed memzone. Another reason to fix
the lifetime and not add the check.
