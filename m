Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4DD606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey1AIQUF
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 126F0401E4;
	Mon, 14 Dec 2026 14:52:48 +0100 (CET)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by mails.dpdk.org (Postfix) with ESMTPS id C5290400D2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 12:36:40 +0100 (CET)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so425294466b.3
 for <dev@dpdk.org>; Mon, 14 Dec 2026 03:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797248200; cv=none;
 d=google.com; s=arc-20260327;
 b=YNCiPdEcJlIjS5o4tdjW5GUrZ4gHGPFQCYQmaw+lN8UmvW9k0gTqPuj/nZ5+VQCovL
 q52zbHOROIdUIrqOoh4aZE0waMHiiYJ4Ojx4F/srGqu1S3msdW8tIJj/ziN4C1/MGaDJ
 69yrZnbweU638miD8JJtKT9jk9XA/CZA7l66VwTpTBges0fKiTFfVzMDSSQ5RY1rxCEU
 52lESvzCwT5LNLjDgQwA1LbcbiWZ4QIsUbHWBLEZfSACi3jf8/LAIkILsvU5iKd4QMPl
 UApgcJ0NbF3+auVvLvCesvJWEPSqwt9D1hJ9k6g/2K5ofs6/UZxJ9Yj/2FudcHTm+QpV
 w8Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=UejhuQyD8RP0LTbPY/plFEmN+GLXKFyha7sjGEPfIsA=;
 fh=hBS5T9suD94biX8hNVkBNMRRRABAfebOtVGGCORvsyg=;
 b=fBFK7c3QjedUljKasVx024x/p1C0pudgZoA3qDwZyuwIxPJUTDPvAP1EWmUUvSpb+B
 O1D8H37VpcaBHtd+ORwacP8dmJLzSlmW6bBtiv+h6trL0KksLNfcFTr65SiKB/EA9IEl
 UI4KziOuIp1I0929omsu6ku+IOeyP9cCDWcC23uTSXe13ONKm7Y/cobhs1YrVQeIiX1U
 zbybAozzcpXloMSj8fAQlksguWPyyokqbQdBI17RDFemLG2Ef73TMRJ61GyUuggnWa3A
 ygLHRoUC9ektVJMWOXaDziyVXQaAOnipsA9FdGD/BUa4SX6COxO5aHXn4FKSrp/FtRtz
 +aEA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797248200; x=1797853000; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UejhuQyD8RP0LTbPY/plFEmN+GLXKFyha7sjGEPfIsA=;
 b=Ey1AIQUF/giCatENJnxrHgbzwHeMojEaI1gwMU2N6nvaZnTiEiX8pV0fG+tdhktuAz
 HfngrLHr5mYQHuElYDgYBmj7GjoVCdoM8vXMG7FKqF+U65z0HLRc+Qqri25+edi8W7v/
 01MOmiVXkU3ibDDiAUcQDl3Rbpik4naINb6AGjx9Z2DU7jTnkHynlJ9AmmCmlrnyEpXJ
 el/2Z+/O8ITW48uGJIikAubrr5k3h9rvoK7gT7i/gvjn1wlwB4HpmrzVxoz28zXkK7oq
 9Jre+kNrt8SR/5iuf0WXx2m7UENDvLBZCu11CGAzCxQzWIaAuTSnc4mfi/e/kk3Nzb9w
 YUMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797248200; x=1797853000;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UejhuQyD8RP0LTbPY/plFEmN+GLXKFyha7sjGEPfIsA=;
 b=Lob9/GAwGu0YMkh71pA4wW/VEYiMPNTivvWdonXvM4kZ7Q2b3KqFa2I00PjiuFJHE5
 l1eT55uWDVOFwpPVeIOdk1fLxeZFz0KG2BHC2rWwtPq1BlkUUAwwbNnwS9l4O0ci1Akv
 eFf4LhDGXkawfwa7uQTLsIp2VUqKC3QHenzKuLf9b2mUB7kLMsAhzS8K8eVVHSA+cdSu
 S0J82zmNHkWnqnqR/GrM+kmr5l+6CMr+jB+a/aV7wwlVPa6dHb/wxkS1+KcHZFRBbdJw
 YtHILp+lnWKYKSZY5/rDFcnJqUO6c7bHBIV2AobV3JGNL99sCpG0EjIehlxM2ieXz9Pg
 /Dww==
X-Gm-Message-State: AB4q+uHTvRPJ0dHu9B4hq7AOEL8bVi4F+m0FFLTMSAvRKj0VVwtlzs+L
 0Nafi6nL6QA2vJb/2DAjPsPlQelM3eX5b7s7NulEMQwx39pEyZZKNw+U3tcPEexXn0wxj/ofNsK
 zWroIgnd1gUnKzyROuxGERwAtk5Dv2tk=
