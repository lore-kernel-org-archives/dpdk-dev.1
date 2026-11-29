Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7BB606A327
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hYekzRP8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C2E9E40B91;
	Sun, 29 Nov 2026 21:50:38 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 2EA8240B99
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:37 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so4985856a91.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985435;
 x=1796590235; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0rETUFJPEMRo0rUjaHetVjHfFAVN42tzeJcjI1NNhwo=;
 b=hYekzRP8YvJK34vmpsw9DtjcKaTU0R6IA7v9JX6sK2cy9+uM3vvd/45rrpcMYR/nUJ
 b5FF7Iw71gOP4p8grZxzgJXTrZcZGsDXyJQhN5Bx89jHOB+XnJwnmPA1IWNsD6oCCQo5
 kIwZSUaKH+Z7ARuYn+CZAm+EDQCkfbvHaCnHhA1hv5SVzSb9XPn8xCbZx5g3X6L1umVR
 52jHjNpBX5iGgxTEJGw7Y8RTAbUx+BeCgGFj/JGXDZr4P5IUrKdKxyzh/E8n9ZSfk3Jt
 YqUlTP9clGywWG2sAH9tIcXsIGX+PWthOf783i14wIIRuh9nbeVvJmhf+Bfend2YPHNv
 dhhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985435; x=1796590235;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0rETUFJPEMRo0rUjaHetVjHfFAVN42tzeJcjI1NNhwo=;
 b=W2NvGDmSKcaxBSeDFTUEXJDt7xy309TS+2cJWbEGxGhEI1XwLAY2HorPnh1XLT51BG
 pVzyke4F87R7AoJ7iXbdC/W+21mhT7wB5YXmgYs+lQzM3h5l0uNfOGIS4KBW2ZUxoTNy
 D4VVRXdBfUfsla7ajhajo3YZ4rHThn5POVzjhbPDS5P5SjNDuGH8n6fTgu0u6AotEMVO
 +NDVlRM2wCPd9h69xU2Jc7fAJdoFJx3pKYjx5AelkeQQ086z8DWscwlw1aQH/LiCk86S
 Uuhx6e+Kd59AZahu15cZiFM83++1Mn+Hjvjaxht5EJm2+AVxppLYHBIqSYKOqH3dlrMG
 U+Iw==
X-Gm-Message-State: APuU4Z/zlUZyzBWDmEhex+LYxZDGEpC//UX3IMfrEngpW0GCW3mwRm4y
 vjeX2iUQJpEsKZRkEALIXyx1r0TR2bu5es2tfqj22fgNZUq7Bhsx+24nx8EfO7ltZRxHsXj5HYZ
 WWz7G5bA=
X-Gm-Gg: AZFdTZcXlffmKRXpqabO8V9ZCuclvY0F8/fSCgmKHzxnZWTa+3trhCUBOt4rQQZ1+oH
 e9KzC0+qkdFoVEf6RrECDIjkV+zspNKtz2u9WiwGPfDBb32PgcBpFDufz9DLQMSjH+EMmS4XVHZ
 eRgIXshsFk0cbQMN5cr6f/cvRVxfrn0eiUoPdrBm8Ma36BfL1LQfzADgRtKA5WUd8OzFNHQjGVH
 TJChBjHbB/sQW+55MgEvkbPBhqFlyafa88zYTny5mZ9YySguaDl2vdJ7Eigk7ZYJXBGQVB7LwiF
 aW6zu7EJuW0sxwvbBYiBKEDzY0yQifYL17JDEgCeWZs6JMv8W4+56X45CQMdpJ+EEa36RZcq0eq
 P9G/Ey2AzGBqzJzd9+L9Vy/9Y3HrfFnqwW+Zh2S473ccPifAsSjX6MA+WdXyVdV8FjrRDjSLEQM
 3U1nF6N/Dg3+LHJrK40LvB8BiN/wiad8+AC5EEKA9AR9KzWqepz50yGvc5Svnr3PujbketFmRwu
 v+1RPwgEBBvYBVOFpYH++xQm6v0otXQJ8ArY5tnHC7TsxC4p6fe18pC8XWZeg7WsrxxI+hAH3AJ
 EVfSg4JfSuLTtX7veWyzcqHoGO5yjZjySfljYN1OB0dp7W1SJpBCrfbReu1e8wY6mW1Q
