Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505CB606A334
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bgr4YtWm
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 404B740243;
	Wed, 23 Dec 2026 17:36:57 +0100 (CET)
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com
 [IPv6:2607:f8b0:4864:20::52f])
 by mails.dpdk.org (Postfix) with ESMTPS id 193A64023B
 for <dev@dpdk.org>; Wed, 23 Dec 2026 17:36:56 +0100 (CET)
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso806879a12.3
 for <dev@dpdk.org>; Wed, 23 Dec 2026 08:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798043814; x=1798648614; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=41xCQnyowAPukZd6NoU2+XKBqhtQPJ0WWhRLR+ot5VI=;
 b=Bgr4YtWmKkG08aNMCiIN9O3ORwVFqbI8IvQLP4HDm53gW1qjsXBWzQpQLKE2Emq0F6
 kouVVtCBSqn0Cf6RAReqC4y93qR1YunFmRfkGndlkjOpaBXnOq7FSqcFyYETIp634fis
 2coILLcl+AacUu96UsRjyemFQr19xB+D/LpzjUtCIfepdZeyoYU6OqqTZoIXzK1L/nlH
 1fDP0xkvokymH2wl6IcOAE7JrUypQUpOyxLZD2T99yn3EzUZQE0scf0IsmUX6t04tymP
 d7vsIX6+rhgwQSWuqj8gzUyzhERpU71SAekm0gm2gCm6AxbTxRKabhLk5gFvmlgAc55F
 LkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043814; x=1798648614;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=41xCQnyowAPukZd6NoU2+XKBqhtQPJ0WWhRLR+ot5VI=;
 b=LsoHR4GMjIPKVljbUYOjKmK5Kf9VdlnAscudoECZ3kzKBnv7LCs6g9U+BJOwJBzwFK
 HetEX8SorohGOYvFaKBmiHsCk49VJiLzW7L5mts6upWDKgYCIUXj4YxrySIjO7fzOr4D
 RmEojubldX3kXVUu1M961lAXnMoiIKLPS3I5SFdaLvskHPREoNZPyBxextAtqNLQ8PpI
 XjS2Me5K8jZLw/izXgi9sOO+Nv1tJEi/WZt9fLaxk6vLHGgZdcaoGez32NM5hXObx21Y
 yelkkO43M8fww4I3WIFjIkuW1ROgSBRka7LH9SEQ8uB3fkl1ZS21td6mGIpdBBCvAMEJ
 tMTg==
X-Gm-Message-State: AB4q+uFsOQ+4byh6TRkm02d06OPZa5lXYyMp/veK5UJH6EKjj5s3gL7Y
 Kq8DIOb/9zEgVvJrrlaojEIr0FwxSf5Z5lAfoQSOMn7lB79fSjYSETrr4i1/1eLN
X-Gm-Gg: AZFdTZcGLwRbbJ57jZMEDhjhvuVHj3Jj5F9i4K1HYX/XvEaiSSIqX/+KceshXS9P/vV
 Flvu95R8GYsbK/2uu5LZGEgMzrh5AwH6m3DBYwpmnSoaEL4gTH1Kg/SysalGbCEm9tPSXvmwQmz
 kxGiJX2gK6ia2SJfc9vRIUYMIiDD0q6V19o5ZeluTkbQn08JLwAWx4vJzXc4tZtOwxSRDiYPAu7
 /TFM26Oe36Xqj4yiCfeBH+Twur4LdVzwK8gHwVT1zi2DdKtZOIEmNe/+2MuffM7SYO+HFYEdfao
 N+Q/qOOQNHiNVzD7gDX6+Lj3FqXg6jTWGxrzqIVzuyFv88fFOL7CxwPlWtHUcH3awyafaUvtHUY
 BYARvCgN3lXtf2ajfgxzyLeyPIp1d9aNMChV4uWj2GrBIyhTa2eBrZQHoRqGWZrDmv8Gl9F0Ue1
 4N9bJI18zKe2eBy884WBg4apjBOiKIyhXelggSBj0g+2WAs/sl8agGdbcOU0QZJtDa3hKFSgA1z
 ufuslzMrYLSauvMTLJvjzbnLtonMYQ3Y7jC2leSbPXh47Dlt5sweFCWbL9bEPbYt+AZpBTRqfcW
 zcsx+nADIYbj2pRFQ2T8arNoxwi57FAtkGnr8ZZcFn36q8OwcSymL9YdYCg=
X-Received: by 2002:a17:90b:4cc4:b0:3b3:b92a:aff9 with SMTP id
 98e67ed59e1d1-3bbbb8e29c7mr5885925a91.56.1798043814451; 
 Wed, 23 Dec 2026 08:36:54 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce457d9a571sm1687466a12.24.2026.12.23.08.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:36:54 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 Zhang Tengfei <zhtfdev@gmail.com>, stable@dpdk.org
