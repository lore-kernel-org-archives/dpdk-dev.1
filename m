Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D04606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AiINXU/R
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CCDFA42789;
	Sat,  5 Dec 2026 21:52:53 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 3192F42708
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:51 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cdab938dc83so821213a12.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503970;
 x=1797108770; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=AiINXU/RshN+LHqCtqlNVHr9N/qYaiCP6Gwex5AsC4ZxDKaA850c9+XHLxu1V8yPLk
 ovy1Oin8YQhq4p5g7w20stwVSgDyfPk6tBwCBkQortd9EWpFwJwSiSDGaHqk+SEulMOy
 pYfxDTnlt/FEN8eKhleqYyc0Krl9TjfVYxKariusV5Rh9adxUnSYHLMU0yPLc7cVjMvX
 zBVh9/0SuGhQdodWXjrrd3vOr48+b65ej7pU1LddFOggo/sMc4/3QA8EJFehM170Ip+p
 NeppwTLU3MPqdOYlt/MeXUpXOl363PbIZnQe6CTEEm2h9zPlujTJSrbDxI+NbJlDO7pu
 DO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503970; x=1797108770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=uZcTYayuAPDwPn73qTM+UnCJtOH/t4vZDexxRoym5Dx7eMGXN981eiRFO7jGqgX1TV
 ySeKXl3ge6rPr/7JiAWR9FrXNVmfdmUlfIotJT3Uukw70epGTveAKPCigvYCty+adXiX
 mI+9+G2b04fx867KJ+wRbpuY/0uJPBCsqqUemB0px5P6KHydeBC+eJCSyQZyeKeee+NI
 45XiybZDyDuU55fjn8sIopQfzCFl6OxdfdlGvWPPpB9Jzw1tzRDbZgXFtWAYJVBLXVEY
 0KfFvvNn+aHyckJwyboISPG8GZf+h+lkqNw86aK4jYk7MGFhUMIk9Dj10zv75feQG0cN
 7U/w==
X-Gm-Message-State: AB4q+uEAKm9V3R4sF3jr5r/jtbCb+o0rQ6lchAzRjzB6bmV04wJM4/xe
 NNnkIIXQFhVbj4VPgeRB7odwBJoN3D/HdutRoOZddlgx/EeXPfdcjAIf/qUaq6um0ltbvEqmEB5
 sSiYyC4k=
X-Gm-Gg: AZFdTZemcH3AwRNvj2K7NcMJ0Ti0KYXmfwWv3HfHbxSeN9XHxwOFik9JEfZiLC27Qug
 qPlOWTyLhNl/xO8lEb92drVu7atU+Z6+6SdYFvWFICMEOW3FBvDuxmP7VQzZeplDBetkgpmTT8y
 RPahkvsfniuJrJza7Nept8zGAipJN5wbKRBl3tPdjWYk/GcmnIaoTey1kP9MtOYP3oE3coU2kAA
 MMRJlqfvZk4YxMyfC0lJd82NLAIQF1F+lh6fbNP4lbSlSVjKkL1advnuqK0M0x/eaNt4/TVFbVH
 8/BUSEeBBl2CFQglv3iyqzTwf423HNBJMwmvKCHXo4F+x/afwzPy3RNDvwIAttW2j2enQsgA9Af
 eUDUBM55ToQRU9Azf1EEu7lu/fihtjPCq1JSEWApty54NzCSHSrxsC3r9lNlYvrXngs+1uMtPSu
 kc8M8K1uyz5CAZfBB1l9UN6bSM+0MQnMqpgdc1zv49t8HD5OTaSHNSAd4aaULfmV7JiECP8nZr/
 gaDYT0cZycjbY5LV0fzTcl9Fz+wDZZBjtXJSDfHXNNteeo6fGNC6lhL/QPK64dyK1dS8DLHi3JP
 wBzihJOg3XHEFCdZIiHfWzwTDjlHAIb7MF59XAY8O/e0RkNy/3S8s8e7+Eq8ccy729M8
X-Received: by 2002:a17:90b:2ec8:b0:3ad:8a14:bc73 with SMTP id
 98e67ed59e1d1-3b5e0639e27mr5287394a91.50.1796503969631; 
 Sat, 05 Dec 2026 12:52:49 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:48 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 22/68] net/pcap: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:53 -0800
Message-ID: <20261205205221.1131118-23-stephen@networkplumber.org>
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

