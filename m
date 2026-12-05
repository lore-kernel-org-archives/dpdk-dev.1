Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6907F606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ttOQH306
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4F9BC4270A;
	Sat,  5 Dec 2026 21:52:51 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 343EC41156
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:49 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso1164859a91.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503968;
 x=1797108768; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=ttOQH306lhGf6Q1VYx/mtuIAwi+WSATfEuFKvVxz2mi6uCfYkuyLSKzo7Qh3Qa6JbE
 9dbhFcsPZ8K4sy7wF2t7f5semBeeqaTSLq5jLitj8UwS0qGF/AgxJGjl6WnjP6jxLFcc
 DvhH5m+Six0kQDZKUfrJ9qszpOdswb1fNopzYQsDg1L3XJtiXEgsSHrVIPKoM/+gDTRI
 8timFJIn47kAixcemNw2ZkG6nD1nKU++oWD/cHoAaroQJHc5kQW4OhAkVlghsjtQQmud
 2LR/k4Zdxg438iQK8UQZ/rIMyMvhclic3TKT0madEMzuzqZXMyAF97vkpQwn7a2X2F49
 ZrjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503968; x=1797108768;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=0eLj+txvt5LaAYoyNBUS7k8/LzEV9Bn4oEYeJffc4eAE1K88adATGQrGBMx2K6//CL
 QqEZRxf5eK+JZhutFnyN70GTpM/OhDzHjSF263CIv8xOF5BR03sc/d/CKSnO/nKUj2Xk
 zOQBh48aT3bJ+xprogAA9Qjg5c72ZYIzY8uHxI+ivrYjXl2RIVWA0PJ0bdjMc+jeKf1w
 /bSy/stDmDyWgibhyJ9nHSOvJPXcNIYH76adNBiqBj5wrO5QANc//T4Ab0QfBuTE4uu9
 IvxgsuuiRyPgPRZTTEZN8m0kQx424mIFJFpnW9o7BhOfMXQex0oiftrcv0dLhu9rwK6J
 3cPw==
X-Gm-Message-State: AB4q+uGfiIsM1yeSJSwqQRZYx/Ca9UEu0uY1c+8oPWbz7zsWsGZNPAso
 xiFKmgx6JhrZyyfemWWM14HRdi+CYnqW7FvJimJD/Py/4Ske25pQ4SuBcQFqteUNm2KiRjGUH1H
 Le64g
X-Gm-Gg: AZFdTZdZ7Iol7hKYxmcIyCJtILRPx6tnb4xIHS8hOsNjXnjsljzxcU9KwyyyQ3wzMA4
 WMKkOXIpZLfSxeVQmQo7Fcbw5kkdsSgvyUcqH+JS5po0BJBECcpQaB33Rl961OWzZ3dxCS14cGI
 C8uIpYaOGaIemkMf6nrRHGNHqhonJok3cy6Ep2r+NdTyEspuwE57aesjs5QKtcYijKeImWHkHyx
 W+RuGWXefCR54zkX8+axDy/W0ArPDKOzq5MMoW6MURMbg+JwAnQkpq7ARqGcmZpaJ+sxfK3BBk9
 Q1ekWvj5yzD4es1SfHPP3pd90uiNczLJ9h4P3CHufD52OgIJAeT8pDp1v/pQIlbn3TAVICGZIib
 vznXKfXC+ga5o7y26QrjyvjQiRYQal3ewMtui1d2hZ9D7UBHQJji+3CM9oSEpHS1ItAglRPKofn
 AIZLhLuc3V1pkdznwMONVecspRDM/45KNP2ICR1WKWj2keyIpdJc6oDuoKiQsn6dK664zZOZ1Ix
 J5FXhohu/AFV3tOBgXh6zGTgQQ/LhXOhVnqZnKSYkYePTR4JQ1FuCYGP6rSxe4HSURnVPD43lC1
 jatiydI8o8UJcAechOLH6PyaQ6mNUNuLWiqxvlhK88cLdCFsLvnwLFkZuPoGV8hBOWQj
X-Received: by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4 with SMTP id
 98e67ed59e1d1-3b5e06924d6mr5223531a91.20.1796503967667; 
 Sat, 05 Dec 2026 12:52:47 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:47 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Jakub Grajciar <jgrajcia@cisco.com>
Subject: [PATCH v5 20/68] net/memif: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:51 -0800
Message-ID: <20261205205221.1131118-21-stephen@networkplumber.org>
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

