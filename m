Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1F4606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBr7LoII
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 106A74023C;
	Tue, 15 Dec 2026 11:20:43 +0100 (CET)
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com
 [74.125.227.138])
 by mails.dpdk.org (Postfix) with ESMTPS id E93BA400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:54:32 +0100 (CET)
Received: by mail-pj2-f10.google.com with SMTP id
 d9443c01a7336-2effa00323fso1325925ad.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797299671; x=1797904471; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eKJ04qYM/h7Cura4hSQzrkElFRJT3RCvpyooBXpx0xk=;
 b=sBr7LoIIVj3SDZswXQMyaYYxad8bpvn+Z0X7o4L57FGoVEkw599JUC6S6wQyU1r86v
 1RZWzmodkLHkZOryZsg8Cjy/OLlIPcq+kKpj9IbP9OpHt+Ha131uhDhY4ouDEghrCUdl
 p26Htm64LuyLJucaYBFLjPXSr8NRUVJ4EMfRs1hv7KSZ2CdsahA3Qi3+cQDDzIjjJEw0
 mgvRsKUEdSBmvi1E9c8OUJNQoXdtm3J2DRkZoUlWwUszGnVbMwoxKz32/PqrMW0xtYvU
 otbmqV3f+0SL1MvJGIjdZKfJZwRWem0vGAc4mB0e9B/yeaTCK35Qq13uqCpz2qw55Dyw
 jxIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797299671; x=1797904471;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eKJ04qYM/h7Cura4hSQzrkElFRJT3RCvpyooBXpx0xk=;
 b=e5837hxS3SWV4kGezq0HC+E5pPst7V6+8g5GUUcApBVlKomaHSFSZ23iC0zZhrrkv6
 4T5FsYHN1Bl9GxaUCw/nHPIHkQoy83wyFbdFd1uz2k+6GOXPkiIvn+m89Z+H5OGwo86m
 a/Ioyjiz9oTrg/4FqLd+5+HGMz8vj2ePwW2AGmqadx6T4dku5I7Y6w7Ecsqxzv/5l+9T
 3OZUyeU99w1WCoqrLel8pW/6ISt/7mE1B1MMpxheUv/xE2efbD2N9yQB+jjom10lAn6Y
 mN5cJMMftGcZAGPHlZwVHfsc3mfT86c78aBhaYALkYkElPc4B9ThZ6YAffVTB+fHY408
 3Dxw==
X-Gm-Message-State: AB4q+uF92joNjcclfhNif/SL0rav535Qk0URWjEl/Famg+nEPf6ydu8d
 XmV++fiVfJK2TzfFiYpxAXH9LQDXOPnkrq+1DhQdkdQkCgSmSaYdhLbn
X-Gm-Gg: AZFdTZe8LFsD5jH8a+k3RErwWBCODSfJe1rvxntfnhp00O5G4E+HZvCeJQi89F+x7PA
 iy9o92nwaSwGnkd+47ztYxQ2dIk8rZx/418VltmNH6eRkeqDNf3zyxauZ4aqFAiengrdDSVlufi
 FGM0dg1bluhB3rRuD5ozGGUuYn4El6bLe/d91gHKaTFf/zeti8MJg67O8TXQULM7byZDAiig3Gj
 gyWN5xAEXjEvuAMRdL2m+cJ2W7bggIrkBRvew3K2++xhllj98oAOt2ulsjGBm+SIkrDriXPxLDY
 RfjqMFCiwPZwkMMDxYXj26aznKUGhfZplZCVVj5DnsOLZDhDt2OpCcAE9g8rvSplrPiK7B3unRb
 DrgrvyMFJg7DCGDlvNRAyaQzpzh8DHNwDx/dgSOjPo7J1XXD89VFzzWjVG/8bdZDTPJwk3fXYef
 Nz7PBrdRQTT+jVLoNShKajKjGlmX5efL5F6KD2JrG5lwKPpUTCtBaGRAVcrm9rcCrkSDV8p7+OF
 P3DFSQCZvlojyY3id/gKhlR+mgbVaajnmVv3NbxHzM2qXSwDWc+v9l0d9fJD/i9GVq8P/px6IQR
 ktfajpmxY3YWKF345dep56eEXrGb7ga5RYpYeCJ3CzpUaWWGmnBlsBIW7XzmYgNUFkpZASUuqgv
 sj7pbqb+OSqKfCyE=
X-Received: by 2002:a17:902:db02:b0:2ef:fb5c:36d8 with SMTP id
 d9443c01a7336-2f5045b2db5mr5772355ad.29.1797299671339; 
 Mon, 14 Dec 2026 17:54:31 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9adbdsm1991955ad.49.2026.12.14.17.54.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:54:31 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, yangxingui@huawei.com,
 fengchengwen@huawei.com, olivier.matz@6wind.com
Subject: [PATCH 3/4] config/arm: set L2 cache line size for Kunpeng 920
Date: Tue, 15 Dec 2026 09:53:38 +0800
Message-Id: <20261215015339.3359462-4-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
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

Kunpeng 920 (part 0xd01) has 64-byte L1D and L2 lines and 128-byte
L3 lines. Set the L2 line size and let L1D inherit it, keeping the
global cache line size unchanged for alignment.

Suggested-by: Morten Brørup <mb@smartsharesystems.com>
Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
---
 config/arm/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/config/arm/meson.build b/config/arm/meson.build
index 5e7f9d9..26d107e 100644
--- a/config/arm/meson.build
+++ b/config/arm/meson.build
@@ -232,6 +232,7 @@ implementer_hisilicon = {
             'mcpu': 'tsv110',
             'flags': [
                 ['RTE_MACHINE', '"Kunpeng 920"'],
+                ['RTE_CACHE1_LINE_SIZE', 64],
                 ['RTE_ARM_FEATURE_ATOMICS', true],
                 ['RTE_MAX_LCORE', 256],
                 ['RTE_MAX_NUMA_NODES', 8]
-- 
2.33.0

