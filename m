Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2206606A32C
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcbMzpAG
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0803140191;
	Mon, 14 Dec 2026 14:52:39 +0100 (CET)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by mails.dpdk.org (Postfix) with ESMTPS id 0AEE34029E
 for <dev@dpdk.org>; Thu, 10 Dec 2026 17:48:44 +0100 (CET)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso334045e9.0
 for <dev@dpdk.org>; Thu, 10 Dec 2026 08:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796921323; x=1797526123; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lg7uvQTxE5UXT6ImoybU2/XCpHa2aUMP0zmahSrI51A=;
 b=VcbMzpAGVdQjb3WYYjY95ERGmOXtojMke0YVgBHaHysyxs5aEaaxFS1Ux8i86UDe7v
 Q27Sral5mE3mBFXkfO0aKfzgV0dhHqozVOKG1rQ8HenkZAtHslzjTFY6sYOGbbXioNJT
 KhDLAmJ+ckKKmXDQbcdiqUl9Oumyaepwjfris1HSPtU/e2OOGtPz5lXUNwg7sRDgeFOj
 fSo2yWzOzPOfvlRax1N3cS05xKJiIprqHGzObDbNlSeXpAToO3CH8bdIt1tfoWXsrvma
 eYbICAh9cYih2lxEROZjXk9wQ7XKgxGlnN0TR8wCZQlOsP4ICnUYBUELcKQD5gmAU8v7
 b7Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921323; x=1797526123;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lg7uvQTxE5UXT6ImoybU2/XCpHa2aUMP0zmahSrI51A=;
 b=nn7TrOgDED5eyRQu+aHAN+XeKbG5DH+f1ObZeYweF+ycEir+HdMbRw8Rvp//wQfFBh
 YYs0ob2kxtoff8s7YzXqvi3y7C3ywtbhQYcFy73Gi0kxzwMbxJqVXyri+GRIdJe0qfic
 sGcroPSd8bxgp4osVFRQ8B0pIuPVgJKM2cdIwL7AxOi+WTBZ5yGzL0B5Llrp//7t86Kw
 LjHf7St4mFg56AA+RFaNmYIG/ZXujV1Cmlig01KqTR0fEH3UcJy19yciDH6ANsGnG3ZL
 m4TAi8YdkTwXZ0OcWlpln9+wYTDVNkaHJ4UO2baA7cVMF64br51Ve2z/NI1TCSGh8doI
 QoAQ==
X-Gm-Message-State: APuU4Z9xYaM1wp2gSCgvysKre1sv3NrO7DT3MALX++tJ1ftxhCDgHMVy
 KXzikbY+Hah/BbN+fFmxVNCrVFvkMgJ8ZLtlMyF1Hcs6SfDoHBO30RYi
X-Gm-Gg: AZFdTZdPjZEeQV2BXdGaTimAdW2a+f1c5uNDhWoTBCmP1ipgGYFKa9ZzpfgKi5rrDIo
 yZAxL/SsySt/q2i3jz03l2QOupu7lL9hxP2fQ9P5F0ZHDYOhR6Ze2T4NAAoiJ7JPt4Nl54trOqw
 ZRA1b9nGfNd/hZJu7tNHO7I0PTqAU1M1Td7zYF5b6fZYiLtKy4RyAL6jZoOLirO6s6ERepeYip1
 AQUOHfwdw0lPKoUBbUsrjz4uSFxJw0NjiCvK3rYFFeEUNx7wFHFNs86lPKFAaWDo73fK5LVJj/0
 KrAD1eg1NqJLfnXoGJCJu+LyRBMK2oMX21ktk1S9LtkyY7Ythzrq2cd6/8p7YRw3XALMqNHXvQw
 Lvog8ijnKPk4Ssyuxd6VpMFxluOjyy0GTW4jqVouEALPWQSHyMAyh90QNfRN48H0CnLb6cp+ieX
 06gdkFLs22LmQOPhdioQxIRF82yJT241pQXuuuLYNwneX8qn84quroh78ZTL6usTAmeOv8A9t3Y
 AnlQyrTW0hlHz9Z5WibUIHAI9AQs8Pp51dj+Tx7ooK4fmtneBEebmyt3TXzTsoJQVKVM5qlvscy
 3PDNGo2EC5kz/TpRSbkxC0SOPl9b8nn6Yr2Vx6RQwYFlTx1s
