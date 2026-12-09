Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D1E606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 09:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=vRarLAyB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E804F4026D;
	Wed,  9 Dec 2026 10:45:22 +0100 (CET)
Received: from forward500d.mail.yandex.net (forward500d.mail.yandex.net
 [31.44.14.16]) by mails.dpdk.org (Postfix) with ESMTPS id F2F544013F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 10:45:21 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-98
 (mail-nwsmtp-smtp-production-main-98.yp-c.yandex.net)
 by forward500d.mail.yandex.net (postfix) with ESMTPS id A906A816D5;
 Wed, 09 Dec 2026 12:45:20 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-98 with ESMTPSA id
 BjOoe1viga60-FIggJnvm; Wed, 09 Dec 2026 12:45:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796809520; bh=YaPvNJsvNw55gJxyb6LQbZ1fD07W1XhNF0bYt4sx8jk=;
 h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
 b=vRarLAyB/TPCui0xymCSyfv58mWt1IBO2fNkJnKAtx8vy8p1BrqE7PFg017OpWJ0R
 ZmYp9xjr7tcXYp8sHSvwu7Ozl3i4gBl6lpPcjDYqQ/ANfMWd47P1XVMiaT5kT9EY4c
 E80y8lmtUB6K4+g0WGfLB9giAFxcCEZPrRJ/wxZw=
Authentication-Results: mail-nwsmtp-smtp-production-main-98;
 dkim=pass header.i=@yandex.ru
Message-ID: <c24dac1e-a895-46db-9e03-47f3ad74c77b@yandex.ru>
Date: Wed, 9 Dec 2026 09:45:10 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] bpf/arm64: select LSE atomics at runtime
To: Nick Hudson <nhudson@akamai.com>, dev@dpdk.org
Cc: Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Marat Khalili <qm2k21@gmail.com>
References: <20261203065412.26062-1-nhudson@akamai.com>
 <20261203065412.26062-4-nhudson@akamai.com>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <20261203065412.26062-4-nhudson@akamai.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


03.12.2026 06:54, Nick Hudson пишет:
> Use runtime ATOMICS detection when the build does not guarantee LSE.
> This lets generic armv8-a builds emit LSE instructions on capable CPUs
> while retaining the existing LL/SC sequences on CPUs without LSE.
>
> Generic builds already use compiler outlined atomics to select LSE or
> LL/SC at runtime for compiler-generated operations. The BPF JIT emits
> its atomic sequences directly, bypassing that mechanism. This change
> brings JIT-generated atomics in line with compiler-generated atomics
> and can improve performance under contention on LSE-capable CPUs.
>
> Signed-off-by: Nick Hudson <nhudson@akamai.com>
> ---
>   lib/bpf/bpf_jit_arm64.c | 14 +++++++++-----
>   1 file changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/lib/bpf/bpf_jit_arm64.c b/lib/bpf/bpf_jit_arm64.c
> index 4b897dccb8..ab799c471b 100644
> --- a/lib/bpf/bpf_jit_arm64.c
> +++ b/lib/bpf/bpf_jit_arm64.c
> @@ -8,6 +8,7 @@
>   
>   #include <rte_common.h>
>   #include <rte_byteorder.h>
> +#include <rte_cpuflags.h>
>   #include <rte_debug.h>
>   
>   #include "bpf_impl.h"
> @@ -1031,15 +1032,18 @@ emit_stxr(struct a64_jit_ctx *ctx, bool is64, uint8_t rs, uint8_t rt,
>   	emit_insn(ctx, insn, check_reg(rs) || check_reg(rt) || check_reg(rn));
>   }
>   
> -static int
> +static bool
>   has_atomics(void)
>   {
> -	int rc = 0;
> -
> +	/*
> +	 * Use LSE when guaranteed by the build or detected at runtime, as with
> +	 * compiler-generated outlined atomics.
> +	 */
>   #if defined(__ARM_FEATURE_ATOMICS) || defined(RTE_ARM_FEATURE_ATOMICS)
> -	rc = 1;
> +	return true;
> +#else
> +	return rte_cpu_get_flag_enabled(RTE_CPUFLAG_ATOMICS) == 1;
>   #endif
> -	return rc;
>   }
>   
>   static void


Acked-by: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>

