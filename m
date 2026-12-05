Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999F1606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JBNaDkCa
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C75EC427E3;
	Sat,  5 Dec 2026 21:53:10 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id B92E640E6E
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:07 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f045b921caso14185365ad.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503986;
 x=1797108786; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=JBNaDkCabCHlin3j7w9mUiH9IH+yxIqOJubVYIlN+Prs5co/24+E7KRDYd1eJae7hL
 5/sDggrHlf8oj3AhAw3KIV8+dM5euXekvtiLHDafaZVIh9PEfWBcubL8b8c8uLd6kqD6
 qW9aIvB+G9JLSbdv8wljG5W4DWacvCeC8+Tsz4WEj5TDfR3G7b3iE8uyF+WHF33S9nee
 2tWuiFyxEPeQ7MEw5OROvUNLff+PEykC63xe2HHQx8OtD6o4Y8O8ZW7oi+ZQbQzCI1rh
 fZX0nlaQh0FIRWk7i/jX0eI9nlAjlPhTsYWPd6ZwIDpH0uNI55QgrrlM4LwMXUMmkYu7
 tVCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503986; x=1797108786;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gZjdiO7H/LTukDfCIVOcbrb9TE5mkfo82QAo7QuPq/g=;
 b=MadeEWWsJS/FyA5vM8jAuS0E9/zAZAUW5n0kBz+bqdfpm2GeFnNgSk163GzP8TRoq9
 sdfFTyzNYjCSsKcOFIzaoz/6KEF90CEyXd2HGBpdGDkBd4Jip8QSMMP+l15X0zwRqxsE
 1ivGOH6PmR5mnjK81qcyGL2GU17vOXuMALZcEIsMVsrjouVWvWa2K9VD/eW0TSjMwnhP
 QSph/2o33s60EOhPZW9JtqdPVvxVfNj1yF2YCY/nWtNR/uRm8CrLz2c3rMBVPObbDm6Z
 Kx0c2ZxmXzhrYYT+WgfnAZHPqhn/Z2N98+qvU2XayMIs1tWpd9qhlFsByWrZN5h5M/Xk
 E7mw==
X-Gm-Message-State: AB4q+uGGN1fBwpVUw9zRrBb9jjStZknwhnfZsU4LlEloECcYndTaC+NA
 BnmU0rly4TmxOFkjgY8w7LoLM2bpnchHj+k5XGu+SMU9sOYbtkac5/kSKyqC+MW3fat6BETdte7
 ok/UQcz8=
X-Gm-Gg: AZFdTZfnpPFE8WF8T2O/wQEg17KZCOszk2hAZQWZzampZQai9z9pYDQ4a94j+RFy8nz
 Ku5mpFc4WOVe//lQ5j0I2Xe2cB29F8lKy9GdbzrByAKti9Z9Kp6jKr0MMit1+rQ8+ZdMJOIoi4q
 exuL5qVFMmWuJzjE5zCyCl+inDXGP1Bp0wUldJDYt4Kd417UHD/Tw35dKDAoCmaXeDU0729I0kw
 dMcpIa5fJTawbe/WP863tPoGICPexGPkvcfpwZ5iyEBACHZvjqaCc9xBMCUKjnD4VY84vP4Wr9+
 vUbQ4+Qrye13vRkirfD2pFUkSB0oPAAkUL1lYm9BBpgnu2amES19hT/EtfKeg7E9nbAwSaSJ7bK
 tLPXPUCoXXW8SktHTs0CGu8yc0p4CkY7po6/GVSGRjh2Yqpq+p52WgNX7szggsmTtsvunDBJ4eY
 TCs/j767Hxyj7ZI6n2f4dzbOmq8YFlJwEP0wVAG+mpbky7zM2laW2hdQt+w22tYXqVGC7BN/YSO
 exA96dcWUUTuf88CzR77y1S8PasbCH+S+LmiLNyQ3EOb3o237XlBwPgHMtmjWTykcjgDryhdchy
 9lYwNOiRmf9Y4Rxu6Daz8V7fmQ8taJpUbYbg4I10Yc4VHdRdb1TKQ8HsSxv3qLXab3iT
X-Received: by 2002:a17:90b:4d8c:b0:3b3:be94:8ddc with SMTP id
 98e67ed59e1d1-3b5e06579b2mr5575841a91.12.1796503986162; 
 Sat, 05 Dec 2026 12:53:06 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v5 36/68] net/ixgbe: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:07 -0800
Message-ID: <20261205205221.1131118-37-stephen@networkplumber.org>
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

