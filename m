Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3FA606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 02:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7INjb05
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4E24B4024C;
	Wed, 16 Dec 2026 03:48:16 +0100 (CET)
Received: from mail-pj2-x0b.google.com (mail-pj2-x0b.google.com
 [IPv6:2607:f8b0:4864:39::b])
 by mails.dpdk.org (Postfix) with ESMTPS id 376E34024A
 for <dev@dpdk.org>; Wed, 16 Dec 2026 03:48:15 +0100 (CET)
Received: by mail-pj2-x0b.google.com with SMTP id
 98e67ed59e1d1-3b56fd1ac34so86879a91.1
 for <dev@dpdk.org>; Tue, 15 Dec 2026 18:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797389293; x=1797994093; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6teu28yHyOUCnY9Paid5c+5Sd3oyaU94sf7j3XrpL5U=;
 b=b7INjb05g2Qz+1hdS4el2ep310pcdiZEHkEPJAU/LHJhyM5vV5JzcebpIOB5S47Kpj
 SQuL5o08f/l6o/AfAdApw3rGZPleNcXwTnoSgyJ6PA1fZ+v4rmRjhhOk4dIHvIh7raR8
 nOtfEVu3T+2sQ8WiBfk7zxV+ysK+v7PziMONTjN6jpYSSoNFQ9Vzmj6NnLBgDkcqv29h
 7x23lvjie2BshJQCF7KxzcH1eMD3RA0WSG4qeATYTwLIjOBkmLOMqe48Uf+isSM+/DgD
 YLzlmsXO0s106iAIj/wnMnR6qW3z31fEQ569xBnRYZoDO2HzNG/epPUpS2sYyXqExUDF
 Qfpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389293; x=1797994093;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6teu28yHyOUCnY9Paid5c+5Sd3oyaU94sf7j3XrpL5U=;
 b=hwSqfLhIEEqrkmm2IBNpjLyMgjvlsNpWBFrQDiXA6qL37zxpgf6NyVAq0FRmjDsfAq
 2MYe1DtF9IXGZRSYINBJJbCU+m0Ck1mR5YucUZgmU9Wmpj8VEmkSklX7AxmcA7OxqPha
 mcsYhR4noFIeQgNfcE6p/tHKZQV8nWJra1yckmJ8OB21C5RsWtSvAT7eZEqbacIogvLe
 lnuXB0bER86vglFObS/u5q8MdHwhiJctMwHFkoK635J8WEBLfNLjkTWJNhwsgnBakuCW
 xttBztLwjQgWlX1fqsqoOLvL0pfXNS8LpttJ5oCZ8i81uYdrFzHQh+P9b93aM9+Ix9Dt
 3Y5w==
X-Gm-Message-State: AB4q+uEzZqTC+764LfMyAYtBUQfJa9fnn8htTzkCy9Rj1XSqIVL2H8Cu
 FZua2HZPHCfbAbr+/FmAojaXRakGhEK1Uu4wZ42AhLuihIEnEsK1k9Gv
X-Gm-Gg: AZFdTZfheNpllP5j2C+YtkwvQC6W/evEIwBC62NX1mz3nfY1+CYMfaWjcQFGUlsVmv/
 j39Hr7zhSR2+L+lTN+XNDntzRXd9xf5ib0PV4WukBseHAQ9SU9MY5UoDHsxcC7o/3+iRHlB98C1
 XTNrJFTyqRdAZJqpI/OCn5IHsbePULgZhElgY7xRkKrVeeu0qUHGI/CUJlfC6i6mJ05H2rLMHmK
 ypw4KynHOL0KN8amXo/Y7COlqY75umMagdzy1Q2bp6XeqgqQKHqiQl4F3A6IlGKb7ITyIQ5J9gB
 4uuYKldkADwsam8xgedguWtQ/HHhxy9mUtBoJGHCilnfk84dkXFvvGZ/4T44QkRWaYjrTwg4t76
 V/eDjaDECTSTNKZRITCvemdHFuY5o7ECw8DI+s3izaPHALH9WAi/1eONv3aLWSpvoOUQnvBTQOh
 dgLonJP8Rw83unM7tw/Qn6edI3XUMrZ0Mmjyf227zSVuDMjZOXvXRobFHcNQwsXTM4UciHLZvD5
 n936CdVepgDEWYniXKc537Xw6ql2Zx14i1qf0UtkPYIfez3gazXv2iYoITtWJFZcdnE+gZeQvNV
 z0frg7iEY5W/2jIdldk/1S0yOez+c1rcB390ym7BFG0b76+opkczsKTck+IEAMtMLRh2PJ1qWyN
 WHsBysHyij480BNtMdiNJQKWEn8VdZNnIOOyM
