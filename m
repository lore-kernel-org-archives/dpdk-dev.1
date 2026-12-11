Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628A7606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MQX3/5K5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E13F542F08;
	Fri, 11 Dec 2026 19:49:09 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id D3FAB42EC4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:00 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso581272b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014939;
 x=1797619739; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pCyhR1KjTx5metlmQohrrCjOm14YVD/tzHmzIIqVN7U=;
 b=MQX3/5K5gP00CZjK51gOZkg6gTuQW3zTsryUjjPVt1ZbmyOqZiBJLVOumfwXzeCM2S
 FmyYIJWQH1nPTK0BSGyEADncu6JdsAw4u4GzIJkmgRgzDMkXAQ8/DGNhQRyv60RmPmEj
 jTylfdbFBkjTm1prb8XnDoBUO5d9A2D93ugc1Osm3cRIMtgmoMLEJe6qYcnhXM1WNifW
 an0pGml8Jlt/qflHnBFBUeQzsE1zdpA2iA4memdkhpCtQ6XSjgmNtEzum40QXR+W4MHI
 awZAFCJbNNAfvN7eq06XIFPyy/v5b5VIh/DOcYzWGiz/g4z1pRpQoXYTMEeLRspERY2D
 qLdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014939; x=1797619739;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pCyhR1KjTx5metlmQohrrCjOm14YVD/tzHmzIIqVN7U=;
 b=Mr7rKDfyWZOUBribAhIIT83aGc1v/IRtaR+kFkBfsIOJ3ajHzFSVD9mlQ4pRoFG4Mw
 1AhlOlzWs2ZXhY6JfsdthJBOWDHH2o5v3WwEvJ7P67Mu1AacekdvsntWOhs0vldw65Ux
 LseBjg1j8v/W+MTdopumkNRymdYiKyxCGsqyvS8bpFpy0sgXeOlsWGSWRJMkk9hD1nFr
 ZCsvMGIy3I574prD7kLPw3XsGLGm75iLaCwUm2ve/ShoUv9amfwC6KEZOqQgC8Wrpja1
 Jruqmm/mNA2fa5oUYRdhLCIozOOMOyL0YNThLz7t9q+pU10HkFql11ohLHQAehtZgDRm
 ODKA==
X-Gm-Message-State: AB4q+uHljeSbZl0DlkOM6r03MxFs+F1lTF6d1DbQphdkI6LwTHlsvsWu
 Sd92WnnLiyikWSCIJlb8DIllLHQq1TjTM5skqq+A45aFZavJROqDBkxuMXtF78LmmEX6MJ4Rjfy
 jhf4o9C4=
X-Gm-Gg: AZFdTZee1pd3XXFJwBdwwlISd8QxUXrgdaShTsGm+aLuMrdcJI9M10u4TkGaJLkGTLi
 3yZMRfZhaz3luq99+kPfoOEBNsiqcSpojUuZEPp/4Zf1K9d56LA+C9aWCTgrUwcjSseba+C1/5E
 w7BvmE2SB/g2oC30ha31FGSaMAvFAR3REjNAqXxpsykQO0z6toavg/C484f+UNBCiLQVy2E0AOh
 7lNIZkvXMqfmHbKsyS6HViS2ZjSNN4quXJ1/PpK1Acex8Xz3s1DuV/GTTgbCabPQNUstgztiLnF
 WCkoCkCZP5NbfVbtVUuhxsamwOHXK7408LsSCxYpuJ1I82ins5dtlIg8y2COdJ6eE3oBsaesWtr
 6FYKWa5TvoHUgMc2D9jKa/310TXRreuYDDDRS4WImD7BFfvN8B3oyqvfaEnBXIQTAwKSaimZFQZ
 HN6XfWtMyFJOEoLZFLr7RVan4Tc9vh5pS44ZJMiuOTexsdFFjoHp25r2fpWeq1wY/RPdQAYbvHH
 SdA46USnL+Fw3K5y6nGgO879U1GOcMqg7ybbrl/FJk1Oeb/+Ajc/hcJ4uXR0DRzwG2ip1rnCJ9c
 cXsb8B2rJw4X0DqbOMFa2a2CNL2ZUa6g55GbZxbFfse5hxEbpOU167kzcRd99saHyc8b
X-Received: by 2002:a05:6a00:1d92:b0:8e1:2adb:6357 with SMTP id
 d2e1a72fcca58-8e7c8a5609emr3466823b3a.46.1797014939295; 
 Fri, 11 Dec 2026 10:48:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:58 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v7 33/69] net/iavf: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:48 -0800
Message-ID: <20261211184829.1063545-34-stephen@networkplumber.org>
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

