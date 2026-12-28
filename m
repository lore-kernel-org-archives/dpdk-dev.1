Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8D0606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mdopq5QO
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ACB2D401E0;
	Tue, 29 Dec 2026 00:33:14 +0100 (CET)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by mails.dpdk.org (Postfix) with ESMTPS id 942C6401D8
 for <dev@dpdk.org>; Tue, 29 Dec 2026 00:33:13 +0100 (CET)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f7726a6457so26505465ad.2
 for <dev@dpdk.org>; Mon, 28 Dec 2026 15:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798500792;
 x=1799105592; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y5Z1hZlNXGmUJ5Dce3S5wwtjPHN3NQTeXjzi5UTwdhs=;
 b=Mdopq5QOT8Wmv/9mZJqqjz83KmIe1hKvLsvXKLvzkLgyjHCjN5wU0GEN5LiHloY31Q
 8Vd7rQHyCte3oT7Tl50HUGfaNcdsaJKmQ1BLVSkkGRQNkqD0Wn2T5WF8kbnT0k1aTKTV
 6fzaZwC01oxrXo9uMlYoRTLzTNhlaLMom/UUbTNlX8zgB7F2L2HL7HNSkxozX1RQO3ub
 QGEFg5qT7WVL4iK817VcXjmiNXsSa/O6e5mHMics3Tj1+PuD/Wnr3+eY5qmEOwc7gSGB
 3igNez2d48KHVSpxgt75qFf7udlQ+x44Y0gHyp6XxSHbEDNAQOsyrFdtw8KCVgyHIgzY
 qkvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798500792; x=1799105592;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y5Z1hZlNXGmUJ5Dce3S5wwtjPHN3NQTeXjzi5UTwdhs=;
 b=pR6ANV+MK18EF7Bo9PLIe+7MygZAAfYpEBEF2xw2OIS9CIWGpVFAoIUQo+zMBWpNVE
 774zZbQ8rw8lYAJUTH8WFyavTtp+6NOauZuVPYDGQ4y/Aq8PR9H6heTze1a26VK8tRWY
 TfMD8vOxB5f3gwYl8gpg72M5jcTcak5siHM82Fe8cRwu4Ngpx0pkhXBta8izJDTEtWWC
 EFJyCheIKIubCz9illhlJWTdQQr+tTvmA2TaKaNsct88SKQP4xMAJXOrYdv7PByvbnYv
 jyHQMxlxgOSTkjdOcrv12DqG1G5qp6BWcwhUW3O/sNfP5imN4+TDaydBb+u/VHlQoKVz
 ccJQ==
X-Gm-Message-State: AB4q+uEQonISz9KXcOAda8j9N5xTIkh6vNqGjW/oaw6al7EGniaWgZm0
 D3zTZQ8kF/28VVwWZOBTQmUgRoxLLgsk5/HOdvUm2bzHQH8+1Jq9Qw0fF6JbmbkBiwO/4zDdTda
 l9fMcrRI=
X-Gm-Gg: AZFdTZfy+7lui8Nss4z6bRrsUbar/rW5XARwuSsJ0WM8Qx0y50mnrICR5HbNJIF8bHN
 p7qWhB/ZAw9A6wVlaIAt99W0FWHlOES6FiE/SYXepzkHOWwG45ocXGWl2qHS31xTuXVr47lsAr7
 tObHgy6ex2Tiyhja7QlO2s5X3UDcf2sbTQM2f04/oBELyebFUovUMyQjEe9+6/Vhs49jrAxZxFU
 TTTUeWoxd0yhm2sMh386dP7sV/9XrCrHWIL/uVI8nPVppPUq/Vlm+h2kfa8ZjV6gTQtunWSaqvX
 KUmGh8DCsWnEQOWN5KkNeB9u6r0jtXFRU3runKAnH/jko4iAkfDS47cZN2f6/ElNG1ds6VbyqCQ
 lddpRkRDJTd5A8MI7iwJ8w97cEgS8Lw6EPzuuFHFPkV5cJvvpZQKAosv+lM0Dba1CcPHszOUhFl
 vUR2yceD6ZaGq1HJYzNFuPqpdYKysnehfkEDWuxshu1QkovIuzFaunCiVW7LAeGommotTHK/mj+
 YHRpffQBHYvtnT8kUCbbtKAMS/g9eIjmUqHwQf6f+uw2ELA9Vmxbn8apv9OUYTMLaUc4IAB1gDK
 1iQVjiov57m9QoXHCWtfKeRZxHMjWJw4k+ew77kWov1UbVxpLopodJ7UhvVgprQ1r2Kg24N8Ap8
 R1HQze9+5+9OYfQ==
X-Received: by 2002:a17:902:cec8:b0:2db:733c:fd1f with SMTP id
 d9443c01a7336-2f771d481d2mr171143135ad.8.1798500791910; 
 Mon, 28 Dec 2026 15:33:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f720de1eb5sm180022135ad.40.2026.12.28.15.33.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:33:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Christian Koue Muf <ckm@napatech.com>,
 Serhii Iliushyk <sil-plv@napatech.com>
Subject: [PATCH] net/ntnic: do not set flow error on success
Date: Mon, 28 Dec 2026 15:33:09 -0800
Message-ID: <20261228233309.1953898-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

eth_flow_query() reports an error of "Success" before returning 0.
Since rte_flow_error_set() assigns its code to rte_errno, this clears
rte_errno on a successful query. The error struct is only meaningful
when a call fails.

Fixes: 75216f73259f ("net/ntnic: support flow query with count action")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/ntnic/ntnic_filter/ntnic_filter.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ntnic/ntnic_filter/ntnic_filter.c b/drivers/net/ntnic/ntnic_filter/ntnic_filter.c
index cace4f1f71..25556967f5 100644
--- a/drivers/net/ntnic/ntnic_filter/ntnic_filter.c
+++ b/drivers/net/ntnic/ntnic_filter/ntnic_filter.c
@@ -1353,7 +1353,6 @@ static int eth_flow_query(struct rte_eth_dev *eth_dev,
 		return -1;
 	}
 
-	rte_flow_error_set(err, 0, RTE_FLOW_ERROR_TYPE_NONE, NULL, "Success");
 	return 0;
 }
 
-- 
2.53.0

