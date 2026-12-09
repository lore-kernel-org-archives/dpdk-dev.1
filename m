Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262F9606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKOi7eBg
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9A8E84026D;
	Wed,  9 Dec 2026 07:31:43 +0100 (CET)
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com
 [209.85.217.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 2A6804021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:31:42 +0100 (CET)
Received: by mail-vs1-f54.google.com with SMTP id
 ada2fe7eead31-7d2bf046d7fso265108137.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:31:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796797901; cv=none;
 d=google.com; s=arc-20260327;
 b=sK3hLpm83GdwLk0pmjBmlWj/m22tPA8Pl11ruAhl/cWd4f/HUvtq+Ez5smnMtm89Xi
 /8kyh8MC8H4vb4+qeS9AmnBIu9DxiZaBnYNAAZ4c+Pg9QkPvN0OAsB9UG9zsZ3ROrF2A
 1VLA5bArNfv+Z21kl5oRAoveeQIMkZVzInZZQxQP9rezUqXcWKUnQ5CGLwQQZxyhX+JZ
 BxBQ9yaXX4aV1p6kiZDjOvQxcr9mlxZTjbAKExZDN+9sG6MS3Ul2hd37/firBYnS1hTT
 frWRsFUIBDm0crq7K4yIN8IowicCQFP8KogDUZrCE+y3Yb0HqDnJ/gMKcsm622kknUso
 NSYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=L+7shr8nsQhqdqzj7Xd57I66gJhINvkAW8OKqPm6u9s=;
 fh=2WjViije9L75ewcOOVpsLfAZ6FrYuF9HjLaIm6fTOd8=;
 b=EDHh9aaO6y70MLDCquvSqryRnxmIniO3ng6julzo3Y8P3f39O+EEqLP0TY+/IeNpo0
 t/fwGZQRclkGpSOqzYRj5p9haXg1a7M8IjFS/WirOtp/1vBOsVycwapacERL99pA+Sdu
 vErRVsVKSgaiALwgE+oiJo/JFKIDAETx0wQ9M5Kh6TLtlrSCIbmU++b/czfrtNdIPf7y
 dlMIONHVNF4d4pvPNVnTp48qi0tyeOypc1XIj1M+AvXQYNiJK5nGL30KhZlkvZvIEJGF
 WrJFikeejE6WGP/+Xf59DJ2rX9RkgDb2RdyyIkkNf2bjYlE2r2b+WEg5KAqbkbROf4Wv
 KNmw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797901; x=1797402701; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=L+7shr8nsQhqdqzj7Xd57I66gJhINvkAW8OKqPm6u9s=;
 b=mKOi7eBgbSJUOCdcivQeco65wNdm2q9fR0am3YJ57W5ZXDH1LL+rnHKsr+l6Cul2Hb
 EL2QRxoLad6+idwGHR4DQui7f2By5ItZcl6NTzu9TyGXgyoiF2h2NweLRucpJoEi+1gZ
 VsWktGgoMgoAm23eM+imy13GUhLs6ul/MqCdQNoP4M0D8MoztyxI4+aDTF3msaGoe4Di
 gj1tZ/TmmnOYK4Mv/pBhUYBKhG3R969vCZORjlo26castOw3iq8eTIwyziJ8eh/+DmfG
 Ma4z0kvU/uaUTxZwAHlhe4Ab2M8R5FEd1fiYUjOODQDfcnVIkpl7SaRdtZtg5O74d/Bv
 S39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797901; x=1797402701;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=L+7shr8nsQhqdqzj7Xd57I66gJhINvkAW8OKqPm6u9s=;
 b=E75NmZKwbAC4Bkq7r8ZsJkZh5eDMRaVd89SqPlN9/uquRmVkp64m5fAB4+8DPn4BOd
 tNHTQYEP+GPYBlHvzUl7QSCV5839FZCJKQ6IGlbA1H3SP2Yi2KEXr4RqGfNUxbkYAqle
 8XvQpy4j6TYRdv+NDo7fwVIy4+0qEQgIXroBLoXPG6zT/KtkapjsDH/bg5S0jnbj699z
 2UY4uWzsG/YzXjugA91HGgCErftKnzn+hdIyYxwnZpsZ7hb7eqsmau6Jn6Pyocnzh4th
 KBvRmRaPm+2kWCkxZW7f2uzvW2ZrVanWsTDLVduLbU/KsGMWm1CZo9VCUB0pm9Gpiu+R
 680w==
X-Gm-Message-State: AB4q+uEHvA6yUdQQtqr99CVEujGKnK1vMXfXYZepdSJS/36FHMui0xfP
 puqQOc+KX5HGZjEIz6tk7dqjNvIDjgN/bX6mktLxedxTcG773R1i3HaTynN0CFIzXa4yaiIszNg
 m0Xr88Dk4q2zN42fsHcdv488Mb8+2VJo=
X-Gm-Gg: AZFdTZcRKPLt5gZl38NzT5WciVC0GJnhwAE3uJzJe8mqXErxjuzbZjkN8lc2zCL3r49
 ruEbH+jG545ZRWwMnVNFsbyky88kU3WcgubyZcFKxPnBOQPU/ad6OD0nBCqcfEiq2RckXl5kEjp
 tlY4UpEtrYBke1gVQ5quWF8pLZ9W+5PgP//3kIi2HuS6bcvJheT1pPaWLTEJkVEupNl2X9Aljbp
 fQaTap99OJD4vOdqEbrvnrcNS5uB7fsSS5dChhnRjL6eNmjs7diuVdA8QG/r3azJBvh3BkjUdLF
 RVZNbdKHGEPZ6JBMwfNqzvqKDAS94Jl7OlOgeHNYnIkFI8wQd+mzdRkeNLiJP8ZBdPts82e3y+P
 4N5kjKYehelWC9AkImaz/GllMQDmZrTuOry6gKgVJRMZazShxi5gN2JDuc8zNRX5euEUU9vjur/
 XA2CNqraTqxcNBPtzt0jdo3s76
X-Received: by 2002:a05:6102:50ab:b0:7db:38fb:9f38 with SMTP id
 ada2fe7eead31-7db48f3fe26mr738967137.10.1796797900983; Tue, 08 Dec 2026
 22:31:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-9-scott.k.mitch1@gmail.com>
 <20261208103059.4586bda4@phoenix.local>
In-Reply-To: <20261208103059.4586bda4@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Tue, 8 Dec 2026 22:31:29 -0800
X-Gm-Features: Aa3M54oDi0Rc5LzMlUzzx3YqVIszVL467efCZ0HeZaF5vc5TjuXpM4GcVBTeaY4
Message-ID: <CAFn2buDv53ntFOFyKazh=fJJZ5JT+Xj=fMXvhDgW9CpNaLy=Rg@mail.gmail.com>
Subject: Re: [PATCH v11 8/8] net/af_packet: add Tx checksum offload
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com, 
 mb@smartsharesystems.com
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Rather than checksum at DPDK level, it would be better to have the kernel
> or hardware do it.
>
> What is the use case beyond the unit test? An app that checks
> tx_offload_capa already does these checksums itself, so this only
> helps an app that demands the offload at configure time.
>
> If that is the goal, PACKET_VNET_HDR is the right mechanism.
> tpacket_snd() passes the virtio_net_hdr through
> virtio_net_hdr_to_skb(), so NEEDS_CSUM with csum_start/csum_offset
> gives CHECKSUM_PARTIAL and the real NIC does the checksum. It also
> gets TSO, since size_max is not clamped to the MTU when a vnet
> header is configured. csum_start/csum_offset come straight from
> l2_len/l3_len, so it should be less code than this patch.
>
> It is more work: the vnet header sits in every frame, Rx included,
> so frame accounting and the Rx path change too. But it is a real
> offload instead of a fourth open-coded software checksum in
> drivers/net, and it gets Rx checksum flags for free.

Thanks Stephen. Agreed: PACKET_VNET_HDR gives both what I'm after (the
PMD supports the offload, so applications don't need per-driver
fallbacks) and what you're after (the state reaches the kernel, and
the NIC computes the checksum where it can). v12 will drop 8/8 to
unblock 1-7, and I'll rework my internal PACKET_VNET_HDR patch and
send it as a separate series.

There are some trade-offs we can review on that series: af_packet
doesn't let user space use the tunnel-capable virtio header, so tunnel
protocols are still checksummed by the kernel in software, and when
enabled the 10-byte header takes room in every Rx and Tx frame.
