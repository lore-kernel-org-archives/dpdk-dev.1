Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA4D606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Um5uLlT4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B491F42E68;
	Sat,  5 Dec 2026 21:53:37 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 1BC5D42E00
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:36 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so138943b3a.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504014;
 x=1797108814; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=Um5uLlT4DCYVvSMaTb9U4FrPhikN7cOajBS1djC2rrxRuXxUjNBMCOk5ngp70DM5W8
 1y9vnVPpgaiCRigQj4y+lWgJ/7DmeAoj0HVwa4QR6dV5T3oaH6B4XBy8BSdo5YB8DpLs
 9gWRqiKJlE/c4CcXcb247uRN+tX400C4K8koF03N0Djcm8aU4uaWygIz7QTg5CeAzMeD
 k4YMrw5VnoA++ZTvUxXfKMghajcRcINtcDdPhfLjvrGYCGYUW+nVTlYMeTRXL23MH33f
 g46/81eajroMPJzPpoE8uSQxTpSNlN8/THyXD6qJlv9GkPT2wraUPXrHahf8t2LXgMFT
 fIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504014; x=1797108814;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=F5GnAteY08wZzpVL2Jk2gJd/1bsdanDiwa338ekim2vQ3ac03j8hMnqb0g0ewcS/Rj
 eBDQAmXL6aipK4GbwCQWIsvi1+taIoogMy8FGJ455f6efgd/+7+QuIQpRRMyfbZM24pq
 yPHXJmEM1gCp4g55sB5DtS1FqSuzlOmMsh+yIzv9FbOr8JZpJV59trbB6btm+XBTwzxZ
 byXmLLz9Mi5QLfVOPngxYRMDToB9/PDoXhush3M8Qve+NjjMrBV13n6x9goxzdRLMR77
 nUpbRxPmrYcUmSU0aqyhppyA+xbicoJF6oBtfzeFTva+0eFbYq9yBKG1PZ1jMzGlo1sm
 ZQzA==
X-Gm-Message-State: AB4q+uFpHRE2dsVpQWcFrwsVSMLcdw8nzYySCW2ZECEAq1OFva/ry5QN
 54HMgwkGESJjK1mNxjVI+fjLBSz5zgRpQArswj8eGfZJpLVg9FhKSRJp6wZw+3hOAfCHNKc/rQ8
 tcZkMj80=
X-Gm-Gg: AZFdTZeQWalz53pm++TxTfxVv++x1HXUjFheo0UeO6cBmWDJD35zOBTBlWBXRNoVOBE
 c5Slfw86EU/dzL6quZwXUkDgdY06nEDCrll3FIRHemlPubDY/uIzLEeBWyir6bpCPIWixWLJZhw
 TZFiIQq3Qk/iNOP0IVge94oD8JB+g61rKRIkoGMLw/iOdePjdR3O4FmYEQ8Ub7plntpBnWxJeXp
 TN6enCBuLaCtKkH7CS2ZJB+wdv8VQqJUZuh77TbkOfwFJp1atwRfaJw4sYxXlkAJQSlAgfiK/8F
 SyqpBS4O/y5fvpsTh6kwMmcj7OkVI1Lubt40DlHAuWCg9xf4cPZhzI7TwCED0OrJ1Oyb1PkItAn
 /GX3ZU0Mx33urJKdBA/27xM/c3LMCRmpV5hl2YqwavcucwCzW8bTetkiwMbv/biqmgYyWjO9gJ+
 8qczV2Rc4S4prJZK4RdZWQBfCctS77BU2cvZq+BL821mux0Ns2gD36C5ewsyuvtd28zteSNapkq
 t5DEG6Yb0ZzmwTCUsPDKjP2pOTUnbQs9klyH37e1qJEJC7BBJAtNlf0QTuKd3OLwEfYo/ervWCF
 ZNQFZ6aIK2fXasMIGGM0Vh/wWJk0sL9YFeYFeWoiZQBihSkEEz7Axf8beKLH/BYjEQrO
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id
 98e67ed59e1d1-3b5e064d6c6mr5002816a91.50.1796504014565; 
 Sat, 05 Dec 2026 12:53:34 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:33 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v5 61/68] baseband/la12xx: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:32 -0800
Message-ID: <20261205205221.1131118-62-stephen@networkplumber.org>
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

