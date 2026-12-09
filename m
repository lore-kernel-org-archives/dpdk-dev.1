Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E79D60A260E
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 19:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fdienbch
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CC08C402DF;
	Wed,  9 Dec 2026 20:34:37 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 6EF074028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 20:34:36 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce16b3e3f93so608247a12.2
 for <dev@dpdk.org>; Wed, 09 Dec 2026 11:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796844875;
 x=1797449675; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mwow1yZ9wRWeddv4Gn0desg6fUUTc2MRTAVQU3M4vmc=;
 b=fdienbchH5u2FeR+VThHBcMzuJFtwlEzKQ7EAjA584EeQwKFpzCvQ5vl/IhGYMjPoZ
 M8s1mYZ3aH/RetTQDEhrn1U1Baa0uyqkFqEjVa+gGbW6o1+CXc0vhJ3DFrbjzlZuprOS
 Rp5HCzVTQ+9QvH7zKGEqW83TTlQwT99ZQxecMm7UL8kXcQ6gxZfGZ4ZMA+vytu9STMU1
 utAPc8ennjgtFIuYzjEJ5FFhb4wRTe7qG58Vm97QBCZZc9jgiLS8pMLfY9PDP2Uqu/N2
 F9+gFZK8rxmB4ZP72ttczax2qj3dfr2nqP6SE1X6hb4Hwc2MuDY7XLIWKNQHa8vLX3bJ
 bAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844875; x=1797449675;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mwow1yZ9wRWeddv4Gn0desg6fUUTc2MRTAVQU3M4vmc=;
 b=VvxaEeHVsr8YqI8OfOWfzGSxPNXL1JP1vv3ZmblErcyo1/C8bknR0B55z+qi0YzNC6
 +kSE5F1b+WgAw2r1/Vscc+/sdnrx7XpFJq0bBEisg04hvkRb7+qK+ROwWcoGYx1lCS5a
 jFRhC/IVFBBYGRg3iVavFltlby9jJ63xW+PQ3Va4TIhv9CXfQeS/Vca1ahdn9UYyloqR
 UmdSZVZX0Fu0X1CjKd5jZfUWDdWpLAePsRHE0KcMWzkMRQkZ8GdRmX0/xwNNJmSe9xKh
 dWsMZqz+qsdMuxbzW2RVt3BY497G5k8xO+4z/3nOi0rj4zE5SnhANiEANg0mL3MCWJV9
 2uMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHCJyaVOIREq9I/9guDXIBFJqGYhXwzq1YSm67HXGbibvnyg7fszUJpxWLDZZJSvcFkgbM=@dpdk.org
X-Gm-Message-State: AB4q+uGuJBxrZcUcNw3MCDisL51xQzULWZB/uw02UBassdiAnV/bZlpe
 WgPc8tfVrb7L9NDwj1VFF/gu33BApSwUsOMWDNyxbJSdaC35XRT9TKL/SJyVASd7DWw=
X-Gm-Gg: AZFdTZfXcEuGFb6If8+3NbzDKOpF4ZEnkTyxuyMofrfc5Gq6sHP3l1bQK0F9KMMP+Ky
 ihCvdLLvMT0R9VUUe4sgT1jE5XZ5x3Hu4Xfgjg9wRMTvukEIEVsnjqOHN88pLv40EqbiHEntgaf
 p75A+4rU9DmL+MEMIJWj/g/jCXdZSRYF52Xiw31S1/RSxk0XrwdA2JWW027sJYZHHKyOve7sbOk
 HV6lLM9et2nmrP9RPVrG3cySQe8lYCSVYEjiDJIeAD+QiyD9jzzHI8nQV8bGDI+Z2fvdppXX0l9
 SKA1aKAv+2YRq7YgjTjLXsd4fd4lQZ84t403njw11d5ldSfeQ7o4gbqslwod6EULBOOqhfzjwDa
 61uopVkpZ/LPxW0IGBlCHVFg74FCLzuVz38CkrrUTnwZNAHXY/M4d6RqxJ2rzvmUcFSDQ5Q9LbL
 X1M6+whWd7/LXQwA+HsQADkbbBeWRxRaHl9KrUPx3FsONyabijSxvl5lxl+Udy50UomvHR2H54J
 yc1vuqjcDG8nFbQmvnkD7n7qd9P2NSC/B0mVMVJMDo4i2lP77pAa0cM22r8LZoowCuqxyp1pQoN
 PYcYkuRnPRKJH17iXIEkZxMHN9wKGdRdqqaCfFX3he1XUnXAC5PzzwdILRrM1selBnxb0w==
X-Received: by 2002:a17:90a:fc47:b0:3b5:834a:e1d6 with SMTP id
 98e67ed59e1d1-3b86f85815amr4055455a91.63.1796844874820; 
 Wed, 09 Dec 2026 11:34:34 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d258e57sm562177a91.10.2026.12.09.11.34.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:34:34 -0800 (PST)
Date: Wed, 9 Dec 2026 11:34:32 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Yipeng Wang <yipeng1.wang@intel.com>, Sameh Gobriel
 <sameh.gobriel@intel.com>, Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>, Pablo de Lara
 <pablo.de.lara.guarch@intel.com>, dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH] hash: fix C23 build with Clang 16 and 17
Message-ID: <20261209113432.459e1e44@phoenix.local>
In-Reply-To: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 19:04:55 +0100
Vincent Jardin <vjardin@free.fr> wrote:

> s is the misalignment of the key, which the header defines as 0 on x86,
> where it does not matter: "s == 0" is then a constant, of type int as
> any comparison in C.
> 
> As the right operand of ||, Clang 16 and 17 report a constant that is
> not a bool, a rule of C++ that they also apply to C23: but an application
> built with -Werror cannot include rte_jhash.h.
> 
> Fixes: 49361c3f3cfa ("hash: remove duplicated code")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> ---

This only happens with older versions of clang, not reproducible with
current versions. What version are you using.

My concern is that it is not worth adding noise just to work around
a compiler bug on an old compiler.