X-Gm-Gg: AZFdTZf9ts+vGlXqnhI7hU5pYO8o6Fm6GFDtGTXDUPR8yRNBsq78HPKnj3abwCemenz
 fDYWMxODF5CTlxEcFRD6asbUplFKpTuw68KQEvWcMiZLMcMBf/HlPCCI2qTjyk5RRkc+EGRP4RP
 TBpn9GZ5HK8XGJHTf9JCadQTkBypd6lIz4NtYSOXQeKTmVNt02crKfBFTUqKJqoRvhVfiOBVquS
 82yYbFqsCmEF8/3wtyiTUAOhV+yK4LszTC1igvj9JJuL2n9O9FnfWStqhA0SdASltIT5f0dV69w
 t9JdI7bt3kY2kZF+wdzt8njtTe56dfdKGsov1GAchlgFASCWCwl2xFVnMP0vYERQTFGAIZVzQ8/
 jZKbiSf14YYhocEyfWiLG4ouoCgUX7115U0JJgyqkdJpjbcxqPbZr5Hsxd7KoUBdAiLt0ETy/q1
 mOGiZENJdvqt3J
X-Received: by 2002:a05:6938:e08a:b0:c56:b19:435b with SMTP id
 a640c23a62f3a-c560b1984f6mr156416766b.46.1797248200067; Mon, 14 Dec 2026
 03:36:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116172037.5347-1-ms.bulatov7@gmail.com>
In-Reply-To: <20261116172037.5347-1-ms.bulatov7@gmail.com>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Mon, 14 Dec 2026 14:36:26 +0300
X-Gm-Features: Aa3M54oEiWw5R8_44l9lyHoIAKKorJaK8M2J-LTMbAb_LDe_f1FJa2EeQnWUfqA
Message-ID: <CAEyM3Y15jV-CWGSDR1-U5ZfLd56DMo96orFD-BjrX7PeGzsm6g@mail.gmail.com>
Subject: Re: [PATCH v2] net/nfp: fix wrong argument order in nfp_encode_basic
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

On Mon, 16 Nov 2026 at 20:20, Mark Bulatov <ms.bulatov7@gmail.com> wrote:
>
> The function nfp_encode_basic_qdr() takes cpp_tgt as its second argument
> and dest_island as its third. However, the implementation of this function
> implies the opposite: dest_island should be the second argument, and
> cpp_tgt the third.
>
> nfp_encode_basic_qdr() takes dest_island as its second argument and
> cpp_tgt as its third, but all callers in nfp_encode_basic() pass them
> in the opposite order. As a result nfp_decode_basic() gets the island
> ID as the target, and the island check compares against NFP_CPP_TARGET_QDR
> instead of the requested island.
>
> Fix this by swapping the arguments.
>
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>
> Fixes: e6858e7e7cd3 ("net/nfp: move shared target logic to own file")
> Cc: stable@dpdk.org
>
> Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> ---
> v2 changes: Correction of the 'Fixes' tag and description
>
> v1 link:
> https://patches.dpdk.org/project/dpdk/patch/20261113142823.5918-1-ms.bulatov7@gmail.com/
>
>  drivers/net/nfp/nfpcore/nfp_target.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/nfp/nfpcore/nfp_target.c b/drivers/net/nfp/nfpcore/nfp_target.c
> index 0e7a5cbb05..239ffff869 100644
> --- a/drivers/net/nfp/nfpcore/nfp_target.c
> +++ b/drivers/net/nfp/nfpcore/nfp_target.c
> @@ -728,7 +728,7 @@ nfp_encode_basic(uint64_t *addr,
>                          * address but we can verify if the existing contents
>                          * will point to a valid island.
>                          */
> -                       return nfp_encode_basic_qdr(*addr, cpp_tgt, dest_island,
> +                       return nfp_encode_basic_qdr(*addr, dest_island, cpp_tgt,
>                                         mode, addr40, isld1, isld0);
>                 }
>
> @@ -741,7 +741,7 @@ nfp_encode_basic(uint64_t *addr,
>                 return 0;
>         case 1:
>                 if (cpp_tgt == NFP_CPP_TARGET_QDR && addr40 == 0) {
> -                       return nfp_encode_basic_qdr(*addr, cpp_tgt, dest_island,
> +                       return nfp_encode_basic_qdr(*addr, dest_island, cpp_tgt,
>                                         mode, addr40, isld1, isld0);
>                 }
>
> @@ -763,7 +763,7 @@ nfp_encode_basic(uint64_t *addr,
>                 if (cpp_tgt == NFP_CPP_TARGET_QDR && addr40 == 0) {
>                         /* iid<0> = addr<30> = channel<0> */
>                         /* channel<1> = addr<31> = Index */
> -                       return nfp_encode_basic_qdr(*addr, cpp_tgt, dest_island,
> +                       return nfp_encode_basic_qdr(*addr, dest_island, cpp_tgt,
>                                         mode, addr40, isld1, isld0);
>                 }
>
> @@ -786,7 +786,7 @@ nfp_encode_basic(uint64_t *addr,
>                          * iid<1> = addr<30> = channel<0>
>                          * channel<1> = addr<31> = Index
>                          */
> -                       return nfp_encode_basic_qdr(*addr, cpp_tgt, dest_island,
> +                       return nfp_encode_basic_qdr(*addr, dest_island, cpp_tgt,
>                                         mode, addr40, isld1, isld0);
>                 }
>
> --
> 2.39.5
>
