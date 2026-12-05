Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6421606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TGP1qN7G
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D49E9410F1;
	Sat,  5 Dec 2026 07:26:15 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 6A13940EE3
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:11 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so921694a12.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451970;
 x=1797056770; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=TGP1qN7GtcfOjCYngTs87LLTUNbmABWkqbuVuikn+Usl32bKb9Fm/itxgqIc/v0INu
 BPWzymMfckHKQl95tYN7pXlm90SznYZfXPxfgQuUb/yIiULNnW6Qp/BdjdAC9ldqhS3t
 HT98RvVkWdqMJzvYIesCqNrjrSiWUy91Qb5Ki7Qg7w4iYvzRmgPfzbitq9xOAGR17qrX
 Qkkiv6PV4kc8O4hxh16RNpov4PgcoKPBvcsgjR+IVohECmRO/CNwLm2iilPmPZTGl8bs
 viz31P0qVIlAyiNqDdItbN6lnyP5FC15ZJHkU2uI/VjnmcComT33jCFiaBkivMJZx9wV
 TDlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451970; x=1797056770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=qhBvLdTMuhXK05iZAI7eHx6DNM6e2ue6KDhU8xU3vYxyN+sFzLXCQ4VZLobajnL1yB
 0w0em+hB6XLNe4JP0+GbruB1sjcrdEk7Ahn/DRm58QLjLcYsjH1ZCPAAlgQr8sUqGBiZ
 rXxt6Ke7ZiJTyUG6/5F6PzUTq8VwjhI3fyKIi76/lXuhzL3jPehNT2D0AQtKsT+j+dhg
 Zj2Gzgl9RpdznmIRbtwkyGVZoSdzyGhPVmRLhCVjZeeoJsAYH16plt9QA3CQu1jHjnjX
 q9qKoNXarXrjxIxSsfy9WxlSsNfHwGOepfHx8cA3hdzRsWWTcMlA/vEVQQXtywJpcqZ6
 ZL2w==
X-Gm-Message-State: AB4q+uEaZnb0ZKM8hDKh/YTc/VK27YtU+ys1Ozu6CtUmBTsCfuOUPHfb
 s6q1G1uv4xS85kcdXJHLVOAG7cyxhYd43orG5/+t69KgbSfKvWlwUgCJl/93AzDp02h+VmZNFAH
 Qez+W1kk=
X-Gm-Gg: AZFdTZdCDB/1/+yn2slJQZUhoMChPbs519oqKciC4EfpqK6mCMjK/ayJDB/szPVk9cE
 HgblhM/PcNffOKO732S0t7g3eYOVILwr8fcaoyovbz9l1VCe+8ZTNJydmQ7mDZsa5Sz4tCI5pvL
 6h0XVh6m7IivEfGOOkcA4DhNJi7JQJmbOQ8AwGo3TTPUPsClJffTZNgUYVx0gnoB5wO/u4T2NE7
 RtZLY/h6dBZEOaoH+C0hrhCY2YNA96WWRQABRRJTWYf4enwbCAXBedbUnk0hZ0SWp1Fyp389VPQ
 anOu3JhQY6kMoFrltPETtKaYWkBR4KozM2bqKDJhjfDbTcNKJ17IdJ16PmHd6x50Aw/cbW+gc96
 hYY/0niWJUn8Gyxme+gWYM6XMQ1Lx5wY9mjoNOeA1bQKNvgJejj3HGoLOE+PeaG5g4OMkNMceQu
 noYe8gUK8LK6OqwQ6UgTFGGVOt6Jsq/epI9LHpVgaXzT9N/i5GRY36RnuOe6hcmZdyIXzvQYQB9
 cMHn029EKf5hkKt6LAaM36idKBPc9UKOkaA9tB6lPOlYlK77mMPfIZ7NAL9FsmW5XYXyEhI8qAS
 Y4shyexBquQrQ8OUvXCrcgm5YftMcwg0GE78EZcdsdSKnTy9kqa36YmAs7S1W1uf6jaUAex/IkZ
 hULif10ff4JZppQ==
X-Received: by 2002:a17:90b:4987:b0:3b0:ab34:afc8 with SMTP id
 98e67ed59e1d1-3b5e0649e55mr3441160a91.20.1796451969849; 
 Fri, 04 Dec 2026 22:26:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Jakub Grajciar <jgrajcia@cisco.com>
Subject: [PATCH v4 20/68] net/memif: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:57 -0800
Message-ID: <20261205062551.19553-21-stephen@networkplumber.org>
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

