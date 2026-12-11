Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA08606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KaINnY/v
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A950142EB0;
	Fri, 11 Dec 2026 19:48:58 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 5CAFB42E7B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:51 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso372829b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014930;
 x=1797619730; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=KaINnY/v26+/WNNcQw5j/riTGqR2TEOPKyHkQOGLsEirYg/o8S9m7sRE0wgQSBNF52
 bNk88tMUzVLqExkeB/ndqF/nN2oPyTA6V5Werdb2xD1+EiYiJJPlu/7e/e2u+A17NB6b
 4rsv7yvJsp7lBD8BDuaSKo+anZPal/ItjnAJCfP+71qH5GA/TgcVcyT43/h5qgveVJsO
 TApQcdiYiConRtpOCmfk0FdXEuPAlD263o3uWJ0RvBbvHUWDyZUuEj01ozOU2hEegvUm
 BNbR2wtkBlLOIYYd7G4UgsuGflQeMYJCa08qQU2Mq7MzJKkCgWcBMtv1cUl+OpehLJ+0
 0qyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014930; x=1797619730;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=Cb+M18am/LM4Cq6xiP7za+VsZ9zR6cwzXsbmjUp2b9RnYdSXPxeEMuIuyD7kYbZ1Fa
 881lMTMnjorShAFKk6N8PCbF+5Gy7tlGKKvV585bEPsvYHUlBS6w1ogPeG1vvnBkJeFn
 Wyjz7uNe6GJi/GhrXB9ADM+U4nw/290cQJLZl02mLz3hs6T4FZJTGzLELC0TUtAiNSik
 VajsSKoDKMmkN3a7pT2ZQAL9pVkzPp1Jhrhqbl0WhW2ZpiAnWFX5pQG+MrxK41mhirnE
 4k2/lvuAd3LaO3DtvdDhY/lNWB3L5PVcqdeNNL5sT51LE32wlyDO2WVtpS6Z9wKiDp3+
 zGyw==
X-Gm-Message-State: AB4q+uHeIW1dPKE8RRIVtbGL1gkT6Co9+0g5W/fnEIZIMp1w1RorvVoY
 ctrlWaenYPWJfuvDjJRak/3b/pZppl/z3Vrz5SV+KyVMLDaesy0/p7cMcL0MGQoG2aKP6iMWh0k
 1aqq+L+4=
X-Gm-Gg: AZFdTZfq1VAm8DPLQgbZZk/qS9lMPCB5qf9flcSOJ8wP70rReQsT9oAtqKFkWQok0pH
 rjbWKSSxlNUY/fjaMbq5mkB80dzRMZ3du5bZj2KiqjVXTCWQOqfWRSjKIHk+V7IPlCJKmshlis/
 nfl3fLzwD/qHrZdHnS7kh3Ssa+08XBHqglzVlFDPXzalQ5c8pzs5ttnqVkfZDeXBvf2UPALmKMz
 Fnrh+/2vcW/5TEU+YbqGotYhTMz88c41Fy18apzy3Rw48RYIWMZUbZazmxHkjc4Rh6CXGFEQxvL
 R6kMfHs4qINWl9i9SDoNL38zpPX07R1FeYLFUkaH/3iqmD55C4T/BodFVhGxCFDGzTeHl1Q0eXU
 Z2BnujQW4lj4sjvHlABybjGy9MI5KhQTPWhUXj07fw42JvaxXxZTWYKHIX6k936y4PDKDUqkLph
 rE/ugMHWVmlBAXYF7gxKxRRx3Y5Nm/rNLrqeVDQ7FvfLAiGUbEOB8/7BQ0Hbm7GHjIheJbgJBz4
 QVjoc0ofUhrOiPhcaw6naDK3mT7jO7TyTuoPxDiWJEYv4Ww7Lh3d9gJDhBZpb32kJBM3Hh7DzL4
 YG6Y4pBJB0EOphdw/Bf6lUkOkdQQyVe/+sQ84331YPK2gXvGV++Qibf+VrG9ZIk6t1NArBg80Ka
 btM7e1rbFbkxMLw==
X-Received: by 2002:a05:6a00:3d01:b0:8dc:bcd5:73a5 with SMTP id
 d2e1a72fcca58-8e7c895a1ffmr3183575b3a.52.1797014929714; 
 Fri, 11 Dec 2026 10:48:49 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:49 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Jakub Grajciar <jgrajcia@cisco.com>
Subject: [PATCH v7 21/69] net/memif: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:36 -0800
Message-ID: <20261211184829.1063545-22-stephen@networkplumber.org>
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

memif_set_id() dereferences the value without checking it for NULL, so
"net_memif,id" with no value crashes. It then ignores the result of the
conversion entirely, with a comment noting that zero is a valid id, so
"id=foo" silently selects interface zero.

memif_set_bs() and memif_set_rs() check neither errno nor the end
pointer, so a malformed value is taken as zero and rejected with a
misleading message, while an overflowing one wraps into range.

memif_set_owner() is nearly correct but does not reset errno before
strtoul(), and rejects UINT32_MAX which is a valid uid.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/memif/rte_eth_memif.c | 73 ++++++++++++++-----------------
 1 file changed, 34 insertions(+), 39 deletions(-)

diff --git a/drivers/net/memif/rte_eth_memif.c b/drivers/net/memif/rte_eth_memif.c
index 0680dc3947..748810c71a 100644
--- a/drivers/net/memif/rte_eth_memif.c
+++ b/drivers/net/memif/rte_eth_memif.c
@@ -2083,45 +2083,42 @@ memif_set_zc(const char *key __rte_unused, const char *value, void *extra_args)
 	return 0;
 }
 