Subject: [PATCH 1/2] net/txgbe: fix missing validation of FDIR device arguments
Date: Thu, 24 Dec 2026 00:36:35 +0800
Message-ID: <20261223163636.43118-2-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223163636.43118-1-zhtfdev@gmail.com>
References: <20261223163636.43118-1-zhtfdev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An invalid packet buffer allocation can cause an invalid shift when
sizing the FDIR hash table. A drop queue outside the range 0 to 127
can be truncated when stored or programmed into the device.

Check both arguments during parsing and log an error before using
the default for each invalid argument. Advertise the supported drop
queue range in the parameter string.

Fixes: 7e18be9beef2 ("net/txgbe: add device arguments for FDIR")
Cc: stable@dpdk.org
Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/txgbe/txgbe_ethdev.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/net/txgbe/txgbe_ethdev.c b/drivers/net/txgbe/txgbe_ethdev.c
index 81f685722e..950ffa4f30 100644
--- a/drivers/net/txgbe/txgbe_ethdev.c
+++ b/drivers/net/txgbe/txgbe_ethdev.c
@@ -476,6 +476,7 @@ txgbe_parse_devargs(struct rte_eth_dev *dev)
 	struct rte_devargs *devargs = pci_dev->device.devargs;
 	struct txgbe_hw *hw = TXGBE_DEV_HW(dev);
 	struct rte_kvargs *kvlist;
+	int ret;
 	u16 auto_neg = 1;
 	u16 poll = 0;
 	u16 present = 0;
@@ -486,8 +487,8 @@ txgbe_parse_devargs(struct rte_eth_dev *dev)
 	u16 ffe_pre2 = 0;
 	u16 ffe_post = 44;
 	/* FDIR args */
-	u16 pballoc = 0;
-	u16 drop_queue = 127;
+	u16 pballoc = RTE_ETH_FDIR_PBALLOC_64K;
+	u16 drop_queue = TXGBE_MAX_RX_QUEUE_NUM - 1;
 	/* New devargs for amberlite config */
 	u16 tx_headwb = 1;
 	u16 tx_headwb_size = 16;
@@ -537,10 +538,23 @@ txgbe_parse_devargs(struct rte_eth_dev *dev)
 			   &txgbe_handle_devarg, &ffe_pre2);
 	rte_kvargs_process(kvlist, TXGBE_DEVARG_FFE_POST,
 			   &txgbe_handle_devarg, &ffe_post);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_PBALLOC,
-			   &txgbe_handle_devarg, &pballoc);
-	rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_DROP_QUEUE,
-			   &txgbe_handle_devarg, &drop_queue);
+
+	ret = rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_PBALLOC,
+				 &txgbe_handle_devarg, &pballoc);
+	if (ret != 0 || pballoc > RTE_ETH_FDIR_PBALLOC_256K) {
+		pballoc = RTE_ETH_FDIR_PBALLOC_64K;
+		PMD_INIT_LOG(ERR, "Invalid devarg '%s', using %u",
+			     TXGBE_DEVARG_FDIR_PBALLOC, pballoc);
+	}
+
+	ret = rte_kvargs_process(kvlist, TXGBE_DEVARG_FDIR_DROP_QUEUE,
+				 &txgbe_handle_devarg, &drop_queue);
+	if (ret != 0 || drop_queue >= TXGBE_MAX_RX_QUEUE_NUM) {
+		drop_queue = TXGBE_MAX_RX_QUEUE_NUM - 1;
+		PMD_INIT_LOG(ERR, "Invalid devarg '%s', using %u",
+			     TXGBE_DEVARG_FDIR_DROP_QUEUE, drop_queue);
+	}
+
 	rte_kvargs_process(kvlist, TXGBE_DEVARG_TX_HEAD_WB,
 			   &txgbe_handle_devarg, &tx_headwb);
 	rte_kvargs_process(kvlist, TXGBE_DEVARG_TX_HEAD_WB_SIZE,
@@ -6608,7 +6622,7 @@ RTE_PMD_REGISTER_PARAM_STRING(net_txgbe,
 			      TXGBE_DEVARG_FFE_PRE2 "=<uint16>"
 			      TXGBE_DEVARG_FFE_POST "=<uint16>"
 			      TXGBE_DEVARG_FDIR_PBALLOC "=<0|1|2>"
-			      TXGBE_DEVARG_FDIR_DROP_QUEUE "=<uint8>"
+			      TXGBE_DEVARG_FDIR_DROP_QUEUE "=<0-127>"
 			      TXGBE_DEVARG_TX_HEAD_WB "=<0|1>"
 			      TXGBE_DEVARG_TX_HEAD_WB_SIZE "=<1|16>"
 			      TXGBE_DEVARG_RX_DESC_MERGE "=<0|1>"
-- 
2.53.0

