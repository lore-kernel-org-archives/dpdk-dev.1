Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8EB606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=owx6I7G2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id ED367410EA;
	Sat,  5 Dec 2026 07:26:14 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 9975F40EDD
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:10 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so728600b3a.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451969;
 x=1797056769; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uXA1V4suOf/s2WUg1mKcBAWXWdPcLJ2Mtijrqxop3ZE=;
 b=owx6I7G2EAX6/SdfxsgjFb4apHrAu9HSFmbeBmPUrzWeI/P/YC3oZsAyESK6UrqNX7
 d9wS8FZGyIeeeO6UDo5rm60KNZOA/caS0miI0PaW+Yrz1IV/gzkCqhGLD5Fv6WEhspW5
 A1AiXQCwIojMrNDObPD//EIaQKscG9JDcBqhY2keKh5IHRFGjEFzYh9tgG4aErJtP0n6
 zhsUCM9oP5AvDgj0MbOu4Wxf3rumVTD/vzxdJUaistY9EzVcoKllUaZ+6hSKiKD9lmeQ
 Gs6PXPYxpPc1CQpz26vWY+dMX7RHvKEY49Xv/LTv8CZmkv61A3HsTlyF9ZpI8W8Sorgw
 +A0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451969; x=1797056769;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uXA1V4suOf/s2WUg1mKcBAWXWdPcLJ2Mtijrqxop3ZE=;
 b=UZcpn4mxuSem91LNBt55KqV9mtwJLrEfNgZOApw4lKR+znSAEk/KLLmrnf9LvRFZ5z
 z2jSn1VEousC3CXjgefdIsPBUDvGrXEzhDWqFzUhnKZede9hW4sIttbrhJhO+JaEgFgp
 Jx0r8H1NWA2L+KovR+1Jq58GK8zVJV1iF5tUER+PuaASK3YkQVsLkur8kbCgLD3Ws9Rg
 diMkw4Jnd99aEDbrvPiOFYDXyhieYRnRRvjPGM6iIKj8VCEo18+NeviFt3ZBo8uU1pDP
 G4JXCsQ+u4eDA0roH91/Hqqj38ujHmHNtH7Uz/oJ6QnTYZCZ7zudSXt1kwkl/LUy3JmP
 MeQg==
X-Gm-Message-State: AB4q+uGvsvVAfhKx2Plxi61/iWm2Sq1T5yfNa3junJuY5I880TDuO7me
 GcLtHoWkYg8LQL0C5yTqU43Nk0GTjV85Fi5ZjMVSyl8ruryrt+sKNGhy5ECcjYElZsYnGMphysY
 TkS+YNOw=
X-Gm-Gg: AZFdTZe3NS33O3CdahLcROpc0UaCfqQHZIIGaS7LViMr0GEfpilDzSMfyRBnYSiCwVN
 0yOC7UvB+JkEn67I6uDsrb5wL+X2IKyCkzmlqLYdm+ATVL1nGUrIykl/PPffJaY+9Bx4Tknsx9J
 hqIEyDkebp1ce1jv1/etO6iyfl0smIehpOLfVoPTyEXEM9vYf0OQy+Kms/3e8/qIVrlpupOZT4i
 Is54GLPUDXifmTic279JBbv+txJvTWNfpusRstnVCbQZRJydnS0o30Ez7qvcNfhfgYX/nSDgkLz
 sZa+ivTJYOszDUOrvk6Fvn8F9YOr1WFe+bxcf7Ch7mB24aB1dFgUVQkjxUsSLGfgaXST13VefBI
 slMtEzrZg4tRRz9thFbfxX06LtfDCgydeXsBK6dCJZwbYoa1cvH6fuQWujpbC8jYDWeObev79Fo
 W8EhRNMvny+Y1eYWGM5zqnFGHBfS7b5/HeZWST/apbW4zqd3R7IN1b2mOkpBQ5EwR6aq4SyXyuJ
 kDvL470YvQoI4hCecIIMDc39nqcF0nLxeNxqvYVcbe9+Kn3XmCzkGLDLf8CfSk+3o0mQYpTjtVt
 0Vp4ANSeV0E2Lbg+eIiD0I0aL4iQVhFaqcLhllSgES9ATdUam514dsGrQLRH1PJ/E6zX
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id
 98e67ed59e1d1-3b5e054c1d3mr3438745a91.7.1796451969070; 
 Fri, 04 Dec 2026 22:26:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v4 19/68] baseband/null: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:56 -0800
Message-ID: <20261205062551.19553-20-stephen@networkplumber.org>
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

