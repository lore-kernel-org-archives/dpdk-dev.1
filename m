Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D48C606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l7EuzwNw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1317943262;
	Fri, 11 Dec 2026 19:49:37 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 198D742FB2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:25 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so464323a12.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014963;
 x=1797619763; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=l7EuzwNwc89I3xKXX3K9nl7UU10CdPotismnK9aCUuAthSpYDcsYxCGbcbho6IQ5z5
 ta8vXm3WDzybzR4geDc7VVvO+7POOduw3lqiqDnORiyMdcxN4gdAOO2MDlfb7ajz9OCv
 O6OGGFXcJiidQQU8wFbIOAU6X8iYv0SdD3ZF18hGuhfwmu6OtHXtdo/Z+3Eo4q2HpS0T
 neLviie+yETgkpSECG+PezqZO4IlSH0YVx6ZxH1zW3GSE8UiZzfuw4yLbpIzmtzR/SrT
 sT1lGjq/gbZ3aD4YodXEGQekiY685fWVG8jXrK9I+Ch99TPMQ2TZx3f+jTUCop5j9Kcb
 v6qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014963; x=1797619763;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=HStb7fykJCMMZubN7Z6lOyUb49VyAhHWL2+zl07SFv6sndnVD1OL8JeYVzjzC96RlK
 GAwWBkZYuXUUQISDtHwjDKnWAU5ELgAT1jGxVjx7sAjtg9CILd7APhdrigzX0u1m51gD
 D+hxrh2YGDULzkgD5YiiihFn0KUovvEeG2Sr3XgGer5ONtWNvjgHz5j8Mp94Y18ez0d6
 iUvXKyDLUrznFEKe74NyMeDCadLe0tpQ0nGCDvgb90iNZVN40DZkrKNNxJhvWL5Igxte
 U9HBzvrqYchNU9XqMZm4U0wuhK+vgSm5A5Zb4gDJf8xjt6r44ciX/+hFh9YuyGNWMvxL
 uW9A==
X-Gm-Message-State: APuU4Z8ncYVGwI5R/ilyJA5O6DqavTKfLu2tS9Tx8KjNZRRjgYebA64W
 vTwbxVs/Epx+fmaQF/uXksa7YP/Dx3rW9kX9Ay3m9lKIf6T15Q5HUZaNU4mYqLJRYy7r/wMzQmw
 CDBbww/k=
X-Gm-Gg: AZFdTZcHeBumPZ58FPL6uxtMQpfAoX/ChDpxTE4p5FhogSYlj5j4PS3qSGz/eDGd/0P
 Vz45Rjgz3IiIONp1Zt4yC0vsW9WfAKeaickt4RpeecfvVsTBLnUplC0tQg2lzhtvveRs2tvYL7W
 smNsZ6a1SishlCWhQnh1N0j2CwLRwQ159JvyBeEhOuDPMZP73nYoXMRLVHJDyyLGrK0qKsV0ZKB
 YA9miIihqvR7YnLOxtuL0KLtdKlFIyAq8kSPEfqfXqW85yxjLkdiAvQQGgyLjcU//QZBcjNs/pQ
 4Suhc6a18Xcq4YgL7abJD9mq1R4uqYEXTIwU4iIiXCRkegkjtaRdAjWx8rgrT74S2Ms1XZ7uHTS
 SPZWhaBy43jo4EKu3cUrOfSRcMjUJoNmqI6h+i1KbIb0tVpwkdAsqkY3jKrqf4ZurtZ9Y7MC6W1
 nedChlAhf0wsWS7KCeXHX8lZA9R0Urf+bWKjhLJa7g6abJoO517jGZFhbUj82MKD6dctOUB8U5M
 Ta8niqThmuKTaLEWKAMwm+2/XsWtFave45hXgP0VC3WxlXChKnV5t1N4FjjKLQcannEqwBePCDs
 x6VTdzHzn8j1xQjOVtLxwnTrKITY1NJCJ7PTHhUEyyz3v7IvB4xOshfU2ML5zIGUxevz
X-Received: by 2002:a05:6372:4590:b0:3e1:6010:fb16 with SMTP id
 adf61e73a8af0-41f3136c2dcmr3615463637.23.1797014963364; 
 Fri, 11 Dec 2026 10:49:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v7 62/69] baseband/la12xx: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:17 -0800
Message-ID: <20261211184829.1063545-63-stephen@networkplumber.org>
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

parse_u16_arg() did nothing beyond a range checked store, so drop it
and pass rte_kvargs_handle_u8() directly, which also gives queues_num
the width it actually has.

