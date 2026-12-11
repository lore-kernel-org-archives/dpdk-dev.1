Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1A7606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TvB+IwJT
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8C647402DE;
	Fri, 11 Dec 2026 19:00:42 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id A867240268
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:00:41 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f01f296937so10684305ad.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797012040;
 x=1797616840; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=n5vOcGtzdXJKZWtKt3hf2W7wHiYxsKXlWavbMiUrMVI=;
 b=TvB+IwJT9xHPpwtyS3l2fcwpzcv18W8WxZjyWIjWXVzi9eHJg5dHtndDva7o2c8+3E
 spq0tql7nQJIRWdJX76o0wm+sQWMdo+A+ZW9ul19uJuG53K2jfVsCzElirgP9jiFb28b
 FOKAMyqgmPa6U/EyEWD7dh5vlxHNLqIpoCxk0/h9rkIV0/Qy+EUCB/3JbUlt1iwTWyp2
 QJp6DM8Qtb91Y/VuAUTTvnBnbvKvcqDZsFoFVjtNmE5Xam/+vIYQggJrDgODVebPV4sF
 rhOvg6Jo4AYi2WXnFTJvqf4xSvIudLeqTuPucbveFdKvyZswAyedX7SKfnVHlALyKRcs
 5kKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012040; x=1797616840;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n5vOcGtzdXJKZWtKt3hf2W7wHiYxsKXlWavbMiUrMVI=;
 b=ydiJkppIgKXl1EDxDmdMHT/uUrhnezvPcXQo4keB4P5jw3dwls2aGDRTumvs++hm5n
 e8SpIxkWOV+Gzopm2/f0UVcU8Eun2bTebd5broTZvxfzWk2mMATehzuhoW9dhXNclJR2
 cGoiI3K76zNW8GFXlSuiGDyeQsoPnZrcpstOxQeoK5j85+dhS68E7hO3Xq/0e2ww6iVc
 T9Df5qwYidbJD7V8T4ykWYUXrHmFmM93ckqzzIETagSEpGBu6Y6GwhnIzNwPr2kPSnyo
 bv/BhPNRkr65SYQ97Bgbeo7S5OqqV2Tv/OfJrMbV1X7fhj98Y5a4NyNASEVK0Y27bfcd
 e4Hw==
X-Gm-Message-State: AB4q+uFVH/Jt4btbDjkXhZP/X1Gp8E5tAMi5cRiVpuPCRB6t+W5nxlge
 6gRW42UMotdefIQgUfJNlZQbGZccCvLFQlvCHPgpUJG6GIl4uIk7ha8bxfazr+YIHwk=
X-Gm-Gg: AZFdTZd5iRWbb1/EuNlXC/wQ6bQa+pBSlOgGXyxZ3iqctOZbi0lh+qC4/++vdcnJYdY
 lsoaY/B0OXcafsiwtcE6wt0zePuckxjwpChtdDBf9YM5GwNigdzxpRrBq1jvgUIFWwrwnaewxdC
 704O7o7KXSvE5K8a3rYGStO5wHRS8l0IVvvkzM2GxhlJd5zVv1fiLkWf4UcYDAdyQHTQWn4jJgW
 lj3IvG+7EVLVDAIL9RLHNcLF0yzySYttxM6qfnjsUzd3KpaoJXIVq6K5SepJXk3qi0U7Q92DzO7
 SrifSeb36FTI2v/aUN515gQW2T1k1evMKYFmUDqJjBvhiw/WRNpz1gnatsC1q618xTxL6I8AslV
 zNJ2i+fFDiNqrbu5tygL3rcBlj5oPd1mJ7MQ9e3Tt9AhssVJN+gmoekNNfBf0EiKi+rhgd4apqT
 BMfbC+LoNphkmO/Gb6+EKMtnwlS2tEImDiAFK1zXmHfGTJQH1OihVC+bS8r1h5dLNNMN0sTmcCc
 hfve8j6cUyfMZ37jxO7pmfwdbW2OREcp/Ccsrjil5qIUKRj81fiUZoepVwL+j7N+ycsb5tj1buH
 h61DP658vAuB6BoZD5V+6CY6lQW5bf0w9f4XF60EJHc2qZ8rXafMU8tdWs1HYAdhVDRjOlo=
