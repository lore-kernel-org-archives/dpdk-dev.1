Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517EC606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qujKyxd3
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4D7FF40E28;
	Mon,  7 Dec 2026 21:00:50 +0100 (CET)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by mails.dpdk.org (Postfix) with ESMTPS id D5882402DB
 for <dev@dpdk.org>; Mon,  7 Dec 2026 21:00:48 +0100 (CET)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so29325095e9.0
 for <dev@dpdk.org>; Mon, 07 Dec 2026 12:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796673648; x=1797278448; darn=dpdk.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yryBXpMgfCDUnkKbV7wjdr6XRSGjQJr+18FidCmMwYE=;
 b=qujKyxd37uJyYNe1lbxYy9Q4z8BSLqKGeg9XA3blcdK2hSBDnmssuBVrxOOhVKw8rX
 vz8zXIseG4VhAGEcQRAXDXGPiyfjYRF8CBnZMjudGUPiVM+DtUTLB/n/SUWjdOwhkSEu
 cJdgPzBDD8Zl4NvAWbAPV2nknL7uXs7wCB1LU1xapfJdEQkWN6dYuQqfIz9e5jCJX9Ms
 IwaDPMuXFe0eyCJTg43wuK4gOel0jZLf3Zi8UnyFYKzdL/9Byl8bmCl7AK1MwGUkWz9R
 M8A2KzL1SGejzUHEnLOOjPeApD9N4ON05HrBTT7jyuj9ZQDQnBI68cZ1IpWoMxMM3fq8
 cC2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673648; x=1797278448;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yryBXpMgfCDUnkKbV7wjdr6XRSGjQJr+18FidCmMwYE=;
 b=TKvI8jtQ+FcR+iR17+Ckyv3ki9u6BQzKcy7aLPECsxbQNUYTE0AOCyo0/76zMfJgf8
 y+l6ogbxfSNoWkt/vBwnE5UoZQLEv5K/d/yaSRqCcK3nCn2s+o1fiOHSKUNO8AANRrfj
 00Tl5nuV0n98ct+HWv1Vmyd4Tszxxka/VpXhzCnDIQ0KGUQOdzY3K5CkRoxxWkxcC0XD
 3s+X6wGEBIM8iWZ3EN7CwofXN2kd+FVMAqrPn0ybW68YCZrnUoKT7ytzcWaf/xGHvJIF
 iKxRwT2RQCJZFE/oVUTESzorTalTUdyxckC5loT5OBh8Zd7F4tLns+YtBN48fnd8SDzL
 69vA==
X-Forwarded-Encrypted: i=1;
 AL+hErHFintWLi4la1gWGWgevvlAUfTWxB3tx9neUPbXpHyl+BAaycW+Q3n3w2GtOsoOM+yHWSU=@dpdk.org
X-Gm-Message-State: APuU4Z9/MRnGEytgrEwHasPB8qDzrf3okrsjCqS7z3FHq9kudqjE8Zqb
 kfBs0boeHimU1+BICk43oR+Cgu5dPxago1yGIS45zJTodQpTJEZkyMS9AWXHEw==
X-Gm-Gg: AZFdTZe2Yqzdj2atSXpul5OnQkH209EcgM61Jlo92utW60crBQ5TWgBnNzqCkAMGz3X
 5aUyXsR1dCHhUIANQCFNx5/uszSTp0PchcekX0ExTLVtnSPRgoJhxlgFKXe8tPa8xDXcjb2iajG
 BXQ24rD4+xd0rr2kCKu+lmYbEq9QvkIHZp46WR5Sjt2W38jC0bexenesuHTUoA9Fd3+n02xzr5W
 2A/fXdSMV4K8hGRUI55NPYv7i8FFvHuGB4F2kN+lBL2Pn/yXN+zfESjAMINa1UXCLKTEKjJX2jR
 sDJJz8rQhMke0rit1cBYRA23f5LrTQjk4XNZhE2ME2pb0bnVGsQ9SDYeNeNmV82aPpJSMV3WUwk
 uzwwmDIupyVO+T2TpMMX98VMJcSaLF7y7sUnYlR5FuqHOWhMdgDkh0lrWrW77zeof/oN7hny153
 rLJ0gVDSMp9SvpwdlYOmrTZr4SXfE3M88oG6tlwxHKR4cjv5Ub7ARQVT8n0tArRC4rQNaIcYKMK
 NgEa4uC7PjxghtCcJ1whLNOGJQ+Nlvgw32ViGRIA5UTeSi+cvevskI7S223JFL0S0z8U2FVFXiR
 9We6pgpopsjCdQzr99Op+UE=
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id
 5b1f17b1804b1-4bbeb8eb88amr196999435e9.20.1796673648268; 
 Mon, 07 Dec 2026 12:00:48 -0800 (PST)
Received: from [192.168.0.78] ([80.233.39.64])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bae488sm14301225e9.4.2026.12.07.12.00.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 12:00:47 -0800 (PST)
Message-ID: <862cc1eb-1ede-4226-b0e1-fdd992a7fe58@gmail.com>
Date: Mon, 7 Dec 2026 20:00:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] bpf/arm64: select LSE atomics at runtime
To: Nick Hudson <nhudson@akamai.com>
Cc: Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>, dev@dpdk.org
References: <20261203065412.26062-1-nhudson@akamai.com>
 <20261203065412.26062-4-nhudson@akamai.com>
Content-Language: en-US
From: Marat Khalili <qm2k21@gmail.com>
In-Reply-To: <20261203065412.26062-4-nhudson@akamai.com>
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 06:54, Nick Hudson wrote:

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

Acked-by: Marat Khalili <qm2k21@gmail.com>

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
