Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0D2606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0H3FdFw
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 93D37400D7;
	Wed, 23 Dec 2026 17:54:45 +0100 (CET)
Received: from mail-pj1-x1034.google.com (mail-pj1-x1034.google.com
 [IPv6:2607:f8b0:4864:20::1034])
 by mails.dpdk.org (Postfix) with ESMTPS id 712514003C
 for <dev@dpdk.org>; Wed, 23 Dec 2026 17:54:44 +0100 (CET)
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b9b4c43f12so912050a91.1
 for <dev@dpdk.org>; Wed, 23 Dec 2026 08:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798044883; x=1798649683; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/jQrnRjPmNyK/2x2Zj4ogRRu4OlMCFnx1dpLZV1JyM8=;
 b=t0H3FdFwrgC+Z0zOouCErjZpPcYTb7/yPD0njMVuyhZFpyNzVUH8ocjUM4YS75zqpb
 RbbBVyPWZuZtVR4facB4HLVPdJ+sCtM/+B7WUIJk61XUThwtsGfZoCxzLT+2BhVP5Dr0
 9efmERuRNsRfEGYM53s00N8uqlHCrFeVlSY7MhttNAaEk5SC+mQYhCx8XNmAw8JHMb8x
 Jmkibm8DbdTzxv4D5WfTc0vKlH/M8gS9E2B+DJX/BAwk0OzLH1rVcDeSv1DzB6X6PHdU
 2SbOV21yKlMgvMVMNM5dDb47eZcy38wEK+gzjqAAK34/GEWsIPvNeP+5UGwCpK4AH1QK
 uhlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044883; x=1798649683;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/jQrnRjPmNyK/2x2Zj4ogRRu4OlMCFnx1dpLZV1JyM8=;
 b=sNdrconkSFgGIrbv054FkHMyVQvVtJtd58TwWaV6qx9E/bMDOGdcqj3/K+c9TYrKp9
 VyDpvdBTmHJ8ZuJTsblTM1XV9+Ti6H2TV1iV1n748ZuaviChix/hrXekYvNY9Jtud76e
 Vk7PEOfH3sZJOjBBtRmC5+d/OJNo+/j447p9a9buk1x1u0Defvx8Tpqnon/JJRifZQ7q
 GvmxwRo6irYbrJjK+yzRximluIFWYiDO2bSIcTXW+J0s5FksOfG+dWtC/l2L8tb1Zq76
 Y+o5pfchOoczT5E8TqiViXqZCTWfDBOOt4R/MP/+KyU7bGCMKBcZrM2s7Yj5/kVdp7k/
 QMtg==
X-Gm-Message-State: AB4q+uHwMI45qo6AMN40EE5TIsa09351H919qsQdFuR3XF38tIHB59Zm
 YLr+GF4K/89nO6aZvWoCda2yG2daXWReib8dbvTT1wVpERa4cv+Cmkpten7EmOcq
X-Gm-Gg: AZFdTZdo74+2iuoLuNKb7JsvclA/ydoSayjsio5IFfvgmfCawwsD5EJGfZg+9zxgQJJ
 SLyqpYy16PcR+mSOY15sTKGpQ6YxLmo/jySIEJYnZZVZ4jB2frRJ9ghMHzTnxBomH2Bz23JFQfL
 DGekVLZOJCKtmlz62SlguzIjeIfAiq+j3X1SBMjqJiOTqiGaRjWyAdt5gyAfKLK4buvgTpOW29z
 8TaA3zEA9D0NOzYjZUQGtHXZRG8lofkJCW66dhHP6i2G+tl2o+Nsm+smsZ0Z7p/skW2oO7tgJSx
 jO8BemxdTgvcnIf8vxAArHzL9+suAugl7nxC3eb29PFKOC8bmfDlZEYYpTG4zIYQixx1Hh6WG0Z
 tTflbTzToAxtF6dfDU+5Cfq4/SXqCehcWMzCg/wT+IPNbPtOhwe7A1N9WOEDyb829hiXzMH424y
 9YjpTlEX5eF1ZBd5RNNkZ9qm1BEsAgKg1UvqzUSsFY+rs3a475sNUNwxhUEy4qiUvmy/RrIsJQK
 gcMuhD1BEwl7U4fOMQX7/arz0oiV/mbuwUKw2PmLs+Y0t8s/ui40JdyerlPv7SmYEku/lQmmp4w
 XxRataxGEMy3mSifV257BivrK5YowQtcTpblojZMYxDQzGzXI1GzGGQiPgc=
X-Received: by 2002:a17:90b:3841:b0:3b9:498f:a4c6 with SMTP id
 98e67ed59e1d1-3bbbaed234fmr5816609a91.1.1798044882647; 
 Wed, 23 Dec 2026 08:54:42 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm19377909a91.8.2026.12.23.08.54.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:54:42 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: 
Cc: dev@dpdk.org, stephen@networkplumber.org, Zhang Tengfei <zhtfdev@gmail.com>
Subject: [PATCH 0/2] net/txgbe: keep software filters on delete failure
Date: Thu, 24 Dec 2026 00:54:28 +0800
Message-ID: <20261223165430.53335-1-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series fixes two independent delete-order issues in the txgbe
driver. In both cases the software filter was removed before the
hardware entry, so a later failure left no software record to retry
the delete.

The first patch changes PF FDIR deletion to look up the software
filter, erase the hardware entry, and only then remove the software
filter. A hardware timeout can then be retried, and restore still
sees the rule.

The second patch applies the same order to L2 tunnel deletion.

Zhang Tengfei (2):
  net/txgbe: keep FDIR software filter on delete failure
  net/txgbe: keep L2 tunnel software filter on delete failure

 drivers/net/txgbe/txgbe_ethdev.c | 15 +++++++++------
 drivers/net/txgbe/txgbe_fdir.c   | 23 ++++++++++++++++-------
 2 files changed, 25 insertions(+), 13 deletions(-)

-- 
2.53.0
