Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881C9606A332
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dM79KRnV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C226240E36;
	Sun, 29 Nov 2026 21:50:55 +0100 (CET)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by mails.dpdk.org (Postfix) with ESMTPS id 4B50340684
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:52 +0100 (CET)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso4186797a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985451;
 x=1796590251; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rdGISYMGY4YDh/IFGhjUj7Gki4GXRRp+BLi0AYDhN+Q=;
 b=dM79KRnV/zrxs/xyCiKyGrdEis8Sh6H5Zf+9Jwym2CxukjcHOjtVkzKX50BETBfWUD
 tWrALOMwpR0qdtnEX9rmDZUTT4HzLTnm6DTjlLJjZLXbaDpkCs4dJgBOvM1hZr2Ugsy8
 E2HQ8ICWULCHr5YTh0eC8EVJz8liaKhinKCFeE89ffmPdnBU5FpUWEwytOdz7shf9P7j
 e32DjqFwWf2+Mkl2q3S2CplW5PawGsCA/iRBtMYccUj04gQsT2HsQvrpPhOOeXTgWllF
 anwHJ6kXNOCVLqchxnvZKIdXPCXABuYHTjRGjO+xdS5EBrODo9oqfx7cFoj7ncagPkgN
 6OTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985451; x=1796590251;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rdGISYMGY4YDh/IFGhjUj7Gki4GXRRp+BLi0AYDhN+Q=;
 b=J0cgRY0LV+6tDZSXPIPCRBCVQ6NC8SAJFSgaW01WXgswnWS4QOT/FSJ3CRSw1XP869
 rcbaKhMdAmgN9j00hJoWuYVmcaZlmQV+JIx7XBF15wJUnxK4c+BMnFSkSZLnGjS9m2gT
 F4TOyuOAGPVfK1ZH0AwzosObS4JuAtnuvpiuk9OfSoRmDT5tgH3ZI87RMr9GTJ/RcCL/
 Dmyps9Y90vzTTBsAG40HlWl+EzCL/y9vlx08V2BKbeJTh76txFpRzw4d+yCn3JJZ4Xa6
 0WFbiJDwExbfoPQtTDsoY2yzOeIaVH/ZmGEWXefLAykQZpyCWbH3SbxWLkSHtM89VzGJ
 0r6w==
X-Gm-Message-State: APuU4Z+VrKgO4xIexgMtk6ZyJKjsXMC6BX9gsmlYd6AIqEYJuJv2xWWR
 mJBVIcSXAWe3Z6zAogJyLbPSawTM2RhTVk9deM0yd3APs2H2YcGTpn6qNYDEzdS2zxLi7hsed+q
 ZjTbC
X-Gm-Gg: AZFdTZftgowT6VPVf33rA02e3Jux7WD8rKUJjq2iBRc/avQb3SFlzGFv1Cowu3bBIgG
 jT/iaMYXkKIB+UxGNCTMwbQMoYqvfMSbAinL+km8qggARxJV6F3jrBYaqpgk6J3g6hB/G/TD2bF
 nyKd8/uGcl4Rm46V7XXQeUDiUEFaAfeRCBsB0ZFAxGv8BeYx6xHpufR78XCD+PeA/FG1u7uKHi0
 mUKRWNcJTAf6rD0wY4cCB4fgplcaOx3IVJd11k1Kmx8FZPCUAjnnm3EWdaIb1FKn7duWaVgskyg
 VDEyYxfZ3RGG5Inn1QwMDF6ZwXkA6jIgP0Qz0bttMLRquIJVBUk0cgSwbTOHYGeMqjhtBGpF5uv
 f7qlj4EeBg1JCP/9pOQpIMjEEgVotee5IvcNQgT+Bb5MEk+ttnpdEeWDpyfRQhgh2yYcpDYCqiD
 LlcVEcpJaVzY0sLu4fZ3wBJ7PQ+j+ZMcnZfjX1xktAYaEsK6EnOtoTSLwkZGs3pgmn6pbMROSOA
 O3jCDNVZV4rwBy6G7UkPqZEc9/pf8OMhwxbwi6qaeOM1Qk0iGqDNNX2dr8Z7xxOkuILksLKMJvy
 5KU2dNO9QoEalB5CXBvE4rog10zoxvk88cPRntAdPtu2JZ21mwKFy3ROK3CLcyB1EpUGDA==
