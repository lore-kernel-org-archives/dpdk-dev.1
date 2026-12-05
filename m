Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBA7606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KxZG2GR5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EA00C40E78;
	Sat,  5 Dec 2026 21:52:38 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 42DA940E4A
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:35 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b413997581so1327880a91.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503954;
 x=1797108754; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=KxZG2GR54Qhz2WezcUdg15IHc+qfh3F2r9hVxZisHWC2qDDoU6V37Stwpqrcmfe8qd
 EEx0hH8aPqBeKvz8HpU71ny2GHMzvWadsKBJFlK4oBkwSk0vx0bXn+uW+Zs2bjILPLQN
 /0EjY69b4G+BiHZ4SUAdq5R/FKwAaVG5q1jKZeWpXH7N4bwlwTRjLblSkSSINBScx+os
 ImJJ0W4m8m8dSNyST9fUdcFaKFmbIp2qQJiY6MV30xq0lJzxTyVG3mXwt8mDBzSmkVsc
 iROfojX3io3MdMkNTBC8a0FWlcybWDR5jyMdkL2qDHGSszVMEV1ddW66VwTt9bmruw+r
 CkmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503954; x=1797108754;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=DrLso4zjfv2pq6lcxhllp4GsNbcAR+zbuYSEo50j8t85s9yv7rC0dGugQV7hoQcqgV
 6LBODqkAv8VI5O13IlCRpyMdz1DM/qCLuNaZqEu7CqfnYfAj96qbPIgFm+AkrOSH5NCU
 oAkJqEUIq6E+NXL0ZruFPBgBOxv73bV/K1TQ8wWrsZhYWHWFp7LzZtZkqoNSOsOPqQ4p
 7psjMVeDkot3Q/ShKlEMFDOizmvzRxchEOCMK4U+LLBC6PafNnTLHUUZetZH6/9QE9Lf
 96/Z3bQm84oOyQowMUyj6WEcnJvSU3vfAnTYgV/Xlbwvq658JgZBAsLSqxnF5KO5Vvib
 x5jA==
X-Gm-Message-State: AB4q+uFxqU1cRi9fVQ3McJ8HDrM2+b2333CqYvBYUoj5Y38P7ImcBwLb
 kmrMQCwoVtRkFAIWLF65W4hB2LiY3x8DReAB2hEa28ng98XoFzDpxSZE/4IBjFgJVZsGWUfbwW+
 gKaHWhWE=
X-Gm-Gg: AZFdTZek3IlPJa9zmnB5pcvO3ppC4ZqGtXHdaoRHeLJpm8c3CaBNaLNttUvuGRjPCl0
 8x31SKZj/0b7hSDUyRimxHilx0rXDDJszO8m1zwCpu+NDG+8/J+Dcjyc0nlfLIx+q6pPrGcXkb5
 hLCv8KjSI6we6qmDzcKHYH4wBQ4MtQc8xkSWIHHdKTJDO6bBwNbsF7eBffyC4fU7cvQwsXNq9Dw
 n2RUmQY3t66l1O6KSF4DvvZY/ubnVTD+0YK6RYO/sntJJTvBXNEUWXA7XPCoKzAE0JJ0eh5g0xx
 TovDwxmFb2Mh9gxWOxhfX4T87KOmJNSBZH43PYbtat+szHi1JdUpMrkT47I1TD+U3llWu/1C9jx
 c+DiBCY72b3rKLt5S6sibjzk9YzqWXzLEco4kfulno2cbp5NJIdN8CokYVjfhPwG1YOdnPmJ/Su
 h1jJtRYEBtbkUpTRyORSbshyXmuKLQh0s7u4kbe/yRG0QFJlyHk58FkTWmaw/0zrWfXxa4Zu4Y4
 8CguJHL2PJ0on0FVVrrgdKpjuD5Ge6Zz89J/yWwcwLZKVEKIF9jdCJhZa0kvF9Al0TvQ2GmiKUs
 4ZdC/MRcGPD7Fcs4bg9efL+13+XlSLidhBJf8JfaU2MEACJVRK8fXNgq4BJWh0G5SSU/
X-Received: by 2002:a17:90b:28cd:b0:3b4:f23:43f8 with SMTP id
 98e67ed59e1d1-3b5e063db66mr4739790a91.20.1796503953754; 
 Sat, 05 Dec 2026 12:52:33 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:33 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Akhil Goyal <gakhil@marvell.com>, Nipun Gupta <nipun.gupta@amd.com>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v5 07/68] baseband/la12xx: fix devargs parsing into wrong width
Date: Sat,  5 Dec 2026 12:49:38 -0800
Message-ID: <20261205205221.1131118-8-stephen@networkplumber.org>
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

parse_u16_arg() stores through a uint16_t pointer and
parse_integer_arg() through a uint32_t pointer, but both device
arguments are 8 bit fields: queues_num is a uint8_t and modem_id an
int8_t, and they are adjacent in struct bbdev_la12xx_params. Parsing
either argument therefore writes past the field and corrupts its
neighbour.

Store each through a pointer of the width the field actually has.

Fixes: ee36ba0f3042 ("baseband/la12xx: add devargs option for max queues")
Fixes: 915cdc075dba ("baseband/la12xx: support multiple modems")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/baseband/la12xx/bbdev_la12xx.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/baseband/la12xx/bbdev_la12xx.c b/drivers/baseband/la12xx/bbdev_la12xx.c
index 1116dacc4b..56fd255591 100644
--- a/drivers/baseband/la12xx/bbdev_la12xx.c
+++ b/drivers/baseband/la12xx/bbdev_la12xx.c
@@ -913,21 +913,21 @@ setup_la12xx_dev(struct rte_bbdev *dev)
 }
 
 static inline int
-parse_u16_arg(const char *key, const char *value, void *extra_args)
+parse_u8_arg(const char *key, const char *value, void *extra_args)
 {
-	uint16_t *u16 = extra_args;
+	uint8_t *u8 = extra_args;
 
 	uint64_t result;
 	if ((value == NULL) || (extra_args == NULL))
 		return -EINVAL;
 	errno = 0;
 	result = strtoul(value, NULL, 0);
-	if ((result >= (1 << 16)) || (errno != 0)) {
+	if ((result > UINT8_MAX) || (errno != 0)) {
 		rte_bbdev_log(ERR, "Invalid value %" PRIu64 " for %s",
 			      result, key);
 		return -ERANGE;
 	}
-	*u16 = (uint16_t)result;
+	*u8 = (uint8_t)result;
 	return 0;
 }
 
@@ -948,7 +948,7 @@ parse_integer_arg(const char *key __rte_unused,
 		return -EINVAL;
 	}
 
-	*((uint32_t *)extra_args) = i;
+	*((int8_t *)extra_args) = i;
 
 	return 0;
 }
@@ -970,7 +970,7 @@ parse_bbdev_la12xx_params(struct bbdev_la12xx_params *params,
 			return -EFAULT;
 
 		ret = rte_kvargs_process(kvlist, bbdev_la12xx_valid_params[0],
-					&parse_u16_arg, &params->queues_num);
+					&parse_u8_arg, &params->queues_num);
 		if (ret < 0)
 			goto exit;
 
-- 
2.53.0

