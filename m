Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04E4606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OfUyka1n
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AB6FF42E61;
	Wed,  9 Dec 2026 00:04:41 +0100 (CET)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 4E1C5406B7
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:39 +0100 (CET)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso3008045ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771078;
 x=1797375878; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=OfUyka1nSTfmJrlgO/418FSIF9SUJ3VBN8EXY3clWPZfMOGvDFvb45aptqI6jVd1HD
 c/x2dIkvsBrLwwv+eX1dZk2pSWIzSa5jmgyd64r0jLltE6FizWEr2jv3HOBanJNkFJNR
 librBfB0c5nLZVmEa59dK16dtFuGaZuwUm+YNEZ1Wm4b4FX/LQLEcOv5fifcy6U47hAg
 dhb0KZSG+8BNWIjxtbgsWm+j306Wck4E8ku3NQjitBtS04vUXkoAqL9naoKYR1s4Nzyf
 eVvA1x6KiR0n2mtd9QdUvX5oHkDT5O6B5/C5rzCVWwqP9ydnVaobkJlK8PbTlerYGWl7
 iBmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771078; x=1797375878;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=AXjDZDdvjw7kjkixnvdDzhghbRF9X+WDK5uroETUZar5xqU549m7MXKKrK62ZF+bRL
 DFfSgXkKYrtE9nV/M/Rar8OYfx9RAS3nvp0rXs0i2NWkZSRh+1r3NiSayq3K6u8c7pMO
 8aop9KMOv/WYhIGBcRuMLrsYVzGH7/pYaBaP4AFauBeNpkboTfFtcHCOHoYNz4S4XkRw
 bYQvbT6e4YpZLoemaBM4QL2h9wokVoKEMxSqKo1LuMF1yX/09HA4jUKgmaSn/1opqm4X
 YREnGji0nXl7427Rh5mmmlGsjBohmyXIosYmx28NuOQhCF8ILuyw/v08JDZMsAKPvHIi
 g93A==
X-Gm-Message-State: AB4q+uGDQFJbUWVKGpyBYyNakzz38nCIQzZWYFDzK4hUS+kTpSi4GFvA
 6D6ZaTT9WYT54Dcj6jJk0Zd02PIaPJj1wupDOYGYbjLaAKT+oYf9snTyDkPgCIVcnhqUslKY27S
 qPmr1kt8=
X-Gm-Gg: AZFdTZfnFMuooly1sgtZDeNUcrrbZu2OtRIGmlkkOsgWffMWIMmPjBB3gJNdAvMuX7r
 FFM9ItYZMdKDDvlIGdAbCNOh2XUXP1SbAEVN8WeGcpZB4McJ3eZACZADx2vSJ6wgUp8zEd2qSVk
 3KIp4PGMvsKfIFT1lVgINbnRDdnFzDxkbCQfkUjR0+UuvTQrdqxdHKVgDxRBol1TnXsyzE2zRGk
 /PZCyjIKGzMXROdoBUTG2S+agWhI4xZcJLoKxcPDzFbtfBZ6FgQlycHpZyD4C31+Mn88ftcjwKs
 hAA3bjBIYMdkMz3hnoRRr5Pc3pLcSrdVjoFU10CDdvL2nKS6MrwXZRvs+pYQ2jzE0rPJG/5fna4
 kBXhuG5phqRPuyTWQcpVuXWnI4+W07uKidTBKlcwwxJsHoJg9E5gJkPm2CmiLcBm40Tg2LBl166
 5wXvBz4y+tdjCDU/I64Q/ihaDwUGxcoAdeQplcwhPvCdJkKn6FAUuRtFICSSndMPx3a7vK2/mIE
 QzI62ZdW/TxxS9VI7VeP2OAPldPHMPMK8a4W3z2SqX/No2j23Vxpj9AiEivTd2vsH1Clc4pr0he
 6y3HnQl9fYyv5UmJnPTYVP4h6qPwH3iBlAaXc7KVt6sPuczRi0nyiUqfinCpYlWSi8+p
X-Received: by 2002:a17:902:e742:b0:2f3:fe85:1a2 with SMTP id
 d9443c01a7336-2f42c417407mr7870255ad.23.1796771077676; 
 Tue, 08 Dec 2026 15:04:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:37 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v6 33/68] net/i40e: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:17 -0800
Message-ID: <20261208230338.1352062-34-stephen@networkplumber.org>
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

