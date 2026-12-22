Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FCF606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 21:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kiyrjUiV
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8D83040214;
	Tue, 22 Dec 2026 22:31:58 +0100 (CET)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by mails.dpdk.org (Postfix) with ESMTPS id 1585A401DB
 for <dev@dpdk.org>; Tue, 22 Dec 2026 22:31:55 +0100 (CET)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f5675d6bc8so11014815ad.1
 for <dev@dpdk.org>; Tue, 22 Dec 2026 13:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797975113;
 x=1798579913; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jsGawDOk4NAkAatjPq0HciNX/wpwWTz5KpAnZYqpknI=;
 b=kiyrjUiV/u7r0qp+h61wbXy56qW7Bk8FXnCj80DBzOrnK0ZfP/5VGZ5C68IR2OTlnn
 HMuu8L1QGSUd8xDlODp5Sxgr24HwR+4z099yz2bO+DbgPzGihKD/XKKKdBaITE267xUw
 yOF84ko7qrtBdKfalYtVHSaLuF0nBLS+zzBsWy1qKVzcsCtqBrbWIbXKlPMOAkUPMohe
 rNb59IJV4noQJSQlzBayT/ZCzhbZL7NrGtEbwfg+wOJQgMM5fnxGL1TCO0mLDu/PoKZv
 ohXmg+ulCGszm8fLlisDDBcyRxfvk9jMwCD+cYtcgaCS+zsFYoFdrF+X68qjA1gZQ1bC
 asqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797975113; x=1798579913;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jsGawDOk4NAkAatjPq0HciNX/wpwWTz5KpAnZYqpknI=;
 b=CocrWfJLELosHXAjc6tzXJSXZyPj2t3A3+a+mvAA6N5yptvpz1n3HZAjlH4ok+6ByS
 MQxiXFTyf4bQD/5P/reis3Qy+vA9BeKrpSHUp/VjnKDzxMLbeqzu4uNs+SE3QC58iSG3
 okYG6taN4YxvRzXcbDJSiON+bHZuDb/Z310ogIdfAh2SdklhqopXfAu6yyyJPRD++Khy
 LYTBwG0Ki0pVM8FPIFkGJBd15lRvJMZ1VbH1Bybm1kguLB+P3D5x5a91mY35NiUg1ArI
 966vbYp0xNp2rNp0zKrd1V5XTNpHvXAEIlBiAGu9rrLgObinV6fKA2DZu0hdzpVTwkGc
 CbWA==
X-Gm-Message-State: AB4q+uEYSEr0Cxc5NiLxUt0Lm8WVvpHx0cirg4GNRsW6VBv8GYr9qXBH
 fC3QZTCCUwe7iGZ81SrL45eldFN/G+pFptp8ywwLSIqDErJMFDAwzOGGWvS0+WiU/ZwQQ4tU4yJ
 JRoZ6bHg=
X-Gm-Gg: AZFdTZe+gZNhDwaACeAuJhS7tlDKVFY5LO55AIbx4aEi240deIQ/spulzZWFEwfqQkJ
 pPNYtGtrgWtI7AVIH0QzfnVigH7ToSj7IsuntZk/YT70sDC7ZanX4Ql7HeWtbqTkg3yLZwFlIfe
 xTobsH0vyVzy9QRIJ7yqbUqcX9V8MZ2ye73ChhqjarKj5QAenSYNojWfTolyK7C1zspEp2wxuSW
 Ma3bFVecxWP/KVZ163Az/BepXsa85spO3rOf6jMYrPOyRHmA+4LetLvDzcJ7/knAEyHzgI02PNM
 mCF7opkpCIKnOOIAVHv5NEY6s10g6PTfPWWzNvsO8XzvFp5VWS9jW/OniKwhZJbD5L1j0JwEZHA
 92nuuOQXcPxMJPOKbNHer4+0FTTzPtNz28HZGbAcRaXitspEBd9wKWeQg6g4v6BYC6t+pRhQE1f
 sKnSZEyjTH83uMqok5eHW2V2UxL9/mDdcobBro88i9kIJ03NbyokYlA0tGIMAdYLxHZloIT6AG1
 QAIyGqCoY5SpSuygfnX/gDsZf6Zu+v+0KAIojU78bWXnok1oOB0pFX+D0M4lVVikCDNJVmbYdwG
 CM+oBxr3Y8z8kg0hPqzuFhn1DeT84SvKcHlzQoIlK31igfqz5ydo9173VayWDvlLl+iuH1+qEdN
 JFvlzcuGmZEUNbQ==
