Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1D4606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 16:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZBtyIXOE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 08F0840100;
	Mon, 28 Dec 2026 17:15:53 +0100 (CET)
Received: from mail-pj1-x1034.google.com (mail-pj1-x1034.google.com
 [IPv6:2607:f8b0:4864:20::1034])
 by mails.dpdk.org (Postfix) with ESMTPS id 31976400E2
 for <dev@dpdk.org>; Mon, 28 Dec 2026 17:15:51 +0100 (CET)
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3bb88bc379dso2522480a91.3
 for <dev@dpdk.org>; Mon, 28 Dec 2026 08:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798474549;
 x=1799079349; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UXv9AZ77BI/J19FZFbkQmbaxxtF9ljUeQ9DQQcHUuq4=;
 b=ZBtyIXOEWVbSdp0+nHywozCIUaGxcqgo5YPPKv+/c9anHr0NbUmJ9sMH7Ug0u5dlvi
 AFbFXL38nrtSp6m5FwdP1AXJMgco/Ajsp35f005tU1DzJDT+bN7w38OQgmSa96uVt5Cg
 oWa8QkDu3g1RHfCUhtEy8OotGP/e4Y5S6DVtfz3ts6v8ZYBqJTyfkbAk3CkO99WWdLgH
 yXUgXaldsLvWveYfn2lKDqQtxjprVnazbpdI9D4zuIACfiBkhF3h5RJNcLnVU9cD4c1M
 c/qugRMB5OoIO9bjjRFW0P5e4sYRyFLSqg8YNGPjaq3lAppd/GuYIX3r159tAM99FDNf
 I+HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798474549; x=1799079349;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UXv9AZ77BI/J19FZFbkQmbaxxtF9ljUeQ9DQQcHUuq4=;
 b=RYu5/4U/FWWQylLL/L5yceQezDCHry7M6h+yyO+lN0KW/o9WN4pL3Y4rMZXkuG1LVT
 yKqINsXPX6sMkYAsfG74nmCGjcXjKkXVnXUE3I4x52agJPHg41dPvenvH7CTB/o35KTq
 Th7Rrz/iW1xAgCcbnHul2B0KH/46U4i4JyENEpwm4Ty4gWDy7BDW/G0P5yh4s8v42QIC
 4vYwLVgJj42USDvjZEYNFWkaCRWLn1f4+FjfRa/YxrKA1iW4iyiOtfZHa5QAWdjEOb62
 SR7yUNd4Wqtb9nQskv/NWg3lqZo3egnEYhgPJgOFEdMev/jmKuVzHgHuhKlFMHXEX8zm
 rehw==
X-Gm-Message-State: AB4q+uG+myJpPEjWb/Lxx+HHhsxD5Zruxpf2cDORohG5pgPUw+GAXDGv
 Yeptr+2bjjn1rtPP55x2zznFvptbcELpsx08sEngpkCcFh6bLikJQ1x3SZlNbMelFmmyP7hMv/s
 0ybIGNjU=
X-Gm-Gg: AZFdTZdBb35Xo24PBTGPp8r0fTaw53XbXFognOSB6R2xoC4hUVN22ymBjMqal1o3jC6
 loyt2iOrBwqc4kR040PamW1ZLd0tN2NapyqGf29MTNoY+08uETDf5PollggSWfAMCxAdyWQJ09i
 DK1yfE2+lPvNGTniFIw/eKvNTNm+U9AWmIJQIGwMt2HpyWWtVU2nB8ziLHSXjXqgWOF4udJNzAd
 564P5VepH5m1nO0ypAhpB9dZUK9ArVuuKjFaBJ4/sQ6R2jNikf8GaJRYnpFZtKElDyDwe+iLZJ7
 AYgbGa294OquQnN8LItLnPAt80z7peZcNbC15O4celjbUO6IMAIztobndEW0O6dBJR2kBA7ZhAE
 4ngwGtM6HB/HnUn+j3ALhz7Gw2IV+AtjV26+Bel6yrIcfc0ZyQ7JlgP+YgO7amthapyKhp8mRSz
 e5i7m7+I2I3ETUYbbihXAi8LT+jVZ++bOvbm1q2v8C49ODKwxN+eBhnhe1OTKCzLoXof3KqkhsK
 jSc22/sEa0QJOn9vAiLIcBhTA1I51oCHcAea2U2yV2BesxMv22QFsdhh8XFdXAF3ouyhRWL0xPw
 FZ2dVwePLSks8qFYIHziYJeXQKxzdmLHusos8o9Xf7VVEtOxMnQ1LriOQfmHYTBHZWP1xFVMu7F
 xDUNpp1PzsB9Cm/N6JjhO2RPmMiz7P9FVD4pZog==
