Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC8D606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dZxLKn5w
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C541F40E34;
	Sat,  5 Dec 2026 07:26:03 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id CA38D40DFD
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:25:59 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b602512f9aso489959a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451958;
 x=1797056758; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=dZxLKn5w4vfxYOs77lMrCVkuU/lnnXPWJR9HXJjHS2/RZ0Ci/tOCXwHeOTbIvix+6B
 o29gsbytQ7MFYp97KhO3LpNMAwK513xX3FbvVzXO4FBFxzKmYs08uCCqNQ7S3413X1Rc
 SCUAVUZ5evFVmdDuTyzhZ2zdHDdoi5NRyw8JgCJ6Wn91ooO1XG4lli5TIzhPZEMyX3Dn
 hXUG6OnoP/pC8qJUv6nRyV4rYtElRlb8eFqO5QQUAC7wUcdwtIggUdIO8PYbxWksGCOm
 HifSX8NmMq+DkjEnsA7H6Lb/fDDZ2WPQFIrUlhxgTniXDpf/jS05BvWQJRZKjO3S49SX
 ptcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451958; x=1797056758;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=0L2EC9nTL6bg4ON8UzzQJntJSNVn3U8clO0/uDgbA/bgtjNqnwYbk87WpRwkj4sa8R
 DmpuyiwW4C5ggoTDTub8PtEU0w38Kz2xOX8qVzON6T3ygH4cX3X3TInGS1i7YjwmBvqt
 QgUu5Vxky9inhwiMd3YP4cGaCs3g77F0ui4jmWOUSNQmVTc7wtZQsMlPfJhRh9taBE9n
 qKyCUIy6zRnLLdny7T8lOd3IPSr9jVAM+vvIVYiUlI08J4JGEnG0yDRPccxoUo31lw/L
 FPCIAXmQMlAFUeWJx7nnH3n82Mmnc0oWUWYqqgNSbwiAjayqvih6oMTeJO04vu+BtLHW
 akwA==
X-Gm-Message-State: AB4q+uGAZiH4KaO7zbd1VTYcyZs5tQaFeOpiJwxAdO6aK7gWrZwQAez4
 W0r86S/F2P3jCStXYvo5pHfn3UcEW7DRkgjILCYeqjEgapyZ2MzwRe8bjEO/WJIEa1dKljjnwy1
 PDgFh
X-Gm-Gg: AZFdTZfGhVv5pWZlbBaYlkyZM0+VBQMDb9ys3F+nr2nccvPQkYXSDf9faKNgZ/5vCls
 pP/R6Wr8/+m59ZNv0bkWjM1ba5ymQo8rWUS3ifqFgkdvdXVRMUzOJR7n+J04yrfKkBacNUg628Z
 QFckfG/x4/NG0JAl2sKeM3nTtBu0qrCb1onHc1XnM/xYZPtg9biTQVhdhCmhGldRzHrlZwhXQwI
 2r6yo+swGPAIN9TKR6CgnYmabMMF8abOElb2Cwkzzf/uqjwo8R7XdJQIK81Vekq8nEZ6fvqFyGk
 3m06/fgk1/FMTHkNafjErh1PTPR3xE0QFrPPNj+S65qrF32/1zt6PzJzRJDsK1RUKpsOrPJjHaZ
 E7j0Zaulit1GIqR7gB+siM3Q5dLoEETwoF41CoceqtgJ22q2FQ/BnGT2mvomX1u3iLXMTRVzU83
 FQh8YljGw9/3yvXO0xKtJjmOcYbfx1cP239KQvty0MVyMRT6ckq/PcALwgunUTcsHQqA3qQDwCQ
 gpH4P2SRMWGCpKm/fKbxEOG75bcdcAOay+jQcXvL8L0nBAxYZEznWoGHGsGn884FkQR/i9DeLvo
 8qn+boX+ot/USnfI5876XHNy7UklXMYBRawZ4Hi/IOHDxxDBD5wVDkwANm/C23V+gmvr
X-Received: by 2002:a17:90b:1c86:b0:3b0:934c:5e41 with SMTP id
 98e67ed59e1d1-3b5e06a2337mr1106707a91.29.1796451958325; 
 Fri, 04 Dec 2026 22:25:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.25.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:25:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v4 06/68] ml/cnxk: fix max queue pairs parsing into wrong width
Date: Fri,  4 Dec 2026 22:19:43 -0800
Message-ID: <20261205062551.19553-7-stephen@networkplumber.org>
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

parse_uint_arg() stores through a uint32_t pointer, but its only caller
passes &mvtvm_mldev->max_nb_qpairs, which is a uint16_t followed by
cache_model_data in the same structure. Parsing that argument writes
past the field.

Store a uint16_t and reject a value which does not fit one.

Fixes: 48c6081ab4b3 ("ml/cnxk: enable creation of MVTVM virtual device")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/ml/cnxk/mvtvm_ml_dev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ml/cnxk/mvtvm_ml_dev.c b/drivers/ml/cnxk/mvtvm_ml_dev.c
index 74959a12fc..52394e0999 100644
--- a/drivers/ml/cnxk/mvtvm_ml_dev.c
+++ b/drivers/ml/cnxk/mvtvm_ml_dev.c
@@ -42,10 +42,10 @@ parse_uint_arg(const char *key __rte_unused, const char *value, void *extra_args
 	errno = 0;
 
 	i = strtol(value, &end, 10);
-	if (*end != 0 || errno != 0 || i < 0)
+	if (*end != 0 || errno != 0 || i < 0 || i > UINT16_MAX)
 		return -EINVAL;
 
-	*((uint32_t *)extra_args) = i;
+	*((uint16_t *)extra_args) = i;
 
 	return 0;
 }
-- 
2.53.0