X-Received: by 2002:a17:903:191:b0:2f7:58be:d905 with SMTP id
 d9443c01a7336-2f7721483bamr30513255ad.39.1797975113577; 
 Tue, 22 Dec 2026 13:31:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a50f64esm79586915ad.47.2026.12.22.13.31.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:31:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Anatoly Burakov <anatoly.burakov@intel.com>,
 Vipin Varghese <vipin.varghese@amd.com>,
 Keith Wiles <keith.wiles@intel.com>
Subject: [PATCH] net/tap: reject TUN device probe in secondary process
Date: Tue, 22 Dec 2026 13:31:48 -0800
Message-ID: <20261222213148.831899-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

A TUN port attached in a secondary process cannot receive or transmit.
The attach sets dev_ops but leaves rx_pkt_burst and tx_pkt_burst NULL
and never allocates process private data, so the port comes up inert.
Calling queue setup or device start on it dereferences the NULL process
private pointer.

Only the TAP probe path shares queue file descriptors with a secondary,
via the TAP_MP_KEY request. The TUN path has never had an equivalent,
so there is nothing for a secondary TUN port to work with. The attach
added by the commit below made the port appear in the secondary without
making it usable.

Fail the probe instead of creating a port that cannot be used. This
also covers the case of a secondary TUN probe with device arguments,
which previously fell through to the primary creation path.

Fixes: d8dc42fab62b ("net/tap: fix vdev data sharing for tun")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 doc/guides/nics/tap.rst       |  2 ++
 drivers/net/tap/rte_eth_tap.c | 21 +++++++++------------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/doc/guides/nics/tap.rst b/doc/guides/nics/tap.rst
index f01663c700..ed50453888 100644
--- a/doc/guides/nics/tap.rst
+++ b/doc/guides/nics/tap.rst
@@ -161,6 +161,8 @@ Multi-process sharing
 It is possible to attach an existing TAP device in a secondary process,
 by declaring it as a vdev with the same name as in the primary process,
 and without any parameter.
+This applies to TAP devices only; probing a TUN device in a secondary
+process is rejected, because its queue file descriptors are not shared.
 
 The port attached in a secondary process will give access to the
 statistics and the queues.
diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.c
index 998f1c78ed..3aad740e8f 100644
--- a/drivers/net/tap/rte_eth_tap.c
+++ b/drivers/net/tap/rte_eth_tap.c
@@ -2532,23 +2532,20 @@ rte_pmd_tun_probe(struct rte_vdev_device *dev)
 	struct rte_kvargs *kvlist = NULL;
 	char tun_name[IFNAMSIZ];
 	char remote_iface[IFNAMSIZ];
-	struct rte_eth_dev *eth_dev;
 
 	name = rte_vdev_device_name(dev);
 	params = rte_vdev_device_args(dev);
 	memset(remote_iface, 0, IFNAMSIZ);
 
-	if (rte_eal_process_type() == RTE_PROC_SECONDARY &&
-	    strlen(params) == 0) {
-		eth_dev = rte_eth_dev_attach_secondary(name);
-		if (!eth_dev) {
-			TAP_LOG(ERR, "Failed to probe %s", name);
-			return -1;
-		}
-		eth_dev->dev_ops = &ops;
-		eth_dev->device = &dev->device;
-		rte_eth_dev_probing_finish(eth_dev);
-		return 0;
+	/*
+	 * The queue file descriptors are only shared with a secondary for
+	 * TAP ports, so a TUN port attached here would have no way to
+	 * receive or transmit.
+	 */
+	if (rte_eal_process_type() == RTE_PROC_SECONDARY) {
+		TAP_LOG(ERR, "TUN device %s is not supported in secondary process",
+			name);
+		return -ENOTSUP;
 	}
 
 	/* use tun%d which causes kernel to choose next available */
-- 
2.53.0

