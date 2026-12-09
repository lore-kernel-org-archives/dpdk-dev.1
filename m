Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6450D606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXAo/D1r
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7AFA74275B;
	Wed,  9 Dec 2026 12:06:05 +0100 (CET)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by mails.dpdk.org (Postfix) with ESMTPS id 81ACC4013F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 09:50:18 +0100 (CET)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c5578d07096so264191866b.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 00:50:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806218; cv=none;
 d=google.com; s=arc-20260327;
 b=UnBOAkGZFx2UORKP9SKY4SKVPwXWK15OI0zmSrZ71rEQmL3OFCV4PuUc8pihhJ6l0I
 TY5rGdttcNr7QW3xVFgWSFWPWjVZNdrTEv5Wo9C/Uq90cX3ViE3wclZjkZ5qDntFtMB+
 4GHsClMdS8RgdNObW+b5SgNh7CBRIyTpaHD47hvKAQHxT0IOoy3A/tPlQA/ItcUWOFUN
 7v1w5f4bcRlxiJNd1P/bKPYPjkAIDftDJKyuWcg8FkZQv6HbXtO5avq/ZFJr0nKqIlcg
 25Ja9ruhueOCrzocYOR3vfqskenIj4cFQELGPGW852KFb1PpuQEDxPjitep0m70xHi1r
 YrxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=T4pLAESHEiV5BjvsIalRqvh0Sna2frVcWiP7SdGSgKU=;
 fh=ux40VaV96m4ooFLzIHUOTxhfu1jlv85IySJI0m9Qs6U=;
 b=fJeJ5Caf7qmaBCxzjPvgMz+GYUQLAe/lguHF5JM974xi+CwprY7DXOmf8ivpDlts8z
 K91ZAaU4M2Ycq4q6bpRLIS9Zr2rd8hHqNWGhE7qZ0Ko4YHYkgctFDw7vKSrD0ocB+lFX
 Md2t5KSG9bqIXG+p2lr1yqYafIZql9AxNvm5Ay1DMWEi05CzCuzxT6Q7DL9vEZpc5cqw
 x6iAgmjhn8N4/Qorjfd/VOCfdnzCT7paI0v9RGz0lZJYgdL+WyG9rAIKyBxkKwKIX7Bf
 BVS0X9p+jid4G88GoosDWIsCAtrOwVoeeq841lRkfk6dt20myJM8BUJhWt5OqHzF6CgO
 vWmA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796806218; x=1797411018; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T4pLAESHEiV5BjvsIalRqvh0Sna2frVcWiP7SdGSgKU=;
 b=iXAo/D1r/lFxuO9DQFGRD7sjz0G7RY6a3gzHHp5yJxX281smyGpX66E4K4QNWcnUb6
 jFGIcjfbPhNVLmmYJd9S6n9K0stFNQD5Oo4DgQ9O7O64Jn1n+eUPdnfSk2VjNAb8MBDY
 y8ga2cZkDx0Ezbo5+b2u0WNjJo9SwUh4ZL3ErZNnS1+yHuJuM2X1sr18HWBOpFgqpW6g
 4OsTS1IHvCBmCeFtAdyZqwq4pmI67k5gNZczfYOsOuG7yGkDmfSD3m01lYpWpw7fza2b
 aja5Yfz0EVP0+HTrArT+QzQG4s7omXuJWjGk6nEt+8u3usaRmpndMXphiVnZF9+iTq3M
 5ZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806218; x=1797411018;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=T4pLAESHEiV5BjvsIalRqvh0Sna2frVcWiP7SdGSgKU=;
 b=xwfRN1+1t8TrVhoEEId0tB/97Aj19WxeykFJqknuGafDfgnHQgvcLBP9FwAOqV7rAi
 gQVws/2t7QVzlGPBaU4Tz90Axh//WFefzleLuvfeimfcEpK+UidAnyYIq/8M0mNj4zJr
 A3LHkCnXHGTPFb7gjLmUADUffDOs0yF3psITUThs3FzD5LmV7CNHXM0Hy5WfqcvZW+J+
 dhBiZp3M7Ukp26V45GUVnOIuOSBEOy9Rg0cZDtWIvG8mH3OHJqpGPqhbHGQS7NVSBGXd
 RX95bZkKFFujCmiPPPCs1HJGHtaITLl3NUA1e7Y6yiRZtNFS/MjV3z2oHkt57gU8rg3R
 rrRQ==
