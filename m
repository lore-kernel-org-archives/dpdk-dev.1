Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16781606A327
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BFd3sDEA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D077F40B97;
	Mon, 30 Nov 2026 01:28:17 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id B06A740B90
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:14 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso5731717a12.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998493;
 x=1796603293; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5W5c+im96PGZoHbm/fd+Q1h1JP8KLuOz+pptsxTpuj4=;
 b=BFd3sDEAWzH0GkKbgE40mUw5JlD6xfKoHx3A/yIv2y2EJLDQhlDWXHRCqLoJun9cOe
 bc2wT1TnSPqihLDzUGKDD1hlnyShgxSfBmiysDd/3WP5+exfG8mJhUma0/LCF95kASku
 /UqSaiczgEJX1fcc2oQNAwVqrNBBg0EbjH5xAR0FCVYy38sFJV+EQo1tP7Rv47Y9fG+V
 eXOEB+VdJOGlH/zblsChRGIROIIbIufGi/LyMFCVXDlhFp8qEvfwNiU1kQfWzItiGoBk
 R9IH8ePIEaDW1i1WELNZMwCeyaGVQDTarTM5mq/honk4QU4TxRjaQ44Wbb2XnBIHZJNl
 Z5gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998493; x=1796603293;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5W5c+im96PGZoHbm/fd+Q1h1JP8KLuOz+pptsxTpuj4=;
 b=TOFm2juUKn/H9NVa405JmlLbm4WS5bFTymVVpVJ9piu1FRwIQSxDuBrntwGMz9rf3/
 KZ57uOgtaKhvw80c2dEFW4kVc5GN6+KewPVfAPtRgs0ojbSz/Tf4TK0kwPlR0EMVox0m
 98xaDnExQrFRBZ3ooTUqKfT+W84ecNsY50spo0l1fGp+ghN7a7U67YkG1dPtV61dfXG6
 VKtGw72y6e5fk/9EGiO+QuAho7+zh+g7k7uDgt6oYuXYhH9MxbOUCeCATlAXElX21EZJ
 4te1gp7VqqCKbL4e7+NGCRtq4LMGOVmAdkGED5TDWAPit62qqlmPbApgzCE6Nl981bVY
 ao9w==
X-Gm-Message-State: APuU4Z8mIheKBIg0Zk/iixpVKol0tdR0WFcYLVuQaUY5G17V68wvlTA4
 x8Qid6P+oBuDBwS4glc1lBbE7Od6vVWwNT/2qaT3K1fk0MH4ajbgR2ClR76jLFITHem4picq9ik
 9uztOpu0=
X-Gm-Gg: AZFdTZe8WumPoVMtXLWAmploOcGr4de2gnlNthukdihEP6c/cMRZveWu3EqXQAeCztG
 925gyDCzha+4LeDABeBOUZTbqT2989YLH/cXVRgHfYet9wRH82dhdr0TA0H0aUATf6wEPi5j2es
 n/dLzS89psAxF7hMO3+9FbctLCXS1FGluT5225cSSkDQQwcGzj3T5imb62RDp93c2QlVRbJSTCh
 6eyu39iZ1VIRpx9hXpLcAsCOt32Z+DrVLj/EptN591mZCpNRj9T3P4hxrCf/qFdAd7MLW2kkNuh
 Bhq+pDvz9E0zW9AEARj+Kn7PYN5//qk4NlUMTojasLNITClBXTyV73iAaCIrfGJcoeM3PjRc/2/
 PUE4Y9ZS4hyngoJhpnBrUpTN+cAP4b3BEzWMa0WM6SpU4BtS1Ef1wbq2PnP643DPr4ARwss6Fhv
 LztayR+q+r+r32Bas29DUE64XtkatvgugmyYMeIgSq+1cbkt/81yQFbZR951pKj0bz7YYfHbS9/
 KyBUUzctbJhSkqR4nkddQnQd/K8Tic6xiJdnW2xv37BzA2EtgmYRob3NkrHX+7iTKrXCK55XDwm
 9VH+4e5tYHXeOi1pK8RJ3LpDZQPvsjlLSerlv1eHVrAiEnrVjfe7zny9XvT/yBFxQBjm
X-Received: by 2002:a17:90b:1802:b0:3b4:e19:e127 with SMTP id
 98e67ed59e1d1-3b41cb5009emr30784112a91.63.1795998493074; 
 Sun, 29 Nov 2026 16:28:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Ori Kam <orika@nvidia.com>,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH 16/37] ethdev: fix unreachable warnings from switch
 declarations
