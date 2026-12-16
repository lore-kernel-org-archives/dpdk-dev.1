Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DB0606A324
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 02:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFLL7UzT
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E0C1C40259;
	Wed, 16 Dec 2026 03:48:22 +0100 (CET)
Received: from mail-pj2-x02.google.com (mail-pj2-x02.google.com
 [IPv6:2607:f8b0:4864:39::2])
 by mails.dpdk.org (Postfix) with ESMTPS id 18F2040256
 for <dev@dpdk.org>; Wed, 16 Dec 2026 03:48:21 +0100 (CET)
Received: by mail-pj2-x02.google.com with SMTP id
 d9443c01a7336-2f1900fdf04so6512055ad.0
 for <dev@dpdk.org>; Tue, 15 Dec 2026 18:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797389299; x=1797994099; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QE+tXU1p40Ju1rn+pCytSAhavSJM04n8+2vQAjwJccs=;
 b=qFLL7UzTJm/HUh0UByARnxdLS71dN4xl2DRHFixzBMtoi4FvBPp7M6aMUNBtoT7mN2
 XdvkrcuRVQPAFhZ5h4xIh+kme94x6uYZ6Up8SUbIwYsFWWO5cX02FWMhsfndMHkYoBqY
 w+6ayAwQarIvcP3kHsaCam6M5mvjgkqPaUGmNqikk51gHiXoqnH8ZGWx0+XeQJH7ah3v
 Vn7qxinBAAfzhN7g2opAtZI60g4gToN1PYo2xfxa15Bflfyuuv6Mmy7XJHFNevg9P7xK
 d/eSMPPJ2W9UQBamL4ingBsUCGHeIz4hHXQsHk4ImtZcCwgWkK5nPuK7nlxZ4tdcvnSe
 QGpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389299; x=1797994099;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QE+tXU1p40Ju1rn+pCytSAhavSJM04n8+2vQAjwJccs=;
 b=DIdEtT4N+U1/ha+S1Lx6RZMS2/wVfW+EXQVASk9YtdJAX/HzXJ15I524A8MSCXWweA
 hO0i8Z4uGETcKjs0yYs6FxyEKCun6rLH+/vTe7coDN21EqsoxSsF1n9ANlKi7T9suU3z
 zqnaXh+l4lM28ASe/dqm3kKjsulaEnnWumV/5EhftiUJcLJTO/DUc1B6kEAI8T8qW6yp
 ItuhS4yA5E+UAxooZP79c7bfu2w4xbvwjatjue+/2zoVmNgjE63Nc7DrpL5VrPEVcs8t
 ZldOBEvszIWd/eUWNTmBfZpSWKYwxkA6jgLlHQa9pdUoLZ+lLYFiGwpt+Egc4NZkT8xA
 +PWQ==
X-Gm-Message-State: AB4q+uEO1Dc7qsHaCxEv/SVRVwRCaRia8mA7xfw0kve/q+larJXBhusS
 aUwyuv2mLy0lsLZZFISuPzVUPaIzfI3/iJrIPZ72/+qqO5L/H/i6EqXTYYbDE5l1GDA=
X-Gm-Gg: AZFdTZfR4I5FhQy86eXm6sPAzdI+mHrx+7ivshpJ6eWUT+2PpeTf5ZKYdRr+M18ACEB
 3KssW4c+5bZKC7d3VEOz+DGQROMxDsEN/COyA2kdCa6TeDWYfiK7ZKRWk4i2Xcu93NWmY8bPWmm
 lUmZbPxW6ZrxtjXTcAXI6/Lu95AfCRLOh1doinPlW2TaBLVskutNYWP91WQgmDKaDsESJmxvGsM
 g4fiR2Ha0Bsn7gYFXNkver/osh1IItShgg+M2/BNamXuqTxDMYNgRzgkMmSGgchMHRJ11RpzlKe
 MpZhtoOOQZs/eMIz5Vw1/f6JYGAjatSDlporSHAhb7PZYFZcc/28YtXoljK6T6fFQnOp76Hyj83
 wHwU79t65ClnG941aLdVpj4d9D97piL3Pm7iKaT7YJsEwwdX6jvHpaNWqdCK8kmsiCYIo34Boxl
 G2xxIOiWV4m+zCedYhWgBglxVipvfhwb9dM0Bk+G+5qj7w5LkC0uZRnGeAipFZ88RfFCcPxgJnM
 2fPldhS4uHqpA81w47Io9p1hKd0ijCyx7dAZNQkCIDVKiuxYjytk7C0iBeyio799Wrmb7JUL6/Y
 p1PJdocn0Lcd69NT5hC3Hlx23/00G3wYlla8rIx9I1+Gc618TtQixCeV0OP128p/YnrUQl15j1z
 K7A72VuD95nXhTcVP
X-Received: by 2002:a17:902:e74b:b0:2e9:5714:6087 with SMTP id
 d9443c01a7336-2f521164b52mr8399905ad.5.1797389299397; 
 Tue, 15 Dec 2026 18:48:19 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9b3c8sm34788575ad.42.2026.12.15.18.48.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:48:19 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, fengchengwen@huawei.com,
 olivier.matz@6wind.com, tang_junfeng803@163.com
Subject: [PATCH v2 4/4] config/arm: set L2 cache line size for Kunpeng 930
Date: Wed, 16 Dec 2026 10:46:09 +0800
Message-Id: <20261216024609.4018417-5-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261216024609.4018417-1-sugarbliss1206@gmail.com>
References: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261216024609.4018417-1-sugarbliss1206@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a HiSilicon system with part number 0xd02, Linux reports 64-byte
L1D and L2 lines and 128-byte L3 lines. DPDK identifies this part as
Kunpeng 930. Set the L2 line size to 64 bytes so L1D inherits it.

Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
Acked-by: Morten Brørup <mb@smartsharesystems.com>
---
 config/arm/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/config/arm/meson.build b/config/arm/meson.build
index 68417f3..91d0b59 100644
--- a/config/arm/meson.build
+++ b/config/arm/meson.build
@@ -242,6 +242,7 @@ implementer_hisilicon = {
             'mcpu': 'mcpu_kunpeng930',
             'flags': [
                 ['RTE_MACHINE', '"Kunpeng 930"'],
+                ['RTE_CACHE_L2_LINE_SIZE', 64],
                 ['RTE_ARM_FEATURE_ATOMICS', true],
                 ['RTE_MAX_LCORE', 1280],
                 ['RTE_MAX_NUMA_NODES', 16]
-- 
2.33.0

