Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095C7606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hfFsLyBQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8D37042D90;
	Wed,  9 Dec 2026 00:05:25 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id C478642EFD
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:23 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0414c1062so2333615ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771122;
 x=1797375922; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=hfFsLyBQELYK+I81lFM3YMhWt+JSgUzeNpB4ycZw0NlvP2TG/gj9iQ3phAEctpxZKG
 XautzqdfCpEW2odHxdJJjh2LJInbNfD++TGqoU5PvPaFSlkcV5A09aJM5Y9d0bJYaoVM
 JvKKnPQUyDhQz6mWKFpShr5OyAAjcRqfsinSobH0wDYJIAg0tYMxf5BkUbjFDCjEJlt/
 yCklOiAZDZW1nualLpCMu/L08kb5JxO02okjhjGBIs2eiFEjGU2JHNLP1/3Pw16Ka/o2
 /dP7wcsFtNg0IBt5lge58V6lwM/rpQsX2VfVyeDjznbLuY4Nj6WvSCeNGHpeBXip85eq
 R5eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771122; x=1797375922;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=F5nmGm4ByWZ7GUNGiZGciBwdcZJCTSHvAi3aMlLlCZy25fhQJJ+mFYVDfoE/RUqK8V
 pwn3w4FdJn7lNm9PtvlA0li7/hnNVroRz7n82qsxgJ4AKPyx4GZ9NQYLUNu1AcZHV855
 zYbqq3FVANRUDRXGxvGaL89706N43Hh1u9YagSmxc7q60w6YEU5Gis39XFWrXMEXQ5to
 Zokp26YgXdUlQ8NJE5ovceoItWLx1ULa7kWUn8BML+XzAPV+sUJOvkGHELcnxCIBDmRO
 5+bJFoP2Afflu2UdjZeS1Dzg/8Jj5PS0b/3RYoEfwrfylT6Kh+Y0clUMw7IK6KMZxXn/
 OZzw==
X-Gm-Message-State: AB4q+uGvBuMXJIAddx2Hkc63eIRrR/B+IQW2ysU7ICUn3rV2V1WUvwKu
 ltSD6cPLKCC6UOHT1rK8X7hghEyCT0J/qkqqSLv9aYWmZwr+lcM4MAS085NO/0Z+29QeB3StPiM
 Ry8xu78Y=
X-Gm-Gg: AZFdTZcwWqf1OkOLBOi6192mfTwre5bYQKrqYABKuPnAIHj2HUcmm9p80TIXBiEVhxf
 I6T6ZLxWkyg81BTrHCThq0cpru/tCYdHM8eJFC8TPTGKubADRwj6h3IbGlGmakX+7Mz0Mp+xB0t
 cje5fT7WzPiYc58Ilh4HSiM25fA/9JoDv3qDU+NuKGG8Ry97P3SlaR5bay1W+5ijVzmfA4gm9x6
 in7ydW2pK1VubTT1MxlwPDEyplzMQcB0ZYDnpyhZ1M2Mnhh6EClOBaBfJ1vfGiPL3FFHET2NlCK
 th54BwTyIqkorIvLRH8cB/oss9OQQxZg1XX8HZlJSidF1lL8mDHitPiCQvedU/ChlT6lovgZ4IX
 tF4ie+H1nb8kP6jZRpVKgwGMVgPGApqZoRA0CLXICe70x4/2pbFT4e6zkh0TLBq9SZ1iOKZsZns
 5eGRx0kn8D7y7ULVjVlvbuobGq9FluK1dxQTxZq3NXPqrHkZXEyoFr9ipfuYelA9xVOt/KU2T1s
 56lL3o83K4cB5JaYjj3Z/DuOtIHRmMpuG/BmiQhljlYC2SFQd6DmTBuCxyf+P2wIVpym73fkfMc
 4hPtOLo2ROOGyj9HIljobhQEIQS0+KlHwNGqrRmsrItQxLIXr1o0ZvlWWYImhZWMfReLTKO9v7f
 Farh87JrdFHl2Mg==
X-Received: by 2002:a17:903:18d:b0:2e9:7719:40fe with SMTP id
 d9443c01a7336-2f42c34fc78mr8304325ad.2.1796771122156; 
 Tue, 08 Dec 2026 15:05:22 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Potnuri Bharat Teja <bharat@chelsio.com>
