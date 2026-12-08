Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B9A606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WUIflxoF
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2B9EB42E77;
	Wed,  9 Dec 2026 00:04:45 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id AFD4142E73
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:43 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso2331415ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771082;
 x=1797375882; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YicNK3MoI3mP+R1PzQd8xanfxTPXHk7MLVZtoQo4uZo=;
 b=WUIflxoFxzEdpwnpimSS3aqnI/ed1dekGGzw9O7qW/nczXzHjZh0y0odmFW73TVYpJ
 67w81TPhU67hwlF3yJGAIl9eqilpfYvdg9bZe60pqC3vFLoewhFUsJM0dI1WR4trdpZN
 RBP7GgpeayZfQ1pjc4zT+v3icXuN6Sx0PpjHXaJmh2XULZDp3JkDr2+KNzi/MtyACjk2
 hmC9YP0Cs4DPxzkMF4548JTDEqcvxYOGfjifa2w1FPg1nYSP0EG+XpU7OjG72Qy0GwLl
 emH8vPZTCvl8+QBYPjUOLp05rfQXLNwXdQuoki/R+bxW8uO8ARXK12R2cqUM0HvKB0P2
 7PJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771082; x=1797375882;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YicNK3MoI3mP+R1PzQd8xanfxTPXHk7MLVZtoQo4uZo=;
 b=bvrdyxYIPLDwIsnnLw/0lH8lW7Ytpqevm4ea8fO/c/qcGUNWlw8wpIoBlIR2HS4RAN
 Vg/sj40YxOHXC+bdyGn8PX8gCcx+sOJD3B2sDCcm6f/363X0wPEhkuq/QehilNQowqZl
 NQKQs0N+ZuqSqLwQ68BWcD28Z0x3vRc4iRJI7j7/FOdrTHK8xtlVuilEYn4sa+dHGwZW
 JCvtWY4bsyCF215AuFmpEi336v0Wmgkv/lQYWmVJsNsEaM7WAaoLVjK1jspN19RY9Bx0
 Twl3rhj6h6YjDDp3Dno8y1KaZLV9L+Cjj1AOvOS3GMNEDUjwmHXvEBqBssJGpjV+PNF2
 rhWQ==
X-Gm-Message-State: AB4q+uFW2iNwKydmtA3UfBj0zzLOuKH5Si6RazXa4M/4qF0fjnB8lxb1
 NM1ZGfz0LhBkAgwWTSP8cjzBQCq6VHlvf28Sbircx2ONNBjvoviSbUxUbyeorRFy7ri3RjIrwWY
 L99pdlDw=
X-Gm-Gg: AZFdTZfNweM8boxanzszsvJx8W4eoY/GNviGnRuGrqNv2BRMU2FNl1++2OyRTtiBxuU
 Z7+DBU9HzoLH4KlMe0t01a1bgHealSvi2GWIDD8cql62UNOpbdnJ3DEG3qHrCRdJUU2WpsI3MB8
 /TmvYNtVOU85QOXYnfnA3RPoXcHmL6DC49Psdeg6DLdpv0dfholbdNOp4OCQ+XglLZcoz6qjdJs
 9CUhQdLNyxuSRa6VtnT14X2u4n/IpEY5umTQgoDThXI40UDSJOX9Tem8iUFLBqgMXvCXmJAGIp9
 eINx/iAidxpdjGYQn6dcjyTuQ4dW02XTOey6rH/XbRztoi9FwE9ECmW1yH2D93+KM1xZdW1VDHD
 j0Wnbw5w1sCXa+XDgXNKLg81P45Xkpa6ZFLCoLUYYpz71ibaZtzrilB2fEyFEEOJbOyGiVdqBy8
 FEcnDNcYP+FiWzMOEXbnMjHRecovpNrWh5wxsTG8rSedcANRAgAOcf/D208IQsp2eOuo8kuMoiC
 o3t7ExifMBB5cmAItwP/JnfQ8kTUwpXEfSgyha7R+mCYu0c6ypeCT5qDZaK8lzRNGQ8N7VTamv8
 IeyatohctxnKqsKYZJTbtPZokTCSFUsuuM3P7ZnBAYM4+LhaGqpYaIrUz4CJsRxAAhBT