X-Received: by 2002:a05:600c:674d:b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc0ecc4345mr110037305e9.1.1796921323272; 
 Thu, 10 Dec 2026 08:48:43 -0800 (PST)
Received: from localhost.localdomain ([188.254.126.3])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2731edbfsm785025e9.14.2026.12.10.08.48.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:48:42 -0800 (PST)
From: Mark Bulatov <ms.bulatov7@gmail.com>
To: Cristian Dumitrescu <cristian.dumitrescu@intel.com>
Cc: dev@dpdk.org, stable@dpdk.org, Mark Bulatov <ms.bulatov7@gmail.com>,
 Alexey Simakov <bigalex934@gmail.com>
Subject: [PATCH v2] table: fix overflow of 32-bit fields
Date: Thu, 10 Dec 2026 19:48:34 +0300
Message-Id: <20261210164835.8010-1-ms.bulatov7@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261113142559.5730-1-ms.bulatov7@gmail.com>
References: <20261113142559.5730-1-ms.bulatov7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Multiplying fields of type uint32_t will result in an overflow, as the
expected result is of type uint64_t.

Fix this by using type casting and changing the type of group_size.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: f7598a62d114 ("table: support selector table")
Cc: stable@dpdk.org

Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
---
v2 changes: Correction of the description and the Fixes tag.
Add new declaration and casting. 

v1 link:
https://patches.dpdk.org/project/dpdk/patch/20261113142559.5730-1-ms.bulatov7@gmail.com/

 lib/table/rte_swx_table_selector.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/table/rte_swx_table_selector.c b/lib/table/rte_swx_table_selector.c
index d42f67f157..33c18344b1 100644
--- a/lib/table/rte_swx_table_selector.c
+++ b/lib/table/rte_swx_table_selector.c
@@ -177,9 +177,9 @@ rte_swx_table_selector_footprint_get(uint32_t n_groups_max, uint32_t n_members_p
 {
 	uint64_t group_table_size, members_size;
 
-	group_table_size = n_groups_max * n_members_per_group_max * sizeof(uint32_t);
+	group_table_size = (uint64_t)n_groups_max * n_members_per_group_max * sizeof(uint32_t);
 
-	members_size = n_members_per_group_max * sizeof(struct group_member_info);
+	members_size = (uint64_t)n_members_per_group_max * sizeof(struct group_member_info);
 
 	return sizeof(struct table) + group_table_size + members_size;
 }
@@ -269,7 +269,8 @@ rte_swx_table_selector_create(struct rte_swx_table_selector_params *params,
 			      int numa_node)
 {
 	struct table *t = NULL;
-	uint32_t group_size, i;
+	uint32_t i;
+	uint64_t group_size;
 	int status;
 
 	/* Check input arguments. */
@@ -288,8 +289,8 @@ rte_swx_table_selector_create(struct rte_swx_table_selector_params *params,
 		goto error;
 
 	/* Group. */
-	group_size = params->n_members_per_group_max * sizeof(uint32_t);
-	t->group_table_size = params->n_groups_max * group_size;
+	group_size = (uint64_t)params->n_members_per_group_max * sizeof(uint32_t);
+	t->group_table_size = (uint64_t)params->n_groups_max * group_size;
 
 	t->group_table = env_calloc(t->group_table_size, RTE_CACHE_LINE_SIZE, numa_node);
 	if (!t->group_table)
-- 
2.39.5

