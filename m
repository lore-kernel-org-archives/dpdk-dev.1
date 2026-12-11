Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2418606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUlFzbl8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A085042EAE;
	Fri, 11 Dec 2026 19:48:59 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 0B03342E5D
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:52 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so546601b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014930;
 x=1797619730; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CqAPMSgYqr+0a0IqrflyYXAid6FyYUU1vEtsBi5ICsQ=;
 b=mUlFzbl8gfY/JQPSa3YR2f+0iVVYQsMmEAfV6N6VLO5+A8OJGLIFAPfJs19jKvcM5Y
 5vrfiOb94RIDnBAkNCbrG5nwUAAPBLakHRhfMDp8ks5ky4pN2vx6B2kvwfYEIfA23T2v
 RSDSyTFDdTgBhaWtZxaiww2zV1ouXvQp+audt52WV+mmJ29apuN+F2vTlJWorB8vx/VM
 eNVbFmtoL5+wGAeyLO5JSH2d9t7IpAsk5utshGl0F/IHX/6NSAMCiQ7m4UBgdJGlA8QI
 RWuePx5sE5XSGBoDCfAuAkXXnbQlulq057eMLekMxT8DMeZD0H3jQ6ncZYwpAUy7HDui
 NERw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014930; x=1797619730;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CqAPMSgYqr+0a0IqrflyYXAid6FyYUU1vEtsBi5ICsQ=;
 b=s+3omQL3oUIvo2z6BhqFfnJYeVDcqVnplMoRp9Al/00i18J0KAbA1B+4PLbwHdJ74+
 +zyOXb2ZBjlLo57vl6EjPgeHRCBQFo/4awwW3q7/cdXbHAhEOVJT1HxVwFoJa5K2H2Yj
 AOPChOMrsegwkhfZ2FRxTRL1l/WHU53vTehOn9prFm7QzjvFep+FDHawx68r18OdMka0
 udnsz3Ew/VIVCSKfDskoohvKSk0mRltboLAYCkVnuvF5wTsw9RExchEnU6DRJu7CZl7u
 vX9xI8Wl7lMBn3wA7DV0au4aIS42vzqsnt/t+EHO2x23djy3jolUaQ1VgTseotQ5TMq4
 9BlA==
X-Gm-Message-State: AB4q+uF0pN1Z6UKTGp1By03yEroQelHDJSfC/ie00f8YeWqeLaSK7brC
 +uy6lRtZN2W2hchzuxvxfDFv9PPobk0D9KNzrHv/roGrnfFAVia/fTPWRWMGwm4rrbeYUJFHFAH
 4CP2X4t4=
X-Gm-Gg: AZFdTZf0QHHVsohf6ep69H3+496P3EEYlMUxXPOgIZ/icHRgqKYaECMlOEg3zUHa4CN
 J2cKwg3yOEsEB8Su3C+o9Ydq1E3n7GFRUT6TcFuG5URSTPE89g88iO9DqlpUEGGGtO4X5WpX477
 UYjJ+HriHJS/S2e/lKUYZyfR2cJXsdAdfeMcmpdOrGMjmv2BrFyfbzA/G3Wm/AbOjP/MHF6lxfM
 TLcKqOZxUhNwqs3QUXSf987DMc3rRtbUu2pjmS3KUygOSpLWx1pCkviHO1r4cNDAYTLUi/Jugkb
 +jQx6ZNao/9d8+yIRmLDQQaSOgJOsybW42vcdEcNr50mqbMbh/VMtlg5UPuBqrMzRy4WDVFy3UZ
 w9WjGaxM2ItV8I/fSUkdKHkbDRs13hEmz6sno434llf0agoDL9g38XX4DX0wNyZe2lTcdrJQ3pt
 oJWSGL9QBNerwAYKPwZBYu+EzJcq+PKtIA/PR8Ffj6VgUK6XomD23AK6CVEy1pgSG6/3RvRST/a
 aSG8sJEXzkjvsfZ18dR+5DoKVLzTpFwQYHVCVDERqq4wuwUfX6kk67u2h4pakdE2+TdxRsL6Vbz
 sVNqaTf0+63EfAoe4xLEOhvuITTtSVDnp0CB9xF+E3iHeJ0rrITCec+cHVP9fKlpMeD7
X-Received: by 2002:a05:6a00:1303:b0:8e0:57c6:3c7d with SMTP id
 d2e1a72fcca58-8e7c6af9403mr3720975b3a.16.1797014930466; 
 Fri, 11 Dec 2026 10:48:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 22/69] net/af_packet: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:37 -0800
Message-ID: <20261211184829.1063545-23-stephen@networkplumber.org>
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