X-Received: by 2002:a17:90b:3d4c:b0:3b8:70b2:456f with SMTP id
 98e67ed59e1d1-3b94d188d82mr332425a91.29.1797389293480; 
 Tue, 15 Dec 2026 18:48:13 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9b3c8sm34788575ad.42.2026.12.15.18.48.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:48:13 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, fengchengwen@huawei.com,
 olivier.matz@6wind.com, tang_junfeng803@163.com
Subject: [PATCH v2 2/4] mbuf: use L1D cache line size for part2 prefetch
Date: Wed, 16 Dec 2026 10:46:07 +0800
Message-Id: <20261216024609.4018417-3-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261216024609.4018417-1-sugarbliss1206@gmail.com>
References: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261216024609.4018417-1-sugarbliss1206@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both mbuf prefetch helpers use rte_prefetch0(). On platforms with
64-byte L1D lines and 128-byte outer cache lines, checking the global
line size skips the prefetch for the second half of the mbuf.

Use the configured L1D line size to decide whether to issue it.

Suggested-by: Morten Brørup <mb@smartsharesystems.com>
Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
Reviewed-by: Morten Brørup <mb@smartsharesystems.com>
---
 lib/mbuf/rte_mbuf.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/mbuf/rte_mbuf.h b/lib/mbuf/rte_mbuf.h
index ad72328..659dce5 100644
--- a/lib/mbuf/rte_mbuf.h
+++ b/lib/mbuf/rte_mbuf.h
@@ -100,9 +100,9 @@ int rte_get_tx_ol_flag_list(uint64_t mask, char *buf, size_t buflen);
 /**
  * Prefetch the first part of the mbuf
  *
- * The first 64 bytes of the mbuf corresponds to fields that are used early
- * in the receive path. If the cache line of the architecture is higher than
- * 64B, the second part will also be prefetched.
+ * The first 64 bytes of the mbuf correspond to fields that are used early
+ * in the receive path. If the L1D cache line size of the architecture is
+ * larger than 64 bytes, the second part will also be prefetched.
  *
  * @param m
  *   The pointer to the mbuf.
@@ -116,10 +116,10 @@ rte_mbuf_prefetch_part1(struct rte_mbuf *m)
 /**
  * Prefetch the second part of the mbuf
  *
- * The next 64 bytes of the mbuf corresponds to fields that are used in the
- * transmit path. If the cache line of the architecture is higher than 64B,
- * this function does nothing as it is expected that the full mbuf is
- * already in cache.
+ * The next 64 bytes of the mbuf correspond to fields that are used in the
+ * transmit path. If the L1D cache line size of the architecture is larger
+ * than 64 bytes, this function does nothing, as it is expected that the
+ * full mbuf is already in L1D cache.
  *
  * @param m
  *   The pointer to the mbuf.
@@ -127,7 +127,7 @@ rte_mbuf_prefetch_part1(struct rte_mbuf *m)
 static inline void
 rte_mbuf_prefetch_part2(struct rte_mbuf *m)
 {
-#if RTE_CACHE_LINE_SIZE == 64
+#if RTE_CACHE_L1_LINE_SIZE == 64
 	rte_prefetch0(RTE_PTR_ADD(m, RTE_CACHE_LINE_MIN_SIZE));
 #else
 	RTE_SET_USED(m);
-- 
2.33.0