modem_id keeps a handler of its own, since -1 is meaningful there: it
leaves the id unset and la12xx_bbdev_create() derives it from the
device id. Use rte_kvargs_to_int() with that range, which also replaces
the open coded upper bound check in the caller.

Propagate the parse failure out of la12xx_bbdev_probe(), which
discarded it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/baseband/la12xx/bbdev_la12xx.c | 60 +++++++++-----------------
 1 file changed, 20 insertions(+), 40 deletions(-)

diff --git a/drivers/baseband/la12xx/bbdev_la12xx.c b/drivers/baseband/la12xx/bbdev_la12xx.c
index 56fd255591..b9199189e7 100644
--- a/drivers/baseband/la12xx/bbdev_la12xx.c
+++ b/drivers/baseband/la12xx/bbdev_la12xx.c
@@ -912,44 +912,25 @@ setup_la12xx_dev(struct rte_bbdev *dev)
 	return ret;
 }
 
-static inline int
-parse_u8_arg(const char *key, const char *value, void *extra_args)
-{
-	uint8_t *u8 = extra_args;
-
-	uint64_t result;
-	if ((value == NULL) || (extra_args == NULL))
-		return -EINVAL;
-	errno = 0;
-	result = strtoul(value, NULL, 0);
-	if ((result > UINT8_MAX) || (errno != 0)) {
-		rte_bbdev_log(ERR, "Invalid value %" PRIu64 " for %s",
-			      result, key);
-		return -ERANGE;
-	}
-	*u8 = (uint8_t)result;
-	return 0;
-}
-
-/* Parse integer from integer argument */
+/*
+ * Parse the modem id.
+ *
+ * A dedicated handler is needed because -1 is meaningful here: it leaves the
+ * modem id unset, and la12xx_bbdev_create() then derives it from the device
+ * id. rte_kvargs_handle_i8() alone would also accept anything down to -128.
+ */
 static int
-parse_integer_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
+parse_modem_id(const char *key, const char *value, void *extra_args)
 {
-	int i;
-	char *end;
-
-	errno = 0;
+	int64_t modem_id;
 
-	i = strtol(value, &end, 10);
-	if (*end != 0 || errno != 0 || i < 0 || i > LA12XX_MAX_MODEM) {
-		rte_bbdev_log(ERR, "Supported Port IDS are 0 to %d",
-			LA12XX_MAX_MODEM - 1);
+	if (rte_kvargs_to_int(value, -1, LA12XX_MAX_MODEM - 1, &modem_id) < 0) {
+		rte_bbdev_log(ERR, "Invalid %s, must be -1..%u", key,
+				LA12XX_MAX_MODEM - 1);
 		return -EINVAL;
 	}
 
-	*((int8_t *)extra_args) = i;
-
+	*(int8_t *)extra_args = modem_id;
 	return 0;
 }
 
@@ -970,20 +951,16 @@ parse_bbdev_la12xx_params(struct bbdev_la12xx_params *params,
 			return -EFAULT;
 
 		ret = rte_kvargs_process(kvlist, bbdev_la12xx_valid_params[0],
-					&parse_u8_arg, &params->queues_num);
+					rte_kvargs_handle_u8, &params->queues_num);
 		if (ret < 0)
 			goto exit;
 
 		ret = rte_kvargs_process(kvlist,
 					bbdev_la12xx_valid_params[1],
-					&parse_integer_arg,
+					parse_modem_id,
 					&params->modem_id);
-
-		if (params->modem_id >= LA12XX_MAX_MODEM) {
-			rte_bbdev_log(ERR, "Invalid modem id, must be < %u",
-					LA12XX_MAX_MODEM);
+		if (ret < 0)
 			goto exit;
-		}
 	}
 
 exit:
@@ -1062,6 +1039,7 @@ la12xx_bbdev_probe(struct rte_vdev_device *vdev)
 	};
 	const char *name;
 	const char *input_args;
+	int ret;
 
 	PMD_INIT_FUNC_TRACE();
 
@@ -1073,7 +1051,9 @@ la12xx_bbdev_probe(struct rte_vdev_device *vdev)
 		return -EINVAL;
 
 	input_args = rte_vdev_device_args(vdev);
-	parse_bbdev_la12xx_params(&init_params, input_args);
+	ret = parse_bbdev_la12xx_params(&init_params, input_args);
+	if (ret < 0)
+		return ret;
 
 	return la12xx_bbdev_create(vdev, &init_params);
 }
-- 
2.53.0

