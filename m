Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3FD606A334
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I0fCqHnH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5424842E9A;
	Wed,  9 Dec 2026 00:04:57 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id B0E9742E99
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:54 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f02ee04378so2908675ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771093;
 x=1797375893; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=I0fCqHnHeVqKex4I1odT/MzJrgj7lltJB6eVYaehNje4cSjqO1OihXv6WeLLqa2hqq
 6s6l/G+Kdp8qg5i15ExO7UMWRtlwPeO7FCRYSsqCzvB4eLeajuIaIZ1xQnAy2ggQSaAu
 T0Ku5zrcV5/DpJgooU5rwNsHcXzTl3dec2+SzlollTmA5vur+DaZCugEZkJxdRvH8aoz
 7y6EImHkN6lpa05I/zPpovkNtF2isTgT3M6XU7pEeiE3eYTmr1Kc+jkMTD28HVRNHfFx
 +YnAea/ef2RHRDRjJ5t6/XPGA0W8c+DOuHAkhdhIwhK2KbdjNOorwe9jv7sYu8/TQDbD
 WH+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771093; x=1797375893;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=uln7Yw+KaosviljEvRzz08D1g96Hrm/e5dzgcL7zlyQ0qOq/9Wx6ji4OwUTYY+/WV6
 lyECPte3lB9UWWfnO88icF6cRw7bUFzIcDOIdnOskPUGw9Bx73jOnn7Bj1HLLMdiq5wM
 TO89fGlkFPlhIwjxoCJ4IHChoV8v5wp7SXEKCVyEu4WJ+LyImXzJGG3cN46etPHfLI3Q
 Pk8UTybTCBXqWf0A5PMA3bFg3axFxIKCkECOJRt8RFqD/nOXNevPcn/NverwkdO9Cc+W
 lMFpjhM56o/JnS9I6TP4nWwM4Bd/bbnZwGkqQ2TbXhqbIDMI3zUeqRF3YFfof5uKYWEB
 eI7A==
X-Gm-Message-State: AB4q+uHZg0oKGIdsBJYd1DrzZPjxFKZhjVQtkiveLp0FPko0hpO0wNWP
 WVEbog3eb5O48Cgor3sot/ZgGPUHRXKb/rcadfdAtasd5LZz8dIKs2tX9wgXN5G4P6TnzB70L46
 xYplE+xI=
X-Gm-Gg: AZFdTZcwaIAAGoR+kO39/JD7AcmqUJ65JZMco7zgJyK1JN8fykIgCJusjlILhnEeili
 hUoU+KMHqpNsZjB1B997aONGo7jjrnHHldlVR+pH2fe78OmICeRokD2TrrhqA6HzfitbwUcY2NR
 CfPCZWPQ2tqrYL/T/JGRgymFmZHHTnJFfH0NBT6i2sLXpiPKeB1zBUcbChkALAdMYZBdYqwroal
 1kHTxmqB0H/nyIktxm38AAlVTgjN8p8OMD9cK88HrW0Ahoq7doqn668Q5uiA+BwJCAJJfkFP0Wf
 GHN7kUL34H9e6QbQRQRL+gTtsAlAgyXqy7ChZ6c8YUSZfLYy139v//A+81AgfJD7W2RQnJK7Q0b
 ierFLPlGJLe0e+Y94sLAklg7JapPnFt30t0ujtrzDrM1NvfS22j0Lc3RU/9Naue0WLzgZsIum+h
 H03lEKoDB/WbmEQPIkQSMJvRDXTLalq4cNgWlQYB1DxJrC9qSY2YlLoJzFgk2stDVrxsZL8yw/6
 fiLXJIOREf3uMRIlqRnNtDd1A3IhyVMNqQLKbCuYaqXUEfS21Kpr783NusnCNzps3iDDuPVvf9w
 8VZrEDF5Zvwgdzb3LiAJvSN624shl6JYjxNxKTvEjexM5Bbpw2Hcx9Z/a6rf83R1Yu1X
