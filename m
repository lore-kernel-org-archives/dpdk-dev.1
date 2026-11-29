Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FF4606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uSf4INtC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 873DA40E4D;
	Sun, 29 Nov 2026 21:51:04 +0100 (CET)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by mails.dpdk.org (Postfix) with ESMTPS id B12E440E72
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:01 +0100 (CET)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso5661299a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985460;
 x=1796590260; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0WHg8uGdMjhCUoUfMzBqmNOVxtuEj8mR+tQ4lCxIoD0=;
 b=uSf4INtCy0k1QnzA6Z8WwyGW7gm/2xhG1MYLGyoFK7x/BjeMDKCQj7TN1gL4MfFiSP
 hSK47hHTlGateXsMUlnI8Ajs6BF7EWYHmXxEdcRQSXrsXEYCDNehROWw0p2MUevjOqnx
 CU2Vjmz6OubC/xEJx4e1QzaJRZhJZSfwoSovmeTiAYpOug2xuKyHVt21H94XZBGHK0tI
 w+hCsDuwHjamt4NrKqu3nKrciCTF7iqx3zG7IToZobx39NhpjJR5liVct3polj4vUPL4
 BEDzYE0HVkJzZHq/681+up5kNPi2N6LAtTOvcSPnlc2Zu2dYCoZY4rN10ouvlZhboW0M
 ssgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985460; x=1796590260;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0WHg8uGdMjhCUoUfMzBqmNOVxtuEj8mR+tQ4lCxIoD0=;
 b=0AbEsFL/ewfsxlS7B8KyaO2kJ1bKJrDnroGml/mquA+4CyKeegjOZI0ziyMyCF7jhW
 xjCGduRBHjtyDfjv/o8H0E30J9BVBeDcG6JLxxbPJZezO+VKct5bHCgsp31q5fVFosgk
 4k0TLWKbvSY0cDiRlzJ/G8w94Os9w38TNvuIqQmVsLT27gXnU3sWYeFbbWj2KYMAxlji
 rF0rCP1UORMtwkNeGYU3LNKkRIu5VLTfTuynZwkLxZin+qU3QYYP8tElPyYgnTCYdqPE
 EFgHZ0ZtgZ1/PeAA1nvOUuo/atf0GQW+lMmHfxyAz6GZmOyV8EGo7frJ3o2n6gX20W95
 /cxA==
X-Gm-Message-State: APuU4Z+VaB2CMb3qJcksjHXJyLwGEdvn3IFmRXqAJnYm0hxzAgT83F33
 PtPBE07Ew+00L3IYJXOv8GkUocd+FeYdC/KRFjRpL628Dk7VHv7p69oALnNrsspJ4mszmtTYQnq
 2K1CAoQ4=
X-Gm-Gg: AZFdTZcFN1oB6ROe0h93SWdBiOcKtIKlbvmvG+Acr8CBfN1sCZ4z67asTYAwg7Gi7bv
 5oCxXOFy3I/6WfjJZT4m1tsx/V3sxuiVR4LHOluiURwx4cB7A1dVlDzsg9hiaXiikAe+iHESIsF
 6qeuuDOo2oc0WjObNUM14xauqgN7Q9OGvnmGeoULo1ds+G+gy1PsOO0z48c7xOA8qSUJQTsxBMI
 AqxedmZJsI7x+Vl/yYqaRy8/o+AMGrPvyxRmDChlUTgDkFRZ08w4Rohk4fR3M4c+VnjqjiJuOTE
 QXt68vCCPWHxCtXD7EB0PgQEKDfcqwX3wo2taViR8OIJB8bmk5/lnOYGGeFmaoX5Xfc27gAjkAI
 zlegvQ75TeOtV0WW4RWepCyupl5edwi3XJHYqhdXIVKzEGUFjJ7DNieb4hU0X9rq9JD8MlrWUWW
 gXGt5pViYtQL5tsMcZlT8/opjzg91dpnMD73coDJJuWqcaEIuTy2xB/L4oTN9wJT8zgGvd5kjGR
 OjKB8soFALlNzpGeQ0d/N6k2tn/8jxFqnrjre7NKWIAPp+LXJ/EixlYnfjSbSKJP1pJHroxZNB3
 YvUig7KrQd/KRN1nv3JmpYMLhhrZPyOFwXyANGoMiYVfLVJg2CMr8HUxddxMTC18Qw32
