Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926CD606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HZuR18bK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0A79740A6C;
	Wed,  9 Dec 2026 17:55:14 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 106E24028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:55:12 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so676480b3a.2
 for <dev@dpdk.org>; Wed, 09 Dec 2026 08:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796835310;
 x=1797440110; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Im1V5IvweF2aokmtQvKDBntnkFnboxkObo4SMRjsrZo=;
 b=HZuR18bK0/sn4ljm/ZE0C6ZGFuoreWreoQO54/RZQ4iLLVRB+7hnGAwZ/bW6wzQqqP
 hBiI0tT1vn2Gp3qHEauY5VGKjmUt+2cbDhkspKGZCeQTxxMjzKWuXWoK+dvdw0dOygls
 ONONlGWTm0lCgDB6muC9NHCWhJGObHSJ7iNwEWGySgzWchJTTdoeQ8VAbRzaPweHlZP7
 vDxArPXJI2jtWRp/WgXj0zH00Hj7E8bi6XRYZbOwFwuIqI8vBe+CbdKmvUntII2NNooy
 /TxIhX00P65hkIvGR9doM+HFlpigxExV6tXOw5mBLBMjS3ljxQ3LUfRNzNe2nLHRLIGK
 HwwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835310; x=1797440110;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Im1V5IvweF2aokmtQvKDBntnkFnboxkObo4SMRjsrZo=;
 b=xtgMS/mhJP2zjeofPJiwLXCQ9CRyQSrDerKYj2CpOjUI4+BrCrK1ms4lHjZF3SZI8c
 VihMJBlHIdwZHAwg+2/XMeaQJWSZEA/gYD8Z5/WsNC/prCcLpLaL+v+bEuhXaNIdYO7S
 PmRCeCgFuzIbKeHxOlWrvIgoW6R37dZYHKIJhnNbGFdnA/KC77qlnc7f+FTpQbWIRAJi
 n7rk3LWE6n2z9NSct+VSso4u0pRIT7tmbXnfUbN8rLk0SaojUg4IIy3W9Z80Z90rhfo1
 YxGy5sP+AHAyLyytzlB1TJ5qIzyeEBJXTS9tkr4+Ou3acFFxGaWm2KgrpKkSgg2Ey0SE
 EAVg==
X-Forwarded-Encrypted: i=1;
 AL+hErG94IZQEUFFlW3qwn/ZiT9ABU+7GGWSHIU/Y1KVkqIYIIYo8JLPRr9RlCW4k4KGcuYIyRY=@dpdk.org
X-Gm-Message-State: AB4q+uFdCRJcfiZRUFyKtCoJeUBllSnukqJ6PBH2IMqhEjkwpapF+BB2
 d0anHja7Sf8TtAq0/UW6TMKwiCIMZ6cOWw2kZ+Uo4bgntnTQP6fFVelP/6bIMqc2bbc=
X-Gm-Gg: AZFdTZfRpStaD0k3ATFrps/3YVvWinlTy4Au0ViXLq2mpnv5+u4SBDkm/rOAM9+b8IM
 REqJhl8y7ij8Kszwcd4UGk+6VJRSHITdj1EZOIMdZDTLUR5fh994yHXlAC/FZnSIhSEsMBhqhLt
 Z2RDMMiravz006yV78fy8IhOnkv/SBEIyMFAtphGwhfGSU6WZFnr0GlJFOsBJL8nLk8dqT/MpcD
 KEpuqGMBpaFuqXIMyCxsZJLo7UMw3BeBygQAHIiblGk8UhVhR3ObOwuk2MxHC5cJUyC5yaGRW/P
 tKPbwl45kWS0KVXL5JQ3Gxw2fdgl8LN1iuP2kpmNCyPzgCLhEY5l6A+ImVRUia+rj7XZxzPKSDf
 hXKdvRk33kG9N17Im777YZn9ZxWQRos7BXaU5my79VxhtQG+AgkdNyCItJvyTfDdOSTJX5s3oCB
 sD7NZOafp/gL0+W8ZcJpnOa6frRNLtLWvMRkkEXfXBp+Y+2JYW/93t4ssLsqsvb+TcrOPMwE0Fp
 daZ+0iw3tY6MfSE4CjKcyvbBHQl8v3D4zfXgJdLF/+UxAGEKep1c6cx5Pp4TsndhLLUCX27b7+3
 fD+JvzpSfnZT+dm9sEgcmYrmn/IAtQtJHy9FDaZF6EvCtttW0SrzbSIHCIFcqRpqElzp0CVMVW8
 cgMORLJeLtPC91c8=
