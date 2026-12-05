Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC85606A330
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F/pAi0ET
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B2B5A42E3A;
	Sat,  5 Dec 2026 07:26:53 +0100 (CET)
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com
 [209.85.216.51])
 by mails.dpdk.org (Postfix) with ESMTPS id 8E13B42D99
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:47 +0100 (CET)
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b3a42a4bcdso832759a91.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452006;
 x=1797056806; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FMT+fCM/pyGbG0yo7tKdzW++aHGwiZlV2eiZef60Yg8=;
 b=F/pAi0ETbXHfSGjFRvsYZYGa05EVK4IS9M+kJvBbbTdIN7RjWIYlXP1lVnFaHh2GOx
 lXpQ2h5SBYo7MAt91Zqj7hs1rtC/o4UkFs5gop/tFWxn1W8zq83U10EWK24LEi2m4eSz
 QdeKQ3LcGX1u8gWvAqEb/mKDenqLG7vLfGmDSsJ+sydAsLpFJGWtCErc3aBxzn3s0tW7
 Ccn0P3iWZc8sN4m6dp5vyU5SgjNdGrEj55V/xoKexINJ5pyEuUhUcP5vpktKNAKTKbP5
 joly8HBWF5eDWK8G8gz832Sjsxu5IjNDxkrKOvz9KbxOGctuun1PiAkJzyzysFyheZwL
 7k4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452006; x=1797056806;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FMT+fCM/pyGbG0yo7tKdzW++aHGwiZlV2eiZef60Yg8=;
 b=m6XX63tPfVYKpppLZDzor+USCbtotmGLOQewpTzBFJsH17rEIXGhemlyaFoAaLWBzn
 b3ipsrwUlaXwWaXkoTZlnmeJTyjossqDLRnHAzunhNkcsli0TKNDD/ztZSdyJavnjKUn
 oS9O+Rl1E8f3j5t9i9VsTCIvojRTc5oxgM2FyYheIJ5YB32tRK/7UF9ory8ofRSqnX7h
 DVl+F/45MzIa4Dmm+85G1d8MCsNpXWUnp1MRKPqeOqrnut60d2KN6o5M/hf01CmJdoz8
 W6f9gadI7xuk3cS6iDcy3XAvIQK9CUUaQsngy0btuXiHZR2NKKKT3UP+e+cdCV5gpjej
 u9CQ==
X-Gm-Message-State: AB4q+uGfsFIPGxJi44XSXQvr0sNQo1+SFu0SEM+N8FSffBAToh65yfA2
 d7WeXzlPKSd1RQAvag1GM7qDMvs2llf14Z1ltEpT8JY431/AeKYI7npBfevuVhUGxozUyKliAlZ
 u/2tvysY=
X-Gm-Gg: AZFdTZdoYEdSp2+PkEC3kciYHZMlOfoW3XzUBT88uqyuuKFL/iwx7/xthmTuNpHy5+n
 bnHBS0WcLz9b6pzsdLIrP2IuBRP4N5QdjGMLTmBWG7IffnNfGZgK+NBbkJOsDaoCQFk6vhR7akg
 TAQkiOV7s/5spL8ToGdniKu0mOZzxccXPcqc2d5t9vdumUelL6C3OEAuRJVGRfwbMgIqHtISTiD
 BBM5x/A88AyPPHGlog1RFel3NRrs3cDrRo2TZ5x+UxEqXE31AengbalmHx9lkmt6Gk/OO+CdB/J
 xAvWP5n+9Sy6KDRYgDUDfUq3j5rP+e2GKToJNcNfZ/Kr4g81M6SBJqm64WJWRUaUazcQjgTrHvY
 Mm48M449038t1CzAwbBPJQS/x+5N52vO8y2TxetkLRxxpbYPXxFLx5aQx6iKqX5Wy57N06JlVr5
 MmLvh+5XpeYHa+OOuNpMXBL4dU+mCtPmpLzfflhbjrI3tFC2yZoU0I67giZI9A3nmpcUFv/iJRr
 ZANFJ70N3mr3KHu9EEhoVH1BoRW7ZbILeoFIUhuKOZ1s8HbTf7KssRXo03nG989ihKONLTpFM47
 xzFge0HkiW7IRcueyGxRzwuCQUkFrOiBWhIAlQmcZ8ap7+Pc648XOIbW5TpEvUyfZglfIOxH5bf
 5Wfb2HCSsVOo8lA==