X-Received: by 2002:a17:90b:2e8c:b0:3ac:a6a5:5757 with SMTP id
 98e67ed59e1d1-3b41c8df55amr21273491a91.11.1795985459922; 
 Sun, 29 Nov 2026 12:50:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Sunil Kumar Kori <skori@marvell.com>, Satha Rao <skoteshwar@marvell.com>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH 34/45] common/cnxk: remove unused MCS port recovery
Date: Sun, 29 Nov 2026 12:49:19 -0800
Message-ID: <20261129205006.1440292-35-stephen@networkplumber.org>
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

roc_mcs_port_recovery() has no caller, and removing it leaves
mcs_port_reset_set() unreachable. Remove both.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/cnxk/roc_mcs.c | 258 ----------------------------------
 drivers/common/cnxk/roc_mcs.h |   2 -
 2 files changed, 260 deletions(-)

diff --git a/drivers/common/cnxk/roc_mcs.c b/drivers/common/cnxk/roc_mcs.c
index 5894750f7e..7059bea15c 100644
--- a/drivers/common/cnxk/roc_mcs.c
+++ b/drivers/common/cnxk/roc_mcs.c
@@ -72,25 +72,6 @@ roc_mcs_hw_info_get(struct roc_mcs_hw_info *hw_info)
 	return rc;
 }
 
-static int
-mcs_port_reset_set(struct roc_mcs *mcs, struct roc_mcs_port_reset_req *port, uint8_t reset)
-{
-	struct mcs_port_reset_req *req;
-	struct msg_rsp *rsp;
-
-	MCS_SUPPORT_CHECK;
-
-	req = mbox_alloc_msg_mcs_port_reset(mcs->mbox);
-	if (req == NULL)
-		return -ENOMEM;
-
-	req->reset = reset;
-	req->lmac_id = port->port_id;
-	req->mcs_id = mcs->idx;
-
-	return mbox_process_msg(mcs->mbox, (void *)&rsp);
-}
-
 int
 roc_mcs_pn_threshold_set(struct roc_mcs *mcs, struct roc_mcs_set_pn_threshold *pn)
 {
@@ -143,245 +124,6 @@ roc_mcs_intr_configure(struct roc_mcs *mcs, struct roc_mcs_intr_cfg *config)
 	return rc;
 }
 
