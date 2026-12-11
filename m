Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2B0606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mw8k4SII
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 24E3042F9B;
	Fri, 11 Dec 2026 19:49:23 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 7270542F1B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:12 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso597908b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014951;
 x=1797619751; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IDZFDLXmi5Fc3QMzoJE8xTnsoZoQ6onfcJIeyYOxBTc=;
 b=Mw8k4SIIYZnCq1bIftMFGeZRTe8IQvs5vNpvczkCXncctV4Bl1kiWv+OVM2DQym1Nf
 6cUPAVc1g0wkFiLEo+ChkTEwp8gaYfxjvB01HcdPaQrSDUafq5j/ga9sLypEY4/kpaIO
 sYMBC1v6KZNPcMHQOI7kn6gYhf4IBTePF/nGaNAxu/OZiBLOuNbzla6AJsfFCrXui8rw
 HEONREYczbM/uc2bU8YG5ImXRQFuc1D+K+0HjfN03T8GhSZiLyNx2xVXebwoW+Lf/b7J
 4xc3X4ysfltOMZTAyxE19Ny9S5dmZoxY7HtGGaYPB7XPBPOHU29/tVOYDqj5Ys3IGpQx
 gOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014951; x=1797619751;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IDZFDLXmi5Fc3QMzoJE8xTnsoZoQ6onfcJIeyYOxBTc=;
 b=Ky9YjZ+xR1aTgMP5HQMcIOswedDJiHIAvkSKldmIFAT13GJaozTENoL8l/kv7c0tmh
 K4k8pwZ8HQpgfZmghWHr4sf2NUjkvIN11gAL9bAECAMYhTCd5vma2i1DzFOsBp0sDplA
 pN0uaC5C0Nz459gzxwGQOgQ2wueq0FjDk39H0fnuhB/fICZcW/dMUusuc95mMvEmYK+S
 9AQcdSTy+XlFuQRbSkQqhmECj1Rk2FdlkoviCY3Y+IgQMFS3nJFAqslsYfNtvUjLQ/b1
 RUJ3NSOR7h5C3rSsdZc8HUmTi0ox5jCguN2P904zN+qLzJHPs+PSwchHGVMrjZp0rQ1x
 pL9Q==
X-Gm-Message-State: AB4q+uHzhFzrEPUQ3WlYfbKk+dLivzwFKGWVD5Z1ENuVRid5HMjCRRHo
 QOPztaV5BIxRpQje2lEMv9+ke+PHngIKNYneDNvZg4EBQ317KsFjTrJFVKNgz6s+1LJ/jyGC5Yi
 Dc3xXOug=
X-Gm-Gg: AZFdTZezJNgFg69R+Qkac9O/dpYxBEtH4k18aWfvghTfovicFkzp21vizkH5J5d3b1d
 wHPmmS6wylUrQlbx6vvuorwPSmqU8lNBWmSuMye0H8lALGkN2GShrfsWsHrBqctGXRy+MWSl6uJ
 ImTLlgVFSdt81O6n+0CzFYzEgtdsyYiOiuT4BmKf+kcj73QjZ/pKe1MvotulJW6dWjpMTR+SIVD
 wAZJDniLpNzJ/DHkla2qH2gr6f9Q1hx1NjiDAN3h9SywZksGVVOq1YkZq5mZ69TPbJ3deyTYTnO
 OOnL05bnnrPxcV/ci4pmRiKsIQ0n4TwI41UduSno6um7GCwHWb5hIEcvefH1a73YFsSVaC4gWUJ
 /O73WW1ZugSlbxLtESFfNJwWtTsNEINGG5NMefQbWxYm23zfcONwwKqU+R53ib/EcVOlFQ3hCeu
 USsZgIWElFz2Il4r5V+6WCyoHBja2xSifwI6rmYPTJHU9f+OwMAKycQ0l0TS7Xv+5shEOhRx20t
 J3bnNpz7RMQ5FYRKWh503U6dCxghWsnLehwX2+K84aH6q8+yN1xi9A5UhmzF6cUddUqvySnZHL6
 fDHRyXETf/O21vSMD8V7VwJkmuvV4uaj4qVZvfklfm9LAyX5ARXmYRiYh/HXUpa2eijU
X-Received: by 2002:a05:6a00:4b0c:b0:8e1:40a4:f0f2 with SMTP id
 d2e1a72fcca58-8e7c76ce5bbmr3532297b3a.22.1797014950652; 
 Fri, 11 Dec 2026 10:49:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Sachin Saxena <sachin.saxena@nxp.com>,
 Vanshika Shukla <vanshika.shukla@nxp.com>
