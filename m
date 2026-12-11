Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3A6606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sEtyv2Um
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 34A0940E01;
	Fri, 11 Dec 2026 18:32:15 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 265D040E01
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:32:14 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so10084785ad.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797010332;
 x=1797615132; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=I/WT98fFNc6ddS5cwD1J4TxJfg0cIpwMTUcSPvzLO8I=;
 b=sEtyv2Um4oSEMYclK9es5KF7NFoeJllwz93J3tmmagvQngW6SqLVl6AHJ4LnPXp8AC
 r7DEzgf4KLSYEuZ7ZAQC08zDppBavTuPnNmNbu4Pfs6LrGDHmgdK2pqfYplsEBdoyTUG
 bDG95hy1pTPtOrjneietzBYbBG/gWYYjrpilhr2v5ZgQSF186poQTvtkVxMYyXwHa+SM
 kBCqmbvB/PyAWBtOBF92a4LQOFCMHR+j9I4h5U/XHIjl6mBbOSq4C8ZdHnE1oO/wlTi9
 JzidXORTVjWg69Byv2OCBiB60yybtGfbxbBPXah3umFrD8JfwZL+BaTN3Yr9Bt8Mg6Zm
 oqDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010332; x=1797615132;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I/WT98fFNc6ddS5cwD1J4TxJfg0cIpwMTUcSPvzLO8I=;
 b=e51eGW1N08BQwX5lrcQoyt2S1ew3E4TsV0BWfY03UZ8Fyxv9zBal6fpGgsB/GiDjxs
 INGsMTRQ+3YnN1vKLNd/8M6Pi8rMtEvi6gLc3vfNyZPBaYNOo2YraVj7bQI1Ao/960d/
 1GM58+ixC7XC4fuKZ/j9TQw3WKdrxKqwge26IGfWV04ab+WNhF1o35PO7fQDnD0hDbXO
 mMEyFFYf73FiB1sMf94DxYlttSQZlrhKWCzFIIO1v/LMMy3QSMtjgJzwSH4GBMN2WQaZ
 kbqw6mrNyAt02wuueL5e/U4pYfd9iq90CCHIyZvddwHykFAF1tigrPxSPyCnEEiQ0vqE
 kGsA==
X-Gm-Message-State: AB4q+uGwgHOykb6qJAc+7bSMCaeS8p5gMeZFB9iAAaNaOkvNmwhLatM2
 QBNs2zjbpMR5RZyuWTe0F4ejkOOkRMYZsSpvGFs+U31h3jtgTW7c34ZF3JL9c7ht4aw=
X-Gm-Gg: AZFdTZdjjOfxAmJQ6kQiH2AL8e7aDaPSre1FJaa4zQyGHbMuIqORLJV0cCetvXi7wJU
 q0IDm7IBBUjIUMCApsMewUpEEtrp4hZTEZeNTffzC7c21pR/p8lFsfSX0J0row8ASROc7bnHW9z
 TOW1Rn3ri8XP83D4rG5vmVO9EyQoKAU+K29J3n//c1xstWLIJgrRCrxlA9+JSMsQL+8sI5fvCaX
 YljQ9fxEL4+NPNylmUtwH7l9cEVf/nIBUpF/uLk6zm0Hu+WfZvhdX4dXtP23WsAHDzx/AZCh8MI
 ovcdbXgObpZ7DJotpOHOd6UgcCjfFBzh6RbieiBBD6nkKBxr4ktkmiT8uyBn2ej1H0RGKuOtrvt
 g8phJrvueQx75MVqrSgUnY+6LmjUvW9tHhIvVBTfvgvmLzAAdkFXgOJzuVOVFp1Ec+VMf0kwBbe
 cpGbSnzH/20fPHnYNlp3m88Y13plOjgHhr8jGZSNlnxXt1MRSn5ANrrGEC9apdxkeAwL/sDFknr
 XyMnjcYlxqrOKgd3QI3zbXXMNJQ//9qsFd/j1XEj0grz2+nqYFDIESjntx5U6cjtTI/gYPuPKcV
 0WZF9tH5jxqLL1aMXYxJkmGTkXXhStDQkTuUnSY9t7r5qZ9qjXYmS0Iu/gEFMrBHq6LEVV4=
X-Received: by 2002:a17:903:245:b0:2f0:2361:6da6 with SMTP id
 d9443c01a7336-2f47b8eff6dmr36863285ad.26.1797010332447; 
 Fri, 11 Dec 2026 09:32:12 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d8d597csm22641795ad.4.2026.12.11.09.32.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:32:12 -0800 (PST)
Date: Fri, 11 Dec 2026 09:32:10 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Cheryl Bansal <cheryl.bansal@altera.com>
Cc: dev@dpdk.org, anatoly.burakov@intel.com, stable@dpdk.org
Subject: Re: [PATCH] eal: set errno when runtime directory cleanup fails
Message-ID: <20261211093210.11e72348@phoenix.local>
In-Reply-To: <20261211113618.1599123-1-cheryl.bansal@altera.com>
References: <20261211113618.1599123-1-cheryl.bansal@altera.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 17:06:18 +0530
Cheryl Bansal <cheryl.bansal@altera.com> wrote:

> rte_eal_init() is documented to return -1 with rte_errno set.
> eal_clean_runtime_dir() returns -1 without setting it when opening,
> locking or reading the directory fails, so the caller observes
> rte_errno 0.
> 
> Record errno in each failure branch before the log call, since the
> log call and the closedir() on the error path can change it. readdir()
> sets no errno at end of directory, so default to EIO there.
> 
> Fixes: 0a529578f162 ("eal: clean up unused files on initialization")
> Cc: stable@dpdk.org

Not sure this qualifies as something that needs backport to stable.

> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
> ---
>  lib/eal/linux/eal.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/lib/eal/linux/eal.c b/lib/eal/linux/eal.c
> index 278504237d..9d306d7eaf 100644
> --- a/lib/eal/linux/eal.c
> +++ b/lib/eal/linux/eal.c
> @@ -92,6 +92,7 @@ eal_clean_runtime_dir(void)
>  	/* open directory */
>  	dir = opendir(runtime_dir);
>  	if (!dir) {
> +		rte_errno = errno;
>  		EAL_LOG(ERR, "Unable to open runtime directory %s",
>  				runtime_dir);
>  		goto error;
> @@ -100,13 +101,17 @@ eal_clean_runtime_dir(void)
>  
>  	/* lock the directory before doing anything, to avoid races */
>  	if (flock(dir_fd, LOCK_EX) < 0) {
> +		rte_errno = errno;
>  		EAL_LOG(ERR, "Unable to lock runtime directory %s",
>  			runtime_dir);
>  		goto error;
>  	}
>  
> +	errno = 0;
>  	dirent = readdir(dir);
>  	if (!dirent) {
> +		/* readdir() sets no errno at end of directory */
> +		rte_errno = errno ? errno : EIO;

I would argue that ENOENT would make sense instead of EIO, but thats a nit.

>  		EAL_LOG(ERR, "Unable to read runtime directory %s",
>  				runtime_dir);
>  		goto error;

