Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94AB606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cWmkr3a/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9D91440DD6;
	Sun, 29 Nov 2026 21:50:40 +0100 (CET)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 06A9540BA4
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:39 +0100 (CET)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f07a960666so74111925ad.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985437;
 x=1796590237; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r8R/AWpmwsyvZBSNKjGj5UoOWK2a7iu8jDAGtnn1gus=;
 b=cWmkr3a/uun0POFu6g1qjf6VS4HTJjwLaDdEEctjVhYozKQZ5t2+iF+ns3pGMZJ6x8
 pQhpcZTCtBzNY1B+RajnHYL2mC2Bn7YeoNuPNRT4mmZ6BTIr5kwcRWYEL1xZtY4QkwuD
 Cdk/i0Qqw9EnAZf8VIT/cTy885ddDyhZ4lov5rq95dXNSPzv9gB9qRfcrXRH0o5S8yYP
 yE+nSoWAbSWG0neAFqXOkR7oYu0rQaNhAQZ4ZkDyyDqcw707hQbrwiruyIqJCFnX7naR
 HHe4/lu6D48lN26My8lUwLTIMj+vxBX6SmDNtjv6YVdN4WEXcZ7O3bKH4VuyllDkdMb0
 rYvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985437; x=1796590237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r8R/AWpmwsyvZBSNKjGj5UoOWK2a7iu8jDAGtnn1gus=;
 b=wKuk8b/xTpahgL7D66xae5x6aDrDW8OukBxdDvutJbFenYpbqC4lslNKcEmne/AQH2
 qc85a7VNtZAIRFcO7Ws/MFaXSAvWZI7u10L4SwWv8LMzLlFkEXm5taGslJLeKsO0F1O6
 AKirq89TEAVhN4AiHlprX09gLhlMVdzZ0umt8EnKj2pPrmsPgUs02bPWVmI71Q5wjIXs
 UlapEo9Yeg3z35tm5G4YrR93hcgpm128IbSKbxwVVA01heM/TWa58i3fDKuQb+Dnb3dH
 mWPSE21k0MnQr1mNqBoA3CMKAFmz2vqgWETHQeO+lBf80ClnEkdLN7Hz5OPAprX9/QuQ
 jK0g==
X-Gm-Message-State: APuU4Z/DvJER8ZCAFU0gV7k0bYfI+Eo0yTALhaJA7rQ/KVNrsDPJIqOH
 bqQtm5MuMFq3gIHNZ2Hpwyopr8mDpXmaEGrqPK0qeeowYp1xlac0p32C6yfx6eQlZWvA/6eiG7n
 J8CfB3bg=
X-Gm-Gg: AZFdTZfAmthP6DDyHrwyoLUAi1fRM3VYc8CUGQ5eV50zPtb9RDgGlNViIRg7DrRf/RO
 4GgMHfjyX0L/nkr88ojJhcyoOm3c/oTFQkAUbGTqJLPlIz4JTXMqFXJv9J+ZVWUr2jLts9BcXKr
 0kIuRhFYda/kzHDIb8q3VTN/LcK0maVfueHb6GXQvjVvmI3rCOC1+Gqq8MYZjkWc6Sgr3lIoR1m
 cFTxwb6gFgoxxoHCPkM83H0DHiwVnVAyelefA2YQWDdoh00BJ50epULlITzs5WOEwEbGdQsWj3R
 ZQYEnEQLxygYIyaRQ+gI+foyRUZ8/aNJQGa8UDjankZe1JNSR6xxibraMQ7+L220XCNlaCiGVOc
 3hZVgmZrZvNXtlpneH73XFqgHPDfdRf5Zacn3coQQNDxZkULc1stqtlOl7j/KCFKMzNNpBqiNUm
 v1CCIJeGyFM1WznmNamUBk6Y6ICILGCcSCLOaYxZfCl/Myyc+CmPghm4BGFy0+RE8rYT5pWEKQl
 NcQW+CMKupASdBfIWpKMrjg4zQj/K/S57gGM6SRQtgbyiGoaI5C0O4nRfxwXwOuHcVA91E8szSO
 bP2wepjo41hMGwMAenBJOBUPzTucfM0DZbLQIAMlUdb9JY8tMzPsYd2BRu36hykGSagE
X-Received: by 2002:a17:90a:e70c:b0:3b3:c04e:4b61 with SMTP id
 98e67ed59e1d1-3b41cafe407mr32615075a91.47.1795985437358; 
 Sun, 29 Nov 2026 12:50:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH 18/45] net/idpf: do not export internal symbols used only in
 the driver
