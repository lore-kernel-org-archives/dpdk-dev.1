Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEF8606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WXeB11wY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9317B427AE;
	Wed,  9 Dec 2026 00:04:02 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 36C7742793
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:01 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso2493665ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771040;
 x=1797375840; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=WXeB11wYA0vtTmoBhBpvwKPF4OlfJXC6hiZYEtis2KUMMuNKPetQLZTCldpCEAPloR
 M6w7lw31DhICfIdaT4u+88qyvww3SGVDUHJdIWn2gBuAg3iOv+tLXSh69eGKx4t9QaMs
 RcbmhL9nUWnFtbQH+lBWU62AxrnEEDzkUOtTJUsjSgUJknAalp9Q3LaEvAMsP2lI25p8
 arUIYoMYaaXf+v8HGm5tq0JfNe5Y3xEnUy2o3mfNxg0I0B5+O4mFaTBYaoord12uMdkC
 rkLqNC5jCQSvZPbats+IxlYTzjudYTEsVVC8v0POVIqHDRpOID/dlhVk33xNB+81zeDP
 hRiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771040; x=1797375840;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=M2kz/0X96erb/y6anzfQzNexZHnIJp4v20K9JekF3r+go/6TyDIQfk9Mm2NvR0oIqb
 OsUw2hgtDXlglG0RqVdmwHlqml2SstAEmAbnwgmakvfW80jfFhIFjqC4WKkCuxXf0PuD
 w68UqmqWHFzEoJVmoQCbAfwhJJZdpP0Sn1ugcCxIFaBgMBLhOZYgNkVqmw7i5wSXCfU5
 738BVZ5nizZTIpCWVl4td86H+UU0ZwTc5WB1F9E79tuGF8ydnUmzMyLi9HYvpQxUN0ls
 0drqYjlrJXEuYZrY59q8By4QlmdJtn28qpU1iK5zDry1zUGFE+jH6tviNB5ZpWrWwPo5
 LohQ==
X-Gm-Message-State: AB4q+uG3Os9yOxF8cnOND8L+N0L68/wkm+4pNTLC8Bj7q6q6jD2p700s
 jndL8001pi5L37Aa/RC89t0XyZdPs0TFnXLgzBHaEFQD0zP874vN/1TqWwrMA4ivwqzquSp40Ox
 t3dkxRtY=
X-Gm-Gg: AZFdTZd+OsK8ggdcbtwyKG5/QNC2CsGOJwTv+mtkYNVQ2MI9irOojAcPZ0H4rzy/Fiq
 yb1NLPVWYBimpmUqMxCnEe9NUILgD0p1wSSZw/udBm+gWCtfA5Z15RNJvqsKWP8lBtUhh1Eezy+
 0P0Xe9UAr9d/AJAMkp2285zbRr8uLCREmk2nA4zvou7cY71j/0QwQt1zVpZHg3JDtuIA9vVkJ25
 IzEPbjQ4ynIoS59lZGLJTJYS7TFDtb3PBNzj8eXjw4RoXByvbFSyY43O0kUOWPNptHDbGHlAlaJ
 XrBC/2pdEDlTCNyAua8lgun3zK9vxpATevKiFtf72VnGaiz4zA23bvtEWouHdTLDqdMEhqx9oMD
 DfYs+W15BIIHadi6bLls5Oa8kxnOWvIdd4DFE+8xzOpwV+4Zjt5ywk8RKsoCatkcSMVePG8SWO3
 4zk2qJ/fV38vEPlZyA5ahNww4jF97NXMEThC5qmPjZeq0OyjmiOA1JhN3M2CHL/O1ID9QG0q3ZE
 q+yKTFS44DwSH/+kZmskwgHqDJw4COmZN0gZ3MUiIjWbKQOW6SC5BX4xFIgEy6xa6GwnGCB7Iuf
 9U7XOLE9jQcK6D9bwQWPFMN8/iyPghKaoBmuAuKjVbwJwNt/mR1hfQLzscE90d/Ts4uApM0W8Gs
 Xq/cVp8PdeJ7uwg==
X-Received: by 2002:a17:903:3250:b0:2f0:e431:92d6 with SMTP id
 d9443c01a7336-2f3fe850b6fmr30813385ad.38.1796771039676; 
 Tue, 08 Dec 2026 15:03:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:03:58 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v6 06/68] ml/cnxk: fix max queue pairs parsing into wrong width
Date: Tue,  8 Dec 2026 15:01:50 -0800
Message-ID: <20261208230338.1352062-7-stephen@networkplumber.org>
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

