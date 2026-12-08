Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C9B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z7l0xLDN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DAC3042DB0;
	Wed,  9 Dec 2026 00:04:24 +0100 (CET)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 6AA1842D9F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:23 +0100 (CET)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2efddf749e5so7215485ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771062;
 x=1797375862; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=Z7l0xLDNi21rj6tUpumaXCsbGVqYRkTq+pGG1fEggKQ5vTT/P9Q8MX9h/rNjGZ63gw
 PKsZuYr2LdSaP/ps30G7eYQzUIexUq5ySGXaeGnHlt9HOXzaXpBKluOr0Wr+oTbg2EyF
 acRGsOWJkvc7fjyA5MvE9g6ohVnr0CIXbgIQzFsPwAO3IHPBog8IdyDV3LmKfHvna3vA
 YprJ0D365PNWuM0taMDCrdP82k8m16tsQU7VygJYgjwGwxDfbNEx49ZkIEMz0HeK/U5L
 HHKIELhp+cClNiVc1lWhy9Y8vKsV8BBO89b0fB9ZoRxWs0QECXz2lMDBRQxHikZapUQ9
 qBLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771062; x=1797375862;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=ixOtf/n5y5sm71mR8jPSYBFNLg+LVn59HuvQbr8jjpGQJkCt1A5YxzszvggHbDOJ4n
 1I7KWxVkrkkDnOCwqhhImLhGsXQivnMOVmgYyq55b056JR3O+avNEur1loWd5i3IdPiR
 0YsIARAIS5OpK+cTcqRO/4DqwTz6gvSo4iRtDGu/QsTjBDZHmnIbg1uC2J2IbZKT+vEk
 xX/++B/1GAiAwKp9cBbNvMRPMUWBqT2oZrYYTAxEhXyOhrKh7DMQNK4zrzo4gfVA8XRs
 3fXKgOSE4pqHTC7laJkBqHkahubvM2eBVGPn74Ae1Kz9qXF81v+JZG1p81CHHpSZorwF
 nVVg==
X-Gm-Message-State: AB4q+uH3sfFya4bFxaCASQegXogvPAk58/WOXhhcFVsP0O06MM2VGKxt
 plObbiNOyUxeuCZJ8wjXOw/Y5WeFriT3gcZUp9qPo3NjznWXsbE+/0+OtLlhZ6RDbc1BjHmQ19V
 X7vBr3o8=
X-Gm-Gg: AZFdTZfCmCx82gqFHIuzJfHQRp++dEeEruj/0bSb9xuesgG59jRSPRF+FFUcAQRVWUk
 gkiuwgYNqjIKRh+ivvZvOJNTmIiKm3lU9qEkyEEK9xl39j74KF8hUQLpWXXZ1H18fLjJQD7bxEG
 HxgSG9tXctWXRZcffs1M5JX+DLcTf2FdUGijTzsb0Qfho7Gb7MU5gJcqdsdmZsBm4kIepYLxPfK
 HRA8uW3ocApoD4lyHoQbgxWSCbVMf0+9IXDry4pTs59dBLACHAhz0BqCcNv7lSHrU7IMNqkrYrU
 A/yuJlOvhJL0rtHyisJ9UHzoSnRxZUH86Y0zS5gyVEzvRmTk8A9oOu0QShEI9OMbGVHoVdMqGXW
 M1YF9QcQPcFrPvAbTXUv9TDaNJqOKB23SMv3q1KgGrj/nEu+SnNsGbubXoOaIsGLlK+xBRKyD4S
 WYb5/ZOfvayCTELbQ868WltOFZw1c3iPYJqZA0VCr7SQ3u2UmCobLTVsxwPyfFb/OdvfXXCvglP
 9jNt21ElxQIGGhnGv/xkwSazsXDGQtJRUYmPbPTUADCrDWm23Vx45bOPJqblt5ycacVevze0NuT
 /akNciMzenDN+EEt9bVskkP/C54YuzedqPL0knJNWXFQZO0e3+yc1otOdkZmzR0sjiwS
X-Received: by 2002:a17:903:1b44:b0:2e9:5e06:3345 with SMTP id
 d9443c01a7336-2f3fdf4955dmr32578895ad.2.1796771061877; 
 Tue, 08 Dec 2026 15:04:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 22/68] net/pcap: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:06 -0800
Message-ID: <20261208230338.1352062-23-stephen@networkplumber.org>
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

The open coded conversion is correct, but the same checks are now
available from kvargs.

