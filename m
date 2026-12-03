Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BDA606A32F
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 19:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+kLYXFe
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6A9AC402E5;
	Thu,  3 Dec 2026 20:20:37 +0100 (CET)
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com
 [209.85.222.41])
 by mails.dpdk.org (Postfix) with ESMTPS id 1E3C940292
 for <dev@dpdk.org>; Thu,  3 Dec 2026 20:20:36 +0100 (CET)
Received: by mail-ua1-f41.google.com with SMTP id
 a1e0cc1a2514c-990703f817fso16717241.1
 for <dev@dpdk.org>; Thu, 03 Dec 2026 11:20:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325635; cv=none;
 d=google.com; s=arc-20260327;
 b=fuFXHyc/NC7oZz+gPLhrDF6sbNIZ0i5bbA1uhLP5i2beM1bnP93ojmFE5kOR4GmE/h
 jNfgEkRMKob/s/8fFSUPl6IFF0fndw5ZL7bwyxTgb2tp9y03+xsckdCrdIhMqAA5alKa
 A0s7yW0287FGYVHxamUVXkAcDjiOFe6UIR+V6p8hOHeFJF6GcD5G7hH0y6ehyjaXsrO9
 hkuAZ2nm99YBtXEH1O6DEqr/IVKwH6AfLeyaEe4rr7XWTLZDlpPvZupuYPFSNlc2uhJ/
 grxrWjfjeucj484w6LH4HSdBLhPFfGLlQQDupVVoLTbzj+BFaO+7jWxBUS0Tw8nQRUw2
 ikEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=17z/WaGZ5eyvnarFZ3NYO9bjHiVDjIOfA8ZaPFcGJwY=;
 fh=2WjViije9L75ewcOOVpsLfAZ6FrYuF9HjLaIm6fTOd8=;
 b=KPQY4HvV+i2Ttfmk/srcSCKxaz3BLFLeWLT444EUMjf6N2L3+KV+SGHHyuTf8FxFwN
 LJL1Zd3dmN42eOtLFYsUhFOlm/K37Q1UQsNjfi8iSfZHRrvNb/O0Flr1akcdyA7HUJ+K
 qGfjq+vs++JiJXBYg9t2LXveP68QfrrDjcce4LD6qulk6h5iNKPg1jJpykB0Z9v5p/d0
 U7Gs6ihnTN3pnbs3uPaHhQiLDj0fRQEU7DmwADCvkWnEOe3b4QQK+M9IuWQ0mCOa+aKy
 DUHmc+uMTechgHrScbYRjR1C/WW7Ou8yFwRUecsn98/l0GAsogLBB12va/P7dbeZpNjG
 Ajrg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796325635; x=1796930435; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=17z/WaGZ5eyvnarFZ3NYO9bjHiVDjIOfA8ZaPFcGJwY=;
 b=n+kLYXFebHhhiIWSh0gmhsIcAauQth+QU0lPuIwxO5dev0uNgcvkloaOWjeeETLhKT
 5Ly4ljnJkYdE7rHV8fluI7UmdV+DWRaqzcCHr7HpbOrFnBtzcmaSsR4+DlY26N9qrh/8
 HdvzGpk+Sp/rGlptAYSttGwiM+KV/PZ9TSM+XRElmr+QVzNsNoMT18DIF6DCcCSl8go3
 tN38P4mH5epOEUbBhqWcoY8xfrfEXTqf6lSuX3T7BGlj7/eMndQL0WvwToNXbQ6rx0oZ
 shgQ0XO6MUs0FxQLVy0Cd1rGePVVcxcBOYNBt1S7+0TBZdLBU/sUoGscMBdzKfwcrfgk
 /FNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325635; x=1796930435;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=17z/WaGZ5eyvnarFZ3NYO9bjHiVDjIOfA8ZaPFcGJwY=;
 b=NH3NlXnFPYcdSS5GEAZkUcz2TH8KIEsQ5jOnh0lAmcChVEQADco1t9VekUugra2V6n
 zRsIRFK1RbhBOyqsTSFAr8O/6rRRfPDY/hp+LBBNBmyo8NC0CAHMaaMpYQ2tklsbtBAe
 vHU2Wv6+3C/G6zFZsdL6MkMAsPkYMFSmLyQGQU7mnlCxqLtKGiQlBSfZcvakz8U3cBUl
 0YXnjWn5aFsU8pxnHfZ31D1WRJekz3vZfBTXvQiWIqy+UTuGMdYYcJkRuWeM+JCPnba5
 S96iIdVHA0DqldDK0AxxuTPCgZ4IqUyRg+CDIAWaAoL330WGWnP9j51GCbx1L3eZ0z2M
 nbwA==
