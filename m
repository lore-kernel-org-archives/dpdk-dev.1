Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F8E606A332
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwHCsxXz
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0523D401B5;
	Mon, 21 Dec 2026 13:06:55 +0100 (CET)
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by mails.dpdk.org (Postfix) with ESMTPS id DC397402C0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:53:41 +0100 (CET)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so117846366b.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 03:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508421; cv=none;
 d=google.com; s=arc-20260327;
 b=U/tyVXK+drDR3Vz0QpduiXYOOXdf3ZBubiErPwbBD65HExJew/PPc+ShtCnYcEmi0U
 0tR0tKEws/BbkoiQy21ZUT+f4wWwG0pihot2QgydzKF7oLdvY8Y2CWEPgUbv99ba7vfv
 7bL5b75uGBCmt0cpJ+SJmscKf2tRH9eh+aPg4wCX0sgm6zP3/lW6U8FKBcCg2lzhUONZ
 EbST+rzigt2d5ApOvOYUJLi6cFHvt1CzNlSPh39NbdyqD+q4CZb2d0XCiB/EDqyKaWP9
 noU18bePM8uf9DB9BOr83VFjQzGVZd+ydqF0hO02svx1mP+cDIeapx/FL3bPvL1H+FTV
 tx8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kPfOgVgX9MoxjNuM8dzAjcEUOr6WqKPm+t1sP7Zpu8I=;
 fh=y6f52nZ5Xdfag4q0OUsLrhFv6AncPKe3IkAlhKNzn+4=;
 b=KVQ7JBhcIjGCYFz74wk9Kjf3nPK3iclUsqJuM2NGNONE/TsOlrU4GTPHeUsQT9a/tC
 cg1pe7uMjRoSq2V5nTEftx3d3MMpblIC5g0l86mjfwVo96fgW8iW20CuvS6L6qP7XACD
 camCXOoCHBcDxkg7Td/9FBAOwaoNBHlc3eDTrHmPq6s7+UvNH8SfS93ooqa9IasqSwyq
 8IIknaUrp21gKTZYN4cAhahcc3vS5/jedZb4jchlN13ASwR/U89WLLJ/4Mtn2q/5uxHX
 vLU16utN0u3mVLsmqgEdpXKwkt/GWPub7Nd35MFV0VISyKJK357WR26LnxdQ8rboqefH
 EB3g==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797508421; x=1798113221; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kPfOgVgX9MoxjNuM8dzAjcEUOr6WqKPm+t1sP7Zpu8I=;
 b=iwHCsxXz+Hj8zXjLNbbwHOY5pl55PLqTyE3FSniwFJDYWe7VeAhwPn7zsleDDgc9zw
 WPwGbo9jyXeXXx40/Isdl+yv2FtD9jub3FYAbafyU/ErORYBJSIgAIBBaxVWx4tcwCBV
 2x8v7S0pnwunnlXrrVEqc3cp9FEY9cZ7goDloTcprAWT8e0BmF9WcEhdgDwcw+jwlwPy
 2C31SF5ER2v0tAVtPHsS0cLF+M/FNDsm8Ln5Wky8rrjXFbVSeEdcxdQ24EVkUjvwxU7u
 C2y6NEup4cBwdRJIINdel5c3TETGa3v7GrZGuJ3Wtek64PjhK7f51/vWBXWgbUoKzy2V
 P0SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797508421; x=1798113221;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kPfOgVgX9MoxjNuM8dzAjcEUOr6WqKPm+t1sP7Zpu8I=;
 b=DYjneOO8oErZuqqkJLsmYFRwzhv2lg3qzlH7h+aSSZRsIOtsY0EieIPg4wjqh2OR2U
 TJWWZOqrjrv71CkRSJG9OJmIX3yvZ2Jmh2rtJF/3pBrNFnXyMQp7105buIpikWLVIE84
 dd1lqLUlBx7rrNWB1dxoLxpyHF7pPNkNehmJsi4BmS1LTLtLWOPuy5ueCYcgrTN5Tb79
 E9bL1fn7ix6o/6mG/fx//fqdwoxDRVI42eq6MUO1FJ8KzLFpRpmOW27UToIq9vLW0xoJ
 Fc50HZwQE1EhfYrzoM7c+GkAiygHY4neYviGNI0hQuFb13Uu2U6IrD7hbfB4ahWjWjnm
 ty0g==
X-Forwarded-Encrypted: i=1;
 AL+hErFXxSUG6UDMFnq3vI3yIpRPdKiHNWXPtNyS60g6oaf+pAzYR5JOmx8Oy3CRAMgeaWS+W4Q=@dpdk.org
