Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D722606A323
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgkDIVWh
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0A072402C0;
	Thu, 17 Dec 2026 13:39:54 +0100 (CET)
Received: from mail-qk1-x72b.google.com (mail-qk1-x72b.google.com
 [IPv6:2607:f8b0:4864:20::72b])
 by mails.dpdk.org (Postfix) with ESMTPS id BAC15402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:39:52 +0100 (CET)
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-94c3441515fso79182085a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797511191; x=1798115991; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kM7dva5XuVau9tZ9MLZZzii+ucfPUGsfRjoQwS/LshY=;
 b=LgkDIVWh0iN/4nUTE4uRCsIAYdMmq36MAdqTRpcr9L+Y0Cfu+MrJYD7iZ4FzE5V3p+
 4wLeiIqJdYSnY9uEpwdvNr+eeadH78ndlbeeEFyXUd1nOBoUnH7K9j1XhdNyWqmhaJ6u
 Q4gO4jclvfIF2fkYCGTYfk0MR493rgVmWSLg6nV84dh8MyuorjDiqpdMdLtDl5dUiVel
 aCDlJhkdu8hz1/6jYScZsucctOgntWtW+3dTP3l4K+1krXFjukhV0HRvahe9O5yXclI5
 VImhJpwaVKBb+kU/0Vkh2LraptupgNLPbZz/ebc5Gdrutfq4vzsZTvenk6IpK+yi0bhY
 O1kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511191; x=1798115991;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kM7dva5XuVau9tZ9MLZZzii+ucfPUGsfRjoQwS/LshY=;
 b=xU2/ZyHNdnEIb7IAwA5AEwo9fvNEQqUYQFR4KXAb2BiJIm++6XmLS//p2okf+Zb/hV
 SVUbfGLkigkAdiOaMHeXri/kFbYXh63ZciXvJxJI84KVqhEtMD1BLAyRPUjVvD83Qsw3
 wfBpzJd4rCaKydmk9feACnxBtaFJd4Q7ztWmWqhbL07hkjXG40uxsL0xSRwuzKRtkyRH
 4auU2G8+ZILkNzqktVHG9ok5Mp6i7wvNS6habcNAghutyLoLht0dynifnFV1ZsaqQ+4E
 7hBihDpfyxYS+jo2kZMH2ROaHPh4qO30WIuNU0cYAdok4uwOjgAXyiKZi96xivds0kl0
 k5Wg==
X-Gm-Message-State: AB4q+uGifIoYcd0SozF8wCnhpVyiWgFnGqGJ9mU8OsIjoGdAhCPkLwHb
 OXH1RSZXupyfKuPXcWeRTSGPbubAK5SpLWq9TNSihN+8OCpDtwhRiB1n
X-Gm-Gg: AZFdTZfZLKJ3O4Sgh6ItSFE1jWmZW5aeytaI5+IGI6dqfQaR8D8XruVrsVaVVz/YUdl
 WwWGfnv4t3Vc3CHCVBfzUfmSFmddUIaUIyWBLcMx/wVWwttmyqlWJZJkH6t473a1Gsq08DCqYFk
 1yX51Z8iWkAXEySZuHC9OOxLSbbBwDhrrBLKcW2rEOzMJ49pY9hg9OXR0XNYhqAwZteYCjdtO+Q
 bjqOcgPvJwoKXDwhNIxRhMSSRv8Sa2ENHtTAY99NpfXZS36njhI8xG4ovh5HF9+AtVi2mqa/Iup
 jmGuFSQ963ufiDeNXeXUPp+mbYUxOTQem7I1tQH9avr+tmvmaXQMLbaYVJ5zsLQxtj7GaIX4Xba
 F1bmN3COCJzUPLleLcbc3/g1FR2BjA9Jf+DpSEyOgzZnFuyKe+zhTC+2rkWbHv9vTjmLD+CcgZf
 JSUAahntCaW/DXy0M+oVt94cVfNqv1brAHyUxWEBVlEN7i3cs/nxieu8qO+LKYcjfBa3kSCfY8u
 XrgYpSB/kHEGJxe14ywV7WSpQ+s87A7DYOdJlKN/GV4ClAkN3ofq7/P13ZB+c7bbg5Dlbsd+9VQ
 SKmE259kawgm3cXiBksTVYEct+opE3B0GKpvF7jSSTKKYAQRHfURvehWaqeor4BP9dRHqEmWolD
 LkjgCzjD0nAWPvi1t9QliOFkVW6wa3sp2zS3RkptGbNdybpaYTDQIvfjKFBQ3RtG+fexlKFJ7LY
 WAEpJI3Q==
