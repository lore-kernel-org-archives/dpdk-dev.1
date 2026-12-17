Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A564606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 04:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02okeqSE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4AF36402BF;
	Thu, 17 Dec 2026 05:38:12 +0100 (CET)
Received: from mail-qv1-xf31.google.com (mail-qv1-xf31.google.com
 [IPv6:2607:f8b0:4864:20::f31])
 by mails.dpdk.org (Postfix) with ESMTPS id D0826402A4
 for <dev@dpdk.org>; Thu, 17 Dec 2026 05:38:10 +0100 (CET)
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-923e1902276so1941106d6.1
 for <dev@dpdk.org>; Wed, 16 Dec 2026 20:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797482289; x=1798087089; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pltWUxvUvKKKVCe5ZRbBNSZyl651cF0DdM/MIb92C6Y=;
 b=02okeqSEA9b/OBlZnF8yowiaGpmYQZh1gY1DeMYLcnYafWh7n265ADYkshRGJ04n3m
 tMDxexUwg8YfAFPa7JEftRlfc/HdoYWlR+Ikdp2v5aadkVolLjIbhVbyKKONXIDPrqvY
 pP5/m1q648rpWx7yN7+dzWvSOf8nf29B/dgKVFW81HaCrIkwIeo/rNUJW0GLjYRU9DYj
 uLc+mDg/z5YE7XFo2Bj/EgiTWIMQ2HMsRm076bQ4ygUAdymcdZ8quUzE8CkpaNuLKYBM
 9ml/LUUBuEvmYrjxmW2zvWEEK1zvQmQFt08UHDTUdzf4PLM3wj8bUkRZ+z463m9pZysf
 CQOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482289; x=1798087089;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pltWUxvUvKKKVCe5ZRbBNSZyl651cF0DdM/MIb92C6Y=;
 b=hBQsEFGrijRwwOH8QBE0E8+TngVv1E0Wz+9/tYvme9u91L+v1RXdo9Qw9zAwX+Kipa
 W+DBOXt8uau8vmZJ2swqroI5+fK/gTcetegCKWAC8r84UBa3SXWewN1PFpW9wkGce3DO
 a3vJ09JDOp1k/pM/QY07PWz+AhrrbdtfQ4cu9afdh3ExVNqjr0JNR/n2YJlw6srlnOiI
 Hg9m3J6/1mG7ifS/ru7zZ+mG/j8q5s8EQxBilnhL4VWwM6rPg/dAS0njFSzLUJn8k9L7
 JNCF635byFf/VYi3bb8V9j5GWXBrNziatgKvQ+ggmbBIdklkxcEdwQPq0kYFtPMrFPmF
 AI4A==
X-Forwarded-Encrypted: i=1;
 AL+hErHL05ch35G6LWbRp9S+/VFK4IYl4uXyNVAqrgIbZDmBqauhQHWmUfvJ0/VpjoMtYaebetY=@dpdk.org
X-Gm-Message-State: AB4q+uGAwz9DW4c+gwK72c7efRh0F2XQbZcBHNWv6ZCeQ0/UC85HInUB
 bO+2hTcx1HIPeorvrOI2bIZVbxjLo3ADCpfmk6riC1HcpGby49MoC0ub
