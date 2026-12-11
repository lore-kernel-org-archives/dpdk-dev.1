Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6B4606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DQc9/8aE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BB98742F0B;
	Fri, 11 Dec 2026 19:49:10 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 9950E40DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:01 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso689960b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014940;
 x=1797619740; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=DQc9/8aEh3iJEshYXYtRlHHlrNrYTRahjBKcCYYs442flzNaeEOJwh3B8ym/DvVCdz
 W5kexo3dU7KUTXGTyQOX/+nAQVrksXgiG7ZuKR3hy8YanQFlgmxaVcTX9/zwGOS8/b+Z
 CBhnz9W7F7mjv6kYUyFt31a7YJzJ10iBtaWL7i+ZLU7VzLsA3sqcE6862HsqExqlBvYp
 cKYu0VE8JBLz1D4Rl91afTdWHBLi+eDoh21FkOvf6Oa2HLxIYWeDqf5H1XbU215qAyZ2
 VbDecl5ZLWnx+1w62d+aydb75MdXbNpzeNsMtAjKNKEH3Rx0YF9hEQ9gDce2Lw21wl7A
 jChw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014940; x=1797619740;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GSGGPPDy8NXLk7a0gdObyYNYVMxeoN8U1+tKDorUjNk=;
 b=KnXYzLG+1aIjHOdUWEUjKmpaAvYKEOZaFT9IWo3T3l7Zx/0gDS6EsY5gC4HY+aBpgm
 FcXVLNqygC9qD1KeXX/z1E7vUDVo3FfUQQV8wWh9Rf8bXhv9yJRIPnkTKydBHa4DGLmj
 ScpAezZxX/a0npdtZgQALICeT1JJsevwoE9GawXGlidVfdoQ/oRcUYsc3FX3Y7A+FEvx
 dSvupve31olYrRbgUm+EHmNF+hti1WY4ERTM2ZiG+ESblvKF03T/W3rN00oGoXOjGbVn
 p0IGE9YDtaX2VfexxFToNCHf93IFOenB2lzVTSOZFIdBMPgUvKozWVxsJkleo7qj2uaz
 9eHQ==
X-Gm-Message-State: AB4q+uFSqTroNutJ35ZpFirBgORmaImjUVGZ2Bt88UoMgekkfgwrfsxO
 kH9eItesesppN57clBnPmuZlv5PVGoYnoXP+vvgBIZTRd6zN+Zk8uXt9nRY3vDOinVfa0bLvyuX
 V59GOVxY=
X-Gm-Gg: AZFdTZcUS6dTXzJZHOI1mW906jmEUWinV0CTEJDrCIBggq7luyfR2JUBFY71LB4pScl
 IFv3ZEd0Z1TR6tPTz02KS5n2mw9ugAgZHB/aqz8hHhYwjTAYzjb0SGySEMjciMTdn2uJVkyBmyn
 m2PdXNFIMapyA2RdKTcKnsLhmkac5iKM9bkIS3fKXBrymmGYn4QnM/lRd3hqm0b0pNFX8WOFZ0B
 4F/YLY4TSCspTCqAP/wBuhQSUJfcMbfoB7lwWulwGeg1luL94hKsUX54Qy2V6yJ5qeGKTujNAPg
 00IH50EFvxTD67gHgwwaV4f7C4J2DBRyIyN4t8skLqlUl0YnpIfCKL7fmCDxWtQBfayg5mlnvnj
 z/MtXVpsrMEWQCwBr+9me+9GxHIOUo9+3eH7ZVdy/msmDeymVt7O0r8Tsylyf4JXjwSgCqFPDT4
 nMwnYoCW4b8ESwy2gQt57GGFZfqyTxsv/7YZ1LG7GaemPNyD51QMefMPCIzW/Am2jViluyvuZou
 piFBcOwou2Ih044GLafJLoWeNVEDUTPstvfL49urfktDJvgmRyL1XbNbcv/9D42wQ0yAp3lIofb
 oAe3XQ1a62v1wL4jTfUZVj0XKOX6EbXBY15Ja843eGWCq0gV/JPqEvhlxNFCghLnCzU3
X-Received: by 2002:a05:6a00:b91:b0:8e0:89a7:201e with SMTP id
 d2e1a72fcca58-8e7c8a5a0a5mr3921620b3a.52.1797014940083; 
 Fri, 11 Dec 2026 10:49:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v7 34/69] net/i40e: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:49 -0800
Message-ID: <20261211184829.1063545-35-stephen@networkplumber.org>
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

