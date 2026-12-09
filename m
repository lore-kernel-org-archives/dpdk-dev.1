Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EEF606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7W0QJht
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D4829410E8;
	Wed,  9 Dec 2026 12:06:03 +0100 (CET)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 77BE44013F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 09:41:06 +0100 (CET)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso3125118a12.0
 for <dev@dpdk.org>; Wed, 09 Dec 2026 00:41:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805666; cv=none;
 d=google.com; s=arc-20260327;
 b=HxO1mrY0nzhUcK3OXdXOLuMK4iyF2iy5QCBAuVzOow0JYF42iFHZXondi4/VR8VVtB
 JrpEV3qK+yLRa/0F3JHSXn0UTiNq/5Jz0JzouKib4Jjy6NfN6u8K4V4btks5vUzD6FkY
 Y5Oreqt7Uu+Ob6PHY26hjSYQRJJ+EtyB2bqXbWGEPjstnBDg3P5O9eY6hZ3iFMpuBhyc
 SVBEH+nA+CMCyGadCqvVRBT6r5OwLkaBvC6u8KyFhYnWqPsqq5U1QpmG/6QZUODKBNTU
 u3KxIn0ZSPbQP4TmN5x3ZsIkgV8ppkgDB7tTjt7UAK7w3oYPH0FguE0yIX35b2wxfT4d
 tZZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=1DhsTC6/mFhbqYYMG4n9ZUDMxZoP15Ff2Yb6pjUHY+I=;
 fh=Lk5o1jZX3XgcPVe3N9PbR3Q77YBhp97JBYumOXLlMKA=;
 b=PLtona3TvzRHyuWJpUdGP5XR5DaJAjEU2KShh12e+96deLr7b5d8LPA6uERdZGuNnb
 bPiAT4k2/54h35g/F+aUPqv/gDR8IfAdqxd9eEvy3UU11V7L1dSY8yPxkqElL/LVc/YO
 v+I9oF8JrqR5zq0sJos2HExmbribg2ZcxWCH6FaXSAKSO7yCtIP3qfuLvrcyQmAubEE4
 3aTUS/aONROLYhxU6IxwQs3HqnfOl2W9eQeaQcaU8zoExLFLVHvoJs28k3PH8JN9EFZ8
 bUWSEIx5l0CKEi6hfSdWVY8y8jvjZZFTHmFpGg00Uy4To4W6oXpAEC4PdO6t5tcK0xdc
 TzdA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796805666; x=1797410466; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1DhsTC6/mFhbqYYMG4n9ZUDMxZoP15Ff2Yb6pjUHY+I=;
 b=c7W0QJht/E2oHojZbp36R0dT89dno98aZqApJWgvD/CDaDKUvANi+ISBOKgUIxOGIR
 Q70LeADFr55JvzaFOEc7tDMAub86ZYneKoDYm9nKt6Mk+63g5PBGZzuR65RA1omp0ewS
 p2U7MxiVJqWHtQu8ydW0NiUKOAoD5BRkYys5/95LiI0s/zp/r9PMFkue7ZK8PUmacKV2
 9aGU3BKzrgSL6NTBoml5mdLWiLMd8nFdM/W2dFc00hxJbT6JaKbeS8HIiJkvr90HGIwv
 92PbBzL2yPTqonfoaKRo81t1sXaEUzw3l0NzfPNqT+tOYP2XBCzyyhdrhJe6G+4CdDGJ
 GyCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796805666; x=1797410466;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1DhsTC6/mFhbqYYMG4n9ZUDMxZoP15Ff2Yb6pjUHY+I=;
 b=JicBLhrU98ZAvFIv12R9aAUA92EYIUEHZ2w3hvuRWw6GvGdB2LDnhlmyX4YPsqcyr1
 YZYs8j50SgPXIXKdQWVkUnl2tyMazRR8HYUS4hA+obZ6Bt5tr/9tBtYBDUWNhlbK0Kt5
 UJTXWdTyHnDFg6HO5YveZvMvyIWT0aKzGjrolM1ojssrqeakQDVGtAZxIlLK2TqUnNV3
 zAollTLq3FeTju8REvac/YFHVNqDrn1h4nQy7qwKclMqqbslJBT3F8RJEKa/kg8k/2rd
 yUA/0bACiakcwLhp0NZEXlnenkfB2sVRaPXGx5+AmW3cVakM+IgjsmD51lV4pU1UGXSv
 TmHA==
