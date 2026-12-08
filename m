Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3054A606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TucahZeJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B04A842E90;
	Wed,  9 Dec 2026 00:04:53 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id CFFEA42E7D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:51 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f07a960666so1445995ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771090;
 x=1797375890; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=TucahZeJ4A088nFUCFfHFbeyUrHsRc16D9ANJkRVtJOktH7SErxdOouU1NJtWnhHx9
 sBgmrP7zUAvn8AWyUWtcAPjES702hj0TVse+w7tO5GtEwmmsHXf4BzzfaWjGhz//W5PF
 d4gQjP3LPTdxJ9dqeDpLbyFWovbfrwNjUmIX7dmAdynVJhqnDc1v/CJg/UpP4QaeGk02
 w1eZ/LRp/qclwiX8Ewlw9eZfyUX/bOEZYrIc8qKN5REqXlX4TRduqS69uM6jVwVWxWpi
 1vNOWBgeoPciU1HteCiu9NswgshCaDpdfqYij6DqBWXEyPVxsFgD8vIPKzR//thiKCYd
 OhmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771090; x=1797375890;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=oitrXK5ezeEiZaOrijBnT5TIv6SfJVMmKcFJsDgWFBSCYN9Sj25qx3d8T7IBtlxVdU
 nwDfLHAolD+LadfY5jD9+DNrEw3+xuMVNnVBXxFhw8w5gAVnBNo8EHeH2FqfsmGt41U/
 ggn43MD5LtXRt04sL4QCTaaBNM5NBFZMiiZTYIr5s/R3Me9iW9APpLU3/Czg+2VM4qNV
 4qdlqa+VDBNLImxSUQMdti0INBDeJYSEGui4ZdQsYtJi+eR74TuE9rajjeVcx9Y9OsS9
 HWvfN34fWN8rbIGIsBAFvav11RB1U2+NdYiDSe31kDRhL9YAFz8G0XySPB291R2nAyOS
 qvlQ==
X-Gm-Message-State: AB4q+uHCYDZarxly4ES9W8j8TJninCbMvNBTR5jhVi9hnXoqvLrxh1Rf
 NRghg9wN51Zas97l3zPCAWT79rtkYn0uoO8F7KJg9RHLEf+T1rE1si++5m8Qjv8vkrXv0VROQeW
 UNd/hnuQ=
X-Gm-Gg: AZFdTZccXhKS55PQCyFHnxT8CD40K5qC2xNXx+XjQwSPD8xOL+2b3A+7kymi+E25A0C
 8yTwvPUKhO2m2pWQUyfJMOhEJymMsu4CSC7wU77724gNgAdOJGtCLUkKY8RWO4L46M1BUskhmSN
 V9nTYtx9VkxA6GNgRgsNtQ5ZH5+FRHNWVjPjFWLrzlWtde8z4aSph4vAW5aXw9XFNObM47q+cb3
 L0oHbcwnyqxPQiRH3KO+gsVuPGMoRGAYBhZa7jxcdN3v/rc5uKyIM38VB+XC+GgwQblZaHmK1ri
 sc56imhDcrEV7/CZPhjAlkxQf+AVoN8qofmTaT1SFGCDoFH4lVBWUar1sVLdfJ6eJILY9Lr7zdX
 lGu0Xyu3pJjIxfs+/chYTUKbqkRnaaEenEufEXkJFbDFNa5bTrcQCqt6PzVJLhcgxIOdelKjxcx
 sWJMjvPaR0pdmoZv3kno0l5WzJQYOHPcaWECcx7SigmLp4PKzPirg4g6BUTBhWNS+AGTxiW1BEc
 41peVfB9rBmDa65O1hQ70rf8/oJElA/fZehJRZMpeUi02sgWrOwt3Z+fveTjOCWAMF6frKcyEMs
 utk2djkFDAemHfozOeUcdapmXRWbK5VdZp5f9jB7K788q44DFmWqcuF8IgOs9BppgjC9
X-Received: by 2002:a17:903:298d:b0:2df:991b:4368 with SMTP id
 d9443c01a7336-2f42c53bde6mr7686085ad.53.1796771090411; 
 Tue, 08 Dec 2026 15:04:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jerin Jacob <jerinj@marvell.com>, Maciej Czekaj <mczekaj@marvell.com>
Subject: [PATCH v6 42/68] net/thunderx: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:26 -0800
Message-ID: <20261208230338.1352062-43-stephen@networkplumber.org>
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

nicvf_parse_devargs() uses atoi() on the skip_data_bytes value, which
cannot report an error, so a malformed value is silently taken as zero
and the argument is quietly ignored rather than rejected.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/thunderx/nicvf_ethdev.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/thunderx/nicvf_ethdev.c b/drivers/net/thunderx/nicvf_ethdev.c
index 2ed4390522..80b397a05e 100644
--- a/drivers/net/thunderx/nicvf_ethdev.c
+++ b/drivers/net/thunderx/nicvf_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <assert.h>
+#include <limits.h>
 #include <stdio.h>
 #include <stdbool.h>
 #include <errno.h>
@@ -2149,9 +2150,17 @@ nicvf_set_first_skip(struct rte_eth_dev *dev)
 
 	for (i = 0; i != kvlist->count; ++i) {
 		const struct rte_kvargs_pair *pair = &kvlist->pairs[i];
+		uint64_t val;
 
-		if (!strcmp(pair->key, SKIP_DATA_BYTES))
-			bytes_to_skip = atoi(pair->value);
+		if (strcmp(pair->key, SKIP_DATA_BYTES))
+			continue;
+
+		if (rte_kvargs_to_uint(pair->value, 0, INT_MAX, &val) < 0) {
+			PMD_INIT_LOG(ERR, "skip_data_bytes is not a valid number");
+			ret = -EINVAL;
+			goto exit;
+		}
+		bytes_to_skip = val;
 	}
 
 	/*128 bytes amounts to one cache line*/
-- 
2.53.0

