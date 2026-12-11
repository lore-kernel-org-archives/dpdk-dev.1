Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EC2606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YOwjCjxX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8A49B42D35;
	Fri, 11 Dec 2026 19:30:40 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id BF8D440DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:35 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce14634f546so431057a12.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013834;
 x=1797618634; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i/70jLIP1KeX1QOYg62DKjmkjnz23pP9zbr7Han0Udo=;
 b=YOwjCjxXxg3lzoOMc1BjXFCAxuVtlqzlTsFFkajSEPD5nIUqO9YcgvOo+raJcqZpco
 1uqQ1AIigL1IxG6UyxK9BPzRkpyI2JtxQjnCQzv7huQE84EnvesBaVbsMV6NVtDBrxuI
 4mt5Aw4+UbP6eZj5j2cNpEO4IKJD3c3RUz5KNKb6xPvIp0HuOcuvG15ICmF/LbeNzOxD
 Z1iRkjfrMWrE9bWxzf9SwIO8CZ+gSw76FdblyUkAR64pIKF9bYm4B2Tzwb+1h+uTZ42r
 tr2N4IkGJPBbxDA3AnrTEDlze2rzFerOh0DtkQkoCslKk5Lfg/hJjZcaKuNmtISYEPCY
 NG6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013834; x=1797618634;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i/70jLIP1KeX1QOYg62DKjmkjnz23pP9zbr7Han0Udo=;
 b=SlcEIYlsxKq3mtZxEzpzXUCGHKgvegmbR+OnMEDx+8YjarnsUzL8UfvSDfHfDyY+Zk
 NKntMeFZfdS9hO6LQ4fM8pshMRSE78e5A+Qwhe7vwIFHbQbPUSOyIErNxp5StizZmQD3
 i9ChOG0MVmb7qA53UBeQBg/6z0a7no3L0dh2129VEQ4dCuSt/fAR9srztNTygKHfoDMk
 A09s8FStxK2JBsQgQ3s0mmUkLPnn8NUqkzos5Hgi9q/c1eYBJTQbNEKHEdhucWOGyOwZ
 FtzaDKwLAiUkl0DfSFaTVNHwL82OG4pM5uGdHElJmwmyCb7PQP9KYzMYLJqAdkB4b8bK
 WuoA==
X-Gm-Message-State: AB4q+uGiybBuBNZutw+2B3LgVREgJZG7oF488RPq0aL9lZt5IGIxvGwP
 XDlSXs7DHvxwdxvKNEs+iin15jHO4NzpdV/NGFyMAjqKrYhVEA5NpH+RRl91vKZKy7N/1TMIQVT
 WvKrclVI=
X-Gm-Gg: AZFdTZe51zfnObSSgLlZ0sqb5qjrdybY83m1lcdBcQ9qF2v1LpLpPB6nWdH5uLfBgeR
 tGgtplX8w6cJbQEIvq3a5eD6uHWJEGGKvpJWSMFZJ75kGWklc9SSCTOvOkAk3mdRacjtA9Q82uC
 3BiIgdcetQ+FdCcI019zFOz6ybhCjxv8PCoNy5fCxixQiBKNo+kSPPulmMPs6yQuCquObRhGD+J
 wRfCSHZrZ+miJ0kzQcN2rWsORfvH3XaZl+23gYVdl/GOOldVwxFPfMzGrVoPTpgrZloUjEBux7V
 ddPY1loBr4+4keR2R/aHaTMMmB1MZzqXzbf0r6sKeGOAcEQuc+tK5Gv9bZuEygP8n3FlUAtbi07
 qdV7Kfg/AHMYTzYUh3Ljjltz3p96+ht/b8s5n1uJaWBnGJ/7smJ/ecMzb/S1JvPpaO5T2Ik6oJU
 fLrqlIEcC7skzZdC5tqfPKGNMtsIrbJ3gWBbUkkcNh7iYIH3aLHjjXUo1eXtprl+mh9cUtJU/3b
 HaYZALCj+avK0n/dyinDdGT1NVGaFbnRYOT87DZ0s54TH3jaPZImYIXPXwD1DF3JXkXRfDkR93f
 1QzJ5zC7eOp5miaGPhqLX6uN9CwN+4va6eSVbTVgGLK4KBXm0j+Qwectg2jmUdQxgLu9YGlZfnV
 x/mA9NS3kRaq0ee8=