Date: Sun, 29 Nov 2026 16:27:01 -0800
Message-ID: <20261130002752.2342213-17-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Putting declarations inside switch block but before the first
case statement cause clang to flag them as unreachable code.
Simpler to just move.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/ethdev/rte_flow.c | 71 +++++++++++++++++++++----------------------
 1 file changed, 34 insertions(+), 37 deletions(-)

diff --git a/lib/ethdev/rte_flow.c b/lib/ethdev/rte_flow.c
index ae08e100fa..393e365f9f 100644
--- a/lib/ethdev/rte_flow.c
+++ b/lib/ethdev/rte_flow.c
@@ -704,29 +704,28 @@ rte_flow_conv_item_spec(void *buf, const size_t size,
 		type == RTE_FLOW_CONV_ITEM_LAST ? item->last :
 		type == RTE_FLOW_CONV_ITEM_MASK ? item->mask :
 		NULL;
+	union {
+		const struct rte_flow_item_raw *raw;
+		const struct rte_flow_item_geneve_opt *geneve_opt;
+	} spec;
+	union {
+		const struct rte_flow_item_raw *raw;
+	} last;
+	union {
+		const struct rte_flow_item_raw *raw;
+	} mask;
+	union {
+		const struct rte_flow_item_raw *raw;
+		const struct rte_flow_item_geneve_opt *geneve_opt;
+	} src;
+	union {
+		struct rte_flow_item_raw *raw;
+		struct rte_flow_item_geneve_opt *geneve_opt;
+	} dst;
+	void *deep_src;
+	size_t tmp;
 
 	switch (item->type) {
-		union {
-			const struct rte_flow_item_raw *raw;
-			const struct rte_flow_item_geneve_opt *geneve_opt;
-		} spec;
-		union {
-			const struct rte_flow_item_raw *raw;
-		} last;
-		union {
-			const struct rte_flow_item_raw *raw;
-		} mask;
-		union {
-			const struct rte_flow_item_raw *raw;
-			const struct rte_flow_item_geneve_opt *geneve_opt;
-		} src;
-		union {
-			struct rte_flow_item_raw *raw;
-			struct rte_flow_item_geneve_opt *geneve_opt;
-		} dst;
-		void *deep_src;
-		size_t tmp;
-
 	case RTE_FLOW_ITEM_TYPE_RAW:
 		spec.raw = item->spec;
 		last.raw = item->last ? item->last : item->spec;
@@ -809,21 +808,20 @@ rte_flow_conv_action_conf(void *buf, const size_t size,
 			  const struct rte_flow_action *action)
 {
 	size_t off;
+	union {
+		const struct rte_flow_action_rss *rss;
+		const struct rte_flow_action_vxlan_encap *vxlan_encap;
+		const struct rte_flow_action_nvgre_encap *nvgre_encap;
+	} src;
+	union {
+		struct rte_flow_action_rss *rss;
+		struct rte_flow_action_vxlan_encap *vxlan_encap;
+		struct rte_flow_action_nvgre_encap *nvgre_encap;
+	} dst;
+	size_t tmp;
+	int ret;
 
 	switch (action->type) {
-		union {
-			const struct rte_flow_action_rss *rss;
-			const struct rte_flow_action_vxlan_encap *vxlan_encap;
-			const struct rte_flow_action_nvgre_encap *nvgre_encap;
-		} src;
-		union {
-			struct rte_flow_action_rss *rss;
-			struct rte_flow_action_vxlan_encap *vxlan_encap;
-			struct rte_flow_action_nvgre_encap *nvgre_encap;
-		} dst;
-		size_t tmp;
-		int ret;
-
 	case RTE_FLOW_ACTION_TYPE_RSS:
 		src.rss = action->conf;
 		dst.rss = buf;
@@ -1241,12 +1239,11 @@ rte_flow_conv(enum rte_flow_conv_op op,
 	      const void *src,
 	      struct rte_flow_error *error)
 {
+	const struct rte_flow_attr *attr;
+	const struct rte_flow_item *item;
 	int ret;
 
 	switch (op) {
-		const struct rte_flow_attr *attr;
-		const struct rte_flow_item *item;
-
 	case RTE_FLOW_CONV_OP_NONE:
 		ret = 0;
 		break;
-- 
2.53.0

