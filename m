Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6072606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZE5TFTON
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0889C42E8A;
	Wed,  9 Dec 2026 00:04:52 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id A62FF42E88
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:50 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so2540875ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771089;
 x=1797375889; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=ZE5TFTONMscbx3RCgUlZCbUeE0J0oa9MFGLeP7Ws3Y3J4qcSb0vQb3luwimYw8diVC
 nC37XcRPjiQ+dNc7py078hjhXdhhTugo5hrJoXqai+psuQzNezBEmoR4mTrxS10X4lo4
 xEOu1UKW7z0enAQ4WAGqsSiPAIdgdeX7fLOp3+XFO3Br7mMXXyOYQ/Qdx7eDpCAM3n/y
 M6B/i3YCWmB5evYYOZIAr9StF6ahTxYkFk6W+nmG6BxvkEVV7Ejdz6KlYVDB5LzO1LeH
 j6RI7BiT9NYAluG8tDODrOCIgWI9Yuff8dd0rWHL8afJmw/yFLxl6iism7mDhG/ol6zr
 OyfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771089; x=1797375889;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=nnzpSzTocCJKPmcnR260ZlCWVTliNOqLhsTglJsr0uHjnoV4YShMLSSPftaNDc05qp
 SWo32+398pfEP13BHDUAlWoHan9/0mgcNSMA4vTNQd4MjxfjAvbmkKz0yWhpYS4wa+fo
 5+NHs5lwUixlSkZtKdAV05ehzknlgSNVsGZtcs8CG0+TN9Oots7U6++ZbPbBLQjkO2p0
 wEi/Q6TST8vy/s4BfzAd+Y7Hj4/g1rrGzFqcJrJ0o2S5myYycsIxXYCDIhncAzv46ODN
 WbURI6rzhNb9gFDb2HI6MmPPz1HRUYML2JHSiRRS+ct0PcROVepMU6cq4AajbSlZ42xf
 iF1A==
X-Gm-Message-State: AB4q+uFdKRhxx1FamgnEWnhPKyqvqhK9gdMWRNB8k7ElEfJM1Fvzpkm1
 z6j5o6WXMqOh8xkxWLUqc2b36NAZ313DUVSVRMw1LQRZYcWXJVig9BgqskV7mLL8wcqrk6uGiyL
 055oG3P0=
X-Gm-Gg: AZFdTZfN41HhcZdhr0kmE8S7LRLGRVObybE2KnauWp2FJK/y25CX+4iKFteqKvvDvTv
 4Tl+pfGgV3lKsaVLHpyEL8tKC1Smjwz8V0RZvBBMKYsguTgWDxjqR0vaWWqseMho+2K0fQ4pm0O
 BViUyEa7pkMv5LY9NPNI3HOO0Ms/rP5PjL+KdemoNh7zh5QeqCDDghT6LBZa5o8OJ+ReSgS3RoD
 VDJwEPxqOL1z4uHVCPXHpmvxltGKDTRjMkY4rqtCXnIxthYaS3zSTLQ6C/dl5C21DPYaOxVKIJM
 aXLGZ6k1T7hiyegaWDXz1TysfP8M8/sRRR4bcTria+ymbNYI8o2W/xlczmsC8j6A3cx/q9nJeNg
 g4aFPaGMuHAI1aaXH1tDD3AlC/DMlsNpkAdtrTdjfitmW0Ub8AGonFhQuPSlD5x1MsmNJy/93fg
 r8RxU/y+JJsJ5j9a9fLAiIsn8nyWPBgwUPGOQKgrrWpjwmrktbV1FnFT+9h0Sy9J5LrLOE22JaO
 EwxnhZ9D+KRnbETxR7AjRehMjI6qlBAJ/W2Nr3UtTEJ0zSL/mlKaFnSGSd8tUZWm9t75o3/cy04
 OCPiL2qZnQoeWKsa3bPSfukPi3IPxBhMGHcrfSNkDVXplDxyjROVX35Lk3nJsFiLapWVGg==
X-Received: by 2002:a17:902:fc85:b0:2e9:9a19:c5b with SMTP id
 d9443c01a7336-2f42c435a3fmr7833445ad.47.1796771089142; 
 Tue, 08 Dec 2026 15:04:49 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:48 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Martin Spinler <spinler@cesnet.cz>
Subject: [PATCH v6 41/68] net/nfb: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:25 -0800
Message-ID: <20261208230338.1352062-42-stephen@networkplumber.org>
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

Replace the open coded isdigit(), errno and end pointer checks in
nfb_eth_dev_create_for_ifc_by_port() with a range checked conversion.

The "port >= LONG_MAX" test was redundant with the interface count
check that follows it, since ifc_cnt is far below LONG_MAX.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfb/nfb_ethdev.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/nfb/nfb_ethdev.c b/drivers/net/nfb/nfb_ethdev.c
index ba7c849a4b..f2ad831c08 100644
--- a/drivers/net/nfb/nfb_ethdev.c
+++ b/drivers/net/nfb/nfb_ethdev.c
@@ -965,19 +965,14 @@ static int nfb_eth_dev_create_for_ifc_by_port(const char *key __rte_unused,
 		const char *value, void *opaque)
 {
 	int ret = -EINVAL;
-	char *end;
-	unsigned long port;
+	uint64_t port;
 	struct nfb_ifc_create_params *ifc_params = opaque;
 
-	if (value == NULL || strlen(value) == 0 || !isdigit(*value))
+	if (ifc_params->map_info.ifc_cnt == 0)
 		goto out;
 
-	errno = 0;
-	port = strtoul(value, &end, 10);
-	if (errno != 0 || *end != '\0')
-		goto out;
-
-	if (port >= LONG_MAX || port >= (unsigned long)ifc_params->map_info.ifc_cnt)
+	if (rte_kvargs_to_uint(value, 0, ifc_params->map_info.ifc_cnt - 1,
+			       &port) < 0)
 		goto out;
 
 	ifc_params->ifc_info = &ifc_params->map_info.ifc[port];
-- 
2.53.0

