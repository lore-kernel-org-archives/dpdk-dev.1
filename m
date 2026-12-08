Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2317606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rVhnJ5/u
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 219FB42EE8;
	Wed,  9 Dec 2026 00:05:17 +0100 (CET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 4205D42EE3
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:15 +0100 (CET)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so3239655ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771114;
 x=1797375914; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=rVhnJ5/um/2BVFT4Co66QivFzy+9uyWZIxfrBkSCiXoCLSGq1KCrZ4HzPpz4YCtx5e
 3oy5hRX67Ylr/zBjT2kVn/sRb78zMIyc/8s+BpA/RHOhw8o026C9aeFEyTX03QKROK7G
 sNGj7Z5vFhAtJ1nV7REqPxdaOqlk+x/NoyEc8sFYU5FgFNlKnG4WViUQW75r2AJl3jCo
 3ftM84SduYYzDsgcgxCjfexlwq5G2tEBBzsHnDhbf649L+8qnev+8MLgRUQ7CfYf/yqf
 +q27iRICr9EOyZ6a+9RvHvVVh7lWBCcHTZJHijioxxjAdMoRW9LH7VKTXOdY4Ln/7icN
 SPCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771114; x=1797375914;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=WL96qMDGmOj5kRM7N+CbyP6UXUb+H3ryrnC4c2LXzHgvLgAElnZ8zgQJreUmCOmZ7l
 FXjg3bO0WRMoUIfGrKUVTRgd3lp9U/q7B1B+qNL0/TRU7ijPpScOfJClfnfsA0nrmasz
 kryY+Rrctl99mfj25khB6O7xCMlvDu4JK8Yt/LL4Jtnmvf4dgYokm14ZBuwmBcgm9mZA
 99fSCsr13LouyXVTZGDGRU903KngPy/WVFkpzpy3gvxFm/YUWPV4Pn0seeufklJQsOdh
 x/FXaP/jQLhunBakO2jcDuT0TAZR2zjkPKtKtwNG1BYiKSCimdgYJfBxM0CrlB1EUSKe
 GvnA==
X-Gm-Message-State: AB4q+uFC9Tpry5g+DxodhjRre5FSIrKqXxnOkrJvQtNjz/An2wHZhcdy
 Vhuy8kUVtFhdgjDH/mwgqjov8VEdND4TIBnzeZ5+XUAWyZMRZDVHDkrcfradNI0oYLhCJCRUuwD
 HbEFm3m8=
X-Gm-Gg: AZFdTZc1WxtVlZ6ih0q+BmO3qThy4XpPONau03r3UyHbWyghmFN5MiSNjQcpvPWXY7j
 hGeTD51yGIfhewnqaZ1LnV+OWjv+3mMZncVrRR9DrHvvOOXrAtIcRCfXxXW7blm52fG5uiH3O/8
 MnkHIfUZGRtIWKQ4SZWR7MviqP0QyR7r89S3HxNEQBDfHCOPFPNL7KY6bEs7jRWkwdw6Rcz5YNr
 YHyR8MFLjjjAVB8mwnuCktoGh5JlbcEpVzejzeTFIMbdTCy+Jv3QNGW5vfmHTLi+9RI9eRMcf6c
 5J6bEV+Det8xFQnyJ8759fmoWk8j/lw6f/1w6HeE7leKbRnHHim/dqyySTDGgIi5DVbU+uijo19
 Y1fGygaFjJ8kvHcD8IwTYHo8vcPC6uKCJ0GxzYYm8uMiNjTNyYHd/c3DisgXWAjeGUsAXkzWrxp
 RkHU0fYzwuj4bpXrQki/TTFo56PFIbdoRWE9+HtgtLyEnqpcZ50vcWTmqMDDiNK0i39OTg+/0bH
 yIdW7tYDKOSw4jQCDd5sXTaomJrv658qrxx6uJ22/kfEmsRVNO0atFQ0HNfYKSFkCJHNU+XKvTA
 gwIz2LvMzaHVoV1CwSy3G1rR2bI0uv7iBapmnv6Rb9/TZHqHgUDcYTcZ1uSxpOs8uU4g
X-Received: by 2002:a17:903:1b50:b0:2e9:b7ca:cd5e with SMTP id
 d9443c01a7336-2f42c55cd3cmr8597225ad.62.1796771113632; 
 Tue, 08 Dec 2026 15:05:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v6 60/68] baseband/turbo_sw: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:44 -0800
Message-ID: <20261208230338.1352062-61-stephen@networkplumber.org>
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

parse_u16_arg() never checked the end pointer, so a value such as "8junk"
was accepted, and it used base 0, so a leading zero silently selected
octal.

It was also used for both device arguments, but only queues_num is a
uint16_t; socket_id is an int, so parsing it wrote two bytes into a four
byte object and left the rest uninitialised.

The handler did nothing beyond a range checked store, so drop it and pass
rte_kvargs_handle_u16() and rte_kvargs_handle_socket_id() directly, each
matching the width of the field it fills.

The open coded range check only tested the upper bound, so a negative
socket id such as -5 was accepted and used. The helper checks both ends,
accepting -1, which is SOCKET_ID_ANY, through RTE_MAX_NUMA_NODES - 1, so
the check is now redundant and is removed.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 .../baseband/turbo_sw/bbdev_turbo_software.c  | 29 ++-----------------
 1 file changed, 2 insertions(+), 27 deletions(-)

diff --git a/drivers/baseband/turbo_sw/bbdev_turbo_software.c b/drivers/baseband/turbo_sw/bbdev_turbo_software.c
index 9d5c505943..afe6e8828d 100644
--- a/drivers/baseband/turbo_sw/bbdev_turbo_software.c
+++ b/drivers/baseband/turbo_sw/bbdev_turbo_software.c
@@ -1835,25 +1835,6 @@ dequeue_enc_ops(struct rte_bbdev_queue_data *q_data,
 	return nb_dequeued;
 }
 
-/* Parse 16bit integer from string argument */
-static inline int
-parse_u16_arg(const char *key, const char *value, void *extra_args)
-{
-	uint16_t *u16 = extra_args;
-	unsigned int long result;
-
-	if ((value == NULL) || (extra_args == NULL))
-		return -EINVAL;
-	errno = 0;
-	result = strtoul(value, NULL, 0);
-	if ((result >= (1 << 16)) || (errno != 0)) {
-		rte_bbdev_log(ERR, "Invalid value %lu for %s", result, key);
-		return -ERANGE;
-	}
-	*u16 = (uint16_t)result;
-	return 0;
-}
-
 /* Parse parameters used to create device */
 static int
 parse_turbo_sw_params(struct turbo_sw_params *params, const char *input_args)
@@ -1869,20 +1850,14 @@ parse_turbo_sw_params(struct turbo_sw_params *params, const char *input_args)
 			return -EFAULT;
 
 		ret = rte_kvargs_process(kvlist, turbo_sw_valid_params[0],
-					&parse_u16_arg, &params->queues_num);
+					rte_kvargs_handle_u16, &params->queues_num);
 		if (ret < 0)
 			goto exit;
 
 		ret = rte_kvargs_process(kvlist, turbo_sw_valid_params[1],
-					&parse_u16_arg, &params->socket_id);
+					rte_kvargs_handle_socket_id, &params->socket_id);
 		if (ret < 0)
 			goto exit;
-
-		if (params->socket_id >= RTE_MAX_NUMA_NODES) {
-			rte_bbdev_log(ERR, "Invalid socket, must be < %u",
-					RTE_MAX_NUMA_NODES);
-			goto exit;
-		}
 	}
 
 exit:
-- 
2.53.0

