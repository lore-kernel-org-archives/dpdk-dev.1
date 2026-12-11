Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C881606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LDpcclO3
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 503CB42F15;
	Fri, 11 Dec 2026 19:49:13 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id F311642E7A
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:03 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so873278b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014942;
 x=1797619742; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=LDpcclO3/jQ/wU/V/teYBPKR4i9LTSQKJDyRRRcMF8yDFl5cXsh14DWdb6CUTY90PV
 ZHJXeR2mj7dvMqt3Aher1ucxK1x1sirJHnqUbIiJ2acRggLh9zmvLTUKgZsTvoR0R3M3
 Ot/5btaEIVLG7SX0HBuwlwxwkQ9PWHkcKWSq5EOpDAbS2Z/24zu7WlpLWNS4AgJM+Gwv
 ko2dEpCOCrYERvSSlD/zJ+ex9DW/v+VRio0K7ZWXdOxFoZGRIGLJPXSTPlgW1Lwe+4bg
 8Yg6WjUd1s/fxsVc9WiZL7R6xssdGjCGcpPvjO94VNwYBEb5EgcCmeoKRoIX7BcWsGcD
 BFqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014942; x=1797619742;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=My4WrzIoUGDM6kP2rTY43hlyE4VJjH2uCiCm+r1ngDPgAAPu6uuksbV5XFXfzTZF2s
 ByiwGbfIqPOaaHenskoaaRh09zcqycnh52zfTTXrFRbt0QJLWOWKbgvNhaf1n5qWpHf1
 nLpPqwY6sofnBp0mKohkWElRWV042+E8EN3AwdKh+1grGLwKuU1ufv+PN059YHFSc9yH
 arkuk346NhTPbljV+a+zsgu+687JUHkypRfuyZpzy1d+Q86axGY63U1IdbWMTg4hnML5
 JbIYN253OpxSzK0RD5WbrtaeuAJ60Rb5EKjL+cF+e3gJntuoLiIsUGX8WC52mwiERX0j
 g86g==
X-Gm-Message-State: AB4q+uFw16e/mFz+cXClpt0DODCJRyrUpGXpB8imdMJvRTT0En4MivVs
 u0zQUaUEg4w7qBVSOCR3teH8oLCke/qv9o9Ilv5L0NYtxudBENzH+yUepSHytCJ653PQAh95Qmx
 46eHF+BI=
X-Gm-Gg: AZFdTZcl0RVBIACnEVCLREWrQUbFbqUgS7NnV3CLGqH+PQJuoxgSGwHxKkAa80dMHfE
 A5QnGMqwZs5YqWnBx5nxDFxIgVOCEEUkzBpNppxbjs+JU7jTCk3DutkdlYlMqHu2jrwvDNP1hL7
 4ipLw2ZOQhfpBpsKO8KZ+3aPurS/dyo9R1nnx0AoZd0w3GG2Iyk2Q4nL5EBAG3206JG1EcjxGvw
 XPD3HUcjpYvghL0TGqdvUZud6IMMQFbiFjGsGZQZDeFgc56llqqS5jvn+gvQHQqqICCgnaM0+Zt
 gxXOXILakDiXvoUqEFgNy22WhVJ09vuchJ63phGGSW6p6+u+kOrTx9k5cE6Bj66Ujx0p6IPh0m/
 5uONKPgslp3tRcgXeI2mnaU2hjga+H3uwLM9tF/ZDa2xmZWNt84TpRImCS2vCOt/sAGImq5yNS2
 e4WLGW9uDlmqeYh3RwMyERsEsJRmkMXqq4rsDESR2XbDcgGK4SUVYxyaWGtdQGwLL92r2mtRdYJ
 HCAlfK6s57PKTeS6foiLQE+ou0t3uDwMvXsPKRqRDypU3OdSMWG7fhOm2XLtZYF9JYAzYHxCCy5
 pW81TI5C58W8koo01MIZZPqFdhu0NpQFo0NLrihCcLyHnooMGFJdiJTj4sTgd3qMwkaP
X-Received: by 2002:a05:6a00:a1b:b0:8e3:8df6:2d82 with SMTP id
 d2e1a72fcca58-8e7c828f114mr3678977b3a.27.1797014942530; 
 Fri, 11 Dec 2026 10:49:02 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:02 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v7 37/69] net/ixgbe: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:52 -0800
Message-ID: <20261211184829.1063545-38-stephen@networkplumber.org>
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

devarg_handle_int() truncates the strtoul() result into a uint16_t and
then infers overflow from the truncated value being USHRT_MAX, so a
value such as "65536" is silently accepted as zero. It also never
checked the end pointer, and read errno without clearing it first.

fiber_sdp3_no_tx_disable and pflink_fullchk are booleans, so make the
fields bool and parse them with rte_kvargs_handle_bool() straight into
the adapter, which also removes the temporary and the "== 1" dance. A
bare key now enables the option, and the usual spellings are accepted.

Both results stay cast to void, keeping the existing behaviour that a
bad value is logged by kvargs and then ignored. Neither caller has a
way to fail probe here: ixgbevf_parse_devargs() returns void, and
making these fatal is a behaviour change for another patch.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 40 ++++++--------------------
 drivers/net/intel/ixgbe/ixgbe_ethdev.h |  4 +--
 2 files changed, 11 insertions(+), 33 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index a284dd485a..b268a5f945 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -346,8 +346,6 @@ static int ixgbe_dev_udp_tunnel_port_del(struct rte_eth_dev *dev,
 					 struct rte_eth_udp_tunnel *udp_tunnel);
 static void ixgbe_l2_tunnel_conf(struct rte_eth_dev *dev);
 static int ixgbe_wait_for_link_up(struct ixgbe_hw *hw);
