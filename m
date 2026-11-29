Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04E3606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KLtUH6n/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E57C74111B;
	Sun, 29 Nov 2026 21:51:19 +0100 (CET)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 0E39E410E8
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:15 +0100 (CET)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-cdb2893531bso5126874a12.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985473;
 x=1796590273; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wh3DM6AJb84v4Ti0jix1J501cJgSWt471ouXzejzKMg=;
 b=KLtUH6n/umCxevE2IeG9VJ6F0+ynm5mKtRr2oQnlQKhA1tpR+ShaOZnM4kCU/LAEaA
 qhfeivkMqw8mJdyAcNU8DNacl1651qjAHwUS8BcJkMwf1zGk29igraCU4x+C49FMRCu2
 joiKEq7+mo47zbm8L3XaV3YB03X+eDuloL3iHlV/xNvd/G+9hcCPeJBvMWqc2bye4DRR
 8LGUZ49lgdV8i50M+Z+4TCFWEZk0hONgnyVxTQbnZVmqDeqoqR4JBQH6cfqrEn8XjjMg
 JURAGDXoeVMT2pAa2Jte6qq0FrtEdchOSodQ2F68OsFQ0/JIRHrypNHMkmJlwyaxu25A
 SDSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985473; x=1796590273;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wh3DM6AJb84v4Ti0jix1J501cJgSWt471ouXzejzKMg=;
 b=rWSYXy4zpapTC/jjd7abu7nBnrugpIZe4RY18psckFm7PWqU3oSC8A1pmbsST/cO32
 ZyfLDaNsB/gGfvVQQexLwSe15o/qW9dUsj+75Fpz7F118orK1GrZ1IerBUOy9Xx7xrwY
 LArzitbEJpmkooAhhvEFn2HJFjITux7y1EZuJcGcnc4BNIWxSRvXT5dLa/MvcRNqyGkn
 vMMplVKQT/hyDSBhhUBPb0Wmv88GrLTl2EtiwXo7E+ObdyI9RRUu0jTsqCBWriGJs8H2
 3wYD3xsDKuaGZDkO5NNcnADU1Pa0EOeB8xZVuO5LEBNIyciltLnRNaVo5r6ZNbTX9ks9
 7ulA==
X-Gm-Message-State: APuU4Z8ONOu95VwC1JRu25FjqipjRE1B9JyBc9pWMA9O3b+V54bmuPGz
 jLMuQi7eqepdCmn9CuX8BhZqnG6ZaupLm5dLy9sa8QJeejcUz+HkjWmffFE5yNB893MHeW+jP1B
 n92Sf
X-Gm-Gg: AZFdTZcMvLEjSmLMGpSl82XZYME5RVI7H7h/pkqiNa97voKtXoZy0NVQAwukKhMuIhq
 okjxoyXheD/Ep/rX7BDM1XuwHoGwc1vU2bxg/a9wRPJdDNovJI82mZa+mF2kwibGh53WpIMJx0/
 qdYxvpwTHpSvQXV4QnJ5NoAEI4Ga9fhNiDkc/VnL3pY9K0jG9kZK0JkoVe+0+fiBoXoKUerzEKh
 xVUDrY++MESifdCliFXk/5iPZoVmZayKa+LGIZJyn7crqBb0c53R1czRj1KwpJ/pFDzrxZgGH/x
 2AWtSE+gzdHjTwJnyPHDbxgkrngDU2t4m8DZDe29gHe5BF/yuH6IGGTakhexZmRisLlwRbXx9vx
 JqsQeY7deC+C1tx/8Gn4eQHiH/QQ7p4IgnDgpftu8IvSZ03S4PR9YFYwEs/RoWhX4ZIEz7b7/3C
 /ps0oNL9jp5wwZgzwm9FIjCixQDVtRWWEeOvD/sda7J4MTiYf6biKVpaTbdPGTOAaD4lCsBeZbV
 JRMzl+P0Vnsi+Vi4lB0wYyfgWOyJlIsZii842dDDzXVOVp8jh2r9pf943dSsI6QStjYvspylfZd
 0jKtLrU3tvgGsiaKePh3B610FqNLCHvsLbYl/Z6KFst4F566pWL5BZ/ZLHJAWety7mgMWA==
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id
 98e67ed59e1d1-3b41c7e0d55mr28254646a91.6.1795985473385; 
 Sun, 29 Nov 2026 12:51:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.51.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:51:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH 44/45] net/idpf: make internal burst functions static
Date: Sun, 29 Nov 2026 12:49:29 -0800
Message-ID: <20261129205006.1440292-45-stephen@networkplumber.org>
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
through the Rx and Tx path info tables in the same file, and
idpf_vc_one_msg_read() is only used by the virtchnl code there.
Make them static.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/idpf/idpf_common_rxtx.c     | 12 ++++++------
 drivers/net/intel/idpf/idpf_common_rxtx.h     | 12 ------------
 drivers/net/intel/idpf/idpf_common_virtchnl.c |  2 +-
 drivers/net/intel/idpf/idpf_common_virtchnl.h |  2 --
 4 files changed, 7 insertions(+), 21 deletions(-)

diff --git a/drivers/net/intel/idpf/idpf_common_rxtx.c b/drivers/net/intel/idpf/idpf_common_rxtx.c
index 61e5bc035c..7a0083456d 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx.c
+++ b/drivers/net/intel/idpf/idpf_common_rxtx.c
@@ -648,7 +648,7 @@ idpf_split_rx_bufq_refill(struct idpf_rx_queue *rx_bufq)
 	rx_bufq->rx_tail = next_avail;
 }
 
