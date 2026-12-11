Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AE1606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X1tocfEw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 819F5427E5;
	Fri, 11 Dec 2026 19:48:36 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id D3CE640DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:34 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e0efd1bd5aso542146b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014913;
 x=1797619713; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=X1tocfEwuF6R6OfQje8TawnyTpVgDWSTNVvrufKmw/PkwLwR5QO5K2VpxhSQIZ5BuV
 M5EIolpxJqk0INdoCGS+6/1L3/EriyanqJmoxCDAeZCPsjHQrx6Uw3dznisL8kbkju8O
 XN/8jW9jHyTLmr6MKsiuCTlT22eAuy32Be8uclD6QFr++y4yLYVmKSf+u3BU7uaP6A0z
 0Hx9ftgpeWNsyd0yujf5sHQ4tg1hcBIXAr+nm2BPVRxx2cveGljifi7sjJXCe76f44Pq
 PTpPPMQJX27k7STiLoPA+voSDMmodWpZYGW0dLNy4Jg5yNTsWye4Qe0dwiKF2t7nwhl6
 Jz0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014913; x=1797619713;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=1eU4zqO5yFqI4LkbHcSDI3meYmmR2x5CnBF3luFwQHk9E/EhV38+JhXCgdxBs/5hRY
 qhVrv/PeiaoNBgJNXAsoOiNy+SonL8qkQj+aTdlLf+3KcAfqI/KMbxgZHp4ofhJiVNdj
 VGf2tHH6jhgnLC1qIW4vlweKtMPrvL16zalfreP3nXqLq1uODzYMfZ4qWFGROQqv0IvL
 66Rr1gr01vnwBIsSWfRO/HMFGeSwqZnimQh/C9yseUcCjXFAOF4IH5FJWVliVl0dM9SY
 SFhiy7PFzbb1sm8byXNpaHbeibo/ebiZlvpl3IGjhvAeFqQyAKhBwn9wjt0ZYCJFauMZ
 Q/zQ==
X-Gm-Message-State: AB4q+uFYvvx1lo3yf5lftRXRiLmqb5X/spJxTDtCeGBa7shvsye2NiC2
 ajtcLCyH3jUn19kJEZ6waIUUXco2P7vgo8pkAPKex+hWp8nFl1IZH0r4OOT5JMP89naYiYROnPd
 QuJN3WXw=
X-Gm-Gg: AZFdTZdr72ZeurgHhrXsDLLpNAJkfn4f/MEdyZ/n7E/IKLsUqu7gS7kj08gQhjNs3Df
 bwl4J4u+k70Ih85ywyZqy2jnRLVE/ui9IAEHByxo3wMLrogwGfGr1l5FMQyfj+CeYlV58EnH7bK
 MjCt0W560ChjTAPwVvch/9AvVbluxMTz714D8WUJ8lW1ruVRPxnyaaemYOeCCkUqw1IhgvH5ktO
 lQRfwF3OGypdpAjiewX45Ak0H+cEL4tKwgoyLdn/v/1wTEw3MfItn3bpqaUh0mFrzurFJVFtshP
 ieiYh6hdrNlUVtrQTsn+ADMdO2l+TweWj9W7fA0L+BdQHfD4B//JPGqy+Vbc1vyB2n3wd8gk0E1
 FCTTix44PWY6LwgC7FLdlsLKGHIlxs51hcan+8dn0nUSnfRUsepkYai6noPp2VHTrGkDiprNxuP
 BXS+dfDAZXh+aJnEv3Ra/cueNb1K5JB8KNi3uBYdON4nBU4KjFE0kELZFaybexiR7ovqQepjydN
 E+Y5pOqoMuKM4hQCN/gwV6Fvf6YUyUgP+QG7dILq0NPl7wFgd4z0Ik+9vu0GtznFuTyJzyYtD2Q
 D20ZaQdHb9MNOUtPVaqtvGh9JF5nYqtcvoAr7ST2KSiOLiyT8CV0gAdTFVbXqnc22zgoSQ==
X-Received: by 2002:a05:6a00:2d99:b0:8e3:f480:f438 with SMTP id
 d2e1a72fcca58-8e7c4699b6bmr2961032b3a.6.1797014913276; 
 Fri, 11 Dec 2026 10:48:33 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:32 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Wei Dai <wei.dai@picocom.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v7 01/69] net/i40e: propagate VF queue number parse errors
Date: Fri, 11 Dec 2026 10:45:16 -0800
Message-ID: <20261211184829.1063545-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

