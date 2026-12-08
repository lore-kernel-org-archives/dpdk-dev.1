Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149D8606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SXLuezce
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 12D2142E9F;
	Wed,  9 Dec 2026 00:04:58 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 0C85942E9A
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:56 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f07a960666so1446545ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771094;
 x=1797375894; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OKxUEVbJ7Erz74hDFkw6tzizrTyFFayeauUoWajPxqo=;
 b=SXLuezceBoT8AI5cZhYiachQ6qUD5ZbSiF2SI8V3sXWQyIWJPgF5bcCwlJ4Bh+8wHC
 TXm/zWlCOFo0Km47VQjCzr7A5PbzA8oTSlrmpidwReekyKKYIfXgUGe4awucWdEgxvev
 WU9iHrEEiDDaNGuGRM4Qho9Kc1cGnFxGNNa6lXtZ6iRGNxQ8P+F03u89mRv5Aa1Yci6d
 Ki83pPTkCeNv+kVRrocIgvMUIzGlpXcDCSOI1J36TRv4J3CjhDSIemSMkpDIqRtQfqGv
 bLMdsLz/wVrOEcD81RKcD0SCVgA2bn4W4Z40qL0wxV1GTH682I4Yd9Hj100FFGejWv0X
 J5uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771094; x=1797375894;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OKxUEVbJ7Erz74hDFkw6tzizrTyFFayeauUoWajPxqo=;
 b=GcI8UQU3OA43c1VK+JqEBHkR0QaVOpb6n9twUKybYxHz9tyAvW6Nb/UovQA0FvGgXr
 zRv56NOwYfp2PJAHntWdFEdI5WC0YhPajWYMNlABXHbxPnCZ4vWMR/5l2fCxeptAZlVi
 bXBVwowNiFwQDPWe+abMbQN5MW3wbVVAv7kCsIwqGn5bFC2aOQ42owdmPiQPM9omV/ad
 nNm0ECsop0ff+cIDE1P3Cmj5lBoeVECmLHBYIOS2fHs++2yTm6mZUF75tF89B51tWDLA
 /0vjH3HHDYpM5+MCkZWFQwm+p9TdZm0Tg1qTGBNY4Zg8c36V8jgJsaVoeK3lYeTN//lm
 X4hg==
X-Gm-Message-State: AB4q+uEUthGwt1N1UTvNP9q3XRN+l9PSURYTDJsVEbCU4jrIXl8jv6RZ
 oQ+1o1DaLIlq4S/+22e7sokLHSUlsiNw/t13eHdXKeweit8LWr0zoJD/F0w3NxxsBqZmlDJp7EC
 LK7/zf10=
X-Gm-Gg: AZFdTZcuhPJdwcwKIlqpG/CzteI1yMVY36KwceV7zVdBmL2uCFvH5qkYB0AMPE3Rfbj
 oQD2FH9fk0fzhzzITD4QHHzT8s05shN3JURBQnZj4Ft5KTexjGrAMsxXrRi8gAWyXCmXpUzhV1K
 oOti0a+q7n3jKcSMDw+Ay5pVfBEbCHSrZMd6uTPlYKIfVfkVkG4GeESbwS0u6tb3V2yTy2AJedQ
 4kDLkgEEjgLU53iYDMbGGk1QiEWc3bhaZ3ZWDYiCVjd+Uq6JLegd+L4Xa5I8PEULm2LoTpU6wpj
 AdSphO3gz5bPzQ+76MvgpkWmOaRK60cLeew0qJJk/Poo6LHMwYKCm4GIaWHSr2i1dAt7dwzWpdv
 66EwTW08clj7OpZhShfNT+ttwFcP3GE3CvQB0bj+LtLV2GZl06H0CBEB46v24hdj0HB09qUbHo0
 cShaK8c6h9mgIIGUibemauoUHS4AA2vpeQCWfr3SDN71iY8QB6liAT50lvRk8QJfAJ+wTHCZ820
 z5nOr+pco7KVZe6HtAWhyxavOGPLTiTomGtFNF25gWWH6969YVez5u8qImFU5sqV07B74T7k1ys
 spltixjP3z/DlKaPwyMdWxL9vzwBvyAIsjGGPYPolZDUBR5NWeqn6VsQc49rnhGYaYIt
X-Received: by 2002:a17:902:db0e:b0:2ef:e1a8:ef1f with SMTP id
 d9443c01a7336-2f42c34fc8emr8840735ad.5.1796771094563; 
 Tue, 08 Dec 2026 15:04:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Xingui Yang <yangxingui@huawei.com>
Subject: [PATCH v6 45/68] net/hns3: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:29 -0800
Message-ID: <20261208230338.1352062-46-stephen@networkplumber.org>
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

hns3_parse_mbx_time_limit() checks neither errno nor the end pointer, so
a malformed value such as "abc" is taken as zero and then silently
ignored by the range test that follows.

The range test is now part of the conversion, which keeps the existing
behaviour of leaving the default in place when the value is out of
range.

The device capability mask parser is converted separately, later in this
series, since it needs the hexadecimal handler rather than a decimal one.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/net/hns3/hns3_common.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/hns3/hns3_common.c b/drivers/net/hns3/hns3_common.c
index 4ce7a2c722..dd761fcef6 100644
--- a/drivers/net/hns3/hns3_common.c
+++ b/drivers/net/hns3/hns3_common.c
@@ -231,14 +231,13 @@ hns3_parse_mbx_time_limit(const char *key, const char *value, void *extra_args)
 	if (value == NULL || extra_args == NULL)
 		return 0;
 
-	val = strtoul(value, NULL, HNS3_CONVERT_TO_DECIMAL);
-
 	/*
 	 * 500ms is empirical value in process of mailbox communication. If
 	 * the delay value is set to one lower than the empirical value, mailbox
 	 * communication may fail.
 	 */
-	if (val > HNS3_MBX_DEF_TIME_LIMIT_MS && val <= UINT16_MAX)
+	if (rte_kvargs_to_uint(value, HNS3_MBX_DEF_TIME_LIMIT_MS + 1,
+			       UINT16_MAX, &val) == 0)
 		*(uint16_t *)extra_args = val;
 
 	return 0;
-- 
2.53.0