X-Received: by 2002:a17:903:46cd:b0:2f0:3e44:4761 with SMTP id
 d9443c01a7336-2f42c54d020mr7345655ad.54.1796771093197; 
 Tue, 08 Dec 2026 15:04:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:52 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Renyong Wan <wanry@yunsilicon.com>, Na Na <nana@yunsilicon.com>,
 Rong Qian <qianr@yunsilicon.com>, Xiaoxiong Zhang <zhangxx@yunsilicon.com>,
 Dongwei Xu <xudw@yunsilicon.com>
Subject: [PATCH v6 44/68] net/xsc: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:28 -0800
Message-ID: <20261208230338.1352062-45-stephen@networkplumber.org>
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

xsc_dev_args_parse() uses atoi() on each value, which cannot report an
error, so a malformed argument is silently taken as zero. For pph_mode
and nic_mode zero is a meaningful setting, so a typo quietly selects a
mode rather than being rejected.

Fold the three copies of the lookup into a helper that range checks the
value and leaves the default in place when it is rejected. The defaults
are now assigned up front so they also apply on error.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/xsc/xsc_dev.c | 50 +++++++++++++++++++++++++--------------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/drivers/net/xsc/xsc_dev.c b/drivers/net/xsc/xsc_dev.c
index 478f489516..78a0984295 100644
--- a/drivers/net/xsc/xsc_dev.c
+++ b/drivers/net/xsc/xsc_dev.c
@@ -199,34 +199,48 @@ xsc_dev_alloc_vfos_info(struct xsc_dev *xdev)
 	return 0;
 }
 
+/* Parse one optional numeric devarg, leaving the default in place if unset. */
+static void
+xsc_dev_arg_get(struct rte_kvargs *kvlist, const char *key, uint64_t max,
+		int *result)
+{
+	const char *value;
+	uint64_t val;
+
+	value = rte_kvargs_get(kvlist, key);
+	if (value == NULL)
+		return;
+
+	if (rte_kvargs_to_uint(value, 0, max, &val) < 0) {
+		PMD_DRV_LOG(ERR, "Invalid %s \"%s\", using default %d",
+			    key, value, *result);
+		return;
+	}
+
+	*result = val;
+}
+
 static void
 xsc_dev_args_parse(struct xsc_dev *xdev, struct rte_devargs *devargs)
 {
 	struct rte_kvargs *kvlist;
 	struct xsc_devargs *xdevargs = &xdev->devargs;
-	const char *tmp;
+
+	xdevargs->pph_mode = XSC_PPH_NONE;
+	xdevargs->nic_mode = XSC_NIC_MODE_LEGACY;
+	xdevargs->flow_mode = XSC_DEV_DEF_FLOW_MODE;
 
 	kvlist = rte_kvargs_parse(devargs->args, NULL);
 	if (kvlist == NULL)
 		return;
 
-	tmp = rte_kvargs_get(kvlist, XSC_PPH_MODE_ARG);
-	if (tmp != NULL)
-		xdevargs->pph_mode = atoi(tmp);
-	else
-		xdevargs->pph_mode = XSC_PPH_NONE;
-
-	tmp = rte_kvargs_get(kvlist, XSC_NIC_MODE_ARG);
-	if (tmp != NULL)
-		xdevargs->nic_mode = atoi(tmp);
-	else
-		xdevargs->nic_mode = XSC_NIC_MODE_LEGACY;
-
-	tmp = rte_kvargs_get(kvlist, XSC_FLOW_MODE_ARG);
-	if (tmp != NULL)
-		xdevargs->flow_mode = atoi(tmp);
-	else
-		xdevargs->flow_mode = XSC_DEV_DEF_FLOW_MODE;
+	xsc_dev_arg_get(kvlist, XSC_PPH_MODE_ARG,
+			XSC_RX_PPH | XSC_TX_PPH | XSC_VFREP_PPH | XSC_UPLINK_PPH,
+			&xdevargs->pph_mode);
+	xsc_dev_arg_get(kvlist, XSC_NIC_MODE_ARG, XSC_NIC_MODE_SOC,
+			&xdevargs->nic_mode);
+	xsc_dev_arg_get(kvlist, XSC_FLOW_MODE_ARG, INT_MAX,
+			&xdevargs->flow_mode);
 
 	rte_kvargs_free(kvlist);
 }
-- 
2.53.0

