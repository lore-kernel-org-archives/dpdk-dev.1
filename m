Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1431606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=foss.arm.com header.i=@foss.arm.com header.a=rsa-sha256 header.s=main header.b=d3zUDxsS
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1EC4A401E5;
	Tue, 22 Dec 2026 10:15:48 +0100 (CET)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mails.dpdk.org (Postfix) with ESMTP id 6F3C6401C0
 for <dev@dpdk.org>; Tue, 22 Dec 2026 10:15:41 +0100 (CET)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DAEE9152B;
 Tue, 22 Dec 2026 01:15:37 -0800 (PST)
Received: from [10.2.197.113] (KDFJ2LQKPJ.cambridge.arm.com [10.2.197.113])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3F0A83F85F;
 Tue, 22 Dec 2026 01:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=foss.arm.com; s=main;
 t=1797930940; bh=A7vvY9+rJie8Ba2YeLwUl27GycbjIx4yvyJ615ASHoc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=d3zUDxsS3ugmG9xZyN/thqafBHgV6XscoRUjNPAzxjGnJzYJKp8bLRzZKWT5CkAsG
 kH2vpdE8zPShxU8lc7BIensu1kfMe9A3+VOaMt62GhbJn+SnX+wCLeZlNTIwsN4tnM
 FjdkrCdRif3gg/sI3uDB0Kyzui3erRJlsX+LrSw8=
Message-ID: <8d0998b0-f2e2-45ec-b537-ea7bb4069490@foss.arm.com>
Date: Tue, 22 Dec 2026 09:15:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] crypto/openssl: fix memory leaks and NULL pointer
 dereferences
To: Aleksei Oladko <aleks.oladko@gmail.com>
Cc: dev@dpdk.org
References: <20261219103234.8309-1-aleks.oladko@gmail.com>
 <20261219103234.8309-2-aleks.oladko@gmail.com>
Content-Language: en-GB
From: Jack Bond-Preston <jack.bond-preston@foss.arm.com>
In-Reply-To: <20261219103234.8309-2-aleks.oladko@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Agree this fix is needed and will increase robustness of the OpenSSL 
PMD, thank you!

I think there are a couple places where the code could be improved, or 
where we can more fully handle CTX_new() failures:

On 19/12/2026 10:32, Aleksei Oladko wrote:
<snip>
> diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
> index 8791186fec..813bc299c5 100644
> --- a/drivers/crypto/openssl/rte_openssl_pmd.c
> +++ b/drivers/crypto/openssl/rte_openssl_pmd.c
> @@ -385,29 +385,39 @@ openssl_set_sess_aead_enc_param(struct openssl_session *sess,
>   
>   	sess->cipher.mode = OPENSSL_CIPHER_LIB;
>   	*ctx = EVP_CIPHER_CTX_new();
> +	if (!*ctx)
> +		return -ENOMEM;
>   
>   	if (get_aead_algo(algo, sess->cipher.key.length,
> -			&sess->cipher.evp_algo) != 0)
> +			&sess->cipher.evp_algo) != 0) {
> +		EVP_CIPHER_CTX_free(*ctx);
>   		return -EINVAL;
> +	}
>   
>   	get_cipher_key(key, sess->cipher.key.length, sess->cipher.key.data);
>   
>   	sess->chain_order = OPENSSL_CHAIN_COMBINED;
>   
>   	if (EVP_EncryptInit_ex(*ctx, sess->cipher.evp_algo,
> -			NULL, NULL, NULL) <= 0)
> +			NULL, NULL, NULL) <= 0) {
> +		EVP_CIPHER_CTX_free(*ctx);
>   		return -EINVAL;
> +	}
>   
>   	if (EVP_CIPHER_CTX_ctrl(*ctx, iv_type, sess->iv.length,
> -			NULL) <= 0)
> +			NULL) <= 0) {
> +		EVP_CIPHER_CTX_free(*ctx);
>   		return -EINVAL;
> +	}
>   
>   	if (do_ccm)
>   		EVP_CIPHER_CTX_ctrl(*ctx, EVP_CTRL_CCM_SET_TAG,
>   				tag_len, NULL);
>   
> -	if (EVP_EncryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0)
> +	if (EVP_EncryptInit_ex(*ctx, NULL, NULL, key, NULL) <= 0) {
> +		EVP_CIPHER_CTX_free(*ctx);
>   		return -EINVAL;
> +	}
>   
>   	return 0;
>   }
I wonder if in these functions, we can clean up a bit/reduce 
duplication, maybe by using goto err-like pattern, and just having one 
free + return under the error label. If we did this, it may also be nice 
to set *ctx back to NULL. It's not needed for correctness (it doesn't 
seem anywhere will try and use the now-stale context pointer after it's 
been freed in this error path, currently), but it may be helpful to be 
more explicit that this ctx is not valid (freed).

<snip>
> @@ -1511,7 +1582,8 @@ get_local_cipher_ctx(struct openssl_session *sess, struct openssl_qp *qp)
>   		}
>   
>   		*lctx = EVP_CIPHER_CTX_new();
> -		EVP_CIPHER_CTX_copy(*lctx, sess->cipher.ctx);
> +		if (*lctx)
> +			EVP_CIPHER_CTX_copy(*lctx, sess->cipher.ctx);
>   #endif
>   	}
>   
Won't this cause a crash/undefined behaviour downstream on failure 
still? get_local_cipher_ctx() will return *lctx, which is a NULL ptr if 
EVP_CIPHER_CTX_new() failed. However, call sites of 
get_local_cipher_ctx() do not check if it returned NULL, and blindly 
pass it to OpenSSL functions (e.g. EVP_EncryptInit_ex()). I think we 
need to also add a NULL return check to users of get_local_cipher_ctx(). 
(I appreciate this is not a new bug introduced by this patch, but I 
guess if we are fixing OpenSSL error handling, we should probably do it 
fully).

Also, since we're fixing lack of proper error handling, should we also 
handle failure of EVP_CIPHER_CTX_copy() here? Per the docs:
   EVP_CIPHER_CTX_copy() returns 1 if successful or 0 for failure.
So probably in the case of the copy failing, we should free *lctx and 
return NULL ptr too.

---

Thanks,
Jack