-static int devarg_handle_int(__rte_unused const char *key, const char *value,
-			     void *extra_args);
 
 /*
  * Define VF Stats MACRO for Non "cleared on read" register
@@ -982,7 +980,6 @@ ixgbe_parse_devargs(struct ixgbe_adapter *adapter,
 		      struct rte_devargs *devargs)
 {
 	struct rte_kvargs *kvlist;
-	uint16_t sdp3_no_tx_disable;
 	enum rte_eth_fdir_pballoc_type pballoc;
 	int ret = 0;
 
@@ -993,11 +990,10 @@ ixgbe_parse_devargs(struct ixgbe_adapter *adapter,
 	if (kvlist == NULL)
 		return 0;
 
-	if (rte_kvargs_count(kvlist, IXGBE_DEVARG_FIBER_SDP3_NOT_TX_DISABLE) == 1 &&
-	    rte_kvargs_process(kvlist, IXGBE_DEVARG_FIBER_SDP3_NOT_TX_DISABLE,
-			       devarg_handle_int, &sdp3_no_tx_disable) == 0 &&
-	    sdp3_no_tx_disable == 1)
-		adapter->sdp3_no_tx_disable = 1;
+	if (rte_kvargs_count(kvlist, IXGBE_DEVARG_FIBER_SDP3_NOT_TX_DISABLE) == 1)
+		(void)rte_kvargs_process_opt(kvlist, IXGBE_DEVARG_FIBER_SDP3_NOT_TX_DISABLE,
+					     rte_kvargs_handle_bool,
+					     &adapter->sdp3_no_tx_disable);
 
 	if (rte_kvargs_count(kvlist, IXGBE_DEVARG_FDIR_BUFFER_SIZE) != 0) {
 		if (rte_kvargs_process(kvlist, IXGBE_DEVARG_FDIR_BUFFER_SIZE,
@@ -1414,28 +1410,11 @@ generate_random_mac_addr(struct rte_ether_addr *mac_addr)
 	memcpy(&mac_addr->addr_bytes[3], &random, 3);
 }
 
-static int
-devarg_handle_int(__rte_unused const char *key, const char *value,
-		  void *extra_args)
-{
-	uint16_t *n = extra_args;
-
-	if (value == NULL || extra_args == NULL)
-		return -EINVAL;
-
-	*n = (uint16_t)strtoul(value, NULL, 0);
-	if (*n == USHRT_MAX && errno == ERANGE)
-		return -1;
-
-	return 0;
-}
-
 static void
 ixgbevf_parse_devargs(struct ixgbe_adapter *adapter,
 		      struct rte_devargs *devargs)
 {
 	struct rte_kvargs *kvlist;
-	uint16_t pflink_fullchk;
 
 	if (devargs == NULL)
 		return;
@@ -1444,11 +1423,10 @@ ixgbevf_parse_devargs(struct ixgbe_adapter *adapter,
 	if (kvlist == NULL)
 		return;
 
-	if (rte_kvargs_count(kvlist, IXGBEVF_DEVARG_PFLINK_FULLCHK) == 1 &&
-	    rte_kvargs_process(kvlist, IXGBEVF_DEVARG_PFLINK_FULLCHK,
-			       devarg_handle_int, &pflink_fullchk) == 0 &&
-	    pflink_fullchk == 1)
-		adapter->pflink_fullchk = 1;
+	if (rte_kvargs_count(kvlist, IXGBEVF_DEVARG_PFLINK_FULLCHK) == 1)
+		(void)rte_kvargs_process_opt(kvlist, IXGBEVF_DEVARG_PFLINK_FULLCHK,
+					     rte_kvargs_handle_bool,
+					     &adapter->pflink_fullchk);
 
 	rte_kvargs_free(kvlist);
 }
@@ -4117,7 +4095,7 @@ ixgbevf_check_link(struct ixgbe_hw *hw, ixgbe_link_speed *speed,
 		*speed = IXGBE_LINK_SPEED_UNKNOWN;
 	}
 
-	if (wait_to_complete == 0 && adapter->pflink_fullchk == 0) {
+	if (wait_to_complete == 0 && !adapter->pflink_fullchk) {
 		if (*speed == IXGBE_LINK_SPEED_UNKNOWN)
 			mac->get_link_status = true;
 		else
diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.h b/drivers/net/intel/ixgbe/ixgbe_ethdev.h
index 3b231f802f..f85b0308aa 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.h
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.h
@@ -464,13 +464,13 @@ struct ixgbe_adapter {
 	uint8_t rss_reta_updated;
 
 	/* Used for limiting SDP3 TX_DISABLE checks */
-	uint8_t sdp3_no_tx_disable;
+	bool sdp3_no_tx_disable;
 	uint16_t max_vfs;
 
 	/* Used for VF link sync with PF's physical and logical (by checking
 	 * mailbox status) link status.
 	 */
-	uint8_t pflink_fullchk;
+	bool pflink_fullchk;
 	uint8_t mac_ctrl_frame_fwd;
 	RTE_ATOMIC(bool) link_thread_running;
 	rte_thread_t link_thread_tid;
-- 
2.53.0

