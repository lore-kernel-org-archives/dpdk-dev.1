Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68960606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gwV3iOdM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BB1C040E30;
	Sat,  5 Dec 2026 21:53:02 +0100 (CET)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by mails.dpdk.org (Postfix) with ESMTPS id 71D9842790
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:59 +0100 (CET)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso1222476a91.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503978;
 x=1797108778; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=gwV3iOdMyPkpXfpEKSgojtg903vM9Xnt8PQHVNkClCN4NlFRYHqsmveFvNvWKCS3Gh
 gP4hrdZ3N7+amzH/u02YT++VgBhV7fEOPhwKN6ul453QSScUZnCoH9/rKzdFQ4LHpNa1
 9/5udgsRyJNDVd92qIgqaWSm8gtdvk/Ob6PfD3dLZyDQyTbwUHwIp4/ryOMth/wdzzs6
 t7wVc5VhIhh/g8DbIFAsFQa1O1v7wtYvfGsfXXapvcYLtr0Cm/K14G20e9ZWHPG+Og5O
 pDzAo7bOQqD1iwl6bCsaNm0i25BcVI5qfv17v9KqUxvaAkyv9Om0r53Z3vYomhgYJhL4
 JkPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503978; x=1797108778;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0uqgomdasgjqGxvXbfZWfBsRGcTWezy/AZ8h6CXsxGg=;
 b=1kL3nIVIX6NXJq7XY5vS4by6UsA9qVlrzuOGF2fXUF8xIyNU0hB6iSifaOTkj9uO0t
 BWZ1AfnjZZafiDE1UhRwhHNih4eNMYxKmS8xM+GGU818l2k5+ypM1VsK7Je5DIRv9Y9P
 AVehgdpKf2WJJ467WYoN1OSYW+e47zcioH+vRFQL+X+pZFOm9UF7zH215k+9E3KAAJlN
 iNhYBmuvdWD+ecm+YH+3P6hEk+ec+ZJJt12y8262mD4RYzkV1sxa6Wb6ibddEUvJ+eWk
 +pYICSbHgR5zlK44uEVgsoQ0SykfJpC1xSptGQWUUbSnGcyCJDesdb+A11EON530Q2sd
 snsw==
X-Gm-Message-State: AB4q+uGAZAIR7iBxc4sAZ3Kgq17iZIRCmSCkdTAX6vBhE9S7uBr8+xzV
 LeYkMpevQfqwjyE085n2aWWWKkmtYYNvhpialPQI7jVzhsA1jVZc86ddlM/WGUIs/lPPzC7Km3I
 cd9xiSpw=
X-Gm-Gg: AZFdTZenu8wSiwxr17Ig6ni+BuqqWpGilTdOjojBgecu7WrgRPMMFTbgUCnd2P0nv6a
 6qqro28jTx0oh8q9Vd6Pmz5oqEd/r6c1ydKN94mb4V3NjkTFV+dSOqxD4TnUhPHCdSm81E0ATo/
 jXRfdFif/J8TI6gApWfqdc+bmlDZBvBuhrE9jzXb8sKxd2Gj8gKdWVhntKXew9X1ieWgeDfSa21
 ZOSgahrDCF95Si8EU3iAQqs88ryjAVQm7VUqwT+gGK5/rGKlUMSXt3htLO3oeK4FQcjh0s+cOcA
 TNEE+wB0Grgslv/R/rEU6SuxbuU/IlMuptM9GoBztomiw2V0Iq2GDsHtJ+8X5yUccyD4sm9EXnI
 Pk/3DRxLLVHM51+vzHvIeqRI4P7frM1dfctpsOS0/3ON80EpS9fQ8MLSz0rFbOdL5BTRJ87Hzmc
 Sbp8Qc/qKyYlqzEwPkrbE6OwAFaTlWk4VkU/LJwAjj88xWlDumK//Cn+YREeuiTIbgWGcMXOcqe
 Edq8cJiHhZ4m8RGysO48OSvwNsQULnKVra1tgXlQLWywbLsD43jWCs3/sI4SEEwY5gxSnzzVFq2
 VpCqcVJ1P/yqPhGSu5SE/mDj5YOdBH56/PIhTmI+XnN01TdVwzadR7si2BQVV8Hu4Nhd
X-Received: by 2002:a17:90b:4b81:b0:3b3:b5b4:e4a9 with SMTP id
 98e67ed59e1d1-3b5e0537a4fmr5633444a91.3.1796503977969; 
 Sat, 05 Dec 2026 12:52:57 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shai Brandes <shaibran@amazon.com>, Evgeny Schemeilin <evgenys@amazon.com>,
 Amit Bernstein <amitbern@amazon.com>, Wajeeh Atrash <atrwajee@amazon.com>
Subject: [PATCH v5 29/68] net/ena: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:00 -0800
Message-ID: <20261205205221.1131118-30-stephen@networkplumber.org>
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

