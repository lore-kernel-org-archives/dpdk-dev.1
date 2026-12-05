Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83C1606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fqxS/HtG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CF3C24279A;
	Sat,  5 Dec 2026 07:26:26 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 33FBF41157
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:21 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so728646b3a.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451980;
 x=1797056780; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pCyhR1KjTx5metlmQohrrCjOm14YVD/tzHmzIIqVN7U=;
 b=fqxS/HtGIxSjAWmH2cExE8pz/yN9xU4qL0Jc9KFwxuB7CSEHA2bmIHuhl0G5eL6N60
 UE1C78aa7fPsKTWmz/Mr63fUqsyIvQXD8UlnzBnmPvJT6zYedyzM8qxzuNmQpx9l8XwG
 t1JJ3J9IeIkP585nldWcvOYNpJZNazJfKcPvI1AGkOJOCMTTX9hKtZiLdCpE6MYS9dY+
 0gPXt7Ga1gHXdHcaIwcFpjMO4/EH+hHPNSt4nNRU1HcL3hq3PPqlC13r7pUf2DGeIWOx
 PMXVnbe/u2AjIkjy01Li4ueTxY0kPS1S+KjFaA79lzSDHjHkSfZxmp4rnhRxgRJD8Hy/
 ZCKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451980; x=1797056780;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pCyhR1KjTx5metlmQohrrCjOm14YVD/tzHmzIIqVN7U=;
 b=H8I8Lz/oA+kyhR/4CFfSCaNqPWwmrUA9irJMMaFNSqcaX1aScnhDRn4jeeGjL0lCeN
 8nnuAFv92YD+dsN5XH4xZkl40BHINQVaV4j3xuYbpdp4pubDinUaiVEyIfh8EKxIfPXm
 6XebW17MKpEbx7Py7Evu+s1BKEm1pF7TzxdBMdKCTrxQ6jroYmbxc19mCOuced83JN5T
 LG2xq04cwfuAXUh5V6TIO4MI8Y0ph0xfRL0BDeWxuBf4WkdEIg7NhMR5MOD8FtkrLMT5
 alTg0wrZKNVayOo1OsmK7PIHtZW8dx2UKRWJ0LVrnwDFqkBx2R5AvbGBSibUS0MHA/eN
 r7EA==
X-Gm-Message-State: AB4q+uHst3VRjUGojaLlZ4unUSllQlLHLSeTm5PvAMlZTiAWmE1ml1tR
 bm4lZXBerBZNlLhzbRKpXi9HrnaqkMDKG2ZUbIfA7WSpg6KrboXQvgwucsXcULpVJZBYOjcyKBF
 fKEiX
X-Gm-Gg: AZFdTZe6UlKWrhBqUcj4YkKMPrStsdoOhTGZCAlufAi7Pv9DnMHCWrkAbceE2+4AbcQ
 VpRmxGhyMoGmWuhFen6JoW+t6K9v6wlQ2ByUy3ebPZ6Ld4XIg/n/GwVMn0YKC+zIGX5zwsX7LFY
 QgUIzrUzeuF9kK3Gg3fdIhaV5LYSLkpZn8BXqASpN3kR1WmrGMcP5WZanpiKmZ2jefmInAxy1aC
 y0St/NjG4MSA82OwSZzjPsne+VQZXrOfVhSdHHvW/bTPb843F+mCUKzYYwWR6oApFMNGEtzdedt
 9dUWD5ZvTaavlxn6xzYvO3SbxKNTNQOfyfaDSptYo5MCXzZaxSWUqkHUP6OaDO6xNIP4R1W2PNf
 YefDgEvcTs4KEZQO7HI3tJmZH1WzL2J5TRZpDV3maQPK7CSRSzXGAQw6alMiTmpQv7PJIYHLnVf
 mME4mxnkfTQzbFI2VoaMoUbau2JzOe2qV+ti3VDmnTDNrkZzOn88mtNa9LGgE8QM5gqyia03J3g
 TT8IgoAZpbWLQe+FNdANNW9pA5k6fTtedNN5A62ndQyP/hyXrsq0IJonTZC3GdVpVFQ7O3tDqot
 WnAmXlXIhSfAWzl5Us/0TUaVfga7Yhk2cDRcZ2v7jtSajU8rdq74Arp5TTDHcuOFLywt
X-Received: by 2002:a17:90b:3d4d:b0:3b0:e388:d9da with SMTP id
 98e67ed59e1d1-3b5e0683230mr3850732a91.29.1796451979638; 
 Fri, 04 Dec 2026 22:26:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v4 32/68] net/iavf: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:09 -0800
Message-ID: <20261205062551.19553-33-stephen@networkplumber.org>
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

parse_u16() ignores the end pointer, so "8junk" is accepted, and assigns
a u64 into a u16 without a range check, so "65536" wraps to zero. Zero
is still rejected, as it is the unset marker for quanta_size.

parse_bool() checks neither errno nor the end pointer.

iavf_parse_watchdog_period() uses atoi(), which cannot report an error
at all, so a malformed value becomes zero and the negative check never
fires.

no-poll-on-link-down, auto_reset and enable_lldp are booleans, so make
the fields bool and use rte_kvargs_handle_bool(). That is every caller
of the local parse_bool(), so it goes away too. A bare key now enables
the option, and the usual spellings are accepted.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/iavf/iavf.h        |  6 +--
 drivers/net/intel/iavf/iavf_ethdev.c | 55 +++++++++-------------------
 2 files changed, 20 insertions(+), 41 deletions(-)

diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index 0c98ae28e1..4650b5dd7e 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -324,10 +324,10 @@ struct iavf_devargs {
 	uint8_t proto_xtr[IAVF_MAX_QUEUE_NUM];
 	uint16_t quanta_size;
 	uint32_t watchdog_period;
-	int auto_reset;
-	int no_poll_on_link_down;
+	bool auto_reset;
+	bool no_poll_on_link_down;
 	uint64_t mbuf_check;
-	int enable_lldp;
+	bool enable_lldp;
 };
 
 struct iavf_security_ctx;
diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf/iavf_ethdev.c
index 10069feae2..4a5ac0bc22 100644
--- a/drivers/net/intel/iavf/iavf_ethdev.c
+++ b/drivers/net/intel/iavf/iavf_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <ctype.h>
+#include <limits.h>
 #include <sys/queue.h>
 #include <stdalign.h>
 #include <stdio.h>
@@ -13,6 +14,7 @@
 #include <stdarg.h>
 #include <inttypes.h>
 #include <rte_byteorder.h>
+#include <rte_kvargs.h>
 #include <rte_common.h>
 #include <rte_os_shim.h>
 
@@ -2399,11 +2401,10 @@ static int
 parse_u16(__rte_unused const char *key, const char *value, void *args)
 {
 	u16 *num = (u16 *)args;
-	u16 tmp;
+	uint64_t tmp;
 
-	errno = 0;
-	tmp = strtoull(value, NULL, 10);
-	if (errno || !tmp) {
+	/* zero is not accepted, it is the "unset" marker for this argument */
+	if (rte_kvargs_to_uint(value, 1, UINT16_MAX, &tmp) < 0) {
 		PMD_DRV_LOG(WARNING, "%s: \"%s\" is not a valid u16",
 			    key, value);
 		return -1;
@@ -2414,35 +2415,13 @@ parse_u16(__rte_unused const char *key, const char *value, void *args)
 	return 0;
 }
 
-static int
-parse_bool(const char *key, const char *value, void *args)
-{
-	int *i = (int *)args;
-	char *end;
-	int num;
-
-	num = strtoul(value, &end, 10);
-
-	if (num != 0 && num != 1) {
-		PMD_DRV_LOG(WARNING, "invalid value:\"%s\" for key:\"%s\", "
-			"value must be 0 or 1",
-			value, key);
-		return -1;
-	}
-
-	*i = num;
-	return 0;
-}
-
 static int
 iavf_parse_watchdog_period(__rte_unused const char *key, const char *value, void *args)
 {
 	int *num = (int *)args;
-	int tmp;
+	uint64_t tmp;
 
-	errno = 0;
-	tmp = atoi(value);
-	if (tmp < 0) {
+	if (rte_kvargs_to_uint(value, 0, INT_MAX, &tmp) < 0) {
 		PMD_DRV_LOG(WARNING, "%s: \"%s\" is not greater than or equal to zero",
 				key, value);
 		return -1;
@@ -2513,8 +2492,8 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 	int ret;
 	int watchdog_period = -1;
 
-	ad->devargs.auto_reset = 1;
-	ad->devargs.no_poll_on_link_down = 1;
+	ad->devargs.auto_reset = true;
+	ad->devargs.no_poll_on_link_down = true;
 
 	if (!devargs)
 		return 0;
@@ -2548,8 +2527,8 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 	else
 		ad->devargs.watchdog_period = watchdog_period;
 
-	ret = rte_kvargs_process(kvlist, IAVF_NO_POLL_ON_LINK_DOWN_ARG,
-				 &parse_bool, &ad->devargs.no_poll_on_link_down);
+	ret = rte_kvargs_process_opt(kvlist, IAVF_NO_POLL_ON_LINK_DOWN_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.no_poll_on_link_down);
 	if (ret)
 		goto bail;
 
@@ -2566,15 +2545,15 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 	if (ret)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, IAVF_ENABLE_AUTO_RESET_ARG,
-				 &parse_bool, &ad->devargs.auto_reset);
+	ret = rte_kvargs_process_opt(kvlist, IAVF_ENABLE_AUTO_RESET_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.auto_reset);
 	if (ret)
 		goto bail;
 
-	if (ad->devargs.auto_reset != 0 && ad->devargs.no_poll_on_link_down == 0) {
+	if (ad->devargs.auto_reset && !ad->devargs.no_poll_on_link_down) {
 		PMD_INIT_LOG(WARNING,
 			"no-poll-on-link-down=0 is incompatible with auto_reset=1, ignoring");
-		ad->devargs.no_poll_on_link_down = 1;
+		ad->devargs.no_poll_on_link_down = true;
 	}
 
 	if (rte_kvargs_count(kvlist, IAVF_ENABLE_PTYPE_LLDP_ARG) > 0) {
@@ -2584,8 +2563,8 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 		goto bail;
 	}
 
-	ret = rte_kvargs_process(kvlist, IAVF_ENABLE_LLDP_ARG,
-				 &parse_bool, &ad->devargs.enable_lldp);
+	ret = rte_kvargs_process_opt(kvlist, IAVF_ENABLE_LLDP_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.enable_lldp);
 	if (ret)
 		goto bail;
 
-- 
2.53.0

