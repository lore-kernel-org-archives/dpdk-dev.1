Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3F1606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9QoD6DG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8E52440E28;
	Mon,  7 Dec 2026 18:10:13 +0100 (CET)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com
 [209.85.222.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 6FA14402DB
 for <dev@dpdk.org>; Mon,  7 Dec 2026 18:10:11 +0100 (CET)
Received: by mail-ua1-f52.google.com with SMTP id
 a1e0cc1a2514c-99e0b1ee864so1440540241.1
 for <dev@dpdk.org>; Mon, 07 Dec 2026 09:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663410; cv=none;
 d=google.com; s=arc-20260327;
 b=gJmEGc2iPVyOXSLApJkZTSbG1eeSEAv0bklkbbq8d6eiuLhLI1igr8Aslg70xwuwsm
 ZMt20Ln2i58oDyBWlFXxJvAegeFs+x/vtoyM8vInnIb5WvG07XKjaCl+tTJ1Vjmd7B88
 AA5dZ0L0Vp1kWJWfDa1fmkD/3//LgsaC8D5UUJhXSb9btoqKgufub3Gu12SYOYBQJHZA
 X4qk0R9Pj4jQT5Q6lrKroA15mVRWNrOkRRUTjp7L2IAPQbakNemIsLaaA+V5dszq1oxX
 J6SgAeesyD84nPG/EtEvfGuU3sBsf8zPBahB9K+KtLkfrtCJq0vKS0/bHRhSOuLSeIHt
 qBqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=yF7VLMTaHdI1YuY6oJoVLxvdvGLSTarf4DId4KfSyLw=;
 fh=2WjViije9L75ewcOOVpsLfAZ6FrYuF9HjLaIm6fTOd8=;
 b=hxeqhdQZmU253lc2szBDGY6uzCj7rh9OrWVx+2aEBtBGOM+Fnf9WeAICp48wX6EpAn
 xQrSQAZetPmKJOsF8av7lAOrUdlnv5tqyGvgndZp9cUpkuGdQxVTmyMsez7qaKDshiZm
 X862cJygCAuED8fjbo8iUthLsszCDMLeADh9rjcCsCcG8667DXS9aIu9wCSjEf5xaPNv
 oZSNdBM2imnv+Q10KpI7VxgVYPCC0wLVIxaxGfPRL7s/bFTBm6rMLsWeI3wIRUagiYKv
 7OjgY4w7DEz+RL0tO7Si8TKye5Unm+GcDpJqpmRTeTj9f7fFLIU5uLM8dNX46wiYhnan
 WvdA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663410; x=1797268210; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yF7VLMTaHdI1YuY6oJoVLxvdvGLSTarf4DId4KfSyLw=;
 b=Y9QoD6DGZzG6OGlZwQrX5Ca5lUMDg7yM27l1loeEJW3jja1kHDpC4NXBJJzGeEjzSQ
 Gz2lB681pzNzBrdWblH8ge/A7GL173R1WlG1WEBdJlP2KCy7deNgHVM6yAmQKVVSHX/P
 BaDhQ7o4fraZ5EkJeO3iuPP/Lr11zdp+zgsvkeEVTqXfzNIH2xBHcn5ljA02jNCKNDhb
 rVp9BbNElyory8F2eURIJ/eOxp9PfAMmccnNphlpadzCT7NEuLxOc7FR7ZwyZC+wsJf/
 +jxg8vTHiLd3YHBFUpMzI/u1baU1q83MEIjblf7M8cqSZ9S/v1PPmZ2ubT7igaYdBVMf
 q3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663410; x=1797268210;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yF7VLMTaHdI1YuY6oJoVLxvdvGLSTarf4DId4KfSyLw=;
 b=JjQjTIdXF4dt5w3t+h9wmj7QEq2zMwzKQytowJhTrwF3IruA2t3C/Fzc1RNG0uihNT
 8r1xXq9qC2wHWPYnxy05y4vHbZKLK9GdVJnNnvr4Vg47wzvWMo88v0bVx8H6gUkGo6FA
 D6kZ5Phx02Mn0Gc3QwvgkRISQKf2QhBgwF6/sOMhckeSnAZ2M7clSrfLvj6xbVxXzX17
 kjPMvnyggEUIu4IdWgbn3lITMj3i8xfNFhMZKz+A5gvJ1q0za/Jjpmjr+dY4Qj9az8wz
 JfRTAuf8n7LDtBYQqVOzuIdnPo0Utlur+OomqMVxB7LfOtWxFUKe6KwfaCQH5i7kWX0q
 aNxw==
X-Gm-Message-State: AB4q+uHF1gPUWvmBRsEwiI3+W2aWZnVWAK1sX3/MWpCKrzXap9KSOkqX
 mP+nXQzgy0ibP0PaP5/xZSvLxmE0twlM77wApC1SpgLhQ/oaoG1Nd/IUdMnhK7ASS+ScgZg+gO3
 ljh278w4Y1VVEWhe9tHYcAW7bQ7I9dB0=
X-Gm-Gg: AZFdTZdhNYG8Oy15HuejcHmsDttrX4eoevQuttE/rku+aVGfCOwuC/h+8Q/7V9IXN22
 rlaSuB75SYkTAsogbgOCPxaKPDNZMiQHPUkivT5RIsiBTkQCJzW5+HN6T5iHLCgJDPhewZpibyi
 c1XGSwbEWNrfM2pYijpFJnKLh8EuJKIQPkc/HsdHVH0eASKzihO0KG8adaYZIICjSKkcdsBoXrm
 JBfbbgNm26dRghr/8wDJrWJmWu6Es0ncOsA4GOjLa4wR7mnGPl1CC2DiE9zPFzutQll/NlNtwGO
 mlrHt9bmBIXIVifOJ0W/IYTgFt0LLUdBW56bJEngdoayDu6AzXj7K8+VDK/Jj+MfRl9FSLiXQ4/
 2iA+Y21looglJCx4R1eGxUNYVtXR1Z5pXKj29RpY4XZE/krV00bo4FtCEpccuz9BV24vP4JdEue
 1hhopz1O5P8VhyrpAkyNbEGsDiGtzJGGB5eRb+kw9VZUQ=
X-Received: by 2002:a67:e706:0:b0:7c3:2b19:6267 with SMTP id
 ada2fe7eead31-7daec88428cmr9678809137.32.1796663409998; Mon, 07 Dec 2026
 09:10:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174302.1418-1-scott.k.mitch1@gmail.com>
 <20261204160714.25381-1-scott.k.mitch1@gmail.com>
 <20261204160714.25381-3-scott.k.mitch1@gmail.com>
 <20261204122221.2d56d9d6@phoenix.local>
In-Reply-To: <20261204122221.2d56d9d6@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Mon, 7 Dec 2026 09:09:57 -0800
X-Gm-Features: Aa3M54oqZ_7f_5cZdXB5PoVaf-wiVZbzeLCFvzmywKumN04d2ts-1KzB8tv9FmY
Message-ID: <CAFn2buD4SOYZN6BLCcQ1-ccRZTYt+_BmYNvQ_+uKZKmr3ZcJwQ@mail.gmail.com>
Subject: Re: [PATCH v5 2/3] net/af_packet: add io_uring Tx acceleration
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

> No, still to many nerd knobs.
>
> Io_uring should just be used if available and work with existing core/queue infrastructure.
> Introducing more driver special snowflake parameters creates application issues,
> and future technical debt.

Exploring options to reduce devargs makes sense. There are trade-offs
that aren't obvious; can you help me reason through this to pick a
good approach? Here is my reasoning, followed by a proposal:

1. io_uring with SQPOLL costs up to a CPU per SQPOLL thread (outside
the lcores) while Tx is active, in exchange for throughput. Not all
use cases need this additional throughput or have the extra CPU to
spare, so I think it should stay opt-in.
2. When someone opts into the extra CPU, I don't know of a way to
reliably infer:
  - where the thread may run: EAL only knows its lcores' CPUs.
Applications that manage their own threads, or register non-EAL
threads, use CPUs EAL can't see, so any default placement could land
on top of them;
  - how many threads are needed: one is a good default for many
workloads but not for heavy throughput, and the driver has no load
information at probe.

Proposed configuration:
- tx_io_uring_enabled=1 alone is a complete configuration: one
unpinned SQPOLL thread per port, the least CPU.
- tx_io_uring_threads and tx_io_uring_q_cpu stay as optional with
defaults, for applications that need more throughput or explicit CPU
placement.
- tx_io_uring_sq_thread_idle is dropped; the idle time becomes internal.

Does this work for you?
