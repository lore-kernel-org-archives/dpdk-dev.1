Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7C0606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k/FzWmL2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 45339427A2;
	Sat,  5 Dec 2026 07:26:28 +0100 (CET)
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com
 [209.85.216.51])
 by mails.dpdk.org (Postfix) with ESMTPS id 0CCC740DCD
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:22 +0100 (CET)
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b5e1644e2fso666295a91.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451980;
 x=1797056780; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=k/FzWmL2Srii9HqHKDrDjNcF7sewlS/QJQj7szIkU3FKbQItsNrXzHdICk6gOeH/0P
 qDnjcKLLJfeGu+QhHuA0phD+SmhGaL09nvy6hy4ZQH2rEBE6bn8wT9x8hN5eOCc78Pqx
 FmaVMUp4c4KPsOOiG7oYfqOsPo2c6vnt619TP8izo2g450nOogtXLITxVe5sjlvHmsLa
 2kYpIrbL1pZdZ3Aln7rQD0Q/j96inZ0FfbSgCD31+md8zPYALz159FVE43MvCUNuNmlu
 u+g2Mb1mFcaaBAg2UylD6bFDFR/nNSgFY1uCu60eKpMGJe1XoUJdBJF6fhP4ihH6CTI2
 JLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451980; x=1797056780;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=pjRt+WEpxkuLUV7EQFu/EhxQixgF6EJuXvn0J03WLGQNT+3V+L7Y6FEQ108ofc4WNR
 0Dh1X0LLooEbqrpSqO0oUpLARzJ3E2d6dDCfxKvos6k0tsTf/bcrrWgo4O1rCvQze9YW
 Md/QZ2Y9pxnsLuaJjmcsGmi7UrN6uZqPo/M0lCateGI+7yLL/s9KTK9/x5tBB5+skmQY
 NhaSzBdFmUQme1fe9QRlyQef88j+og8834cwHf8b4QOGVoJ5PM0kq2sfnCICtBrgD+0p
 BcE1HqDMF+Cy1WAThIkEWz6oyQGIaeN7s6Dj0OjqiTMo2RHdg4gStU6EEiTKvsiEgnay
 j9wg==
X-Gm-Message-State: AB4q+uGA4wbR3y6nDmF6Fgo/o0wCVxFEseg8JDsxL488Ys/c64+AQrNK
 UAB3lDrMqooYQsPYE1xKr1wLjvpeE3XVv7xfrdaj9y6jOZdnBj/o8slkQcot5g8kP3yJXP45zdo
 Zeh0uClg=
X-Gm-Gg: AZFdTZfj4B+E6BegisPeRw6ZIxFDMkg0NXMme1QCBgbjb5LrutP5SsbZb2S4dVvEl0+
 5Ig9ZvBSWt8heToGL3x/JtsIvP+SWNGl33D7FEhA0tqWYEfT7/yi4iXAbVP6k1AY1Zckq/0W06W
 nT8lVHlLdtTl7kTHtIM4jtGpwX89t4WEOOjSSB/f+85Z236h5PkdRAxS0UGysz3JVHE4nS+hBZR
 0hWEWklcZNk4NT7OzlyCARlD5Nx7sovylGbmJi4Vr7xr5UtnIb8U8R6T7Jw8kYgr1RmWAGY2QAP
 A9H8d2kyiKvHbo6Sg4FXSKI0XuWznnGuFkZQH/DpywOLwXUXecm9uMKjjRwAQ2V9/zSIFrLYqkm
 FIWFwNPyckWduTnv5fCai6oSjdjw65PKIIfypKU/BRn5bC7Hfe1nDbHizSWoeaTCVryR6khOQa1
 Zt6kXhbGEE614x8dX9SvTA6ZKKmu+qpTscNjviSvSafb7irgPUDJbXnXTArQ33oayJnk66mc/6l
 ZduabA4W/jQ5P36cM0+F4Om2JCCyr1XZLGup87jCgvk/YZbllwFUcXtHiY7pkSpIZFEncWghMcG
 v0Ae+UQZ4yC3VHvYPVBJnLAamJ8ak0HYIUtecWz5w5j1zcRimuqS4vpQUd4XNIdSZhxj
X-Received: by 2002:a17:90b:37cb:b0:3b4:7ef:e265 with SMTP id
 98e67ed59e1d1-3b5e063f442mr3627398a91.57.1796451980383; 
 Fri, 04 Dec 2026 22:26:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v4 33/68] net/i40e: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:10 -0800
Message-ID: <20261205062551.19553-34-stephen@networkplumber.org>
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

