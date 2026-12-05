Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7C9606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sXG+2lCg
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 48F19427D9;
	Sat,  5 Dec 2026 21:53:06 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 72E2A427C5
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:04 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b41188c8b9so1179655a91.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503983;
 x=1797108783; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=sXG+2lCgLtdsAnZTGEheg4ycoVNl8Hok3PJC2uY/EmcWZ/2rarSk+BuZqA0zAA6jLM
 Xyrv/uQWixBeEpIV6dLtFp8vaT9onx1QDl32DWrHM/KB/NP932QOxzEnQs4UQBdT7+ce
 r3dZylKkh+X1Z601Qi6145LIq+szULOotKm0vFmpM+QsoZRIRhz2qwUJJ4xAUPndQ4pg
 +3NxWjcH2lE311CQUtL3gNCRVgHnmM6ldJPSQHsxLH7oHRM4qOna0WBjkyVME4y80uO7
 T19kSdV9J2dcb9o7D9sgmv74GRqfJ59UnxKWruErRxUEj8TXzY2RWvdg1Mpt4mPQH3rk
 VulA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503983; x=1797108783;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=cZmWJCLfEDePovfv8r9s+m4d91bsosLI8xSKN+xYh7BpzDGJHohID+VERDg4c+n0+f
 IdpEy0/KYcOlanhYKv9zvuSQzvvXbo8gUQo15Rlui/co29s2OQWDWpWAwgIb1zZRewje
 YEflKO77GAlx8g+nvLPW9YB6ATSvui8mJDLZ0gDhYJQro2w0/PVOEmddIpVvAFTDih13
 LBk/Z4jiwjGqD4eOFuEnWy3F0qsOA+7Ga1HndWfqxlTAi68UD6HeI6/vZl86PeYY7M2w
 hVrpfyhq8Gioi5u4ochGRRcD95m1YX/y2qBGe9RQda9LHJGZpZB1QfC/M8bVBuRpVieK
 vyNg==
X-Gm-Message-State: AB4q+uHwCiICaClYpDlcHrwOIAYwkriwCEiXdgz2S5uLTv4XHkiosOpI
 6OBozCzzPay+ohrP3tbxBzehopnNbhCHkY2HzfyjSA8bFQqK1b1QzSEkmXt3hexHc908vu21Oqd
 +c1zC
X-Gm-Gg: AZFdTZeUNQLi7QJ6CXFjPexTkUCOx2zeQaU9wYLyla7G2T+cXVtVvkl1JE2Y0n8TwDx
 AbYMbfH9bdm1v2EsUVJFVeWPyKq83vghKUHWLHrYY/KLqvgWq1hOCb8uopTUZs4Z3OiroZYEayw
 GXRejdjlR++piNy+4vssbWivMvOyRMwupp56WiZFaaFiBE40IZsVVhfGDKbbQn9Ngq2HnOu1ibn
 5pNCvwkynsfw/ZFLDfhAMADFNQgtUV4Y658oYGgcnOrzToq+LlXkfvqN3i7ct8/AbGFO94E9uax
 FhGJo/Ne3P7raa7x34EZ3XcdhHOyxy8X38Wk4Xmo0b47R2X72f3PZcpWMQgd4mqFU+0RPEUC2Le
 uls6L0oB3H084iz7VSIKo7j7CuN2zsGnRbcW4UK+l8ZKDTXx9vPZb/NbtSu+kffalGNApcADjNG
 flnAVboHvYKzph/1gUTN1tzC8Iu9ZsSrJJFjEvC6nXWqEyDBcQnXO57c4yhUKUiRB/4KxcxyQgk
 n2zQZRas1wHs9O7Z/a0KNV0f1P2Avqlg0xMbOVIheiYiqVfUyh9B4MH5Lm+fmjGQNmzDlEraejU
 MoCdlW5coQKQtGrqvyJBpTQVL5JH93nr4rquPjT3yn9P8fZ4eEffTl/D8u8ZWN0wlh2Esg==
X-Received: by 2002:a17:90b:288c:b0:3b7:e592:9817 with SMTP id
 98e67ed59e1d1-3b7e5929832mr396744a91.34.1796503982974; 
 Sat, 05 Dec 2026 12:53:02 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:02 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v5 33/68] net/i40e: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:04 -0800
Message-ID: <20261205205221.1131118-34-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

Replace the open coded errno and end pointer checks in the multi driver
and VF queue number handlers.

The VF queue number handler also used base 0, so a leading zero silently
selected octal. It is now parsed as a uint16_t, which is the width of
the field it feeds, so a value above 65535 is rejected outright rather
than warned about; anything in range still warns and returns success, so
that a later valid instance of the same argument takes effect.

