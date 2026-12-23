Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43114606A334
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 23:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gyxPWlFk
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8DB4F4024D;
	Thu, 24 Dec 2026 00:40:46 +0100 (CET)
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [IPv6:2607:f8b0:4864:20::102a])
 by mails.dpdk.org (Postfix) with ESMTPS id CADFD40234
 for <dev@dpdk.org>; Thu, 24 Dec 2026 00:40:44 +0100 (CET)
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b9c5e97dbfso1396873a91.0
 for <dev@dpdk.org>; Wed, 23 Dec 2026 15:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798069243;
 x=1798674043; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GM+CzmgxaZ1gGV+tjsbxHIAmjH6rwY2FdKMXj6MQOTo=;
 b=gyxPWlFkMdGMnjprqfIjp4UoKtmz76FgL/ixOLiztqssqxzBGHyB+e/sJ8hgiev/HT
 YzIqkHj+l4R5dA1MYa+aS0Q4/Fs8QJwMepAMVfBlczrRjGfGwJ5BPGH6FuXfBr6WgI7n
 dUq382UQ82HjTiGu536ZVJv2gz6gbHVDnR1oyzz6JgYrDT5ndQYU0/q81mCuyxlCwTw0
 xOe9ai1iVc85cxbfBj7E5QN9JUDnwuRvlEodIqlny0wXFpu1v0VVPAwYTExATsiX/ML6
 K7sbStwYGNAnUiMJ/4y3nyFCOjxR+Huxu6KQV9FZtNDC9knCnF3hD2gjHXzMY9j8IEBf
 /skQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798069243; x=1798674043;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GM+CzmgxaZ1gGV+tjsbxHIAmjH6rwY2FdKMXj6MQOTo=;
 b=DGzJAYsVT5Iu7yURPHU+PRWMO399UGJG7uJKpuuxfJmvPBUYndkCmUc3OxrmPvljFp
 TfrMn+hW9sXbkWSZbASAKEU4N8OrGlvY31yCvJ1VhEGXDiupfhAT4d6pF3y6A9o8Ry82
 QyK0puMuE+PQ/J7AurGGqka27XZSliR6d/Sa5zqpAp5d5YPKzN1yAWtlGBICCmlisRzN
 wNSYg+okqDht4wyrlVyLWWM3OY7Qd0RSyNh9ZMOuuHgL+hK0Bwv2jJIYhjw9fiyTDbnK
 CuchG0OaSuH9AOudZLfKZI0jqOk6HIB+rbNeK5mM20H/9kdqcK2nUhN7zt1U8QaXJwfK
 bLzg==
X-Forwarded-Encrypted: i=1;
 AL+hErEFS7AHmbLETjokqaQdkp8kY0FwQkRr3mDNxmNZuaPPTbSYwr0FnKsO3KC3uc34bP3yink=@dpdk.org
X-Gm-Message-State: AB4q+uHT5lOYMAe3ZyOwVg6cNsYAa2PLaspxijsXzanWzo6ZeglKPjZk
 ibc7aR5J+TumE3ZAUmVjLMjqFxs6asduhVEaG/bpwaMeN6XrxmI10OxG6B48aOsVZTE=
X-Gm-Gg: AZFdTZcCYCLyPa6zF5bCCUyRSYg1J4BFf5WKrwJXMLxRfbnFTEas72G1K0g481Sny6w
 F7M19WPJylMCwL9+5ZZWKHIacYTsiBI7rsFNI5ttFbXkr5rSKz9bly0/CJ5WWnf7EenuItM1hci
 h/DOZ8YFbCh8cPHYmOjfYVSk9irMzQ5Up/j0aBIBMgAE0a+gGQ1Q9mbqNkHU/PbsFYzRFujmI+N
 nKVT/fYZ1po62OUNfW7nQWVwU/IOy6lfkVJP+D92noSLg0Dpaxc5L/MehizADpQpv8HJs384vFL
 DD4iX3qmi1mW2wAiWYE3yBgOBq7UnXmYrSOCbcuJZARa0cvf9S2ZQ27la7uHLU9KQ0LwHmlztKc
 uZFUbfBUYeC3ED9LyFb9xihSNuYDo/K8kD+7MDBhYtNTg4MSNzVnL5yLJxfWBvCifDSQIVV6bF5
 9QxkmLe4thPU3zlriLJjo9B0FYYck/LME98FRQ5/Vr7XKFcFvmL4w46H7DamZxmJr4xB2lMiyHw
 7bHr1jr2lZYlPtUDxYe7df6Iwaso9jEZaCKUF2EBCwK6Be7FKosjrR7XuB3HjXrUTm88aKZlVRx
 dHE1gaEWnmU+00NVaEW4vnCDkSqSTYR+u5bOHYerD9vFq8VNVFq45toqFCivDZmF4J6DOx9eXq7
 1UQlTZAFdzgIm8F3E
X-Received: by 2002:a17:90b:4a12:b0:3bb:9904:9a55 with SMTP id
 98e67ed59e1d1-3bbbb8db930mr5730316a91.61.1798069243095; 
 Wed, 23 Dec 2026 15:40:43 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246273c8dsm11722898b3a.41.2026.12.23.15.40.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:40:42 -0800 (PST)
Date: Wed, 23 Dec 2026 15:40:41 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Zhang Tengfei <zhtfdev@gmail.com>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang
 <zaiyuwang@trustnetic.com>, dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH] net/txgbe: fix unintended modification of FDIR input mask
Message-ID: <20261223154041.04ffc326@phoenix.local>
In-Reply-To: <20261223163215.42260-1-zhtfdev@gmail.com>
References: <20261223163215.42260-1-zhtfdev@gmail.com>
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

On Thu, 24 Dec 2026 00:32:15 +0800
Zhang Tengfei <zhtfdev@gmail.com> wrote:

> When the packet type and both port masks are zero, programming the
> FDIR input mask sets the L4 protocol mask bit in the saved global
> mask. Subsequent rules with the same mask then fail the comparison
> against the saved mask and are rejected.
> 
> Set the bit in the local register value instead, keeping the saved
> mask intact without changing the value written to hardware.
> 
> Fixes: 8d10841e5acd ("net/txgbe: fix packet type for FDIR filter")
> Cc: stable@dpdk.org
> Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
> ---

LGTM applied to next-net
