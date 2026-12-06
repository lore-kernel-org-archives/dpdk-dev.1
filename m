Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BD5606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 18:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FFZefV8l
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BAE6340DF5;
	Sun,  6 Dec 2026 19:26:16 +0100 (CET)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 0BAB640296
 for <dev@dpdk.org>; Sun,  6 Dec 2026 19:26:14 +0100 (CET)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so338512b3a.0
 for <dev@dpdk.org>; Sun, 06 Dec 2026 10:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796581573;
 x=1797186373; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PmY0RnCBKeVFiCpObtD4NiD/gqCalEMm14qj0onQl44=;
 b=FFZefV8lBHuZ06N4hkA4xImoTCReLGmOxM3tcLUYs1Io+lU42KOaSXIURGJHTWN1qk
 +HcyYay6OcR4t9XwHyHiTCHiiTLH4GG90ciInrouuqWk9/htpn5oIymd6TYZCM80QwS9
 h2uBJevnjyBEizdK5zhDjW802SBeTwtpbsnb5TBYSQ/YFv0/2TazNtcfTr8U8X0G9RIX
 SABMsVpQJSd0LgVKgi3VROoSE9dV9www/vn0+mt0aaYCQ4EvO/eq3aJEHOyQlOELK9u/
 GC9UNcpLJOA3wuL7r63nvlMzgscpa3h9RhO5GAJsmLTpAysHxdyIXzkWmtPZFSobiV1A
 iVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796581573; x=1797186373;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PmY0RnCBKeVFiCpObtD4NiD/gqCalEMm14qj0onQl44=;
 b=pZpc21ebvuD8k1pC0dA/A2TypJrrS30rZRgq0air24YYh+zogyo6pCtzVUiZgaAvnZ
 o7b2ajFzq8HBKC4aSc0mnJN5c9H7lrxmNuc9PqHRP8JdyWaYud/9BU/qw9/ZfLHi633F
 D89mCHDWfmYdZ757ezaZ84KW56oEbT5kK6QMLdg6sBplm1FqNeEXhvs0SLewFaOpkYoM
 1Bjh7/t7xYTDieg75cEWEmunXHG98TOHxcNxG2TYBu4oYZ1xf5ooRqeoMlIqY4EDhNJd
 yhU34k//gqE2PF5AMbjYeDIG+YiaqfLEaq/XTA6ffaVKpwE1E5+kbhE2qNSVaBxvN0R+
 Vy6Q==
X-Gm-Message-State: AB4q+uElIN/a/ddBtQVM41h2+hgB3a75y/qtEoeGj1XbS0B1ouXIlis7
 49wic+guOKuz+nvl0KGm97xM1qBvs4FQbCMjMUp6Z5yFFM6oRr5mFjCdBVny2ECRiijbE5iyHE8
 Qug0Y
X-Gm-Gg: AZFdTZfvPsu5BvQ3I9CWvkqx+nv1D/N8lxJDyF2zJBe+wIfCa/LcUSIkiliHyEU2Fik
 cKg3NuMaNgtL31SZ8F19X0JC1EEVNMRtjayBJFDu4CFbvAxVkgHnwA/oIDXyysvhgkgEP+G88xa
 RuBh7GtxYPApZd0u6urj2g/zg5kIPY6jQRGENWvq9Z6UUveAaIoxQwME7hlqmyCj2M5zFnJSeKm
 7zy2MHn+COXZDKFPp2uaZUENwTjbbh7wiVz9tV4uyfx8TPV68cLZQdwm2ZOOPZiZVjpe1dN9Tj3
 OtAnAaDMCgmoTl272qpC2g+C1y9BDKLO+kQcg2+a/qal6G+VdYknpNctsX5jDEvVZaC+s6n/xNg
 /kQbr1LtmPhc2z5TchnNFnb8lsIH0ZvHbdEybo9AnKWJ8Xz7JYC9ut/gdVcuNfuTai/a81pp7mm
 FAbxgTCyoqY9JF2ZCZreArvZ1rUy5aw887vhJRk4+BiRh79O3CmWjB+DXmbhKJ46vJFTmOKn5RX
 Vk+YKqe3wOoQ+USzABXj4LBcVdjsARTAsedu2GNoIwLypIuKOSSWow9hte6Y8FAJCiG7Ru3AT5U
 TlW/ixM1GOcWFh+6VviYcrCXTXE8WGBfrb90J1wZBmq0eu62nW+hXNZN+qzjqSK5a5uB1PjPoB9
 wAJU74wCiOtvIOw==
X-Received: by 2002:a17:90b:39b0:b0:3b4:fea3:180 with SMTP id
 98e67ed59e1d1-3b5e06004bbmr7481669a91.11.1796581573243; 
 Sun, 06 Dec 2026 10:26:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b616aebc8csm4202327a91.3.2026.12.06.10.26.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:26:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Dariusz Sosnowski <dsosnowski@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>,
 Bing Zhao <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>,
 Suanming Mou <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>,
 Jiawei Wang <jiaweiw@nvidia.com>
Subject: [PATCH] net/mlx5: reduce log level of sampler unavailable message
Date: Sun,  6 Dec 2026 10:26:09 -0800
Message-ID: <20261206182609.2659720-1-stephen@networkplumber.org>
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

Noticed a odd warning message in test output that was unrelated
to the problem I was investigating.
The sampler is an optional feature and many devices (such as
VF's in github/Azure) do not support it.
Printing a warning at every startup is noise, and the message
is misleading since the check is for the flow table sampler capability,
not a register.

Change it to DEBUG level and fix the wording.

Fixes: 96b1f0273c91 ("net/mlx5: validate sample action")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/mlx5/linux/mlx5_os.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/mlx5/linux/mlx5_os.c b/drivers/net/mlx5/linux/mlx5_os.c
index 65c21c0a6a..cde086961d 100644
--- a/drivers/net/mlx5/linux/mlx5_os.c
+++ b/drivers/net/mlx5/linux/mlx5_os.c
@@ -1664,8 +1664,7 @@ mlx5_dev_spawn(struct rte_device *dpdk_dev,
 		} else {
 			priv->sampler_en = 0;
 			if (!hca_attr->log_max_ft_sampler_num)
-				DRV_LOG(WARNING,
-					"No available register for sampler.");
+				DRV_LOG(DEBUG, "Sampler not supported by device");
 			else
 				DRV_LOG(DEBUG, "DV flow is not supported!");
 		}
-- 
2.53.0

