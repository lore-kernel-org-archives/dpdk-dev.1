Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5623606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gnpKwp/G
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 232DD4028E;
	Wed,  9 Dec 2026 17:49:22 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 5FA60400EF
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:49:21 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f04b676219so8282855ad.0
 for <dev@dpdk.org>; Wed, 09 Dec 2026 08:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796834960;
 x=1797439760; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/ERxOZDLr/5K9jCqsmr8Mzn3sLzDRBRbbrzxDVRJCuk=;
 b=gnpKwp/GXAKYxTKahkxKwnLqtheUw8zs2KllEaDB8YCxdhbJ2ARA1NwvGplwfK6ya0
 ML8VMpyAwol/6vF/sGlj+N5Z7ElvDvAfmo5eoVGcODAAVdOXyB9X6gf7n/ck6gghgq/u
 CksR2dBF9Sj20HXmaLNmFCumGwfPGSFvK0Nl+Fia2e4d8I7bgA1mcA0uNVU+gwHN2azS
 vaRB43HBNhxLA9TbQXLhtAkPQpZajfwQdGuQWLyUXdgcfeCHdDZhsS7tsEpYMtqJ07oX
 EawmRN78sB0dY0v2hmjWqFr2T0pJ+lgsGF67gOyfg7xtF1uVRuO4Wu0HhomlJsYrUqfg
 i5cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834960; x=1797439760;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/ERxOZDLr/5K9jCqsmr8Mzn3sLzDRBRbbrzxDVRJCuk=;
 b=mH2hNLO9OmGEUna0dVNByBFP519cay1U/PaijHPaCSXNjDinTqvv6Ox55xWaQgOMHt
 GhGq6vNhXRLaNbDc27XHGMZjNWsCkMQvpWskrpMzcp/1y58DYrgS7MIdH+jIFCT94eG7
 7wn8eNTivxC8HcDbJV2jJmsMDuoZyakWVMRHxQprydiK5rY3rJVD0Cjtnmn9lm9BnbAw
 YGX0/0crJvvymHh2g15IS8LZ3pJG6Bdatlh+GFYT4amz9IhSJ27O9z3QEqc4MMN8p3t6
 u2LafQRzo874rB1Q7KdpwwN1004p7rZdEN+lv36xUblaRBq2x0nKgCS6buY1yUuEYB0X
 dHIw==
X-Forwarded-Encrypted: i=1;
 AL+hErH9OikWs8Tg5NAWTJMJdv00JRDUQlD71C7ZYmWh+Zzym17cRXgnoK7UQkoqLVwqwyY9IXk=@dpdk.org
X-Gm-Message-State: AB4q+uHSt4HiEtusxfpUVei5ATs9osUY9B/pBbgUYCiIiWyJUpB6yVYJ
 jOgdStFdeqlN20NQfKlpvsUOijyCZNLffGNnqttWbeo1z0ZXoXAMGgJZG4nqv0NUIkA=
X-Gm-Gg: AZFdTZeHsNlnqvbXxwpF5H2f1tIBZ71PKNdBshNQT9m1D/0h3XHa9mC1KOESh7FzuM6
 mRu2m0l/TpSeEpZRvVVRv1Cu6OwjPSdIhIaUWodcXLuPO0kLAAhaKJHDDbhlqpoL48XD8VjJNAA
 MgrmmpgY15tgbfilAR9vbMTZWvh8xMqPMJZpTahbiq3Cw5qLciy+uclIOaSk8Ryfhk1CK2t0XEg
 c7adZ4qolssmA8qVzwomakvkcFlLwakfjx4D8mCrWh2AkjNLXuTMTke6o7OSovXWgo8s3X656I0
 03I1yXBGCEC6Bpfz/jlJFrs36yxWio0p67g6J3wEtm0CTyNoyW+vYaLho2XPzk3At21ZbrTqe0X
 pSSy5qjfp13J+emv4Wrd5PxXccmTKpP+Hklswp7qEN2GzPn1b2LIgAsB2WgaXiII2hHLHlwHMWq
 f+iRWKCZYADfcBD39DhYYbV4vv7MgSBuV4MTetyrSVC1FPVpP5O1jcS9td7+YSc93QivTJtme0H
 SK5f1ItCe34Lk8p6tblC8SF4r1mjWjF3wxiW+KR6wT5B3ngjqLt/b1chB7j7ecCTcZbhDk2ZYOg
 Uk+SF56lORWxABhsfxyEoyFFUGWwbYdkAoG8lQFFkCijJCDcTS08yLOpqqYCTK4MJzZ+tQ==
