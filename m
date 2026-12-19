Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EA2606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 14:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoMDLOB0
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9CC3E40083;
	Sat, 19 Dec 2026 15:49:22 +0100 (CET)
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by mails.dpdk.org (Postfix) with ESMTPS id 55D674007D
 for <dev@dpdk.org>; Sat, 19 Dec 2026 15:49:21 +0100 (CET)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71ad5f20016so1977757eaf.1
 for <dev@dpdk.org>; Sat, 19 Dec 2026 06:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797691760; x=1798296560; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iV7TnFpi9NcWlh97LIQOQbx8jpkwCjNh092rRZmLKPc=;
 b=HoMDLOB0w1br9qkK+4LKl7Cw0mucTjiwusx4gcTP6QJ3RHJrVfqegYeuTMq2puvGdi
 crr3UxdJhII71jnxsQ5jbPz3albGX3YAIlgDnHeZxCUZ4puUKO/MptUltqUAvyCJJneO
 ippXzzwNAM/YBRgfYJK+zKPov6ZW0CtZchwjtOhTN5PyXakwhwsnNnDM88b78fdIVdSG
 fwh8AXpxlvyjqcOr2dABhyszro7oAH4DVRYH5/QC4mgVDQW8FECFQg3FJGfDqvGh0Sou
 QS+3FG+H1/2lTIz6ZCWBxVj9mAzUkkTEG0MSapHzRZk3zHFLpBgV+cPDDPeuz04JlR2g
 HEmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691760; x=1798296560;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iV7TnFpi9NcWlh97LIQOQbx8jpkwCjNh092rRZmLKPc=;
 b=gEVhuYpIg7tk/HybnaJw347mv6p/V0k89rGgfxjZwvJDTLRxPD4OuiQJMa611BnzMQ
 2oPJCXMHM+fg5pQWRkX3xgyK65+N7fddLNPAGO/io3/XdVAw55en6e1Af4wtwruA9GLt
 LXlk8hVw5RK/y7kgyCtOMZjWa1coPXx7mWTWBUgOrcv5CNC76HsekATk3rqeOGRorTw4
 PGbbWq8bY0AQ4M+w1ZKZ2euBT/fkrbwantM3trldshO42eBAYg9R0DBt06Vde/R3fdkt
 01+xcVpY1JWtr/5GUfYBo4JTLyv/xG1Q1XhIG/EOSeRAqmcbUT4oFjgqmNebVcyAcsJu
 B1oQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEt5Tw4AiLL89kbYY+PXEsoeXvQQU0/eM1Z6XwH3QFsEFBD6/jeKMszOR3MGF689iQvVmQ=@dpdk.org
X-Gm-Message-State: AB4q+uEWhi08ulp+7hlLcJQS6xugA9UFBXSEw64C4PVLrVMs92FSWNQy
 UFob9wTTo4To4J5rE5RjuhOHoNf/nqKglfsRZbYksfMDhmAVSr7tYHwT
X-Gm-Gg: AZFdTZcsJ3WdFf0Myqr+mtqaBdmkSL3EiMZ1Q0GKzdQMeDOhdn3VB0BtWOfKBWkBb0Q
 wSHNcC4ko7c4XJsPHIE9PHroSHCs6zt0CjxBDH2uuJOruZENNUCUyTB2P550Fpgbsg70+DksXi4
 eNUScBIGdORoVUrr73NSnOMhSHiWDs6ZYmNEjjguYEB6oRs/wV0izNKyBT5iFOi5FO3tgDjBnNQ
 BMBOWehe/JguXNptCXhHlFtZYl7vV0RLDkYFJB5c95WvQAp+M6FVg/cUmsBEJETOs9pEx3dGPZl
 obkUDvqan/k7IYj8ZMuv0oi0o9bvsOD/lk2ErOUOSpqeqLWUXXn4T9BnSH43nFVNg5q5mTituc8
 jwRM9bnN4+wmDpUQvQkk3pYcaKgDvvZvbMTNaupo7W5XX2mf0wIYWVebXa7P3IYrwFs4DR53aMu
 U9T8kvJd5tyWYl5Ii5OH8Q5zhvOCdlw5cOqC50SD098yvVjLHhWcqpyDIoxgnDMrVbKQIR/myVp
 QCfobM19Dwkans8Xa9YahLQKPWgmNAkb+ooaC4jHghty3hP3BwBsETsi+UYJiLfJHfwAsAsUUCm
 kJ2y8t27HYmrX+kseA4mis6a/w71FlOkI92R3GuDnXRKDjeOZG5wuqE0rElAhGU76bHaJ8GPj5L
 IipBPKiagF1YjXR49gfvApEDEzpMOTor5huhNUOeYyHRylYiw7lvahQO3hzf/NkhvVNeM6ByhsR
 PvNtJJDLcRv1NRdTg6bz3+vQbj87zxww==
