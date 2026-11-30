Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF50606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ymbbdfv0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 25EE940E19;
	Mon, 30 Nov 2026 22:52:43 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 2C09740A73
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:26 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso5778284b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075544;
 x=1796680344; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kXXEWprZ/pkJC3BbrFxUVfD4SPYZATNiB/BhlcjhzSs=;
 b=Ymbbdfv05iNQ92k/tkQgJOFS6h+u8E/HzX4XkEBQtKxpdeOKD3DrQpc03vEPJj106o
 i/VaDJNqGkJW0bzgp0AdkdT4DiEXrYoGJyM9q9lIgMKZcvgedC19YOtHkAFMODmmdylX
 IquaS8u0GhCtPnyYshQY2XnAd6BB9kZddQBT9tFPtulvUwCA/BhKFfoGPoC/gwaTiVLA
 sENMrgA6ewU8Nc8jESkotIg7BylGWqY4PZ+BZi14TR0ts7mbPXhRtHibZLOTrX+Mtzi2
 p3dul4BWS12un2JllKm5kVRAaaG3bt2rvKumC2xxEWkYhvUMI9XYrbq51gwmFIFMHoS9
 lBoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075544; x=1796680344;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kXXEWprZ/pkJC3BbrFxUVfD4SPYZATNiB/BhlcjhzSs=;
 b=x7MN9Z4BLIqk32JkpyDxFyl1N9wIy70OR1w3//kM+OMJYVwII66TJBNdUrqC/UGt3c
 ahhRjIabE4o1CjIhM9sDw1PHway6FYRLg/Zw3dxkqKYU0UHKUVkZesbu19kS/iDv0MuC
 MXqr0rVtrtJdkOrMnfpcIOV4DG7rzwgwbqX5VhkCMJFgeouS/ve1+nki9XlxwZ0pLy9Q
 upIlQQGtgK0AQxsXGY+1g5trUNW53ktlcjITHOGqf+/orharGW79L9YGd64F9umTJZ7X
 r/VKVKOb+I9ptINCsJVOwDOy0SILT+TBnRvHu80cTvJ3uNZUgCeBmQDixQ/OPNz14cbO
 igpA==
X-Gm-Message-State: APuU4Z9jp6BvDr1iZUplYUhuMkOWoy9JNWtNhqbVqHlcIrkRvvO8e7jt
 LrCEzpc5HLgcUAThIZ3y3ASgJNYWx6bxZj7fWOxbUzWPMhJMgluJz4yc2vDNpXbG6PQjUwK7hhf
 Ty1s95W0=
X-Gm-Gg: AZFdTZfsa1rktLAtIhgjGIL6PZW6m6Wsxdq63HYY1X1idtgRmxEdAJzePZEx5lR4B9x
 2uoRh5v8sRDPns8a4fWBZjaBvUs3laOWQ83hat0lWQ+8U1AxyodFc9tsDWZxb7HtGLLAo62XtIi
 7IPUNNSMRpci4OiX05Xc8pEsG87FDpuyHL1t0dRFiIiat7VdIafv/alGo7wRmCluul9u+shwQQN
 Da5sic8L9ozsxZCgS02gatb+8s1i7EIavEtM0jxOUNnm7lvVqSiyEn88FkuikJpQLu5w7gZmMLV
 gxjPUYYp7qjz5CtQN6XEK4b1jTBnVI9+BJJ+BCUdAAxv82OYRUCMFpVIIXoGEWy+9umjxumPy+8
 4OT3Og1VXmY/f2IbqMHonwgpf3ry5wPLbuMVZub3KdKCW2hCybx3/AzyAQThEeMui3opv1l+FPa
 vFpyNDC91gZHX0JZkYCcOfndRyqhyt/Z9XXd1XQf+z0vtLdx+or74VCayYD53bBAqu7Y47UxBlm
 wx5v2onAlJcqyj2xuPbYswlNdxhV6GCD6eoFxXataFV26g8bdLqFouEYtTyRUPcHJfbSaAqdmqm
 xvonCzbLhghKhAO6FhPNegFbB75lj6xPB02vqvJIw1llPg7SXNsLStOlpkY+qZTNXbto
X-Received: by 2002:a05:6a00:1ac8:b0:89f:3f60:cd81 with SMTP id
 d2e1a72fcca58-8c87d32c485mr34737827b3a.51.1796075544668; 
 Mon, 30 Nov 2026 13:52:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v2 29/38] raw/ifpga: disable unreachable code check for base
 code
Date: Mon, 30 Nov 2026 13:49:35 -0800
Message-ID: <20261130215203.886245-30-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is unreachable code in the base/ files imported from the
vendor. Add the flag next to the -Wno-comma already disabled for
that code, so the driver's own sources are still checked.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 drivers/raw/ifpga/base/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/raw/ifpga/base/meson.build b/drivers/raw/ifpga/base/meson.build
index 225bde052b..ad344674a1 100644
--- a/drivers/raw/ifpga/base/meson.build
+++ b/drivers/raw/ifpga/base/meson.build
@@ -25,3 +25,4 @@ base_sources = files(
         'opae_eth_group.c',
 )
 base_cflags += no_comma_cflag
+base_cflags += no_unreachable_cflag
-- 
2.53.0

