Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE99606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5bxVwQ0
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 51D4E40235;
	Tue, 15 Dec 2026 11:20:42 +0100 (CET)
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
 by mails.dpdk.org (Postfix) with ESMTPS id E76B8400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:54:29 +0100 (CET)
Received: by mail-pj2-f4.google.com with SMTP id
 d9443c01a7336-2f04824c47bso682335ad.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797299668; x=1797904468; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JYrO4dO7P2DVt8DF71k9lkA9RdLBe7wlhKCESzAJh48=;
 b=x5bxVwQ0t3pR+YfzR1NIvkHs5uvAtW1SmSeM7vjQ4Tuwi5OjwhxD5xwlZTd80XoMCR
 wiXf6Fxwp9l264M2Pqzz8c5aS/P3Emazby5Ee1NVeYoeomPCcwuaNdNsItylKgeheL7Q
 fyfLaEZaKcWvtqLbdjc9mLlSGbUO3Vf1A0h3uZMAAd+0uLVPqXXuvInm1L1QtRYbltEI
 VKOEFTEW9f7fZrhYpLqPh6RYZ6u5/mribZzG6dW/NLx5YEG+ZP0JJDzepQ5VWdhcCRpc
 8WNei+Kwbh/ypvXQ9P7mP/dLH/xe4nF/7kesgwNLgvoyJIUH3SVqlEmmX8y/VOUfatrn
 WBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797299668; x=1797904468;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JYrO4dO7P2DVt8DF71k9lkA9RdLBe7wlhKCESzAJh48=;
 b=sUMVS4aMNuvQp028tNPg5JCbhynjUGvWs129DcykCzUjVPUcMXGPoFJ8koupuK8AJl
 X76tLq6sQOmqX85QbGvSOzmuvdeHHhhyIAjtczCqCW50yMyRvJRdgYxPs3kHntMYIBkN
 ei1XFOFkLHZjHMCsuv9SN0RJsTS7A5NqmvqF12FyukwrFKVMYQ3iC6Q6Ew9dRVP3wgW5
 hfJTCEa0LYHz17X7KXnJ7sMi1dyoXK4lHcjtFfhBkyjzQ0tcbn0R1kmnNbXputobDPuq
 6R83FlaxBFhHlaW1Gl/Px2SNIJL/6oj0Wt7udIxnrAyLTozolBjDmJNlEtYzK7D4mxFr
 26+A==
X-Gm-Message-State: APuU4Z8KW0lyEEH2r38Do9Viuc3hEu+7IvfGEJqTGB0+9GmGe+Fto+mR
 vsYVW6Z4Zr1fwZVoI7AKAJZ86TTBHSyYhJPjfNu1NeK0YQ9kQ15HyR0+
X-Gm-Gg: AZFdTZdEU0t7izdWsAkbnFFwEwIvSSudcfmXgUuoJ7c2ihIF2fG5LMinmBTDdmkA2nA
 FoWVngkv8EDobkZ8Sjor1hDcwIyizHyZ7PK8A95y4eD64QNgUhCIr+wylsK1fqiFuP+p0vbMXeo
 b8QQ7hu0cRJVlnubLx8Qcyid1PiU8h8edtjQgWBqebf3oZewaoH7/uTzAHArWTB0xil3pTm3f1O
 XHYySzKvBIs2HuGdkdmeo7aeFcm/5oNOHiyqTRYLOYpdchAEkXvGzRw2c2zssEVMeMizbkyshys
 WEST66qSzUAySg5OVDL1ujvXqgWIdZrK9o/c6r4yzJ+gwJwqa5fQ+zJmp6BeogYqD4RUSh1Gonb
 /OFlfafhZ2TSrV+Iw7VDfZ7v6y6sb+BpzcDtRm+0Qy9OwiAh0v19bzA9FCuInCV6QzdwcZsuS7Q
 /7t0MrtzSBd0RifZDmbjiDp/brvErrQ6ok4OXrdcnrDrn109aEk2zuiBcM7WzA43h4kK3PB/hoZ
 j9vBAgE6dcIKc8XEwSihE6X9ZE0IbNZj1WiaLWqj4J6wGS90vTUqL+p4pWnky3eFnHMitpn69ld
 Ia2Eo0ETfG8aXNv3Xv/u24Z2b2+1QiuGF7hORDxY9wXRUFih4btgutZ1l3rFd4xYjQKnKJBaIR6
 mJPAwyoHAi/W1/q8=
X-Received: by 2002:a17:903:178b:b0:2ea:8265:7320 with SMTP id
 d9443c01a7336-2f4a9521094mr73045755ad.56.1797299668341; 
 Mon, 14 Dec 2026 17:54:28 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9adbdsm1991955ad.49.2026.12.14.17.54.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:54:28 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, yangxingui@huawei.com,
 fengchengwen@huawei.com, olivier.matz@6wind.com
Subject: [PATCH 2/4] mbuf: use L1D cache line size for part2 prefetch
Date: Tue, 15 Dec 2026 09:53:37 +0800
Message-Id: <20261215015339.3359462-3-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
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
---
 lib/mbuf/rte_mbuf.h | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/lib/mbuf/rte_mbuf.h b/lib/mbuf/rte_mbuf.h
index ad72328..727c5b0 100644
--- a/lib/mbuf/rte_mbuf.h
+++ b/lib/mbuf/rte_mbuf.h
@@ -101,8 +101,8 @@ int rte_get_tx_ol_flag_list(uint64_t mask, char *buf, size_t buflen);
  * Prefetch the first part of the mbuf
  *
  * The first 64 bytes of the mbuf corresponds to fields that are used early
- * in the receive path. If the cache line of the architecture is higher than
- * 64B, the second part will also be prefetched.
+ * in the receive path. With a 128-byte L1D cache line, one prefetch
+ * targets both parts.
  *
  * @param m
  *   The pointer to the mbuf.
@@ -117,9 +117,8 @@ rte_mbuf_prefetch_part1(struct rte_mbuf *m)
  * Prefetch the second part of the mbuf
  *
  * The next 64 bytes of the mbuf corresponds to fields that are used in the
- * transmit path. If the cache line of the architecture is higher than 64B,
- * this function does nothing as it is expected that the full mbuf is
- * already in cache.
+ * transmit path. Skip the second prefetch if the configured L1D cache
+ * line covers both parts.
  *
  * @param m
  *   The pointer to the mbuf.
@@ -127,7 +126,7 @@ rte_mbuf_prefetch_part1(struct rte_mbuf *m)
 static inline void
 rte_mbuf_prefetch_part2(struct rte_mbuf *m)
 {
-#if RTE_CACHE_LINE_SIZE == 64
+#if RTE_CACHE0_LINE_SIZE == 64
 	rte_prefetch0(RTE_PTR_ADD(m, RTE_CACHE_LINE_MIN_SIZE));
 #else
 	RTE_SET_USED(m);
-- 
2.33.0

