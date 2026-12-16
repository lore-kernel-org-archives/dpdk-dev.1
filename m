Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A89B606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 02:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=neEFn6//
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ABF9340243;
	Wed, 16 Dec 2026 03:48:13 +0100 (CET)
Received: from mail-pj2-x09.google.com (mail-pj2-x09.google.com
 [IPv6:2607:f8b0:4864:39::9])
 by mails.dpdk.org (Postfix) with ESMTPS id 1A76840243
 for <dev@dpdk.org>; Wed, 16 Dec 2026 03:48:12 +0100 (CET)
Received: by mail-pj2-x09.google.com with SMTP id
 d9443c01a7336-2f03335ec43so1652345ad.0
 for <dev@dpdk.org>; Tue, 15 Dec 2026 18:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797389290; x=1797994090; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ikGo4ViAvnU3rBh9Q0rUjXrsip9uOdwCzddRZwYxl9k=;
 b=neEFn6//1WfrP7Y/WVi3U9q+YNVhV3foIJgUJ2NUst3Ea2NipsqTaM6VkO2ximnclf
 z5+2OzMMyltLrNc2AuyznKM2AsVooAZjhL0J7XTtKFMGG9RwjJ7i0lL5Pz4JREz2UTTD
 eGvcW5VDKuJ0WbpcXei62x2ZGSB+mAJx1nOol9szoL8f9he8ZccGW8AFZUXmYCD09DSf
 88IvfvXGx9caXpoNTOjDjCDEXIbc1Uj6ERw5+mSOb2XZ2C6wbjqy4v/4aiqIVb/d0D+m
 QCjslDiZbQhUG9SCWzMb1lD/wGKc2wCZMEezsbmSb2MIM5GCriRa3mP5T3NcOkpFkDAd
 677Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389290; x=1797994090;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ikGo4ViAvnU3rBh9Q0rUjXrsip9uOdwCzddRZwYxl9k=;
 b=2mwGYlHdfIVpIHtiQfJiy0D6IvntAPFCujc/182xjdWjzyr8tsSnGFFz5q7mta7zzW
 0d1yGGe/uhCwqyU3MDg3yh+AMgjZiHT9YDpEc5ECowJ/GLN/PdaMLGEWrnSiUPyKDXCw
 An1j4Mwmjtflbi/WwbcFVHXwakHtzqZRkaPa5GJY+29t0fCzLJqcUCRZgv2zCdTrGb4/
 DOy3W79LrQegrp3zT08zmM1aXRxqD1Gd/fdFDdxL044E3/xxiqgg775NwhfZTwiKKuMv
 UpmkjOJiItvCJPSekUkHQbkvpBGXcxfzadV5xkHO2ZMpHkmR0/k2SsoQbfkAEHbRhbT0
 66HQ==
X-Gm-Message-State: AB4q+uHu/7VV2K7XfBmqjtuA+BJga7RMq7gRhwyUV0ErPizYpQYdkuky
 FbRzzlkg2llG/XoiKhLRo9+e/wJOetVS7VfNaV9BIZHD36ADgLSE2dcg
