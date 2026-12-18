Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B953E606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvQ7lSeu
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 225354062C;
	Fri, 18 Dec 2026 20:10:03 +0100 (CET)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by mails.dpdk.org (Postfix) with ESMTPS id 0A2544060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 20:10:02 +0100 (CET)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so549721a91.0
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797621000; x=1798225800; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RA/wjlstH80HaxfMqtv/hJkMTskRhr16FIWR3AN3Qjc=;
 b=cvQ7lSeunnjhyVzYEAqQkZAoLs4VbWjQijzSopVMAk9Nr7BmOo6JLTSmJg/abhy1tm
 /woTKN8PCE2RineOSaEydUo1rPGlCf6pPNXi49NH9JOIGMhaRPL0gfpJidXk/n1ciWhz
 Mk32StvMtTb7sigHIcibQifQb+SnvXDPRWxg6k5Rgbgm+KgWjXnX9LnqztiOqR9yPh5m
 1kK0c8VhaH9JZVsviiVa3vChpjuQk9o/i59lR4VIGxY3Y8F/lWtzRd2glGElBnA097vO
 mnq1+VLsUiDKuX5XaNuGWw98eHPDjmMMwct6d9mNP75DbjEqGmX8P3SxO7Jstq9i72bd
 mGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621000; x=1798225800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RA/wjlstH80HaxfMqtv/hJkMTskRhr16FIWR3AN3Qjc=;
 b=d+Z7HmWqLp5q6trMXQvs0YdwnbZ20c04ZzfGWHWHzhTLMVMQ9rU0onAPWT2h52w9iQ
 i+WyZlyq2OJ+KXBe2EcuMu/qFcxTcu4tjF15Bn3CqHBjFL11Nj4In7Nl85d/eQH3HmLA
 o1ExgsH1eOR3iMkqLI4KLTm3ysywpxgLOSoXuK7guXszuWaiBlQSe97ZNW0Jl4MBCbSb
 T6i6C0De6CNsPtWjV5CmqgIDxBch7I+sQpnjkh/8hR3R85wobdt3kBp9G3QPPWOVHKgu
 WFKQnairADS2ZV72MfX9faDZU7Ie68D5gBcQT4UA5Qi83MSH/0LXxuxUz1HzmSxXLmQC
 ELIQ==
X-Gm-Message-State: AB4q+uGlDeqFi/DYu3EJ7qU9h3K2eW5+y7Cdq9ssLWY3jbfod1b794s2
 JPNa6LNT0VmuLYyj4b0x1MW84pqd2EVgEVtXlLwx6dFVE7sxppoVLL8va0Qfp94jTHU=
X-Gm-Gg: AZFdTZfjoE5+gGPr6sOsthgj6os7NWsk+aWrNxz07xEbv2AAJZp1sf3KyiDF8pTcHNC
 reVMjbJ45QRXidhCkfnN3h2S2aIp4vizfrPlLTsssiUPBbvJlcgspGzfkuv8uH2AmcsPzzkNdrx
 TwXGdEAhitfqMlBuT8rpHVJ0VMkFak4t36ER+fW0r/kMlhOOpGj1G7lyp469yGvsUkcQshbcugk
 roxBCRFZDknDL9xsaMh7Qxp69toBgoLPS2TjsObeJyyUKzQJvdHbNrOHsTLn7xAX72DduG0lJZP
 QHOvHdfGInN6AmZX3m0fD7MkrCUb+0BH+YOihVoJlYps4vczYBIEiPZ/5uki1D2MQQZqNs0WINv
 71N9yFZPxHsjBgBv9sER2GK4WVH6wLKfZGC0W7EkLsVcZxBtZDZHQoEKUgOrZo1O9/n166TLeYy
 5mfausxapfbeE0wUAZk/FLHoc0GL2AflB96gGkLWOJv27ySqzKybYwyqDFC1kOvW6fhzcPS3A24
 3uIp9Gn9n9i2Yn7E/ObKRAk4tOgPRx/WyrGsST69pG3fOF0rkdWVQP2B9s+Zx33i23TPyIDCKrg
 qrxnL9/Ytg7sjR7yKnxo8MNibHdiSvXg47Kc98fOWrNXy610TniRA53wV/hm0ZrS72C5D1xxvSi
 lJfRyCagUQ0A9KAVGo7P4TTMAHdXgDP2lZkXpOjOQxSFHWRw=
X-Received: by 2002:a17:90b:4fce:b0:3b3:c6b1:2277 with SMTP id
 98e67ed59e1d1-3b9a588bae3mr480284a91.32.1797621000268; 
 Fri, 18 Dec 2026 11:10:00 -0800 (PST)
Received: from localhost (c-73-222-131-163.hsd1.ca.comcast.net.
 [73.222.131.163]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6a4b1ccsm720933a91.2.2026.12.18.11.09.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:09:59 -0800 (PST)
From: Kumar Sanghvi <divinekumar@gmail.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com,
	thomas@monjalon.net,
	ksanghvi@zscaler.com
Subject: [PATCH v2 0/2] kernel/freebsd: per-domain contigmem buffers
Date: Fri, 18 Dec 2026 11:07:22 -0800
Message-Id: <20261218190724.805088-1-divinekumar@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261024174117.804304-1-divinekumar@gmail.com>
References: <20261024174117.804304-1-divinekumar@gmail.com>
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

 .mailmap                               |  2 +-
 doc/guides/freebsd_gsg/build_dpdk.rst  | 49 +++++++++++++
 doc/guides/rel_notes/release_27_03.rst |  7 ++
 kernel/freebsd/contigmem/contigmem.c   | 95 +++++++++++++++++++++++---
 4 files changed, 144 insertions(+), 9 deletions(-)


base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
-- 
2.50.1 (Apple Git-155)