Date: Sun, 29 Nov 2026 12:49:03 -0800
Message-ID: <20261129205006.1440292-19-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

The single queue and split queue burst functions are installed
through the Rx and Tx path info tables, and the listed virtchnl and
queue helpers are called from the idpf driver itself. The cpfl
driver, which is the only other user of the idpf common code, does
not reference any of them.

Drop the internal exports and the matching __rte_internal tags.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/idpf/idpf_common_device.c      |  1 -
 drivers/net/intel/idpf/idpf_common_device.h      |  1 -
 drivers/net/intel/idpf/idpf_common_rxtx.c        |  9 ---------
 drivers/net/intel/idpf/idpf_common_rxtx.h        | 16 ----------------
 drivers/net/intel/idpf/idpf_common_rxtx_avx2.c   |  3 ---
 drivers/net/intel/idpf/idpf_common_rxtx_avx512.c |  4 ----
 drivers/net/intel/idpf/idpf_common_virtchnl.c    |  8 --------
 drivers/net/intel/idpf/idpf_common_virtchnl.h    |  8 --------
 8 files changed, 50 deletions(-)

diff --git a/drivers/net/intel/idpf/idpf_common_device.c b/drivers/net/intel/idpf/idpf_common_device.c
index 1586dae96c..b03f34bae3 100644
--- a/drivers/net/intel/idpf/idpf_common_device.c
+++ b/drivers/net/intel/idpf/idpf_common_device.c
@@ -636,7 +636,6 @@ idpf_vport_rss_config(struct idpf_vport *vport)
 	return ret;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vport_irq_map_config)
 int
 idpf_vport_irq_map_config(struct idpf_vport *vport, uint16_t nb_rx_queues)
 {
diff --git a/drivers/net/intel/idpf/idpf_common_device.h b/drivers/net/intel/idpf/idpf_common_device.h
index f4c7f1b2d1..96a2bb1d7f 100644
--- a/drivers/net/intel/idpf/idpf_common_device.h
+++ b/drivers/net/intel/idpf/idpf_common_device.h
@@ -250,7 +250,6 @@ __rte_internal
 int idpf_vport_deinit(struct idpf_vport *vport);
 __rte_internal
 int idpf_vport_rss_config(struct idpf_vport *vport);
-__rte_internal
 int idpf_vport_irq_map_config(struct idpf_vport *vport, uint16_t nb_rx_queues);
 __rte_internal
 int idpf_vport_irq_unmap_config(struct idpf_vport *vport, uint16_t nb_rx_queues);
diff --git a/drivers/net/intel/idpf/idpf_common_rxtx.c b/drivers/net/intel/idpf/idpf_common_rxtx.c
index eb29024547..61e5bc035c 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx.c
+++ b/drivers/net/intel/idpf/idpf_common_rxtx.c
@@ -284,7 +284,6 @@ idpf_qc_split_tx_complq_reset(struct idpf_complq *cq)
 	cq->expected_gen_id = 1;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_splitq_rearm_common)
 void
 idpf_splitq_rearm_common(struct idpf_rx_queue *rx_bufq)
 {
@@ -372,7 +371,6 @@ idpf_qc_single_tx_queue_reset(struct ci_tx_queue *txq)
 	txq->tx_next_rs = txq->tx_rs_thresh - 1;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_qc_rx_queue_release)
 void
 idpf_qc_rx_queue_release(void *rxq)
 {
@@ -403,7 +401,6 @@ idpf_qc_rx_queue_release(void *rxq)
 	rte_free(q);
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_qc_tx_queue_release)
 void
 idpf_qc_tx_queue_release(void *txq)
 {
@@ -651,7 +648,6 @@ idpf_split_rx_bufq_refill(struct idpf_rx_queue *rx_bufq)
 	rx_bufq->rx_tail = next_avail;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_splitq_recv_pkts)
 uint16_t
 idpf_dp_splitq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 			 uint16_t nb_pkts)
@@ -932,7 +928,6 @@ idpf_get_context_desc(uint64_t ol_flags, const struct rte_mbuf *mbuf,
 	return 1;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_splitq_xmit_pkts)
 uint16_t
 idpf_dp_splitq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 			 uint16_t nb_pkts)
