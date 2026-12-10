Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0C3606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=XB6GkoQj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 672094027D;
	Thu, 10 Dec 2026 11:56:37 +0100 (CET)
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
 by mails.dpdk.org (Postfix) with ESMTP id 80E6940150;
 Thu, 10 Dec 2026 11:56:36 +0100 (CET)
Received: by linux.microsoft.com (Postfix, from userid 1231)
 id 1A7C120B7168; Thu, 10 Dec 2026 02:56:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1A7C120B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796900192;
 bh=NxZQFTemZ1h/1DPGl/rnxipapND2Uc0zm9WfP9wLmfE=;
 h=From:To:Subject:Date:From;
 b=XB6GkoQjhLjO5AEPeiwDFGyq5WxcdVi3iAgeiyz5ahARwvAKbJkpeBItPsKRK05ZP
 PFt/1nKdditpo/b76WNMugjv8BHmwxManVdQJwUmX6ZMFj7rHH2ZCDyokNPMog7GM7
 ljQ18wlqWrqbaIichc1tGZqRELBA9u1uhJY218vo=
From: Aditya Garg <gargaditya@linux.microsoft.com>
To: dev@dpdk.org, stephen@networkplumber.org, weh@microsoft.com,
 thomas@monjalon.net, anatoly.burakov@intel.com, stable@dpdk.org,
 gargaditya@microsoft.com, gargaditya@linux.microsoft.com,
 ssengar@linux.microsoft.com
Subject: [PATCH 0/2] net/mana: fix recovery from long device resets
Date: Thu, 10 Dec 2026 02:56:14 -0800
Message-ID: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the MANA device is serviced, the kernel reports a fatal event and
the PMD tears down its verbs resources, waits 15 seconds, then probes
the device again. If servicing takes longer than that, the single
probe fails with ENODEV and the port never recovers, even after the
hardware comes back.

Patch 1 keeps retrying the probe every 15 seconds while it returns
ENODEV, aborting if the port is stopped, closed or removed meanwhile.
It also stops announcing a new ethdev when re-probing an existing port,
which otherwise prevented testpmd from resuming forwarding.

Patch 2 fixes recovery when more than one port is affected. Each
recovery worker previously probed every configured port, so with N
ports each was probed N times and one port could overwrite another's
verbs resources. Workers are now restricted to their own port, and
several teardown/restart races found while testing are fixed.

Tested on Azure VMs with MANA, single port and multiport, using
testpmd. After device reset, forwarding resumed on all ports in the
same testpmd process, with no errors.

Aditya Garg (2):
  net/mana: retry probe during device reset
  net/mana: fix multiport recovery resource handling

 .mailmap                 |   1 +
 doc/guides/nics/mana.rst |  23 ++-
 drivers/net/mana/mana.c  | 347 +++++++++++++++++++++++----------------
 drivers/net/mana/mp.c    |  22 ++-
 drivers/net/mana/rx.c    |  21 ++-
 drivers/net/mana/tx.c    |   7 +-
 6 files changed, 257 insertions(+), 164 deletions(-)

-- 
2.43.0

