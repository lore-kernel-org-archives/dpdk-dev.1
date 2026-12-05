Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0AB606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qm6Gd/Sb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9DF4F410FD;
	Sat,  5 Dec 2026 07:26:17 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id DDE8C40F1C
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:12 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so1056783a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451971;
 x=1797056771; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=qm6Gd/Sbq9gseoHchg/RVXxy8g+wtWFtMbR3asR6XeA0/8xvVsflO5sJ2brmcx4022
 8vWeTf3gjwpT1HxMSDu8DEuVEHS1G/RObaNia8tIVRMJoQdYEdhhm8X3kWbQ+5sGpawK
 F6sLLddhjEQosM8TtIlBAI68s5/KE2JVLwJgUATQi+QgZmDsOk62nH/HVyHou0y4P6dB
 SsJ+lAeu2OgDkOOKuwoquUOOvaEMO7lZlKHj+RujEjOIImmGoXgnQRwj7OR/SBD+HMW9
 sL15dUxI61TBoEqszSFHnboHD9jYRVxTZr5Ay7y6IL/QhxAIW5mpBOv+J4z3J5A+qt2M
 0wCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451971; x=1797056771;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=saoWy2gukwRgNYXxMBQTv64z7Yf6Vh/rK2qT+fvpGUE=;
 b=efLfhP5R8w6WMnmJImgUPD0fbodkxgE9dmyOTZLsI3zMPW2kpW0X/aNykGrOB1hz6v
 cXclZL3OiKz996xbRAt+idVKushNsKVM6F/gsQGQYSS5UG6Ma29t+SrP7ZmdrKOz8FMo
 2PxYw3bMFHEHTVz3ooU0E9ScVKP2MtLp+ygbezM/7G1KSNBgsZjW+YIuakzn9+maDQwZ
 EB/Q4VcoPuZXuZJj2/5LYvX4yp/tpk5NF9Vcuwy+nDCkFnfyV+Ik90pWjhIn42n2kBOF
 fAoVKkilckwbDd49C2UVIisXsVaBsdjn0BrsEHk4+h/WwnkEMOeMd7pikBaZl9zTHOFh
 65Ew==
X-Gm-Message-State: AB4q+uFZ7ijW9J1LNIqg4vtCa8uF3FW06SVBttTZ7FKU3yVs/2lQphG7
 EmYXIs9Wmdjq155W/ExYwsibJXnZ2juwq/jiIqex2FiHIfyEJaFktO1QOII+K4yAwkqiL7Z38yI
 pvwVhUb4=
X-Gm-Gg: AZFdTZdeRDxi0glK+QGZlP14DMx0vsKisKMWSJLN1e9I8jZ5V/mQybN5W4CC0S9ZbSf
 YXTOrHq+9MQ2xdqxIwjx2bd71YvBH5eDm07Ocbl9FAPDg4kvWQrIdOZ8B7RFX7P/nU5LMEShfwN
 eQtZK2UCbb04Ge2IvZwpYQt/EwTO/cGrmFlRJT4DiXASXtvXQ+ZnecuxoOG+sEGkNMV0KXKGXou
 9nxkEOYAuskIR0D4Fmm/hiTNisra6KthYUkyjYym4TqspT7Pwxks0GchJ9Ob+YSNDc3ZO6aAJcg
 V7zmEYAaJGdEDPaqbDUlhNuCd5WSYykbIftbILdsiLGRGws+EDHoaBKO6svAGfemiH5BvsZt4it
 DGHjyP0dc3lEuD1A38TMOljmAmeIfKFc2vvgUnH7wt2sp3Q6qKzJkp7fq8m+kyFcscdnM7diYit
 pu+WGmc2fijXpOJXLUqAxlSph9/+yiAfDarPKGI1hhJfML1AKZw1csIioAy4k/CBtB3okt3qu6+
 vuW0xiSNRIOKqYTVteRn36mEMeEc3B8MgEdXeI1LUts3QdGWtpb3hzfB1YoCcmmusq3Rkk1D8en
 wEdzQNwcV9PfWLAonlPzTIcDjPoFpNt/uP6wbCp670UciNgX9YKjF5k0R4jtAJHQFflz
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id
 98e67ed59e1d1-3b5e069afa9mr4043726a91.60.1796451971317; 
 Fri, 04 Dec 2026 22:26:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v4 22/68] net/pcap: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:59 -0800
Message-ID: <20261205062551.19553-23-stephen@networkplumber.org>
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

The open coded conversion is correct, but the same checks are now
available from kvargs.

