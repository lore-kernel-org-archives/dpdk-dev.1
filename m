Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22743606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TVKOejpG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5657C40B8D;
	Wed,  9 Dec 2026 00:03:55 +0100 (CET)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 753434026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:03:53 +0100 (CET)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f020d0169eso2173915ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771032;
 x=1797375832; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=TVKOejpG+25nkypzr82O81Xnfd3ceMnobHtmm3hqLMgFUmKTGbAWxBT/DD8tABumB4
 FqwNrjXM7B6ndfa87DCjMqKnTx6UxDumvhiJXiO1xEcteyPV460f47svuJeBUl9vT8SA
 G+/zEpGl7cKp0LykzLmrjoUbi/fTrblR43UEhACx1yxLn+Ykprn0wZFwI1TR39GsOSzl
 Oax9nHlCngLI2bNvNHDFn2VHEz50rn68Rwk2wXn/9ldJkhfU4VwDd5RgtE+VmEWNKVmN
 cvfEKEXyM0FdShCIlJqREFP3YYouVY34Git5l9yq8pW5Y4iVUz+POXu+Oc128F7LA0ZH
 c9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771032; x=1797375832;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DPM6N75++6ASaUfMAkVhMY+nvYdkZ/hMM0iTG1OwYtk=;
 b=b6jpwM30HtMlU4b/IrBqG8Keb+zO2Qvnm8Z10ISKu9vJDeT/amDYUa2VpTYNgsFaqx
 GnIVIEdvUYI8aBv99N7X0ssTNuICwjvJnPO9SLia0wc+t5wAu/6GrGxf+CyPMJO3pjC9
 uE8atNVGKJyw2Xv1EfahKVS7unMft/vjCsRHMsm/6+6I7v86epGv1l2ZXgc/bUpkfcNZ
 qX0NZOAWeSAZiculFsfGSjL0SgGsdD1CJ42LP347wICgCkGHajpbP5twizGud/FtVSam
 jsPzSwwQBit3hplh/4pmSrqC79aBBWdiZzU0k2bE81mEREGy/zqv2lU3yv7USGI8twO6
 J4uQ==
X-Gm-Message-State: AB4q+uEbkJ0TSaXQBj99VMskHPSASBI9CQDid0IxhTE8Un1gz0ISl/wN
 zqFRrnpS0npwN7mJY5iN2ZHmIIYGWci2EyVwxHKW4E6cfZqfwSz0QC23eN+Vbs8DVsZsLiTRxxa
 g65tz+V0=
X-Gm-Gg: AZFdTZfk8nA3GJ3FZvo30Ny4gJyqCzSve3jPDKNnPwlNe0JZei8TbJyGQfh9p7l1UYi
 Oc+aTHcBJMO0UYDtJjP+rZ7tsTl30thMy2jfwqRz2X9Yo43QU9O/xG3403EtOrLSlxcYTH5mGAt
 +D7I3kzZsvgxU23gKkOBrDgeVd5QP4goLcJYEq8tcpi9YyXU7XYt3hCK00xb3XDypWyfotGfePE
 i9eP8Xj0Oo4dADrmlEfxqGIn1jQFiCBwW003tFS3d0WXCJlXjXIOx8UfUGIvzyr01ybKOBriw5n
 hlk/phzFXPctHPmxBf+otXurtebqLy6XsiIy6cxEWDyL0HT3nK/0idUtl6Q7kHjdhWcI5RRMuZZ
 YdavM/yfldxfYxHjR+EyGqXncfaZD9KXQEKnOfHPOxrmmO+rzuOFGu1Xghd+ugTH9Sq+d74AYag
 DcoGGcxxBSMRCtMHD+3Ol1N7udkrn7qO0YHB63rM1x/jyF+s0CgV88qlXSSSaYQePkHK8h/uUsu
 i/QUa17vsJgkKk7vu/nvpsl2rbzwGbOhbK5qeUEY4KMNdLYR1PANpsWD0LPvsqOTmsNZ2VWmy+B
 9Snxnn2h4NOTlFFPrFK8CCOHR5ugr1MczsObzJ/frax69aWysL1Gcg+hoQUyRqCz46Z7
X-Received: by 2002:a17:902:ce86:b0:2ed:c9bf:9570 with SMTP id
 d9443c01a7336-2f42c43a35cmr8583995ad.26.1796771031832; 
 Tue, 08 Dec 2026 15:03:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:03:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Wei Dai <wei.dai@picocom.com>
Subject: [PATCH v6 01/68] net/i40e: propagate VF queue number parse errors
Date: Tue,  8 Dec 2026 15:01:45 -0800
Message-ID: <20261208230338.1352062-2-stephen@networkplumber.org>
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

