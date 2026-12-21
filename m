Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC17606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 20:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsMNGF+u
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D69E040041;
	Mon, 21 Dec 2026 21:33:51 +0100 (CET)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by mails.dpdk.org (Postfix) with ESMTPS id CB5784002B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 21:33:50 +0100 (CET)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f743644693so993485ad.3
 for <dev@dpdk.org>; Mon, 21 Dec 2026 12:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797885229; x=1798490029; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bb4x1Q+EqJPCAkzuFmw8gnnMHbTxwgVeC/qXU+tyXyo=;
 b=gsMNGF+uucPbw3CcE9WfPmv3wdXYkU+6L4ocdzXHoUns607c33nO9AO3T/fHojFwwl
 nfR2amvNx89lHNUKEmzv1lTlwCLgoJwzB3AYxrkzq1PapS0iNrBg+XpaHBxcTI9xvO6D
 J9wqpgBEmCvj/7IZ+u4hpbWy/KbLGiqEJAtYMPBrFhxV09bNgGIQ1YxevE3k2jkCq7Nn
 k4/lO9QwLck2PeQPZp0f6C2tUe+BFDKr3PsCKcNTLixCy5kuODFk9MfH0WuCeSRyFS+j
 f4NLYHcG3cF1OirZMi7KGogJLsAsdTSwThOLSMZkGqnxRSqpBAN6CrjnTxkdLLoavjh9
 dlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885229; x=1798490029;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Bb4x1Q+EqJPCAkzuFmw8gnnMHbTxwgVeC/qXU+tyXyo=;
 b=NcqBAPj+39AxJv3fX95yKoYiB76BSw0cCb5qgebyUABDISyJe9a7a7RpO9DEPUDmPQ
 g6WQ6TrzTGgLm1clrI8kTBSLxFInZ12/r5ZoGqN0kvf/MPD+pX/N7T4tN0bfqpigbfje
 KnJ3R9sfbbrmGignbrlSW4EZ0TM5T3Wpzqr+lUACmG4d7q/Jv0ndR3Lv8AuH6u1YyTYI
 jPyzeceJgWjEljAmuFAluRIVRSa8cKGPbZ2MJxkA7yGkV98pO/G27R4tcaP0FB+imgFA
 vCli2ec3zJmc0M98COGXXIz7hLqxNTbFfroC+s8na5d79rIZNNvJHW9kidIuBHpKUrp/
 5k/g==
X-Gm-Message-State: AB4q+uHZ7rStDfZ1jc3W3rN4reM0RlYvfudnfmi/1Kt5HJa3Knf6OYUH
 KTZmIG3dJundP5aiuwuvdxSrfebvh54K8z12b/QYCWjOzctB8GT+VcxNghd/A7Cu/T0=
X-Gm-Gg: AZFdTZcgKg4tj0wEO+jOczSjOd6L6uDUEL/kfSJhPTHsS+QVlIPz0nwRK9cFDJc+lF+
 0Vlv5qQMmxtBCB8jvHwiy1ughZEH77aZ7ZS9oYSFt5MixAtPvhLlBwPrldRgfC0fw0xDlV036NR
 ErUbsMHayQkmFRxDFZhQoh9XhRnipChJLtUVhpmg6oi48hniqeQXXOKRfbbRhu7ZxYTuC7nmFte
 WaAare2CoXF8gBnzqjWYe2abw0k99iAJdWqTRuPA2fO1KGZ4fNJXXm31J0ChuDEvwtDS2OLCyzz
 XN0Ddrcu0YGD4JEbmPhmKpGVE+Sp3gXJtpHX/fTSxt3yNNyqslcdAqNnI+bSnZUpppwti0eBRqu
 PDB6cUTw947oKrQ15ugoH9YbjhdZzSqSZSY5tSXZWbnWdEnzUqk9YOmjCuI+NNdo1ZhDjqs4kjE
 kJ205mDLndGv2wd8H5XKecZA6jjcYcJOwNG0mBVpMu8doJ8XTa6Zj83o3UX6D3GHD2F5fGakR/u
 J2wkrAK0C2e6okmPIHosQAt525HwWJTeJd9DZ8K3S1wVMJtufkzqV+GqNP4PpIqw1gLBQOmdB5R
 /Rhiwk7ea1WziU2JoM9JPIjYfuMohpM8+AD5OVy1lMuWoxNGyp0CNNI3OFFZCeqmcR12JSPXZuX
 kYN5Z9W0VwTnqS5PrUPz0PMrRe1hrylL6RPb9C2jm/li+4qPkuZWUrDGUzkbaaz2JW/8=
