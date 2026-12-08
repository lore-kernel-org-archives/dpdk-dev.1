Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D5C606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MjE8q6rF
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D92FE42EF9;
	Wed,  9 Dec 2026 00:05:22 +0100 (CET)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 0003E42EFA
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:21 +0100 (CET)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f11330e550so2466315ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771120;
 x=1797375920; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FTjlrLJAPe2OUXG3zenaQx1R+2cVzCA/8CgkRRBz8i0=;
 b=MjE8q6rF5j6wjgO5bkbNoRliOHYIYcsGOvCoLV702e9ZaBoo44pBhr21+HmKnvEq3D
 GiPnLOILMnNaEAINJ9n/tkXAnb9UZKUx0eK6SjcTvWm2zv+7UfeeMspmtZIGvCNA3TgR
 c/+LczHteytZbJEwLuJkKx1xuy9bO3bmQ5mbudiQRBM0mNZHKtMq2GkInTbTO0ihONVv
 o+Zh/BbPNcbZy29tYWoXL2PGuGBpMWG4wbneO7jeCeApPDYDbw+PuLRhsPyWQrJKRD9q
 2ut7jk7HlYd2SIypDj1dU2KYmKE1ufyJP5xwmhaENEIIybNrbOuDSwj2qj1uI5erMaJO
 cEnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771120; x=1797375920;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FTjlrLJAPe2OUXG3zenaQx1R+2cVzCA/8CgkRRBz8i0=;
 b=Z482cBIWKorSu17fCsYR+180grpL7jtUhHi3NZBzQs9Xfjanyq6iPp1TIj3bRThtGk
 Y25eIFMtQV3ri8Ki+bC+NrikSvCmMmtixmXJNLTV73MvWzkspWvZT1LghOLt4MvlTbLl
 A3umoAYlMdA3rgSvbGjgKD53Z2KiGBVDU85+K0/f7PSRMtS6RRsugfOIQUDvF+v8oxPe
 /XY/PKhzRB4ZXaCYhuUOTD8amPvttlJ6PytGqbqwbDLR/JwUKpAZNHUYEK3+U3zIQwdX
 CtjCY74H/LToHoX/rQuRKK0ImfcDX+q5G1wa4e2eOVbEX7UGf+ifeE/bB9m2rb9T0/h/
 MHOQ==
X-Gm-Message-State: AB4q+uHrTkqqLbBb1F3KWP91nhywnOEt8lXwChch3khN8DdZp1VUqllR
 7jiAbclT3CXIn5oEkpvWhiSIVgKpH00F1QXRVs3fMF9oIXyNswmb2pFcn+MyeHxR/Aha0XaS/Ft
 0iBdtIi4=
X-Gm-Gg: AZFdTZfLchXn9dgUOhqNvkYBlKUKq6zlujbajaNPzz0c6NK52TxV6wLIOFOdf3Lp1/e
 faM6IrrMET2N8Jb3t2YDCSO3GZGTpam7gM7TVSApMYn+d451lDx7ErjYKScMyNFWnDFQamnY+YN
 c6CrK83bzgxoWpPQSPl5v42qz6Z/zT2HDrnQDHs87UV5V/ZdFgNN7s1WP3mxzTfExfaI2CzDCCq
 jl24hyxD+dbqtH5JAY0nJmYafLOKb0fQYihvacXG/gtQbH60W6TKis70PScOWhQ8xT9DEBx9uGe
 QCoy+JJbRi832B818U3IR+BG41qR20RY+U4JpldHBRo4/By/Q10VFhfVvdP+LJcRWHv2AttXUiY
 tCN6yW1qk9p9JdW7S9sPgOTqXjPYGQCpXqkuc5O5yyBh3eRNEHWViw97olbALXlFk5eZ1jGNzxR
 8yPjlxV7OB/9j+wiw2qeEh8sL6atwL30IzqUd9t8VSROGBxYjMwskgfYWj4iJw9hNsct5rkjzTf
 eqIu8Jlv5T2xCQqtOcCXleRrkygZCUWA0QNkjYfsOh+dt4wtKtaYilvQ7VjwjV/nuXRPLqgjsxG
 tLgt9n3AGBL17icz3jU76NH9dj9a9cukSws7cQtqXEgH0F4mGTa7/Gzn2h34aQVIk75t
X-Received: by 2002:a17:903:2446:b0:2e9:7ff5:5459 with SMTP id
 d9443c01a7336-2f42c421e4amr8003715ad.15.1796771120372; 
 Tue, 08 Dec 2026 15:05:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Xingui Yang <yangxingui@huawei.com>
Subject: [PATCH v6 64/68] net/hns3: use kvargs hex helper for capability mask
Date: Tue,  8 Dec 2026 15:02:48 -0800
Message-ID: <20261208230338.1352062-65-stephen@networkplumber.org>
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