X-Received: by 2002:a17:90b:5785:b0:3aa:6b5d:9fe4 with SMTP id
 98e67ed59e1d1-3b8ba6d265emr2788943a91.12.1797013834147; 
 Fri, 11 Dec 2026 10:30:34 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:33 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH 15/19] net/sfc: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:43 -0800
Message-ID: <20261211183019.955767-16-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183019.955767-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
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
 drivers/net/sfc/sfc_flow.c        | 20 --------------------
 drivers/net/sfc/sfc_flow_tunnel.c |  7 -------
 drivers/net/sfc/sfc_mae.c         |  6 ------
 3 files changed, 33 deletions(-)

diff --git a/drivers/net/sfc/sfc_flow.c b/drivers/net/sfc/sfc_flow.c
index 1006243539..fb0cc309d4 100644
--- a/drivers/net/sfc/sfc_flow.c
+++ b/drivers/net/sfc/sfc_flow.c
@@ -1238,12 +1238,6 @@ sfc_flow_parse_attr(struct sfc_adapter *sa,
 	struct sfc_flow_spec_mae *spec_mae = &spec->mae;
 	struct sfc_mae *mae = &sa->mae;
 
-	if (attr == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR, NULL,
-				   "NULL attribute");
-		return -rte_errno;
-	}
 	if (attr->group != 0) {
 		rte_flow_error_set(error, ENOTSUP,
 				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP, attr,
@@ -1322,13 +1316,6 @@ sfc_flow_parse_pattern(struct sfc_adapter *sa,
 	boolean_t is_ifrm = B_FALSE;
 	const struct sfc_flow_item *item;
 
-	if (pattern == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
-				   "NULL pattern");
-		return -rte_errno;
-	}
-
 	for (; pattern->type != RTE_FLOW_ITEM_TYPE_END; pattern++) {
 		item = sfc_flow_get_item(flow_items, nb_flow_items,
 					 pattern->type);
@@ -1616,13 +1603,6 @@ sfc_flow_parse_actions(struct sfc_adapter *sa,
 	const uint32_t mark_actions_mask = (1UL << RTE_FLOW_ACTION_TYPE_MARK) |
 					   (1UL << RTE_FLOW_ACTION_TYPE_FLAG);
 
-	if (actions == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "NULL actions");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; actions++) {
 		switch (actions->type) {
 		case RTE_FLOW_ACTION_TYPE_VOID:
diff --git a/drivers/net/sfc/sfc_flow_tunnel.c b/drivers/net/sfc/sfc_flow_tunnel.c
index 889fee569a..9bf4056ee2 100644
--- a/drivers/net/sfc/sfc_flow_tunnel.c
+++ b/drivers/net/sfc/sfc_flow_tunnel.c
@@ -71,13 +71,6 @@ sfc_ft_tunnel_rule_detect(struct sfc_adapter *sa,
 		return 0;
 	}
 
-	if (actions == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "NULL actions");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; ++actions) {
 		if (actions->type == RTE_FLOW_ACTION_TYPE_VOID)
 			continue;
diff --git a/drivers/net/sfc/sfc_mae.c b/drivers/net/sfc/sfc_mae.c
index b0e8b02b41..8564326216 100644
--- a/drivers/net/sfc/sfc_mae.c
+++ b/drivers/net/sfc/sfc_mae.c
@@ -5215,12 +5215,6 @@ sfc_mae_rule_parse_actions(struct sfc_adapter *sa,
 
 	rte_errno = 0;
 
-	if (actions == NULL) {
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				"NULL actions");
-	}
-
 	/*
 	 * Cleanup after action parsing of the previous flow.
 	 *
-- 
2.53.0

