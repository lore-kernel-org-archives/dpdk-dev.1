Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B72606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bi42toqn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7642142793;
	Sat,  5 Dec 2026 07:26:24 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id E09E6410E3
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:18 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so852807a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451977;
 x=1797056777; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=bi42toqnyfBsMl6eVi6wSIIPPKU3+rkkx7p09kYzvrzq7PIetCD0GVCdiPXS07b32S
 Znci50T+FPWj6oJd7GUJ2ctaVxyNRlxi8lLF3b66FtnC+bOxaTkjm8EIL7f1YSWfaHLi
 ViOc32tYB+t9qmjVJ6U9ofGQDHGceVzF3sZ+BpKNiy9y4ULplth+OPFDJDeApd99pmHA
 FrLpSDCJPI1YeWjN1h/CZwx08EIBOZjkosnHTqeVUs2edLmhzsx5CjKWQbNJU38o6LBR
 t/6hJrNaI+3rK0GnEOblPbufjcOFA/ZbhOrGtVdgcDM+YKHIezlSoJ6W/Mg+Vz5jvcil
 r2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451977; x=1797056777;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=pM2SGN2naiFBQq9FtEv+xyEiVecr40brPnach4fGekdmQvd3AsKI+utS3OwhgWPRDY
 oGZWS+ow8xnB+seIpebsDmNh9dFnSLbRIHkpRFOx8vvV9CHZrMHNjFJgT6CvJIQnPMrh
 TO4fLRe1QRLPp/eDqBcFSKG5FfX81K6AukQu1Cy122FiXLXbofLGUGgcn+yLkURBOGyP
 fh947JxLJx4Gaza1UdeKzolYrglNFTvPJ5uErqmqm9yVzNCzMczJe8j74+dxkf8AziCs
 Au8GKkfH/RDK++vUsizLuBYUUvmqGRxn0IvS3IIdYMc/uBSIix5R9nSQ2VYPaZEUNXf0
 dEtA==
X-Gm-Message-State: AB4q+uEpnuPjObpS93V9/CEtWDfbJ1EJV7qi57pN02M+RrLBg5tLcrbA
 +qnAOQfILOdP7pClYAASNvS/azkfWt55I7Ns1BWTZ7A2Y33rXTUKhKsOm5kimi/7cfq496ai6dh
 TRsp4Yks=
X-Gm-Gg: AZFdTZdZywjOP4mMU4qGOTIMlhoumgaxO1wpoP/WNJwwPkvvoT4H1LFBlnG1q+ssMkr
 JPk+YSLlrgfTbPuUsbMZquzFfE98d+rt5L62GNiPuu3WlHx9BMzitdJBah+fZkBoYOvssFCzBOz
 ARxwhTjv8siAdem1SLLsyU7b5c+SWVXitXr7wUcWvxKgfePdAyRErt35GUqqcAxjMqsYuGI4lj9
 WNKG2W8aQ7ABIeJC0ArwedSBPLs0O8zFjU6a8NKNdxKE0oGcf1f49kGtQQINhtTGmBdwOiDBI8C
 X1PLiaB1oITRxJR1JNyUymrHovcUl1SBSB9aXNUYdnHts2Xtoz5nArQS+wWTE3TvcVI1LUJ2Wgn
 2O3KUJOhH32zja0oX+iFwlfmaU6XZz8qYs/fkxm/c/4IPuHDz8xAoZq609Sl8EoZj7ZyN0ipo7E
 NqzsG2yAi9k+sW0kzUKbgyEcu7Z2LkWYecfFNCCq0QuKpkxhacWiijz0A+AnWV3nR2/soweYOvb
 QdCJ90RRn9MotnXNKzgoaI+08P1bSYPbSyK2b+KChlAMTjHPTN6IMuoWRssH5tc6NhSM4Ft2I7R
 wtOXL3nfrjQEWcAFYj/nUQXnQ/7gOUtWGvyA3xlzRmwqfAastAjFLDTd/pRKhDcnPfelLg==
X-Received: by 2002:a17:90b:1809:b0:3a5:c08:4c41 with SMTP id
 98e67ed59e1d1-3b5e069790emr3618350a91.50.1796451977384; 
 Fri, 04 Dec 2026 22:26:17 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:17 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shai Brandes <shaibran@amazon.com>, Evgeny Schemeilin <evgenys@amazon.com>,
 Amit Bernstein <amitbern@amazon.com>, Wajeeh Atrash <atrwajee@amazon.com>
Subject: [PATCH v4 29/68] net/ena: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:06 -0800
Message-ID: <20261205062551.19553-30-stephen@networkplumber.org>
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

ena_process_uint_devarg() only checks that strtoull() consumed at least
one character, so trailing garbage such as "8junk" is accepted, and a
negative value is silently wrapped to a huge unsigned value.

ena_process_llq_policy_devarg() ignores the end pointer entirely, so any
unparsable value becomes zero and disables the LLQ policy rather than
being rejected.