X-Received: by 2002:a05:620a:460b:b0:94c:96cb:96fd with SMTP id
 af79cd13be357-94e6d15aa42mr616881785a.16.1797511191404; 
 Thu, 17 Dec 2026 04:39:51 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581b1bdsm43295776d6.25.2026.12.17.04.39.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:39:51 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Vincent Jardin <vjardin@free.fr>
Subject: Re: [PATCH 48/60] drivers: allow DPAA2 Rx interrupt registration
 before arming
Date: Thu, 17 Dec 2026 13:39:48 +0100
Message-ID: <20261217123948.1026460-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-49-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-49-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Prashant Gupta wrote:
> Rx interrupt fds are wired only when queues are armed, leaving an
> unbound fd if registration precedes interrupt enable.
>
> Create registration eventfds at queue setup and replace them on arm
> with queue-owned duplicates of the worker's DPIO eventfd. Preserve
> epoll settings and per-lcore portal sharing while isolating fd
> registrations across queues and ports.

I know the goal is not to impose an order on the application. But the
order is two calls to swap: enable first, then register.

I also wanted to mention my l3fwd-power series, which addresses the
application-side eventfd registration ordering issue, in patch 3/6:

[PATCH v2 0/6] examples/l3fwd-power: fix Rx interrupt mode for shared
FD PMDs
https://mails.dpdk.org/archives/dev/2026-September/345474.html

The application has to be adapted anyway: the enable still returns
-EAGAIN in this series, and l3fwd-power does not check it today. Patch
2/6 of the same series fixes that.

Solving the order in the PMD costs resources instead. The per-queue
mode of 54/60 takes one DPIO per Rx queue, and the DPIOs are limited:
12 workers and 5 ports of 12 Rx queues need 73 of them, and I can
create only 65 on our LX2160A board (I do not know if it is a hardware
limit).

With the application registering after the first enable, the PMD does
not need the eventfd created at queue setup, and it has nothing to
replace at the first enable. So it does not need this:

> --- a/drivers/net/dpaa2/dpaa2_ethdev.c
> +++ b/drivers/net/dpaa2/dpaa2_ethdev.c
> +		ret = rte_intr_rx_ctl(intr, epfd, RTE_INTR_EVENT_DEL, old_vec, NULL);
[...]
> +		ret = rte_intr_rx_ctl(intr, epfd, RTE_INTR_EVENT_ADD, vec, data);

Here rx_queue_intr_enable() deletes and adds the registration of the
application in its epoll instance, from the status, epfd and data of
the rte_epoll_event. That state belongs to EAL and to the application,
not to the PMD.

The PMD does not need its own dup of the DPIO fd either, with Vincent's
EAL series:

[PATCH 0/2] interrupts: fix Rx interrupt of a queue that moves to
another thread
https://mails.dpdk.org/archives/dev/2026-December/353289.html

"[PATCH 2/2] interrupts: keep the vectors that share an FD" gives each
queue of a shared fd its own epoll entry. "[PATCH 1/2] interrupts:
report a vector in another epoll instance" handles a queue that moves
to another thread.

Could you drop this patch, and review and test the two series on
dpaa2 instead?

Maxime Leroy
