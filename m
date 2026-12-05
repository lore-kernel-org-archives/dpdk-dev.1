Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA2F606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WZDY0RFV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EE0EB427A4;
	Sat,  5 Dec 2026 07:26:35 +0100 (CET)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 52193427A8
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:29 +0100 (CET)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f041f88577so10925525ad.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451988;
 x=1797056788; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=WZDY0RFV2oGAYmA411uXJc8gr8Pwwa62w2ohKteyqi2RJgggk+QAKHBLPpLhAERSbT
 HClWe8S4EN/XTlxM1XXtEaLG9Qz74sjq2cQU8rywj6gkmVb6KmPugE206rA4Brra34Hg
 OvorLM07AH0fjiesWv6EbN3G62vFQic+XM2XyPKoLdqfhTfXK6piQA6K+ksM1oj5oll0
 KEooW/j11atVfM+mhOZw5IvzU2Xwoa0CopPATptJASuZCgf6nkrjQ0cF+dayRu3H3G2z
 B6WhczlRfDLI1z+gB+Rd7Q4kah/756XcPpeXUArlsMaQPSkYDtVzauUJNmZJ+PN9eUX1
 bQ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451988; x=1797056788;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=VFtLTJrsuhhRL7xILp3O7jEfb0TfYcLe8JdGe38la/lMeo9jIfJ3ZlKWFoDWjPugyO
 KHkjBe64yGzgIaJhvABm3ntGBA3ErxB73GA5dryGeOcdtduITTGq0Rov56lTcxYBkDlG
 5G+uNA61xG05orXznsOcbRaPIY8Pk4Wcy17XPxdBusnLz4yxExcPpS43SlZMesRApWF6
 Nm9RRZkF+In5DSUeJ8cqW06hVVaEWnPbPz56gyNFpr36iyx6EXIsAH2e/6N/j23zKWGk
 awC7klngczxLSnnCdjb9inqn8QhlAHO02wKTpXWpLO0cdwkanFT6uhdwJnoaFJK2boO0
 3zNQ==
X-Gm-Message-State: AB4q+uFhuUPsZAzrLtfYQNLriMVMHi/V6C8JDRf59XjlvAKDn5ydHxVY
 QF7HECG4JtfJqLvLMM+vozlARSXPPymBQs+Z0PPgWq0bwxVL/IYcSFzT0kFfTKhqUyqkR9qoEXB
 2fEunteo=
X-Gm-Gg: AZFdTZfm3dIFFcIgerk+XplIy5mTkCSy3A9dx9ygGojZL6SM6a69Z8bsJ/ERSKBCE+P
 KW4oG2XCgrk22+qNxIvrVNSNuEO6a2yDnV7VO5J7Gik0NJjQIGQT3E5kf3vXdR6jVBu8lP3fXWB
 mWQl4UXF+A55ARgZdUCK1iMrg6t6Pe7PlTFBYLLZJ2L5s2YelbTQ5dAAo8VqQccr3u35VyPL61w
 TZE0olHTJWRPySdriFiKwpVyhVo0VyQmowwetVnY03Vtkrdd/GL1Grter8exW3ze9DpTxJIr/2U
 BiK1H+TAHCL2KI8eoWhBtq3RDowVh7CjnQEBNLVHm+I7wZ79C2UhJPZZVvSQ0R+O+DLJivtOLV3
 PUtMxstqZ5FBb7Edt0Uo8HCOL+g6bUi/zGdVSImxUsStXd55l2Rc0vvA+WTx0TjXSg8rICZkt0a
 LTWmRnEgmqe44sTyW8JloQ8d8DOQdpxZhaIAz1lwxbYCxjb9LaVSTz+dRuWl3evMLhgHQEA/Yr3
 /r+7Bx9AbsAyvVM6k/hd25Ueovd+AoMNAaqWIyzfDQ92t0t8qcEjGFfbIIU9DZYrIYm0vrCKsrw
 x0BbTn/oMWtzDrYjg6ArBBEopX4uadMD+Qi5CGm3skHj7M1lXrzZG3vDFKpO0QbogC1Y
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id
 98e67ed59e1d1-3b5e0692ca5mr3408064a91.11.1796451987788; 
 Fri, 04 Dec 2026 22:26:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:27 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jerin Jacob <jerinj@marvell.com>, Maciej Czekaj <mczekaj@marvell.com>
Subject: [PATCH v4 42/68] net/thunderx: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:19 -0800
Message-ID: <20261205062551.19553-43-stephen@networkplumber.org>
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