X-Received: by 2002:a05:6820:4dee:b0:727:f320:2110 with SMTP id
 006d021491bc7-72ec99ba80dmr1034635eaf.16.1797691760018; 
 Sat, 19 Dec 2026 06:49:20 -0800 (PST)
Received: from
 runnervmee2he.3b4wc3fagohudi4az1glf5o5me.gx.internal.cloudapp.net
 ([130.131.205.186]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512792fa4dfsm1425139fac.2.2026.12.19.06.49.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:49:19 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: bruce.richardson@intel.com
Cc: thomas@monjalon.net, chenbox@nvidia.com, nipun.gupta@amd.com,
 shaibran@amazon.com, evgenys@amazon.com, amitbern@amazon.com,
 atrwajee@amazon.com, dev@dpdk.org, stephen@networkplumber.org
Subject: Re: [PATCH v4 1/2] kernel/freebsd/nic_uio: add write-combining for
 BAR mmap
Date: Sat, 19 Dec 2026 14:49:17 +0000
Message-ID: <20261219144917.2335-1-2girishkumar@gmail.com>
In-Reply-To: <ayQZxWLAw7yP8IUY@bricha3-mobl1.ger.corp.intel.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
 <20261217081629.2442-1-2girishkumar@gmail.com>
 <20261217081629.2442-2-2girishkumar@gmail.com>
 <ayQZxWLAw7yP8IUY@bricha3-mobl1.ger.corp.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

On Thu, Dec 17, 2026 at 05:20:05PM +0000, Bruce Richardson wrote:
>   1. Changing cache attributes after an existing mapping
>   Recommended fix: Establish an immutable cache policy per BAR on first successful
>   mapping, rather than permitting a subsequent change.

Agreed -- the v4 comment was wrong because pmap_change_attr() does not
update existing user PTEs. In v5 each BAR fixes its cache mode
(uncached or WC) on its first successful mmap until detach, and a later
request for the other mode fails with EBUSY so user and kernel mappings
never disagree. Eligibility is checked first, so a refused WC request
(ENOTSUP) leaves an unmapped BAR unmapped and the uncached fallback
still succeeds.

>   2. Unsynchronized cache-mode state
>   Recommended fix: Serialize initial BAR resource allocation and cache-policy
>   selection with a suitable FreeBSD sleepable lock. Publish the resulting state
>   consistently to the pager.

v5 adds a per-device sx lock held across BAR resource allocation, the
eligibility and mode checks, pmap_change_attr(), vm_pager_allocate(),
and publishing the mode. d_mmap() cannot take that lock because
cdev_pager_allocate() invokes d_mmap() while nic_uio_mmap_single()
already holds it (which would self-deadlock). Instead, bar_start and
bar_size are written before the mode is published with
atomic_store_rel_int(), d_mmap() reads it with atomic_load_acq_int(),
and those fields do not change until detach (which destroys the cdev
first).

>   3. Failed attribute changes may leave a partially modified mapping
>   Recommended fix: Distinguish ordinary eligibility rejection from failure
>   during an actual attribute transition. On transition failure, restore a known
>   consistent state or mark the BAR unavailable until it can be safely
>   reinitialized.

Agreed. In v5, if pmap_change_attr() fails, we attempt to restore the
kernel mapping to VM_MEMATTR_DEVICE (the attribute bus_alloc_resource()
uses: uncacheable on amd64/i386, device memory on arm64) and leave the
BAR unmapped. If that restore also fails, the BAR is marked failed and
all further mmaps of it return EIO until detach. The same rollback runs
if vm_pager_allocate() returns NULL (where v4 returned 0 with no
object).

Tested on FreeBSD 14.5 with ENA: WC and uncached fallback work as
before, EBUSY triggers on mode mismatch in both directions, and 3
rounds of 24 racing WC/uncached processes always converge on a single
mode with zero mixed states.