X-Received: by 2002:a05:6a00:1bcc:b0:886:458a:42e9 with SMTP id
 d2e1a72fcca58-8e4fffae00amr3499255b3a.49.1796835310483; 
 Wed, 09 Dec 2026 08:55:10 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fc17c45bsm2157324b3a.35.2026.12.09.08.55.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:55:10 -0800 (PST)
Date: Wed, 9 Dec 2026 08:55:08 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Cc: Cristian Dumitrescu <cristian.dumitrescu@intel.com>, dev@dpdk.org,
 stable@dpdk.org, Alexey Simakov <bigalex934@gmail.com>
Subject: Re: [PATCH] table: fix overflow in rte_swx_table_selector_create
Message-ID: <20261209085508.1740feba@phoenix.local>
In-Reply-To: <CAEyM3Y2fnjLq+y9KRJXM8v4=frt6hk63uTZyjvW_-PPgdKZ6EA@mail.gmail.com>
References: <20261113142559.5730-1-ms.bulatov7@gmail.com>
 <CAEyM3Y2fnjLq+y9KRJXM8v4=frt6hk63uTZyjvW_-PPgdKZ6EA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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

On Wed, 9 Dec 2026 11:40:54 +0300
=D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 <ms.bul=
atov7@gmail.com> wrote:

> Hi,
> Gentle ping on this patch. Please let me know if any changes or further
> information are needed (I will fix the tag "Fixes" in version 2 of the pa=
tch).
> Thanks,
> Mark.
>=20
> On Fri, 13 Nov 2026 at 17:26, Bulatov Mark <ms.bulatov7@gmail.com> wrote:
> >
> > table_create_check() checks the bounds of params->n_groups_max and
> > group_size individually. However, this does not guarantee that their
> > product will not cause an overflow.
> >
> > Fix this by using type casting.
> >
> > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> >
> > Fixes: f7598a62d1 ("table: support selector table")
> > Cc: stable@dpdk.org
> >
> > Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
> > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > ---

Sorry, went back and did AI review

Review: [PATCH] table: fix overflow in rte_swx_table_selector_create

Errors
------

The widening cast is on the wrong multiply, so the truncation the
commit message describes is still there.

	group_size =3D params->n_members_per_group_max * sizeof(uint32_t);
	t->group_table_size =3D (uint64_t)params->n_groups_max * group_size;

group_size is uint32_t (line 272).  The first expression is evaluated
in size_t because of sizeof, then narrowed on assignment, so it wraps
whenever n_members_per_group_max >=3D 1U << 30.  table_create_check()
permits up to 1U << 31:

	(params->n_members_per_group_max > 1U << 31)

With n_members_per_group_max =3D (1U << 30) + 1 and n_groups_max =3D 1,
group_size becomes 4 and group_table_size becomes 4 instead of
4294967300.  env_calloc() then returns a 4-byte region, and group_set()
indexes it up to t->params.n_members_per_group_max words:

	uint32_t *gt =3D &t->group_table[group_id *
		t->params.n_members_per_group_max];

That is a heap out-of-bounds write, which is the case the patch is
meant to close.

Widening group_size fixes both multiplies and makes the cast on
n_groups_max unnecessary:

	uint64_t group_size;
	...
	group_size =3D (uint64_t)params->n_members_per_group_max *
		sizeof(uint32_t);
	t->group_table_size =3D (uint64_t)params->n_groups_max * group_size;

Info
----

Pre-existing, not introduced by this patch.

table_params_copy() rounds both limits up to a power of two:

	t->params.n_groups_max =3D rte_align32pow2(params->n_groups_max);
	t->params.n_members_per_group_max =3D
		rte_align32pow2(params->n_members_per_group_max);

but the group table is sized from the caller's unrounded values
(line 292), while group_set() bounds group_id against
t->params.n_groups_max and strides by t->params.n_members_per_group_max
(line 493).  For n_groups_max =3D 3, n_members_per_group_max =3D 3 the
allocation is 36 bytes and the last group starts at byte 48.  Sizing
from t->params.* rather than params->* would remove the mismatch.

Pre-existing, not introduced by this patch.

Two more unwidened multiplies of the same two fields remain in this
file.  Line 180:

	group_table_size =3D n_groups_max * n_members_per_group_max *
		sizeof(uint32_t);

n_groups_max * n_members_per_group_max is a 32-bit multiply and wraps
before sizeof widens it, so rte_swx_table_selector_footprint_get()
under-reports.  Line 493 computes the group offset with a 32-bit
multiply as well.  Worth a follow-up patch while the SVACE results are
in hand.

Review-Result: ERROR