X-Gm-Gg: AZFdTZdUqSYp0h6Snd1pDpp+ZwDHUNU56BnG4yKsaanbWNWbdDch5MTtGN9sSu8Qik0
 pD57Ko2xp/dnCkLRqAVMfAegmX3rNIB7A0ScftqI/KBF87s6nFZ3TZyaKrt5ncP3zk8eV6fnLU1
 pGAW5Eg2ZNLVQGU+1g0aeIcs70TrXZ1loPtgxGnSSpwwtsDt/cTM9Jcxvv0YHNzD7JV/f4EZjGp
 GX8/miw9ZIFFiR02LctdDT9ffuju0T6v9rEBBrbj+KZOiAt3nIsAGuMa4g05GwiG9Yfih3xLTDF
 1kgKY01KeC3dOBywT5oRdfhBud4UVn8jaDjh4/PtjOMbrrTNjJZYxQ5FaxC+LlWUmVgnPej8E+F
 hsU0OlQpmDf3L4kpUznxVAhpn5W99/N++Z9BETz2lFTBkaCTYpTBBLhbf0Kt75B3DS2qFvPbBT5
 hj6H1mLxdLlcMF7MaLlpBEEaYbYTdNd3vk/FAENONjK1oBTod3rWJkcS1lgkoipqayiGLi3ivHz
 n0LWMh3NISvpndoxcY/gxiQshdbDk+XoA6WtNiWZvJkzJ4dyfx/+IKWS9LaUeI1U8vJexgFaXHj
 2Bq1BsY5KCAZgHM/cJhvkSWlGMY3ubtHCn31wN/5TNa3YuO00sdMAJlMmKtFlLgzc6BuVSUR2JT
 9zUIQ0hLAjL6Z6ok=
X-Received: by 2002:a17:903:230a:b0:2e9:9263:a6b with SMTP id
 d9443c01a7336-2f52125470emr8087225ad.40.1797389290465; 
 Tue, 15 Dec 2026 18:48:10 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9b3c8sm34788575ad.42.2026.12.15.18.48.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:48:10 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, fengchengwen@huawei.com,
 olivier.matz@6wind.com, tang_junfeng803@163.com
Subject: [PATCH v2 1/4] eal: add per-level cache line size macros
Date: Wed, 16 Dec 2026 10:46:06 +0800
Message-Id: <20261216024609.4018417-2-sugarbliss1206@gmail.com>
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

Allow platforms to specify different cache line sizes for the levels
targeted by rte_prefetch0(), rte_prefetch1() and rte_prefetch2().

Default the L3 line size to RTE_CACHE_LINE_SIZE and let each inner
level inherit from the next outer level unless explicitly configured.

Suggested-by: Morten Brørup <mb@smartsharesystems.com>
Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
---
 .mailmap            |  1 +
 config/rte_config.h | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/.mailmap b/.mailmap
index a0096fb..0d0203b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1169,6 +1169,7 @@ Minghuan Lian <minghuan.lian@nxp.com>
 Mingjin Ye <mingjinx.ye@intel.com>
 Mingshan Zhang <mingshan.zhang@intel.com>
 Mingxia Liu <mingxia.liu@intel.com>
+Mingyang Wang <sugarbliss1206@gmail.com>
 Miroslaw Walukiewicz <miroslaw.walukiewicz@intel.com>
 Mit Matelske <mit@pt.net>
 Mitch Williams <mitch.a.williams@intel.com>
diff --git a/config/rte_config.h b/config/rte_config.h
index c2593d1..cd4e40d 100644
--- a/config/rte_config.h
+++ b/config/rte_config.h
@@ -39,6 +39,22 @@
 /****** library defines ********/
 
 /* EAL defines */
+/*
+ * Platforms may override the data cache line size at each level.
+ * L3 defaults to RTE_CACHE_LINE_SIZE. L2 inherits from L3 and L1 from L2.
+ * rte_prefetch0(), rte_prefetch1() and rte_prefetch2() correspond to
+ * L1, L2 and L3, respectively.
+ */
+#ifndef RTE_CACHE_L3_LINE_SIZE
+#define RTE_CACHE_L3_LINE_SIZE RTE_CACHE_LINE_SIZE
+#endif
+#ifndef RTE_CACHE_L2_LINE_SIZE
+#define RTE_CACHE_L2_LINE_SIZE RTE_CACHE_L3_LINE_SIZE
+#endif
+#ifndef RTE_CACHE_L1_LINE_SIZE
+#define RTE_CACHE_L1_LINE_SIZE RTE_CACHE_L2_LINE_SIZE
+#endif
+
 #define RTE_CACHE_GUARD_LINES 1
 #define RTE_MAX_HEAPS 32
 #define RTE_MAX_LCORE_VAR 131072
-- 
2.33.0