-static int
-memif_set_id(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	memif_interface_id_t *id = (memif_interface_id_t *)extra_args;
-
-	/* even if parsing fails, 0 is a valid id */
-	*id = strtoul(value, NULL, 10);
-	return 0;
-}
-
 static int
 memif_set_bs(const char *key __rte_unused, const char *value, void *extra_args)
 {
-	unsigned long tmp;
-	uint16_t *pkt_buffer_size = (uint16_t *)extra_args;
+	uint64_t tmp;
+	int ret;
 
-	tmp = strtoul(value, NULL, 10);
-	if (tmp == 0 || tmp > 0xFFFF) {
-		MIF_LOG(ERR, "Invalid buffer size: %s.", value);
+	if (extra_args == NULL)
 		return -EINVAL;
+
+	ret = rte_kvargs_to_uint(value, 1, UINT16_MAX, &tmp);
+	if (ret < 0) {
+		MIF_LOG(ERR, "Invalid buffer size: %s.", value);
+		return ret;
 	}
-	*pkt_buffer_size = tmp;
+
+	*(uint16_t *)extra_args = tmp;
 	return 0;
 }
 
 static int
 memif_set_rs(const char *key __rte_unused, const char *value, void *extra_args)
 {
-	unsigned long tmp;
-	memif_log2_ring_size_t *log2_ring_size =
-	    (memif_log2_ring_size_t *)extra_args;
+	uint64_t tmp;
+	int ret;
 
-	tmp = strtoul(value, NULL, 10);
-	if (tmp == 0 || tmp > ETH_MEMIF_MAX_LOG2_RING_SIZE) {
+	if (extra_args == NULL)
+		return -EINVAL;
+
+	ret = rte_kvargs_to_uint(value, 1, ETH_MEMIF_MAX_LOG2_RING_SIZE, &tmp);
+	if (ret < 0) {
 		MIF_LOG(ERR, "Invalid ring size: %s (max %u).",
 			value, ETH_MEMIF_MAX_LOG2_RING_SIZE);
-		return -EINVAL;
+		return ret;
 	}
-	*log2_ring_size = tmp;
+
+	*(memif_log2_ring_size_t *)extra_args = tmp;
 	return 0;
 }
 
@@ -2193,21 +2190,19 @@ memif_set_owner(const char *key, const char *value, void *extra_args)
 	RTE_ASSERT(sizeof(uid_t) == sizeof(uint32_t));
 	RTE_ASSERT(sizeof(gid_t) == sizeof(uint32_t));
 
-	unsigned long val;
-	char *end = NULL;
-	uint32_t *id = (uint32_t *)extra_args;
+	uint64_t val;
+	int ret;
 
-	val = strtoul(value, &end, 10);
-	if (*value == '\0' || *end != '\0') {
-		MIF_LOG(ERR, "Failed to parse %s: %s.", key, value);
+	if (extra_args == NULL)
 		return -EINVAL;
-	}
-	if (val >= UINT32_MAX) {
-		MIF_LOG(ERR, "Invalid %s: %s.", key, value);
-		return -ERANGE;
+
+	ret = rte_kvargs_to_uint(value, 0, UINT32_MAX, &val);
+	if (ret < 0) {
+		MIF_LOG(ERR, "Failed to parse %s: %s.", key, value);
+		return ret;
 	}
 
-	*id = val;
+	*(uint32_t *)extra_args = val;
 	return 0;
 }
 
@@ -2312,15 +2307,15 @@ rte_pmd_memif_probe(struct rte_vdev_device *vdev)
 		if (ret < 0)
 			goto exit;
 		ret = rte_kvargs_process(kvlist, ETH_MEMIF_ID_ARG,
-					 &memif_set_id, &id);
+					 rte_kvargs_handle_u32, &id);
 		if (ret < 0)
 			goto exit;
 		ret = rte_kvargs_process(kvlist, ETH_MEMIF_PKT_BUFFER_SIZE_ARG,
-					 &memif_set_bs, &pkt_buffer_size);
+					 memif_set_bs, &pkt_buffer_size);
 		if (ret < 0)
 			goto exit;
 		ret = rte_kvargs_process(kvlist, ETH_MEMIF_RING_SIZE_ARG,
-					 &memif_set_rs, &log2_ring_size);
+					 memif_set_rs, &log2_ring_size);
 		if (ret < 0)
 			goto exit;
 		ret = rte_kvargs_process(kvlist, ETH_MEMIF_SOCKET_ARG,
@@ -2333,11 +2328,11 @@ rte_pmd_memif_probe(struct rte_vdev_device *vdev)
 		if (ret < 0)
 			goto exit;
 		ret = rte_kvargs_process(kvlist, ETH_MEMIF_OWNER_UID_ARG,
-					 &memif_set_owner, &owner_uid);
+					 memif_set_owner, &owner_uid);
 		if (ret < 0)
 			goto exit;
 		ret = rte_kvargs_process(kvlist, ETH_MEMIF_OWNER_GID_ARG,
-					 &memif_set_owner, &owner_gid);
+					 memif_set_owner, &owner_gid);
 		if (ret < 0)
 			goto exit;
 		ret = rte_kvargs_process(kvlist, ETH_MEMIF_MAC_ARG,
-- 
2.53.0

