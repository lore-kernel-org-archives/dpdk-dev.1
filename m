Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172D1606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XQCKxKJ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ED37B401E1;
	Mon, 14 Dec 2026 14:52:48 +0100 (CET)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by mails.dpdk.org (Postfix) with ESMTPS id CF663400D2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 12:38:42 +0100 (CET)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c55b2b09e44so484367366b.0
 for <dev@dpdk.org>; Mon, 14 Dec 2026 03:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797248322; cv=none;
 d=google.com; s=arc-20260327;
 b=NOAiOV/KYXn7BIyiM+V/9PMIAjWLbxzYb7b7QncHcDx5NH8iLDUjdZGVirFC0LRlf1
 BxJBv34hPgen6RYhDo11bWAVQYL/4RISTwhliNR70kxPgiOefe/nuUrflWE61HfdJ7Fb
 VjNW+EX8c0UbEuDuvKwgJp2+YQ3dV77T3RopLK7OwT0MOxj5Sw4TcezqTXfTHKfbnmzY
 OkfxR+WH+z1+v3c6tyYXYwURItttEE3UGOxEcQaBXmoHpIfNfrWxBimZonbdjoZHijvC
 is8XXShUetkEOQmhFbn15zNd3L+yaDM/aztAYncWngtjdyQykCJ6XZD9n418TTiM+LoL
 khUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=YRLbhOhEGLwjmKzTHLisl3x/rJeCAPBzWEmSSpt18HY=;
 fh=hBS5T9suD94biX8hNVkBNMRRRABAfebOtVGGCORvsyg=;
 b=JuJtwtPE6zQ5kZwOYvAcKXzJIUX5GC/OQ4OU31gGhssA9RI7GmFHaz9SmDp6YvT4C2
 vcQD7uY+2Wvvsf5FyR2PQsHamHdd8aQmvCfD8Ir6ZO3W0+t9D3oi+N3A7DCal3yRFFpD
 mEmoZRjMNYudGJN7M/YFJuHcxjVvzn6HSNAZYflkcXDYLqFJfiS8XoXJd+P6K1O0uw3M
 qxf3gpZYfO+0Bi8qjs2SncTO4sd52Sq5ypKgdCKLOvnf6FRqq7iU/WtISdUuZ+Abzuj/
 wZjUOtY8BJyECTuzAWLip+gC7Wb2aVtVJCoPpK36dGE/kj/ENyNNPhTQSIw64rUk/efC
 a4iw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797248322; x=1797853122; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YRLbhOhEGLwjmKzTHLisl3x/rJeCAPBzWEmSSpt18HY=;
 b=0XQCKxKJQQ+n3svtqbeeBH6xiXocP2v+QOgL7PRA6dTO645tJ5wcX9Qmr3Ir2uY8dJ
 AOioTeZHfvdL+KkeLR35unCdo0p917deLK2PZNk0/plDhHQX71jtxtvcsU3j6yHtVYfA
 jFJN+42xmDNiELU0nJnP9a5MwwUmSVW7YI8mzkkZ5FN6Olx1TojByWoop68FCigZWbn6
 W0KGDi3ZbNySRN9o+/QNqhB5ZFaq72L3rDHzfAixp51s7rNWTgq7qrnMGs4qu5GOKB5l
 wphntLxafgGlRW6EMtAeJcKLjnEfObGQrO9gmGAaryOQGUp2rJ35X4lwEfIebm9QzQwu
 F+Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797248322; x=1797853122;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YRLbhOhEGLwjmKzTHLisl3x/rJeCAPBzWEmSSpt18HY=;
 b=kN2fg2W8A5HebkhCq0sB5TwFNDJMripdKid5G/VQlbmyJblBScHSHnFsHsBcw4OacT
 wxVRzfeaIj9F5U4iuJCL56X/5L4IMWDy80jsZhnblxg/73q9xdQt7pdFc9j0pYviqTwF
 87CtkA34SZNB5GNJmT6HhLnc3D9dGXURpCr3+kegug2fzZhDwmkN3DJivtIxwhYzo/Fy
 LGLvuCTUOREwQJYMjpVcsG/QOmJT9Cna0XgERUgqqOJrxFx8ZLJ3vVVb1YNJdu1tR5Jf
 wQunSdzPnWcZMDZo6kOJyLd5yZHAvA7W2ybMTVUf5XDT0SUCsKRbEFtMHq9ZsM2mjUNT
 n2Bw==
X-Gm-Message-State: AB4q+uHfoaK7rUQMJqKAg0tndkdnfzS5OX31oXUmL4W9Jyl0haLoGQ/K
 U3buRaZdJc9EKmdMxgyye1vSB6Hoe2qB19cGxXSeKGRGsB6TJbvJAiUS37yA2uHcO/QqEWXoCZQ
 hgXYEieTQ5xP8x+SaC1y1k9y7vR4KEAs=
