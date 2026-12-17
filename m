Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4909606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=foPEYewe
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 609CF40B4B;
	Thu, 17 Dec 2026 21:29:10 +0100 (CET)
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by mails.dpdk.org (Postfix) with ESMTPS id 3F21A406BB
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:03 +0100 (CET)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b567ae3c66so552125a91.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539342;
 x=1798144142; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WemqjAAVrPC3Vkx16DC7BAGfyv63bg8939ci8n/SxNM=;
 b=foPEYewe1TOAfafl3Dey2pmxecrVPBQNi0qN0SBYuTEaj8eOMjgTsS26MlAr3/Re4x
 IYMMzJUyuYko6Z0ZqduipWItestEl9gm3+oYkPhB4M3KZYQX9FQoM9VGFm1eTLdxeeng
 WbGrOFchyWadZGTtWWTomNb2oTiDVNc+iB1aCReoIEahGxH8CnFDsZ8dU8HeyVtw15LF
 CH4brPa2JxxMCZTW7fmWRFHIO5KWSNg7Qz+cUpmmvEE2g6w4QHHiSUJee9QIqeZeH9fI
 FRTaleZ/DweksDZ2pjHr+iL5D76cGIjleZzPRlBpz3gWxWvHnfFBhMXtFWcNl9a7+J7b
 qcJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539342; x=1798144142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WemqjAAVrPC3Vkx16DC7BAGfyv63bg8939ci8n/SxNM=;
 b=Y3k7kdZUd4YwQ9Of2ylAij+qHd501Pj2JC1LprFSVcafBa5PX0BE4Bat15MA4WLZRG
 BB3/TT4UNysXhy2PptIDY9c+1TArHyIveT/B78FGUAUCYUxzADYHo5n1D6dKOUcLBffk
 lCew/sErm6DRBANxLw6XnscC9eCwzwf1YHF6cMhdA7yn6JHcvxYrTjkMe/g3YCN8Kge8
 2bJeqVIpABSg5oDd6lc/IWLUCvBJY1F26kMupmqpMwEOOEiJzNrUtZjADiDj4UCb8XqE
 wCn0hvwbh0WWcgw3mk6DehSyzABAafAoJwFW4Qhr9BkA4h21nHL+uFMwUk4wbwm1LnXZ
 +5Nw==
X-Gm-Message-State: AB4q+uG/0MXGAGJGYMWAWVnD3kLx1qwzpXi/sczKgX2cFQMhwSmAcY9V
 EpKzpo7lY1BxSND5hnMQBqrVaVlWrzWW2Wtx6vFERVau8MuEAsY+fRcYEXKMXIOyrm/bf3YN+rI
 oh9Kf5io=
X-Gm-Gg: AZFdTZeCDqN0YyPnV4oRiH4wIBK9RcTKUed6IVYL2gImvH13m9FJOdcb0gGrAbnPn6g
 N8JZq069Fn8xI4UYdPTn1DUGmWfF8obHe506Prklcy3WBcOYMHWrSE3/blaQMd9wTtrdoTdQRDX
 8Th+NNcj+5U+66fdhvcHGZLHv+mcYqrv8d8pijova2MpBlEjl2oaAWonfvwLeZvBm7y9qoLwviQ
 S3/nWaqnBxIC2TcEBaihna0fItE8RoX0FpbMpIWyLb78lbTNHdssFGL3ziqte8n0R0ArX1kWo+n
 gjREqcRfRc6WZfLz4oy2SEVapJfFINvcOqzl6VlmMiMM98kPnygp/dd4UPM16gHd67+Ar6JzzzH
 PiWiSpCltnl5hAtLKF+ohnRE2n3HCrjL86/m9U6giauuGE5RL7mX9ow1wqT8WiG5V99w4yMw+L8
 y9YoAzyw/HKsQpajpDS10ZMuCvWlS4imzI7ktyZn1HL/nWoGYEApqRvf937yky5g0CIUOrdlmkM
 08EDhkjPQ22XwYqp+WYZUjOg+HJLioO2mjLcJBpSujLyavPG/NYmDhybYaXZ9+snUrVlL65RLkd
 iAdJTMakktOh5nty6rhBrO8VPz1Ti8XzTs166L+tjUcbMAz7jGsO9GD0krFR7GZyrc3opik8Tiz
 2DxyhNqMoarzNQw==
X-Received: by 2002:a17:90b:4f8f:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b96ff8d486mr2507690a91.32.1797539341668; 
 Thu, 17 Dec 2026 12:29:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.29.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:29:01 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Xiaoyun Wang <cloud.wangxiaoyun@huawei.com>
Subject: [PATCH v2 17/22] net/hinic: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:29 -0800
Message-ID: <20261217202845.1535754-18-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217202845.1535754-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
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

The checking of flow API args is now done in ethdev.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/hinic/hinic_pmd_flow.c | 42 ------------------------------
 1 file changed, 42 deletions(-)

diff --git a/drivers/net/hinic/hinic_pmd_flow.c b/drivers/net/hinic/hinic_pmd_flow.c
index 6b1ca6ff88..2e23527b56 100644
--- a/drivers/net/hinic/hinic_pmd_flow.c
+++ b/drivers/net/hinic/hinic_pmd_flow.c
@@ -175,33 +175,6 @@ static int hinic_check_ethertype_attr_ele(const struct rte_flow_attr *attr,
 	return 0;
 }
 
-static int hinic_check_filter_arg(const struct rte_flow_attr *attr,
-				const struct rte_flow_item *pattern,
-				const struct rte_flow_action *actions,
-				struct rte_flow_error *error)
-{
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
-	return 0;
-}
-
 static int hinic_check_ethertype_first_item(const struct rte_flow_item *item,
 					struct rte_flow_error *error)
 {
@@ -295,9 +268,6 @@ static int cons_parse_ethertype_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_item_eth *eth_mask;
 	const struct rte_flow_action_queue *act_q = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	item = next_no_void_pattern(pattern, NULL);
 	if (hinic_check_ethertype_first_item(item, error))
 		return -rte_errno;
@@ -748,9 +718,6 @@ static int cons_parse_ntuple_filter(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_ntuple_item_ele(item, pattern, filter, error))
 		return -rte_errno;
 
@@ -1482,9 +1449,6 @@ hinic_parse_fdir_filter_normal(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_normal_item_ele(item, pattern, rule, error))
 		return -rte_errno;
 
@@ -1529,9 +1493,6 @@ hinic_parse_fdir_filter_tcam_normal(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_tcam_normal_item_ele(item, pattern, rule, error))
 		return -rte_errno;
 
@@ -1582,9 +1543,6 @@ hinic_parse_fdir_filter_tacm_tunnel(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_tcam_tunnel_item_ele(item, pattern, rule, error))
 		return -rte_errno;
 
-- 
2.53.0