X-Received: by 2002:a17:90b:4407:b0:3b0:a511:fb75 with SMTP id
 98e67ed59e1d1-3bbbb7d1fb9mr9896a91.40.1797885229102; 
 Mon, 21 Dec 2026 12:33:49 -0800 (PST)
Received: from localhost (c-73-222-131-163.hsd1.ca.comcast.net.
 [73.222.131.163]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb971ad0c3sm2263030a91.1.2026.12.21.12.33.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 12:33:48 -0800 (PST)
From: Kumar Sanghvi <divinekumar@gmail.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com,
	thomas@monjalon.net,
	ksanghvi@zscaler.com
Subject: [PATCH v3 0/2] kernel/freebsd: per-domain contigmem buffers
Date: Mon, 21 Dec 2026 12:33:20 -0800
Message-Id: <20261221203322.922239-1-divinekumar@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218190724.805088-1-divinekumar@gmail.com>
References: <20261218190724.805088-1-divinekumar@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kumar Sanghvi <ksanghvi@zscaler.com>

On multi-socket systems, contigmem allocates its buffers with
contigmalloc(), which uses a round-robin domain policy. The buffers can
land on a remote NUMA domain, and every DMA transfer and packet copy
then crosses the inter-socket interconnect. An application cannot choose
the domain, nor see where the buffers are.

This series lets the administrator choose how many buffers come from each
NUMA domain, and reports the domain of every buffer. The allocation is
strict: the module load fails rather than placing buffers elsewhere.

Changes in v3, following the automated review of v2
(https://mails.dpdk.org/archives/test-report/2026-December/1099386.html):

- check each hw.contigmem.num_buffers_dom<N> value against the number of
  buffers still allowed before adding it to the total, so that large
  values can no longer overflow the sum; the load now fails with EINVAL
  and "contigmem: hw.contigmem.num_buffers_domN <value> exceeds the limit
  of 64 buffers in total";
- restore the generic loader.conf examples in the FreeBSD guide, which
  in v2 set hw.contigmem.num_buffers_dom1 and would fail to load on
  single-domain systems; the per-domain tunables are documented only in
  the multi-socket paragraph;
- patch 1/2 is unchanged.

Changes in v2, following the review of v1 by Bruce Richardson
(https://patches.dpdk.org/project/dpdk/patch/20261024174117.804304-1-divinekumar@gmail.com/):

- keep a single /dev/contigmem device for all NUMA domains, rather than
  one device per domain;
- replace the single hw.contigmem.numa_domain tunable by one input tunable
  per domain, hw.contigmem.num_buffers_dom<N>, giving the number of
  buffers to allocate from domain N;
- add the read-only output sysctl hw.contigmem.domain.<i>, next to
  hw.contigmem.physaddr.<i>, with the NUMA domain of each buffer, for
  every allocation mode (including the default one);
- no change to the EAL in this series. It still reports all contigmem
  memory as socket 0; the changes needed in the EAL to use the domain
  information are left for a follow-up, to be aligned with the
  multi-instance contigmem work. The new tunables and sysctls are purely
  additive, so existing EAL versions and setups are not affected;
- new patch 1/2 fixes the build of contigmem on FreeBSD 15.2 and later,
  where SYSCTL_NODE_CHILDREN() was removed (Fixes: 764bf26873b9, Cc: stable);
- moved the release note to 27.03, documented the tunables, the read-only
  sysctls, and why applications must keep using socket 0 or SOCKET_ID_ANY;
- the performance measurements from v1 are kept in the commit message
  of patch 2/2.

Kumar Sanghvi (2):
  kernel/freebsd: fix contigmem build on FreeBSD 15
  kernel/freebsd: allocate contigmem buffers per NUMA domain

 .mailmap                               |   2 +-
 doc/guides/freebsd_gsg/build_dpdk.rst  |  47 ++++++++++++
 doc/guides/rel_notes/release_27_03.rst |   7 ++
 kernel/freebsd/contigmem/contigmem.c   | 101 +++++++++++++++++++++++--
 4 files changed, 148 insertions(+), 9 deletions(-)


base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
-- 
2.50.1 (Apple Git-155)