X-Gm-Gg: AZFdTZcCQ+4rCatbI8MG+fh9t6HxHcd78+uhlIvyBrWwTjq6GDjmCITOURgc7It32od
 rSaTM5DoawWqFT7fJ3Kg8Z34FBZcA1O8zDk+TtQuUoJItBc74x022cQPHV7YoNqn2yG7TIFN+5B
 dZfDk6B7XAhv8CViRU46mpw4FR9PQcVDR0T40POVVPlGbX9Etg9dOUoj5ZxWp3JWRb5NiX5vmV0
 oDVqNjqvgdI7rOzNSdtW0aAAqHmRLz1x9q0t1Se/FFKhbirmSr02SHt3gxm94NtekOMU79/es0D
 7iqUoeLpAqUOvb+D2ZqAn0WRWI8SYBsOO5907CTvT+8V/VgFUO6Ny4P7QkAAdgk+JuV5YDUMZd0
 YLIlKhuwjka9S992wIdM6VT7cQYpBSjJeC1pJ+NIpF/w5WNlhjhfeLOSuCTQ8p+eVaCbHrVPB50
 snTBRw3HICrkWeAlM/R4AAzR1RT9quhFfaVZcdGSUlMUncoHjKsPar48BucJYYtCvGUUuqE2iUv
 nun+2QCX28nSC8Uvx8IJ+0DBpG5i7wbF69OgAbrQC2hGyBTTLKgdmOfy4nwXnSJT20x0lKeYD93
 oLfTf96EVIGG/PwZMl1TxYCmhCugWUZhRT9umPYFZR8hHNcXcLaL/SW/1v8MbHq8YWH047neCUy
 EaS4NT0bcVcSqNNl8/eWBua137XECLyNIUxk08dmj0uvJ4cq/Z85Re/ENM446m5Ls3gYerJcTvu
 LEdQZL8pe5
X-Received: by 2002:ad4:5d65:0:b0:921:d201:96ee with SMTP id
 6a1803df08f44-924535e6309mr12404496d6.52.1797482289389; 
 Wed, 16 Dec 2026 20:38:09 -0800 (PST)
Received: from
 runnervm5g69j.myi1qxj4gkcuhal2k0jtpsjsne.bx.internal.cloudapp.net
 ([172.174.127.144]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581c88bsm35057136d6.26.2026.12.16.20.38.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:38:08 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: bruce.richardson@intel.com
Subject: Re: [PATCH] kernel/freebsd/nic_uio: add write-combining for BAR mmap
Date: Thu, 17 Dec 2026 04:38:07 +0000
Message-ID: <20261217043807.2389-1-2girishkumar@gmail.com>
In-Reply-To: <20261215082247.7e554bf3@phoenix.local>
References: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
 <20261214173624.1fbd36e0@phoenix.local>
 <CANxMjWRjd5sxds=pDgX_wxc9B7LE6oCtC4WudcNiws+KrSv7QA@mail.gmail.com>
 <20261215082247.7e554bf3@phoenix.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 08:22:47 -0800
Stephen Hemminger <stephen@networkplumber.org> wrote:

> What about virtio-pci? ... Is it smart enough to do write-combining?

It doesn't need it. virtio rings are in host memory and notify is a
single doorbell write, so there is nothing to combine. v3 also drops
the igb_uio reference.

> Why not make it WC the default.
> Can't nic_uio be smart enough to do this automatically based on PCI
> registers.

Forcing WC from the kernel isn't safe for every PMD: posted writes
can be reordered, so a doorbell may reach the device before its
descriptor unless the PMD uses explicit barriers. PCI registers can't
tell nic_uio whether a BAR holds push buffers or doorbells; only the
PMD knows. That's why Linux makes WC opt-in via
RTE_PCI_DRV_WC_ACTIVATE.

For v4 I plan to have FreeBSD EAL honor RTE_PCI_DRV_WC_ACTIVATE, with
no user knobs. EAL requests a WC mapping from nic_uio by setting a
flag bit in the mmap offset, defined in a shared header
(NIC_UIO_MAP_WC(bar)), similar to how VFIO encodes the region index
in the offset and Linux exposes resourceN_wc. nic_uio grants it only
on prefetchable memory BARs; an older nic_uio returns EINVAL and EAL
falls back to an uncached mapping. ENA gets WC automatically (568k ->
818k pps at 64B on one core); other PMDs are unchanged.

An alternative is an explicit ioctl (e.g. NIC_UIO_SET_BAR_WC) before
mmap. It reads clearer but adds an ioctl and per-BAR state. I prefer
the offset flag; happy to go with the ioctl if you or Bruce prefer.

v3 will be superseded by v4.

Girish
