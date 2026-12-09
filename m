Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D65C606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3NI2U4o
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id ABA0B42793;
	Wed,  9 Dec 2026 12:06:04 +0100 (CET)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by mails.dpdk.org (Postfix) with ESMTPS id B441A4026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 09:45:32 +0100 (CET)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c54f99933e8so98384166b.0
 for <dev@dpdk.org>; Wed, 09 Dec 2026 00:45:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805932; cv=none;
 d=google.com; s=arc-20260327;
 b=cWVWUT+hdxRezJA2iOhG3AdC4CtOLKxhWkEKFI160DsMTeIry0QWhLrN6hai6HRQ/7
 meS6ZW/fskoRB4VIzri47Ejmdo5hUkv0hKIvGpTZOJ4QJb9p+cx3DFtxAqzU5Qcbtr2r
 j59+iXJoSna/IsUJ2JUilmeeRtu0JLP5cbSXpgBWsJRz7LCCpBJW2SDTBBrd1ts3znPK
 0qvo9wJHwhA3+BmvCdVSudsmjzZ4m4swt8trZBTQWbkfy/6XP2G1/SehG1cVar2jBP0e
 nRq/GESWz7eGMzIHcBFq4Adf2V9RYaUtVwk0usFCMORnqpk6VorJUxlg1m8Asg9R/Wb6
 gBWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=T+v8G1p8p/MgQtdQ3J0SJqs56V5J0Lfi82Arz+JiCnw=;
 fh=N8MGc3dAkj93CoBDZPra/cnoz5fjrZpKHSVZc1EDRMU=;
 b=HlcLrg9veS6MmHILGsLTvs4dNfh73EV8EFVQK8w/ZW3mBhR28bAeECijYg1a6Lh2iq
 IC4adhwSjNMmDEmD8+NDpLAJ2O1khYdbqz+RQ32CayeZJZzgactMdBjAvWLwNlOTFt4J
 OjVUGfRrMJpB9ZfM1KsLlI2uSAbHTO6CCVAgkLn1v/sXY2BdatgQIkCZX4khy6wda9dN
 xAT0rMhWgf+QFzBHDURe7/LZ19ENU7EEEckM3r3gq5GHsEQ2FHN8PCmewuDZke4WMFTW
 nhtVc5sqok5jw1YHwiyjLWlhSUjdO0h+4uaYv4bNxCU0xaYHUVZCPHvsGvBLoRW1pQaS
 fNSg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796805932; x=1797410732; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T+v8G1p8p/MgQtdQ3J0SJqs56V5J0Lfi82Arz+JiCnw=;
 b=H3NI2U4oFqsgbCKLh2JToTaD66LernMSlegtwawOt6ZJKTqzZHByGb9/zKBVHbU9n8
 csdfR6/7oKD99xceo3nLMt0szo6PW4zzwvAEe7A/wMjWRneVW2S9wPoOpbFR718RG3WV
 G23uERPqJTGqpc81ykGVevabLiuZZG/wt4LIqtNI5WQ32pHF2+U0lC+xC3EqSFxj6Hpa
 c1VoNcjqqFnDnQW+ngforHRvckSEjb7ccYHk9hroyxg0G51aUFNNAyEhf8SA63I/VjK8
 ad85YTivSQ0KlQd9FQVrMRIzMUMmzCbXH3pd9IelTSYuQ7kCUNizbVwZIU8QbMSRH6FW
 xvuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796805932; x=1797410732;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=T+v8G1p8p/MgQtdQ3J0SJqs56V5J0Lfi82Arz+JiCnw=;
 b=SabEV5kcPPyhGRTfMXrKJW/xnLQH+9lbWPKW8or7ZC5x5U5xnbtFlpB21Us5s2oMXQ
 ulqtSCcFvpYnwR/f+TIHMH9XaNiGPrh7FXXHMmNHnKknLhHAQ0mJblMc0k0Pt5TdRA7l
 mwvX+jZ78w/gn3qu7tV7eapWpZbVVO/g0EfhUT8YjHS0hm5VOEPnoU5Tb+xpKeuj9qoo
 ezsDacXem71kNehkwV/w6gVQ5qqh0E7YmjxwULFDyzN20IW9txlYPlcNZMBHpBcXqBKB
 itO3PtzqtCuPXcvJd1StYwAha7Qte1hor98P1TuUYJPQlOcq0CYVqM5M4m3wl4gvpa15
 kFOw==
