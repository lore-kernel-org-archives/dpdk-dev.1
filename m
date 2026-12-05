Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69E9606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VnSycmQp
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 87818415D7;
	Sat,  5 Dec 2026 21:52:50 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 68D1840DCD
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:48 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f0918f9e6cso8581005ad.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503967;
 x=1797108767; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uXA1V4suOf/s2WUg1mKcBAWXWdPcLJ2Mtijrqxop3ZE=;
 b=VnSycmQpp5tCutAOMT2bUu5Sig07+jpI85kJc35G1A+hDDbv/t5I6AP83asUrA5ma+
 QyTXqaNwiEQrGAKyQn70Vd7s+eFp1IwmHqHtWIjXz4qSw/T/SJOokGO/xTz1VGf1dxE/
 hXWGjsjbm4fw81tFh5hO4sYjV4jB/JEUhwkstgPGDmWe9fKiGYM9bsPbyrGjNGgATC2q
 RCRtiYYmzPqbCuJ3DDJxdozmYFn2xKFIW/rUWJ8dji7H0POUwFs88+5zbTbp3aJC2VMh
 C5fDW3L4h3eZrX+yjlZ805yG3I2uhUUeUUT78zDPQoCVPwIF7007ql4P5yxU8kCYSE1q
 yxfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503967; x=1797108767;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uXA1V4suOf/s2WUg1mKcBAWXWdPcLJ2Mtijrqxop3ZE=;
 b=DytefJtbnjtpiw8ALTDcm58z4m6AsM/wtuU9HSdgyBlJ+RM2XWTZGNrJaeS3b0ey4x
 7rMj+czTxZGftcdYBmE85HEP2nFnlo8ZB+LWvDC8dIvFP3C3o6W7InZRCYSbvSPTJsIz
 g38ipgljKN+Wx4vvOrUgNAGFowDsFmkbHEPTLRK2mwWSnlwSQ6ESGWNy4axBW+3cvDcb
 JA0bwU9JfzwvdW25PQ9AYhoTo7xIyv5dbpE+i9aTpoykQy0n0PXSV36QIECRR0ycQq+b
 sO5dc8FwhYFBvPuvB+zSIz4ahUxq9ir+19sjXwc6C0pWlbpBlVf7DuLtYb3tUIrbGR2P
 xcEg==
X-Gm-Message-State: AB4q+uGxj6dWDMgUjx2vaHzTISRFVnJOQpaAzraMddCUX3kqedHURaiC
 XtcO5P4bE9CpjaaMIZici+4fda0qtnypyxUVme0gcoSSYnKFl+b7w+vAp9LseAkZXrrYsBUVEO0
 5VnGoEcE=
X-Gm-Gg: AZFdTZerYo7+dl2QhECbB8N+IkG5iUG1WkyK8IUe0lPvtIyeox1t1+oxg7U463bQrXo
 fSzSGbBvEGtvnLaTxE0XdlK6sslhpBfNWQem7lrPWsDRqEepytE3DZThJZ83NBH3PTsvntOeWKI
 1Tc0HWn3/kvVy3qcn1NB+BUrkb3/eAQ3UDN1jwyLQTpbru7C6cUwgCqg1bdo6hzX1Ui9HH6PTiN
 aSdOjA9TMFkVPaEQ9f7KlhOm33YdZo3aJqpbvLcsLC4eeqebIdSAqtjvlEzscxfWii6KWD8zfvU
 gqwcIkSvqp/8iEx+FRgKTLbSWoit2eFmQdmmbxvFZCWEFLMhd3uZ7ce1t0b8ed1DZekPdMsYrsf
 T9O/mDpN+criwebhTt4ojMMK7KlMb7rX/sixsNrtLjPzZ+bmKlINlh70o5HSLU8g3d+wiH9t3um
 6wZt8vfhy3FjxM1Xa43BvaRMfipa3sPb8xzoCB9gUkDsFwDCvs8TEHHa8VIcBCTT4qs+Q/EQhY7
 zibDNRUhNHFXFp9jRaBy/4oG7Po5RWLlFocQlu4cv6hP639H5ZbnQ+8QP01QyllF/gKTLJzjYK2
 3w7QRqaYuS9f2gsuzweX7wirOrJDWaMo5zag1d/HbbSKxZ5bbmvvxsXXKMCsTh2oLdzO
X-Received: by 2002:a17:90b:5186:b0:3b5:35eb:5e85 with SMTP id
 98e67ed59e1d1-3b5e0539971mr5366139a91.2.1796503966892; 
 Sat, 05 Dec 2026 12:52:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:46 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v5 19/68] baseband/null: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:50 -0800
Message-ID: <20261205205221.1131118-20-stephen@networkplumber.org>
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

parse_u16_arg() does not check the end pointer, so "max_nb_queues=foo"
is silently taken as zero.

Both handlers did nothing beyond a range checked store, so drop them
and use rte_kvargs_handle_u16() for the queue count and
rte_kvargs_handle_socket_id() for the socket, which checks both ends of
the range so the open coded upper bound test goes away with it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/baseband/null/bbdev_null.c | 50 ++----------------------------
 1 file changed, 2 insertions(+), 48 deletions(-)

diff --git a/drivers/baseband/null/bbdev_null.c b/drivers/baseband/null/bbdev_null.c
index ec93c2871b..7b66877feb 100644
--- a/drivers/baseband/null/bbdev_null.c
+++ b/drivers/baseband/null/bbdev_null.c
@@ -202,46 +202,6 @@ dequeue_enc_ops(struct rte_bbdev_queue_data *q_data,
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
-/* Parse the socket id, which is an int and may be SOCKET_ID_ANY. */
-static inline int
-parse_socket_id_arg(const char *key, const char *value, void *extra_args)
-{
-	int *i = extra_args;
-	long result;
-	char *end;
-
-	if ((value == NULL) || (extra_args == NULL))
-		return -EINVAL;
-	errno = 0;
-	result = strtol(value, &end, 0);
-	if (*end != '\0' || errno != 0 ||
-			result < -1 || result >= RTE_MAX_NUMA_NODES) {
-		rte_bbdev_log(ERR, "Invalid value %s for %s", value, key);
-		return -ERANGE;
-	}
-	*i = (int)result;
-	return 0;
-}
-
 /* Parse parameters used to create device */
 static int
 parse_bbdev_null_params(struct bbdev_null_params *params,
@@ -258,20 +218,14 @@ parse_bbdev_null_params(struct bbdev_null_params *params,
 			return -EFAULT;
 
 		ret = rte_kvargs_process(kvlist, bbdev_null_valid_params[0],
-					&parse_u16_arg, &params->queues_num);
+					rte_kvargs_handle_u16, &params->queues_num);
 		if (ret < 0)
 			goto exit;
 
 		ret = rte_kvargs_process(kvlist, bbdev_null_valid_params[1],
-					&parse_socket_id_arg, &params->socket_id);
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

