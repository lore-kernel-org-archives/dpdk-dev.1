Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEBD606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSwElOMX
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 28D04402D9;
	Thu, 17 Dec 2026 09:16:33 +0100 (CET)
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com
 [IPv6:2607:f8b0:4864:20::1333])
 by mails.dpdk.org (Postfix) with ESMTPS id 3EEC7402D9
 for <dev@dpdk.org>; Thu, 17 Dec 2026 09:16:32 +0100 (CET)
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38692f62b22so887316eec.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 00:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797495390; x=1798100190; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BnVy17740A2e/WlbiqGn+UQrbx7pBt63BJcGym/88A0=;
 b=HSwElOMX+FqNQOFLEP45N4P25EZnMjD3MCMeI5iE3NQs46623PpNQN/n/s3rMFOkHS
 O/1bhUczbDc81xwnU+LLr9Mwk/kAQzhj+c1Jv1UpGV+S4fd0HJMdQFLcZ9Jz7We9x6FY
 oQY9rjvJi/8Zv19Ir4w+VIIwF5u7ac7mhaX9YVkR+dpvmu51SqllrFDiuKcEVIr27kVN
 LBIBlELDx69lxZTUXDyFT8ZVBWPP/zb6aAo4n6DAnWjJcpWyjhIWzsifUFV/UPoi9F/P
 H5QvtDugaEQcSrnglUSd8OUPNvKsEXcI6CL4R0YRsqmooLwxWzjM9NRML/kUcDt4kvvN
 AjMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797495390; x=1798100190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BnVy17740A2e/WlbiqGn+UQrbx7pBt63BJcGym/88A0=;
 b=XPg211xQ5kwtCSngj++qv4GlfA7U2LRjLzOOTwNlWPl+gpGsSw9Zh0pBqx77/xxKjI
 OHMrTFXewKELIxJuMqyNrSWTo7jJfGnkOdvVeGP3gkpni224H6I3BXHSyuMEUabS9x33
 vghzX3sUhhgpDoTsAiXjclh9bJIwAeUZTu7ThE+7nIv4KL8kR27y+/YehnhUJuPIeLsK
 eTSHczu1KK8XtNIuneS88RzlMmr3daE6ZwIp7+q7vN3E2TNNQPQLh6qbj86U9HVlSbRb
 JChpTbT3Bzul6z3Q4Hmckt8PapLpVkpgngapp6PO8IAMCP0a5mqWICgb3GckmQwgx0Ur
 hywA==
X-Gm-Message-State: AB4q+uF+ZvSGratDhGyWP8WP10o871lq/p+RYwPdTeLc3X450LrjroW1
 TaIm5w5cJy/t8z1Emoe5dIKGOJeXBV6XdLiCnvuiZ2TFjh2m6Z3Y3Nwq
X-Gm-Gg: AZFdTZedRZfeDAwur8MK4xNuzk/ajIF9MSnzFQEctSgWI+Ec/L0Tuz9/uxhQ3LrS6C5
 LwPXXtmX0LPTJUQgim52wkN2WTjzUTMKnn/HIyyCLbx5s2P8IZr8IgyAs4Izonu4h0fv7Wi0mXP
 SRUl/SnNn+TI2GZqaXgqqkDNAbUSzE86DBEoRAYLaaqH1h3JdbZJ/nFEx8YMB3ey4u/4rOH6Qef
 1W/Ki9k9C1VzcQZuIeDY4632+d2QVXRT+DhrHn7T0mfZlpBoJ/GEuklh+nIatBVfgUohvfYZJp6
 4v20SS82QkiNTveM1IvZhE+SAc+PB5tRsP3bhEyqJmYutaQBNnoIpfIzzFoiDcUQQ5J6ufP+cem
 iXdlutiXzH05B+Oyd5BM7IIc6b8Hr4uyVATXHWE7FqpjCBvhHbBfN+EBPfoc5YLdJ73kCTVYHGE
 LrtQa8TtZoPej61kRbj4MFE6pKD3/mkHPIjv8Bx7th03DzoztXILONvEaLkEpfX6LA335TG7oE1
 cAAYMaqhzv4K3PCoyh7ILVzCWB/tXmoOjRP6KZdHw0xsUqslAL1ZLfa09EeQ4M8tZ0SVd5H3tQK
 AcnVM6urF+WgGBTRxFv3SA4wocL6Mytq8BTgXGW939jXbKsqpYUqgZIrQ78X5STV/k5EFr/+gTC
 tAqQox0EjxcPJWT2dGbcRMV6eMsr5GSqIK9zOasYcKO5zissNwlVvgiUdCruDJr6oFPOyqGD532
 aSP0iBazg=
