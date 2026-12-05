Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20947606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HwWtEtFB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C7827427B1;
	Sat,  5 Dec 2026 07:26:30 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id C42A5410DF
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:24 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso1079734a12.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451983;
 x=1797056783; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=HwWtEtFB3Iuob5zoav8DskHFEdOuGJG166L49yH6AjVGd6QhbFii+eEGsfk35Eyx+i
 wj0t6ypuU+V3cM4JPJyK75BiZ1jzj3S9cOCA/5ZQo1yNI1jwNPBBHsTHbAXWRfJBpBxH
 N65EduxbEdZGNS0QQjtHmSUVTpHwp2W57f7UHTwmEwDwCUd6uvOdSYL4+S3D8q93vuDF
 KKURzhroEpsNE/U789Hk3ZlgCjPTxihjCl3ebOAlM+Of4ssMhNefcdd6TL/aco3bvPFr
 R/jkbSXpFplEv10R/mku1h4BhOLyncLUGLBNhhwoqG93YOntayCzZqfZmyrEEzMjvbW3
 22Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451983; x=1797056783;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=sKECgkM5bHqjh5bW+2aQhGQOjaqTTVTx98MfKF0C7+5dr2oLAMRzByCkqDdbENjYyp
 Y5iRXFrhqChHkM5JmP+j70R972yHea1Az4tVs9zta+FB3+mExEtKH2pXJ4Bqxz4dEmz5
 yuzxB2MQVYwvJMPzm+0R1WEfhGFPBSS+1JKXuaeA33uNYEyR8NdQG1rDe4XEmkUO2Zpq
 rxndy4E/9hCD7J/CbPurhhocHt/mbD+dLifo2Y10jEBAazuzcbkedhiPMr1RGqgUZj/9
 jfgWy+oPihAIZYa/hV9NBKELLyA6EsQsAxpBXAnobo5aSOSBbGAA+FcPbmpSsRKdpeeg
 fzlw==
X-Gm-Message-State: AB4q+uFC1/0rIRdV7WJdyvEFvkrlGO1Sr3j54oGFeeCJIjw3aik8nMfu
 Yl8R5rlf43H+27tHcmKxraAAEcPo8N+nCOvvWYxT4rnoRdDF2ET/0d/TB3JaT8omD1wQv7cH131
 FFZKZ
X-Gm-Gg: AZFdTZd+iooz0rE6zoxqddip/j65WWHB/uTlyDz53eNtL6iQRX6TrRLq+Kz34No+07e
 ZCdSSLq3eTj26wMaUOQi0aj3D/2G7PaB+mf5NKBh62Yqx8gMST8fJ/H78pGEXRXt2KCVHSVCOVg
 ChcgNl1ka2ADRqlaL7hh+4/DrO82/JweAYEXuGuyO9k5P2yyg2Y/FCqkvJ7DD2IZHROa8j9S6L7
 U/BO3s5O+ftCCbB3ejrI+s++r3ZGGfMfChz7QWYdRcEhOA1E1AjsNMgzYvgdXCKuAaEfgj4Vpih
 gBztaDizz0hleQ5NjU7sMZ0VNF3C1SeCMU5qikOVZB5WGAYrmglJ4E2fRqkdHu9tP4TcST9/TqH
 FwFzbXCpQcIY/Pj+T8UmnjDqXqMqly3iTEzyPG8wIlSkKTbHCTxCwOJl69PFzZl//2yTQx9FFN0
 TRLP6TRffB7PhXi6vGtn3ptrvy9XRDZ2pyzM6otk8UgeinYp7qjU3P25TTLGmcJ/q2vWgPRPbFv
 h2+1yfS6222LEFhm586d6EDOYVReR2/A5s4zOnhTalRXFZ5/dWDDJCKD6v+7mXCJkE8wVUgenDV
 DySHuSnHGZW7DHaz0mN6dbTkzBXxIda1cjR4onXQr1ngZyUIu5B1ggqTieywhgxoKJGt
X-Received: by 2002:a17:90b:3bcb:b0:3b5:dd3e:91a5 with SMTP id
 98e67ed59e1d1-3b5e067ec1bmr3759589a91.33.1796451983290; 
 Fri, 04 Dec 2026 22:26:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v4 36/68] net/ixgbe: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:13 -0800
Message-ID: <20261205062551.19553-37-stephen@networkplumber.org>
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

