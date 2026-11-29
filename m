Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3BB606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eSueftqn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3D882410D9;
	Sun, 29 Nov 2026 21:51:12 +0100 (CET)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 8F69A40F1A
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:08 +0100 (CET)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so4534993b3a.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985467;
 x=1796590267; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KCk0didHV9eBrHrfQDERwJALi57KGljzP1J/ZqlLJvU=;
 b=eSueftqn+FI9VzAwzmXoBEd+y+Ih0k033ZlAxA4292veSfH19LBkwdptCiLxE0ELp2
 3bfXvj99SvDTa977qzCvVom2r4soaq9rOSh3vFMvHd2chI9Zv2MesECwDpZ5L/XHiMo5
 sT/rnXm8JuK4UcgFCD16yOFfg4LS4NtAx627c9XAn3iclFLWePl9dCNCWqOuDPgtPZPl
 8bcV6/WTWpswQ8CDFDOSV3GbjnisuQhPRpGUeJZ16DWrWziBv7a+8eSznUSZkhUhpANo
 yNi8dxC4ILZ4uUcAeMk0pvs9r3QFc4Gr5BMkOM7Vt2HBrqwvnTKz3DWPdC+OEFN09oOM
 AuoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985467; x=1796590267;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KCk0didHV9eBrHrfQDERwJALi57KGljzP1J/ZqlLJvU=;
 b=r48NUntlrFAUmBzskwSrPEX+O+jTjXCeP2xdIRGfHQX2Ks+gZVwYB4JH+Tr35X2l5V
 NqibS2iox+EoiQKRzDJZ7uczKh23vmYu1cw+5S+iU8HdC5zUVoMYvA20Q1los6ejzSJm
 GefQep3SJzqZAuZBoQqIQtEpSpkAdoLDHmz+Juq8zjzhsfqK4vB5jmGxoEQ3HYNUHL+/
 F5ITt7Okc19AmTO+3qaivctBaGQFXS+rGAs+PAxv7LJrelSptB+boCTNsQPl2wFWWEWq
 MpYfxV3uj9FSA2yoM3KWDDWu22/dl65DZVfew3ghC+f7E7dHxYndOBrfp7KIbiDo7G6e
 /KGA==
X-Gm-Message-State: APuU4Z/aZYHFotA5Z/dDJXmqP9VTjdqnhZwz2TagSf1P559tJPW0izFg
 u2yneiRIuuRGZtNIymefGv9b4oJRJ7E3R4NOvlq/fF6+xF62YR5tY9e8+i1irInDjHwXxF44g2Q
 SALxpGoA=
X-Gm-Gg: AZFdTZdg3QuxpvrQztSa4q3bZC3M1QDgu0qghP0Q5tEz0Fq9I+U6nXTfkQAO3iREKbk
 BsMDRKNk8S1vX/K1TGpNRJ0n+rMdHKq3sNK2+tTljJeSFFaWAo/9ItSXzE4bxJvndaaNLHf+QuO
 iYrkRil387vHSHB0sFRMpps5kvtsi0MSrNF6x2Qa66kIQw2b2Klw9+9nXvUafOgBCsrJSKYXIMC
 6Tb4cuafqb7v38Fjvx8ddvVkQd7mf7OieJgokR9aBnXSh/sAysgX2c6q2keXoB1rHDoJcCgxUx3
 b9Bqx19Krg1b1azjZ+4k+XHOlbIE4IlncTKl93HwOR3N03mdPKNBSY8t1bI+l51iwSSUwvxG5My
 Wo64AWqqspcTSpHHtvO2TbzmXVL4kYJcFTfqlG2QV7DonBzWETzyRgCuuYQLT9EK8EFWRuPb46w
 JclbP6wrXbQB/Krf9HP+NKJEOj2ZNnTYYGskyxZf+kRevw7faQjmmpAILr+0Vjc9n0YM2G6kGwA
 L7PYWxSEg+er0gOHvGqapEGix1WhGUjn193ZbnwFKvu5/1kVE/h+fJoar/CjxtmgyIXHKgMimDJ
 I7w1Fu/gjSdOBS/a/IBUrv9YrieimOVWy8Kiv8a1UVSYZgAzZTHqZZ2JrvoRLM6qkb8eu9bafWH
 3UofPkvp7lM1zLg==
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id
 98e67ed59e1d1-3b41c8ff71dmr45113092a91.34.1795985467023; 
 Sun, 29 Nov 2026 12:51:07 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.51.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:51:06 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Elena Agostini <eagostini@nvidia.com>
Subject: [PATCH 39/45] gpudev: make event notify helper static
Date: Sun, 29 Nov 2026 12:49:24 -0800
Message-ID: <20261129205006.1440292-40-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

rte_gpu_notify() is only called from gpudev.c when a device is
added or removed. Make it static, with a forward declaration
alongside the existing one for gpu_free_callbacks().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/gpudev/gpudev.c        | 3 ++-
 lib/gpudev/gpudev_driver.h | 3 ---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/lib/gpudev/gpudev.c b/lib/gpudev/gpudev.c
index 78bfd5bed3..9ee956366d 100644
--- a/lib/gpudev/gpudev.c
+++ b/lib/gpudev/gpudev.c
@@ -50,6 +50,7 @@ struct rte_gpu_callback {
 };
 static rte_rwlock_t gpu_callback_lock = RTE_RWLOCK_INITIALIZER;
 static void gpu_free_callbacks(struct rte_gpu *dev);
+static void rte_gpu_notify(struct rte_gpu *dev, enum rte_gpu_event event);
 
 RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_gpu_init, 21.11)
 int
@@ -456,7 +457,7 @@ gpu_free_callbacks(struct rte_gpu *dev)
 	rte_rwlock_write_unlock(&gpu_callback_lock);
 }
 
-void
+static void
 rte_gpu_notify(struct rte_gpu *dev, enum rte_gpu_event event)
 {
 	int16_t dev_id;
diff --git a/lib/gpudev/gpudev_driver.h b/lib/gpudev/gpudev_driver.h
index 7a569beb67..87b896ad46 100644
--- a/lib/gpudev/gpudev_driver.h
+++ b/lib/gpudev/gpudev_driver.h
@@ -102,9 +102,6 @@ void rte_gpu_complete_new(struct rte_gpu *dev);
 __rte_internal
 int rte_gpu_release(struct rte_gpu *dev);
 
-/* Call registered callbacks. No multi-process event. */
-void rte_gpu_notify(struct rte_gpu *dev, enum rte_gpu_event);
-
 #ifdef __cplusplus
 }
 #endif
-- 
2.53.0