X-Received: by 2002:a17:90b:2f8f:b0:3a8:545a:9e87 with SMTP id
 98e67ed59e1d1-3b41c8d47a1mr30858770a91.15.1795985450660; 
 Sun, 29 Nov 2026 12:50:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:49 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Dariusz Sosnowski <dsosnowski@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>,
 Bing Zhao <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>,
 Suanming Mou <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH 27/45] common/mlx5: remove unused internal functions
Date: Sun, 29 Nov 2026 12:49:12 -0800
Message-ID: <20261129205006.1440292-28-stephen@networkplumber.org>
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

The IMPORT_KEK and CREDENTIAL object creation commands, the NIC
register write command, the list lookup helper and the multi-process
un-init functions have no caller. Remove them along with their
declarations.

mlx5_memory_stat_dump() is left alone; it is a debug helper meant to
be called from a debugger.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/mlx5/mlx5_common_mp.c    |  20 ----
 drivers/common/mlx5/mlx5_common_mp.h    |   2 -
 drivers/common/mlx5/mlx5_common_utils.c |   6 --
 drivers/common/mlx5/mlx5_common_utils.h |   2 -
 drivers/common/mlx5/mlx5_devx_cmds.c    | 135 ------------------------
 drivers/common/mlx5/mlx5_devx_cmds.h    |  11 --
 6 files changed, 176 deletions(-)

diff --git a/drivers/common/mlx5/mlx5_common_mp.c b/drivers/common/mlx5/mlx5_common_mp.c
index dd05c17a6e..e01010fa7b 100644
--- a/drivers/common/mlx5/mlx5_common_mp.c
+++ b/drivers/common/mlx5/mlx5_common_mp.c
@@ -210,16 +210,6 @@ mlx5_mp_init_primary(const char *name, const rte_mp_t primary_action)
 	return 0;
 }
 
-/**
- * Un-initialize by primary process.
- */
-void
-mlx5_mp_uninit_primary(const char *name)
-{
-	MLX5_ASSERT(rte_eal_process_type() == RTE_PROC_PRIMARY);
-	rte_mp_action_unregister(name);
-}
-
 /**
  * Initialize by secondary process.
  */
@@ -230,13 +220,3 @@ mlx5_mp_init_secondary(const char *name, const rte_mp_t secondary_action)
 	MLX5_ASSERT(rte_eal_process_type() == RTE_PROC_SECONDARY);
 	return rte_mp_action_register(name, secondary_action);
 }
-
-/**
- * Un-initialize by secondary process.
- */
-void
-mlx5_mp_uninit_secondary(const char *name)
-{
-	MLX5_ASSERT(rte_eal_process_type() == RTE_PROC_SECONDARY);
-	rte_mp_action_unregister(name);
-}
diff --git a/drivers/common/mlx5/mlx5_common_mp.h b/drivers/common/mlx5/mlx5_common_mp.h
index eb1d9521a0..5b3af37e0c 100644
--- a/drivers/common/mlx5/mlx5_common_mp.h
+++ b/drivers/common/mlx5/mlx5_common_mp.h
@@ -126,10 +126,8 @@ mp_init_port_agnostic_msg(struct rte_mp_msg *msg, enum mlx5_mp_req_type type)
 
 __rte_internal
 int mlx5_mp_init_primary(const char *name, const rte_mp_t primary_action);
-void mlx5_mp_uninit_primary(const char *name);
 __rte_internal
 int mlx5_mp_init_secondary(const char *name, const rte_mp_t secondary_action);