support-multi-driver is a boolean and the field behind it is already a
bool, so drop i40e_parse_multi_drv_handler() and point
rte_kvargs_handle_bool() at the field.

Note that a value other than 0 or 1 used to log a warning and carry on
with the default. It now fails the probe, like every other malformed
devarg in this series.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/i40e/i40e_ethdev.c | 45 ++++++----------------------
 1 file changed, 9 insertions(+), 36 deletions(-)

diff --git a/drivers/net/intel/i40e/i40e_ethdev.c b/drivers/net/intel/i40e/i40e_ethdev.c
index 73627e0739..4f7367569b 100644
--- a/drivers/net/intel/i40e/i40e_ethdev.c
+++ b/drivers/net/intel/i40e/i40e_ethdev.c
@@ -14,6 +14,7 @@
 #include <assert.h>
 
 #include <rte_common.h>
+#include <rte_kvargs.h>
 #include <rte_eal.h>
 #include <rte_string_fns.h>
 #include <rte_pci.h>
@@ -1102,33 +1103,6 @@ i40e_init_queue_region_conf(struct rte_eth_dev *dev)
 	memset(info, 0, sizeof(struct i40e_queue_regions));
 }
 
-static int
-i40e_parse_multi_drv_handler(__rte_unused const char *key,
-			       const char *value,
-			       void *opaque)
-{
-	struct i40e_pf *pf;
-	unsigned long support_multi_driver;
-	char *end;
-
-	pf = (struct i40e_pf *)opaque;
-
-	errno = 0;
-	support_multi_driver = strtoul(value, &end, 10);
-	if (errno != 0 || end == value || *end != 0) {
-		PMD_DRV_LOG(WARNING, "Wrong global configuration");
-		return -(EINVAL);
-	}
-
-	if (support_multi_driver == 1 || support_multi_driver == 0)
-		pf->support_multi_driver = (bool)support_multi_driver;
-	else
-		PMD_DRV_LOG(WARNING, "%s must be 1 or 0,",
-			    "enable global configuration by default."
-			    ETH_I40E_SUPPORT_MULTI_DRIVER);
-	return 0;
-}
-
 static int
 i40e_support_multi_driver(struct rte_eth_dev *dev)
 {
@@ -1157,8 +1131,9 @@ i40e_support_multi_driver(struct rte_eth_dev *dev)
 			    "the first invalid or last valid one is used !",
 			    ETH_I40E_SUPPORT_MULTI_DRIVER);
 
-	if (rte_kvargs_process(kvlist, ETH_I40E_SUPPORT_MULTI_DRIVER,
-			       i40e_parse_multi_drv_handler, pf) < 0) {
+	if (rte_kvargs_process_opt(kvlist, ETH_I40E_SUPPORT_MULTI_DRIVER,
+			       rte_kvargs_handle_bool,
+			       &pf->support_multi_driver) < 0) {
 		rte_kvargs_free(kvlist);
 		return -EINVAL;
 	}
@@ -4581,15 +4556,12 @@ static int i40e_pf_parse_vf_queue_number_handler(const char *key,
 		void *opaque)
 {
 	struct i40e_pf *pf;
-	unsigned long num;
-	char *end;
+	uint64_t num;
 
 	pf = (struct i40e_pf *)opaque;
 	RTE_SET_USED(key);
 
-	errno = 0;
-	num = strtoul(value, &end, 0);
-	if (errno != 0 || end == value || *end != 0) {
+	if (rte_kvargs_to_uint(value, 0, UINT16_MAX, &num) < 0) {
 		PMD_DRV_LOG(WARNING, "Wrong VF queue number = %s, Now it is "
 			    "kept the value = %hu", value, pf->vf_nb_qp_max);
 		return -(EINVAL);
@@ -4599,9 +4571,10 @@ static int i40e_pf_parse_vf_queue_number_handler(const char *key,
 		pf->vf_nb_qp_max = (uint16_t)num;
 	else
 		/* here return 0 to make next valid same argument work */
-		PMD_DRV_LOG(WARNING, "Wrong VF queue number = %lu, it must be "
+		PMD_DRV_LOG(WARNING, "Wrong VF queue number = %hu, it must be "
 			    "power of 2 and equal or less than 16 !, Now it is "
-			    "kept the value = %hu", num, pf->vf_nb_qp_max);
+			    "kept the value = %hu", (uint16_t)num,
+			    pf->vf_nb_qp_max);
 
 	return 0;
 }
-- 
2.53.0

