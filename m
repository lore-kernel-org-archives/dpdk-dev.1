Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1E7606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C8Ie1DHL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D26C740611;
	Tue,  1 Dec 2026 20:32:49 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 23750402BD
 for <dev@dpdk.org>; Tue,  1 Dec 2026 20:32:48 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0213202fdso62832685ad.3
 for <dev@dpdk.org>; Tue, 01 Dec 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796153566;
 x=1796758366; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DivFkBqlEK/R3TLeBT2ax1oE2yGupqQvjyyBYib3MH0=;
 b=C8Ie1DHLCeZaZUH4Q4oo2aVlq5kBnA/EqR5sNFoTyx97e2n/hq/c1u/gfsq5G67iOI
 xtcZ/epPm6EFsXBw7vfmeOUByZKg8uADkd299upWgLau97t4Vgb4KaH4qeWExpuXArLr
 2mXBCcfBAA71442iv28jztE/gl9bK8KknIe4hVa/p8rdccoogURSHKNFiEEIoDgrHM5L
 kYLxNsW+2bOv0hU2Iq9gQYDn68hduqJPCDbmRwV8OMmC7iqPrt5+trVpYLrlIFw03WHI
 ZF8V7SL3Y3ZNeIiYrGJCZ/ASG4zve4X0uUjzezVwEd0T50RPix+5hwWAbKiYfNDms/NY
 JyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796153566; x=1796758366;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DivFkBqlEK/R3TLeBT2ax1oE2yGupqQvjyyBYib3MH0=;
 b=sD7w11x57+f04gYVI7TPgCDRIkSn20DmVni60DZBLePXm38QjOscR6jMG6RVN7+Eny
 lAsSVq965PkO6k4uMm3zi96ebP30qmQjk50JxiWsHJbspiFxEw9ZS6F+4gDKbKao1oxN
 Pa0Ku7OPoCSMCwv9O5P/6Q6N313ZZBp+ktB6EHUEsIteApbFr9lGT5ME/RUPRQ0zMrvl
 W0H9oLZYiZCf5JOVBcRSqet4LWwnURuvM0/lix9oicUroCfqUAUrzKXkHmQzi2VdsJje
 ZJ+5JoKaNrPScGMncX322TpvLjR4eXMcfL+wAA3xAQBwDtuorshfnX+nk/tsAQVtczWI
 OHnA==
X-Gm-Message-State: APuU4Z823dT1qukJqnQ4FCLQT9Xhl4YhJJDD09wx6nHidU3D6/suPGET
 1clhuib/XKdn7MkIFOol/t8a7gi/kRNF3VnNLhE+dmjddplqbrRFq0ABgBC+BkJjcV0uFvtf6eQ
 g5hAl
X-Gm-Gg: AZFdTZdIUm8pu8RAqLNqpRk12FJJG59BU4qHQncpV5vwpvj+bxCKvzwZLAH1Vdt8zP5
 1vjxGbS3ucg9re/0ZfcXuj210L0ixzdXF8FnxBrCNmEzgoWHRuT31Dpwbx8FMxBs+u4NL62v1GA
 kTjwN4b0gcmS6B8o9Uru7GFQZCJiLmAR5MS/Rvntcum9m0OAtIaFeQ+OICdUDVo6NvO9Bn0VJLP
 wSsiIgmiTNbk5G3MEnkDVfU71SKrNfQbyt2pJVW6waLDtaC01eXiXI9fHrVdZ31Q1AchXayKNrJ
 1UMhVuye2a5v0mOkfti0cbASQJxbDcVF/HnDwVAUVOMNkLqVOn1B1q7y9/HIdOOs4hKi79ctEGy
 T3ccVFa5MZyAb9hJD+JnndNmPRINE2wuQ0p6Jde44mnufs9PDSyajT/rdwP0uRYCuxsMjFjAn7c
 UNHANhBr0IEMwsNN/iJIkSdbITXUR8KhfIclqNC4FiVaLa2EL1VoGOtIBKMWqgjsnJ/THEbG4XU
 JnDUkU4etnO06zxRE6ODVrTFo3wqvWFhpzNzwKZZ+iJauwx4dDM6vEFigyJ+O8872BLgy0YHUPO
 SffI9VzalylqZm9ihHl7N38EM1iUwg4P+fBHd5YdPNNvc/efndQQ3FxSPqX4qRONnhJp
X-Received: by 2002:a17:90a:d2c6:b0:3ac:4e18:237c with SMTP id
 98e67ed59e1d1-3b41c57565emr43712152a91.0.1796153566398; 
 Tue, 01 Dec 2026 11:32:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm23264700a91.0.2026.12.01.11.32.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:32:46 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>,
 Ori Kam <orika@nvidia.com>
Subject: [PATCH v3 1/8] ethdev: reject hairpin queue in add first Rx callback
Date: Tue,  1 Dec 2026 11:31:10 -0800
Message-ID: <20261201193243.1008280-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201193243.1008280-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261201193243.1008280-1-stephen@networkplumber.org>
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