X-Received: by 2002:a17:90b:1cc4:b0:3b3:af8e:ea98 with SMTP id
 98e67ed59e1d1-3b41caeb09cmr27114298a91.37.1795985435586; 
 Sun, 29 Nov 2026 12:50:35 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:34 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Dariusz Sosnowski <dsosnowski@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>,
 Bing Zhao <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>,
 Suanming Mou <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>
Subject: [PATCH 17/45] common/mlx5: do not export internal symbols used only
 in common code
Date: Sun, 29 Nov 2026 12:49:02 -0800
Message-ID: <20261129205006.1440292-18-stephen@networkplumber.org>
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

These DevX commands, the multi-process request helpers, the list
lookup and the malloc statistics dump are only used inside
common/mlx5. The net, crypto, compress and regex mlx5 drivers use
other entry points, which keep their exports.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/mlx5/mlx5_common.c       | 1 -
 drivers/common/mlx5/mlx5_common_mp.c    | 4 ----
 drivers/common/mlx5/mlx5_common_mp.h    | 4 ----
 drivers/common/mlx5/mlx5_common_utils.c | 1 -
 drivers/common/mlx5/mlx5_common_utils.h | 1 -
 drivers/common/mlx5/mlx5_devx_cmds.c    | 7 -------
 drivers/common/mlx5/mlx5_devx_cmds.h    | 7 -------
 drivers/common/mlx5/mlx5_malloc.c       | 1 -
 drivers/common/mlx5/mlx5_malloc.h       | 1 -
 9 files changed, 27 deletions(-)

diff --git a/drivers/common/mlx5/mlx5_common.c b/drivers/common/mlx5/mlx5_common.c
index f4b8904366..6180402105 100644
--- a/drivers/common/mlx5/mlx5_common.c
+++ b/drivers/common/mlx5/mlx5_common.c
@@ -21,7 +21,6 @@
 #include "mlx5_common_defs.h"
 #include "mlx5_common_private.h"
 
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_haswell_broadwell_cpu)
 uint8_t mlx5_haswell_broadwell_cpu;
 
 /* Driver type key for new device global syntax. */