-uint16_t
+static uint16_t
 idpf_dp_splitq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 			 uint16_t nb_pkts)
 {
@@ -928,7 +928,7 @@ idpf_get_context_desc(uint64_t ol_flags, const struct rte_mbuf *mbuf,
 	return 1;
 }
 
-uint16_t
+static uint16_t
 idpf_dp_splitq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 			 uint16_t nb_pkts)
 {
@@ -1159,7 +1159,7 @@ idpf_singleq_rx_rss_offload(struct rte_mbuf *mb,
 
 }
 
-uint16_t
+static uint16_t
 idpf_dp_singleq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 			  uint16_t nb_pkts)
 {
@@ -1282,7 +1282,7 @@ idpf_dp_singleq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 	return nb_rx;
 }
 
-uint16_t
+static uint16_t
 idpf_dp_singleq_recv_scatter_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 			       uint16_t nb_pkts)
 {
@@ -1427,7 +1427,7 @@ idpf_dp_singleq_recv_scatter_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 }
 
 /* TX function */
-uint16_t
+static uint16_t
 idpf_dp_singleq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 			  uint16_t nb_pkts)
 {
@@ -1436,7 +1436,7 @@ idpf_dp_singleq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 			idpf_get_context_desc, NULL, NULL);
 }
 
-uint16_t
+static uint16_t
 idpf_dp_singleq_xmit_pkts_simple(void *tx_queue, struct rte_mbuf **tx_pkts,
 				   uint16_t nb_pkts)
 {
diff --git a/drivers/net/intel/idpf/idpf_common_rxtx.h b/drivers/net/intel/idpf/idpf_common_rxtx.h
index 128455b595..110b32627c 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx.h
+++ b/drivers/net/intel/idpf/idpf_common_rxtx.h
@@ -232,16 +232,6 @@ __rte_internal
 int idpf_qc_single_rxq_mbufs_alloc(struct idpf_rx_queue *rxq);
 __rte_internal
 int idpf_qc_split_rxq_mbufs_alloc(struct idpf_rx_queue *rxq);
-uint16_t idpf_dp_splitq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
-				  uint16_t nb_pkts);
-uint16_t idpf_dp_splitq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
-				  uint16_t nb_pkts);
-uint16_t idpf_dp_singleq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
-				   uint16_t nb_pkts);
-uint16_t idpf_dp_singleq_xmit_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
-				   uint16_t nb_pkts);
-uint16_t idpf_dp_singleq_xmit_pkts_simple(void *tx_queue, struct rte_mbuf **tx_pkts,
-				   uint16_t nb_pkts);
 __rte_internal
 uint16_t idpf_dp_prep_pkts(void *tx_queue, struct rte_mbuf **tx_pkts,
 			   uint16_t nb_pkts);
@@ -261,8 +251,6 @@ uint16_t idpf_dp_splitq_xmit_pkts_avx512(void *tx_queue, struct rte_mbuf **tx_pk
 					 uint16_t nb_pkts);
 uint16_t idpf_dp_splitq_recv_pkts_avx2(void *rxq, struct rte_mbuf **rx_pkts,
 				     uint16_t nb_pkts);
-uint16_t idpf_dp_singleq_recv_scatter_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
-			  uint16_t nb_pkts);
 uint16_t idpf_dp_splitq_xmit_pkts_avx2(void *tx_queue, struct rte_mbuf **tx_pkts,
 				       uint16_t nb_pkts);
 __rte_internal
diff --git a/drivers/net/intel/idpf/idpf_common_virtchnl.c b/drivers/net/intel/idpf/idpf_common_virtchnl.c
index 986ceede7d..517214d5e0 100644
--- a/drivers/net/intel/idpf/idpf_common_virtchnl.c
+++ b/drivers/net/intel/idpf/idpf_common_virtchnl.c
@@ -187,7 +187,7 @@ idpf_read_msg_from_cp(struct idpf_adapter *adapter, uint16_t buf_len,
 #define MAX_TRY_TIMES 200
 #define ASQ_DELAY_MS  10
 
-int
+static int
 idpf_vc_one_msg_read(struct idpf_adapter *adapter, uint32_t ops, uint16_t buf_len,
 		     uint8_t *buf)
 {
diff --git a/drivers/net/intel/idpf/idpf_common_virtchnl.h b/drivers/net/intel/idpf/idpf_common_virtchnl.h
index c683c0dd2b..d6fbcaeb5d 100644
--- a/drivers/net/intel/idpf/idpf_common_virtchnl.h
+++ b/drivers/net/intel/idpf/idpf_common_virtchnl.h
@@ -36,8 +36,6 @@ int idpf_vc_vectors_dealloc(struct idpf_vport *vport);
 int idpf_vc_ptype_info_query(struct idpf_adapter *adapter,
 			     struct virtchnl2_get_ptype_info *req_ptype_info,
 			     struct virtchnl2_get_ptype_info *recv_ptype_info);
-int idpf_vc_one_msg_read(struct idpf_adapter *adapter, uint32_t ops,
-			 uint16_t buf_len, uint8_t *buf);
 __rte_internal
 int idpf_vc_rxq_config(struct idpf_vport *vport, struct idpf_rx_queue *rxq);
 __rte_internal
-- 
2.53.0