X-Received: by 2002:a17:903:1a8f:b0:2ed:3eeb:b0db with SMTP id
 d9443c01a7336-2f42c421e27mr8561635ad.17.1796771082235; 
 Tue, 08 Dec 2026 15:04:42 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:41 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Subject: [PATCH v6 37/68] net/txgbe: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:21 -0800
Message-ID: <20261208230338.1352062-38-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

txgbe_handle_devarg() truncates the strtoul() result into a uint16_t and
then infers overflow from the truncated value being USHRT_MAX, so a
value such as "65536" is silently accepted as zero. It also never
checked the end pointer, and read errno without clearing it first.

All fifteen rte_kvargs_process() results were discarded, so a bad
value was ignored and the default used instead. Collect them and fail
the probe, which makes a malformed devarg visible rather than silently
changing the configuration the user asked for.

auto_neg, poll, present, sgmii, tx_headwb and rx_desc_merge are
booleans, so parse them with rte_kvargs_handle_bool() into a bool. The
struct txgbe_devargs fields stay u16, since they live in base code
shared with the vendor tree; a bool assigned into them still yields 0
or 1. A bare key now enables the option, and the usual spellings are
accepted.

txgbe_parse_devargs() keeps its position after txgbe_init_shared_code(),
since it reads hw->mac.type to pick the AML FFE defaults and to range
check per MAC type. It now returns an error rather than void, so a
rejected value fails the probe.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/txgbe/txgbe_ethdev.c | 105 ++++++++++++++-----------------
 1 file changed, 46 insertions(+), 59 deletions(-)

diff --git a/drivers/net/txgbe/txgbe_ethdev.c b/drivers/net/txgbe/txgbe_ethdev.c
index 81f685722e..21f07023ef 100644
--- a/drivers/net/txgbe/txgbe_ethdev.c
+++ b/drivers/net/txgbe/txgbe_ethdev.c
@@ -447,28 +447,6 @@ txgbe_swfw_lock_reset(struct txgbe_hw *hw)
 }
 
 static int