Subject: [PATCH v7 47/69] net/enetc: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:02 -0800
Message-ID: <20261211184829.1063545-48-stephen@networkplumber.org>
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

The VSI timeout and delay arguments are parsed with strtoul() without
checking the end pointer, so a value such as "10abc" is accepted. They
are also assigned into a uint32_t before being validated, so a value
above UINT32_MAX is truncated and only rejected if it happens to
truncate to zero.

Report the offending string rather than the truncated value, which was
not meaningful once the conversion had failed.

The nc argument used atoi(), so any unparsable value was taken as zero
and silently ignored. The vf_link_legacy handler did validate, but only
to store a value in 0..1, which is what rte_kvargs_handle_bool() does.
Use that for both, and update the parameter strings to say 0|1 rather
than int.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/enetc/enetc4_ethdev.c | 13 ++++--
 drivers/net/enetc/enetc4_vf.c     | 70 +++++++++++--------------------
 2 files changed, 33 insertions(+), 50 deletions(-)

diff --git a/drivers/net/enetc/enetc4_ethdev.c b/drivers/net/enetc/enetc4_ethdev.c
index 199cd45ee5..efa7d9abb2 100644
--- a/drivers/net/enetc/enetc4_ethdev.c
+++ b/drivers/net/enetc/enetc4_ethdev.c
@@ -151,14 +151,19 @@ static int parse_txq_wrr(const char *key __rte_unused, const char *value,
 }
 
 static int
-parse_nc(const char *key __rte_unused, const char *value, void *extra_args)
+parse_nc(const char *key, const char *value, void *extra_args)
 {
 	struct rte_eth_dev *dev = extra_args;
 	struct enetc_eth_hw *hw =
 		ENETC_DEV_PRIVATE_TO_HW(dev->data->dev_private);
+	bool nc;
+	int ret;
+
+	ret = rte_kvargs_handle_bool(key, value, &nc);
+	if (ret < 0)
+		return ret;
 
-	if (value && atoi(value) == 1)
-		hw->nc_mode = 1;
+	hw->nc_mode = nc;
 
 	return 0;
 }
@@ -1636,5 +1641,5 @@ RTE_PMD_REGISTER_KMOD_DEP(net_enetc4, "* vfio-pci");
 RTE_PMD_REGISTER_PARAM_STRING(net_enetc4,
 			      ENETC4_TXQ_PRIORITIES "=<string> "
 			      ENETC4_TXQ_WRR "=<string> "
-			      ENETC4_NC_MEMORY "=<int>");
+			      ENETC4_NC_MEMORY "=<0|1>");
 RTE_LOG_REGISTER_DEFAULT(enetc4_logtype_pmd, NOTICE);
diff --git a/drivers/net/enetc/enetc4_vf.c b/drivers/net/enetc/enetc4_vf.c
index 6eb1e5d760..421b9ceab1 100644
--- a/drivers/net/enetc/enetc4_vf.c
+++ b/drivers/net/enetc/enetc4_vf.c
@@ -22,7 +22,7 @@ enetc4_vf_get_devarg_nc(struct rte_eth_dev *dev)
 		ENETC_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 	struct rte_devargs *devargs = dev->device->devargs;
 	struct rte_kvargs *kvlist;
-	const char *val;
+	bool nc = false;
 
 	if (!devargs)
 		return;
@@ -31,9 +31,9 @@ enetc4_vf_get_devarg_nc(struct rte_eth_dev *dev)
 	if (!kvlist)
 		return;
 
-	val = rte_kvargs_get(kvlist, ENETC4_NC_MEMORY);
-	if (val && atoi(val) == 1)
-		hw->nc_mode = 1;
+	if (rte_kvargs_process_opt(kvlist, ENETC4_NC_MEMORY,
+				   rte_kvargs_handle_bool, &nc) == 0)
+		hw->nc_mode = nc;
 
 	rte_kvargs_free(kvlist);
 }
@@ -108,40 +108,14 @@ enetc_crc_calc(uint16_t crc, const uint8_t *buffer, size_t len)
 	return crc;
 }
 
