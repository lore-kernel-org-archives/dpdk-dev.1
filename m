Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556CB606A33E
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=njXfD0I0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 363D842D96;
	Wed,  9 Dec 2026 00:04:23 +0100 (CET)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 59EC942D76
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:21 +0100 (CET)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so974275ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771060;
 x=1797375860; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=njXfD0I087RTP34mlFgF8dtaUoxSu13sDNQ1HuXFIAWxfZ8RZNxTf9LL1490XjlQ6z
 TsuakbhopVYIxDAJBvUhiRSFeAnvuEvMcF4v6pcd0D2bfw/cR+cCleqR45l2p3af2SDs
 2NIi7TXRMi5+UyKOf2SJLhSHI77VK1JrSgAlBdKoNo/4tEZlyt6G/5pYSwJkPLJvrfl1
 Dzjvh5WL92Q4FRaxU++9tm6jr80TAaano2P18WyTm/ErTuOp44KFwcfeAvimDr5L0L9Y
 3b1KfUl/ZWWulJnJEAQIXbu8uOapvyP+0Jf/Lw+wGunejuRWZIoECg9D5IX7jg6arB9z
 Hz4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771060; x=1797375860;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Fr2NssRWUkBGxXz287xpkiNAgIaNc+CLayzwgPm8Lg=;
 b=wnyPOl8U2tkE/BiILbn5q2Muqv5GbQcWbA9aqB9n8eoEbFf7+AlLkfFM5i8MjQskPt
 RIEYg5Qw9xZ8nu5jEwo7XrDVycvhhXU7n53N6lC6ZJaZFjFcoJ2chQJazJc/fgKlZXZs
 hm0kBGkfgsbrx2Z4/xGC2i2giWb9hfkVTHAFqGqhXXmBdNFuJ/s+8ITjVxH0bEASpmyp
 eDXrrpZ5GiE1QKHFJFwGFG0mBY59pBk2UObeMi2cG4EEGCaG7hdartuNGTwZvTl0U3Zm
 VKuOsPyhzlX/Ya+sxgniYZwsQkM6zIXSYVzXPvcOkYBj7swWnazFqi5TKQHYEPU5hEmX
 4RXA==
X-Gm-Message-State: AB4q+uHtRbRmSMCUeLoT3VYWKyIEoS+VSI96x4MTLMuStYj2ESumopMR
 6fy2ksymS42hd6Jh9kf7wXykBNxq1LEY2Laf2Lo5B5ZvDIKis/8aRrITnME8MdonZONMRglpPXw
 UzUiRMzo=
X-Gm-Gg: AZFdTZc/RQ3Qtrh1S5EYDD/iOftWtd/A9BdNbkKdrWco5K1RDJ554Fq9EwYittgZtdn
 4qRfS4ROhZMyBvf9XOyN65eREFtLDU5PIOkXizbDosFCnnuBjucbWLFQo+knMvxwK9m9oMVDXbg
 tY+P1RaEgXqRDv0795ZontlRU5H1D5m/Bkrpafi0W7zCegKWt6oT31B9xUViyWbtLNvgOh6cJ66
 yese/Poxh/HcD3PaovFIo5OYMDOyR6ScSa4KzTLTQRBiEcydLZ0lU8IylItUPH4c1AYd5mvarAl
 iCchkUE3pvQaa1bvkWYzabphY12/5dzTqsLmnOghfmHa2Z+2vQ8epAloQ2+CmSlLXTHGvKgNqMR
 OY/baiYuLAyxvNoXIZYEgHfqD1OONtqQOIx4Y5DR8N5L3dxpJ6a1AZ2kvtCTZF46BuknLeWya2G
 eACiwtl614VvYLanc5yyvCGgpIQV4NRdM6vIxyD6PdYrp/jLT1sN2APBx5ldujKjiGsAaL3WbSh
 TXwE/CTwQgYdCxpo95g8O7wkBRMJp+IFNdlrAE/4PReLflRUivvFMpPt7zFvPBWCIZ8h+kMi0ky
 kFtyYYMg0xyjLac36/BnEgjT0ygsVUonc2P+whALzy17OlQ0Cc79IcwQvwS/Ykwk0E5Z
X-Received: by 2002:a17:903:468d:b0:2e6:913:57ed with SMTP id
 d9443c01a7336-2f42c55eb65mr7846255ad.14.1796771059875; 
 Tue, 08 Dec 2026 15:04:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Jakub Grajciar <jgrajcia@cisco.com>
Subject: [PATCH v6 20/68] net/memif: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:04 -0800
Message-ID: <20261208230338.1352062-21-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