X-Gm-Message-State: AB4q+uH69EgL/rMAFf38xUMK7MCefpYOquv5/GqgSUNifbwmrOpTJx8L
 S8n5rGKmYHHuzgNvb3uqlJX9qHHBEwDjy5dolc6DcsHLUF92gG6wRMun+5tD0P5MdVLm3MCsnwJ
 WhXoBQSElcNIu8fz4OhIj/TAFIFqubxc=
X-Gm-Gg: AZFdTZeG6vUAPoeDoZ+FjO+IsPg0DKmwt3bPmtAS2z8JKtBGVfNCRFHAzUZTX3t8aol
 Qhr4R9aTPoe8oXkKKVVz6WxW2wZuYyZkD/wc1D6vwHu+6591QqxzKcZrjwnvCDaRPWBvsu3EtNY
 eQs1ArQpCT8Vzdpgn6AgOf0zUbjtJTPq0K0IYEUySRMgLejENmnwER3zOD/6/2e6gYpZ/LY4Ja0
 rITjxbRWYgtnVLt5IL91gJ9S9m+hhURU4C62uRVfV2f1XbriZbES+WmO9zjTJOq5n753vrU+8sj
 m33jL0xlLK8KWyq6n7rn57Lp7JIrHzmSNdBwNf671i+auP/e/so+H2ptp+3ETne5QryWHUhPite
 f43LaXJgEgsduI98w1Om95pilWMJ30tJPTzY+bcAlLtNbo0RpvlW49ABn9g/UoqREz+nMx5Be59
 dClaDJ+WFD1fmD
X-Received: by 2002:a17:907:7b87:b0:c52:75a6:164a with SMTP id
 a640c23a62f3a-c56a38509d1mr108881766b.33.1797508420981; Thu, 17 Dec 2026
 03:53:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113143429.6366-1-ms.bulatov7@gmail.com>
 <CAEyM3Y0WgRTmaD0G-=cdcjRyYB4ru9dyU=vLqb_9taXUizVPgw@mail.gmail.com>
 <20261209084917.65ecaca0@phoenix.local>
 <CAEyM3Y0=DCfJ-ufdHPp4Csiajmk1WKjreRLw2vk98X+7YFv+dQ@mail.gmail.com>
 <deeaa215-1209-47d6-a2f7-35b755ccf87f@redhat.com>
In-Reply-To: <deeaa215-1209-47d6-a2f7-35b755ccf87f@redhat.com>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Thu, 17 Dec 2026 14:53:29 +0300
X-Gm-Features: Aa3M54qpf_xYNDbwv2OXPyv8Vb5UBnYOdjEnfofXTiYouC5wHaJCFNCOVRX-X6A
Message-ID: <CAEyM3Y3-Q_PA__bMtrSKxGb=sgLx98+Temq-7FFgY0CHp565cg@mail.gmail.com>
Subject: Re: [PATCH 25.11] table: fix no cast overflow
To: Kevin Traynor <ktraynor@redhat.com>
Cc: Stephen Hemminger <stephen@networkplumber.org>, 
 Cristian Dumitrescu <cristian.dumitrescu@intel.com>, dev@dpdk.org,
 stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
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

Thank you for your feedback.

I apologize if I have caused any inconvenience.

