Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8787606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOPAIQgd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3C0B642EF6;
	Fri, 11 Dec 2026 19:49:07 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 6E5CC42EAC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:58 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so566484b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014937;
 x=1797619737; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=kOPAIQgdxeoWzklRdBdxtwtRdyRLBE+Kk+JlV5tevypcqiDo22DDkLuPIH/kVMQt0W
 r+tkT7tyDWgJHj/74OePAG8OLzX4cuJJVrg6ggIzRzqTP6DJYVVvElswwibN6wiuzE2l
 T28ZJm94hY3Z9OiW9LL1ZN2OcLYMgZU4lQvmDsyc6T/8oxIT8fQ/jMmLyxp9ocPAZtk2
 bXdH+P9zuSS7ylG+I7R52Q6qXzxaZdJWeKZJ6hZUIqZ31dAEcuYp19Nerv17ZILFie7u
 R+nM60XymNYql5I8KqVtpQUzDWr04HnhqIo53fuxKREBtweTkFNdMVaAXrCf8gcH5EL9
 wkGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014937; x=1797619737;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=DPvtFWbUpOAMDEZWfufniBavuMLL37F/MdRH31bsUHzC2rM5SmNokM2rnoua8IuRoY
 yMdotCx7me4y3DEw84dicEpvOaBo5i5H8Ths99WtV4TZYMjjm81tPsvET07skwwT0Tg7
 fsGAQjVqnENmrEnB5oH5fByzlb7OLqCebeoBlem88hzBUzGzbasLNrjFkqUNWkhE6Q41
 MYRdOxF2nXkWcHVmdRrdRRX+uDdktg+4lYFNR2DzHeyzb6KHENNwfaZ+i/DPMzINNchv
 tezg8F8OMAcB6eRe21qD25jHHaGASiz0LHURoAuffvbRP532ruArCAmUfpbMHPbUnka0
 Moaw==
X-Gm-Message-State: AB4q+uFJRSSFNv5OgoN67VoDkDnAOE1u8WkjcHKWooON2lXFQmlZ+Dcp
 u1Rap7CUBbWO9yOmRy0RqK9Xj6xIkqXg8iWlhGgXXx11S0ulLOaNeYhN3os11lPg7PcqwtUv7dK
 DLHe8
X-Gm-Gg: AZFdTZeDtIrYxS/a/Dxo2GUO2TyPIugX1BymjpyPyA42WlwJ8jLlopVYx57J6YCfIa9
 OF/m2r6rciGsVOybUDHlyXp+oNO02h83k+oz5MQq0UmEq265dRMeUWzZf1InrKn9vplAJS3vifs
 Ag0jtka3KhDS/EI1+DahrBaYUaLrYvMIBSpiiXnOlZSfbkD9uUOvwSpQba6EFecx0tIL0e2RXsF
 CkRRKdCUvrLmzSshX++HSLQg0RnxJnEXn+Zhm+ICVbt1KwjtDzjyBLVfAYnf3mUGuUIBFUH43q0
 prs0DuBD1ZDbeM5buBlgCyxYxqCV+hLZ/MAAtKkSDKF/jWXYXt0CdVrRvy9gKliajiclNw1leii
 GmfpjWfFx+Tb3xysZhsJoZz2DRG7SCg+LQUKmfXfCnGoNTIZUafyj/dejcgrAPxCROoP6c857x0
 y6BQawo539rplU48wExdTN5ZY/r8K8MNYdE55w/ynntDvsBmZlgcDWtJ5awzYl5WLA4Vu+w69Rn
 uTkyFAFsDYlnZ6GXNSg9wixbuGeRndx33bjjCb6HFWPt3PkZawO5fzxx778uMJ4/NXXj+dg5lBz
 RPAzKpOgMPwqcq6zynHsOc8yYhD8cb70AT1hbwP6Rl4Ev+JGQQIXcOdy6LrfzSvJF9qK
X-Received: by 2002:a17:90b:1d44:b0:3b4:1ada:3c81 with SMTP id
 98e67ed59e1d1-3b8ba7fcb24mr2981238a91.34.1797014936942; 
 Fri, 11 Dec 2026 10:48:56 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:56 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shai Brandes <shaibran@amazon.com>, Evgeny Schemeilin <evgenys@amazon.com>,
 Amit Bernstein <amitbern@amazon.com>, Wajeeh Atrash <atrwajee@amazon.com>
Subject: [PATCH v7 30/69] net/ena: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:45 -0800
Message-ID: <20261211184829.1063545-31-stephen@networkplumber.org>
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

