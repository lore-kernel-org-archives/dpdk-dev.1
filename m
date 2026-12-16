Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8465A606A31F
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 02:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02hOAi5y
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2301940252;
	Wed, 16 Dec 2026 03:48:20 +0100 (CET)
Received: from mail-pj2-x0b.google.com (mail-pj2-x0b.google.com
 [IPv6:2607:f8b0:4864:39::b])
 by mails.dpdk.org (Postfix) with ESMTPS id 11D5140251
 for <dev@dpdk.org>; Wed, 16 Dec 2026 03:48:18 +0100 (CET)
Received: by mail-pj2-x0b.google.com with SMTP id
 d9443c01a7336-2effa00323fso6878145ad.1
 for <dev@dpdk.org>; Tue, 15 Dec 2026 18:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797389296; x=1797994096; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QSjNl81RPgGRYiSGVJ4snk7/w6vDty1Fw4WKrujeMf4=;
 b=02hOAi5yI+Q3slHrb1GnNdr0S1oMj6fpkUbIWBaPr6aqD0JSv9BNCWlLlYQvYhOv1q
 xAGo/cBh+ulmTyvM3uf8XPi5UAd77JHGqx1Lwlxoro7r3VQ+wkAIqYuojgZO4ZS7WRq3
 pJhLVCDnNUi8eeHwxSdUcaVTLFprfn3tJVjVBT+s2dHvQ7xuzkhFlyYL2bzfmTt8woAn
 Okq4s4NnMXKhrTBXXlZmmFJ+7dO1bT9zNSZs8XMLIm1EASG6IaUtWGol3ZUx2gPEKYTD
 TIFBKbcel9pEDeZo9uy7ZRNJi10RpjhyhYkNlQ+xmbrc3XHTMgLnmzmVzIFVIOwZ0Z6B
 P55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389296; x=1797994096;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QSjNl81RPgGRYiSGVJ4snk7/w6vDty1Fw4WKrujeMf4=;
 b=tXM8awUyXUFUdvU17Chq1nGMNpLhJmWATv482bNYir+PdYvURSl4Xz1gHg61baX+4d
 piFafpjKO+2zEbPc4wWYucLdqropJ8kZQtWOynIXGkbZ3KzYYpMnapslWZiB2GVbF2qn
 6bRvWjn7Fz4pJnOcmt2m/4f5FsxrO9NFJMGrfTfV3J19V/aIYCt8dMVlep2jebkza8tU
 Spe5eZNEcxe0z0QL5cBY0ODgqW+1yacTvJi5ejH593e1W08GJ33XX1YtPVybZHHfiv4m
 MihnICBvqVgCrXEZDno6HFKidlw7sKzorg4S0FdecPpd/YIODXiLKWsgb2PU/JQOI5bP
 lrNg==
X-Gm-Message-State: AB4q+uFZmIR9Cos64N8UjoL/27D0CebVDtOaXB6DCUmFZNlPKpuO96g5
 Kx4UNFaBNdgnZQDVaLq2e7gQOwgRu3WG+QdrB2Uy8MQ6GweXP5qVLJxF
X-Gm-Gg: AZFdTZfSK4qMIQdZvbL40UTlvKuhwu9CVJbJhkVyh2eRjIjeF3GaZ5MGm90H6wWrou3
 mN2UAfENi7kmDYfDj2xlwM1wqA5SImbJqrewxfFv/Bz0w2J75Gula9Fr/vgb/2daw7uEL0GsgY5
 cmbQJRGiYeDF1GQvUDyVr0m3/IKNnG5BBFGZ9BZJ4G9puUxulKDQzRyv17VHXk+Vw6eL+Is+Z/3
 suWXPcw+udwBdw4RqNHIXDbWSs5UdZrQpPh3/V09N1aUsaN55cDQDLtRBuW4JK0+/XYdSmoNXH6
 1TICs9zNTSkES55HuH+yFhDabDX6G8A0BGOgTAJFjS3yBo6W/4kB8GAnkJHOdIz275RMUi+DxYy
 ayVCMCZL4LzzQI/Cf15o5WSi7agvo1uDLwvhNZ2orgHDGfVV3414vCwzQL/4zA/kwG8ga6trCy0
 euIO6NxZ5yuL/Em4z3Ho3JC2BguorVsspsYK/ciXSkmhvMwmcN8riuQ00S1xi6uCG6PpIly48YG
 0yw64O1NBpxzyYNP7pl5h5v14AKUxjmS3XImU0cI8QaxeldWV67ClOZ1HgMW/3EMNX807nHKytj
 MAm2ISZpVDHL8EDCEtjovCt9PHxQrLt84bKMmw4X2Pnt7R13qS4ZYt4huvSbYEKGm7LBbVJyKun
 7TtfPsAX0+EoCWVc=
X-Received: by 2002:a17:902:ced2:b0:2f4:b888:ba42 with SMTP id
 d9443c01a7336-2f51f2c4602mr8968185ad.51.1797389296450; 
 Tue, 15 Dec 2026 18:48:16 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9b3c8sm34788575ad.42.2026.12.15.18.48.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:48:16 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, fengchengwen@huawei.com,
 olivier.matz@6wind.com, tang_junfeng803@163.com
Subject: [PATCH v2 3/4] config/arm: set L2 cache line size for Kunpeng 920
Date: Wed, 16 Dec 2026 10:46:08 +0800
Message-Id: <20261216024609.4018417-4-sugarbliss1206@gmail.com>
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

Kunpeng 920 (part 0xd01) has 64-byte L1D and L2 lines and 128-byte
L3 lines. Set the L2 line size and let L1D inherit it, keeping the
global cache line size unchanged for alignment.

Suggested-by: Morten Brørup <mb@smartsharesystems.com>
Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
Acked-by: Morten Brørup <mb@smartsharesystems.com>
---
 config/arm/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/config/arm/meson.build b/config/arm/meson.build
index 5e7f9d9..68417f3 100644
--- a/config/arm/meson.build
+++ b/config/arm/meson.build
@@ -232,6 +232,7 @@ implementer_hisilicon = {
             'mcpu': 'tsv110',
             'flags': [
                 ['RTE_MACHINE', '"Kunpeng 920"'],
+                ['RTE_CACHE_L2_LINE_SIZE', 64],
                 ['RTE_ARM_FEATURE_ATOMICS', true],
                 ['RTE_MAX_LCORE', 256],
                 ['RTE_MAX_NUMA_NODES', 8]
-- 
2.33.0

