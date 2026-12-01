Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B13606A325
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 10:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=menPnhz2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A7D33402B8;
	Tue,  1 Dec 2026 11:57:47 +0100 (CET)
Received: from forward501d.mail.yandex.net (forward501d.mail.yandex.net
 [31.44.14.17]) by mails.dpdk.org (Postfix) with ESMTPS id 8009A402B8
 for <dev@dpdk.org>; Tue,  1 Dec 2026 11:57:45 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-59 (unknown)
 by forward501d.mail.yandex.net (postfix) with ESMTPS id 973E5813DB;
 Tue, 01 Dec 2026 13:57:44 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-59 with ESMTPSA id
 XvkEw59d1Sw0-7UCtLTfJ; Tue, 01 Dec 2026 13:57:43 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796122663; bh=aqr8ctmFK9pw6km6j6y7kYQ6r/YVc93qwczEJ9kbKGw=;
 h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
 b=menPnhz2KgYyRRtIoNGyC1jfjqTnzi2UkVJrxektOBrasgxQm3LF/2RC2zR5bNrck
 Pxl9P0d3YoYKs8DuNuAfVgDZ/k3bAxeGsIvfM3WD8u+nIxtym/JSIdBBW/aaL5RBtt
 q24D1JuGU1a9Kiy1uveATKDBCYYRILJrAd/KiNpE=
Authentication-Results: mail-nwsmtp-smtp-production-main-59;
 dkim=pass header.i=@yandex.ru
Message-ID: <65025e7b-e69f-4483-93dd-3e689fc03554@yandex.ru>
Date: Tue, 1 Dec 2026 10:57:33 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
To: Nick Hudson <nhudson@akamai.com>, dev@dpdk.org
Cc: Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Marat Khalili <qm2k21@gmail.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
 <20261130163306.11116-4-nhudson@akamai.com>
Content-Language: en-US, ru
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <20261130163306.11116-4-nhudson@akamai.com>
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1




> Use LSE instructions when __ARM_FEATURE_ATOMICS or
> RTE_ARM_FEATURE_ATOMICS is defined. Otherwise, check runtime CPU flags
> before selecting LSE instructions for JIT-generated code.

Just to understand: so we'll have all other dpdk binaries build without 
RM_FEATURE_ATOMICS,
i.e. not allowed to use stadd/swapl instructions, but we still want to 
generate bpf binary code
that would use these instructions, correct?
If so, I wonder do we really want it, and if yes, then what for?

>
> Signed-off-by: Nick Hudson <nhudson@akamai.com>
> ---
>   lib/bpf/bpf_jit_arm64.c | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/lib/bpf/bpf_jit_arm64.c b/lib/bpf/bpf_jit_arm64.c
> index 4b897dccb8..8e17c21e8f 100644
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
> @@ -1031,15 +1032,14 @@ emit_stxr(struct a64_jit_ctx *ctx, bool is64, uint8_t rs, uint8_t rt,
>   	emit_insn(ctx, insn, check_reg(rs) || check_reg(rt) || check_reg(rn));
>   }
>   
> -static int
> +static bool
>   has_atomics(void)
>   {
> -	int rc = 0;
> -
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