On Thu, 17 Dec 2026 at 14:39, Kevin Traynor <ktraynor@redhat.com> wrote:
>
> On 12/14/26 11:09, =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=
=82=D0=BE=D0=B2 wrote:
> > I have incorporated all feedback into the new version of the patch:
> > [PATCH 25.11 v2] table: fix overflow issue during table lookups
> > (submitted on December 10, 2026). I also submitted the patch for
> > the 25.11 version, as this code is no longer present in the `main`
> > branch (b9f15a731fdaedecdbf68859448aa73f5f152688). However,
> > I do not see the new version of the patch in the general Patchwork
> > list. Could you please clarify if anything else is required on my part,
> > or should I simply wait for the patch to be accepted?
> >
>
> Hi Mark,
>
> There is no patchwork for the stable mailing list, given that there are
> very few patches that are for stable only and not also required for dev.
>
> Nothing else required on your part. It needs Ack from maintainers or
> reviewers.
>
> > The same applies to all other patches I submitted on 2026-12-10.
> > I have applied all requested changes based on the feedback
> > received, but they do not appear in the Patchwork list.
> >
> > [PATCH v2] table: fix overflow of 32-bit fields
> > [PATCH v2] net/qede/base: fix division by zero
> >
>
> These are for dev list, and they are in patchwork:
> https://patchwork.dpdk.org/project/dpdk/patch/20261210164835.8010-1-ms.bu=
latov7@gmail.com/
> https://patchwork.dpdk.org/project/dpdk/patch/20261210164100.6774-1-ms.bu=
latov7@gmail.com/
>
> It is just post the 26.11 release, so you should expect that these
> patches will be reviewed before the 27.03 release. If you look at the
> number of patches in patchwork you'll see what the delay is...reviews
> welcome!
>
> Kevin.
>
> > On Wed, 9 Dec 2026 at 19:49, Stephen Hemminger
> > <stephen@networkplumber.org> wrote:
> >>
> >> On Wed, 9 Dec 2026 11:36:26 +0300
> >> =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 <m=
s.bulatov7@gmail.com> wrote:
> >>
> >>> Hi,
> >>> Gentle ping on this patch. Please let me know if any changes or furth=
er
> >>> information are needed (I will fix the tags "Fixes" and the "From" fi=
eld in
> >>> version 2 of the patch).
> >>> Thanks,
> >>> Mark.
> >>
> >> This patch dos not apply to current DPDK and was not valid.
> >>
> >> AI review:
> >> Review: [PATCH 25.11] table: fix no cast overflow
> >> Checked against v25.11 lib/table/rte_table_hash_key{8,16,32}.c
> >>
> >> Error
> >>
> >> 1. The patch changes nothing. In all three create_ext functions:
> >>
> >>          uint64_t bucket_size, stack_size, total_size;
> >>          uint32_t n_buckets_ext, i;
> >>          ...
> >>          total_size =3D sizeof(struct rte_table_hash) +
> >>                  (p->n_buckets + n_buckets_ext) * bucket_size + stack_=
size;
> >>
> >>     bucket_size is uint64_t, so the multiplication is already done in
> >>     64 bits by the usual arithmetic conversions. The cast added here i=
s
> >>     on an operand that gets converted anyway. Same object code before
> >>     and after.
> >>
> >>     The commit message says the sum fits in 32 bits (true: n_buckets
> >>     <=3D 2^31, n_buckets_ext <=3D 2^30 + 3) and the multiply overflows
> >>     (false). This is an SVACE false positive.
> >>
> >> 2. The real 32-bit overflow is a few lines further down and is not
> >>     touched. struct rte_table_hash has
> >>
> >>          uint32_t n_buckets;
> >>          uint32_t bucket_size;
> >>
> >>     and every index into f->memory[] is uint32_t * uint32_t:
> >>
> >>          f->stack =3D (uint32_t *)
> >>                  &f->memory[(p->n_buckets + n_buckets_ext) * f->bucket=
_size];
> >>
> >>          bucket =3D ... &f->memory[bucket_index * f->bucket_size];
> >>
> >>          bucket =3D ... &f->memory[(f->n_buckets + bucket_index) *
> >>                          f->bucket_size];
> >>
> >>     plus the lookup macros and the lru create loop. total_size is
> >>     computed in 64 bits and the allocation succeeds, but once the
> >>     bucket array passes 4 GB (e.g. key32, 2^24 buckets of 256 bytes)
> >>     these offsets wrap and stack/buckets alias low memory in the
> >>     table. key8 line 418, key16 line 431, key32 line 441 for the
> >>     stack pointer; the bucket lookups are in add/delete/lookup.
> >>
> >>     If the goal is to fix overflow here, fix those. Either make the
> >>     offset 64-bit:
> >>
> >>          &f->memory[(size_t)bucket_index * f->bucket_size]
> >>
> >>     at each site (a small inline helper taking f and index would
> >>     avoid repeating it), or reject tables that need more than
> >>     UINT32_MAX bytes of buckets in create:
> >>
> >>          if ((uint64_t)(p->n_buckets + n_buckets_ext) * bucket_size >
> >>              UINT32_MAX) {
> >>                  TABLE_LOG(ERR, "%s: table %s too large", __func__, p-=
>name);
> >>                  return NULL;
> >>          }
> >>
> >>     (and the equivalent for n_buckets * bucket_size in create_lru).
> >>     The second is the smaller change and does not touch the fast path.
> >>
> >> Info
> >>
> >> - Fixes: tags use 10 character hashes; DPDK wants 12.
> >> - Subject prefix "[PATCH 25.11]" sent to dev@: this code is the same
> >>    on main. A fix goes to main first and is backported from there.
> >> - The commit message should state the conditions under which the
> >>    bug triggers (table size), not only the tool that reported it.
> >>
> >> Recommend: reject as is; resubmit against main fixing the f->memory
> >> index arithmetic.
> >
>
