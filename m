Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBA7606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jGt141SO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D15D242EA9;
	Fri, 11 Dec 2026 19:48:57 +0100 (CET)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 95A1F42E6D
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:50 +0100 (CET)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so1102019b3a.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014929;
 x=1797619729; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iQzsiJvltsPvAo7Gb1k59hD1OPf+rsQ0zsge2A8VTFE=;
 b=jGt141SOUheDCna1JsM/f4T8MmxecoLPjuK9N5srojGCsbTKl4l4PTR4RRZTTXH4QT
 L8CtSBjqWFTp6XfjNvV/+1JIuqTccXN5Hcrd5o4TirjKTEtl/Bsyr59HIeMUEb72ivQf
 tPLZQHC4xEivF6RCez4yDLMTjAL0k18tES0P70mjg5zzeMEFBQt8RkWYFmhKiwzl6bKH
 hfAYE0QzhuBRhjuY/Z0BCUO/172EPZPKRMXaVNzEN+xJ1qKEijhej5vvtxaWGZVwg5PA
 Z+rJYsia87qhD7g/H74fTg64vpGtJab5LFTKjRs8iQJOaciVlwJrYRWpEt0346WIMiF8
 gnAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014929; x=1797619729;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iQzsiJvltsPvAo7Gb1k59hD1OPf+rsQ0zsge2A8VTFE=;
 b=1bhe5O0ADh/awt3DTdBaEn/t2bfKlRSzjH2JZabMN0vVK2vOEh3FLUYnoN3z60y6SF
 xkugziluI+86GBNzqscBmpPK1t96FYiuPdyWNtokwR5YQbcjVIwqN0gcjCHLT12IJIAP
 xsbrnmRANmbeS7KIghdTQrvRIJm/mYFBA+0ah/u1fDNN05CXEKQL3x1y2QdlN4B546CX
 B7nynFdUB7wiXu+RkN2/fLfacXjbF+biR22I2b36tuoSVIEoV8BeVLTMDBG0AFj4MSCH
 uOOHauG58xLlEx5RE+OAIq1t5CJ8u0s2u3WfpI9g23KuEF4n0ClBZVYJ+BaWmcPZG7MG
 KU6A==
X-Gm-Message-State: AB4q+uEFCFCW80wLkCXKFmYz+BBRh40bzem3OVDCBRyXbV/omYdrRhnL
 pA1Wx87/rssCk0WjHOqDmGqv6SvZmfysQ7JXYCieLLYUMCD6/6JTLzud4xdiERCHHJm94hwq2uZ
 RyAUE1Pc=
X-Gm-Gg: AZFdTZewJNPT6HsRXnxv/0dIlWJfsPNH1h7VNbi/yxsjYw0USSqbtDOfyMp37J/ZKq4
 P36RkLL2GaJydDNRGBi2GRZ/0Lf4a4C/7CCrYhNEoAg9laMD9BQ7E3URI8IzOfbX8jy5yCEpOjE
 wl5bXXa7vd1qyBqZZliFsnmgXAwHYqokcDwB11mnCxRE0YS6VgOMQzHMRGjQyKD9Cfcxq2+JIo5
 /YVRkZ6rolB/ZvAWeMqTjfuTvkfAuJu9BnPpt+Vilqrmdbl7JUUrgtxm1acjbEmpHdK5vrq9HpM
 23L5pwFTZx9EoKDkgoTiRzA7lxxWEU2nMTO2B0ykcHMvDBpqVixMsI6r4kbBBy0+DeEqtoff/04
 zQ1FXL26cqyEE1V9BYfDYNdQfkHB7KUXHC2a2xbfPtzqNHgJlrBdltjfrZEYK/hLq5n9r1xwMsn
 /dRSRrR9dZZ3JSa2IxsQG+jdMIwHMXTej6qDp8vC+/fQb3DkO9kETT1Y4C4Su+GqfvBFLZ0+a/d
 Jg37PuwhI5JUfI+PNwE3iTG0XzY410oBqgvBfOzmoqKR7vqp94TFMalmG/QtBP3/GdntWcH2rYU
 OuqsBGpL3zNDn1Ou8mkAojSi2I5gr7bbkH4roTXdpsZq0iVKroPpdeFEVSEApaHC+kFa
X-Received: by 2002:a05:6a00:1782:b0:8e2:80ca:5329 with SMTP id
 d2e1a72fcca58-8e7c83836c6mr3783930b3a.52.1797014928961; 
 Fri, 11 Dec 2026 10:48:48 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:48 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v7 20/69] baseband/null: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:35 -0800
Message-ID: <20261211184829.1063545-21-stephen@networkplumber.org>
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
index 2c267b06e2..7b66877feb 100644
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
-	if (end == value || *end != '\0' || errno != 0 ||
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

