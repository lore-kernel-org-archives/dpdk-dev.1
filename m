Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CE3606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BfVarqRV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9282C42E70;
	Wed,  9 Dec 2026 00:04:43 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 9AFCA42E69
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:42 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f041f88577so2341715ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771081;
 x=1797375881; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=BfVarqRVcHAkCkjffNKRzUDxA3YmoGpaeO20OaJXlZl2vfp74WvqlRMhnk8f7OyA/s
 EiFFxt4OkiatAVwffCHEi2780Q2a0EBOjomwMIbuevUU87t3HVVh9ujjYkOKlO285AAs
 WZbHnit/wZYojsPqKA3N4pR/Jsgqu+IuhM8uscux17hVXBul0XXhBEoXqhJgtNBfVSR6
 vd0nkfFp5QzV5Ug+9vJU+CH7LuLYmYOKg7KpuNfbFHSyDmmk+LZsldtzavsEL61yXDzV
 m3q5d5INFoFhUz0LnaJDDiWM1iQDUokz5rGwZkbBiJR9txp/PYoHduAQ6ZhU1HJZjZ5N
 98YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771081; x=1797375881;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=A9yp8jyYxGWospaP8TKA0XdkFdipWFnSfV7DfUjnwYnofr4MLAU3EdEHWnlfss+yE3
 QAb/n2mL5CJtz+uUYJTAYD78JbFbYfgQq4uLdOElfPC+ZRd5u48VExZCjukEop6Fu2+i
 6/9yYyAaUhmv0nhEbvEJC0SaKo4sG67rxcGPq95fhfhXJ5Xwb3vOdwo/1rfr8y8+NUqu
 eHwr7vn+xL2q8wnob8Y+fXe92TsMs7MXW25ghWAJ4kckRXGsc2aS6XRLc/GWIPcmSyC6
 usZrZmspzwhO39PXDEO2FzPnCmTR5vUqpPbwSKGYFn2kbXkHBx2Yd0wIkUulbIryzkRo
 6w0g==
X-Gm-Message-State: AB4q+uEGXmcmDxwxL6NsZqebU3p26cUPSmId37ePOWZsqBX8xhFTdpWy
 284/f+ePzzN+1A0YJ+IBwBi5pyrRZ8juVJNCBpbKllSxZULIOiuyZWGs5f2ZA2cggPVzeGX3WH/
 t3K9uQmo=
X-Gm-Gg: AZFdTZdVtHsKIi7LclCT1yIxxqfr6gwaMVCl3JmY0xWVB5QvwDOya430CoSnuivmByI
 GDhP+GX5AeX7no/ClIxKx9pQ0TWIE3zFBzUZ9bauXHhenccGpylWC8ovD8aIRiL4eosRpSQdWxB
 eVVfpGlx2A2K416fMSyq5/2DZ4Jq/Jj6fhN0N0HDnu4MThO+PwZQRKWOvM//rOWKUdf5seZfKPr
 yLqGhZtgJzkS6qtTTU+MY1dcTdTke85k07jzzp1KGfiKf5uSqsGI+dxeORNX+2ex78x6P3egF+o
 bhAoKY7owQHLvu9EB4mPP2acXPtn8Lr6gL2x/dTh+OJPVegkqWETYaNb05SkbmD1Bp1xoWyqLpX
 Jca0mKLIy+GyFMVHKJmTtaDYx5tHupzyAaujrrdx+ngY1/1yPs716vtJYrmsuwEOG3/HqLRNERj
 wgA5QxfKiDM+9XClYkNDnW/WfcHVk6aQzot0sZMaqvedcXQUTltn8iP3OD6jMLBaxgPIbEiRZbJ
 79WAQBlLFyadElycNKNY4KRpLLxXM9PiqEYtvuMogUVW7ruN/13oCglUr9uq2aScH698Elnr/yr
 P8aIXqEAlD2RGDUmwmUY2JOEdDxf9Sa2iy18cyzKa+G7wyDi9VxMeJRMrb0BO76Stw6i
X-Received: by 2002:a17:902:ebc3:b0:2ef:f819:3aa1 with SMTP id
 d9443c01a7336-2f42c57703amr7792615ad.56.1796771080933; 
 Tue, 08 Dec 2026 15:04:40 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:40 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v6 36/68] net/ixgbe: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:20 -0800
Message-ID: <20261208230338.1352062-37-stephen@networkplumber.org>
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