Subject: [PATCH v6 65/68] net/cxgbe: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:49 -0800
Message-ID: <20261208230338.1352062-66-stephen@networkplumber.org>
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

check_devargs_handler() is a single handler shared by all five device
arguments, which dispatches on the key to decide how to parse the value.

The dispatch is done with strncmp(key, NAME, strlen(key)), which compares
only as many bytes as the key given by the user is long, so a short key
matches a longer name by prefix. That is harmless today because
rte_kvargs_process() has already selected the pairs by exact key, but it
means the handler cannot tell which argument it was called for except by
accident.

The filtermode and filtermask branch checks errno without clearing it
first, so a stale ERANGE from unrelated earlier code rejects a valid
mask. The boolean branch tests only for "1" and silently ignores
anything else, so "keep_ovlan=yes" leaves the default in place without
complaint.

Pass the handler to cxgbe_get_devargs() instead of having one handler
work out what it was called for: rte_kvargs_handle_hex32() for the two
masks, which are documented as hexadecimal, and rte_kvargs_handle_bool()
for the three flags.

The masks are still read as hexadecimal with or without a 0x prefix, so
"filtermode=44" is unchanged. The flags now also accept "y", "yes",
"on" and "true" as well as "1", and a value which is not a boolean at
all is rejected rather than ignored. A bare "keep_ovlan" with no
value now enables the flag, as elsewhere in the series, so the
boolean keys go through rte_kvargs_process_opt().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cxgbe/cxgbe_main.c | 44 ++++++++++------------------------
 1 file changed, 12 insertions(+), 32 deletions(-)

diff --git a/drivers/net/cxgbe/cxgbe_main.c b/drivers/net/cxgbe/cxgbe_main.c
index 2ed21f2d66..b99704ef5e 100644
--- a/drivers/net/cxgbe/cxgbe_main.c
+++ b/drivers/net/cxgbe/cxgbe_main.c
@@ -744,36 +744,11 @@ void cxgbe_print_port_info(struct adapter *adap)
 	}
 }
 
-static int check_devargs_handler(const char *key, const char *value, void *p)
-{
-	if (!strncmp(key, CXGBE_DEVARG_CMN_KEEP_OVLAN, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_CMN_TX_MODE_LATENCY, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_VF_FORCE_LINK_UP, strlen(key))) {
-		if (!strncmp(value, "1", 1)) {
-			bool *dst_val = (bool *)p;
-
-			*dst_val = true;
-		}
-	}
-
-	if (!strncmp(key, CXGBE_DEVARG_PF_FILTER_MODE, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_PF_FILTER_MASK, strlen(key))) {
-		u32 *dst_val = (u32 *)p;
-		char *endptr = NULL;
-		u32 arg_val;
-
-		arg_val = strtoul(value, &endptr, 16);
-		if (errno || endptr == value)
-			return -EINVAL;
-
-		*dst_val = arg_val;
-	}
-
-	return 0;
-}
-
+/* A boolean key may be given with no value, which rte_kvargs_process()
+ * rejects before the handler sees it, so those use the _opt variant.
+ */
 static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
-			     void *p)
+			     arg_handler_t handler, void *p, bool optional)
 {
 	struct rte_kvargs *kvlist;
 	int ret = 0;
@@ -788,7 +763,10 @@ static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
 	if (!rte_kvargs_count(kvlist, key))
 		goto out;
 
-	ret = rte_kvargs_process(kvlist, key, check_devargs_handler, p);
+	if (optional)
+		ret = rte_kvargs_process_opt(kvlist, key, handler, p);
+	else
+		ret = rte_kvargs_process(kvlist, key, handler, p);
 
 out:
 	rte_kvargs_free(kvlist);
@@ -807,7 +785,8 @@ static void cxgbe_get_devargs_int(struct adapter *adap, bool *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_bool, &devarg_value, true);
 	if (ret)
 		return;
 
@@ -825,7 +804,8 @@ static void cxgbe_get_devargs_u32(struct adapter *adap, u32 *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_hex32, &devarg_value, false);
 	if (ret)
 		return;
 
-- 
2.53.0