diff --git a/drivers/common/mlx5/mlx5_common_mp.c b/drivers/common/mlx5/mlx5_common_mp.c
index 1ff268f348..dd05c17a6e 100644
--- a/drivers/common/mlx5/mlx5_common_mp.c
+++ b/drivers/common/mlx5/mlx5_common_mp.c
@@ -25,7 +25,6 @@
  * @return
  *   0 on success, a negative errno value otherwise and rte_errno is set.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_mp_req_mr_create)
 int
 mlx5_mp_req_mr_create(struct mlx5_common_device *cdev, uintptr_t addr)
 {
@@ -65,7 +64,6 @@ mlx5_mp_req_mr_create(struct mlx5_common_device *cdev, uintptr_t addr)
  * @param reg
  *   True to register the mempool, False to unregister.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_mp_req_mempool_reg)
 int
 mlx5_mp_req_mempool_reg(struct mlx5_common_device *cdev,
 			struct rte_mempool *mempool, bool reg,
@@ -215,7 +213,6 @@ mlx5_mp_init_primary(const char *name, const rte_mp_t primary_action)
 /**
  * Un-initialize by primary process.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_mp_uninit_primary)
 void
 mlx5_mp_uninit_primary(const char *name)
 {
@@ -237,7 +234,6 @@ mlx5_mp_init_secondary(const char *name, const rte_mp_t secondary_action)
 /**
  * Un-initialize by secondary process.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_mp_uninit_secondary)
 void
 mlx5_mp_uninit_secondary(const char *name)
 {
diff --git a/drivers/common/mlx5/mlx5_common_mp.h b/drivers/common/mlx5/mlx5_common_mp.h
index ab8bcccba6..eb1d9521a0 100644
--- a/drivers/common/mlx5/mlx5_common_mp.h
+++ b/drivers/common/mlx5/mlx5_common_mp.h
@@ -126,15 +126,11 @@ mp_init_port_agnostic_msg(struct rte_mp_msg *msg, enum mlx5_mp_req_type type)
 
 __rte_internal
 int mlx5_mp_init_primary(const char *name, const rte_mp_t primary_action);
-__rte_internal
 void mlx5_mp_uninit_primary(const char *name);
 __rte_internal
 int mlx5_mp_init_secondary(const char *name, const rte_mp_t secondary_action);
-__rte_internal
 void mlx5_mp_uninit_secondary(const char *name);
-__rte_internal
 int mlx5_mp_req_mr_create(struct mlx5_common_device *cdev, uintptr_t addr);
-__rte_internal
 int mlx5_mp_req_mempool_reg(struct mlx5_common_device *cdev,
 			    struct rte_mempool *mempool, bool reg,
 			    bool is_extmem);
diff --git a/drivers/common/mlx5/mlx5_common_utils.c b/drivers/common/mlx5/mlx5_common_utils.c
index 14056cebcb..f6f7c27f76 100644
--- a/drivers/common/mlx5/mlx5_common_utils.c
+++ b/drivers/common/mlx5/mlx5_common_utils.c
@@ -122,7 +122,6 @@ _mlx5_list_lookup(struct mlx5_list_inconst *l_inconst,
 	return entry;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_list_lookup)
 struct mlx5_list_entry *
 mlx5_list_lookup(struct mlx5_list *list, void *ctx)
 {
diff --git a/drivers/common/mlx5/mlx5_common_utils.h b/drivers/common/mlx5/mlx5_common_utils.h
index e56f367bf2..4f20058245 100644
--- a/drivers/common/mlx5/mlx5_common_utils.h
+++ b/drivers/common/mlx5/mlx5_common_utils.h
@@ -184,7 +184,6 @@ struct mlx5_list *mlx5_list_create(const char *name, void *ctx,
  * @return
  *   Pointer of the list entry if found, NULL otherwise.
  */
-__rte_internal
 struct mlx5_list_entry *mlx5_list_lookup(struct mlx5_list *list,
 					   void *ctx);
 
diff --git a/drivers/common/mlx5/mlx5_devx_cmds.c b/drivers/common/mlx5/mlx5_devx_cmds.c
index e5d9c92779..93c0d8d329 100644
--- a/drivers/common/mlx5/mlx5_devx_cmds.c
+++ b/drivers/common/mlx5/mlx5_devx_cmds.c
@@ -138,7 +138,6 @@ mlx5_devx_cmd_register_read(void *ctx, uint16_t reg_id, uint32_t arg,
  * @return
  *   0 on success, a negative value otherwise.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_register_write)
 int
 mlx5_devx_cmd_register_write(void *ctx, uint16_t reg_id, uint32_t arg,
 			     uint32_t *data, uint32_t dw_cnt)
@@ -987,7 +986,6 @@ mlx5_devx_query_pkt_integrity_match(void *hcattr)
  * @return
  *   0 on success, a negative value otherwise.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_query_hca_attr)
 int
 mlx5_devx_cmd_query_hca_attr(void *ctx,
 			     struct mlx5_hca_attr *attr)
