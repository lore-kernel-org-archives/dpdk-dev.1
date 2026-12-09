Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E2D606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZ+aeWJ0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0DBA340698;
	Wed,  9 Dec 2026 12:06:03 +0100 (CET)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 5AB874026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 09:36:39 +0100 (CET)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c5552e47aaaso79468366b.0
 for <dev@dpdk.org>; Wed, 09 Dec 2026 00:36:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805399; cv=none;
 d=google.com; s=arc-20260327;
 b=EMLxkTbOl2ZuwFGz/uh51H6Ama/gRYiCC0LD9/5lFI4sfIdUYNyvlwBD7a8AWB53v5
 nEcs9My5UUqUTw+Wev9QjpUw/fmjaqSiUYlXpglqfVb5G/jxXydAtNVrBD/pbRB8mWNq
 kDnwvtuGsZ8HaG5Drl09GQjXKpvHzAUEPlvT1IxrmYhKpMDCaw6awXUv88zsDdjrnuyi
 Tv8ZnqolSfzuhQaoW4xuI+e8wzyC3lIPAOMpmJgx8h/tiz9e4G7RjQ2nfUkPBgC2AM+c
 qVHqGP3fULOO7a+1vMpNRrEb5NBK5PXVMnjDLuCHLj51IVYqetpkaCgMHqRzB5EaUMvr
 HXuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=3YEUutbPZkah8+xlU289BbwWlpp/WqY+z/Shjf7EBqk=;
 fh=p7v9B5daEvMo7L8idpnfeYFywFSZBtbiTWRZ2Edk+Z8=;
 b=n3DEgsEhKSEfMHMY7U4wvUgn/IMt1hngqBghzdcpHXGEs2B3Q7/h37PgTsja5qOfJZ
 l+CMNL1Es1xRCq2lqpArEBrpZOo0++c79Qo7Q+rMHhpGEPSHf0nbphmdu3IyEzEH6ik3
 tmTvVUDoAqM7NCOdWm/tF6PN47co8RfLPdoT04LlwdCa7ttRHWpNLd9uiA70Cf5QlHfe
 CBMgYTQy9XNXj6lV5pJPXiaUQ0hBmSEwgqvby4y1rI1aow2BBnHaNib+yXl6Mn+ceKjk
 btGlip5FpPdbTMEB1D+K3bj5a/jeVQ4ixsXea8i2QqDX4L0g5+O3Kp8oSqCTrFh2EiC9
 DgqQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796805399; x=1797410199; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3YEUutbPZkah8+xlU289BbwWlpp/WqY+z/Shjf7EBqk=;
 b=iZ+aeWJ0Gra9lIuOZezJ+zkfwxEEBS8JDZLQUTQxcA1uERnQ4abZyAGU9IjQz4CuXI
 PIoBVXkvuvj+l8Phd5ZH/x2st4c/Grjg9w9z9jGNXwJhwn8M3itgxLSuN601zqHh+Yl8
 1L3ke2MZrdvbsP4FFjvCKco1AoCCtBfZhSwi8jShX0zlpd6guHyQVU4HnD8ML1BZruyY
 GG962xW1prYjSiufrZiBNvysDR/0phMAVnZe6ZueMGM+WPU4UB9fSRpXiq81I3u03HwB
 uhnCJPFDFmh3tsGOXBT/9ZKnd/USToq4/q7TfnizVW3wEzk2AwKCr99n87ppEnGhruh9
 KD2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796805399; x=1797410199;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3YEUutbPZkah8+xlU289BbwWlpp/WqY+z/Shjf7EBqk=;
 b=vojuL0E1EMOqCXZz9lPkwdVbnGNoqLWLQt7s7vllvUICvX0rwZonYmXIuDgx/nFq/w
 e6j50RVvlc0K4Dq9eGTj4HHnfUDWwYJDTbodnoYykX1KGyk1UDZw5GyccKRiet665SA1
 xOoDfjnMlZRm95bHQlDOOWI+3Qw42oCTjyLqjdshIP0bOaIfENkArDJGqHfXVeBYVUG7
 FnkTYlx4PVEQFUq8hxuBel31Tlz4HvmUJipphfK94uAtA3Bj3nib+ZYI9paOlP2HNB01
 s/V6CFzNbxuF/hWZphS+FsQ7vSoAS05FCaxNX3MuFRpO+C35ahW13KkjOH6gSFxJwRgF
 qGOA==
X-Gm-Message-State: APuU4Z/H9ppplSlD6tFHnmv3fePym6bJEI6pikKhcMw+0KCvSysmrZ6B
 p/EtOaxxWv5jeL4oaE9YRpgX+rNTAdE4jGCMkmbLMyOwayh+Q6DMZ0K6BGK5S9tHpQLJP7NT6OO
 w6wwuUzModor/voQYgEfr1mVlSR6RcXE=
X-Gm-Gg: AZFdTZfsP5mpu39alJB/CoOv+Kgar4iuvpqidXei4UAuQX3PJevc45VcjlLCkcuOSpT
 b0uwho7eCE+s/Smj+iOtkH1D9bsvlib/XfZFHBl1/XPZZa9/yIUn3eRToiPJuQuoH1yC+mv/ddO
 vfS47qjg9DJtnYSrj1BWXDgjVNVM1idTK48Q01+HW0pgqy8hrzfy6YojpS5RePcVsycH7ga4Qxo
 kVG33K89CjO0xjlfj7d1JEYbLANDQgFsX4qjW8W0BTWsTCjCZE6LhCnsjON0TKjvjZKkePWvQ0W
 3IoRjjwXxGBz5ZLQN2vafqcNzSC7W0q6tVYvEl2mc0P5UjROi5ljmYxHvEnK8dMQT1SZlkzP8BE
 QgBIZWXd2iwqLadtw4uLasM3Ufx00as9o6iGMxLq9QEfB3dG+4txhgkr1OMC4jOwfYBo=