X-Received: by 2002:a05:7300:6d21:b0:386:b089:3520 with SMTP id
 5a478bee46e88-38a725f1a5cmr1275976eec.19.1797495390350; 
 Thu, 17 Dec 2026 00:16:30 -0800 (PST)
Received: from
 runnervm5g69j.x4bj4itynosevhbe4vv11xkrfg.phxx.internal.cloudapp.net
 ([20.172.37.238]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3cf81sm17546629eec.20.2026.12.17.00.16.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:16:30 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: thomas@monjalon.net, bruce.richardson@intel.com, chenbox@nvidia.com,
 nipun.gupta@amd.com, shaibran@amazon.com, evgenys@amazon.com,
 amitbern@amazon.com, atrwajee@amazon.com
Cc: dev@dpdk.org,
	stephen@networkplumber.org
Subject: [PATCH v4 0/2] FreeBSD write-combining for nic_uio BARs
Date: Thu, 17 Dec 2026 08:16:27 +0000
Message-ID: <20261217081629.2442-1-2girishkumar@gmail.com>
In-Reply-To: <20261215032818.2489-1-2girishkumar@gmail.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AWS ENA Low Latency Queues need the LLQ BAR mapped write-combining
(WC). On FreeBSD, nic_uio maps every BAR uncached, so ENA LLQ runs
without WC there.

Following the v3 review, v4 drops the tunables and makes WC a driver
opt-in, as on Linux: the FreeBSD PCI bus requests a WC mapping for
drivers flagged with RTE_PCI_DRV_WC_ACTIVATE by setting a flag bit in
the mmap offset (NIC_UIO_MAP_WC(bar), defined in a new nic_uio.h
shared by the kernel module and the bus driver). nic_uio grants it
only for prefetchable memory BARs; otherwise, or with an older
nic_uio, mmap fails with EINVAL and the bus falls back to an uncached
mapping. ENA gets WC with no configuration; other drivers are
unchanged. A single loader tunable, hw.nic_uio.wc_enable (default 1),
can turn WC mappings off.

With ENA LLQ on one core, testpmd txonly goes from 378k to 818k pps
with 64B packets and from 365k to 711k pps with 1500B packets.

Note: once a BAR has been mapped WC, it stays WC until nic_uio is
unloaded, including for later mappings that did not ask for it,
because the kernel mapping of the BAR is switched as ena(4) does.
Restoring it would need a VM object per BAR and a release hook; I
left that out to keep the change small.

An explicit ioctl before mmap would also work; it reads clearer but
adds an ioctl and per-BAR state, so the offset flag was preferred.

Patch 1 is the kernel side and is harmless alone: existing userspace
never sets the flag. Patch 2 makes the bus use it.

v4:
* replace the hw.nic_uio.wc_activate and wc_bar_mask tunables with a
  per-driver opt-in through RTE_PCI_DRV_WC_ACTIVATE and an mmap offset
  flag, keeping one kill-switch tunable (Stephen Hemminger)
* FreeBSD PCI bus: try WC first and fall back to an uncached mapping,
  like resourceN_wc on Linux
* drop the redundant sc != NULL check in nic_uio_mmap() (CI review)
* docs: no tunable steps for ENA anymore; reword the vfio-pci sentence
  in ena.rst (CI review)
* split into kernel and bus patches

v3: https://patches.dpdk.org/project/dpdk/patch/20261215032818.2489-1-2girishkumar@gmail.com/

Girish Kumar (2):
  kernel/freebsd/nic_uio: add write-combining for BAR mmap
  bus/pci: request write-combining on FreeBSD

 .mailmap                               |   1 +
 doc/guides/freebsd_gsg/build_dpdk.rst  |   6 ++
 doc/guides/nics/ena.rst                |   9 +-
 doc/guides/rel_notes/release_27_03.rst |   8 ++
 drivers/bus/pci/bsd/pci.c              |  53 ++++++++--
 drivers/bus/pci/meson.build            |   2 +-
 kernel/freebsd/nic_uio/nic_uio.c       | 136 +++++++++++++++++++++++--
 kernel/freebsd/nic_uio/nic_uio.h       |  40 ++++++++
 8 files changed, 233 insertions(+), 22 deletions(-)
 create mode 100644 kernel/freebsd/nic_uio/nic_uio.h

-- 
2.47.3

