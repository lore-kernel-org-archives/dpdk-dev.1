Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8551B606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 19:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z3/s84ym
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3F3F040296;
	Sun,  6 Dec 2026 20:59:43 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id A4FA54027A
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:41 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so1264013b3a.3
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587180;
 x=1797191980; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DXw0jhXA2z0w1M1XKp849zEGynxuR9UnWXSFHLxlK1I=;
 b=Z3/s84ymaAz64x0ATbf7L29FpEYWqfmnDD6ufAUJzvfcY/Aua1S+tHEqt4vlYY1VAR
 tQT1IAScekRHi/mAk+NFPQ4+qj2TTfTJgksn+EWWP+NEaJCv7FKVQmSf/D34o/k6j17w
 zchEVAYyIDZVtttuc2+CID1MbwpGjRk/yvdVppL8/mYbq3VJQEPekj2g5MioaJCoGE9T
 PQ4hAIQNc3quuMKtHRunysd3jbvP9CEMUVvMfPdOXGpdxfZ/Ht6Ks4aEk0FbT7yuvapz
 tyaRo7C19CFSkOkcSyR2j7TPlQJY9iOXFMmCLBhGSi/pHh7p/Ofo5I4ffftuAARh9IVQ
 KvtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587180; x=1797191980;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DXw0jhXA2z0w1M1XKp849zEGynxuR9UnWXSFHLxlK1I=;
 b=fv4/X13n2uYaRh2NyGQLhgSbo95iwQaNqo6tCkPdsMO/XqMSlG5fBHU8ytcgLIWgKs
 +N77X9NZgDBjSVWFVgVkLYQFFM8heJC/obwPcdRpx+hJKWHUeY+MhDN7eENtalO7vvrC
 pGY/KjQTFEDmzP+xzsS2iYdH+AZtJckSEqpxJhkqjT1XMNrTvfQ/eZcfaZ3MmqlkdgtX
 Sz+hn11r6o/wpJRTID4xjY5FyPFQJ4lusDKS/GXujSt4tPBDDDFDj9THVC4ZP+xbP4cq
 mGOJRQOD9z2kI3P70t71FM6PHXQajLW634JwnfCxr+Q2JDO0l3ljtgg2UEwTpl9w3rzJ
 y06A==
X-Gm-Message-State: APuU4Z+Yp9qhuCpKyQWTWHhaRa2/V3rrLWCvcFLC+jPUdDXDZdnWbNxb
 G7TSQe+1o1sbFRWUxOhBRBfeDCZFjZB5vCgsP1BCYXgDi54FNie847s6B5tjQ+tK60LNiRqTrpT
 UmWn1bIk=
X-Gm-Gg: AZFdTZdyCzv50eAlP6fngB28TiXcgResR6EjaDZIcVoAPkDU8/wZDsDjg7ypX7wj4Qj
 vEaKY3Y4a3PsjvZgzFCZneNt+XTQS63T+evOYe2ed3s/AOEhEtA6bhrWX0uLDiUb5H0khBXBBYd
 ghP7EGVhJAiAcEZpslTAtadhWTwcTITf5KypIPM8OROmUceobU8VD3COJNpe0h8bLMQWHWQ4PLv
 WIQ9hjxFIfVXQB1S81jnALv689WN+v9YANaprK32Hb7/N5NBJNIRh98q/e9Cl35ra4G2WAkduMF
 DzV0/QYx8Z9pLptj7nEq4kZMDvIqpV0FggnhNuXiX6+cgu9KlVO3vLZXSsYZjOt5SzVP+PrKUvd
 5X0SNMQyge77Y53E14Bgbr4xiNdpBvfPjMXzQWR05884hMgUJlF0gGqAYQi0gnnkCJeDIEpcpq/
 p/LhV0KHtGgY4Fl4Tszo7FCcE21vad4kIZ8R3fDE82fqZUwf0s4K8p/t7/rcByNQpp9cp6V2lt7
 hxZt780RpzfajwJYiggi+S8fMVrXZloPuBXswpwKs/kq5IhVO3usk55Ej9XAdXzlCyTnjkre8eH
 Ekc1WDcUcyOS6/VbNDi2bOVOcIn/8KrDexTOg3rjPG5ynD+RjfadT4PyIB0f7qsft2gH
X-Received: by 2002:a05:6a00:909d:b0:8e0:467b:9b28 with SMTP id
 d2e1a72fcca58-8e0467bac29mr3787806b3a.29.1796587180097; 
 Sun, 06 Dec 2026 11:59:40 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:38 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 0/8] pdump: fix error handling on failed enable
Date: Sun,  6 Dec 2026 11:59:05 -0800
Message-ID: <20261206195937.3185438-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261028141750.310963-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Capturing on a port that has a hairpin queue does not work, and it
fails in a way that leaves callbacks referencing a ring the client is
about to free. Fixing that turned up weak error handling throughout
pdump enable, and a gap in the IPC underneath it: a request for an
action the receiving process never registered is dropped, so the
sender waits out the full timeout and cannot tell a process that does
not use a feature from one that has hung.

The ethdev and EAL patches come first since the pdump fixes depend on
them. The EAL change and the pdump error propagation have to be
backported together.

v5:
  - drop the claim that a primary can get a request before its init
    completes; a secondary waits for the primary to finish
  - add Fixes: for the original sync IPC commit
  - note in rte_mp_request_sync() doxygen that a secondary now gets
    ENOTSUP when the primary has no action registered
  - take the port id from the attached device in the pdump test
    rather than assuming the ring port is port 0
  - mark pdump_autotest NOHUGE_SKIP, it needs a secondary process

Stephen Hemminger (8):
  ethdev: reject hairpin queue in add first Rx callback
  pdump: fix error code when adding callback fails
  pdump: validate queues before installing callbacks
  pdump: release BPF filter on error
  eal: fix IPC request when no handler is registered
  test/mp: check request with no registered handler
  pdump: report secondary process failures
  test/pdump: check secondary process result

 app/test/test_mp_secondary.c     |  85 ++++++++-
 app/test/test_pdump.c            |  23 ++-
 lib/eal/common/eal_common_proc.c |  55 ++++--
 lib/eal/include/rte_eal.h        |   2 +
 lib/ethdev/rte_ethdev.c          |   5 +
 lib/pdump/rte_pdump.c            | 306 ++++++++++++++++++++++++-------
 6 files changed, 391 insertions(+), 85 deletions(-)

-- 
2.53.0

