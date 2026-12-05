Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29235606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Beex+wku
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9C3F640C35;
	Sat,  5 Dec 2026 07:25:57 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id BD992400D6
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:25:55 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f01f296937so12713805ad.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451954;
 x=1797056754; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=Beex+wku+aQ5c81Itjs6qorlSacDj4KZFUaUXtvuauL4v/GkjXIT027alF/9jxG+yt
 7w4b5lFHis9mhPj6B1l+I7e4H3DeokUaETw34hArhzhZa/cw/8fRxDySnruk01ENobVu
 XVetT6Wq8dywQ+0tp2elLpqwllGEsj3xTweJphB8jXxfPZEgN1JB9xvX3CuAVZGjje7j
 UnwdGbf1M3wlMLcp73qnNclc83dLmoxCATijC5ffa03GMFPPIoL1536rJS0D8ubH6GER
 L5J7AGJG7LzivweFicK8HzRBcSjiJlM0o+hvavKbXDagpl/x04WCMOsiQJBC+33SqxEN
 775Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451954; x=1797056754;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=AF+ilCY+ShGKaqNOScoymwLp8o0uCbS4TjejTTKFEdwHDwJYPpbd0gNerEZjyvbW/h
 Rbxngpf4KYAA2izKBalm6TxI/WjFAnT9F0XKv9KTEjjDgoMl4ZmT+HqAZ2bZ7dJU7zh7
 km3heXVyBGNDrFQA7p7Np6nO1IFEAuF0kUocpq+/lAaqedXHumWhPt55r3wpka/YWNir
 A6Y5MWE14aXt6nWJr3rtjkBvCDaGEAtzvrv4FrZ2PTm7HW/W6n+JSD2UZY5vh6McpLbQ
 0Lj0GK/KfroFJrcTmdksVpNWB+RrIj1Y8yhAyQZc1ZBGz88+9wYNk4VzFXXGCMdfj3Nq
 XVAw==
X-Gm-Message-State: AB4q+uESeW2aGdvSpbSNVzXj8YKKFf4HKemjlz817fTI/iNaZA7QCDzN
 esewpOKTq0g3u+ov1SrOxeCh1nLDnqAlN/kn7mY8sSR2LRmdEFeh1IVNHmoo0mUSw0790z+45dc
 qalJY2po=
X-Gm-Gg: AZFdTZeN7A/FZPzDGS64zi2Ftrfy3uwK8TMgbJLzWittdXFucojH9LWIlot9+nGdl+Y
 NW9ptbICN18UiVVfCqPMvIFLOo8ce/01ermFo6z/vyXnGdqXsdV4FSKJ06YsxhRsDO/svyTaZ8a
 MRpKjYN1M1CrvqU2I5hyhCQz9f/2vjeKvsHnWEbbOnJHXg5B8SppMFkEa5yKhHUDWeboZouD8pX
 aeWHDIBlnH5skHbmM/C7NoELgbWl3jckqV0QluhN0J4fW+++jVP0jwSFaAIPJc0LiZFUAHCKezY
 RLHdGTV6uObXZeIppUarAWflQTROsETMZJF4/B/r/xYSHs+a1Yq9RrpUOtROwqF42d953YYYh2d
 dEnJ6KYV5TPJreAAwNDwXQdzlJfQr2XbGHxoTzu6byEL/oymsbkqkNaMHL1JblX0qef0RslWjKh
 AnAZ7WYSVHPBM15jjQSATKpPPPEp/pC2Dro5JYFqE9iXnI9dY7VuiPYQMpmPIFXONsrRRQYJcFr
 eMhAaMZqa1QK7cheNa6CrNiXmxTBUsAviNijUkMOu/f1hPCW76MNrMhT70RONPBwP9jV41Zydoz
 bVhl4BDn1XBPifaZEa360S4HzoSrH0lUM4qPFhtlXYj+WMnFaNJLpBqnAiBdfpqAFz8H
X-Received: by 2002:a17:90a:e7ca:b0:3b5:c67f:1ab3 with SMTP id
 98e67ed59e1d1-3b5e0648c9cmr3735164a91.12.1796451954244; 
 Fri, 04 Dec 2026 22:25:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.25.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:25:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Wei Dai <wei.dai@picocom.com>
Subject: [PATCH v4 01/68] net/i40e: propagate VF queue number parse errors
Date: Fri,  4 Dec 2026 22:19:38 -0800
Message-ID: <20261205062551.19553-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

