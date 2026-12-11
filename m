Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89B9606A327
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LWzEuNdj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D4FA642F55;
	Fri, 11 Dec 2026 19:49:18 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id B9B2042EFF
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:08 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so546703b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014947;
 x=1797619747; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=LWzEuNdj9e6xPCQhkKSnmZcSIX/h3p3n3GE6M1AczYONuqI6KjEl3B8j5aRqZhFwOA
 Mt2ULMGq45jVFEDsj67NZej3PhjrmlhpFq7Yy1Tqxbdq28PRQt9lmHgyeE/MZaNgJ8EG
 MQWBO/L4Mwo76szjOpTv5dNAlx8/hDVi5LjyDrwNq2L4g84wgJWqYoOkF5jo0GFCyy3D
 mUAIB4vdUd6l/QFQCd/xv+89roPMsThZT9adKRTf3pa9435rVKH4028R/ncAR+NBbUkR
 qitFKXEZ7dfAPBCbxMs7L2k8PpazWP5s951sT5NcZXbTxMhHCYS8lGMPCqs2iN2jYvmg
 LtVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014947; x=1797619747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MzodxqHOJk/5OQn5ppVhdyUkq/OUmmGwkfCdWriP+Us=;
 b=Tvg8NfacVzi9I9Owqnt8KI2vyYnDp3G0Y30YH46Ejhy+MVofurrK0P0zKC0GP/xxxa
 dMGZG4DKwpAzUYh0gkoKoJLxMhiRwu7EhdJzGKnuG9WrKNeKM7iJdiB8kamT5qDG4msN
 TjSfHeZEjAA/tKiPGBdseTwcagicvaJV5rdOeLWEPyx6lVnTe5CP6xmLoG7/LETaxiqY
 SEdpQgOFxlxJOO2I524FikcxthynlY274oJiqdvJwA1K/XS7bOKrOY66K5YQR3Qm1xit
 Q0Sit8ZWh8+eDC18CwOQkQ1MxYTny0P1DkarxNtGucoucS61qbQnUUFsWk0TEFdEhL/l
 /fxw==
X-Gm-Message-State: AB4q+uHpvFIibYaLmirr0c+P7aRZBXO+OtS8o2yX6jcBVRASE+2bEdCn
 B7TjRQF2Jtdbc70nC9dD2Sm6OeX5bKslkVv9xi9SzYPbPvHLGUWinmNEngjx7yzHmJQhfcqLnyV
 LHLdToSE=
X-Gm-Gg: AZFdTZfZibG1p40qcYbHKidLJQhRlWJo3NcoXso7AQ6+LEhnan337Emx6iWNi2ZISF0
 4ggBn6oE01dpbhZTcE3JjTXvBCoNCGv0k+eKgVj451pAuv8SFdKdGm5YK4fUzMxLpto0iIEjI3l
 iS6Ph48aBn7RCm/iIxUZepp5edUBLy87r9hyHn1mYvulv6CPLdXbBNGlcDw+U8yVg9E5zsSFUa8
 Elp0McT4/ogL4rmghGoGFMbIPmceNQgxtwoYHjECsSCrzdQC14C/4dUQepXNCfffU3QCxekPodT
 oVG6SQiY5V+tT8Dmv13ouMT+CDwI+rjgyAryVDQ2f0HaFyqpVqVFdK1MNrKM575ChtMc9g+e5Yd
 8OmfZGNUYva7CYGevBBGiWdp0RddwwxtAwQcEUi8lE3TT8C7r37ySNNydLtGTmP0/lyppndW+1q
 7t96nLb+yunGhtAEJFsdhtvGh0pS2zs0rIOnorI5NPOkGIwvrTUH3v1pVt6wHNUTH4SXKLnHI9Y
 9EfZvyjG/3MxES9jfW9cUSpwk0HFGMJ5T8Cj/q8xIQkTjBs/eKTpHRhCIZ/vKc9CjYNGU8Zm76X
 a+/rNengaTW2hsrPS+j0XQpMFSwYfnQHUsJ8Lm2dQBTXIJnb/YdfH5hGZFh+uLrMnP/xz27j5JC
 G3e5En8LRLcq+7w==
X-Received: by 2002:a17:90a:fc43:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b8ba81e2c7mr2536220a91.34.1797014947180; 
 Fri, 11 Dec 2026 10:49:07 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:06 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jerin Jacob <jerinj@marvell.com>, Maciej Czekaj <mczekaj@marvell.com>
Subject: [PATCH v7 43/69] net/thunderx: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:58 -0800
Message-ID: <20261211184829.1063545-44-stephen@networkplumber.org>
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