@@ -1164,7 +1159,6 @@ idpf_singleq_rx_rss_offload(struct rte_mbuf *mb,
 
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_singleq_recv_pkts)
 uint16_t
 idpf_dp_singleq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 			  uint16_t nb_pkts)
@@ -1288,7 +1282,6 @@ idpf_dp_singleq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 	return nb_rx;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_singleq_recv_scatter_pkts)
 uint16_t
 idpf_dp_singleq_recv_scatter_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 			       uint16_t nb_pkts)
@@ -1434,7 +1427,6 @@ idpf_dp_singleq_recv_scatter_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 }
 
 /* TX function */
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_singleq_xmit_pkts)
 uint16_t
 idpf_dp_singleq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 			  uint16_t nb_pkts)
@@ -1444,7 +1436,6 @@ idpf_dp_singleq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 			idpf_get_context_desc, NULL, NULL);
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_singleq_xmit_pkts_simple)
 uint16_t
 idpf_dp_singleq_xmit_pkts_simple(void *tx_queue, struct rte_mbuf **tx_pkts,
 				   uint16_t nb_pkts)
diff --git a/drivers/net/intel/idpf/idpf_common_rxtx.h b/drivers/net/intel/idpf/idpf_common_rxtx.h
index a4843c9f69..128455b595 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx.h
+++ b/drivers/net/intel/idpf/idpf_common_rxtx.h
@@ -221,13 +221,10 @@ __rte_internal
 void idpf_qc_split_tx_release_mbufs(struct ci_tx_queue *txq);
 __rte_internal
 void idpf_qc_split_tx_complq_reset(struct idpf_complq *cq);
-__rte_internal
 void idpf_splitq_rearm_common(struct idpf_rx_queue *rx_bufq);
 __rte_internal
 void idpf_qc_single_tx_queue_reset(struct ci_tx_queue *txq);
-__rte_internal
 void idpf_qc_rx_queue_release(void *rxq);
-__rte_internal
 void idpf_qc_tx_queue_release(void *txq);
 __rte_internal
 int idpf_qc_ts_mbuf_register(struct idpf_rx_queue *rxq);
@@ -235,19 +232,14 @@ __rte_internal
 int idpf_qc_single_rxq_mbufs_alloc(struct idpf_rx_queue *rxq);
 __rte_internal
 int idpf_qc_split_rxq_mbufs_alloc(struct idpf_rx_queue *rxq);
-__rte_internal
 uint16_t idpf_dp_splitq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 				  uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_splitq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 				  uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_singleq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 				   uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_singleq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 				   uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_singleq_xmit_pkts_simple(void *tx_queue, struct rte_mbuf **tx_pkts,
 				   uint16_t nb_pkts);
 __rte_internal
@@ -257,34 +249,26 @@ __rte_internal
 int idpf_qc_singleq_rx_vec_setup(struct idpf_rx_queue *rxq);
 __rte_internal
 int idpf_qc_splitq_rx_vec_setup(struct idpf_rx_queue *rxq);