ena_process_bool_devarg() only served enable_frag_bypass, and did
nothing beyond accepting "0" or "1" and storing into a bool, so drop it
and point rte_kvargs_handle_bool() at the field. A bare
"enable_frag_bypass" now enables it, along with the usual spellings.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/ena/ena_ethdev.c | 45 +++++-------------------------------
 1 file changed, 6 insertions(+), 39 deletions(-)

diff --git a/drivers/net/ena/ena_ethdev.c b/drivers/net/ena/ena_ethdev.c
index c2d0194e51..2a457eb663 100644
--- a/drivers/net/ena/ena_ethdev.c
+++ b/drivers/net/ena/ena_ethdev.c
@@ -48,8 +48,6 @@
 
 #define BITS_PER_TYPE(type) (sizeof(type) * BITS_PER_BYTE)
 
-#define DECIMAL_BASE 10
-
 #define MAX_WIDE_LLQ_DEPTH_UNSUPPORTED 0
 
 #define ENA_TS_OFFSET_UNSET -1
@@ -315,9 +313,6 @@ static int ena_xstats_get_by_id(struct rte_eth_dev *dev,
 static int ena_process_llq_policy_devarg(const char *key,
 			const char *value,
 			void *opaque);
-static int ena_process_bool_devarg(const char *key,
-				   const char *value,
-				   void *opaque);
 static int ena_parse_devargs(struct ena_adapter *adapter,
 			     struct rte_devargs *devargs);
 static void ena_copy_customer_metrics(struct ena_adapter *adapter,
@@ -3831,11 +3826,9 @@ static int ena_process_uint_devarg(const char *key,
 				  void *opaque)
 {
 	struct ena_adapter *adapter = opaque;
-	char *str_end;
 	uint64_t uint64_value;
 
-	uint64_value = strtoull(value, &str_end, DECIMAL_BASE);
-	if (value == str_end) {
+	if (rte_kvargs_to_uint(value, 0, UINT64_MAX, &uint64_value) < 0) {
 		PMD_INIT_LOG_LINE(ERR,
 			"Invalid value for key '%s'. Only uint values are accepted.",
 			key);
@@ -3880,17 +3873,15 @@ static int ena_process_uint_devarg(const char *key,
 static int ena_process_llq_policy_devarg(const char *key, const char *value, void *opaque)
 {
 	struct ena_adapter *adapter = opaque;
-	uint32_t policy;
+	uint64_t policy;
 
-	policy = strtoul(value, NULL, DECIMAL_BASE);
-	if (policy < ENA_LLQ_POLICY_LAST) {
-		adapter->llq_header_policy = policy;
-	} else {
+	if (rte_kvargs_to_uint(value, 0, ENA_LLQ_POLICY_LAST - 1, &policy) < 0) {
 		PMD_INIT_LOG_LINE(ERR,
 			"Invalid value: '%s' for key '%s'. valid [0-3]",
 			value, key);
 		return -EINVAL;
 	}
+	adapter->llq_header_policy = policy;
 	PMD_INIT_LOG_LINE(INFO,
 		"LLQ policy is %u [0 - disabled, 1 - device recommended, 2 - normal, 3 - large]",
 		adapter->llq_header_policy);
@@ -3898,30 +3889,6 @@ static int ena_process_llq_policy_devarg(const char *key, const char *value, voi
 	return 0;
 }
 
-static int ena_process_bool_devarg(const char *key, const char *value, void *opaque)
-{
-	struct ena_adapter *adapter = opaque;
-	bool bool_value;
-
-	/* Parse the value. */
-	if (strcmp(value, "1") == 0) {
-		bool_value = true;
-	} else if (strcmp(value, "0") == 0) {
-		bool_value = false;
-	} else {
-		PMD_INIT_LOG_LINE(ERR,
-			"Invalid value: '%s' for key '%s'. Accepted: '0' or '1'",
-			value, key);
-		return -EINVAL;
-	}
-
-	/* Now, assign it to the proper adapter field. */
-	if (strcmp(key, ENA_DEVARG_ENABLE_FRAG_BYPASS) == 0)
-		adapter->enable_frag_bypass = bool_value;
-
-	return 0;
-}
-
 static int ena_parse_devargs(struct ena_adapter *adapter, struct rte_devargs *devargs)
 {
 	static const char * const allowed_args[] = {
@@ -3955,8 +3922,8 @@ static int ena_parse_devargs(struct ena_adapter *adapter, struct rte_devargs *de
 		ena_process_uint_devarg, adapter);
 	if (rc != 0)
 		goto exit;
-	rc = rte_kvargs_process(kvlist, ENA_DEVARG_ENABLE_FRAG_BYPASS,
-		ena_process_bool_devarg, adapter);
+	rc = rte_kvargs_process_opt(kvlist, ENA_DEVARG_ENABLE_FRAG_BYPASS,
+		rte_kvargs_handle_bool, &adapter->enable_frag_bypass);
 	if (rc != 0)
 		goto exit;
 
-- 
2.53.0

