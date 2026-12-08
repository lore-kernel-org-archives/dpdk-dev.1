Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DCF606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CFJiiFH0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 72B1F42E50;
	Wed,  9 Dec 2026 00:04:35 +0100 (CET)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by mails.dpdk.org (Postfix) with ESMTPS id 8A5AD42DF0
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:33 +0100 (CET)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so245703a91.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771072;
 x=1797375872; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=CFJiiFH038wmcluS3vOIVcC4G7d1vmmw31LbC8zX6GNMs37jt53YKVpeDvNj0qvWd1
 IUk4V2bdSy3CKeQz+Qh8JDi4gIrzryi5gA1a90oVXJS6ecvkhtx/yksLnrpyWCAo2TOg
 yzCVDWWzHxYL6dWoMdXlJrjLp3+5PtGw5LzDltHB16DNqnh8GjsmanCcHaYTRDH5udbt
 0/sTgrn9rDJvvTDL/3V/4OpCA33jr0zUs5Cai3ULjKqTuR3msJIZe1RvUqvfAZhyCDTW
 H3fT4J/iVJqAp/cN9e5RKSilp5qhEPnJYIgXdtpw9PXJeHYlnI0uHw0IjbBXScp3h91Z
 NKAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771072; x=1797375872;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=lKF5z5fO+vI1t2j94mR5ookRqv2eMbr6mWC9Do5HjS7CF9r9DcDXUHOMbunkEQOYYs
 DOHUGF6eQA8lF0P4fk32zQYDBcIxzgXJ1MyWYjpDS253FKZpLx959b3Q8EOxVLbsj28t
 sy9eBDds/8wlD/GOe8jDXWoW9rih3Msv8JhCyA4Pzvopqo6KPs7fPwnun8a2+kNHAedF
 K12RhjyPi/OG8tc5MaJBTnZFHDzd5Hittz6IQ2R65Nn41UAnoauFQJe/U72GwJ2W30jK
 PSrdyYU5/eyXELQFgBCIpjzfRnZX/VqYiKz/K3rKPbPFJBQMiHcjJiaU4gw+05QeKEmw
 e1gw==
X-Gm-Message-State: AB4q+uGL8vfIPpOnFWecXl3WUyheoiqLEh8m7U6BCoRzIYJiR679aEUu
 /v+9Evm2wiZf0QWA0O2U0urUkCR4IGlnV4OapostkvxjDVHEIffjvqRIgsvmu1qZCd4MD5fEDLZ
 Xg3wK
X-Gm-Gg: AZFdTZdWZ4AhDL2wOl99qlLfv//vEzFSOH8iyhgdIe/lJsHCHx+rF6r3hJlc0x/5vcD
 TzL+nQcJ5Ix55n3V05r63Z+9D85gaixJgPhRDxrLzaCU8CPeJwlvUVZl2TQKu1jVNxrY+ixnqSK
 EVHTdgvw5sb06MVS8r8t/Cqg19fAq5t6/BqiEz4gZSuhpxvjrwNyfGCWcqmPPV6WkWZZsb1pSre
 pP9KsSujMls0KKv8BuAy3vatPb6ZgGeRZ3m6m4GCmf1i9NGYU3DFEB0GuOSPbzj/hsZ96t9R/Dw
 6Mm2CmWumT81PAtvaD0ZWQkCfmPR+8VTmi7jV50muVYuBsBuUWLvQL60tRsQKF/0dCK9YWxgV83
 n1oFM51yy7ruPHjbCrM9Cx4mtH7ADdMl8gQ+hkNDfy7FIlhAuXXo1tUTHVruwS6IPh/VUFoothE
 YXaD6e+ZSPB4lWsAYwmaddpk4ttJ51RoZaV1DVJyx32RV8C3CsPkuP7sqQVzkNqY9cK9G2k8WI4
 xpP8A335MmVRVkCQ9VZBDQ1ZM65rRoI8rCiB+eun+ardsXOLPuwzVkFzi5iXHwzBNLXSBKVOEIa
 6Ccdtgh52CusL/a6VwqZcntZJxaXm4UQqZHxiKSrWcEjM6+mOTq5Vr6JDJv803h8KqAh
X-Received: by 2002:a17:90a:ec8f:b0:3ac:9ad9:6afe with SMTP id
 98e67ed59e1d1-3b86f3a88b6mr771001a91.39.1796771071980; 
 Tue, 08 Dec 2026 15:04:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shai Brandes <shaibran@amazon.com>, Evgeny Schemeilin <evgenys@amazon.com>,
 Amit Bernstein <amitbern@amazon.com>, Wajeeh Atrash <atrwajee@amazon.com>
Subject: [PATCH v6 29/68] net/ena: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:13 -0800
Message-ID: <20261208230338.1352062-30-stephen@networkplumber.org>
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