X-Received: by 2002:a17:906:c304:b0:c51:2583:78b9 with SMTP id
 a640c23a62f3a-c55961d2d4cmr102700066b.34.1796805398461; Wed, 09 Dec 2026
 00:36:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113143429.6366-1-ms.bulatov7@gmail.com>
In-Reply-To: <20261113143429.6366-1-ms.bulatov7@gmail.com>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Wed, 9 Dec 2026 11:36:26 +0300
X-Gm-Features: Aa3M54rZLMihCeQW9GuFC5BoK5H54O8RV10qTbSOmkeFP0WB-AmWw-n4a8xzD_U
Message-ID: <CAEyM3Y0WgRTmaD0G-=cdcjRyYB4ru9dyU=vLqb_9taXUizVPgw@mail.gmail.com>
Subject: Re: [PATCH 25.11] table: fix no cast overflow
To: Cristian Dumitrescu <cristian.dumitrescu@intel.com>
Cc: dev@dpdk.org, stable@dpdk.org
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
version 2 of the patch).
Thanks,
Mark.


On Fri, 13 Nov 2026 at 17:35, Bulatov Mark <ms.bulatov7@gmail.com> wrote:
>
> From: Mark Bulatov <ms.bulatov7@gmail.com>
>
> The sum p->n_buckets + n_buckets_ext fits within the bounds of a uint32_t.
> However, multiplying this result by bucket_size causes an overflow.
>
> Fix this by using type casting.
>
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>
> Fixes: fc972a1305 ("table: rework 16-byte key hash tables")
> Fixes: ea31510376 ("table: rework 32-byte key hash tables")
> Fixes: 36842d0aee ("table: rework 8-byte key hash tables")
> Cc: stable@dpdk.org
>
> Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> ---
>  lib/table/rte_table_hash_key16.c | 2 +-
>  lib/table/rte_table_hash_key32.c | 2 +-
>  lib/table/rte_table_hash_key8.c  | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/lib/table/rte_table_hash_key16.c b/lib/table/rte_table_hash_key16.c
> index 5b69106dd7..99ccf3f549 100644
> --- a/lib/table/rte_table_hash_key16.c
> +++ b/lib/table/rte_table_hash_key16.c
> @@ -394,7 +394,7 @@ rte_table_hash_create_key16_ext(void *params,
>                 KEYS_PER_BUCKET * entry_size);
>         stack_size = RTE_CACHE_LINE_ROUNDUP(n_buckets_ext * sizeof(uint32_t));
>         total_size = sizeof(struct rte_table_hash) +
> -               (p->n_buckets + n_buckets_ext) * bucket_size + stack_size;
> +               (uint64_t)(p->n_buckets + n_buckets_ext) * bucket_size + stack_size;
>         if (total_size > SIZE_MAX) {
>                 TABLE_LOG(ERR, "%s: Cannot allocate %" PRIu64 " bytes "
>                         "for hash table %s",
> diff --git a/lib/table/rte_table_hash_key32.c b/lib/table/rte_table_hash_key32.c
> index 0963f57828..1b359bbeb8 100644
> --- a/lib/table/rte_table_hash_key32.c
> +++ b/lib/table/rte_table_hash_key32.c
> @@ -403,7 +403,7 @@ rte_table_hash_create_key32_ext(void *params,
>                 KEYS_PER_BUCKET * entry_size);
>         stack_size = RTE_CACHE_LINE_ROUNDUP(n_buckets_ext * sizeof(uint32_t));
>         total_size = sizeof(struct rte_table_hash) +
> -               (p->n_buckets + n_buckets_ext) * bucket_size + stack_size;
> +               (uint64_t)(p->n_buckets + n_buckets_ext) * bucket_size + stack_size;
>         if (total_size > SIZE_MAX) {
>                 TABLE_LOG(ERR, "%s: Cannot allocate %" PRIu64 " bytes "
>                         "for hash table %s",
> diff --git a/lib/table/rte_table_hash_key8.c b/lib/table/rte_table_hash_key8.c
> index 5e9dcf10ee..8fd80edafc 100644
> --- a/lib/table/rte_table_hash_key8.c
> +++ b/lib/table/rte_table_hash_key8.c
> @@ -379,7 +379,7 @@ rte_table_hash_create_key8_ext(void *params, int socket_id, uint32_t entry_size)
>                 KEYS_PER_BUCKET * entry_size);
>         stack_size = RTE_CACHE_LINE_ROUNDUP(n_buckets_ext * sizeof(uint32_t));
>         total_size = sizeof(struct rte_table_hash) +
> -               (p->n_buckets + n_buckets_ext) * bucket_size + stack_size;
> +               (uint64_t)(p->n_buckets + n_buckets_ext) * bucket_size + stack_size;
>
>         if (total_size > SIZE_MAX) {
>                 TABLE_LOG(ERR, "%s: Cannot allocate %" PRIu64 " bytes "
> --
> 2.39.5
>
