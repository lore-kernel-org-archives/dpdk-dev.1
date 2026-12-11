Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3B5606A329
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VxbqP/I1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 26A354326E;
	Fri, 11 Dec 2026 19:49:39 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 3895342DFA
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:27 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so566729b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014966;
 x=1797619766; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FTjlrLJAPe2OUXG3zenaQx1R+2cVzCA/8CgkRRBz8i0=;
 b=VxbqP/I10puHANlH/vq7roCEDjxWVaGyrXV+bPdeAetBa1Bz1jemrueAr5SLgDKaFk
 7BPobQZr9XFWmawYWXJJWJMrhTMOdYGs8qlt9Pc3k15IpZdu8I3Q5wlEHJS1mY7NnXNx
 JQp4rs4JPynkOPugl9QbuBnM+rwuEZPBP9/5TChg3MXDLDZAx02Xl5q0nwEmPvu03cNG
 ByhrO9NcVeRZfDEg1fMdnfobTm1RG8PnaMjvuMV5rpumRgU0t4wSv1tOFSEowQLkjvHd
 hnzSehYg7bma9MECsI476pNx1Kl55wHWj5/3VwzpO0JdpBKI6Hkq5MRp9dJZhz/VsEJ5
 9H8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014966; x=1797619766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FTjlrLJAPe2OUXG3zenaQx1R+2cVzCA/8CgkRRBz8i0=;
 b=taBuB78lE1G90OcR6Ou9Ud5oMAE9SvMXlJra2nHtkpYmsLP/vTKfGGRksoCTTIq0Ja
 YgaKtOQVdaPeR4uBfHVMBWeCojRnqjSqCv1HOqHFPVBOSIpHmFP42GSI3VNPgmh5Fbx7
 m5qQjKJG4F2bsFbbUl2BKw1I7EwpP88DhBaKc6UG/Zf4whOA99DMbaeX01syJ9lztOuY
 qEB3Z6U5nfBBGkbaN/ngeB60J82bwhC0T9OcmFy/vLS1M52UOv24/SbtmTKiNX+pjrpY
 4Feku/gMZAkq4ZaKAhyrShIzYspmgF2fZS0WsPcazV+N57G2vsJojORh0WaBbMg/Ypwo
 jHgg==
X-Gm-Message-State: AB4q+uGvEwSKFL65MM6TO6qRydQNJ0ssYb7BLpaO8iLI7ukgMVACzWHq
 daaQyGjfHk/WKf1NBQKO9Y45w2M82xIlWqJzXaf8lmHExoZdM+Fr+k5OxxtAymQZuPGPKnhcPWR
 1PDFd6nA=
X-Gm-Gg: AZFdTZek1MAJGZnoSx9lkQHEmGPPhfSwdgWy3yE9CJn/xstwUVZaNv0rksiBdhKqcjj
 ThLk+NTAF4VTxS0WX5a+Loo+LXtr4g73F+RW1Wefka7EclRXMVQVFyJtjKkbMjy9j95vOO/1lMH
 wbPA33tXAYSepYXnWs7qEDK93IOy+7p9Pfe3e4tg1elaaTSGl7HTPwAdedzaKhbfg4DUM6luFjp
 FKKdRf39EczrouHj8ZSniJ02hGOuUEwjrh+CEioH9PihUvXjm0xdn4i72aXYTr9De1zaVPb5dtX
 /owjzu6UG9crDwQmmU/5DRPlZPsFrjb/e9AfFPCuqS5/KknFe51RJbJdeGJ9SJK1f8hEEqk+49O
 HubRa2U4F9U0I2w+yBSfFVj+MVYuksA0Ft95N/vZBgmN9Qk3X0AboDwM7mzkNTgD8UcTJ66qOdn
 nSf0HM0uofg4HHxBs1eUlVjM0VaGU/p4SUwaUt+ISEY7ufv9NH5saErmurwDDUsDUkgElgHVzoK
 4L+yvpxj5SID1fTrXmNxyGOL2xZcgKJJQIHJ4vsaxVi7H65reNlwAXcJVOnd7AxNMjRwWcwGTIN
 nkYeWgNbi6xAe3cO1lt2TOWfTRqN9X/rlWlCVcHZlkI4DvGDgHvph1+GwA0P2c++Quhh
X-Received: by 2002:a05:6a00:3c88:b0:8e3:8263:7ccd with SMTP id
 d2e1a72fcca58-8e7c69fd371mr3773359b3a.15.1797014965718; 
 Fri, 11 Dec 2026 10:49:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Xingui Yang <yangxingui@huawei.com>
Subject: [PATCH v7 65/69] net/hns3: use kvargs hex helper for capability mask
Date: Fri, 11 Dec 2026 10:46:20 -0800
Message-ID: <20261211184829.1063545-66-stephen@networkplumber.org>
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
Acked-by: Chengwen Feng <fengchengwen@huawei.com>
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

