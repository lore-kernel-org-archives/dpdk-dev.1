Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C68606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FRTWCfY9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1B04840DD1;
	Sat,  5 Dec 2026 21:52:29 +0100 (CET)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by mails.dpdk.org (Postfix) with ESMTPS id 4F16740BA3
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:27 +0100 (CET)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso1352048a91.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503946;
 x=1797108746; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=FRTWCfY9m+qDarc0shi/U84Ne+E38u6DVgJjDqONhsAybVL+PSLaXyLcIV9linws4O
 BdYxBfUvnxa2/FWQ1QECEJ69a8mYZwTwKJHruhe0gpfFDZe9EKakFzSWn75rIQiBKPlC
 J6ozq2wMzRNBzwCq4kT5Gy5p8TfHkYhaDzQwTGjgkUO47o49uZHRCrNZhyaLvOfFvnsP
 /wiHz5srGqZZQdyS+b+J+MfoeOgJmeMlYyX+7UpIFfw4MsRK3Kl/TiIeOkJ7eXSYi1kj
 mOg6iBZtX+uCi/5y5MOkbniS6rha8TuiLmSimsgh498nAfr3vUkHg+F71NUhOG8lWK8X
 fC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503946; x=1797108746;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=rwfbw+r5gCYf5PrN1/eBFuKM1I/bksnXX3Sc3nG9sZYBePX2U1B5PSS/rgn7Q0EJgB
 sCvlxs0z+1svOLSVRXek4VRTfdp6BrnPRunp0LlY/TfvWpRAiIGeyHpheGyqGUE0xZuW
 SlPp1H0mNFBIhnuiFTdlsplPY8dNbKwuqrrbmkwfMSGrurERmmZhzQ//N568P+SYyVnI
 LI0WP8kjY2cp/S2/FVbgjMN4994Ft8qjJnxKTg7lKZdrpjFQ4Lgq+ENRkK5Zq3YoIjZy
 x2+F/0F+TovngL2nCmcLRUDLdWyKcSyvQaD/6z9FaIk9/5P2CCZAbU/M3R488FTbnkpA
 INaQ==
X-Gm-Message-State: AB4q+uEN1ca3B6S2g40kRzDkMEW37VTmcL3mTaR3EIYpiKfTpNZzfHrA
 DmuWztO9iBzMIw042MUju3kNA76R4ndDeSKExHSB1vUyQrAYzBvWfcPZcUaaaUosLdbGH1TER6o
 VPjMIdtw=
X-Gm-Gg: AZFdTZd2MQzPw0Idi17USTyj34djDLHRssjo1vdnbHm02pkI0B42Vw+nADkbys8QsSb
 ZcMGoMfbhJFjxBIejN/Z+R18iXQb092U/wlvlb3YibQtWc0K+qw27s7ZCGv9AmjPB50ReeWRo6a
 6ZDz1PMnpPBbMK9SMhtcCZlORMz1nslWXZSh33g8VWGKhGkMVriFtCLLr4Y3/5fkK0+lNTQioK1
 4bgGgi2Mb6igj9cobkP9G/hSv8dwd9+OO608yiWoKG8JhF8clIpbFy5De3dsSISEhGurTKfpLnb
 AplRRTvEx8hKoXbAYHyyGTD+UC6/V9vAlxy2rwLl2F8ydjmGtym1vgPwzeHuLczZVJ/gyQU7xF4
 x3DY01ZyS0RiqHtk95++J05M0mMK0xe6XIVYwkBNpF6SXPPNRQXbHoG7sPAzO83F7SVSPrODsFj
 AtTpRcnWbmuxyNdjyOE7WJRvNecPs3kjZrF4PRJImipp7gWPzcSX4ziDWJ27JKGPebgiABoLhnB
 jsa/3MhGPuTMjVJrcNKVdgAqFc8UFWLDFRRBz2Gx97pmpNUDRxiKLYgC0uboprFdSIoTIGhlS3J
 hg70daxVbd1VA2y2Nk6zAF9OQO45fA+5SFaYPqVrZlnCEoih6c394BjRM+sQkjSdriZF
X-Received: by 2002:a17:90b:580c:b0:3b3:adea:4b04 with SMTP id
 98e67ed59e1d1-3b5e067ebe3mr4606338a91.36.1796503945705; 
 Sat, 05 Dec 2026 12:52:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Wei Dai <wei.dai@picocom.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v5 01/68] net/i40e: propagate VF queue number parse errors
Date: Sat,  5 Dec 2026 12:49:32 -0800
Message-ID: <20261205205221.1131118-2-stephen@networkplumber.org>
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

i40e_pf_config_vf_rxq_number() discarded the rte_kvargs_process() return
value and unconditionally returned success, and its own return value was
then discarded by i40e_pf_parameter_init(). A malformed or out of range
queue-num-per-vf value was therefore silently ignored, leaving the
default in place with no indication to the user.

Every other rte_kvargs_process() call site in this driver already checks
its return value. Do the same here, so that a bad value fails probe
rather than being masked.

rte_kvargs_process() stops at the first failing pair, which preserves
the "first invalid or last valid one is used" behaviour already
documented in the warning above the call.

Fixes: ee653bd80044 ("net/i40e: determine number of queues per VF at run time")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/i40e/i40e_ethdev.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/intel/i40e/i40e_ethdev.c b/drivers/net/intel/i40e/i40e_ethdev.c
index 498c5c7ec4..73627e0739 100644
--- a/drivers/net/intel/i40e/i40e_ethdev.c
+++ b/drivers/net/intel/i40e/i40e_ethdev.c
@@ -4611,6 +4611,7 @@ static int i40e_pf_config_vf_rxq_number(struct rte_eth_dev *dev)
 	struct i40e_pf *pf = I40E_DEV_PRIVATE_TO_PF(dev->data->dev_private);
 	struct rte_kvargs *kvlist;
 	int kvargs_count;
+	int ret;
 
 	/* set default queue number per VF as 4 */
 	pf->vf_nb_qp_max = RTE_LIBRTE_I40E_QUEUE_NUM_PER_VF;
@@ -4633,12 +4634,12 @@ static int i40e_pf_config_vf_rxq_number(struct rte_eth_dev *dev)
 			    "the first invalid or last valid one is used !",
 			    ETH_I40E_QUEUE_NUM_PER_VF_ARG);
 
-	rte_kvargs_process(kvlist, ETH_I40E_QUEUE_NUM_PER_VF_ARG,
-			   i40e_pf_parse_vf_queue_number_handler, pf);
+	ret = rte_kvargs_process(kvlist, ETH_I40E_QUEUE_NUM_PER_VF_ARG,
+				 i40e_pf_parse_vf_queue_number_handler, pf);
 
 	rte_kvargs_free(kvlist);
 
-	return 0;
+	return ret;
 }
 
 static int
@@ -4648,13 +4649,16 @@ i40e_pf_parameter_init(struct rte_eth_dev *dev)
 	struct i40e_hw *hw = I40E_PF_TO_HW(pf);
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
 	uint16_t qp_count = 0, vsi_count = 0;
+	int ret;
 
 	if (pci_dev->max_vfs && !hw->func_caps.sr_iov_1_1) {
 		PMD_INIT_LOG(ERR, "HW configuration doesn't support SRIOV");
 		return -EINVAL;
 	}
 
-	i40e_pf_config_vf_rxq_number(dev);
+	ret = i40e_pf_config_vf_rxq_number(dev);
+	if (ret != 0)
+		return ret;
 
 	/* Add the parameter init for LFC */
 	pf->fc_conf.pause_time = I40E_DEFAULT_PAUSE_TIME;
-- 
2.53.0

