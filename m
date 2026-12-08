Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86714606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cH1VP46v
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BD54B42EEE;
	Wed,  9 Dec 2026 00:05:17 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 4331D42EDD
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:16 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso3011595ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771115;
 x=1797375915; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=cH1VP46vhe2grPpPPwpNDR9HhKWPbhLFsaUK05M8YW6Z3tqdYE5qxo//WpB9Cs0EjL
 2WMR0FghS8enQ571SuIy67y26QohaT7rs5VZ4PCCsR76/vXjCM/itdsL5CGsWjpD2nE6
 FRlIBxY6vA/4rKxAN8bGCjJuFlUHkBasFZqNr70/CE5r7EZ3uuoCzLXbkD6FV9f6BW4+
 Z6TKcKZbhNYeMO8Wjt0K3eFKAg5HJwZyezhJ+9vanSujjV/sR/RpwGov7d0YKWenV5DS
 pFLhyLoN+UToH7jwMfgMupWa3qOXtiUp0RgoP7QppzX4cEHT45oy+zmmoeW03gZK3snz
 fksw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771115; x=1797375915;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3YN3i92lx980UtfjNUzDriGVCxtZuNQeIDdtyKH3IeY=;
 b=DMjgPsBXriHvvrhjtzoQqb/KGJU3REmQ/Izw0KVh9iCtOMZXAPUjph7XR5thAt6IzC
 sEmeo4S7MjO3jB78isybaUuUubIX4MdckGziH7eslnHJzT6qCPr8zcPBl99zwqmjfTc1
 shr4DaWj9ytDn1cyZJHYzb4urt1SLeAWc9/2OPWmSJvrQowIy6ab7nhFyxp0HP0tBWfr
 KUCMObWyuI8OwADOu4Y0+F+Z1gp2peXYPqm1raozdTQGWRwyoco3bKHXrcXF/ODkdo/g
 VMzD7VKKiovp/196ffSLCbGBDr4OlXTGv+zFS5ncOazBimt/ueCbZzirWaupuwvy0K60
 tAdA==
X-Gm-Message-State: AB4q+uEH3K0sRBBk6spWg00Cm+2jaCDaC+ypkjWsL6h8ehPVocciJ+Tz
 3C6U4AvWj+zt3IuoRYlYTJvlReGSBhglReUGXUbP3EMqvc0qrGb2FMP5raVFLGpW+NsdAVwWndG
 YRZ89byE=
X-Gm-Gg: AZFdTZd5FjkdVoKVGO16ezBcYOO+5uR0TQdwMNQlBblkQql/8vlwp1nv7D7gso80sXG
 ua1IKPU8GftdCmCZPxVogPzUyDVX+YVMZGThyKMceNdYXd4bTLvcOwRGUZyDoOmoCErHKKOIxd+
 cd2snCEabhhq3zPU5YtRDSuI1htI7JMPsM++0oNVYtzGHSftayQ2F1Y9fIGasuZjnBjg4zbPxVT
 CM1HZY5c9F02z5jGiXOctrtjt2gvPz34CWO9p3xIqTRbQCt8PuFuWkiGd6uLwOB3JR4s03iVPhQ
 r2ae+U1YGXxfHZN+1E0W+QFCUJF5pVuIVV14wvWmESDOXutr1aVAj4FWn0DRxY7ckbfQR708Eom
 nNgGa4UPo/MyIfWMAGymlHTMSnpkJPHyLS4V7D4idq3xZz039VCQJekj5e3kcS2B64BFdyCmUnP
 5947C2A/Nx7rFj1s1Jnn/Oiif95oNa+w8OlwEAPvNZjjX1gmuzAifawsF9ZigGyfveL0ZE1xKhx
 A8XUtWNR8DVWox4JWSFHGR7y556cFjQRqg2YuieqqKyRJBFbfQvrhhZa9F1AB5/4XIX8o/VGOIb
 i//LEdSaXkfyx1mBO2irDUazWtZ41I1m0/Gv5v9JzBbCIakc4bIHP4qccre8ELxf9oqK
X-Received: by 2002:a17:903:988:b0:2e9:3dd0:c8d with SMTP id
 d9443c01a7336-2f42c3f99bemr8282635ad.14.1796771114734; 
 Tue, 08 Dec 2026 15:05:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v6 61/68] baseband/la12xx: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:45 -0800
Message-ID: <20261208230338.1352062-62-stephen@networkplumber.org>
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