X-Received: by 2002:a17:903:1aee:b0:2e9:8ef0:cf6c with SMTP id
 d9443c01a7336-2f47b9fbb6cmr38470495ad.26.1797012039742; 
 Fri, 11 Dec 2026 10:00:39 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d976640sm22956855ad.18.2026.12.11.10.00.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:00:39 -0800 (PST)
Date: Fri, 11 Dec 2026 10:00:37 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Cheryl Bansal <cheryl.bansal@altera.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, arnon@qwilt.com,
 david.marchand@redhat.com, stable@dpdk.org
Subject: Re: [PATCH v2] eal: set errno when shared config init fails
Message-ID: <20261211100037.5e84b05d@phoenix.local>
In-Reply-To: <20261211113445.1597286-1-cheryl.bansal@altera.com>
References: <20261130150902.2562849-1-cheryl.bansal@altera.com>
 <20261211113445.1597286-1-cheryl.bansal@altera.com>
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

On Fri, 11 Dec 2026 17:04:45 +0530
Cheryl Bansal <cheryl.bansal@altera.com> wrote:

> rte_eal_init() is documented to return -1 with rte_errno set.
> rte_config_init() returns -1 without setting it, so a second primary
> process fails the config lock and the caller observes rte_errno 0.
> 
> Set rte_errno at each failure so the caller can tell the causes apart:
>  - config lock held by another primary process: EBUSY
>  - open(), ftruncate() or mmap() failing: the errno of the call
>  - secondary process cannot map the config at the address used by the
>    primary: EADDRNOTAVAIL
>  - primary and secondary DPDK version mismatch: EPROTO
>  - primary process refusing the secondary: EACCES
>  - invalid process type: EINVAL
> 
> Document the new values in rte_eal_init().
> 
> Bugzilla ID: 2156
> Fixes: 4e8854ae89fa ("eal: do not panic on shared memory init")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
> ---

Looks good to me. AI review had minor feedback.

Subject: Re: [PATCH v2] eal: set errno when shared config init fails

Applied to main and checked post-apply Linux and FreeBSD source. Every
-1 return from rte_config_init() now leaves rte_errno set. The one
path the patch leaves alone, eal_get_virtual_area() failing in
rte_eal_config_create(), already sets rte_errno itself, so that's fine.
rte_errno is captured before close()/munmap() everywhere.

Warning

This is not critical enough to backport. rte_eal_init() already fails
correctly and logs the reason; only the rte_errno value is missing.
Adding new documented error codes is an API behaviour change, and that
does not belong in a stable release. Drop the stable tags; the
Bugzilla ID is enough to link the bug:

	Bugzilla ID: 2156

	Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>

Stable maintainers pick up commits by their Fixes: tag, so dropping
only the Cc is not enough; remove the Fixes: line as well.

The refused-secondary case reuses EACCES:

	if (!__rte_mp_enable()) {
		rte_errno = EACCES;

__rte_mp_enable() fails only when the primary has called
rte_mp_disable(). That is not a permissions problem. Also, open() of
the config file in rte_eal_config_attach() now passes EACCES through
for a real permission failure. So the caller still cannot tell the
two cases apart, which is the point of v2. Use a value that nothing
else on this path returns, e.g. ENOTSUP, and document it:

	if (!__rte_mp_enable()) {
		rte_errno = ENOTSUP;
		EAL_LOG(ERR, "Primary process refused secondary attachment");

 *     ENOTSUP indicates that the EAL cannot initialize on this system,
 *             or that the primary process has disabled multi-process
 *             support.

Same change in lib/eal/freebsd/eal.c.