X-Gm-Message-State: AB4q+uGB7ULcPVNQbnO4p7XxFnY8geP7fLXjJTG9BoYBtmksVBwhuKyA
 ezTPBcoG9GqtaqbRfuy2nPM4vWiC1e/uKr0t6Gun7nZPxP78abaMTg0iKUU6CEyGvbbuvHAoA8q
 D5L0AxKXtduoEmMAa9efRP4k1jl8HG74=
X-Gm-Gg: AZFdTZcEu5XgPz6H21F0wSv637fzm44WqJQEOubwg0jaSyHXksjnUJ90VJNAAYldqlF
 A4EiPNkaKn8xSBgxryiS56Zcfrs2ZbO5GHAmFPIilHBq5KZ+YQYEx0hck8B441IAMBwzTW4ICqO
 1UNB6p32I5DXW8tN2K/qbWc6IxN4COFF26N9YbO6Q0g2005uj0O/F8xSu2J0VvA9iSyiEiBnPUd
 62kD7nv8dkEM80l2p/gUFVZV0J18DS7Bwy5yKFVoMhQE3Tp6zhu6QeCoO7+nutV5Y5R+ikI65gx
 iumQuQ9FQgleCovFliV5MI6USXLOYcu7ILf0pmt3ADgnSIUE71VZXTUZXZ6qs2GWCIDTw8W3QyR
 eNnaEPlieV/+JsCenurVflqSDmeyVo8CTGad8F7BrS9xKP7YNPWozquWkt5PTw4KbPjk=
X-Received: by 2002:a17:906:e088:b0:c2e:62af:b6fe with SMTP id
 a640c23a62f3a-c5595f82f0fmr124218966b.8.1796805665804; Wed, 09 Dec 2026
 00:41:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113142559.5730-1-ms.bulatov7@gmail.com>
In-Reply-To: <20261113142559.5730-1-ms.bulatov7@gmail.com>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Wed, 9 Dec 2026 11:40:54 +0300
X-Gm-Features: Aa3M54rgRpWJ1lNvw4dAkgLG9vAMOP7t6l--7IxwUAHPuOIIPlbarAOHk5iT4Nk
Message-ID: <CAEyM3Y2fnjLq+y9KRJXM8v4=frt6hk63uTZyjvW_-PPgdKZ6EA@mail.gmail.com>
Subject: Re: [PATCH] table: fix overflow in rte_swx_table_selector_create
To: Cristian Dumitrescu <cristian.dumitrescu@intel.com>
Cc: dev@dpdk.org, stable@dpdk.org, Alexey Simakov <bigalex934@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:05:56 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,
Gentle ping on this patch. Please let me know if any changes or further
information are needed (I will fix the tag "Fixes" in version 2 of the patch).
Thanks,
Mark.

On Fri, 13 Nov 2026 at 17:26, Bulatov Mark <ms.bulatov7@gmail.com> wrote:
>
> table_create_check() checks the bounds of params->n_groups_max and
> group_size individually. However, this does not guarantee that their
> product will not cause an overflow.
>
> Fix this by using type casting.
>
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>
> Fixes: f7598a62d1 ("table: support selector table")
> Cc: stable@dpdk.org
>
> Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
> Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> ---
>  lib/table/rte_swx_table_selector.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/lib/table/rte_swx_table_selector.c b/lib/table/rte_swx_table_selector.c
> index d42f67f157..d976904b7d 100644
> --- a/lib/table/rte_swx_table_selector.c
> +++ b/lib/table/rte_swx_table_selector.c
> @@ -289,7 +289,7 @@ rte_swx_table_selector_create(struct rte_swx_table_selector_params *params,
>
>         /* Group. */
>         group_size = params->n_members_per_group_max * sizeof(uint32_t);
> -       t->group_table_size = params->n_groups_max * group_size;
> +       t->group_table_size = (uint64_t)params->n_groups_max * group_size;
>
>         t->group_table = env_calloc(t->group_table_size, RTE_CACHE_LINE_SIZE, numa_node);
>         if (!t->group_table)
> --
> 2.39.5
>