@@ -1772,7 +1770,6 @@ mlx5_devx_cmd_query_rq(struct mlx5_devx_obj *rq_obj, void *out, size_t outlen)
  * @return
  *   The DevX object created, NULL otherwise and rte_errno is set.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_create_rmp)
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_rmp(void *ctx,
 			 struct mlx5_devx_create_rmp_attr *rmp_attr,
@@ -2359,7 +2356,6 @@ mlx5_devx_cmd_flow_single_dump(void *rule_info __rte_unused,
  * @return
  *   The DevX object created, NULL otherwise and rte_errno is set.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_create_cq)
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_cq(void *ctx, struct mlx5_devx_cq_attr *attr)
 {
@@ -2981,7 +2977,6 @@ mlx5_devx_cmd_create_flow_hit_aso_obj(void *ctx, uint32_t pd)
  * @return
  *   The DevX object created, NULL otherwise and rte_errno is set.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_alloc_pd)
 struct mlx5_devx_obj *
 mlx5_devx_cmd_alloc_pd(void *ctx)
 {
@@ -3394,7 +3389,6 @@ mlx5_devx_cmd_create_dek_obj(void *ctx, struct mlx5_devx_dek_attr *attr)
  * @return
  *   The DevX object created, NULL otherwise and rte_errno is set.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_create_import_kek_obj)
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_import_kek_obj(void *ctx,
 				    struct mlx5_devx_import_kek_attr *attr)
@@ -3442,7 +3436,6 @@ mlx5_devx_cmd_create_import_kek_obj(void *ctx,
  * @return
  *   The DevX object created, NULL otherwise and rte_errno is set.
  */
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_create_credential_obj)
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_credential_obj(void *ctx,
 				    struct mlx5_devx_credential_attr *attr)
diff --git a/drivers/common/mlx5/mlx5_devx_cmds.h b/drivers/common/mlx5/mlx5_devx_cmds.h
index 504b4a4f64..d6f0d35d91 100644
--- a/drivers/common/mlx5/mlx5_devx_cmds.h
+++ b/drivers/common/mlx5/mlx5_devx_cmds.h
@@ -748,7 +748,6 @@ int mlx5_devx_cmd_flow_counter_query(struct mlx5_devx_obj *dcs,
 				     uint32_t mkey, void *addr,
 				     void *cmd_comp,
 				     uint64_t async_id);
-__rte_internal
 int mlx5_devx_cmd_query_hca_attr(void *ctx,
 				 struct mlx5_hca_attr *attr);
 __rte_internal
@@ -771,7 +770,6 @@ struct mlx5_devx_obj *mlx5_devx_cmd_create_rq(void *ctx,
 __rte_internal
 int mlx5_devx_cmd_modify_rq(struct mlx5_devx_obj *rq,
 			    struct mlx5_devx_modify_rq_attr *rq_attr);
-__rte_internal
 struct mlx5_devx_obj *mlx5_devx_cmd_create_rmp(void *ctx,
 			struct mlx5_devx_create_rmp_attr *rq_attr, int socket);
 __rte_internal
@@ -805,7 +803,6 @@ int mlx5_devx_cmd_flow_dump(void *fdb_domain, void *rx_domain, void *tx_domain,
 			    FILE *file);
 __rte_internal
 int mlx5_devx_cmd_flow_single_dump(void *rule, FILE *file);
-__rte_internal
 struct mlx5_devx_obj *mlx5_devx_cmd_create_cq(void *ctx,
 					      struct mlx5_devx_cq_attr *attr);
 __rte_internal
@@ -846,7 +843,6 @@ __rte_internal
 int mlx5_devx_cmd_register_read(void *ctx, uint16_t reg_id,
 				uint32_t arg, uint32_t *data, uint32_t dw_cnt);
 
-__rte_internal
 int mlx5_devx_cmd_register_write(void *ctx, uint16_t reg_id,
 				 uint32_t arg, uint32_t *data, uint32_t dw_cnt);
 
@@ -890,7 +886,6 @@ int mlx5_devx_cmd_query_virtio_q_counters(struct mlx5_devx_obj *couners_obj,
 __rte_internal
 struct mlx5_devx_obj *mlx5_devx_cmd_create_flow_hit_aso_obj(void *ctx,
 							    uint32_t pd);
-__rte_internal
 struct mlx5_devx_obj *mlx5_devx_cmd_alloc_pd(void *ctx);
 
 __rte_internal
@@ -926,12 +921,10 @@ __rte_internal
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_dek_obj(void *ctx, struct mlx5_devx_dek_attr *attr);
 
-__rte_internal
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_import_kek_obj(void *ctx,
 				    struct mlx5_devx_import_kek_attr *attr);
 
-__rte_internal
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_credential_obj(void *ctx,
 				    struct mlx5_devx_credential_attr *attr);
diff --git a/drivers/common/mlx5/mlx5_malloc.c b/drivers/common/mlx5/mlx5_malloc.c
index 86e2b8881e..fc19f5408e 100644
--- a/drivers/common/mlx5/mlx5_malloc.c
+++ b/drivers/common/mlx5/mlx5_malloc.c
@@ -289,7 +289,6 @@ mlx5_free(void *addr)
 	}
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(mlx5_memory_stat_dump)
 void
 mlx5_memory_stat_dump(void)
 {
diff --git a/drivers/common/mlx5/mlx5_malloc.h b/drivers/common/mlx5/mlx5_malloc.h
index 46ea5bc8f0..5ca426c55e 100644
--- a/drivers/common/mlx5/mlx5_malloc.h
+++ b/drivers/common/mlx5/mlx5_malloc.h
@@ -47,7 +47,6 @@ void mlx5_malloc_mem_select(uint32_t sys_mem_en);
 /**
  * Dump the PMD memory usage statistic.
  */
-__rte_internal
 void mlx5_memory_stat_dump(void);
 
 /**
-- 
2.53.0

