Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60246606A6A0
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qW4zis7E
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3AB2642DD9;
	Sat,  5 Dec 2026 07:26:51 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 4E6EE42D97
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:45 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so918867b3a.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452004;
 x=1797056804; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=qW4zis7ElQ/8OdYOj95ySVPFLkrp/kbZ8BdWiBmLeuomtufFP+zY3Jn8MiYjujZQDV
 /M3+YIvZa49glHhovJMdr4wZtl+ZWEzR2M/1bkPMYojkkfTXBip0Q0VeH30ffF7X9QLJ
 nBQYRAJa0TtPKbd6/2CY9uQQtfSqhPbvfH0yz5ylAGK0Vv6iAZOi3GAWxNY1Hy3ls/yP
 PhLUlVT51G08Uk4ldVEOvf7uO9yf1dhhRBYi2lfOX2WFHiPv8u77f0KMg/Xd73DjCKcN
 3ROuH6yYVSo0oIs5NlU47zhz2mZ4csZLTl8QFz1B2WKKelXvxAWx6nA02yNvJlumB3fa
 CB8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452004; x=1797056804;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=z2Imba85wiArBV78Lg92X1Eti4GzkEJvoupFo9FuHztS3KD7TP6S/CJyqNCQH8j0XD
 y3Apv8yNHkYU7GvDTtqVLFG4tfAbJEB/4FVmPmrC7vHW4+/lwy4s5xgkXMJLtYZETeXp
 rlGemf+pUd+tcs1c9gmJL4ZYy6+jZHyu4n+miyjGiezMsMWGK+b815gWSaulbQ3l1jen
 42s3gAXkQzB3Vf+lblyX+2Oa2lyJZm3eVLXhjo+Nc1sElQpyrkxN2ravqcGRQ1K7Z3tf
 iTNGNDoLIpSui+JMeoIpUTvXVLKDxENCsaOFGIiOApG5PGeGB7+26/RdfWHI+cl+nD4g
 Ua2g==
X-Gm-Message-State: AB4q+uGMabvutciJpSy1g5rR4ADxStMLWZSgkCdZxoxvlxwdOQL3oSLI
 MuqCYyqA5/1tT1JDLDeDAVw7zn+zkslaMaVGevN+DeDW6wXmkUSN8QWOn+nph8q0Nnih58dzp1I
 EnSyi2IQ=
X-Gm-Gg: AZFdTZeYM2wwJELpUwGhwkfi6fOhQ9mYl2PIIEhJcfVDkjuK8zF84vLOjPdmjjC9TdI
 ORrl+NJLwbsFgY/AQhY6Hh5OKLNFsxZ3ZiptycqjqaVMIrwrcEG2cnvrvbB5FiB9fzMndWn2Jom
 VKbJFnV6srN7ahRlb8+iTzAwblqP9L4kaYEqhA+A998aR2R9gAVBRrsUPo43UgpscNZ5tFtcLMy
 YnhQuAtAWS5OMqx67GEmf3/9iM72oog3i0lyXNVdYTRvMEeY9RQnihdyCLm+5ETFiR6hFCnHAHW
 lAeRuY6BFI3ixb/TpQImW3gKg8At5mJJgfQsUFd2C4HKIFpMEVAJ01hF0SrSi6LLSXPRCPo4j/o
 Sp5YiGyT6TOx6ozJCEIDJiFilpjRJIPZmJgKrubh101t+3Dxkktb9WO7MtpH98zR1TqvlwD1VC+
 OEbcdMBYZwTt6Qy0FQVFTaW5qb8fcCRstQASLLLReEuXE82s0HuE78Eb/T4xx+f4bWSi1bTJBj/
 3WMMB3ZANXw38Lyrc1Lz84vATJ/RFH31QnaF1p1ZzpyvcaTck5+iymU++914czww/nmOm0k8kRX
 VPE1POAReHhlH3H9b4G8+UeYt8en7HE0NMfoSBYUHgGV/CsxOwvl63BHeh8RNr1KN2r7
X-Received: by 2002:a17:90b:1641:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b5e0603d30mr3901928a91.24.1796452003756; 
 Fri, 04 Dec 2026 22:26:43 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:43 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v4 61/68] baseband/la12xx: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:38 -0800
Message-ID: <20261205062551.19553-62-stephen@networkplumber.org>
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

