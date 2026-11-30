Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2541606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m7KmEH8x
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id ECF83406B7;
	Mon, 30 Nov 2026 22:52:21 +0100 (CET)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by mails.dpdk.org (Postfix) with ESMTPS id ED93740285
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:12 +0100 (CET)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8b58d6f67a5so5421889b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075531;
 x=1796680331; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q9qcL23TX+rcuFHpz9pUynj1kRWxPuwAJBKVKV+zUII=;
 b=m7KmEH8xwfg6KFepf8hA3m74cLBNj6ZeoIaLqn8PpH5U6YTFgHO3Iqs/PN34hQSWJJ
 Jnf+yr5v/YyIumdoSd2REta5bLRpqggddcejpCQ/LdyuyhnC0VQ9lI/zBc1WgFbyotPK
 D48Yg2BiPvN4ER48WErR+vTUt0pnCcQ+M+Jf8ZnOfRYbri5g87jdFXUTz1hhDJFBUodi
 JeKCN5SyKv2w25FAjdS6VdksjOLQ+JjSGsR+kNloOaXNBDDv7N46Dnan9xUQAZJYkq9f
 6SRkH+DL8rReKS3mkMmnaGzX2eb9DBodZXK/kxCFKDPV851kjikXmocfL01P/kOQ2A5D
 EHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075531; x=1796680331;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q9qcL23TX+rcuFHpz9pUynj1kRWxPuwAJBKVKV+zUII=;
 b=Az5MeahRKd0lu4gyBSRF1kkMpgNkWp3poehLSvTN6jcscUkrulLHXZRfajcX+Tg8mW
 GGtmxUwQE7VCKxm8HFEzPXHiIXmLFoYgiTeAwDv9JVZ686m8S6m71ndabCE1DEfsTuun
 cBcMjUuCb7dDgXaH+CsIIn3w4N8CPt6haGoZcZLSu8EXsXPfg0x56fggqZrSwL9WT/0c
 hOPoOKEBs5l8Uai/Prc3VqdgvTzxiy/mepuK7xG9OP5UI0X3wHVdK0SyFOi7lrmn9+rA
 +7TBErdtX5/6r/9zVhAPJdveGco7Uqsh31k3POObDHRpo6cBNoZimZIJDllsHfs7p7tH
 vKbQ==
X-Gm-Message-State: APuU4Z8CJ/kMfEhm0/WeGZl7rJaRZaJ0dgYdqrn4iVaZZiIYpPOIZQmx
 KwBcYetps4Mw2jZgo5nJoBScmgRpkqpEoZpcGnD/YAakA5IB2eCWTd2RGcxLrb96Ej5BeScKfbZ
 dEBQRD8A=
X-Gm-Gg: AZFdTZeZdDyaWXGAuHjTCFKcrPv4YBsQwz0C/AehX0EV+DPS6x+LOtQWmJkLdNhLZ6W
 5bf6J9xfdTOFlZCVhM5THTvSei54QkDtdZtev/FiBfHas1njACEtR4U+n0bpMdcLUXow+DK38L1
 4SpZMAUr5VgDCcfMFG3C+J6PhVzPIpUFocspx5bWB6p74+LIsBkwRnx6DCOckWsxH4q0xjgOUng
 Ec0FiHBJeUlDyh3FDu6A7JCcLFzolSe8456al3lCujUPLJ4b6u2PXkDxdAsT5XHyTXfD/qGWCso
 vTspPd2h8LFlh+QU9pam0km2+09HBDrDWQxJz+eIwHhQ8WSwjbnmzzRsklOTqjv+XzF0NGLmYx+
 SL5n/sSm0F6ywwNR/YlCpvzmUHZGWYmcOgTDblQhRJq5PMdYkWtOwCdRcMPR4Nplg0Ba9NdF7KO
 Y67wBJEZpnQ5IOf8CDHNwedmrPrLR5aiVyPDlpcD0MrYmKpj6m/L0HWvXKfz2MUufhWSFsEKvtv
 y26kKDQQiEjzAv7AJ+fwZ1XtxobhikjwTfpOTcHbfyYE47Zc33g+Z2lgBcqvzK6S/XgWtZl+V7C
 bd2ORY/QnkRlfYBuAKYnEE9Pyft82rUUy3V9X1CnfSCykwlZEPL618Uyg9DsIhBr0sB+
X-Received: by 2002:a05:6a00:1c97:b0:8b5:7fc8:866f with SMTP id
 d2e1a72fcca58-8c87d32b004mr31523824b3a.44.1796075531406; 
 Mon, 30 Nov 2026 13:52:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 08/38] app/testpmd: fix unreachable VF traffic error message
Date: Mon, 30 Nov 2026 13:49:14 -0800
Message-ID: <20261130215203.886245-9-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In set_vf_traffic() the ixgbe specific code ends with a return, so
the generic "not supported" message after the #endif can only be
reached when ixgbe is not built. Clang reports it as unreachable
in the normal build.

Put the generic message in an #else block so that exactly one path
is compiled in either configuration, and drop the now redundant
return.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test-pmd/config.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/app/test-pmd/config.c b/app/test-pmd/config.c
index 8986d6998f..5f255d2630 100644
--- a/app/test-pmd/config.c
+++ b/app/test-pmd/config.c
@@ -7301,12 +7301,12 @@ set_vf_traffic(portid_t port_id, uint8_t is_rx, uint16_t vf, uint8_t on)
 	fprintf(stderr,
 		"rte_pmd_ixgbe_set_vf_%s for port_id=%d failed diag=%d\n",
 		is_rx ? "rx" : "tx", port_id, diag);
-	return;
-#endif
+#else
 	fprintf(stderr, "VF %s setting not supported for port %d\n",
 		is_rx ? "Rx" : "Tx", port_id);
 	RTE_SET_USED(vf);
 	RTE_SET_USED(on);
+#endif
 }
 
 int
-- 
2.53.0