X-Received: by 2002:a17:90a:d443:b0:3bc:78ba:c891 with SMTP id
 98e67ed59e1d1-3bc78ca215fmr3850916a91.21.1798474549413; 
 Mon, 28 Dec 2026 08:15:49 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623aa64sm20420355b3a.10.2026.12.28.08.15.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 08:15:49 -0800 (PST)
Date: Mon, 28 Dec 2026 08:15:47 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen
 <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v2 1/1] net/nbl: add Draco hardware xstats
Message-ID: <20261228081547.64e2ca43@phoenix.local>
In-Reply-To: <20261228035201.50021-2-dimon.zhao@nebula-matrix.com>
References: <20261228034648.46598-2-dimon.zhao@nebula-matrix.com>
 <20261228035201.50021-1-dimon.zhao@nebula-matrix.com>
 <20261228035201.50021-2-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 11:52:00 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> Expose Draco 64-bit Ethernet counters through the xstats API.
> 
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---

AI still spotting some issues:

On Mon, 28 Dec 2026 11:52:00 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> Expose Draco 64-bit Ethernet counters through the xstats API.

Applied to next-net, builds clean. Two things to fix before merge.

Warning
-------

1. The 48 skipped counters are not explained.

> +#define NBL_DRACO_PRIO_XSTATS_CNT 48

The driver requests 87 counters and silently discards the first 48.
Nothing in the code or commit message says what they are or why they
are dropped. The name suggests per-priority counters; Leonis does
export its per-priority PFC counters.

Either export them, or say why not in the commit message and add a
comment describing the reply layout, for example:

/*
 * Draco NBL_CHAN_MSG_GET_ETH_STATS reply starts with 48 per-priority
 * counters which are not reported because <reason>.
 * The counters in nbl_draco_xstats[] follow.
 */

2. Names differ from Leonis for the same counters.

> +	{ .name = "eth_frames_txd" },
> +	{ .name = "eth_frames_txd_ok" },

Leonis already has eth_frames_tx, eth_frames_tx_ok, and so on. With
txd/rxd changed to tx/rx, 23 of the 39 Draco names match an existing
Leonis name exactly. As posted, none do. An application should not
need a different name per chip in the same driver, and names are hard
to change once released.

Please use the _tx/_rx form for the whole table.

Info
----

3. The product_type argument and the test before the add are not needed.

> +		if (net_dev->hw_xstats_data_offset)
> +			priv_cnt += net_dev->hw_xstats_data_offset;

Adding zero is harmless, drop the if. And if nbl_dev_snic_start() sets
hw_xstats_data_offset before calling nbl_dev_common_start(), the
function signature does not have to change.

4. Pre-existing, not introduced by this patch, but Draco PFs now
reach it because their hardware xstats count is no longer zero.
nbl_xstats_get() and nbl_xstats_get_names() both have:

	if (need_xstats_cnt > hw_xstats_cnt)
		return -EINVAL;

rte_eth_xstats_get() allows an array larger than required, but here
that fails. Should be:

	need_xstats_cnt = RTE_MIN(need_xstats_cnt, hw_xstats_cnt);

nbl_xstats_get() also returns 0 when xstats is NULL, so
rte_eth_xstats_get(port, NULL, 0) does not count the driver's stats.
It should return the required count. A separate patch for both would
be good.

Review-Result: WARNING
