Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75379606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 00:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NEiGGzzU
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CF02A400FF;
	Tue, 15 Dec 2026 01:33:34 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 17A78400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 01:33:33 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso119593b3a.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 16:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797294812;
 x=1797899612; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=geFrK8ijsHMHVQqwCC6+VcFIZozhtdZynI18ExfbCV0=;
 b=NEiGGzzU55agyU7GP4wK3Yg78VgKmd3iFCyKE/ZwmDJTWllFjIFDPgRzlcWj4Fk7/+
 M7xYdjydD0GRS485kwIsRmHRIn+yjfjEjxbYNx20gWSdaRW7COqG+d+jWYdaYosaGNSK
 bzM0cEsvQA2hlZNED55IKfGfSORsverAFa0uwbC+705B0Z8MQDnqllvFxLo3OG1B/f0x
 TTkQRPN6bslU8ksgg83c2cHS3u7bIxUHUa632Bd24ToMVUealNn+nuYdXc41HkP4FvFc
 BggGHvU4RRHXF5I80fhiYwtkAg0D39gYorXEV5j4PhrrE4IeTtgW7+4cDedeXc+cl2tA
 Wjww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797294812; x=1797899612;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=geFrK8ijsHMHVQqwCC6+VcFIZozhtdZynI18ExfbCV0=;
 b=Ls7TeU3Wh5B5Lu+z8bS9bc3Sw4IW22tHe3K5tkPlHU3RPpmOqMh+T1IUzCPPFsrdF1
 wI4q1bmHuWC1Xrim9qau+lVWvNY0oV2q9kSD4cM2hAvBDAjr1+d29PD8DB47FS59mCZG
 8Xn1A6Ni4nRz2dUAvcR+yRebfBqbb109B+E4Ox6pogQTR7Yjfj1BaRLedUkNY+PXovhB
 VfkAIcXJMq+Fr1n6rFrqDUtbRCZYSQ5HuILzxFsY+KziLpPKUdajtlL04w17Q/vpxhkt
 f86CYvaNsv33/Qjb0+LptbxaXSG1elEQgHZ3gT53mJx2Pe3hUY+7DdUf/4ocTzOna7Ht
 sYuA==
X-Gm-Message-State: AB4q+uH/+FMR00hpT7z/v+XBYs1DC8rtBGJ0bvD/vO07vbAPX6Wof07d
 FNgoWjPizOE8eZ0QZiTPVytl0RNi9mevKLgnxYXVM4TsNpBZ0QJcCfctrAv2ejTNb7UJuTSnSrl
 4buxhiYs=
X-Gm-Gg: AZFdTZfKghQA+kLXhqo3Ej0EMT5kfbWDuc3nrzgxxa44E3NP28QGSRFCaxw2xeE+GJi
 WRGjmxOSS6BCxSuN2oXJPgtydWZHpEsTyezBCamPEUmADUYr+2mP295IDYaOO3lipwVc87LwYFx
 wiOC5ubGCFQxMMwTYFMVhT8NHqdCPoFwcTJAbC5gKDN/CuLXIXwf72tdz2UAlUOc1v8seryo73m
 UQblJRPOTbU+Mgnvq2G5On2NGt+GVeq5bPt+pgf7q5l3NHz44YRQRcXOqC2ZlzO+Hy1t3Msd8IE
 JxOgO6Cjve/94j/nlGealYMLn8LMGLoQxIsoL8uI8w5wNNqbHEh2Zm2r1QXOX/nzKiJp+EhREjf
 u+oOvRU8BD8XRzuvbAHY+PyZhuZLjQigMWbDkV1ifjiKTU+cLoEanSmS2Nm56tBqcKsTJ/PwvRC
 vgBm7vhXG2lXORtsjf2L1KYdyWkgwzTfs/W7Tw5J/SgaHhycFSK0MCHkQgblrnS/Untc05R4gHJ
 3lxBT/+j2XhPJnJTeXIGmE9j1zNpq50QhJzGoUneq9M5yDTICsc1rv5II70K02xnSM1+4NX1cvv
 5w3xN+08Dl37Caa0xKAdIa90ePG7pnV48Vy3of0w2yh6Rlj0cERHbW8bM2yvYV6q8vzrcvE=
X-Received: by 2002:a17:90b:2750:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3b931b15680mr454422a91.33.1797294812291; 
 Mon, 14 Dec 2026 16:33:32 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4acesm198277a91.7.2026.12.14.16.33.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 16:33:32 -0800 (PST)
Date: Mon, 14 Dec 2026 16:33:30 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: racehunt <racehunt@iftodo.ai>
Cc: dev@dpdk.org
Subject: Re: [PATCH] ring: finalize last stage in soring dequeue start
Message-ID: <20261214163330.5982e029@phoenix.local>
In-Reply-To: <010201a2766faf15-de99dcb7-f42d-493c-a125-4fbe87f2caa8-000000@eu-west-1.amazonses.com>
References: <010201a2766faf15-de99dcb7-f42d-493c-a125-4fbe87f2caa8-000000@eu-west-1.amazonses.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 21:22:40 +0000
racehunt <racehunt@iftodo.ai> wrote:

> From 077ad951173aa595dee9c80ca535941ed780790e Mon Sep 17 00:00:00 2001
> From: SLIME <37593074+viftode4@users.noreply.github.com>
> Date: Sun, 13 Dec 2026 16:33:17 +0000
> Subject: [PATCH] ring: finalize last stage in soring dequeue start
> 
> __rte_soring_stage_finalize() is a try-lock: if another thread holds
> the stage tail sync, a releaser returns without merging its FINISH
> state, and relies on a later caller to finalize. soring_acquire() and
> soring_dequeue() retry finalize when nothing is available, but
> soring_dequeue_start() did not. A consumer using only the
> dequeue_start/finish API can therefore miss the last released
> elements until some other release happens.
> 
> Retry finalize on the last stage in soring_dequeue_start() when no
> elements are available, as soring_dequeue() does.
> 
> Signed-off-by: SLIME <37593074+viftode4@users.noreply.github.com>

The Developers Certificate Origin requires a legal human name.
We can not accept patches without it.