-int
-roc_mcs_port_recovery(struct roc_mcs *mcs, union roc_mcs_event_data *mdata, uint8_t port_id)
-{
-	struct mcs_priv *priv = roc_mcs_to_mcs_priv(mcs);
-	struct roc_mcs_pn_table_write_req pn_table = {0};
-	struct roc_mcs_rx_sc_sa_map rx_map = {0};
-	struct roc_mcs_tx_sc_sa_map tx_map = {0};
-	struct roc_mcs_port_reset_req port = {0};
-	struct roc_mcs_clear_stats stats = {0};
-	int tx_cnt = 0, rx_cnt = 0, rc = 0;
-	uint64_t set;
-	int i;
-
-	port.port_id = port_id;
-	rc = mcs_port_reset_set(mcs, &port, 1);
-
-	/* Reset TX/RX PN tables */
-	for (i = 0; i < (priv->sa_entries << 1); i++) {
-		set = plt_bitmap_get(priv->port_rsrc[port_id].sa_bmap, i);
-		if (set) {
-			pn_table.pn_id = i;
-			pn_table.next_pn = 1;
-			pn_table.dir = MCS_RX;
-			if (i >= priv->sa_entries) {
-				pn_table.dir = MCS_TX;
-				pn_table.pn_id -= priv->sa_entries;
-			}
-			rc = roc_mcs_pn_table_write(mcs, &pn_table);
-			if (rc)
-				return rc;
-
-			if (i >= priv->sa_entries)
-				tx_cnt++;
-			else
-				rx_cnt++;
-		}
-	}
-
-	if (tx_cnt || rx_cnt) {
-		mdata->tx_sa_array = plt_zmalloc(tx_cnt * sizeof(uint16_t), 0);
-		if (tx_cnt && (mdata->tx_sa_array == NULL)) {
-			rc = -ENOMEM;
-			goto exit;
-		}
-		mdata->rx_sa_array = plt_zmalloc(rx_cnt * sizeof(uint16_t), 0);
-		if (rx_cnt && (mdata->rx_sa_array == NULL)) {
-			rc = -ENOMEM;
-			goto exit;
-		}
-
-		mdata->num_tx_sa = tx_cnt;
-		mdata->num_rx_sa = rx_cnt;
-		for (i = 0; i < (priv->sa_entries << 1); i++) {
-			set = plt_bitmap_get(priv->port_rsrc[port_id].sa_bmap, i);
-			if (set) {
-				if (i >= priv->sa_entries)
-					mdata->tx_sa_array[--tx_cnt] = i - priv->sa_entries;
-				else
-					mdata->rx_sa_array[--rx_cnt] = i;
-			}
-		}
-	}
-	tx_cnt = 0;
-	rx_cnt = 0;
-
-	/* Reset Tx active SA to index:0 */
-	for (i = priv->sc_entries; i < (priv->sc_entries << 1); i++) {
-		set = plt_bitmap_get(priv->port_rsrc[port_id].sc_bmap, i);
-		if (set) {
-			uint16_t sc_id = i - priv->sc_entries;
-
-			tx_map.sa_index0 = priv->port_rsrc[port_id].sc_conf[sc_id].tx.sa_idx0;
-			tx_map.sa_index1 = priv->port_rsrc[port_id].sc_conf[sc_id].tx.sa_idx1;
-			tx_map.rekey_ena = priv->port_rsrc[port_id].sc_conf[sc_id].tx.rekey_enb;
-			tx_map.sectag_sci = priv->port_rsrc[port_id].sc_conf[sc_id].tx.sci;
-			tx_map.sa_index0_vld = 1;
-			tx_map.sa_index1_vld = 0;
-			tx_map.tx_sa_active = 0;
-			tx_map.sc_id = sc_id;
-			rc = roc_mcs_tx_sc_sa_map_write(mcs, &tx_map);
-			if (rc)
-				return rc;
-
-			tx_cnt++;
-		}
-	}
-
-	if (tx_cnt) {
-		mdata->tx_sc_array = plt_zmalloc(tx_cnt * sizeof(uint16_t), 0);
-		if (tx_cnt && (mdata->tx_sc_array == NULL)) {
-			rc = -ENOMEM;
-			goto exit;
-		}
-
-		mdata->num_tx_sc = tx_cnt;
-		for (i = priv->sc_entries; i < (priv->sc_entries << 1); i++) {
-			set = plt_bitmap_get(priv->port_rsrc[port_id].sc_bmap, i);
-			if (set)
-				mdata->tx_sc_array[--tx_cnt] = i - priv->sc_entries;
-		}
-	}
-
-	/* Clear SA_IN_USE for active ANs in RX CPM */
-	for (i = 0; i < priv->sc_entries; i++) {
-		set = plt_bitmap_get(priv->port_rsrc[port_id].sc_bmap, i);
-		if (set) {
-			rx_map.sa_index = priv->port_rsrc[port_id].sc_conf[i].rx.sa_idx;
-			rx_map.an = priv->port_rsrc[port_id].sc_conf[i].rx.an;
-			rx_map.sa_in_use = 0;
-			rx_map.sc_id = i;
-			rc = roc_mcs_rx_sc_sa_map_write(mcs, &rx_map);
-			if (rc)
-				return rc;
-
-			rx_cnt++;
-		}
-	}
-
-	/* Reset flow(flow/secy/sc/sa) stats mapped to this PORT */
-	for (i = 0; i < (priv->tcam_entries << 1); i++) {
-		set = plt_bitmap_get(priv->port_rsrc[port_id].tcam_bmap, i);
-		if (set) {
-			stats.type = MCS_FLOWID_STATS;
-			stats.id = i;
-			stats.dir = MCS_RX;
-			if (i >= priv->sa_entries) {
-				stats.dir = MCS_TX;
-				stats.id -= priv->tcam_entries;
-			}
-			rc = roc_mcs_stats_clear(mcs, &stats);
-			if (rc)
-				return rc;
-		}
-	}
-	for (i = 0; i < (priv->secy_entries << 1); i++) {
-		set = plt_bitmap_get(priv->port_rsrc[port_id].secy_bmap, i);
-		if (set) {
-			stats.type = MCS_SECY_STATS;
-			stats.id = i;
-			stats.dir = MCS_RX;
-			if (i >= priv->sa_entries) {
-				stats.dir = MCS_TX;
-				stats.id -= priv->secy_entries;
-			}
-			rc = roc_mcs_stats_clear(mcs, &stats);
-			if (rc)
-				return rc;
-		}
-	}
-	for (i = 0; i < (priv->sc_entries << 1); i++) {
-		set = plt_bitmap_get(priv->port_rsrc[port_id].sc_bmap, i);
-		if (set) {
-			stats.type = MCS_SC_STATS;
-			stats.id = i;
-			stats.dir = MCS_RX;
-			if (i >= priv->sa_entries) {
-				stats.dir = MCS_TX;
-				stats.id -= priv->sc_entries;
-			}
-			rc = roc_mcs_stats_clear(mcs, &stats);
-			if (rc)
-				return rc;
-		}
-	}
-	if (roc_model_is_cn10kb_a0()) {
-		for (i = 0; i < (priv->sa_entries << 1); i++) {
-			set = plt_bitmap_get(priv->port_rsrc[port_id].sa_bmap, i);
-			if (set) {
-				stats.type = MCS_SA_STATS;
-				stats.id = i;
-				stats.dir = MCS_RX;
-				if (i >= priv->sa_entries) {
-					stats.dir = MCS_TX;
-					stats.id -= priv->sa_entries;
-				}
-				rc = roc_mcs_stats_clear(mcs, &stats);
-				if (rc)
-					return rc;
-			}
-		}
-	}
-	{
-		stats.type = MCS_PORT_STATS;
-		stats.id = port_id;
-		rc = roc_mcs_stats_clear(mcs, &stats);
-		if (rc)
-			return rc;
-	}
-
-	if (rx_cnt) {
-		mdata->rx_sc_array = plt_zmalloc(rx_cnt * sizeof(uint16_t), 0);
-		if (mdata->rx_sc_array == NULL) {
-			rc = -ENOMEM;
-			goto exit;
-		}
-		mdata->sc_an_array = plt_zmalloc(rx_cnt * sizeof(uint8_t), 0);
-		if (mdata->sc_an_array == NULL) {
-			rc = -ENOMEM;
-			goto exit;
-		}
-
-		mdata->num_rx_sc = rx_cnt;
-	}
-
-	/* Reactivate in-use ANs for active SCs in RX CPM */
-	for (i = 0; i < priv->sc_entries; i++) {
-		set = plt_bitmap_get(priv->port_rsrc[port_id].sc_bmap, i);
-		if (set) {
-			rx_map.sa_index = priv->port_rsrc[port_id].sc_conf[i].rx.sa_idx;
-			rx_map.an = priv->port_rsrc[port_id].sc_conf[i].rx.an;
-			rx_map.sa_in_use = 1;
-			rx_map.sc_id = i;
-			rc = roc_mcs_rx_sc_sa_map_write(mcs, &rx_map);
-			if (rc)
-				return rc;
-
-			mdata->rx_sc_array[--rx_cnt] = i;
-			mdata->sc_an_array[rx_cnt] = priv->port_rsrc[port_id].sc_conf[i].rx.an;
-		}
-	}
-
-	port.port_id = port_id;
-	rc = mcs_port_reset_set(mcs, &port, 0);
-
-	return rc;
-exit:
-	if (mdata->num_tx_sa)
-		plt_free(mdata->tx_sa_array);
-	if (mdata->num_rx_sa)
-		plt_free(mdata->rx_sa_array);
-	if (mdata->num_tx_sc)
-		plt_free(mdata->tx_sc_array);
-	if (mdata->num_rx_sc) {
-		plt_free(mdata->rx_sc_array);
-		plt_free(mdata->sc_an_array);
-	}
-	return rc;
-}
-
 int
 roc_mcs_event_cb_register(struct roc_mcs *mcs, enum roc_mcs_event_type event,
 			  roc_mcs_dev_cb_fn cb_fn, void *cb_arg, void *userdata)
diff --git a/drivers/common/cnxk/roc_mcs.h b/drivers/common/cnxk/roc_mcs.h
index bba7b855e6..4db6137780 100644
--- a/drivers/common/cnxk/roc_mcs.h
+++ b/drivers/common/cnxk/roc_mcs.h
@@ -574,8 +574,6 @@ __roc_api int roc_mcs_event_cb_unregister(struct roc_mcs *mcs, enum roc_mcs_even
 __roc_api int roc_mcs_intr_configure(struct roc_mcs *mcs, struct roc_mcs_intr_cfg *config);
 
 /* Port recovery from fatal errors */
-int roc_mcs_port_recovery(struct roc_mcs *mcs, union roc_mcs_event_data *mdata,
-				    uint8_t port_id);
 
 /* FIPS reset */
 __roc_api int roc_mcs_fips_reset(struct roc_mcs *mcs, struct roc_mcs_fips_req *req);
-- 
2.53.0

