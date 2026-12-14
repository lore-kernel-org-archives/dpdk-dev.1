Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E58606A327
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jof7oovv
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 19928401DD;
	Mon, 14 Dec 2026 14:52:47 +0100 (CET)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 835E640034
 for <dev@dpdk.org>; Mon, 14 Dec 2026 12:10:04 +0100 (CET)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c553eed3da8so424215766b.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 03:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797246604; cv=none;
 d=google.com; s=arc-20260327;
 b=rjN06ymucVjBA/0fjf0uJ4D/c4Vip4M0cMH3IYTcc+IklsCBisnWPFygv/8X27SS0n
 5I7r9MtATxgmZxYAnlUpMToVsI74EhDKRtlNlFFby6Wd9fRyiviT7wGvaoO92m7wmr3n
 7smqjXxOtrBiSdPSZ8FDHJ0sqUoGrMk0NMwnhXS0KKc/HcCoWJbr+egAyW8OMhi+10PH
 HW5YFKUtb6/2fG74Xli7WPoNor/saHlAmMtVqzwAvMuIDUjUbRNbRNihOMLkqsuEeZwP
 azWf3P5RGvMpj9AjDWaYgMNpCrLzKZkY/69axzBgKqVZrBvdLOVtrShVR53QZH1yh42U
 t59A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IzetcuO8aX+T5qNsxW/fpJn7EFz+8zn3OqkqE3eBLcg=;
 fh=vmJgiWSk2kU7yIUyW5f7RWFqzGai8qj/WuLOP3Seho8=;
 b=QYHqWSBoOvNAPKjfD0n90NF/GuoU65uf1dL/M7aXN84DvddGjKVSsIxAoapH75GkA0
 44njUk56Jf5rvPAXhDZRqCb0nouOTZLDASRfW69qz5+Xak8Tt4lGxE4XtGu258TL3PwQ
 sYo7/VEfDsOgo1SGjD6Cn7Mba18XCx+MtniHVdatCAdXDtSf/RrDR43c3l2yyL3iStDY
 9qqF0RaI1/RNCbaXwZ1+fSLP3ZO0DAw3xYM1vKz+pYdutRhPJIvwtq9Xqn21vnsDWqN0
 Q+T/nicMIbWPCHmRDt3BHC69IzOEs/BcDGZA7Ki1xub1b3D4ufyMpQxK31+nElcf9CSS
 nYeQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797246604; x=1797851404; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IzetcuO8aX+T5qNsxW/fpJn7EFz+8zn3OqkqE3eBLcg=;
 b=Jof7oovvXKn6eRDXFnP7vFCZyIrN+ms66ViwyqFaqw/ny69yS9K/BUVwxKnS8k0vPR
 Hz98+gJOrjFO0HM8Q+SaMi3gasXS9qFlY2mxBh3UIRatSQq+QDw5EWToVm+Ip7Gt6b7T
 Mfc9dyvTHq5hdfjTIQRFpxjSuwWlJKEyqTy6ObTBOc/Fdr1/rNezTTGDtX4aPvF/fRVv
 wHozmYUHYndoxLjlTUEQbCDctLN15RKI5BYu2YPLQmV98350QC2WfOptIn9HoeBXz/no
 RKvcqySTQO8da83BcGxPFHaDwOzMlZ4Sc8Buz5E+zPknaQeA58Qmp3pToK70GVehegwR
 pVeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246604; x=1797851404;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IzetcuO8aX+T5qNsxW/fpJn7EFz+8zn3OqkqE3eBLcg=;
 b=edSqLy4W5xz8hwBQE8YEKfc/yqUNb5W60oRI2jdKylG/VG4QZ2ue+IgDcFGIw8PEpc
 bYp02DrCdxuxyB24lNv7Lp/iZvYDe5yxHoDT279beg/EUh3jbFdxfaH/Lt7XH59dMSAW
 su7a2V3mH1iLQl8/xmy6I25cNWMOAS+HDWT+UFXGSxEBRhbaiNVwc6PVzGkZnhv9CcSj
 q2uEJKibZORxUjTqklwvQZuhzsZvnF99iqZMQ5/mWIIzUyOc12g8fdnc0BQFH0Z65GzH
 J6ydKaxu15uEi6iQmq+UghhJ12B1zpWKhPp1QLlLbPIFu0FyzrPsg6vpFcJ9WekgewLL
 kgzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFQ7oqqHx3S8s79r4j8WMYbZ9Vpu6l/qtlnqcfHVnpUj0HodIva8ksDRcKqsW15//nZ0sI=@dpdk.org