X-Gm-Message-State: APuU4Z9XmNFUPxg9SNRCv/GP2UVWMR2FFnQo9CU2zP2DmJ2zg+sRySjO
 4eoTPG05Paj7ZvZjf0q/S1wneZtkbpLfaSjqtCqCfs8BBTDmKnH5MLtBAxlZF2/eVVhgycISuK7
 1RI0wnfZ4GtoiYMjFcvhMq8FzcH/zLfk=
X-Gm-Gg: AZFdTZcSROwcrE/ImVcQugSF0pCevrdBi7RQ0YrVHwzP+Ec1XyiG+v77lUf6EGpER8J
 1Ha9/4WhubXu4d1NQvkEUMaCA92dvtQywPm43eWwQmTJlak9w7j/6nwpQmcfQoMsqVmgxawUODV
 N6QRHV2sGkgjrcvVzZp1wiNtr0WjELuEeTjnswJM2/fJDAOoyx3yTCPHNj7UA0v/p/EjH8BYcME
 +XZQTMSE+kjTmpVQ7Vr+4UNS7YHuWRb+aFAHLkVF9nreXPf1DaS8XFDGjZ/UGEKO0R3HRMl1HTv
 jByLISRI9Gn51gE/txqnYfYIRsd9EYamy/rrTH/o9EUfEjWaBlHtnuGult1vEWAXaYZo/AGHVkY
 /z98yC54cj1JiqxsTDPTEkUbzFXwR/OrijOp2cGd+OxaaR6DzxqkULmbqehhz7IqSEso=
X-Received: by 2002:a17:907:d40a:b0:c55:9230:bce3 with SMTP id
 a640c23a62f3a-c559230be59mr221352866b.12.1796806217757; Wed, 09 Dec 2026
 00:50:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113140051.4300-1-ms.bulatov7@gmail.com>
In-Reply-To: <20261113140051.4300-1-ms.bulatov7@gmail.com>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Wed, 9 Dec 2026 11:50:06 +0300
X-Gm-Features: Aa3M54quwqJPzB23IjKadDTpyZjn-wNVjsLee88cBLZCXZ5PDTakAPfWKwbVaTA
Message-ID: <CAEyM3Y3tX1SnbkUxY7-B6SGXNx_Ud1ebmF8rmO_BrcSkVi20EA@mail.gmail.com>
Subject: Re: [PATCH] net/qede: initialize ptt to prevent derefence
To: Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>, 
 Rasesh Mody <rmody@marvell.com>, Sony Chacko <sony.chacko@qlogic.com>, 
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
information are needed (I will fix the tags "Fixes" and the "From" field in
version 2 of the patch. I see the feedback from the AI, and I can
incorporate adjustments based on it in the second version of the patch).
Thanks,
Mark.

On Fri, 13 Nov 2026 at 17:01, Bulatov Mark <ms.bulatov7@gmail.com> wrote:
>
> From: Mark Bulatov <ms.bulatov7@gmail.com>
>
> In the qed_fill_dev_info() function, ptt is passed as NULL into the else
> block, which will lead to a null pointer dereference in
> ecore_ptt_get_hw_addr().
>
> Fix this by adding ptt initialization.
>
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>
> Fixes: 86a2265e59 ("qede: add SRIOV support")
> Cc: stable@dpdk.org
>
> Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
> Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> ---
>  drivers/net/qede/qede_main.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/qede/qede_main.c b/drivers/net/qede/qede_main.c
> index fd63262f3a..1aa30a0462 100644
> --- a/drivers/net/qede/qede_main.c
> +++ b/drivers/net/qede/qede_main.c
> @@ -415,8 +415,10 @@ qed_fill_dev_info(struct ecore_dev *edev, struct qed_dev_info *dev_info)
>                         ecore_ptt_release(ECORE_LEADING_HWFN(edev), ptt);
>                 }
>         } else {
> -               ecore_mcp_get_mfw_ver(ECORE_LEADING_HWFN(edev), ptt,
> -                                     &dev_info->mfw_rev, NULL);
> +               ptt = ecore_ptt_acquire(ECORE_LEADING_HWFN(edev));
> +               if (ptt)
> +                       ecore_mcp_get_mfw_ver(ECORE_LEADING_HWFN(edev), ptt,
> +                                             &dev_info->mfw_rev, NULL);
>         }
>
>         return 0;
> --
> 2.39.5
>
