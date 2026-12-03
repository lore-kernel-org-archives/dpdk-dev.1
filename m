Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91283606A32D
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 00:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auDCnRhR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4B025402A7;
	Thu,  3 Dec 2026 01:53:06 +0100 (CET)
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com
 [209.85.222.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 4C7684028B
 for <dev@dpdk.org>; Thu,  3 Dec 2026 01:53:04 +0100 (CET)
Received: by mail-ua1-f48.google.com with SMTP id
 a1e0cc1a2514c-99075306daaso6813881241.3
 for <dev@dpdk.org>; Wed, 02 Dec 2026 16:53:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796259183; cv=none;
 d=google.com; s=arc-20260327;
 b=Q/ca9v0rR+G1R20KH+Xj6k1ZLWGZ31kwiQoXxt9mPZHGa5REA2FH4FEScG+EFVabez
 gQp6nsl0BvuWoLvmgIHcopjAlcpXyrZuQzqB5ugMshC7cEIvh8qJxF0drDKgBeIO2Auh
 rkzmUFdjZwAN3S18b6vxOkAGnLSVP2ZAVoyO0G4XRwIxLiqTGdP4Wb/zjj7MWKNU+GjZ
 fYuTi7XK1lgep/Myl82Xv4Upx/FPuwUgqP/q9nCwXwLtPUbFR2hSK7Gp69baUaIDZpGQ
 6tsypZGGtp/TnIWf2IOcZFarq09SFni7K9tVS5x/ggspXRVwhaI+1yfVbgMMcOU5Kmpl
 VvKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=/vdsLlSWtVPpWExhlYz6WzCJmdUEb6Lwd7BJTaODDMo=;
 fh=2WjViije9L75ewcOOVpsLfAZ6FrYuF9HjLaIm6fTOd8=;
 b=QrQ1gZJsmvY7u0Z50uTl6nLjJ82ptb1BO2opZnC0kKfuABq5fbnxO2STVBt3IvsCg+
 dya0kDH1eFdswfiKEKY7Qf/7bl7+08XbD32qIrOxEodGbOejsbe5kgJLxRwaXd+9LZ1N
 yy1Pqdy26TfpmSXYH3ktpvZ00f9eK10p4W2qWiAB28h+gdbMVUbx1K++V3RDMAJVTBGe
 0b1NQ4trPt39Ta7InQMUmQFTYnqGjzOhyoZVf4KfSRCJHNYiP1GJ1gXHlwcydvocCQrQ
 BIwaVo/KUZtbYhX7lthQmC972L0c35KcMLUU1JiaCt43ZYWEL59VQFQ4R0Uwr2ElbSf2
 H9xQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796259183; x=1796863983; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/vdsLlSWtVPpWExhlYz6WzCJmdUEb6Lwd7BJTaODDMo=;
 b=auDCnRhRD3oivZzNnwel/SQ8MVeNfVM1ssOdnXHyec1zP+ges6qGg7pCBh6pR2aHaR
 G497curBMGg7zGSBo5iCLIrm3uhFoGO6JwODhWnzNPts/KuUiu5ZqQXmjgqYD0n3hES+
 0VsMQdjpWrsr4keRjd9KHE+I2JOQHALoDxU8OP9eWAICjTjzBZ9dU4h1Bx1ylFNazZI0
 Anwimf/IEkwfSlQEkVf2wBvhrZLM3GdzeQvZE+WrCNgSu4whxZLiImOvQqSoR1NUGPpy
 9UTWy4IO55KsG42Mn9ATY29fJO4269TP5x3EFxLzo7+XDxJWZtK0RTmbfckuYkGGIls9
 4bxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796259183; x=1796863983;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/vdsLlSWtVPpWExhlYz6WzCJmdUEb6Lwd7BJTaODDMo=;
 b=IxM8Zy/ND+vkLekgqODNguek2oSMGh5pX3L19+uraKQT9oHvZ8+o9oUJeZ5MI8pvf7
 YKrtt3HhH+Ky+4KZh/4zZHzyPjPIWZMtYE/LNEuuSOgH55YkNyOYgnOj+lf3FVqMbQ9+
 XOrm0YsNxSp28MgVUc4H7k5oxXHT6HkR3APIfIaFu5JbkpmIsdWvl3+AxzIDXBCqFD/t
 kwROjhDsEK78pZ6aV7aeiyI/gUJShvu0VYEJIA9NJSCNTWPmVy5uviANznPL2j/nVOSg
 adGcmvUJGJl8/QKmwe4HD7F+w3/vbBv00DsUSo8kzgvUxHJXTmbIZIk+4Ikry4OowomN
 Ob9A==
X-Gm-Message-State: APuU4Z8c/KfcZj0izOLUK4LNzQIZVeY2dRy0rtMWyp22UQLIOuof1tbv
 PxokUNWNENr6K0aEXxaeOAI0c0FqifjLeJuiAiT1v8jM5yL+NlH0h0KJIhHSbyvQjvP5/IqCZEK
 6HU+JWxbxncpNQd2Uz7v6Zs6nGBvp53g=
X-Gm-Gg: AZFdTZeC4uU/IE0laPDhO0JyQEGxKCLcz+fU67/YIA1fA2Bvu3TqAGJewYOIVTMDtXw
 O70NYv4xfQ8pEeKh3Lzv5ybWzcre5rJ9mXsGgWHPi5kXynTneYsRFfB1lOd4zfM9RmmhCVA7R5e
 zXbNVq6erBvdCf7OTACxONlGw4s7s/4f8N9V29Z1HIVcHgg+BCWCpqUl/XY0AvJ5DgO6mE9fAR8
 US92jmpScvfolwHueqNQjViNoRJhD9hvvnlRo8vaTcHuo0+u54h6XALVzg1DWUWsjZrvxvBdu5I
 ZRIzVYceoNcNpPOOn6AK5LjGY3O55SzZxgSyS4ldNTYvsDVOYpZ2A7c46+C+IDtao+Unhs/Q1ai
 Z7PWJIloBSkUImWJw0Tp+9EUop7DaAv5jkkm08LKUvOXI5NEJ3tMoGUWf9GtPoFQkETmMZsmmhw
 oLYH5TbeJ/9VwOJR1tPyu/p6o63YtDgLmEYynAIvobdlgqYxLxulDTJ88t
X-Received: by 2002:a67:ea4c:0:b0:7cc:80ba:5e5c with SMTP id
 ada2fe7eead31-7d7393ff5acmr23961423137.6.1796259182162; Wed, 02 Dec 2026
 16:53:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201223626.97745-1-scott.k.mitch1@gmail.com>
 <20261202185420.17858-1-scott.k.mitch1@gmail.com>
 <20261202160001.72ed20ac@phoenix.local>
In-Reply-To: <20261202160001.72ed20ac@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Wed, 2 Dec 2026 16:52:51 -0800
X-Gm-Features: Aa3M54rrIpzONkwLeb9tvRCAdWAybkRo4kQSmCGTS0KEjNhq64aLBWBO_-8ye-I
Message-ID: <CAFn2buB43urHqRjJQRtmmeEnCQ=stMQZGqqh=CVqQp-eWPdQmA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] net/af_packet: add io_uring Tx acceleration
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the feedback Stephen. I've addressed most of the comments
in v4, except:

- io_uring_unregister_files() before io_uring_queue_exit() is kept.
Ring exit runs asynchronously in the kernel, so without it the
af_packet sockets outlive close and their PACKET_FANOUT group blocks
the next port on the same interface. The create/destroy test hit this.
- tx_io_uring_sq_size stays a devarg (default unchanged). The SQ size
bounds how many kicks can be outstanding before falling back to
sendto(), so it is a useful knob at high burst rates.
- The fd leak test sets RLIMIT_NOFILE a small margin above the open
fds instead of comparing fd numbers, so a leak makes probe fail within
the loop.
- The subjects keep "io_uring" to match the docs and devargs, so
check-git-log warns about the underscore.
