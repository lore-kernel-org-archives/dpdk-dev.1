Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D00606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qI9F44BV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 19CF542E12;
	Fri, 11 Dec 2026 19:48:45 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 6E23442DD3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:39 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso641636a91.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014918;
 x=1797619718; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=qI9F44BVdnN90MQHsqdiKU6kWiSpYH8CorA/KvCjma8zEUbu9klit2X9pKzxkfdKg1
 zfCLuzWb1i2pDxsQlgIM2KTrTvtkG7D54Zsa0dqL152jYRYqCBAduhboiaXssR1QXeoO
 uCf3ceb8eTCU8O5jrZqAD+m2MaCmZ320vw1ioSn4KoO/k5jaKteky+5K3cGPAigBOXHt
 jFNS8EkqHOSkAGCFHiFjzjaB7kHxHi8wf53BkLfZD9DfvwkIClALNtNHwFw/7WmOYJ5l
 lAqGOFSIQPvZ3DuuwsvQMpoFIB3UURc53ZRW/+8IDqPndzTZsKqfR0TxO1k62YqUGsrq
 zq9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014918; x=1797619718;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=HpTrZFzr+YXiq0UoEDD88PNQEL66lwasU9o8PbHn7TTf6nfxVHuN0jJYSs23xLs0X6
 PbgHAOhr2bN7A5YMh8u6bef9RyrSjnWEYzTYpt6QP/vTz10SUnG0Yc8+/zSR+IZ8xJPp
 XWJQFuo93IlexfYQWMl+yDxmiLJTCgFm08cbH6BgQT2Q59Cau202CC1rz5dtS9VYO7/e
 KwcKdSla8InY/tYP0CB36E4X1KOfJfTLzAhaOVos4ffIVvMFU6EtwBzo9R2moI/9eaCn
 2NJj7N7QvlDfAmFKN/P/ZQzvwcI+VGcmJA1efZgknNaaFwkL5IIgKbWIKZmvwAjI4J64
 Dpeg==
X-Gm-Message-State: AB4q+uFxnP6g5SWCSD9wRtq9V/G6Xvq0wLupdYSoHgc08ydyTJM9dlfd
 sRga6XYyvMAkv/czmtUSJxjC7x8at27zj7yng3HGeRE6AIRR50wZshMtnFPysjCz6tIq83zuIuc
 YUMrRwGU=
X-Gm-Gg: AZFdTZeoNUbLTRjKlQip7bP5VB+wJPCU47bnvyFZFSaCnS7Q1XF8Mm5xkqK1gK15RlD
 nKj5S1muk8LZ4lquW5i7A3tPdNw3y4RtHImaUby2EUpDizHkDkJNaPULa93f5brZCj4SccQWYb3
 /IHBF8jYeKoY+PjAOGcBoURWArwCBPWj4uWunPfh7OV+2/zByUwCLketvip+dCX8qDh1VTpfv3K
 dBXB7rL8Hnr+sHPrUPIkPlAdKbhWpbpVVwxjoWofSEIz+Yf5rViQ5XCAlImRr2hNrj7zaozyH+L
 YEjsKpdqv+h98mcU2e87Oialw9HB3r8npDJzdvdUxyzJv9spmMDAeYM1/+73mDzk1h5qZaYDIZx
 bhxa4VYtomLL3yAYzpR1VM83R/0j5o3z3Mb4td/XWB/3W0zTW3pnj+T9n6wv2Mj/rpq/CEutHf8
 IkPzLv7GXIEutYq1KGJWxp0m40t969ZAkLGUYhFhb5sxQeR4CPLtww0Jfa+safq6wzfYjoV6dqx
 6BDLkaXH9zqt/b1Zm6I1CLKautZUa7TbFvVgMv3GecbVEnSeHdqQ52u42OVR5fsP4LFevmg/PyS
 DjdxlUapxMVef6Q5vm18PESWjfvNjVL1iQZAhzbT4ixr2FDLJ9ejs9MnQwp5B8oS9p9HPCL1BsJ
 2WpSDXRrBD1EMZA==
X-Received: by 2002:a17:90b:4a91:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b8ba8b49d0mr2876194a91.64.1797014917928; 
 Fri, 11 Dec 2026 10:48:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:37 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v7 06/69] ml/cnxk: fix max queue pairs parsing into wrong width
Date: Fri, 11 Dec 2026 10:45:21 -0800
Message-ID: <20261211184829.1063545-7-stephen@networkplumber.org>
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