X-Received: by 2002:a17:903:18b:b0:2ef:e680:4a02 with SMTP id
 d9443c01a7336-2f42c5a9248mr35508055ad.61.1796834959695; 
 Wed, 09 Dec 2026 08:49:19 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c4124bdsm20382785ad.73.2026.12.09.08.49.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:49:19 -0800 (PST)
Date: Wed, 9 Dec 2026 08:49:17 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Cc: Cristian Dumitrescu <cristian.dumitrescu@intel.com>, dev@dpdk.org,
 stable@dpdk.org
Subject: Re: [PATCH 25.11] table: fix no cast overflow
Message-ID: <20261209084917.65ecaca0@phoenix.local>
In-Reply-To: <CAEyM3Y0WgRTmaD0G-=cdcjRyYB4ru9dyU=vLqb_9taXUizVPgw@mail.gmail.com>
References: <20261113143429.6366-1-ms.bulatov7@gmail.com>
 <CAEyM3Y0WgRTmaD0G-=cdcjRyYB4ru9dyU=vLqb_9taXUizVPgw@mail.gmail.com>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 11:36:26 +0300
=D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 <ms.bul=
atov7@gmail.com> wrote:

> Hi,
> Gentle ping on this patch. Please let me know if any changes or further
> information are needed (I will fix the tags "Fixes" and the "From" field =
in
> version 2 of the patch).
> Thanks,
> Mark.

This patch dos not apply to current DPDK and was not valid.

AI review:
Review: [PATCH 25.11] table: fix no cast overflow
Checked against v25.11 lib/table/rte_table_hash_key{8,16,32}.c

Error

1. The patch changes nothing. In all three create_ext functions:

	uint64_t bucket_size, stack_size, total_size;
	uint32_t n_buckets_ext, i;
	...
	total_size =3D sizeof(struct rte_table_hash) +
		(p->n_buckets + n_buckets_ext) * bucket_size + stack_size;

   bucket_size is uint64_t, so the multiplication is already done in
   64 bits by the usual arithmetic conversions. The cast added here is
   on an operand that gets converted anyway. Same object code before
   and after.

   The commit message says the sum fits in 32 bits (true: n_buckets
   <=3D 2^31, n_buckets_ext <=3D 2^30 + 3) and the multiply overflows
   (false). This is an SVACE false positive.

2. The real 32-bit overflow is a few lines further down and is not
   touched. struct rte_table_hash has

	uint32_t n_buckets;
	uint32_t bucket_size;

   and every index into f->memory[] is uint32_t * uint32_t:

	f->stack =3D (uint32_t *)
		&f->memory[(p->n_buckets + n_buckets_ext) * f->bucket_size];

	bucket =3D ... &f->memory[bucket_index * f->bucket_size];

	bucket =3D ... &f->memory[(f->n_buckets + bucket_index) *
			f->bucket_size];

   plus the lookup macros and the lru create loop. total_size is
   computed in 64 bits and the allocation succeeds, but once the
   bucket array passes 4 GB (e.g. key32, 2^24 buckets of 256 bytes)
   these offsets wrap and stack/buckets alias low memory in the
   table. key8 line 418, key16 line 431, key32 line 441 for the
   stack pointer; the bucket lookups are in add/delete/lookup.

   If the goal is to fix overflow here, fix those. Either make the
   offset 64-bit:

	&f->memory[(size_t)bucket_index * f->bucket_size]

   at each site (a small inline helper taking f and index would
   avoid repeating it), or reject tables that need more than
   UINT32_MAX bytes of buckets in create:

	if ((uint64_t)(p->n_buckets + n_buckets_ext) * bucket_size >
	    UINT32_MAX) {
		TABLE_LOG(ERR, "%s: table %s too large", __func__, p->name);
		return NULL;
	}

   (and the equivalent for n_buckets * bucket_size in create_lru).
   The second is the smaller change and does not touch the fast path.

Info

- Fixes: tags use 10 character hashes; DPDK wants 12.
- Subject prefix "[PATCH 25.11]" sent to dev@: this code is the same
  on main. A fix goes to main first and is backported from there.
- The commit message should state the conditions under which the
  bug triggers (table size), not only the tool that reported it.

Recommend: reject as is; resubmit against main fixing the f->memory
index arithmetic.
