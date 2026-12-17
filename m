Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D222E606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0e10lDE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7A211402C0;
	Thu, 17 Dec 2026 13:48:36 +0100 (CET)
Received: from mail-qv1-xf2e.google.com (mail-qv1-xf2e.google.com
 [IPv6:2607:f8b0:4864:20::f2e])
 by mails.dpdk.org (Postfix) with ESMTPS id 0AEB9402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:48:35 +0100 (CET)
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-9243f3dfa76so4898156d6.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797511714; x=1798116514; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9+zNvlLa4RobOawunQEVPiej5LPUe5zAER89vk+FITE=;
 b=B0e10lDECeUePSSz8S7ZU/Kp7AXrvo9N84s690H/fhpy3zX80/+7hPR74/2EcdGJQh
 +jfJbT3utWJk3RhjBbLN33hYlcRhTLsQ1zZuFvtqa5n7zoSg9qj+Nfnq4ztC3bYpKhk7
 tcHFwzpspSvbm969JCJJfhHjxMiqEbJoLOSIqwFftn2pRTFUFHLsbpc2NFgwiVCmPQGS
 PS6pd+ML/v2UPMWnHRABGfZmeq0xqrXc/fBWHkdzQzOSgDOjgHf5ZNsw/4bNeqYKKfCm
 Hwbf1DKOGN3biISktLP5gk/torqkYM/xpdADWMCdN4r8d12nmXUdNH5iSaSwk0M+zCsP
 2AWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511714; x=1798116514;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9+zNvlLa4RobOawunQEVPiej5LPUe5zAER89vk+FITE=;
 b=s1urVY8W9VzTQFlZ5QnyqEXq39l6X8dXaOFCB0xIGD8IgxiMUFQuWDNG7ke1YIQKEW
 64qfsevzBGnXOiYrNTJeczoKmnVcqpqeTdxy7eyeSa/LW/kfIqm9ovpslUBlGbZcEOyF
 /s2Mj46/UCHsxcqeyVS6Qkywkgortyv0G7xGOaLaZH74UI0oOfBtSXlI44ROm8f15j9M
 E9T+8b/SiWWOBoz4b+Q4cNgXCF1fv104uLqWMn7s2lddkq5QKIUviDaY98YcQCb2HoyR
 lmO+T4jWDc8GunS9yUAMRJsnJNF0fqOeCktIfjOW5C/fHeh+r13XMAEwz4w1iN7QTxPS
 QV0A==
X-Gm-Message-State: AB4q+uE9ILtrZ7kjfyFQyKeAwiefbFqtKlAIMncLdo/q5z0aXOm/0F6N
 WALdEJDSNhxMvJq+oHADsbVmptAOZSEOguLviF80FR2jhYQ61G7cevoM
X-Gm-Gg: AZFdTZda2Eje3EMzf4UDaFtFGcDe2cFAaA6azlBF0NL02YGpfQmGVIK4y6TzhHze4vT
 FB8+tRE9xbTxPbE3V75OyiwbwU+FX3N+XbkcCdaE/Ew5yBPZ5kaNN3At3NO8MUDIgTYRmCwYeCN
 D8JqsLbRfB17XD13k/pgwFfI8dRp0wZ6Qfd8kNUTKUqGwVd3mW/t+aot/1zhZAmmiuL64auB4KS
 4VBc6qdmeklXMxeWXB5MFEHX8rxVhV3j0mRCddXZf4ZRiJk/fpl3Qwx6eXX4AKJxoRtsfIOtI0z
 xGqsIGPj7iWB/h132SRz1tIjzLzlOBr/ez6L/KiGsxidXTp0Ry90PlAWFFfskHmi3YB4ZKnxkRJ
 1zPR5ZMaB8lBaCJDCVA4Kf0I6ib9DB76+p+bC1RbRpNYEEqzqA3cSHuleYmyO3ES+Be1tdogbW/
 UzlDr2nm9JLUeKGs6bA9gDiYRRSC20sRD+5i0o9GANKltHvs8uyWkGiFRtWbUU96DVx9F3QzPyP
 bwlppPz6cFmXnQDNmODbFBe70ciT9JF8g3Y4PlaIF884Akmr4HCSv7ITpL/jMV2PVOQ39KdtWHo
 XHFn6+mKLI6NG0JD1xneSHUtPOTm9QIwBoODHOA+IDYfQXCsLNHn3vUAnzIRBRnhyxuWK8sk/8t
 icLaVkcxeW52U4hacqt1EJ+NyJt6zdg6DA48SKAwLNdgjjLsKfudIUOF237v/tmeofgnsPrXhOK
 dmdasxRg==