X-Gm-Message-State: APuU4Z96BeL5US8fSFDmkhrtBzT852gA0/IWmWRtD4wdBpTlAlah7hv8
 bxeo38Pm3O5QqGh/b1eBegrQQZQEHQYS/nA8aNMS6k2oLjcs8oU+rOQZe9XmPqHQrrmhPukT15v
 v44/IuuZARSwJDvi0cZrowgTWVpfrbjM=
X-Gm-Gg: AZFdTZcDGAWSoSmBzetb4SAoRYSk0NDZhBH70B1SkZzl8s7x3THYl1xvcDXZnQh8rrv
 h1+l4KASaMjnPCfUpUwdwt3lF9+tfaX7SFiNCLjWpFcxGnjAtxVr13qyK0gD/ShMpqfkgVfk3fD
 myQYzoDKeWthWWJwM0cQ2D8TxRdSsxprig/se5ECw2UXsxIw0o5aQoPXztCGNl61oErJ7celJUs
 gS+bhPru+GjXW7wJaeCSyxH5BhZjj0gR3lO7GYLBoYeoiJw4iLC4rsljlZPORptYja0ACahqEf+
 OryzCXMObw3rkH7ni/5JeIeEFrxB+Q2QXYj4x8RC+vWsVxn75EI5qTCHyXtc2jc6Ctj3pV2x5D5
 xrq2P534MBDrLnsXShevqTYR05zSmjUl7KZhSSZ0/7ApIKwEJi1lSa7c1zOS/RygCMjo=
X-Received: by 2002:a17:906:298c:b0:c52:5452:10c9 with SMTP id
 a640c23a62f3a-c55961eeb7dmr134964866b.31.1796805932055; Wed, 09 Dec 2026
 00:45:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113140702.4485-1-ms.bulatov7@gmail.com>
In-Reply-To: <20261113140702.4485-1-ms.bulatov7@gmail.com>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Wed, 9 Dec 2026 11:45:20 +0300
X-Gm-Features: Aa3M54o7JziyMO8nIu7Ms4TRnYJneuu635zSL1q2mhp-mz_2nbNhuHumviNI80c
Message-ID: <CAEyM3Y0tcXjcVYw14UWy47e1PTGGNUutfyOMWJATVP2C7TZE9Q@mail.gmail.com>
Subject: Re: [PATCH] net/qede/base: fix division by zero
To: Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>, 
 Sony Chacko <sony.chacko@qlogic.com>, Rasesh Mody <rmody@marvell.com>, 
 Harish Patil <harish.patil@cavium.com>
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
information are needed (I will fix the tag "Fixes" and the "From" field in
version 2 of the patch).
Thanks,
Mark.

On Fri, 13 Nov 2026 at 17:07, Bulatov Mark <ms.bulatov7@gmail.com> wrote:
>
> From: Mark Bulatov <ms.bulatov7@gmail.com>
>
> In the ecore_init_wfq_param() function, calculating left_rate_per_vp will
> result in a division by zero if num_vports and req_count are configured
> to have equal values.
>
> Fix this by adding an extra check.
>
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>
> Fixes: ec94dbc573 ("qede: add base driver")
> Cc: stable@dpdk.org
>
> Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
> Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> ---
>  drivers/net/qede/base/ecore_dev.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/net/qede/base/ecore_dev.c b/drivers/net/qede/base/ecore_dev.c
> index e895dee405..2082971b0b 100644
> --- a/drivers/net/qede/base/ecore_dev.c
> +++ b/drivers/net/qede/base/ecore_dev.c
> @@ -6481,6 +6481,13 @@ static enum _ecore_status_t ecore_init_wfq_param(struct ecore_hwfn *p_hwfn,
>                 return ECORE_INVAL;
>         }
>
> +       /* Validate non_requested_count is non-zero */
> +       if (non_requested_count == 0) {
> +               DP_VERBOSE(p_hwfn, ECORE_MSG_LINK,
> +                          "The number of vports is equal to the number of requests\n");
> +               return ECORE_INVAL;
> +       }
> +
>         /* Data left for non requested vports */
>         total_left_rate = min_pf_rate - total_req_min_rate;
>         left_rate_per_vp = total_left_rate / non_requested_count;
> --
> 2.39.5
>