-txgbe_handle_devarg(__rte_unused const char *key, const char *value,
-		  void *extra_args)
-{
-	uint16_t *arg = extra_args;
-	char *endp;
-	unsigned long num;
-
-	if (value == NULL || extra_args == NULL)
-		return -EINVAL;
-
-	errno = 0;
-	num = strtoul(value, &endp, 10);
-	if (*value == '\0' || *endp != '\0')
-		return -EINVAL;
-
-	if (num > UINT16_MAX || errno == ERANGE)
-		return -ERANGE;
-	*arg = (uint16_t)num;
-	return 0;
-}
-
-static void
 txgbe_parse_devargs(struct rte_eth_dev *dev)
 {
 	struct rte_eth_fdir_conf *fdir_conf = TXGBE_DEV_FDIR_CONF(dev);
@@ -476,10 +454,10 @@ txgbe_parse_devargs(struct rte_eth_dev *dev)
 	struct rte_devargs *devargs = pci_dev->device.devargs;
 	struct txgbe_hw *hw = TXGBE_DEV_HW(dev);
 	struct rte_kvargs *kvlist;
-	u16 auto_neg = 1;
-	u16 poll = 0;
-	u16 present = 0;
-	u16 sgmii = 0;
+	bool auto_neg = true;
+	bool poll = false;
+	bool present = false;
+	bool sgmii = false;
 	u16 ffe_set = 0;
 	u16 ffe_main = 27;
 	u16 ffe_pre = 8;
@@ -489,9 +467,10 @@ txgbe_parse_devargs(struct rte_eth_dev *dev)
 	u16 pballoc = 0;
 	u16 drop_queue = 127;
 	/* New devargs for amberlite config */
-	u16 tx_headwb = 1;
+	bool tx_headwb = true;
 	u16 tx_headwb_size = 16;
-	u16 rx_desc_merge = 1;
+	bool rx_desc_merge = true;
+	int ret;
 	u16 bp_capa = 0;
 
 	/* The E56 PHY has its own FFE defaults; the ones above are Sapphire. */
@@ -519,38 +498,42 @@ txgbe_parse_devargs(struct rte_eth_dev *dev)
 	if (kvlist == NULL)
 		goto null;
 
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_BP_AUTO,
-			   &txgbe_handle_devarg, &auto_neg);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_KR_POLL,
-			   &txgbe_handle_devarg, &poll);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_KR_PRESENT,
-			   &txgbe_handle_devarg, &present);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_KX_SGMII,
-			   &txgbe_handle_devarg, &sgmii);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_SET,
-			   &txgbe_handle_devarg, &ffe_set);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_MAIN,
-			   &txgbe_handle_devarg, &ffe_main);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_PRE,
-			   &txgbe_handle_devarg, &ffe_pre);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_PRE2,
-			   &txgbe_handle_devarg, &ffe_pre2);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_POST,
-			   &txgbe_handle_devarg, &ffe_post);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_PBALLOC,
-			   &txgbe_handle_devarg, &pballoc);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_DROP_QUEUE,
-			   &txgbe_handle_devarg, &drop_queue);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_TX_HEAD_WB,
-			   &txgbe_handle_devarg, &tx_headwb);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_TX_HEAD_WB_SIZE,
-			   &txgbe_handle_devarg, &tx_headwb_size);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_RX_DESC_MERGE,
-			   &txgbe_handle_devarg, &rx_desc_merge);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_BP_CAPA,
-			   &txgbe_handle_devarg, &bp_capa);
+	ret = rte_kvargs_process_opt(kvlist, TXGBE_DEVARG_BP_AUTO,
+				     rte_kvargs_handle_bool, &auto_neg);
+	ret |= rte_kvargs_process_opt(kvlist, TXGBE_DEVARG_KR_POLL,
+				      rte_kvargs_handle_bool, &poll);
+	ret |= rte_kvargs_process_opt(kvlist, TXGBE_DEVARG_KR_PRESENT,
+				      rte_kvargs_handle_bool, &present);
+	ret |= rte_kvargs_process_opt(kvlist, TXGBE_DEVARG_KX_SGMII,
+				      rte_kvargs_handle_bool, &sgmii);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_SET,
+				  rte_kvargs_handle_u16, &ffe_set);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_MAIN,
+				  rte_kvargs_handle_u16, &ffe_main);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_PRE,
+				  rte_kvargs_handle_u16, &ffe_pre);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_PRE2,
+				  rte_kvargs_handle_u16, &ffe_pre2);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_POST,
+				  rte_kvargs_handle_u16, &ffe_post);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_PBALLOC,
+				  rte_kvargs_handle_u16, &pballoc);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_DROP_QUEUE,
+				  rte_kvargs_handle_u16, &drop_queue);
+	ret |= rte_kvargs_process_opt(kvlist, TXGBE_DEVARG_TX_HEAD_WB,
+				      rte_kvargs_handle_bool, &tx_headwb);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_TX_HEAD_WB_SIZE,
+				  rte_kvargs_handle_u16, &tx_headwb_size);
+	ret |= rte_kvargs_process_opt(kvlist, TXGBE_DEVARG_RX_DESC_MERGE,
+				      rte_kvargs_handle_bool, &rx_desc_merge);
+	ret |= rte_kvargs_process(kvlist, TXGBE_DEVARG_BP_CAPA,
+				  rte_kvargs_handle_u16, &bp_capa);
+
 	rte_kvargs_free(kvlist);
 
+	if (ret != 0)
+		return -EINVAL;
+
 null:
 	hw->devarg.auto_neg = auto_neg;
 	hw->devarg.poll = poll;
@@ -626,6 +609,8 @@ txgbe_parse_devargs(struct rte_eth_dev *dev)
 
 	fdir_conf->pballoc = pballoc;
 	fdir_conf->drop_queue = drop_queue;
+
+	return 0;
 }
 
 static void
@@ -734,7 +719,9 @@ eth_txgbe_dev_init(struct rte_eth_dev *eth_dev, void *init_params __rte_unused)
 	}
 
 	/* Parsing the devargs requires a known MAC type. */
-	txgbe_parse_devargs(eth_dev);
+	err = txgbe_parse_devargs(eth_dev);
+	if (err != 0)
+		return err;
 
 	if (hw->mac.type == txgbe_mac_aml)
 		txgbe_override_mac_ops(hw);
-- 
2.53.0