process_bool_flag() duplicated what rte_kvargs_handle_bool() does, so
drop it and use the helper for phy_mac, infinite_rx and eof. The
process_opt() form newly enables the bare "infinite_rx" spelling: the
value == NULL branch of process_bool_flag() was dead, since
rte_kvargs_process() rejects a missing value before the handler runs.
The usual words such as "on" and "true" are now accepted as well,
while an empty "infinite_rx=" is rejected rather than taken as true.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/pcap/pcap_ethdev.c | 51 ++++++++--------------------------
 1 file changed, 12 insertions(+), 39 deletions(-)

diff --git a/drivers/net/pcap/pcap_ethdev.c b/drivers/net/pcap/pcap_ethdev.c
index 1e114e0008..4b23d74fa5 100644
--- a/drivers/net/pcap/pcap_ethdev.c
+++ b/drivers/net/pcap/pcap_ethdev.c
@@ -1584,46 +1584,19 @@ open_tx_iface(const char *key, const char *value, void *extra_args)
 	return open_iface(key, value, extra_args);
 }
 
-static int
-process_bool_flag(const char *key, const char *value, void *extra_args)
-{
-	bool *flag = extra_args;
-
-	if (value == NULL || *value == '\0') {
-		*flag = true; /* default with no additional argument */
-	} else if (strcmp(value, "0") == 0) {
-		*flag = false;
-	} else if (strcmp(value, "1") == 0) {
-		*flag = true;
-	} else {
-		PMD_LOG(ERR, "Invalid '%s' value '%s'", key, value);
-		return -1;
-	}
-	return 0;
-}
-
 static int
 process_snapshot_len(const char *key, const char *value, void *extra_args)
 {
-	uint32_t *snaplen = extra_args;
-	unsigned long val;
-	char *endptr;
-
-	if (value == NULL || *value == '\0') {
-		PMD_LOG(ERR, "Argument '%s' requires a value", key);
-		return -1;
-	}
+	uint64_t val;
 
-	errno = 0;
-	val = strtoul(value, &endptr, 10);
-	if (errno != 0 || *endptr != '\0' ||
-	    val < RTE_ETHER_HDR_LEN ||
-	    val > ETH_PCAP_MAXIMUM_SNAPLEN) {
-		PMD_LOG(ERR, "Invalid '%s' value '%s'", key, value);
+	if (rte_kvargs_to_uint(value, RTE_ETHER_HDR_LEN,
+			       ETH_PCAP_MAXIMUM_SNAPLEN, &val) < 0) {
+		PMD_LOG(ERR, "Invalid '%s' value '%s'", key,
+			value == NULL ? "" : value);
 		return -1;
 	}
 
-	*snaplen = (uint32_t)val;
+	*(uint32_t *)extra_args = val;
 	return 0;
 }
 
@@ -1932,8 +1905,8 @@ pmd_pcap_probe(struct rte_vdev_device *dev)
 
 		dumpers.queue[0] = pcaps.queue[0];
 
-		ret = rte_kvargs_process(kvlist, ETH_PCAP_PHY_MAC_ARG,
-					 &process_bool_flag, &pcaps.phy_mac);
+		ret = rte_kvargs_process_opt(kvlist, ETH_PCAP_PHY_MAC_ARG,
+					 rte_kvargs_handle_bool, &pcaps.phy_mac);
 		if (ret < 0)
 			goto free_kvlist;
 
@@ -1971,9 +1944,9 @@ pmd_pcap_probe(struct rte_vdev_device *dev)
 				ETH_PCAP_INFINITE_RX_ARG);
 
 		if (infinite_rx_arg_cnt == 1) {
-			ret = rte_kvargs_process(kvlist,
+			ret = rte_kvargs_process_opt(kvlist,
 					ETH_PCAP_INFINITE_RX_ARG,
-					 &process_bool_flag,
+					 rte_kvargs_handle_bool,
 					 &devargs_all.infinite_rx);
 			if (ret < 0)
 				goto free_kvlist;
@@ -1991,8 +1964,8 @@ pmd_pcap_probe(struct rte_vdev_device *dev)
 		 * Check whether to signal EOF via link status change.
 		 */
 		if (rte_kvargs_count(kvlist, ETH_PCAP_EOF_ARG) == 1) {
-			ret = rte_kvargs_process(kvlist, ETH_PCAP_EOF_ARG,
-						 &process_bool_flag,
+			ret = rte_kvargs_process_opt(kvlist, ETH_PCAP_EOF_ARG,
+						 rte_kvargs_handle_bool,
 						 &devargs_all.eof);
 			if (ret < 0)
 				goto free_kvlist;
-- 
2.53.0

