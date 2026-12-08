Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C246606A32F
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OIlqzoFU
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 016B2427A0;
	Wed,  9 Dec 2026 00:04:24 +0100 (CET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by mails.dpdk.org (Postfix) with ESMTPS id A9C6F42D89
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:22 +0100 (CET)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so1279315ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771061;
 x=1797375861; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CqAPMSgYqr+0a0IqrflyYXAid6FyYUU1vEtsBi5ICsQ=;
 b=OIlqzoFUq+Ml+xy9F6msEn5Xgo6jAXbC3eIzD47c4FWXWZbzps+5yOXPKolWCKBinD
 Rkw2lA6kc/DgUnsfwFpo4gwIdWeSfN2zOmOUvwutZb/h8syG8DAIHXcceyR0kt7Jiwew
 bED+tEbyo0XTsUlLV2E6aeFeSVB0hkfjChTg+VQO9B8LLMhVbrRFONXe31vBs3A/JkbR
 4KMRkrC5YjuSuFjeHCbnGRagtX02WqEZgbPKshpOcAOdU7XkvryAaRKkcIVoTgZrA0nW
 BfL+YJCfpFBAaMKJK2Z5EYjjjRoOe67AIS7BOhgdgbvuvI4M1et+24wHV4Gl+d//WuOC
 yTHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771061; x=1797375861;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CqAPMSgYqr+0a0IqrflyYXAid6FyYUU1vEtsBi5ICsQ=;
 b=mZilXPwr8MZziiRFYJj/96B4zS4eRvxP2aSX6Jpz8bDfuc/yP4AoO1+f5yroD/Cvbp
 wiswRtxKQDQPlgonX5L2HNJWDY+NZYDXr1NrfYg0GdKCuJkcLkp67/hbhbgLlh3QEkKr
 NEi03mM1wilaMoQuE7JHRzHUSWrYAbds44BVovGNObCwCAa8J1r9ncSd99fMUhVxl7BZ
 3G51F/QTjKS+zXfEx/gN20Yl56SO3wwEI0x4HfL0k0/WDxwJEEA7u/+gtoSKuqP08FTA
 YmapCVbIngqu9EJRoTG6RxF+ATUK4kMtdOiYE9s2GgJtbLERW4bn+88X+F3XNP3yW+Xw
 L7rg==
X-Gm-Message-State: AB4q+uF7h08K5ggo8U3eWoNgsV+lALAKVfR333TgunHZafD2sgLTeSCN
 LgMcafICurFSxSgHUyBkWMslplqX/mC6DQvfYf7kCxerJqwvn38/Ch1hFr4EKHlrDBuX3Ve/QDZ
 KuQoCcjQ=
X-Gm-Gg: AZFdTZcQZQk3lVUkrgD3YotbFk4ulHjYfZmTwqHpc3maQkYGmDOuJ/dGhat5Hz2A0xh
 WPGfyqbUK9fWbcgHCOP9uu+Wc4Ez9P7sYlOtXZNnH0jGgeDybx+emgYlmcE3ZoPSumNzH7of02L
 E3Uw32ekdnFoCGwYMnN04qCNDNN+EwCszvulpn7xOOASN+RtPh+vy2ffX04EIucNhR+I2UT7yVB
 Uj5sJunPy3NGkIk3pAP4FXSGIV41RxCFrtmao0PJBwEzXvGuL9oA+yLMMds7M+N7GmZ0EjFwPAR
 uv7E2aMlu0OQOXEVkrb92sMF2eXwp1MmbLpp3zn6laJnxAEAGRB+8xlyqHdNkE5yHJn6vASKgpy
 0g1lnibwjM3oBVU7r/f/C3bWbjZuQSaKvjytmhuYACEMnVbL1n09+tklP32i6My9uzlDh9fA1CV
 1IRcQF+nAi1t6U5NtVJXFADAe/iA1/D6yi7VYvPPwRfFKnmI3MTNFiA+DwCadX4w/aCQcwoGjul
 3n7lq9/ChatYXBMOAnJx74dDG4K1qoAqHsFsq48S5hT4ExowXeTeBciMUMaaoRTMkM/qR5N3DMF
 w1qNVVJ1/ooRa4iStsMCNz13ttnZJVyikhf4AvYuKJsh7EpAb9COWGdYc5SmX0bGmkceO8hZT+A
 OcCfs/0CWfKDwDw==
X-Received: by 2002:a17:903:324d:b0:2ed:146c:cbbb with SMTP id
 d9443c01a7336-2f42c3ebb96mr8046715ad.17.1796771061144; 
 Tue, 08 Dec 2026 15:04:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 21/68] net/af_packet: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:05 -0800