-__rte_internal
 uint16_t idpf_dp_singleq_recv_pkts_avx512(void *rx_queue,
 					  struct rte_mbuf **rx_pkts,
 					  uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_splitq_recv_pkts_avx512(void *tx_queue, struct rte_mbuf **tx_pkts,
 					 uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_singleq_xmit_pkts_avx512(void *tx_queue,
 					  struct rte_mbuf **tx_pkts,
 					  uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_splitq_xmit_pkts_avx512(void *tx_queue, struct rte_mbuf **tx_pkts,
 					 uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_splitq_recv_pkts_avx2(void *rxq, struct rte_mbuf **rx_pkts,
 				     uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_singleq_recv_scatter_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 			  uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_splitq_xmit_pkts_avx2(void *tx_queue, struct rte_mbuf **tx_pkts,
 				       uint16_t nb_pkts);
 __rte_internal
 uint16_t idpf_dp_singleq_recv_pkts_avx2(void *rx_queue,
 					struct rte_mbuf **rx_pkts,
 					uint16_t nb_pkts);
-__rte_internal
 uint16_t idpf_dp_singleq_xmit_pkts_avx2(void *tx_queue,
 					struct rte_mbuf **tx_pkts,
 					uint16_t nb_pkts);
diff --git a/drivers/net/intel/idpf/idpf_common_rxtx_avx2.c b/drivers/net/intel/idpf/idpf_common_rxtx_avx2.c
index 14f9350c01..7ed407a4df 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx_avx2.c
+++ b/drivers/net/intel/idpf/idpf_common_rxtx_avx2.c
@@ -482,7 +482,6 @@ idpf_dp_singleq_recv_pkts_avx2(void *rx_queue, struct rte_mbuf **rx_pkts, uint16
 	return _idpf_singleq_recv_raw_pkts_vec_avx2(rx_queue, rx_pkts, nb_pkts);
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_splitq_recv_pkts_avx2)
 uint16_t
 idpf_dp_splitq_recv_pkts_avx2(void *rxq, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 {
@@ -757,7 +756,6 @@ idpf_singleq_xmit_fixed_burst_vec_avx2(void *tx_queue, struct rte_mbuf **tx_pkts
 	return nb_pkts;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_singleq_xmit_pkts_avx2)
 uint16_t
 idpf_dp_singleq_xmit_pkts_avx2(void *tx_queue, struct rte_mbuf **tx_pkts,
 			       uint16_t nb_pkts)
@@ -939,7 +937,6 @@ idpf_splitq_xmit_fixed_burst_vec_avx2(void *tx_queue, struct rte_mbuf **tx_pkts,
 	return nb_pkts;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_splitq_xmit_pkts_avx2)
 uint16_t
 idpf_dp_splitq_xmit_pkts_avx2(void *tx_queue, struct rte_mbuf **tx_pkts,
 					uint16_t nb_pkts)
diff --git a/drivers/net/intel/idpf/idpf_common_rxtx_avx512.c b/drivers/net/intel/idpf/idpf_common_rxtx_avx512.c
index 5788a009ab..7d29e0b12d 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx_avx512.c
+++ b/drivers/net/intel/idpf/idpf_common_rxtx_avx512.c
@@ -548,7 +548,6 @@ _idpf_singleq_recv_raw_pkts_avx512(struct idpf_rx_queue *rxq,
  * Notice:
  * - nb_pkts < IDPF_DESCS_PER_LOOP, just return no packet
  */
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_singleq_recv_pkts_avx512)
 uint16_t
 idpf_dp_singleq_recv_pkts_avx512(void *rx_queue, struct rte_mbuf **rx_pkts,
 				 uint16_t nb_pkts)
@@ -966,7 +965,6 @@ _idpf_splitq_recv_raw_pkts_avx512(struct idpf_rx_queue *rxq,
 }
 
 /* only bufq2 can receive pkts */
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_splitq_recv_pkts_avx512)
 uint16_t
 idpf_dp_splitq_recv_pkts_avx512(void *rx_queue, struct rte_mbuf **rx_pkts,
 			     uint16_t nb_pkts)
@@ -1124,7 +1122,6 @@ idpf_singleq_xmit_pkts_vec_avx512_cmn(void *tx_queue, struct rte_mbuf **tx_pkts,
 	return nb_tx;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_singleq_xmit_pkts_avx512)
 uint16_t
 idpf_dp_singleq_xmit_pkts_avx512(void *tx_queue, struct rte_mbuf **tx_pkts,
 				 uint16_t nb_pkts)
@@ -1326,7 +1323,6 @@ idpf_splitq_xmit_pkts_vec_avx512_cmn(void *tx_queue, struct rte_mbuf **tx_pkts,
 	return nb_tx;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_dp_splitq_xmit_pkts_avx512)
 uint16_t
 idpf_dp_splitq_xmit_pkts_avx512(void *tx_queue, struct rte_mbuf **tx_pkts,
 				uint16_t nb_pkts)
diff --git a/drivers/net/intel/idpf/idpf_common_virtchnl.c b/drivers/net/intel/idpf/idpf_common_virtchnl.c
index 4befd5fc83..b1a13d1c56 100644
--- a/drivers/net/intel/idpf/idpf_common_virtchnl.c
+++ b/drivers/net/intel/idpf/idpf_common_virtchnl.c
@@ -187,7 +187,6 @@ idpf_read_msg_from_cp(struct idpf_adapter *adapter, uint16_t buf_len,
 #define MAX_TRY_TIMES 200
 #define ASQ_DELAY_MS  10
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_one_msg_read)
 int
 idpf_vc_one_msg_read(struct idpf_adapter *adapter, uint32_t ops, uint16_t buf_len,
 		     uint8_t *buf)
@@ -262,7 +261,6 @@ idpf_vc_cmd_execute(struct idpf_adapter *adapter, struct idpf_cmd_info *args)
 	return err;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_api_version_check)
 int
 idpf_vc_api_version_check(struct idpf_adapter *adapter)
 {
@@ -303,7 +301,6 @@ idpf_vc_api_version_check(struct idpf_adapter *adapter)
 	return 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_caps_get)
 int
 idpf_vc_caps_get(struct idpf_adapter *adapter)
 {
@@ -328,7 +325,6 @@ idpf_vc_caps_get(struct idpf_adapter *adapter)
 	return 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_vport_create)
 int
 idpf_vc_vport_create(struct idpf_vport *vport,
 		     struct virtchnl2_create_vport *create_vport_info)
@@ -647,7 +643,6 @@ idpf_vc_rss_hash_get(struct idpf_vport *vport)
 	return err;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_rss_hash_set)
 int
 idpf_vc_rss_hash_set(struct idpf_vport *vport)
 {
@@ -674,7 +669,6 @@ idpf_vc_rss_hash_set(struct idpf_vport *vport)
 	return err;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_irq_map_unmap_config)
 int
 idpf_vc_irq_map_unmap_config(struct idpf_vport *vport, uint16_t nb_rxq, bool map)
 {
@@ -893,7 +887,6 @@ idpf_vc_queue_switch(struct idpf_vport *vport, uint16_t qid,
 }
 
 #define IDPF_RXTX_QUEUE_CHUNKS_NUM	2
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_queues_ena_dis)
 int
 idpf_vc_queues_ena_dis(struct idpf_vport *vport, bool enable)
 {
@@ -988,7 +981,6 @@ idpf_vc_vport_ena_dis(struct idpf_vport *vport, bool enable)
 	return err;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(idpf_vc_ptype_info_query)
 int
 idpf_vc_ptype_info_query(struct idpf_adapter *adapter,
 			 struct virtchnl2_get_ptype_info *req_ptype_info,
diff --git a/drivers/net/intel/idpf/idpf_common_virtchnl.h b/drivers/net/intel/idpf/idpf_common_virtchnl.h
index 90fce65676..a8c693240a 100644
--- a/drivers/net/intel/idpf/idpf_common_virtchnl.h
+++ b/drivers/net/intel/idpf/idpf_common_virtchnl.h
@@ -8,11 +8,8 @@
 #include "idpf_common_device.h"
 #include "idpf_common_rxtx.h"
 
-__rte_internal
 int idpf_vc_api_version_check(struct idpf_adapter *adapter);
-__rte_internal
 int idpf_vc_caps_get(struct idpf_adapter *adapter);
-__rte_internal
 int idpf_vc_vport_create(struct idpf_vport *vport,
 			 struct virtchnl2_create_vport *vport_info);
 __rte_internal
@@ -21,9 +18,7 @@ __rte_internal
 int idpf_vc_rss_key_set(struct idpf_vport *vport);
 __rte_internal
 int idpf_vc_rss_lut_set(struct idpf_vport *vport);
-__rte_internal
 int idpf_vc_rss_hash_set(struct idpf_vport *vport);
-__rte_internal
 int idpf_vc_irq_map_unmap_config(struct idpf_vport *vport,
 				 uint16_t nb_rxq, bool map);
 __rte_internal
@@ -32,7 +27,6 @@ int idpf_vc_cmd_execute(struct idpf_adapter *adapter,
 __rte_internal
 int idpf_vc_queue_switch(struct idpf_vport *vport, uint16_t qid,
 			 bool rx, bool on, uint32_t type);
-__rte_internal
 int idpf_vc_queues_ena_dis(struct idpf_vport *vport, bool enable);
 __rte_internal
 int idpf_vc_vport_ena_dis(struct idpf_vport *vport, bool enable);
@@ -40,11 +34,9 @@ __rte_internal
 int idpf_vc_vectors_alloc(struct idpf_vport *vport, uint16_t num_vectors);
 __rte_internal
 int idpf_vc_vectors_dealloc(struct idpf_vport *vport);
-__rte_internal
 int idpf_vc_ptype_info_query(struct idpf_adapter *adapter,
 			     struct virtchnl2_get_ptype_info *req_ptype_info,
 			     struct virtchnl2_get_ptype_info *recv_ptype_info);
-__rte_internal
 int idpf_vc_one_msg_read(struct idpf_adapter *adapter, uint32_t ops,
 			 uint16_t buf_len, uint8_t *buf);
 __rte_internal
-- 
2.53.0