-static int
-parse_vf_link_legacy(const char *key __rte_unused, const char *value,
-		     void *opaque)
-{
-	struct rte_eth_dev *dev = (struct rte_eth_dev *)opaque;
-	struct enetc_eth_hw *hw =
-			ENETC_DEV_PRIVATE_TO_HW(dev->data->dev_private);
-	char *endptr;
-	unsigned long val;
-
-	if (!value || *value == '\0') {
-		ENETC_PMD_WARN("Empty value for devarg %s, ignoring",
-			       ENETC_VF_LINK_LEGACY);
-		return -EINVAL;
-	}
-
-	errno = 0;
-	val = strtoul(value, &endptr, 0);
-	if (errno != 0 || *endptr != '\0' || val > 1) {
-		ENETC_PMD_WARN("Invalid value '%s' for devarg %s, expected 0 or 1",
-			       value, ENETC_VF_LINK_LEGACY);
-		return -EINVAL;
-	}
-
-	hw->vf_link_legacy = (uint8_t)val;
-
-	return 0;
-}
-
 static void
 enetc4_vf_get_devargs(struct rte_eth_dev *dev)
 {
+	struct enetc_eth_hw *hw =
+		ENETC_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 	struct rte_devargs *devargs;
 	struct rte_kvargs *kvlist;
+	bool legacy = false;
 
 	devargs = dev->device->devargs;
 	if (!devargs)
@@ -152,10 +126,12 @@ enetc4_vf_get_devargs(struct rte_eth_dev *dev)
 		return;
 
 	if (rte_kvargs_count(kvlist, ENETC_VF_LINK_LEGACY)) {
-		if (rte_kvargs_process(kvlist, ENETC_VF_LINK_LEGACY,
-				       parse_vf_link_legacy, (void *)dev) < 0)
+		if (rte_kvargs_process_opt(kvlist, ENETC_VF_LINK_LEGACY,
+					   rte_kvargs_handle_bool, &legacy) < 0)
 			ENETC_PMD_WARN("Failed to parse devarg %s",
 				       ENETC_VF_LINK_LEGACY);
+		else
+			hw->vf_link_legacy = legacy;
 	}
 
 	rte_kvargs_free(kvlist);
@@ -2012,28 +1988,30 @@ enetc4_vf_dev_init(struct rte_eth_dev *eth_dev)
 			/* parse optional VSI-PSI timeout devarg */
 			val = rte_kvargs_get(kvlist, ENETC4_VSI_TIMEOUT);
 			if (val) {
-				errno = 0;
-				hw->vsi_timeout = (uint32_t)strtoul(val, NULL, 0);
-				if (errno != 0 || hw->vsi_timeout == 0) {
-					ENETC_PMD_ERR("Invalid VSI Timeout value = %u",
-							hw->vsi_timeout);
+				uint64_t num;
+
+				if (rte_kvargs_to_uint(val, 1, UINT32_MAX, &num) < 0) {
+					ENETC_PMD_ERR("Invalid VSI Timeout value = %s",
+							val);
 					rte_kvargs_free(kvlist);
 					return -1;
 				}
+				hw->vsi_timeout = num;
 				ENETC_PMD_NOTICE("VSI timeout set to %u", hw->vsi_timeout);
 			}
 
 			/* parse optional VSI-PSI delay devarg */
 			val = rte_kvargs_get(kvlist, ENETC4_VSI_DELAY);
 			if (val) {
-				errno = 0;
-				hw->vsi_delay = (uint32_t)strtoul(val, NULL, 0);
-				if (errno != 0 || hw->vsi_delay == 0) {
-					ENETC_PMD_ERR("Invalid VSI Delay value = %u",
-							hw->vsi_delay);
+				uint64_t num;
+
+				if (rte_kvargs_to_uint(val, 1, UINT32_MAX, &num) < 0) {
+					ENETC_PMD_ERR("Invalid VSI Delay value = %s",
+							val);
 					rte_kvargs_free(kvlist);
 					return -1;
 				}
+				hw->vsi_delay = num;
 				ENETC_PMD_NOTICE("VSI delay set to %u us", hw->vsi_delay);
 			}
 
@@ -2207,7 +2185,7 @@ RTE_PMD_REGISTER_PARAM_STRING(net_enetc4_vf,
 			      ENETC4_VSI_DISABLE "=<any> "
 			      ENETC4_VSI_TIMEOUT "=<uint> "
 			      ENETC4_VSI_DELAY "=<uint> "
-			      ENETC4_NC_MEMORY "=<int> "
+			      ENETC4_NC_MEMORY "=<0|1> "
 			      ENETC4_TXQ_PRIORITIES "=<string> "
 			      ENETC4_TXQ_WRR "=<string> "
 			      ENETC_VF_LINK_LEGACY "=<0|1>");
-- 
2.53.0

