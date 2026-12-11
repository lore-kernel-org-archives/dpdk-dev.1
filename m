Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE12E606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mx1x4/nm
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2053542DD3;
	Fri, 11 Dec 2026 19:48:44 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id A442642DB1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:38 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b602512f9aso695776a91.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014917;
 x=1797619717; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YdegCwJZe+8wV1ZkBZfClg126u7KdVJ2rIge1yrzoA0=;
 b=mx1x4/nmhHGCP92q3kWzB1Fc/2iDHdn3xxTsU7VxfgJF2GAm2JHZ7+0zXhw78q2eNH
 frgklW7aIR6+yUf/OlCbe9XRGAN6vKiAF+/prdh6OqkYbXS8pIMQWI8bTWzH4y/qURRF
 JA16C9cBvQtLBDg4BhE2qNQaJysqxgBm5RM21z+YpJEtM/WLfB+x92/CggpbnDc4+2Wp
 GtMLia0gjQQQOcX5fmzBDNvYIWyrDT6gKAPRikHVsGtVYK2wUyT4BYthq01gsU+4mWHJ
 kncCMKAZlKnQzs5ed5JpB3eKz+pPAWLwR5S/pW/Unz/QyELrd0lJyWBDwT8ViswbVGn2
 VdXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014917; x=1797619717;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YdegCwJZe+8wV1ZkBZfClg126u7KdVJ2rIge1yrzoA0=;
 b=fFmmmHTXUbKbgfO0HTr0pASNGw7Vpi/0Sg1KOViyyavfRc7BdyRHl+m1F7FfLcyGqr
 eFdDq3XsV/cHoX4CTo0oW6t6EsUk48la3x6Uk2X0Uoo3x6vquahnNMqOKYw4GORbingF
 wEgpfpsYQtLp8ppwVt/p9jerkJ6vmo4bX0mpuaTOQQr2ZEIXlRASmR82nensUuFd0EiX
 6AXSnY+gUsjVJVWl+kMve8v8JXbvDhK/4nhlxPe0xXmQ7BOXfCZzwBeRp1BuyQ6xiIgz
 fEmtKvhfBW8K7FrLPjYh2UbHGpdziNx4hUQK7SNTezJEyLJdcP2MToqtKhTDTtNG6BsP
 w9UA==
X-Gm-Message-State: AB4q+uGJGrG/1G38S4NaXPm/JucWKpdHyKAbF9G2bbzONhzRlwetItpQ
 p1m575TXR7ehZL29w9hKyfW3/Hk55jbJN7VVamYN3lsQ/RpvQOSa6draqqWwrczBh4pukDaxy6C
 sZc246Wc=
X-Gm-Gg: AZFdTZe7CxJ+TV1USJyYG4ooaCDjippFxTbdYJDpsPu3zejocBR0DJgGfdLYbxnOQZo
 iWl7c7/PC2JmKDeeMHwphhvQ3Ink2+Iiuwxb++ZqtsjMqKfeQnGnurqeIvZKZiLV+7e/MKu8eMm
 TYlu7GXVXY+h3AWsOLH4iLjhgx5oyB+vuc+/gn6KRuafhf0d/ZoUq2qUfIdt9KRx1rCa2bodfYH
 RpFfIsx3LzbyIpcXQoNCTYYXhBVWnk+HH+TRUa6678v9p0AxV7+8SLmcDeU9DDW827Cq3BivftC
 6eUIga5gRCaiX4fgRt5aYVo+dkTOolyCLmYExmyRZxG4QqiWxGjpMhmW6bly3UJBaK4FI7XXxm4
 rZtWY6x9qWJVIFHx6m266VH/uTWyueyO/qHGx2vC8wz4Uu9zHaQ+AKgwOAV/MQrVoPQp/V63YGp
 q/b2zIAFQc2cRMfua7KYEYKL9/zHFKEBrvMFqv6u31+jHxBQZRvOUEUhDfrkye/0t5eFPn+Ovyv
 zemOMZZMU7P+3bYTb8WdHWTcpiPZI59vZkwFoSMZ7PNw34MRZqxHjHmfpl53pxUUbojGp65GOOO
 +gRqwi/lf6SSMKEuJd6jqvPhffabro15hNZnV/tBnxd1pc7ULkuUPUqbr4X9xl3YlLJn
X-Received: by 2002:a17:90b:2f10:b0:3b5:32db:116 with SMTP id
 98e67ed59e1d1-3b8ba7f8b00mr2795254a91.27.1797014917084; 
 Fri, 11 Dec 2026 10:48:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Harman Kalra <hkalra@marvell.com>, Jerin Jacob <jerinj@marvell.com>,
 Santosh Shukla <santosh.shukla@caviumnetworks.com>
Subject: [PATCH v7 05/69] net/octeontx: fix port count parsing into wrong width
Date: Fri, 11 Dec 2026 10:45:20 -0800
Message-ID: <20261211184829.1063545-6-stephen@networkplumber.org>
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

parse_integer_arg() stores through an int pointer, but the caller
passes &params->nr_port, which is a uint8_t and the only member of a
struct octeontx_vdev_init_params on the stack. Parsing nr_port
therefore writes three bytes past the field.

Store a uint8_t and reject a value which does not fit one.

Fixes: f7be70e5130e ("net/octeontx: add net device probe and remove")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeontx/octeontx_ethdev.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/octeontx/octeontx_ethdev.c b/drivers/net/octeontx/octeontx_ethdev.c
index bde4c2c615..17c40f5708 100644
--- a/drivers/net/octeontx/octeontx_ethdev.c
+++ b/drivers/net/octeontx/octeontx_ethdev.c
@@ -70,14 +70,17 @@ static int
 parse_integer_arg(const char *key __rte_unused,
 		const char *value, void *extra_args)
 {
-	int *i = (int *)extra_args;
+	uint8_t *u8 = extra_args;
+	int i;
 
-	*i = atoi(value);
-	if (*i < 0) {
-		octeontx_log_err("argument has to be positive.");
+	i = atoi(value);
+	if (i < 0 || i > UINT8_MAX) {
+		octeontx_log_err("argument has to be positive and fit in a byte.");
 		return -1;
 	}
 
+	*u8 = (uint8_t)i;
+
 	return 0;
 }
 
-- 
2.53.0

