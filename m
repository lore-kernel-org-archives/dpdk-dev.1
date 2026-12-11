Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F5A606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NUXYDfaK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2961042D8C;
	Fri, 11 Dec 2026 19:48:39 +0100 (CET)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by mails.dpdk.org (Postfix) with ESMTPS id E26FA42D28
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:36 +0100 (CET)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so1033762b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014915;
 x=1797619715; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BWS05Ams2dqJFRORyDYJUKc8Lb1cPKK5w0a2FAfsTTk=;
 b=NUXYDfaKIOuuOMoVk9NJEerjUlqa9V+ISEDWBgV8lSqd3HYF0uKcq9Er/nVxzly4ir
 gIDxJOBI2aX5qL8fY9p+LWW5JhIknlVhr6lltRInzjpCGBibVONb5GVZcDiDOKjP9Fom
 QDGiVusLJ42doSDYTqV0cLJqYPrZl+WWRIPsS+1Ax9JMBjPwir2ucvJCdHLwXVdh+IxZ
 UNRYDo4+Ll6A5nWlvqfcQKIdXMMUgf9LPIsvSriJY0l0QMCgClXNaoXo5VxBWNCURKaj
 9mllpAwk5yOoEmQZbATVKXbHiGpexejShXQqfFtCaVgdKR6zr8i5FX27y3gX5HcM2yrs
 D6fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014915; x=1797619715;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BWS05Ams2dqJFRORyDYJUKc8Lb1cPKK5w0a2FAfsTTk=;
 b=tCoDYP8SMCwpU+8ghjp4OEwtzf09VJg86Ic0uHdu5J35vxdL+Aofux96ARqsLLAGjM
 vjX4/lVhfYSUpQPggEC3hg609cu2kLkDY9k33KBTB80tAbA3QlwycYTFdI12LYeY7ZPW
 qx0a7hMK8bHWyGJ3kfE+ritl9V0EYqrqYZT8JkfeeL2L26uhek8xSi2xnTCsRn9J0nIa
 bPP1NSHfvzhCqdCRPtiBFiecbbLc9Jtmn6VNHva2XG8CFxqpzh7HtOpY42mW9hkA2IL3
 Dr9odLkvBVdKR2G7VgD0sgjZ40gRh7ZSEGTegZp8MRJEZDbAAS/BeQHAk+NL8VsGbOsg
 eDRw==
X-Gm-Message-State: AB4q+uGYUBLc2z6tJ9y7p7MpKmCOZ+dbdHaiy7E5PwdXwI03Q0wRvAD+
 62HSDcaV1zdsso5G6mtgH39ybCmsUG7Q3Tgu3ddMnhnNTRehHizy5QmCO7bLVvBpDv4KaDFp0j8
 A7JAMPGw=
X-Gm-Gg: AZFdTZdXi7+jfYTvZoMGZTezPN6UVF+gM5RLBGV9k8XMIpWGdnO5YaAPg1o35G6fxTe
 wGxHih2yw47cds/T8ux0L3clZ7SdEUHSRiMYSgNoJtRAw/FxiJZGtAnnJbs2+vZNnwAqiqtg460
 anX8SGXVJKHCZmrueNfIqyWMPRBY7ANJNT4WYWvZ4/JL8DFhn5GmmZXLyJCeEfSnrB2X+SZpJbk
 hyYIL5zGCodh5ld480WKkmTD+CFs8KLxRw35661Vasit+zxO09izK2xz6+Qzw8T+EWdq9wMqlUu
 GWNOQIpdRIaMDVhAcKkn/4RG53SfGJzMksGcc6yhRn+/jsMccZz7hUoeY5J2SVVLiPBjIEiGgDJ
 zBaf1g1mGT4+fP4dGH6zVvu6FQvyfoWj5whzqz3LLb10SDDfZNv1iCR81mEqJs3Ins/8niAVm8K
 6DS1BuhJBwZPwcNx0nsVgLGO17v6JcEp4ZYdHO8oviU2igx2H49fxriIoZcvDAfzn21km6nXHUW
 EF9mxi++Io97svNOb63UEKNpzKcoreQdzOIu0kEDmdcNUkZ8cKugS6D6WnH+vqbs6QnPUlCiyqV
 EkpOkkFjrJTCT2bp26irC4b7VJfoPng5CfER0oNxvPk/hfj5bLkACIqR+X2R+7usztU3
X-Received: by 2002:a05:6a00:2e1c:b0:8e7:2e97:2a06 with SMTP id
 d2e1a72fcca58-8e7c7abb551mr3594350b3a.16.1797014915273; 
 Fri, 11 Dec 2026 10:48:35 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:34 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>, Yuanhan Liu <yliu@fridaylinux.org>
Subject: [PATCH v7 03/69] net/vhost: fix devargs parsing into wrong width
Date: Fri, 11 Dec 2026 10:45:18 -0800
Message-ID: <20261211184829.1063545-4-stephen@networkplumber.org>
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

