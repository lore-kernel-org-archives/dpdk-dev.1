Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4482606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZGnuMG+O
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DBFAF40E20;
	Sat,  5 Dec 2026 21:52:32 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 709994025A
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:30 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f045b921caso14183565ad.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503949;
 x=1797108749; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BWS05Ams2dqJFRORyDYJUKc8Lb1cPKK5w0a2FAfsTTk=;
 b=ZGnuMG+ON8ggwrS8rgYgui8FizoaJFmc5EYx1eqPqsm9s1K2yeLAFpwHOPgVEEskjQ
 mD0F79/XqHVLhYvm08RzVny8kP1gR50w3X9SGvcMLyGgGf7lJzXGkPviCpmqDOojxOfD
 eZ02zvFrE/ez0YiSVbQ4QLLOVH6PZ2GdsRlVRqZqr+TfbQRMSsrEHibgmkmGVqybLspq
 Gue3Bb7IPD+a09b2Bxvu9Z6u5as8A/EYQf491WkPOZb7KG6zPM6UxFGy5LdhkZgprlGc
 vW0QSFzgP06xYZ1+RXDpUE8zB2IiAOrIFCMc2nXNgeUA1LQRtQg5yw4ehs/cIF/hxEdW
 s37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503949; x=1797108749;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BWS05Ams2dqJFRORyDYJUKc8Lb1cPKK5w0a2FAfsTTk=;
 b=eajhaZE3VqukFO7CoKeqGm+JzSAZ6HcrXmxwvB3/mpokInB+Q5YXyQSx09gutiWTmJ
 s31b8CDqAnMWNkWDlujy/Whvq06C7kBi2JavznB+7HeBLKZE7m0J0dLHz3s6UqoCI1yj
 FbQZe7qNm7wovGe64LB2Ya+ZO3fGLLJiRucKoSep2RWXmb9dHX82LmXynIeOZL8I68cJ
 LIyCD7LOF1ycS/iKPSNuw8HvK1J9oH7KeD87BPV7EHxvhV9MGt5wxuOFkFr+iVeFnAOt
 moJ29uGGgVQBaQKeZ104CNbyKlFzu9OP5dPv/76y3nLWVTaNsLV2pxs7yXcvIDz+HLeY
 QJuA==
X-Gm-Message-State: AB4q+uGKgTN2MkwzqwglOH9rmPSnW66CSE8tT+5yIK0wlPqmNFO5Wafw
 KCFd0X4CCQ8xJSP2H2v8LMwvVkI3r+X2EQ6r4AJlwQqPT20H6pVKzjGpbUfetlr6P0fI+skZQ0N
 bxemqZ+w=
X-Gm-Gg: AZFdTZe/hhJfLXVX4IqYKFusMq1IfMe2P5Ghu40BP8uww6rBmAds4Nxw06BONL0McNh
 Ojmj7wLXGdN9gsZzLToR76XBrYa/NmWVyyP8fA4sj7yIriyOJex2Nz2YeBEEODMr8Lvl4VMw1Vd
 MKEoN32Lv5jTVh5R/ToQbCiNkoPK3bC06YOyPk9OQck6dAluNu9LDiXtURFhICpgbK0qr7M/FDI
 tVpXppkvQDX53ivZ5GzsVk0OA5Mm4otFqiNvvVZYescnrwFlw9DVk1AXi05BR5YhIq3r3BTb2DJ
 SDSD/L9nNmUD0TGtp9zTSSs70ULZP+jmJQezvct6+oBqwc4/dtP3/boGKwBkoudAflhjuO6wJZR
 euK+LrYEyga/xmj8X89E0E2KI0b+/mcIHX4fE/RMgeW3y5oFlcsu99ZO/fUW92p4KPRowtC6bYg
 u21xS1PPA3nPh2iTBEpXJb9HKy424IScYplW9nTqPFywrXwDiNfVS4TLvSw6nwL+3I1Q6e9Ptdp
 CagMGO47NO4kZjHaE+MzjcqXwIMSHB7KJswxdP0p3CmE6nN6TBnoURuQSCBr7cJKX806RYerLHv
 OIx38kuzcfUqjVCWrKNZIug5OZnAaC58T4hYyPJSF1uhAObtVPb7X/S0nbX499wmHYQB
X-Received: by 2002:a17:90a:da8e:b0:3b5:834a:e1d6 with SMTP id
 98e67ed59e1d1-3b5e06c01c8mr5738311a91.63.1796503948853; 
 Sat, 05 Dec 2026 12:52:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>, Yuanhan Liu <yliu@fridaylinux.org>
Subject: [PATCH v5 03/68] net/vhost: fix devargs parsing into wrong width
Date: Sat,  5 Dec 2026 12:49:34 -0800
Message-ID: <20261205205221.1131118-4-stephen@networkplumber.org>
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

open_int() stores through a uint16_t pointer, but seven of its eight
callers pass the address of an int. Only two bytes of a four byte
object are written. It happens to work on little endian because each
caller initializes its variable to zero first, but it is still a store
of the wrong width, and on big endian it would set the high half.

Give those seven locals the uint16_t width that the handler actually
writes. They are only ever tested against 0 and 1.

Fixes: 39cac2adcad0 ("net/vhost: add client option")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/vhost/rte_eth_vhost.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/vhost/rte_eth_vhost.c b/drivers/net/vhost/rte_eth_vhost.c
index 41b77d8533..e4e90e7a5c 100644
--- a/drivers/net/vhost/rte_eth_vhost.c
+++ b/drivers/net/vhost/rte_eth_vhost.c
@@ -1668,13 +1668,13 @@ rte_pmd_vhost_probe(struct rte_vdev_device *dev)
 	uint16_t queues;
 	uint64_t flags = RTE_VHOST_USER_NET_STATS_ENABLE;
 	uint64_t disable_flags = 0;
-	int client_mode = 0;
-	int iommu_support = 0;
-	int postcopy_support = 0;
-	int tso = 0;
-	int linear_buf = 0;
-	int ext_buf = 0;
-	int legacy_ol_flags = 0;
+	uint16_t client_mode = 0;
+	uint16_t iommu_support = 0;
+	uint16_t postcopy_support = 0;
+	uint16_t tso = 0;
+	uint16_t linear_buf = 0;
+	uint16_t ext_buf = 0;
+	uint16_t legacy_ol_flags = 0;
 	struct rte_eth_dev *eth_dev;
 	const char *name = rte_vdev_device_name(dev);
 
-- 
2.53.0