Message-ID: <20261208230338.1352062-22-stephen@networkplumber.org>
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

The open coded parse_uint() is correct, but the same checks are now
available from kvargs. Use them, and express the lower bound as part of
the range rather than as a separate test after each call.

qdisc_bypass and ignore_outgoing are booleans, so parse them with
rte_kvargs_handle_bool() into a bool. A bare "qdisc_bypass" with no
value now enables it, which the manual pair loop here supports without
any further change.

Note that both parameters of rte_pmd_init_internals() stay an unsigned
int: the address of each is passed to setsockopt(), which expects a
four byte int.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 81 ++++++-----------------
 1 file changed, 20 insertions(+), 61 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index fbaea57615..1c2da2d6da 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -15,7 +15,6 @@
 #include <rte_kvargs.h>
 #include <bus_vdev_driver.h>
 
-#include <ctype.h>
 #include <errno.h>
 #include <limits.h>
 #include <linux/if_ether.h>
@@ -70,7 +69,7 @@ struct __rte_cache_aligned pkt_rx_queue {
 	uint8_t vlan_strip;
 	uint8_t timestamp_offloading;
 	uint8_t scatter_enabled;
-	uint8_t ignore_outgoing;
+	bool ignore_outgoing;
 
 	volatile unsigned long rx_pkts;
 	volatile unsigned long rx_bytes;
@@ -204,7 +203,7 @@ eth_af_packet_rx(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts)
 			break;
 
 		/* skip outgoing frames if ignore_outgoing is set */
-		if (pkt_q->ignore_outgoing != 0) {
+		if (pkt_q->ignore_outgoing) {
 			sll = (struct sockaddr_ll *)((uint8_t *)ppd +
 					TPACKET_ALIGN(sizeof(*ppd)));
 			if (sll->sll_pkttype == PACKET_OUTGOING)
@@ -1209,36 +1208,17 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 /* Parse an unsigned integer device argument. */
 static int
 parse_uint(const char *key, const char *value,
-	   unsigned int *out, unsigned long limit)
+	   unsigned int *out, unsigned long min, unsigned long max)
 {
-	unsigned long val;
-	char *endptr;
+	uint64_t val;
 
-	if (value == NULL) {
-		PMD_LOG(ERR, "no value for argument \"%s\"", key);
-		return -1;
-	}
-
-	/* Skip leading whitespace so a leading sign can be detected. */
-	while (isspace((unsigned char)*value))
-		value++;
-
-	/* strtoul() silently accepts and negates a leading '-'. */
-	if (*value == '\0' || *value == '-') {
-		PMD_LOG(ERR, "invalid value \"%s\" for argument \"%s\"",
-			value, key);
-		return -1;
-	}
-
-	errno = 0;
-	val = strtoul(value, &endptr, 10);
-	if (errno != 0 || *endptr != '\0' || val > limit) {
+	if (rte_kvargs_to_uint(value, min, max, &val) < 0) {
 		PMD_LOG(ERR, "invalid value \"%s\" for argument \"%s\"",
-			value, key);
+			value == NULL ? "" : value, key);
 		return -1;
 	}
 
-	*out = (unsigned int)val;
+	*out = val;
 	return 0;
 }
 
@@ -1257,9 +1237,9 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 	unsigned int framesize = DFLT_FRAME_SIZE;
 	unsigned int framecount = DFLT_FRAME_COUNT;
 	unsigned int qpairs = 1;
-	unsigned int qdisc_bypass = 1;
+	bool qdisc_bypass = true;
 	const char *fanout_mode = NULL;
-	unsigned int ignore_outgoing = 0;
+	bool ignore_outgoing = false;
 
 	/* do some parameter checking */
 	if (*sockfd < 0)
@@ -1273,52 +1253,31 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 	for (k_idx = 0; k_idx < kvlist->count; k_idx++) {
 		pair = &kvlist->pairs[k_idx];
 		if (strstr(pair->key, ETH_AF_PACKET_NUM_Q_ARG) != NULL) {
-			if (parse_uint(pair->key, pair->value,
-				       &qpairs, RTE_MAX_QUEUES_PER_PORT) < 0)
-				return -1;
-			if (qpairs < 1) {
-				PMD_LOG(ERR,
-					"%s: invalid qpairs value",
-					name);
+			if (parse_uint(pair->key, pair->value, &qpairs,
+				       1, RTE_MAX_QUEUES_PER_PORT) < 0)
 				return -1;
-			}
 			continue;
 		}
 		if (strstr(pair->key, ETH_AF_PACKET_BLOCKSIZE_ARG) != NULL) {
-			if (parse_uint(pair->key, pair->value, &blocksize, UINT_MAX) < 0)
-				return -1;
-			if (!blocksize) {
-				PMD_LOG(ERR,
-					"%s: invalid blocksize value",
-					name);
+			if (parse_uint(pair->key, pair->value, &blocksize,
+				       1, UINT_MAX) < 0)
 				return -1;
-			}
 			continue;
 		}
 		if (strstr(pair->key, ETH_AF_PACKET_FRAMESIZE_ARG) != NULL) {
-			if (parse_uint(pair->key, pair->value, &framesize, UINT_MAX) < 0)
-				return -1;
-			if (!framesize) {
-				PMD_LOG(ERR,
-					"%s: invalid framesize value",
-					name);
+			if (parse_uint(pair->key, pair->value, &framesize,
+				       1, UINT_MAX) < 0)
 				return -1;
-			}
 			continue;
 		}
 		if (strstr(pair->key, ETH_AF_PACKET_FRAMECOUNT_ARG) != NULL) {
-			if (parse_uint(pair->key, pair->value, &framecount, UINT_MAX) < 0)
+			if (parse_uint(pair->key, pair->value, &framecount,
+				       1, UINT_MAX) < 0)
 				return -1;
-			if (!framecount) {
-				PMD_LOG(ERR,
-					"%s: invalid framecount value",
-					name);
-				return -1;
-			}
 			continue;
 		}
 		if (strstr(pair->key, ETH_AF_PACKET_QDISC_BYPASS_ARG) != NULL) {
-			if (parse_uint(pair->key, pair->value, &qdisc_bypass, 1) < 0)
+			if (rte_kvargs_handle_bool(pair->key, pair->value, &qdisc_bypass) < 0)
 				return -1;
 			continue;
 		}
@@ -1327,7 +1286,7 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 			continue;
 		}
 		if (strstr(pair->key, ETH_AF_PACKET_IGNORE_OUTGOING_ARG) != NULL) {
-			if (parse_uint(pair->key, pair->value, &ignore_outgoing, 1) < 0)
+			if (rte_kvargs_handle_bool(pair->key, pair->value, &ignore_outgoing) < 0)
 				return -1;
 			continue;
 		}
@@ -1357,7 +1316,7 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 		PMD_LOG(DEBUG, "%s:\tfanout mode %s", name, fanout_mode);
 	else
 		PMD_LOG(DEBUG, "%s:\tfanout mode %s", name, "default PACKET_FANOUT_HASH");
-	PMD_LOG(DEBUG, "%s:\tignore outgoing %u", name, ignore_outgoing);
+	PMD_LOG(DEBUG, "%s:\tignore outgoing %d", name, ignore_outgoing);
 
 	if (rte_pmd_init_internals(dev, *sockfd, qpairs,
 				   blocksize, blockcount,
-- 
2.53.0