X-Gm-Message-State: AB4q+uGjv4ECpLfdTmwIPdyJB+qi2ncIJZTqEgoy0XHvs8JOoM5nIbrh
 D2DsUa5zQsRoClJElrQdMUoKBJqrkahQBxTY4LMSd9dflqv4ibjWWEMppYYW2NypLTtTiN+hoI2
 qsvLiwADVrdxH2XLunGCjF/m0GFrZ5Nc=
X-Gm-Gg: AZFdTZf4rBp+awxDYJJVUSY/HdiNv6VHJEi3n8FV2FFW4EulsHyDoIT3Vju3bqTN0O5
 wB5ZuQpZr9WSY7Jn+5dVSBB95mVt7ICFc5/vwZf7cgqZ5SkHO3XP/1fHTPGBpSPThOYrZ4H4XjZ
 IjJdrABxxdLGERWTKwPVi0pCfb5z/9+qc9RsOPP44VWlOFFXydBuKCLpZEnJLFdoACcDvPfufWJ
 HDyfQoC4UXnkAP9jCEg250fHcaTzT+IVAhufbq1nIjHPspJcyGO3bxYN6+n+JNdAOM6MHTyyXMK
 6VPGRxJRE7UUjVpiZo1XPMjp8cLDcbzhnk2SByvADfJYoT4ks1gzOKa0pTGc9n48xQ/KSNR7Jof
 HEfzxLokoe2egW0x5TZsBVnw3Rvoyi8iMivxl5C3djKVkWY+RrQYJpmiIbF9UfUL3LDzMHPMXxK
 fgfrBzc54Lyg67KYaGN2RqAvxl0aeup8QEVA==
X-Received: by 2002:a17:907:da4:b0:c55:5357:606e with SMTP id
 a640c23a62f3a-c55f39b63f6mr348377566b.32.1797246603616; Mon, 14 Dec 2026
 03:10:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113143429.6366-1-ms.bulatov7@gmail.com>
 <CAEyM3Y0WgRTmaD0G-=cdcjRyYB4ru9dyU=vLqb_9taXUizVPgw@mail.gmail.com>
 <20261209084917.65ecaca0@phoenix.local>
In-Reply-To: <20261209084917.65ecaca0@phoenix.local>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Mon, 14 Dec 2026 14:09:50 +0300
X-Gm-Features: Aa3M54oo4fvdwJZegRozZNNxcOIjJpeDghvOlMFDBX9WrtzW5zVImwxXAFNyvX4
Message-ID: <CAEyM3Y0=DCfJ-ufdHPp4Csiajmk1WKjreRLw2vk98X+7YFv+dQ@mail.gmail.com>
Subject: Re: [PATCH 25.11] table: fix no cast overflow
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Cristian Dumitrescu <cristian.dumitrescu@intel.com>, dev@dpdk.org,
 stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have incorporated all feedback into the new version of the patch:
[PATCH 25.11 v2] table: fix overflow issue during table lookups
(submitted on December 10, 2026). I also submitted the patch for
the 25.11 version, as this code is no longer present in the `main`
branch (b9f15a731fdaedecdbf68859448aa73f5f152688). However,
I do not see the new version of the patch in the general Patchwork
list. Could you please clarify if anything else is required on my part,
or should I simply wait for the patch to be accepted?

