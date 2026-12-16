Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB84606A321
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D25qPLj2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 374A940245;
	Wed, 16 Dec 2026 19:02:30 +0100 (CET)
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com
 [IPv6:2607:f8b0:4864:20::431])
 by mails.dpdk.org (Postfix) with ESMTPS id 597B140240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 19:02:29 +0100 (CET)
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so1362892b3a.3
 for <dev@dpdk.org>; Wed, 16 Dec 2026 10:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797444148; x=1798048948; darn=dpdk.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UHfbS4hPHfsi/rEpDieW9TNHTGa1aPBIxEWLc2vzqfg=;
 b=D25qPLj2cthCuS3mjVF59n6kDEU/PZBeti4XmlR+D8EXFuB8ehsqso4Xdg03ILR+QQ
 76wvztlLnz9TTkD3AMtbYGhorT9eCQ+7mwgzmUI6tzXRRQJUjF8yr0SXlls6/vC8Rqs1
 w4KwUVxK/YSQ3SDxFHqQohFG8RGoqYO/r0XgGc/6cQor3c5k83GJNL9w7k5mK+4c9u2v
 01eTjWhgZzNckQZXLVWyAs0WpZxLOxI1wnGMSOAb5lDWdTrmxtswwE0bVWh2Wb7En4cb
 lNe47URx+XdMhXXdGQ1fXsJ2eqaDm/dsM/sj6/8g7f09aogsKHwV3UBg083+Ke81+lC3
 6nzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797444148; x=1798048948;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UHfbS4hPHfsi/rEpDieW9TNHTGa1aPBIxEWLc2vzqfg=;
 b=TQDL/MKTBS+r/LfpbRQj8h6bNNTXJ0fCFfMFbbc1cbK82AG8MgjomXiQ70rO7Gb3Co
 c2x+zyojMK6gzhGYp07hQ5RHbk5cNaNQunQmXJVQHfoT2r3n/z9TmRZqMrCqXrM2Dltl
 X5hwQrPwwVRXXJGbCa25lqvrR2GsqQL/aCOCn3OME/A+Dc4wt2md4xp3+UynRkPz3Oh0
 n+nJNL2xiJ3vm02+kQynLhCXC5J9RORsGhlzBzWQ2bV+N+OSBpCCBQeewgxkZHs4mDm3
 8yqlCTm8gTK92AXHvsdjIDf2D82JqvRgObXlg+CJbNF2YL8pmaiLN8Na3AelUixBYT9w
 JDXg==
X-Forwarded-Encrypted: i=1;
 AL+hErGvGQFLGfXNpzGxSrKxBtN+mq8iVZi7vIYQcUpt0CJ13i/kNTSulCgnYZA3q+E/MrtdHoo=@dpdk.org
X-Gm-Message-State: AB4q+uECJAtjkhOH/dcfLr7ft/MpDDeU1OvQcyyyfDz+/DJouG0ymFv5
 AFrjMxSoUtkFzBHau+dnArxxmZgW6LHCaBx/qzpCB+VA0VP1rtkmeejj
X-Gm-Gg: AZFdTZeGaLNPVOqZzT62pfXf1kr3UUh88bRSyuuzepDDb4kbCGQcdBc8z0EeI4eSQ8/
 5zcEEYW+Ix6Saan8O5NTGjO2QvTeX/RefKD/n7kZzAEDJlU2CcdXc7G6qShNFRKygfrpTitA2k+
 /yL6TPD793PfhGoiG1xboRMYPd3xH6sLzOYvJle5vcH/KburhL3q1raLpkawE7tgRy8wun/fafc
 IT2QbG9NKH1YBsZGfKSTOo852FIuw5Qb6f4l/gcjGvswScOjgIatAblbPd7L5TvU0qMfL24AMLE
 tG5c6DB2Hv7GiKQL5rL2J/jjPjkflgMUWCQjR9n2jQsTedIYwkZYIHx17gp26dbgbgRJlX3aegK
 j4Nafi5TX6Ih0a8m8tHISgVUcRaDbRzjfiFQDlX+Keh7i27U/lwMwq+rvjlbZGi8PAagbfWDUJa
 WfUpArtk+OSC4UjXySnRA5JSdoPjDmSqOXWLTRrIVcEsHsbCSTXKQx37o/qiVcKbCFY3M25MI6N
 memXYUaeT/nMRe9lFfUOcSLWLRRvq/UvcLHXSdMd3A/OsUrgRGImlTm0SUQ+8S4bYswOuePCZt+
 wzR2u8ldFFiY1ovAEpvU12yG2anFklzLBLQmY7h0gglBk8ZB0VIhlc+KIEEiqTCtHZEiDn+gRJy
 oUOqCPEGYRBht1sH4yOZk1DGS5eRu1Yrk9hoP5b/Zqg==
