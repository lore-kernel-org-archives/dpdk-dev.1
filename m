Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5554C606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 19:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BsxeS4aP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 44F3B40E3A;
	Sun,  6 Dec 2026 20:59:46 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id DD3254027A
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:42 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8e0fb8ca55aso219960b3a.3
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587181;
 x=1797191981; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DivFkBqlEK/R3TLeBT2ax1oE2yGupqQvjyyBYib3MH0=;
 b=BsxeS4aP2qU/QajKXvW8mppVV/SECGegbKhtnaXQ5kvR3llFPTe18uokHvUG+7fylf
 SEdMxnfpbZLPKLjRTkFHYZ0p6EIAyPFFE8qVNEzEvJE7FrGu9UzguDw5+Mo8RtGxAhwM
 HyqfoQ5o1fVNDG+tRDMBcdsMRgS6Oa9eyGQl1sFnG9QMB7kehZZeb9Cb5ot64pAM788j
 3ETtjUyjEUoEKJQrhJDZHguU4DSnHvscOk7fxDM4TcG9nO/617cBL53XvouCqm8PqfYD
 sEqoit1D7ol7LZZjtdPAj4U9laoz4e2axZY0mwxprZH/Rhy2ELHZ4RLf5klxqlhdTNq2
 Oa3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587181; x=1797191981;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DivFkBqlEK/R3TLeBT2ax1oE2yGupqQvjyyBYib3MH0=;
 b=lODKx+Cql9f+FsjTqfkUMV8lAQZeAothPEGjZrDbn/3MChl1bEr+V3OBbyGpOKf6F+
 i3A3KdHCHtD/PnZ4t4A9pyWAt57oMoP2eK1es/czC8fjiSeNaSGY4qUu9UclHNQHHs4g
 bUeuD3JOn8XaHO5nvZuUhiKo/B98AomJdp4xnGp4aQKckGamiPtSw/q406b8cyZ1PByo
 R/ie28rhybwSQjzbZfYHgn/rmIbTxMRTB5jQq8je+PpjYNOUrvQ6UIptVDFKSOwj7+G9
 dwVGyoK0KwQcsrWC8wEY+3FqOO83b5oF81P3KXVd3O46K0j/n1jcDzgrDhfMrsrKRup/
 wPiA==
X-Gm-Message-State: AB4q+uFEjHGAAJDqoDp7nFc52eHXWcxNK1eKC1V2TbRx5SswoxN53Ym5
 /Oy+iAvXjROa2KAge5qt001iF6TrDeozt8B356yc+vEwh55UXZYxQSkh0vpUgFUQWdwOYs+ySQf
 VryLNK4w=
X-Gm-Gg: AZFdTZc+OIPzBr0y8iVFYVcPKXle2tmsyVXJWDmH7BN/KwHx4Qs2iAKc7nd7UIhKGFC
 xvj553vVCTfhOzYH8b7FshMve9eBmdZsLKqf2r9i/nSyt/Es9/3rdAhEgkC0rBC4250Q1WpIrMK
 tNFfEeqVI8xdDShtqGsjeJBkmb/fLd9SvXyVyTuCjK/sm3R3UAFgO+nmOS/MG0NmCI5308IIlG9
 7lPjr1l2MgFmHE49k5F7uudUTujT+8fneC/deYwURl12I03rQSDdp4Ac2W+nGHcjP0nB2osiezR
 u4MBkSZ4rVNmDU1g3mE2BF5yrwvdtaaJT8jYhG18qPeckq9Y1dHKF0uAF9KZBEJTh7fsShwv4OO
 wRtlWa4gSKCydAiY1uWDOO2v9O5JwE+Bv8ebjNPOPQZpHwRoGUxiQrSsw/z6lmqQ+/1XYSRNLgD
 56yp6qlMkdYrCAA0NA9ZeBx9vAxoOYclNxm5IJvn7UO0aHSffgRlJbFuNeQb3z3vKkNecF9a2kz
 zYtcCQ2yS8V8bNCgzKKxi75pEy8e6MQQCELypAZ37inMOkiCjkQYpCFsF8LXp19rhDvotjk1pkQ
 nQH/SYELuBPg/3SgVzntVqqSfehL/HbX3XnPlAt4lGNW+1ZyOdaR+EdVTo/YHT1KjNmS
X-Received: by 2002:a17:90b:3901:b0:3b4:52b:4dd with SMTP id
 98e67ed59e1d1-3b5e06c6053mr7899022a91.65.1796587181389; 
 Sun, 06 Dec 2026 11:59:41 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:41 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>,
 Ori Kam <orika@nvidia.com>
Subject: [PATCH v5 1/8] ethdev: reject hairpin queue in add first Rx callback
Date: Sun,  6 Dec 2026 11:59:06 -0800
Message-ID: <20261206195937.3185438-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206195937.3185438-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261206195937.3185438-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_eth_add_rx_callback() and rte_eth_add_tx_callback() refuse
hairpin queues, but rte_eth_add_first_rx_callback() was missed.
A callback installed on a hairpin queue is never invoked.

Fixes: cf5516696d77 ("ethdev: add hairpin queue")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/ethdev/rte_ethdev.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 13c82a2783..60dc8aa2c8 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -6234,6 +6234,11 @@ rte_eth_add_first_rx_callback(uint16_t port_id, uint16_t queue_id,
 		return NULL;
 	}
 
+	if (rte_eth_dev_is_rx_hairpin_queue(&rte_eth_devices[port_id], queue_id)) {
+		rte_errno = EINVAL;
+		return NULL;
+	}
+
 	struct rte_eth_rxtx_callback *cb = rte_zmalloc(NULL, sizeof(*cb), 0);
 
 	if (cb == NULL) {
-- 
2.53.0