X-Received: by 2002:a05:6214:212d:b0:923:c20b:b765 with SMTP id
 6a1803df08f44-924532d04e6mr31225366d6.6.1797511713673; 
 Thu, 17 Dec 2026 04:48:33 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924357d30c0sm43799836d6.12.2026.12.17.04.48.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:48:33 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Vincent Jardin <vjardin@free.fr>
Subject: Re: [PATCH 54/60] drivers: support dedicated DPAA2 DPIOs per Rx queue
Date: Thu, 17 Dec 2026 13:48:31 +0100
Message-ID: <20261217124831.1027492-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-55-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-55-prashant.gupta_3@nxp.com>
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
> Add drv_rx_intr_dpio_mode: 0 retains the default per-lcore mode, while
> 1 selects per-queue portals.

Two modes for the Rx interrupts of one driver, why?

The application now gets a different contract depending on a devarg
that it does not know about:

- DPIO fd of the queue: known at the first enable in per-lcore mode,
at queue setup in per-queue mode.

- A queue moves to another lcore under load: its frames stay in
q_storage[] in per-lcore mode, the new lcore reads them in per-queue
mode.

- dev_stop with a worker asleep: works in per-lcore mode, fails with
-EPERM in per-queue mode.

- nb_pkts of rte_eth_rx_burst() with prefetch: must be the same at
every call in per-lcore mode, because the burst returns what the
previous call asked for. Any value in per-queue mode.

- DPIOs for 12 workers and 5 ports of 12 Rx queues: 25 in per-lcore
mode, 73 in per-queue mode. I can create only 65 on our LX2160A board
(I do not know if it is a hardware limit), before the kernel takes its
own.

An application cannot be written and tested once for dpaa2 anymore.
And the driver has two Rx interrupt paths to maintain.

Please keep one model. The per-lcore one is in 26.07 and costs no
extra DPIO. What the per-queue mode adds for the application is fixed
outside of the PMD, see my reply on 48/60:

- the fd known before the first enable: my l3fwd-power series
registers after the first enable (3/6);
https://mails.dpdk.org/archives/dev/2026-September/345474.html

- one fd per queue: the same series accepts a shared fd (4/6), and
Vincent's EAL series gives each queue its own epoll entry (2/2)
and handles the queue that moves to another thread (1/2).
https://mails.dpdk.org/archives/dev/2026-December/353289.html

The other differences of the list are fixes that the per-lcore mode
needs anyway.

If you keep the per-queue mode, two points on it.

> --- a/drivers/net/dpaa2/dpaa2_rxtx.c
> +++ b/drivers/net/dpaa2/dpaa2_rxtx.c
> +	if (unlikely(dedicated && dpaa2_q->napi.pending)) {
> +		num_rx = dpaa2_dev_rx_consume_pending(dpaa2_q, fds, bufs, nb_pkts,
> +			rx_cb, dq_prefetch);

1. The frames left in q_storage[] of the previous lcore are read only
in per-queue mode. In per-lcore mode, the default, they stay there
when a queue under load moves to another lcore: the new lcore reads
only its own q_storage[]. Please handle both modes.

> --- a/drivers/net/dpaa2/dpaa2_ethdev.c
> +++ b/drivers/net/dpaa2/dpaa2_ethdev.c
> +		if (rxq->napi.lcore != rte_lcore_id()) {
> +			DPAA2_PMD_ERR("rxq flow %u: disarm on polling lcore %u before stop",
> +				rxq->flow_id, rxq->napi.lcore);
> +			return -EPERM;

2. dev_stop fails when a queue is still armed, that is when its worker
sleeps. When the callback fails, rte_eth_dev_stop() has already
installed the dummy bursts, so the port is left started without Rx and
Tx, until the application wakes the worker and calls stop again.

Maxime Leroy
