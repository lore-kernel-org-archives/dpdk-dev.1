Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AAE606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 18:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRvzWutn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A93004028D;
	Tue,  8 Dec 2026 19:31:04 +0100 (CET)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by mails.dpdk.org (Postfix) with ESMTPS id B311F4028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 19:31:03 +0100 (CET)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b413997581so67301a91.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 10:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796754662;
 x=1797359462; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1rtHRczQtvY1ZrnSgAlh+NzQ3BGOaGQsQ9cz1/TOtlY=;
 b=qRvzWutnWnnM6sEtGi/mcfX61rCD3uWutlVEKpJMo1y7uca7xLtqzi/UkUF90hzJlT
 OnRzPPeRShWXZbIUhQtouaDxkxkKaMTiEqJHmS7rGuCLkU0svuMSlGzoQ/xfuhjmHRLV
 lWtdQNVz9NXYYU/6U/TAE2uSBzfRqrkdmDmwN7TpfmiKzdcT1pOcx+oHBLwuCYTlE+/j
 rSSFhPuhws4T3px4Ll1a2IvT/EVI7ftDRvhtt2KwZjcLUO59VRn510y+eFZMvxRBuKXq
 mkaIffXLbG4VslolctlL8eLvimXJ2aSVIYs1tlv7/DMRK0N9TKE6KNFZT14rEQV6XCFm
 vg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754662; x=1797359462;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1rtHRczQtvY1ZrnSgAlh+NzQ3BGOaGQsQ9cz1/TOtlY=;
 b=BxH8kkZVy2v9zxTZ3oTXBJhjX5YmgXbNEWsZX2r0Dr1+OsNigp8yTWNgDvsSl67ChI
 Otf6/M/K2/j6zYQ49YGcZrwDm7cy2d1rDE4icddPlko9wp9E5yEYZGJ4eWFetqvriqHR
 oPrLpHNErlH2MB3yuLJVap1TOxhp6ygwjcPqTYA2nFk/slUutwrwDkCGnjxRtMDV5mL5
 gUCqbIqUDCRCNXMM8+0+u/gvnSAX2L+TIVlXFvcUJBpLmyQIDb5jkjtm0QFSEsfJ8Z2H
 v8/G9i74411DwtSUGrnq1dQ7wRCy8aRemeWmwHFLiakE9T+aDpMWtk+Qh51B+sTLsufB
 hNEA==
X-Gm-Message-State: AB4q+uEGSr9fDVm5WJGcqsMvEIdns6bIhQVRxbjzf9FhY8tGCoUtOQwJ
 88BVrqvtU/oQsQkyQH4mKsx1w2+I4Znn5BJJhClrPYHMdh6Z6lUHkpH+vRNfCp6S4pY=
X-Gm-Gg: AZFdTZdgMRyBLzxecwNEBXkUuSv/HYUiIEQWJMHATGSb2BuQt1e6IzXNJp7Xv2zhl5A
 XfwL0kE7sUziR6ThfHFoCwYWNopg6+LmYle8+JWBZyIaW5+ZAMrUrm6h9ut0ZQR8tznk5wjfbLp
 TU57MYamI6TZsWuDWyma4jyyPg9azDenHvYzSS1bozqEo7+8z5t6I+NzHdEeqqjKrqoIVsiT7sk
 4v++dFo6Cuj/btohF6vbdRcf02YmDPQNRU4cR3ITYr2Qxp9fR1BrOrz08cWDbe4ZJfFrl+h0ZsO
 kYVhXvpwUuvAjv0VZKr/tR1RjBx5hCoPM7wJNBlfBGoqEi4e+mPToOgD4pCkXKFThsB4YLOroFT
 u2O7An2ZoH1kckzmkV5ZG1X0QBhWeq9MDNTWlts0Zo+sqiElhwEUECeZCOwpKtlm8Ya9X54RdRR
 A+BvwMqwLpGrP/SZWqaWDkIM5cSP8KAvm0ttwyvNvv+WcrRBlnUeHRfKjmr36TKzLpa+2+ES30a
 GwVvwMmpnTsXncbEL2bwQFYc4bs/F6lGhvuKUXlPWqN8KBi6mpNzSY047GHg8hUY9PxnL0ro4Dx
 HW1vn30M83o+4ygrVnc+vgRFD7yH1rE2GyVCpInAcd6ncYX4qXBgCtcp6MnCWLKjJ8VZAQ==
X-Received: by 2002:a17:90b:1a8d:b0:3b5:d94a:fdeb with SMTP id
 98e67ed59e1d1-3b86f177c76mr480716a91.6.1796754661896; 
 Tue, 08 Dec 2026 10:31:01 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b870ade415sm286288a91.14.2026.12.08.10.31.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:31:01 -0800 (PST)
Date: Tue, 8 Dec 2026 10:30:59 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v11 8/8] net/af_packet: add Tx checksum offload
Message-ID: <20261208103059.4586bda4@phoenix.local>
In-Reply-To: <20261208082459.27417-9-scott.k.mitch1@gmail.com>
References: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-9-scott.k.mitch1@gmail.com>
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

On Tue,  8 Dec 2026 00:24:59 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> Add software IPv4, UDP and TCP Tx checksum offload. Every packet is
> already copied into its ring frame, so compute the checksums in the
> frame after the copy. The checksum code does not modify the mbuf, so
> shared, indirect and multi-segment mbufs need no special handling.
> 
> IPv6 Hop-by-Hop and Destination Options headers are supported; with a
> Routing header the pseudo-header would need the final destination, which
> lib/net does not handle either. Packets with tunnel offload flags are
> dropped, since their header lengths describe the inner packet.
> 
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> ---

Rather than checksum at DPDK level, it would be better to have the kernel
or hardware do it. 

What is the use case beyond the unit test? An app that checks
tx_offload_capa already does these checksums itself, so this only
helps an app that demands the offload at configure time.

If that is the goal, PACKET_VNET_HDR is the right mechanism.
tpacket_snd() passes the virtio_net_hdr through
virtio_net_hdr_to_skb(), so NEEDS_CSUM with csum_start/csum_offset
gives CHECKSUM_PARTIAL and the real NIC does the checksum. It also
gets TSO, since size_max is not clamped to the MTU when a vnet
header is configured. csum_start/csum_offset come straight from
l2_len/l3_len, so it should be less code than this patch.

It is more work: the vnet header sits in every frame, Rx included,
so frame accounting and the Rx path change too. But it is a real
offload instead of a fourth open-coded software checksum in
drivers/net, and it gets Rx checksum flags for free.