The same applies to all other patches I submitted on 2026-12-10.
I have applied all requested changes based on the feedback
received, but they do not appear in the Patchwork list.

[PATCH v2] table: fix overflow of 32-bit fields
[PATCH v2] net/qede/base: fix division by zero

On Wed, 9 Dec 2026 at 19:49, Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> On Wed, 9 Dec 2026 11:36:26 +0300
> =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 <ms.b=
ulatov7@gmail.com> wrote:
>
> > Hi,
> > Gentle ping on this patch. Please let me know if any changes or further
> > information are needed (I will fix the tags "Fixes" and the "From" fiel=
d in
> > version 2 of the patch).
> > Thanks,
> > Mark.
>
> This patch dos not apply to current DPDK and was not valid.
>
> AI review:
> Review: [PATCH 25.11] table: fix no cast overflow
> Checked against v25.11 lib/table/rte_table_hash_key{8,16,32}.c
>
> Error
>
> 1. The patch changes nothing. In all three create_ext functions:
>
>         uint64_t bucket_size, stack_size, total_size;
>         uint32_t n_buckets_ext, i;
>         ...
>         total_size =3D sizeof(struct rte_table_hash) +
>                 (p->n_buckets + n_buckets_ext) * bucket_size + stack_size=
;
>
>    bucket_size is uint64_t, so the multiplication is already done in
>    64 bits by the usual arithmetic conversions. The cast added here is
>    on an operand that gets converted anyway. Same object code before
>    and after.
>
>    The commit message says the sum fits in 32 bits (true: n_buckets
>    <=3D 2^31, n_buckets_ext <=3D 2^30 + 3) and the multiply overflows
>    (false). This is an SVACE false positive.
>
> 2. The real 32-bit overflow is a few lines further down and is not
>    touched. struct rte_table_hash has
>
>         uint32_t n_buckets;
>         uint32_t bucket_size;
>
>    and every index into f->memory[] is uint32_t * uint32_t:
>
>         f->stack =3D (uint32_t *)
>                 &f->memory[(p->n_buckets + n_buckets_ext) * f->bucket_siz=
e];
>
>         bucket =3D ... &f->memory[bucket_index * f->bucket_size];
>
>         bucket =3D ... &f->memory[(f->n_buckets + bucket_index) *
>                         f->bucket_size];
>
>    plus the lookup macros and the lru create loop. total_size is
>    computed in 64 bits and the allocation succeeds, but once the
>    bucket array passes 4 GB (e.g. key32, 2^24 buckets of 256 bytes)
>    these offsets wrap and stack/buckets alias low memory in the
>    table. key8 line 418, key16 line 431, key32 line 441 for the
>    stack pointer; the bucket lookups are in add/delete/lookup.
>
>    If the goal is to fix overflow here, fix those. Either make the
>    offset 64-bit:
>
>         &f->memory[(size_t)bucket_index * f->bucket_size]
>
>    at each site (a small inline helper taking f and index would
>    avoid repeating it), or reject tables that need more than
>    UINT32_MAX bytes of buckets in create:
>
>         if ((uint64_t)(p->n_buckets + n_buckets_ext) * bucket_size >
>             UINT32_MAX) {
>                 TABLE_LOG(ERR, "%s: table %s too large", __func__, p->nam=
e);
>                 return NULL;
>         }
>
>    (and the equivalent for n_buckets * bucket_size in create_lru).
>    The second is the smaller change and does not touch the fast path.
>
> Info
>
> - Fixes: tags use 10 character hashes; DPDK wants 12.
> - Subject prefix "[PATCH 25.11]" sent to dev@: this code is the same
>   on main. A fix goes to main first and is backported from there.
> - The commit message should state the conditions under which the
>   bug triggers (table size), not only the tool that reported it.
>
> Recommend: reject as is; resubmit against main fixing the f->memory
> index arithmetic.