X-Received: by 2002:a17:90b:4c44:b0:3b5:8d10:28b2 with SMTP id
 98e67ed59e1d1-3b5e0680e67mr3623442a91.44.1796452006004; 
 Fri, 04 Dec 2026 22:26:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:45 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Xingui Yang <yangxingui@huawei.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v4 64/68] net/hns3: use kvargs hex helper for capability mask
Date: Fri,  4 Dec 2026 22:20:41 -0800
Message-ID: <20261205062551.19553-65-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

hns3_parse_dev_caps_mask() does no validation whatsoever: strtoull() is
called with neither errno cleared nor the end pointer checked, so
"dev_caps_mask=junk" is silently taken as zero and "dev_caps_mask=-1"
wraps around to enable every capability.

The value is documented as a hexadecimal mask, so use
rte_kvargs_handle_hex64(), which reads it as hexadecimal with or without
a 0x prefix. The documented form "dev_caps_mask=0xF" is unchanged, and
so is a bare "F".

Note that hns3_parse_devargs() discards the rte_kvargs_process() return
value for every argument it parses, so a malformed mask is now reported
but still leaves the default of zero in place rather than failing probe.
Propagating those errors is a behaviour change per argument and is left
for a separate patch.

HNS3_CONVERT_TO_HEXADECIMAL loses its last user here, and
HNS3_CONVERT_TO_DECIMAL lost its own earlier in this series, so remove
both.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/hns3/hns3_common.c | 18 +-----------------
 drivers/net/hns3/hns3_common.h |  3 ---
 2 files changed, 1 insertion(+), 20 deletions(-)

diff --git a/drivers/net/hns3/hns3_common.c b/drivers/net/hns3/hns3_common.c
index dd761fcef6..4ba440e57e 100644
--- a/drivers/net/hns3/hns3_common.c
+++ b/drivers/net/hns3/hns3_common.c
@@ -205,22 +205,6 @@ hns3_get_io_hint_func_name(uint32_t hint)
 	}
 }
 
-static int
-hns3_parse_dev_caps_mask(const char *key, const char *value, void *extra_args)
-{
-	uint64_t val;
-
-	RTE_SET_USED(key);
-
-	if (value == NULL || extra_args == NULL)
-		return 0;
-
-	val = strtoull(value, NULL, HNS3_CONVERT_TO_HEXADECIMAL);
-	*(uint64_t *)extra_args = val;
-
-	return 0;
-}
-
 static int
 hns3_parse_mbx_time_limit(const char *key, const char *value, void *extra_args)
 {
@@ -341,7 +325,7 @@ hns3_parse_devargs(struct rte_eth_dev *dev)
 	(void)rte_kvargs_process(kvlist, HNS3_DEVARG_TX_FUNC_HINT,
 			   &hns3_parse_io_hint_func, &tx_func_hint);
 	(void)rte_kvargs_process(kvlist, HNS3_DEVARG_DEV_CAPS_MASK,
-			   &hns3_parse_dev_caps_mask, &dev_caps_mask);
+			   rte_kvargs_handle_hex64, &dev_caps_mask);
 	(void)rte_kvargs_process(kvlist, HNS3_DEVARG_MBX_TIME_LIMIT_MS,
 			   &hns3_parse_mbx_time_limit, &mbx_time_limit_ms);
 	if (!hns->is_vf) {
diff --git a/drivers/net/hns3/hns3_common.h b/drivers/net/hns3/hns3_common.h
index 7b3f96b01a..967cde9e39 100644
--- a/drivers/net/hns3/hns3_common.h
+++ b/drivers/net/hns3/hns3_common.h
@@ -9,9 +9,6 @@
 
 #include "hns3_ethdev.h"
 
-#define HNS3_CONVERT_TO_DECIMAL 10
-#define HNS3_CONVERT_TO_HEXADECIMAL 16
-
 enum {
 	HNS3_IO_FUNC_HINT_NONE = 0,
 	HNS3_IO_FUNC_HINT_VEC,
-- 
2.53.0

