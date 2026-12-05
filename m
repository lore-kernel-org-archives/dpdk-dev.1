Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3632A606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=owv7RTS8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A747242D0B;
	Sat,  5 Dec 2026 21:53:11 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 8A0E1427D7
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:09 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so1728650a91.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503988;
 x=1797108788; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YicNK3MoI3mP+R1PzQd8xanfxTPXHk7MLVZtoQo4uZo=;
 b=owv7RTS8KfLa2v9NTNDtRoIxDA4SQmjHUXmYaHUCLEgJ1KGCsmfbVvBIMjXfXsQGrb
 Uhwi83lO6R2GDY8CePTKLQJv78u9WrCYyb0HKOJ0jkvMc7Z3hjy1yNkzvc9NwZ7q5Qad
 g3dJ6RR5dTaKzFoetNP/zyTMZbFsBFN9Au/KJNFOdACPgCj2hzFQbU2kRPuVfsBecBI+
 uxuLzAmBLjRzvkM8MOUzM23bfv7XycmHaRvnQwE/JuwoNhWi//Ruw+LHRGXJrO6EfEsH
 RsD5nWRpwagq/pEtghQcYltnBKgl5D+yB/DG5dqmcQTlZv5HJERaM47PXK3nIy9nuqf1
 jUIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503988; x=1797108788;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YicNK3MoI3mP+R1PzQd8xanfxTPXHk7MLVZtoQo4uZo=;
 b=1aNjI+psQiF7A/4MgEm4BeISqGFdLLmO5DhRV9n3QVeFpaqwqajFg3RU/j1eFqgiAP
 TvO7G2o1Vz/HTVnmkmLzcch8Zg6F/U/fkRKaxdxhlpJLtXjHY6nJWBqNKH59g34aLgTn
 GwH3B8B19SWEaz2/esVRgvaba4q4U6W3gjb2tbfwGNE8Ko+I7701uMNvYgeDRHp9HriX
 t+8cv/sGTedFNhG2FjhJLHVubLIrg5ve6j1YDkbMzfubTXWayzx4O1A09ArV3BZXRaTV
 019WMX6WLxNNDBdAqxVY+6btGt/gCqhKpcuNt6QrdA+NtwdeIcsDSQ8NN5b4xzyqiM5x
 EA2g==
X-Gm-Message-State: AB4q+uHumzgCwQPcK45GNdtulf05YCCmg+A7PBCTUWFgN5WlLhpb86UT
 A7McsvZrFa8+3UOxLcKyOSCIm/A5zurJ2fkqDSh8pIRhQdSKaBXO6kHrMiKYcJkoWAvLS41cJju
 VuFirWZE=
X-Gm-Gg: AZFdTZf9limT8DDCsPynQ8b4uAHYNZk2bJC/NVZtKALLb7HZq197Z3N7LWZUsTtiuRL
 VtT6JVgnYdANJSRxkwlUzo6LP5TC/XdKDMJlc1EaClZ/j3lHlZZy6pe5u68tBp4gC+CP7cSOhi1
 cTUH+wxyKRNCmkkM8NAuUja5JvHhZqqB1Mj3mplmeubzUAVaMnoAgQiMJE92EM6hAmyHe66pzsN
 rU2bzw34DBwyOaLWfj3IztxhBisLdOSLTbvE1tY4mfYbVsFcR+sQdgXLKOrJABVnrgN3Hk3/H0k
 q9qMmQWfkyG2CcjMJ4j8DyS1HB3ntpgHayB5BHD9WQ1tA8heJNLAxuRPrrY+kaFNzeFS7duRMR4
 L5FTTdRFmyIHRhjZCTY8z5pCr3zO5qayxBehS44ZXai0rhoCQxBAi2VGbYsTlJ5XIvZwyrCuopw
 N58+9PYBP7QSuv2FTVXJly7T0OTnxDZ0lLFDtdbl2A9yNUTdBsxuqZOlwuXbtwho+sZxKVPEZsH
 PbnXceMEJmcYf4UsbzYa5aVefrJvduM/QCxc0ssBJazyb/o1Uep0IoAxg8bHetWTBKQvBzoSQQS
 O6SjnDIqszAHIDuTpRi0wfLOiCiyXLb8K0sC8+/Vix5SGJa5zrI4DOXQDOf2UV4Mm1GU
X-Received: by 2002:a17:90b:5550:b0:3a4:b509:88bd with SMTP id
 98e67ed59e1d1-3b5e0549161mr3863952a91.2.1796503988003; 
 Sat, 05 Dec 2026 12:53:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Subject: [PATCH v5 37/68] net/txgbe: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:08 -0800
Message-ID: <20261205205221.1131118-38-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