-void mlx5_mp_uninit_secondary(const char *name);
 int mlx5_mp_req_mr_create(struct mlx5_common_device *cdev, uintptr_t addr);
 int mlx5_mp_req_mempool_reg(struct mlx5_common_device *cdev,
 			    struct rte_mempool *mempool, bool reg,
diff --git a/drivers/common/mlx5/mlx5_common_utils.c b/drivers/common/mlx5/mlx5_common_utils.c
index f6f7c27f76..bb084aeb80 100644
--- a/drivers/common/mlx5/mlx5_common_utils.c
+++ b/drivers/common/mlx5/mlx5_common_utils.c
@@ -122,12 +122,6 @@ _mlx5_list_lookup(struct mlx5_list_inconst *l_inconst,
 	return entry;
 }
 
-struct mlx5_list_entry *
-mlx5_list_lookup(struct mlx5_list *list, void *ctx)
-{
-	return _mlx5_list_lookup(&list->l_inconst, &list->l_const, ctx);
-}
-
 
 static struct mlx5_list_entry *
 mlx5_list_cache_insert(struct mlx5_list_inconst *l_inconst,
diff --git a/drivers/common/mlx5/mlx5_common_utils.h b/drivers/common/mlx5/mlx5_common_utils.h
index 4f20058245..7dd966ff72 100644
--- a/drivers/common/mlx5/mlx5_common_utils.h
+++ b/drivers/common/mlx5/mlx5_common_utils.h
@@ -184,8 +184,6 @@ struct mlx5_list *mlx5_list_create(const char *name, void *ctx,
  * @return
  *   Pointer of the list entry if found, NULL otherwise.
  */
-struct mlx5_list_entry *mlx5_list_lookup(struct mlx5_list *list,
-					   void *ctx);
 
 /**
  * Reuse or create an entry to the mlx5 list.
diff --git a/drivers/common/mlx5/mlx5_devx_cmds.c b/drivers/common/mlx5/mlx5_devx_cmds.c
index 93c0d8d329..ad61765070 100644
--- a/drivers/common/mlx5/mlx5_devx_cmds.c
+++ b/drivers/common/mlx5/mlx5_devx_cmds.c
@@ -138,46 +138,6 @@ mlx5_devx_cmd_register_read(void *ctx, uint16_t reg_id, uint32_t arg,
  * @return
  *   0 on success, a negative value otherwise.
  */
-int
-mlx5_devx_cmd_register_write(void *ctx, uint16_t reg_id, uint32_t arg,
-			     uint32_t *data, uint32_t dw_cnt)
-{
-	uint32_t in[MLX5_ST_SZ_DW(access_register_in) +
-		    MLX5_ACCESS_REGISTER_DATA_DWORD_MAX] = {0};
-	uint32_t out[MLX5_ST_SZ_DW(access_register_out)] = {0};
-	int rc;
-	void *ptr;
-
-	MLX5_ASSERT(data && dw_cnt);
-	MLX5_ASSERT(dw_cnt <= MLX5_ACCESS_REGISTER_DATA_DWORD_MAX);
-	if (dw_cnt > MLX5_ACCESS_REGISTER_DATA_DWORD_MAX) {
-		DRV_LOG(ERR, "Data to write exceeds max size");
-		return -1;
-	}
-	MLX5_SET(access_register_in, in, opcode,
-		 MLX5_CMD_OP_ACCESS_REGISTER_USER);
-	MLX5_SET(access_register_in, in, op_mod,
-		 MLX5_ACCESS_REGISTER_IN_OP_MOD_WRITE);
-	MLX5_SET(access_register_in, in, register_id, reg_id);
-	MLX5_SET(access_register_in, in, argument, arg);
-	ptr = MLX5_ADDR_OF(access_register_in, in, register_data);
-	memcpy(ptr, data, dw_cnt * sizeof(uint32_t));
-	rc = mlx5_glue->devx_general_cmd(ctx, in, sizeof(in), out, sizeof(out));
-	if (rc || MLX5_FW_STATUS(out)) {
-		DEVX_DRV_LOG(ERR, out, "write access", "NIC register", reg_id);
-		return MLX5_DEVX_ERR_RC(rc);
-	}
-	rc = mlx5_glue->devx_general_cmd(ctx, in,
-					 MLX5_ST_SZ_BYTES(access_register_in) +
-					 dw_cnt * sizeof(uint32_t),
-					 out, sizeof(out));
-	if (rc || MLX5_FW_STATUS(out)) {
-		DEVX_DRV_LOG(ERR, out, "write access", "NIC register", reg_id);
-		return MLX5_DEVX_ERR_RC(rc);
-	}
-	return 0;
-}
-
 RTE_EXPORT_INTERNAL_SYMBOL(mlx5_devx_cmd_flow_counter_alloc_general)
 struct mlx5_devx_obj *
 mlx5_devx_cmd_flow_counter_alloc_general(void *ctx,
@@ -3378,101 +3338,6 @@ mlx5_devx_cmd_create_dek_obj(void *ctx, struct mlx5_devx_dek_attr *attr)
 	return dek_obj;
 }
 
-/**
- * Create general object of type IMPORT_KEK using DevX API.
- *
- * @param[in] ctx
- *   Context returned from mlx5 open_device() glue function.
- * @param [in] attr
- *   Pointer to IMPORT_KEK attributes structure.
- *
- * @return
- *   The DevX object created, NULL otherwise and rte_errno is set.
- */
-struct mlx5_devx_obj *
-mlx5_devx_cmd_create_import_kek_obj(void *ctx,
-				    struct mlx5_devx_import_kek_attr *attr)
-{
-	uint32_t in[MLX5_ST_SZ_DW(create_import_kek_in)] = {0};
-	uint32_t out[MLX5_ST_SZ_DW(general_obj_out_cmd_hdr)] = {0};
-	struct mlx5_devx_obj *import_kek_obj = NULL;
-	void *ptr = NULL, *key_addr = NULL;
-
-	import_kek_obj = mlx5_malloc(MLX5_MEM_ZERO, sizeof(*import_kek_obj),
-				     0, SOCKET_ID_ANY);
-	if (import_kek_obj == NULL) {
-		DRV_LOG(ERR, "Failed to allocate IMPORT_KEK object data");
-		rte_errno = ENOMEM;
-		return NULL;
-	}
-	ptr = MLX5_ADDR_OF(create_import_kek_in, in, hdr);
-	MLX5_SET(general_obj_in_cmd_hdr, ptr, opcode,
-		 MLX5_CMD_OP_CREATE_GENERAL_OBJECT);
-	MLX5_SET(general_obj_in_cmd_hdr, ptr, obj_type,
-		 MLX5_GENERAL_OBJ_TYPE_IMPORT_KEK);
-	ptr = MLX5_ADDR_OF(create_import_kek_in, in, import_kek);
-	MLX5_SET(import_kek, ptr, key_size, attr->key_size);
-	key_addr = MLX5_ADDR_OF(import_kek, ptr, key);
-	memcpy(key_addr, (void *)(attr->key), MLX5_CRYPTO_KEY_MAX_SIZE);
-	import_kek_obj->obj = mlx5_glue->devx_obj_create(ctx, in, sizeof(in),
-							 out, sizeof(out));
-	if (import_kek_obj->obj == NULL) {
-		DEVX_DRV_LOG(ERR, out, "create IMPORT_KEK", NULL, 0);
-		mlx5_free(import_kek_obj);
-		return NULL;
-	}
-	import_kek_obj->id = MLX5_GET(general_obj_out_cmd_hdr, out, obj_id);
-	return import_kek_obj;
-}
-
-/**
- * Create general object of type CREDENTIAL using DevX API.
- *
- * @param[in] ctx
- *   Context returned from mlx5 open_device() glue function.
- * @param [in] attr
- *   Pointer to CREDENTIAL attributes structure.
- *
- * @return
- *   The DevX object created, NULL otherwise and rte_errno is set.
- */
-struct mlx5_devx_obj *
-mlx5_devx_cmd_create_credential_obj(void *ctx,
-				    struct mlx5_devx_credential_attr *attr)
-{
-	uint32_t in[MLX5_ST_SZ_DW(create_credential_in)] = {0};
-	uint32_t out[MLX5_ST_SZ_DW(general_obj_out_cmd_hdr)] = {0};
-	struct mlx5_devx_obj *credential_obj = NULL;
-	void *ptr = NULL, *credential_addr = NULL;
-
-	credential_obj = mlx5_malloc(MLX5_MEM_ZERO, sizeof(*credential_obj),
-				     0, SOCKET_ID_ANY);
-	if (credential_obj == NULL) {
-		DRV_LOG(ERR, "Failed to allocate CREDENTIAL object data");
-		rte_errno = ENOMEM;
-		return NULL;
-	}
-	ptr = MLX5_ADDR_OF(create_credential_in, in, hdr);
-	MLX5_SET(general_obj_in_cmd_hdr, ptr, opcode,
-		 MLX5_CMD_OP_CREATE_GENERAL_OBJECT);
-	MLX5_SET(general_obj_in_cmd_hdr, ptr, obj_type,
-		 MLX5_GENERAL_OBJ_TYPE_CREDENTIAL);
-	ptr = MLX5_ADDR_OF(create_credential_in, in, credential);
-	MLX5_SET(credential, ptr, credential_role, attr->credential_role);
-	credential_addr = MLX5_ADDR_OF(credential, ptr, credential);
-	memcpy(credential_addr, (void *)(attr->credential),
-	       MLX5_CRYPTO_CREDENTIAL_SIZE);
-	credential_obj->obj = mlx5_glue->devx_obj_create(ctx, in, sizeof(in),
-							 out, sizeof(out));
-	if (credential_obj->obj == NULL) {
-		DEVX_DRV_LOG(ERR, out, "create CREDENTIAL", NULL, 0);
-		mlx5_free(credential_obj);
-		return NULL;
-	}
-	credential_obj->id = MLX5_GET(general_obj_out_cmd_hdr, out, obj_id);
-	return credential_obj;
-}
-
 /**
  * Create general object of type CRYPTO_LOGIN using DevX API.
  *
diff --git a/drivers/common/mlx5/mlx5_devx_cmds.h b/drivers/common/mlx5/mlx5_devx_cmds.h
index d6f0d35d91..a6e0699d4c 100644
--- a/drivers/common/mlx5/mlx5_devx_cmds.h
+++ b/drivers/common/mlx5/mlx5_devx_cmds.h
@@ -843,9 +843,6 @@ __rte_internal
 int mlx5_devx_cmd_register_read(void *ctx, uint16_t reg_id,
 				uint32_t arg, uint32_t *data, uint32_t dw_cnt);
 
-int mlx5_devx_cmd_register_write(void *ctx, uint16_t reg_id,
-				 uint32_t arg, uint32_t *data, uint32_t dw_cnt);
-
 __rte_internal
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_geneve_tlv_option(void *ctx,
@@ -921,14 +918,6 @@ __rte_internal
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_dek_obj(void *ctx, struct mlx5_devx_dek_attr *attr);
 
-struct mlx5_devx_obj *
-mlx5_devx_cmd_create_import_kek_obj(void *ctx,
-				    struct mlx5_devx_import_kek_attr *attr);
-
-struct mlx5_devx_obj *
-mlx5_devx_cmd_create_credential_obj(void *ctx,
-				    struct mlx5_devx_credential_attr *attr);
-
 __rte_internal
 struct mlx5_devx_obj *
 mlx5_devx_cmd_create_crypto_login_obj(void *ctx,
-- 
2.53.0