X-Received: by 2002:a17:90b:3d83:b0:3a4:f8da:2478 with SMTP id
 98e67ed59e1d1-3b94c9cad0cmr2345905a91.29.1797444147501; 
 Wed, 16 Dec 2026 10:02:27 -0800 (PST)
Received: from matrix (c-73-222-131-163.hsd1.ca.comcast.net. [73.222.131.163])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b945e3cea7sm3772489a91.1.2026.12.16.10.02.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:02:27 -0800 (PST)
Date: Wed, 16 Dec 2026 10:01:55 -0800
From: Kumar Sanghvi <divinekumar@gmail.com>
To: Bruce Richardson <bruce.richardson@intel.com>
Cc: Thomas Monjalon <thomas@monjalon.net>, dev@dpdk.org, ksanghvi@zscaler.com
Subject: Re: [PATCH] kernel/freebsd: add NUMA domain selection for contigmem
Message-ID: <ayLSEw+xXLQWu27W@matrix>
References: <20261024174117.804304-1-divinekumar@gmail.com>
 <ayJynG76BVe3e27M@bricha3-mobl1.ger.corp.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJynG76BVe3e27M@bricha3-mobl1.ger.corp.intel.com>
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

On Wednesday, December 12/16/26, 2026 at 11:14:36 +0000, Bruce Richardson wrote:
> Thanks for the patch, and agree that NUMA awareness in contigmem is
> something that is needed. [Note that there was a previous suggested patch
> to add this too [1], but it was never followed up sadly]

Thanks for the review, and for the pointer to Jake's patch.

> 
> While that
> makes sense right now in DPDK, I am currently working on a patchset for
> FreeBSD to add in multi-instance support for DPDK. If we consider
> multi-instance and NUMA together, we need a setup where we can allocate
> memory for one process on one NUMA domain, and memory for other processes
> on a different NUMA domain.

That makes sense, and I'm happy to rework this into a more complete
solution rather than add a single-domain setting that would need to be
replaced later.

Multi-instance with per-domain memory is also our use case, with
several DPDK instances per host on dual-socket systems, and NUMA-aware
multi-instance support in contigmem has been on our list for upstream
work. So I'd be glad to help with your multi-instance patchset, whether
by reviewing, testing on dual-socket hardware, or contributing patches
for the contigmem side.

Which direction are you taking for multi-instance: buffer ranges on a
single device, or one device per instance? If your patches are
available somewhere, even as work in progress, I'd like to align the
NUMA support with them.


> I think rather than just one parameter giving the domain
> for allocation, we need to add support for allocating a number of buffers
> per domain. For example, as well as supporting "hw.contigmem.num_buffers",
> we should also support setting "hw.contigmem.num_bufs_domX" per numa
> domain.
> 
> That would likely in turn lead to more settings being reported out to DPDK,
> such as the memory domain per buffer - or perhaps alternatively multiple
> contigmem nodes, one per domain (backward compatibilty being a possible
> concern here).
> 
> What do you think?

I see two possible directions:

- A single device with per-domain buffer counts (num_bufs_dom<N>, or a
  socket-mem style string as you suggested on Jake's patch), plus a
  read-only hw.contigmem.domain.<i> next to hw.contigmem.physaddr.<i>.
  The existing sysctls and buffer numbering stay the same, so the
  current EAL keeps working, and a follow-up EAL change would set the
  memseg socket_id from it, together with real lcore socket IDs
  (eal_cpu_socket_id() currently returns 0 on FreeBSD).

- Multiple contigmem devices, which may fit multi-instance more
  naturally, since each process could own its device and buffers, at
  the cost of a new naming scheme and EAL changes to select the device.


Thanks,
Kumar.