X-Gm-Gg: AZFdTZcbb+YLcC2fxLt0V2+vpYURhfY/rAwoRZbVBGBmHatSeKo6mEyzeDndVKE5yR9
 aSb/FoWwqKF3BYJ6WAyG1e8UUnMp0Jz8fa7+Dz051ZYeAJYHsZrw9t5Ey9j/HFaPIscsUArlA/r
 G9DfU68G9DNRBPb9RXiTCfN/pNO7zqyrNpbn9lhkA7UDWtzzek26Of7pdcVfbB5PqPYS2GbHFQm
 Y0WlPXcFwHQ6YOse4mymYw6vbw2slYN1xhBSSfdqz8O/pDom+T5gS616esgAdYV6uXJ+Y6NEiZ2
 7TOp9p0REBSRZW36L2nx58rPsw2OWf65DKKyuj+LgYmjm4YadU1vKGMR/PhlfDYLEdPvqrvhPyo
 Ckra4Rg6tJs929e3nTIQATox8B7gJgj6Sw4Rw7ZX1USooR4egl7a7HmmaweFUOCXAy8QF4dhCqp
 VpPsowS4lFKxU+8g==
X-Received: by 2002:a17:907:3d8d:b0:c29:4fcb:2886 with SMTP id
 a640c23a62f3a-c55f3be89a2mr377941166b.39.1797248322114; Mon, 14 Dec 2026
 03:38:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116171857.5306-1-ms.bulatov7@gmail.com>
 <20261119181527.5195-1-ms.bulatov7@gmail.com>
In-Reply-To: <20261119181527.5195-1-ms.bulatov7@gmail.com>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Mon, 14 Dec 2026 14:38:30 +0300
X-Gm-Features: Aa3M54rMsmVnlq8B-jbiefz6gzAE1lSC7BZtOw8vXPHkLU7VBlLcx1DKCZkp4dU
Message-ID: <CAEyM3Y0HQHaFtX6183i9Awh0KfoL0vXmYoRA89iahC5PKzYiBw@mail.gmail.com>
Subject: Re: [PATCH v3] net/nfp: fix uninit local var in
 nfp_pre_tun_table_check_del
To: Chaoyong He <chaoyong.he@corigine.com>, 
 =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@corigine.com>
Cc: dev@dpdk.org, stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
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
Gentle ping on this patch.
Let me know if you need any changes or additional information.
Thanks,
Mark.

On Thu, 19 Nov 2026 at 21:15, Mark Bulatov <ms.bulatov7@gmail.com> wrote:
>
> find_entry is left uninitialized if no pre-tunnel slot is in
> use, and is NULL if no slot matches this representor's MAC.
> Either case is then dereferenced when computing nfp_mac_idx.
>
> Initialize find_entry and fail the delete if no entry is found.
>
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>
> Fixes: d3c33bdf1f18 ("net/nfp: prepare for IPv4 UDP tunnel decap flow action")
> Cc: stable@dpdk.org
>
> Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> ---
> v3 changes: The check was moved to a higher level, and
> the description was corrected.
>
> v2 link:
> https://patches.dpdk.org/project/dpdk/patch/20261116171857.5306-1-ms.bulatov7@gmail.com/
> v2 changes: Correction of the Fixes tag and addition of find_entry
> initialization at the point of declaration
>
> v1 link:
> https://patches.dpdk.org/project/dpdk/patch/20261113142207.5537-1-ms.bulatov7@gmail.com/
>
>  drivers/net/nfp/flower/nfp_flower_flow.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/nfp/flower/nfp_flower_flow.c b/drivers/net/nfp/flower/nfp_flower_flow.c
> index ad0fe9a8ef..9dbf9b934a 100644
> --- a/drivers/net/nfp/flower/nfp_flower_flow.c
> +++ b/drivers/net/nfp/flower/nfp_flower_flow.c
> @@ -3793,7 +3793,7 @@ nfp_pre_tun_table_check_del(struct nfp_flower_representor *repr,
>         uint16_t nfp_mac_idx;
>         struct nfp_flow_priv *priv;
>         struct nfp_pre_tun_entry *entry;
> -       struct nfp_pre_tun_entry *find_entry;
> +       struct nfp_pre_tun_entry *find_entry = NULL;
>         struct nfp_fl_rule_metadata *nfp_flow_meta;
>
>         priv = repr->app_fw_flower->flow_priv;
> @@ -3827,6 +3827,12 @@ nfp_pre_tun_table_check_del(struct nfp_flower_representor *repr,
>                 }
>         }
>
> +       if (find_entry == NULL) {
> +               PMD_DRV_LOG(ERR, "Pre-tunnel table entry not found.");
> +               ret = -EINVAL;
> +               goto free_entry;
> +       }
> +
>         nfp_flow_meta = nfp_flow->payload.meta;
>         nfp_mac_idx = (find_entry->mac_index << 8) |
>                         NFP_FLOWER_CMSG_PORT_TYPE_OTHER_PORT |
> --
> 2.39.5
>
