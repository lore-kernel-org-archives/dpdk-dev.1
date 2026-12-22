Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6928606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 16:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b3OCgBk0
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8C4CE401CC;
	Tue, 22 Dec 2026 17:55:22 +0100 (CET)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by mails.dpdk.org (Postfix) with ESMTPS id 5B7A4401C2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 17:55:20 +0100 (CET)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f743644693so6618705ad.3
 for <dev@dpdk.org>; Tue, 22 Dec 2026 08:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797958519;
 x=1798563319; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gDM+LmabItgVaQhkicCAQGvhnsGisPge8fe2b7JtrTU=;
 b=b3OCgBk0RXjYWxTnakPehIBF6A5mJsCio+ObIekXXszlmvkq8zTag21JpkgWrUuC+H
 pWX9ClZ1G6sYLYl/6Pf9+Itkis2D79HJJocJrniEpg5EY7zxbFRXvFsxcHe4rtaa6CU1
 cSx+Hu9ixKdCpZQAwWwGW1sP4YDZNphwFKnRXfhPiW6p17cUShLT1axS0OYbmd4BIdP0
 NHVi9yFCLgYu8MDvf7uVdA4q789+/cvwvUJ7vJyi4LpGNm2Zqcr98dupwU410Kv3beN/
 fl7Hef+oWhA28hW+cJzTQ/nw7s0ervJPEcl5OSHSv7nbua8VSwQ1oVwwOe61hQZChd+T
 jFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797958519; x=1798563319;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gDM+LmabItgVaQhkicCAQGvhnsGisPge8fe2b7JtrTU=;
 b=0PT4M3Ke6tH69z/hgdJAk4EJ3MAaK9aq/HQDOe5c7vKuq4lTofcpvY7QmrK4f8Emqr
 eGprq0Z/S8kTROEen7jOr9ZDjmWwRN8sZxYuB1UgotCQ+YjJJY5sml2Mq0E400CyNmh5
 Cw0W/I0rIYKKTNaF/myqUS+5fSLnl/TTwCfisLtP9KbcfJrRntDo1KxV3y75rxf05Ehh
 FSLRT0/VCb9xJPzgVipN82o7keSlSM5xpBfQbgsMco/hPPtkanze2PhzjzikZJoU3gPb
 FQuFYqkX3aY4Sj/8O44l8dOH3rPkk1uyM4WYMbddyKfvHk7EfjWom+oQOPZ/SdaRdafy
 fNXw==
X-Gm-Message-State: AB4q+uHYpO9O8JnABGza41QqFCn71vSU3nkx86PAdI6HzaWq8qLY2mtn
 thzUiDE7OjrqYzMHt7auOm/oQg8zchMKlSgsJZsNN03TIssSfYHP2k6Jr8o8d1BdXT4=
X-Gm-Gg: AZFdTZehPAaQsB9YWZHfRfzIeUkQlXK14vbfoGWcoIE4c3oDDvGj8v9Ke8+sxq80uKP
 FxgpmnVe0DdKr3q+3DhGutIb8BDakSWSWDeDIf/ztxusxABeHtMyLv7R9d5r6xFl9FnCxZj0vMt
 4518rJcLqsOAwCFX2Q7CddXLKB0+1sp9ZVNDuiEmAvYEsc6KF7hD7rk4bmxW1dWqfKjPNoiRh76
 5F5mFnNGH7aOyKvraqIG9VFEqigafkKVKJovBkvJQEf+r0MZtnABTBmzXnv2XiCnc2zllkBHfy1
 uwRs5NVBacJ6rbxe0X0Wm8LluR44sJVPS31PFbZBfRrkDLFSI3g7GzVxfTKik2gVo3mXS3b+2YX
 uivhdMru4ZaNrYtG28Eon1D3Y5Wv+0SCoRSiQSWRCjju/R2TcGH6Y3A3kwV4P6RiiJ6RMSpxUma
 1KLacCSDLFPxixlFtshQt2G2O16B3CSSYSrhztgN3uCAT8L9nCxaVImFNQmEb8tjFRzTQpiEKSq
 czh4DxLc3kEMjL9Qq2Sm/6kE+u80Hbxl94rzjFS1EdsTkBZcRx5qAYrpskm+BOBo6iHD2Nw7qIe
 T1C2Yesv2dihyK0jBFWZqmm5tJyVBUKjVyFqb4kYD5GmpH1C/X1OMiEtRuIIgo8L+Gr7VN5PeR5
 bSrvGfi95TYZ8xcVx
X-Received: by 2002:a17:902:fc46:b0:2ed:38c0:332d with SMTP id
 d9443c01a7336-2f7722fdd3dmr23405495ad.23.1797958518597; 
 Tue, 22 Dec 2026 08:55:18 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462530e6sm8838228b3a.26.2026.12.22.08.55.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:55:18 -0800 (PST)
Date: Tue, 22 Dec 2026 08:55:16 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Linda Wang <linda.wang@jaguarmicro.com>
Cc: dev@dpdk.org, orika@nvidia.com, aman.deep.singh@intel.com, Joey Xing
 <joey.xing@jaguarmicro.com>
Subject: Re: [PATCH] app/testpmd: fix cmdline use-after-free on SIGINT
Message-ID: <20261222085516.798a81dc@phoenix.local>
In-Reply-To: <20261222071009.812-1-linda.wang@jaguarmicro.com>
References: <20261222071009.812-1-linda.wang@jaguarmicro.com>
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

On Tue, 22 Dec 2026 15:10:09 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> The signal handler calls prompt_exit(), which quits the interactive
> cmdline object through the global testpmd_cl. A SIGINT or SIGTERM that
> arrives after prompt() has already torn the cmdline down with
> cmdline_stdin_exit() reaches the handler with testpmd_cl still pointing
> at the freed object, and cmdline_quit() then touches freed memory.
> 
> Publish the cmdline pointer with release semantics, clear it before the
> object is freed, and let prompt_exit() quit only a live cmdline.
> 
> Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
> Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
> ---

AI looked at and whined about not using DPDK atomic wrappers; which
is what checkpatch will complain about.

I looked at and saw that it is impossible to call prompt_exit()
twice. The first signal will reset the signal handler.
Also, I prefer not using atomic's unless required.

The combined feedback is:

On Tue, 22 Dec 2026 15:10:09 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> Publish the cmdline pointer with release semantics, clear it before the
> object is freed, and let prompt_exit() quit only a live cmdline.

Error:

The atomics are not needed, and checkpatches.sh rejects the __atomic
builtins anyway.

> +	cl = __atomic_load_n(&testpmd_cl, __ATOMIC_ACQUIRE);

signal_handler() resets SIGINT and SIGTERM to SIG_DFL first, so it runs
at most once. The only case to fix is a first signal that arrives after
prompt() has freed the cmdline. Clearing the pointer before the free is
enough, and cmdline_quit() already ignores NULL, so prompt_exit() does
not need to change. In prompt():

	struct cmdline *cl;
	...
	cmdline_interact(testpmd_cl);

	/* signal handler may still run, do not leave it a stale pointer */
	cl = testpmd_cl;
	testpmd_cl = NULL;
	cmdline_stdin_exit(cl);

Warning:

The bug has been in releases since 23.03, so this needs:

Fixes: f1d0993e034e ("app/testpmd: fix interactive mode on Windows")
Cc: stable@dpdk.org

Info:

Pre-existing, not introduced by this patch: a signal that arrives
before testpmd_cl is set (during --cmdline-file, or auto-start) only
sets f_quit. prompt() never looks at f_quit, so testpmd then sits at
the prompt. This could be a separate patch.

Review-Result: ERROR
