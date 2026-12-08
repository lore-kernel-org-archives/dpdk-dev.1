Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A07606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SD1NleyV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A625C42DA1;
	Wed,  9 Dec 2026 00:04:29 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id A98AD4279D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:27 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f3f8e00920so1798195ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771066;
 x=1797375866; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=SD1NleyVR8N0Jy13tToqM09AtWEpjA18cavK6NIZacH0ORYUVMnvnxCnzZpv6UDUoq
 X7dViZDbmF+nxD6tdYCgidFIN+Ya8ZHh1SICX56+EQIwcidVGbWb/BboQYMeRO/1uQJj
 MBjkgQz68Jf4bkZtWs76b3MYbYb3iEiRe61wL6lSBicbSYu4z40ktvdQgwH3khkwNDwL
 tMsdnfL1mb9SgvpnntNORXGRnBizzhnPgYlUtVtzuOtoSmHhGxrP0p5rXfl3xoC9y78T
 D5qfVb8obWo2LA/LoViY20LE9Y5E+MwYKsA9qOuwx8VHuvLY8CsCefStmNPLoHT8n1rD
 p9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771066; x=1797375866;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=XF4okzZpvKHkV9cGY4OwS8SeoPJN2I1t2umziUujRNmoJ9jNNpJg23qgv8gE6EjD/8
 2tSLfditWXueYiFV+KA5WAKtHbJ/dHsGjnqHnQNy1sNrG04zZ2Gc69QnIGkLOQwp3CBX
 nHru5nTZ3pLClPBYAqsLjP5/ieIAHSyOMO7JlzbNrFzvfCPnyx75y7Zq7BVTGVLS4ODo
 LCSVe5pvDVS6h2iII0nOwGWgIbgFApA5K9ubFnu01lJGeVBJxtNSSnUI+UVdQ9H60Er+
 0DdGLNKu4r13M4c8Mw5Sl8e65T0zSjtWoSYDYy0o7aHDoTQ95ov4TSFjB0oFIkudF+m1
 YMqQ==
X-Gm-Message-State: AB4q+uEV0ijjdOneKAqP2ZFAlWkicMgwks9UdaV0wbK5l3IsNdQrfwXC
 tLiB7hUycGKHaqpMWbvtdIC2bfW8yeWU2yVHr5lz5k6EDwX69vBqx8oz5TKL8yIzQ3xg5QDG+sc
 bnhkxY90=
X-Gm-Gg: AZFdTZclZ1NFd1ExAQLrXMTbd/qLHpR/rKUrc+ZuPvQY2hE2EjFTlfuV4MMI7yYvnl7
 sBsTInvEScB11Vtdw20vBDS6FA3Z7hYcWNDSBiJf+5VpEWSAEnhEDLgls2I9CMC4KaZ7aJCvwxJ
 0JhaPXUsCXiK6f/JOxAcZ9eNQM1OgZ2XsKFpEAqPdtcamNwLYDkJxnF4m+aY9Qhr+PWze/AyOEX
 b4YyxH70DTmWte14PViFt3SgyyNYDsBc83cgBjlRV76AkQyNfCvf6nc/ct3TJOxmxdFnBssaEp8
 TV3UroiwDPtBMvIoyr7t6+SWBSEYdS5DUhQ5AGJeu1xbhpI0UcVezej22v8YM5C+JHSXS6hyIUQ
 AXYqCluVbacopuhZKeyQzsy7g6sbWsU2nu9HzP9uO9DFNoVyiImav+kQ9DvRh5Z2X10MUYvf+OL
 6OYT8Oo1k2LOe88JVLa0r/dYwsBgGbYE3SHm91Z0gJkXb22pzelf9zbFsTklZ3vGKB0Oigx0t8l
 ZiydnPlUf6dx19IvxI2Fmbo431ChRaySzl7hHmWKMlJv5MdrsJyh51u/kLouo46QBFImZIzwDeV
 qvsDZc7qpOpdkIJKkwvXDMXaXamlsl/lIKmpBdbrCYg5A++2OpjBoZ/CI2PGNzG8CcrSVP7N8Qg
 EgPYFFNkOImhlMw==
X-Received: by 2002:a17:902:ef4d:b0:2e5:457d:6c20 with SMTP id
 d9443c01a7336-2f3fe7f892amr32065715ad.23.1796771066204; 
 Tue, 08 Dec 2026 15:04:26 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shepard Siegel <shepard.siegel@atomicrules.com>,
 Ed Czeck <ed.czeck@atomicrules.com>,
 John Miller <john.miller@atomicrules.com>
Subject: [PATCH v6 25/68] net/ark: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:09 -0800
Message-ID: <20261208230338.1352062-26-stephen@networkplumber.org>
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

The packet director argument is stored in a uint32_t but converted with
strtol() with no validation, so a malformed value is silently taken as
zero and a negative one wraps around. It is also converted through a
signed long, so on a 32-bit build a value above INT32_MAX saturates at
LONG_MAX rather than being stored.

It is documented as "Pkt_dir=0x00110F10" and read as base 16, so use
rte_kvargs_handle_hex32(), which keeps hexadecimal with or without the
0x prefix and validates the whole string. Both the documented form and a
bare "00110F10" are unchanged.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/ark/ark_ethdev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ark/ark_ethdev.c b/drivers/net/ark/ark_ethdev.c
index d6b1abf383..c6784b64a3 100644
--- a/drivers/net/ark/ark_ethdev.c
+++ b/drivers/net/ark/ark_ethdev.c
@@ -896,7 +896,9 @@ process_pktdir_arg(const char *key, const char *value,
 	struct ark_adapter *ark =
 		(struct ark_adapter *)extra_args;
 
-	ark->pkt_dir_v = strtol(value, NULL, 16);
+	if (rte_kvargs_handle_hex32(key, value, &ark->pkt_dir_v) < 0)
+		return -EINVAL;
+
 	ARK_PMD_LOG(DEBUG, "pkt_dir_v = 0x%x\n", ark->pkt_dir_v);
 	return 0;
 }
-- 
2.53.0

