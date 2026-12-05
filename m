Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A040C606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ap5tmUk5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 66F6A427E7;
	Sat,  5 Dec 2026 07:26:39 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id C5752427BF
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:32 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so1130971a91.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451991;
 x=1797056791; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IDZFDLXmi5Fc3QMzoJE8xTnsoZoQ6onfcJIeyYOxBTc=;
 b=Ap5tmUk5PVAJKQkIm1siuxWvwoYFQP2Jh0/T5tgUe4cAsyX2+8KGs6EpSjYJBSd3jg
 y+b1xuuHzziFVkdrkteeVG7sPJBSA0XCWu29OFQpo+RCoR9zbloNUI91I4LtAoGWuDw7
 Dlu+B6Q+uoMGsT7kYbqEpsvTlMS/2HDdVumNtFMY5gJe1msouwgJzpS7OORry3PnJIin
 PEP/ZlpudyZnv1RoRDAdgbWmHGlvFMKO6rKpCzCKvxFDsnEDt77OcNrfTXevF135We2t
 jizEKjpg1U4HAE0s+mSk07dvbpOz4SNiInfeJwuVPF4/WK7svlKDA5bbv7MM4a8xOBaS
 CxXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451991; x=1797056791;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IDZFDLXmi5Fc3QMzoJE8xTnsoZoQ6onfcJIeyYOxBTc=;
 b=PLgkUf6DMVkryIGxr2S+XT1bGGoEBK25n4/Ygz9kg5z23nxU/AexiEdet6/toISXVa
 hRsBj3DG/rqlDDPoK2yYNNtpPM6Z1EMm009JUJU80vyE7a5i+Fob3h4goAAZtSScbzdl
 96bXP7o/MBpVeJ3/jedcI826vEIsBvgagvaVWZZFWkx3Zo7mf/xbzBg1W2PEjmG+4Aa6
 0tlVGo6oFrj4PiuXHOZl52dHrhWwgDEtV8YRlekz+gc+u8E7yJYFpSW9euAUBANDKMfw
 OLcK6sR+6F75pE0Ts/Ekw4e98poKxH6nNobDRTFAA5n5wfv1473RtouDBwPZXds9+MH7
 KuPA==
X-Gm-Message-State: AB4q+uGI0MU8yzCO725XrVAm85tMIey+hnklSrQqbRZxBGYa5aIXshY+
 4de2i7ze4ZrjK/VIBF5QvslDCGuWzO5k/R2tRuNdwMsrbY3LJO3EaI8L3K7KbujwrWXKizC4PVr
 +Opl8jPI=
X-Gm-Gg: AZFdTZcnIf649W+6i4/x951+eX77U3JHHkd2xB2uwtpIeDXNZJbALmhxMxWtZKbRxZP
 QZv5VD4TxhtsJPrmD5pHAi5rpiDLuwoiCHKIpP9zPSiSVu3b2nOrDF39pnO/a6gmWGON78Zi+EH
 uCfdWsg0ZgnBYOkY1A2A/xZmRLnCvhoajsv+dHiwuNFfUuF0m0pAd3oz0nQbYfsmMvTVRrQohN5
 eB9pRurIThtpLu2d0C+b8Pol5INF3zHRffcga+70Bi/28MhTiWHUybdmKe/8HHd/XKtxCcPE8gi
 794TrvzcUjnrHvn2Eduf5kM2i1wSPuRwQAyn2tTILPUbqqm696jiD4js5eyYPINcEXzyB+4fP2A
 a7/XO56URWEF29/Ucz/XAhL++twmLR1KYZitgSHcH+tKgI4EqGe+jzAvtwzPsohNsTxKleqxWBE
 Uxli2ZhTpDldKYk1L+0u0g7I5th5pdcZvrLCRkXZMCc4enerEjxzx09ESt4CPQ0ydVosM9POrjL
 z2/VvRTln2zq1pTSkUa4ihFqT697CIPpx3NgMRH+SiiHGBdLqRrpcTCqDNOSi9eHrdTYkcj/zfM
 OKxyqgryDcKa+p0MokuK+iQ7++SRxmWIM4BL7DDkWCd13LElHlIGBvMuX+EXMhwWEqOL
X-Received: by 2002:a17:90b:2652:b0:3b0:a1af:e4fa with SMTP id
 98e67ed59e1d1-3b5e067a4aamr4058956a91.24.1796451991186; 
 Fri, 04 Dec 2026 22:26:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:30 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Sachin Saxena <sachin.saxena@nxp.com>,
 Vanshika Shukla <vanshika.shukla@nxp.com>
Subject: [PATCH v4 46/68] net/enetc: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:23 -0800
Message-ID: <20261205062551.19553-47-stephen@networkplumber.org>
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

