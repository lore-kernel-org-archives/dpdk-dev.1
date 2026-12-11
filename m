Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE7C606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PNdIirXd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F376842EC6;
	Fri, 11 Dec 2026 19:49:00 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id D40C0427D4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:52 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so630556b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014931;
 x=1797619731; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=PNdIirXd/K3WsUdx5OOTO/b3RbibqvCAH0ng0QbQWDcVKcqg5jsTM7OkC6erhi7kBn
 CPlaqMZltY8I0YALfkB42X1C7B3LXYCbiUPULE1uFG3i6HnyjIG5g/c6YLQwZWbElWmD
 CQNLddLoztuZd8H4UZJ1RJ0z2EFT6y3GJSBR9g1aQN1Kk1CNpueo9qfXbrMXRPGbshsT
 VdtoAnvGPibIWM9qKXQoFXs0yAWVWFmj0UnIQhBdnD8JZWRJTdciKr6C8XJMBh4C4R6p
 Fy/NkxsFWXz+wAKdEU+/gBRYTUAutLVp5EVkqu9JtO2MlH5mw0lBNJL26OGXrAHd1UnD
 wMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014931; x=1797619731;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=pfQzNEtJvjuMs2qRb4tAPrBRn8erzEHyHrplpddr74bxjuxpegAoPIw5g6OnVEcZzN
 fgwtw+7qf+f85t4BfvsSCkdT5XcgY4Xzk8y83be0NpUNyWT/FZcNMNQ+kCw3/XIEP50f
 ESkRL1OL579I4vsG/fPGlOBnlONML1cTWCf4B6GbWKOaAEDPCliB6v/olucUaGq0QawT
 1bXFgUxcxCr3BL6coEoVpWBTyRfZ9L29L0LvvySoJGk9F727LlBJjE1zrmGWeL7OJ/1U
 Ih+ABJODV649qR0JT2ZwMfu314UMBrfDSnpoAlxlDqo5Za97XHhOqzQPFGWryskyg0uZ
 VQQA==
X-Gm-Message-State: AB4q+uGl2XQcZVcMkdG+rjSecUGVs+CbhqJt6JlUsE9bW+kTT+mI/u5L
 LuR1mt4VIfWMrMLunyKtQYu8kuIHTqgq51bScmjViD4Na/GEAEa9UzJndjLIbEfa6m18t+j+1t7
 7/wRNp+E=
X-Gm-Gg: AZFdTZdNabKCiydrFjB8qZ1vusqyhuHsIfzTf0mo1w1AgvdRp5aTbeXHJPlQs/NBLnB
 JHX6tH460S1DUfFad4DfUn+YhHClXF2B0uoF+cacSMem+XXweUsLzQ+TsiNWt2C6iTkIbdJl5yl
 TyqBG6Q5yUx5lgymy6YnmOZrBVhiGH1Bpilwrm2rNXFRK8SmtRZmaXz2qV31ty2tvIAgYTMIjzI
 xIcdtvtKWhhgP1TTGmqTk4hIhUUeR6UOL6l+9tqXI/63MJZ5LDsoGEysWCUMnCqpvH/OWPGqDXw
 oJ/pqr0bKMFOpjLI1glZPV1uMrmAPzBcKxl4Oi7fZT86aNSkR/LsFXxqHK9ZHULoLFsD9h+urBp
 pCwsq0Ia3tUIjwhxsnte6QQjtWnxM2ZrpXI5AI+eyYohyPGZegt5YUMdUoCnoyjL/uFFUS5ien7
 31lsFC+mjNRJduC8FxDKG+h/8sQQgfo0y8bRW8yOYn1MARF0Ny2WUcIL6yL3gAjFO/C6+OXYvhO
 01Yi3qFf/sZjPSHFgPtINckVUP1cSrJ5hRCE9f+1ZfDpSpKMH205hV4SEfmYCZn/mk2c6afkTkN
 dBHJ+Lt8W721S7sDKEjNzAyTN/979g5dOp5JWq7+Md3Ux76bLJlyhYNtTpP6t1Oo3oED
X-Received: by 2002:a05:6a00:1d92:b0:8e3:c869:71a6 with SMTP id
 d2e1a72fcca58-8e7c8961a81mr3437135b3a.56.1797014931175; 
 Fri, 11 Dec 2026 10:48:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 23/69] net/pcap: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:38 -0800
Message-ID: <20261211184829.1063545-24-stephen@networkplumber.org>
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

