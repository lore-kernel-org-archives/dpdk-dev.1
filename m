Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFFB606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ck081YlH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 384E040679;
	Mon, 30 Nov 2026 22:52:30 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id B051D40671
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:18 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8b3577deeb0so4932876b3a.3
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075537;
 x=1796680337; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5W5c+im96PGZoHbm/fd+Q1h1JP8KLuOz+pptsxTpuj4=;
 b=ck081YlHFf2eWRRfc/whvdiyuFVeDgkwAL6G/9rSYWAdVx+XbMzPX4STv3pgunAk80
 eQFxI/aEkkbVNT2ClapdiZXy9MbpLmDLaewiApVZf0pHPbvT+59eN5vzKBZNmekOYqtw
 9LXIn46fSGwFDvJmlRx+mKw1k57kwyc3vo90T2RmFSpqbwxrLDSuT6dIXQE0PnvezcYX
 RhEIIfI+nkET7Y60iQ8BL9JFn88ppcfBfLQrv5ibUWbZsjnc6wZe9PnMsnKtr594aiBX
 7zLwJ2AUzbtx7d/Hgms/DXkicbps519yG6cQI5qghjLMRkai57yFVMyVaJKWKeserPKk
 bX8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075537; x=1796680337;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5W5c+im96PGZoHbm/fd+Q1h1JP8KLuOz+pptsxTpuj4=;
 b=kCOddsyhDv+uX0omGHwxqNqLJQVF8qq2grwI1A4X3hRLhk/k8OTdvZfT1YaW8rfJqG
 POEeguraa/gf51Hw8ZVali9itmklG5fwhGjP487cwKkQ8DNKJ0E+IWHz1mBVhT2VDuQB
 caA+/9i3lW2s87gPRWdlWPoVAfhJhIGQxrA/PFPhoJ1anezz3y/T4952RVYXi5nQbECU
 DaCE6RhZ7HN2NIEWnacAwd2MrSSumEnNQmKHwVA+DwG/4bq4ok2DpH9MnZTGRo/NEMJA
 S0dBkreK6ylBQDB8I5IwY+jaxyYO3We90r5gekWVuXM9FmpnKGwNEzF4avTCYhzMSQsD
 bKbw==
X-Gm-Message-State: APuU4Z/1Lf/FgIgtC8vJk0CwM5TYeg1NgR+/CobxgmCXIxMlLHD5lSg9
 RLQxPqHYzfTgAgTgpV/kXqZbv40pZ7/4UDcSOVoyDBm5UTSD0RmSjWu3xK1pvoZFoeh7xbTdqgk
 PoM/dJbg=
X-Gm-Gg: AZFdTZe6w+JATJwPRIciWwub6Aa9EVm1ylrA2GOGpA+jnrSTGHJr41pCsGJpNPw4g8u
 26nIhjZL+oie1WMYyFnDhbTfMGpSbBvfLwRYFq/IziMTk/Cvpy4b/zTIdAhL0lCHUT+UvSxbBW0
 nAdhOkN+thnvdC88mXsPHOIZyAnnBdgHpA9PwhyVVsrLdpv2aZtv8/akJHGyhhBBWhIi2CQi17q
 glqHWOfOyRw8X5j3x4QeNnIXuAJtr7ttpGBx4Qridk+F4Jwjsb7uQhGIzSbUmSSLQi8BwYWFysY
 FcZqLhzm9jByVE2jPukNooKwmpKiJueEZb/ucw4LW2ll2zWA8phsOTajQop9hw3ZTO5UfysdlDX
 AYbUNicbJQMHHLedueYqghYkqdHiPVJK/HuqqrXUbZILHenRgqR75oeTe+nVKxVHVVlMMXypIX4
 SHXZinNoR3V9t3JRNHx4kI7LeHOEELfQACj0YjBghf9p7JJhjt/HdR9BxeeYPt5srfwtdZO/kQs
 J6nOsKKE9F6jP5hKnLOZs7lr3rBk7YP1UxUdSuIkIjTBBF/2hDg8YRJQJoSHhKZgjFD9WGTBOF5
 9vjiUIjAuCKGiMaU5U92CjVjiRzDR0mIrfOMbJqBwpZ4NvPMg5rbLyoYHTmebKg5T70Iq0lKD9y
 ZfVUBR5F7xR9jeQ==
X-Received: by 2002:a05:6a00:bb8b:b0:886:281c:98dd with SMTP id
 d2e1a72fcca58-8c87c09e5edmr29761538b3a.26.1796075537104; 
 Mon, 30 Nov 2026 13:52:17 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 17/38] ethdev: fix unreachable warnings from switch
 declarations
Date: Mon, 30 Nov 2026 13:49:23 -0800
Message-ID: <20261130215203.886245-18-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