process_bool_flag() duplicated what rte_kvargs_handle_bool() does, so
drop it and use the helper for phy_mac, infinite_rx and eof. The
process_opt() form newly enables the bare "infinite_rx" spelling: the
value == NULL branch of process_bool_flag() was dead, since
rte_kvargs_process() rejects a missing value before the handler runs.
The usual words such as "on" and "true" are now accepted as well,
while an empty "infinite_rx=" is rejected rather than taken as true.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/pcap/pcap_ethdev.c | 51 ++++++++--------------------------
 1 file changed, 12 insertions(+), 39 deletions(-)

diff --git a/drivers/net/pcap/pcap_ethdev.c b/drivers/net/pcap/pcap_ethdev.c
index 1e114e0008..4b23d74fa5 100644
--- a/drivers/net/pcap/pcap_ethdev.c
+++ b/drivers/net/pcap/pcap_ethdev.c
@@ -1584,46 +1584,19 @@ open_tx_iface(const char *key, const char *value, void *extra_args)
 	return open_iface(key, value, extra_args);
 }
 
-static int
-process_bool_flag(const char *key, const char *value, void *extra_args)
-{
-	bool *flag = extra_args;
-
-	if (value == NULL || *value == '\0') {
-		*flag = true; /* default with no additional argument */
-	} else if (strcmp(value, "0") == 0) {
-		*flag = false;
-	} else if (strcmp(value, "1") == 0) {
-		*flag = true;
-	} else {
-		PMD_LOG(ERR, "Invalid '%s' value '%s'", key, value);
-		return -1;
-	}
-	return 0;
-}
-
 static int
 process_snapshot_len(const char *key, const char *value, void *extra_args)
 {
-	uint32_t *snaplen = extra_args;
-	unsigned long val;
-	char *endptr;
-
-	if (value == NULL || *value == '\0') {
-		PMD_LOG(ERR, "Argument '%s' requires a value", key);
-		return -1;
-	}
+	uint64_t val;
 
-	errno = 0;
-	val = strtoul(value, &endptr, 10);
-	if (errno != 0 || *endptr != '\0' ||
-	    val < RTE_ETHER_HDR_LEN ||
-	    val > ETH_PCAP_MAXIMUM_SNAPLEN) {
-		PMD_LOG(ERR, "Invalid '%s' value '%s'", key, value);
+	if (rte_kvargs_to_uint(value, RTE_ETHER_HDR_LEN,
+			       ETH_PCAP_MAXIMUM_SNAPLEN, &val) < 0) {
+		PMD_LOG(ERR, "Invalid '%s' value '%s'", key,
+			value == NULL ? "" : value);
 		return -1;
 	}
 
-	*snaplen = (uint32_t)val;
+	*(uint32_t *)extra_args = val;
 	return 0;
 }
 
@@ -1932,8 +1905,8 @@ pmd_pcap_probe(struct rte_vdev_device *dev)
 
 		dumpers.queue[0] = pcaps.queue[0];
 
-		ret = rte_kvargs_process(kvlist, ETH_PCAP_PHY_MAC_ARG,
-					 &process_bool_flag, &pcaps.phy_mac);
+		ret = rte_kvargs_process_opt(kvlist, ETH_PCAP_PHY_MAC_ARG,
+					 rte_kvargs_handle_bool, &pcaps.phy_mac);
 		if (ret < 0)
 			goto free_kvlist;
 
@@ -1971,9 +1944,9 @@ pmd_pcap_probe(struct rte_vdev_device *dev)
 				ETH_PCAP_INFINITE_RX_ARG);
 
 		if (infinite_rx_arg_cnt == 1) {
-			ret = rte_kvargs_process(kvlist,
+			ret = rte_kvargs_process_opt(kvlist,
 					ETH_PCAP_INFINITE_RX_ARG,
-					 &process_bool_flag,
+					 rte_kvargs_handle_bool,
 					 &devargs_all.infinite_rx);
 			if (ret < 0)
 				goto free_kvlist;
@@ -1991,8 +1964,8 @@ pmd_pcap_probe(struct rte_vdev_device *dev)
 		 * Check whether to signal EOF via link status change.
 		 */
 		if (rte_kvargs_count(kvlist, ETH_PCAP_EOF_ARG) == 1) {
-			ret = rte_kvargs_process(kvlist, ETH_PCAP_EOF_ARG,
-						 &process_bool_flag,
+			ret = rte_kvargs_process_opt(kvlist, ETH_PCAP_EOF_ARG,
+						 rte_kvargs_handle_bool,
 						 &devargs_all.eof);
 			if (ret < 0)
 				goto free_kvlist;
-- 
2.53.0

