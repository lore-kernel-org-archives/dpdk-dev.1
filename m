Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518D0606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 23:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SioKh9pF
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 11DF640613;
	Wed,  2 Dec 2026 00:26:01 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id D0E2A402E1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 00:25:58 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so107886215ad.3
 for <dev@dpdk.org>; Tue, 01 Dec 2026 15:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796167557;
 x=1796772357; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o0cCiYE4lO/yHEyyvPYk9zhkJynyV4mcd9o00EDD6Hc=;
 b=SioKh9pFgohT9jTSikSQ5CqAZmLgtGSxzj2Hh4hgNt263IXD1ixWuT+ZNOZ4nzb2h7
 RBnFseIb70Mfklpz0FwEYrmjDuJCogwCHhmbMl/NouJ4/M5SqnEKZ1NT3S5LiQ5dhyG3
 lmP0iB8WEnGfSxTX/tJgc1REUmGX13HtRBwtLN51UT1gIcISmsxXGudoTTsop/LPuyij
 IrRrkYHdS66ppOIeAmiKytHEPNZ3wKPz8Mc4Mt2GElbTQGLYNoXQt/wgIRYoVuclD4U1
 zwBvO/0DDJIUUSu4EvbtImN9VlxUxN4n5d7VrUk1rjM2XHqBAfFlBk9b9SVu4PvO9beO
 dHww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167557; x=1796772357;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=o0cCiYE4lO/yHEyyvPYk9zhkJynyV4mcd9o00EDD6Hc=;
 b=sIrX9ZsFKpddZPpAqUt/DFlXp8cmbxkX0PMDXjJaRJ5axvppiTJLefcRA5JU5xUNFw
 HbNURwcfuaejBg5fdDFEZ4YVYcucX3hu75d64TM39/F5CKKgbZSc1KgVdPnj8BIsqpFy
 4Q5LSiXkmraNZecUuSk8v2KLNdxlhAYYWfqhEzbg0rFBjXzqVg9B55YdKiBMWHhUhcrI
 kWQ2xO4kiYmR5g9OIBJqhH+zOl4bXjxTmgn8/iAPj4vDYs3JbfAO8EWtILEE7eV5tOPX
 +LbSpMAt9YRbQGyKxktbVAO1EGo24/WAyyjPqIwCyJdqzo8M3Z7LAcdjoS5KlGYO0GzB
 76Bw==
X-Gm-Message-State: APuU4Z9sf3iCRH8Zy+JNKxLDFQ2B/4qtVA/VjCfWoDNq10FspJiEC3vx
 om03mLO06s5Pry2IVayOqxIpcRTzwaT0T5n2lw8Vv276mJPUNyDVgXOPfSNeWfb+o8XkU3/OIzI
 e0zb5dZ0=
X-Gm-Gg: AZFdTZfOZqdFCW/Bq6MsT+TKLt+IeqXOHUQw3r4AAaCAFzl1ijqi7XgCT+LlWpnpgt/
 dWBnizVNlLV4sK5X513sZtrVssxcSTmFIQSeKHtM+t5245YXXSwIoePoNocU6yDxI4dDOhDUPsz
 g4K/bUWHJMw/z68ZYu6k6Sqlsvr1GSegAKex+Y123UY5Nj0gSDNkBm2y3BmtdQrVyieTeEVZddg
 D5urqtXos6FTQnMORJVVABhaeMEQj28esN2jauMGaZmahj85bs5YXz5mzTBnXTdYM3/qxDBhhpj
 tDtuREzG6yz+oNCTgR/4MtbnmHzVqFOUaET64m9JDvr1z5RUtIWVhu20nwWLRuziGUqEeXnJiQ4
 uFv1ci5Hyffx5qkiOQJACY9LBNLPdVZ+2EVoLXXgvOmVJB/j5O+Bg8jmK8yV6++ig06tS2hyvcO
 3ZmgHUayIjPOO74Unr0hqXrk505PWmCWggqXHPjwYxlHogHzlrAMXp0xIJKSzpIPyAj32nJFanO
 98gYKIyMbZYI5Y5aBbRkAhqXTIUrO9jyqnttA/0OW9q0RwdY9KdmA6cNCtphAIXa41G25cndJL9
 z088kapQ4StZW++aW6IZgAP0yXC5uVxTMou+bUUewuhskvWqjpj8OfBIMN9AKgdTybG8
X-Received: by 2002:a17:90b:2688:b0:3ac:ffb8:183b with SMTP id
 98e67ed59e1d1-3b41c97ab4emr38499167a91.51.1796167557372; 
 Tue, 01 Dec 2026 15:25:57 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm301263a91.15.2026.12.01.15.25.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:25:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH 3/3] net/idpf: remove unnecessary null check
Date: Tue,  1 Dec 2026 15:25:53 -0800
Message-ID: <20261201232553.2143504-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232553.2143504-1-stephen@networkplumber.org>
References: <20261201232553.2143504-1-stephen@networkplumber.org>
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

No need to check for null before rte_pktmbuf_free.
Found by devtools/cocci/nullfree.cocci

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/idpf/idpf_common_rxtx.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/intel/idpf/idpf_common_rxtx.c b/drivers/net/intel/idpf/idpf_common_rxtx.c
index eb29024547..a92047b5b8 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx.c
+++ b/drivers/net/intel/idpf/idpf_common_rxtx.c
@@ -259,8 +259,7 @@ idpf_qc_split_tx_release_mbufs(struct ci_tx_queue *txq)
 
 	/* Scalar completion tags can outlive descriptor reuse, so drain every slot. */
 	for (uint16_t i = 0; i < txq->nb_tx_desc; i++) {
-		if (txq->tx_pending_pkts[i] != NULL)
-			rte_pktmbuf_free(txq->tx_pending_pkts[i]);
+		rte_pktmbuf_free(txq->tx_pending_pkts[i]);
 		txq->tx_pending_pkts[i] = NULL;
 	}
 }
-- 
2.53.0