X-Gm-Message-State: APuU4Z8S4cXy75FpP1pKcSzFsJoGFim35ubJE62aKoqKLwlBZkID1VU/
 Cg2vBz5DdW/g2TNyL/AlWaRwHqyPIqnxuo7OX5nYZLxOhK2k1Pga61zTekptOPktblbfheJBeVO
 ArXFriW5+jCW6HmdjrzRCjnaGbIj07+U=
X-Gm-Gg: AZFdTZcYNqorpDyigzC6pqX3awee64z/F55/Uv825g/WZtFuceYgG9jGDo9+/B+jFgy
 tBJ21uYj1GxN7TwzTOvDIF/WJA7uOn62VCHECVTq0etDNmVchHLHWot1kDg26xn4apI37VA2iYZ
 2uUHViJdQxodCWLwzoR4t/lOGokkbQG89INNxUjP0eXqFfiNS09AxgQ+1dD2bfnZ2+RSqa88nTv
 0lbKE5fLhAbhpwoFEEBKp8S2ad06K4jCCYLrwLWPWlpKTye8L58nkDM91bP2nj91nW7jpv/rpOF
 5fdzVeKUh7YBjprFq3JNhNL6rWD5EJHCWREeuvlLM4ipVxtoxWAiiMNqOgBrYh7Bd5D+aVY2wYy
 ugwGf+MAwF2Nf0sudfn7P2ovu4bbJeqLf/Na43Q34mAZ63FLxCqDN+Kn7BIzUtp7GjQyX9Q0jkq
 WWy034EBKlqkOo9d+p7yDLE2SiGev/3H7bjUe1E5hkZ5Q8vVGuVg==
X-Received: by 2002:a05:6102:f0a:b0:7d0:3eca:a872 with SMTP id
 ada2fe7eead31-7d7395725f1mr31470972137.27.1796325634908; Thu, 03 Dec 2026
 11:20:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202185420.17858-1-scott.k.mitch1@gmail.com>
 <20261203174302.1418-1-scott.k.mitch1@gmail.com>
 <20261203174302.1418-3-scott.k.mitch1@gmail.com>
 <20261203101031.009e68eb@phoenix.local>
In-Reply-To: <20261203101031.009e68eb@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Thu, 3 Dec 2026 11:20:23 -0800
X-Gm-Features: Aa3M54rg8bzmTMDHlT5vKZdyQz9QABdVb0dShyXiGou8en7dbxhtgW-qyrqufFs
Message-ID: <CAFn2buA1S36cmZATpoGpG1b+SopjgW1arLq+6=J5GcdGxM5YtA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] net/af_packet: add io_uring Tx acceleration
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

Thanks Stephen.

Threads and completions: with sendto(), each Tx burst makes a system
call, and the kernel's packet processing (tpacket_snd() and the stack
below it) runs on the lcore that called it (synchronously, in kernel
context on the DPDK application's thread). SQPOLL removes those system
calls and moves that processing to a kernel thread, which brings
af_packet closer to a hardware PMD: there the NIC does the transmit
work outside the lcore and tx_burst picks up the results
asynchronously. The difference from hardware is that the "NIC" here is
a kernel thread that the kernel creates for the ring, outside EAL, so
DPDK can't place it on an lcore. The kernel thread(s) are the benefit,
and also the reason the proposal is to keep the feature opt-in rather
than enable it automatically: the application has to plan for their
extra busy CPU(s).

Configuration: the SQPOLL thread(s) are why some options stay. Only
tx_io_uring_enabled=1 is needed; the rest are tuning with working
defaults:
- tx_io_uring_q_cpu: keep the thread off the lcores' CPUs. With
real-time lcores, an unpinned SQPOLL thread can be starved and Tx
stalls.
- tx_io_uring_threads: cap how many CPUs the threads take, by sharing
them across queues.
- tx_io_uring_sq_thread_idle: trade wakeup latency for idle CPU.

v5 removes tx_io_uring_sq_size and uses a fixed size: a kick only
tells the kernel to scan the ring, so the SQ just has to absorb short
SQPOLL thread stalls.
