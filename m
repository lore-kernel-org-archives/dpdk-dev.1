Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3332606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sL09Jaxs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6B635427E6;
	Sat,  5 Dec 2026 21:53:12 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 42A00427E1
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:10 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso1352174a91.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503989;
 x=1797108789; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=sL09JaxsnmE9Bh/nqE4BqoFlOAzvMgdPGWEG0QRfeYcF9xRRq90u539AA3E/sGkc3I
 6JZLuan8QpkjGDpKYeEXgA8SaZjp/uM5/QGLXkAOlz/vtL+sViqLJMKjOnFzidGh3jp/
 RGjgI8ywyH/ax9ZYE45SXTsWSDqrQg9X1GFkJuMMbHDdeb+iufzH98j6G6sIwEdzhkjY
 XDf8drCXXFOV1abeEXK7OAAicpI5ptvfYyZIruH6ttaTT/qEhcHJGa/xu/NG1hxe0eYm
 2DWDtJ1sbxA8qJCBbYv59RhQ2eeGeiZlNSWQf2AqGzpelrxVgo/xYUrQpR/oY2/mZ4tt
 Vlww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503989; x=1797108789;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=pEeqGZDj42vyOkacnH8Fw5uoI3cjYikEpbqlFavSRh6d7qgk/UvAWEGhzw1oIgNg55
 cFIe7B6X45cNngOx9dbItnPDUK0XM1KwNmNRqrOzttCP5jJoZzoYEcjfh1rmmOzc6apP
 EOdwzlkhjfemKtCVsZPZth2iTfPTfTFfe+tlUSL3opyxCeWGKdt3IlLMb04qNwh19Bpn
 enBZUMFExvpvUkwoCRLnzEF8L5BupxMYnH2C8GDSEJPkj+Oie7hiObTF2pvl/144AlEn
 yUGyH3jhBVhQa5OEOE0CnNNln72va/zeCdjawECnpFRMUVK7IRj53sJkpuH3ktd0RD6S
 cOCg==
X-Gm-Message-State: AB4q+uEbso1j9zrqR/S6pxvnDXuajCMnYjZKucHkGOmH1bWPV4SmoGuq
 n2XcKR9Zu5Z9Ovi6n+v+t0KyekQHxDS/LJbURw63QLKXZSdrUyM1lXeBNpXbcvcbH5gESRn5KJu
 ZuKUz5WM=
X-Gm-Gg: AZFdTZeZIWi4ivzc/qJH/epT0qjhlTXvghkorRgSKdorNEs//MPPP7AOtTHElVTRbdC
 TXH7q0KuxlYTvbfYLtQUJ0kTwGxkNUGBu9kklQUAYGCF8dndXtp5a5U+6UaA2iOuY8McNUvjkX2
 7vA2k+XySlEzc//sx0qbBDpHLf5mIurKbcLM9DA1YamTwL4PmrkE2wRQxwZmZ4br5kmOwPblGeh
 LwhDTuCOeNrpDmqKbJo4JZZKgCVEEMOPaNcMgjcg62GFCwUbLADEClCWFYZJz5WL80KqRcm8DVO
 s3dCJoAuDhQwtDx3myf3WZ6I4/6d7aYmjylOR2/mjyim6nvqYSFacVJZO1/SXFS4qxsXPrp7185
 Xjbok5sl7YCxO9kB7sDcMZljLhFOFPi3CjrsLdNRu/wrY8onPJgHF/hfjDu+zWIfwJiJcS2996Z
 neqCkOqIgxJQWWkUs5BZpj4rc4W738srqtSI2ZLTjZeVAF0YyGErZP6PWACq/i/PkSkPI283+wK
 0eWb8HrFbnulzDCFI0WNQ3ufYcM0IkMErVsT9sQGYLdlg5N92XvSDOu3P8lU4XL/c3XzAZOTtAX
 f0XU/jWBVkyl6MwGRp7coSv5ymXgaUurweX9ZQZMpOb9IsD7SRvkE7qMKuuRPtrF5ksrV9IoXdx
 OkB96RnEr8x0CHw==
X-Received: by 2002:a17:90b:270c:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3b5e06a2568mr5991635a91.49.1796503988740; 
 Sat, 05 Dec 2026 12:53:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH v5 38/68] net/octeontx: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:09 -0800
Message-ID: <20261205205221.1131118-39-stephen@networkplumber.org>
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

parse_integer_arg() uses atoi(), which cannot report an error, so a
malformed value such as "abc" becomes zero and the range check never
fires.

It did nothing else beyond a range checked store, so drop it and use
rte_kvargs_handle_u8(), which both validates the value and matches the
width of the field.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeontx/octeontx_ethdev.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/drivers/net/octeontx/octeontx_ethdev.c b/drivers/net/octeontx/octeontx_ethdev.c
index 17c40f5708..c36be6e2d8 100644
--- a/drivers/net/octeontx/octeontx_ethdev.c
+++ b/drivers/net/octeontx/octeontx_ethdev.c
@@ -65,25 +65,6 @@ RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_mbox, mbox, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_driver, driver, NOTICE);
 
-/* Parse integer from integer argument */
-static int
-parse_integer_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	uint8_t *u8 = extra_args;
-	int i;
-
-	i = atoi(value);
-	if (i < 0 || i > UINT8_MAX) {
-		octeontx_log_err("argument has to be positive and fit in a byte.");
-		return -1;
-	}
-
-	*u8 = (uint8_t)i;
-
-	return 0;
-}
-
 static int
 octeontx_parse_vdev_init_params(struct octeontx_vdev_init_params *params,
 				struct rte_vdev_device *dev)
@@ -109,7 +90,7 @@ octeontx_parse_vdev_init_params(struct octeontx_vdev_init_params *params,
 
 		ret = rte_kvargs_process(kvlist,
 					OCTEONTX_VDEV_NR_PORT_ARG,
-					&parse_integer_arg,
+					rte_kvargs_handle_u8,
 					&params->nr_port);
 		if (ret < 0)
 			goto free_kvlist;
-- 
2.53.0

