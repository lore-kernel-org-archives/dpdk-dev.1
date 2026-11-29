Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F92606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NtKkJrWD
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6DF29406BC;
	Sun, 29 Nov 2026 21:50:26 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id D225A40A6E
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:22 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cde5a7d7849so4185234a12.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985421;
 x=1796590221; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lxiM3lq2yabkEsqdeT0FRQ7lAGudy6xCNCHquAMXTZg=;
 b=NtKkJrWDgDlnsyMtrUN9H1n1qsOYpNdQQLkAz+HSGktHqeXy6I1HbA8MThScAsU/bn
 hjbouLHVtKmwSBrtLqZcxk2RqB6F7TXvRaMsuhrdaOFKYDbMfeb2EFQf+R/o+gT1JE8y
 WtW46LtLRv30c8H7R+wEQrMG6fkWs9+THJ+optgURy/Bobzkil6t8qAzj8U8C8hupZbM
 zwrkMTj/aukTUfQ7/7buuqESUAVxKlVlPxKx8wutVGvKDYY+oY3kBM8ehuyDhc0FEiFl
 dPCfLEYVXk83Mq35uo59tSZf7nTjsxFEJqap3B9B2Ct7P8+0owDPnbp+bqWg2yCTQOhP
 CLcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985421; x=1796590221;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lxiM3lq2yabkEsqdeT0FRQ7lAGudy6xCNCHquAMXTZg=;
 b=A1XERsZdT+xFo9Sj68L4NzoD7ooGR0V3I+xnnD5CKV5TZzl/Gazr6JaKzP4SCQU25E
 mz55ooUIo+6VTnkjelxDvNjPE8Msf+iMTKNNlZwrGpzfVJQyhbcCb9UYpL4f9kntjElO
 fywYDkT1tgcITFD1uTKfta3tyF9n+cMSP9wE9h983WM/vZv5n7mPG5CNa1O62rU9+XrB
 f3l7GaNTIzLr7Y5TxqLRYC+T1wAfSriTsfOK62hWeS8FhS2x6aQCTkBBkD1adK0LZY4V
 EFGpMU7NzsHHGLeqGpQ/t4PA514RuhQRxY7ojum/zEkG0SgPz9s9DGzXNYAdewKB3bQ2
 I5bg==
X-Gm-Message-State: APuU4Z+ph1Lx/WEIV4GN4M0fWu9QikvFGtflkSg0731yt6gWVICgse1h
 uOPsDNUxGALxagMwKI9+NphvEKGhcEZuV/1oG3aEvvrZCYnRX7jcbkZz/2qqS6zTt+MJIxsr22/
 jVqCi
X-Gm-Gg: AZFdTZc8tiEYq5nFgiYWJJVyBn7Sbx/2x0iKxvCVbWFRtkiQ19hkPVaTidIb0cpG4Dw
 FGsNcnoHCzwOKwIDdvz58KBpkXvZGfidnQsl5G7EHHBTRaUIstNcvXOF+qJLeZR9pXefP8ubZp8
 modrOgwr/ike0oWOrqtvWUO1d585J6NP1Mvcreb/+0S/7pBdtLcRQhyecxbLUfiIYX/kkBLHRDH
 c7zIiMv6acQYbEUMLh8Q1cXxDi5CAdJR1GCKeAdQsQh9Q7cdzpnugVUAMq/+Fgldowh5ECPvNFm
 IuKl0GUVwHb1ChjJvpl9NmZ2RLIBDsvXUjlL1rH9jWqtBiDuW/Tx/dcrMUye/itshw5WEEV8N+v
 l5KE4twuvBtj7MKZKxJpUtPiEE/1fExcYjlAko/Tu8cs3diGKAwr/x15v3hvxIgbkq8wcj9xszU
 1PpdCkXrlUJV5tX8EOxLL0/rmonp85MonUIESBVg0rJDXenG+SXdYveLkccpyH8jK2waJ0lzHd0
 HC4jZpao/wb3rSf3mjFRXSA/qfGM6wci/+iaqohuWBSaqNk14JdGx+RPYDaM8hHPhc1t8bj9IDR
 LqrUP5D7iKsAGB7wWLVkSydtPfAQrL35dZVvD7d0T7cePdkCG0LFMiUdap8c2wdxd2mRc12R4CQ
 ZcpzwkxfgoKKwtew=
X-Received: by 2002:a17:90b:5543:b0:3ae:8106:6074 with SMTP id
 98e67ed59e1d1-3b41c8dc6ccmr30346959a91.16.1795985421227; 
 Sun, 29 Nov 2026 12:50:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH 09/45] eal/linux: remove unused VFIO device number helper
Date: Sun, 29 Nov 2026 12:48:54 -0800
Message-ID: <20261129205006.1440292-10-stephen@networkplumber.org>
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

dev_vfio_get_device_num() was added together with VFIO cdev mode and
never had a caller; the cdev path resolves the device number itself.

Remove the function and its declaration.

Fixes: d129414711aa ("vfio: introduce cdev mode")

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/eal/linux/eal_vfio.c         | 34 --------------------------------
 lib/eal/linux/include/dev_vfio.h | 25 -----------------------
 2 files changed, 59 deletions(-)

diff --git a/lib/eal/linux/eal_vfio.c b/lib/eal/linux/eal_vfio.c
index 8f832ff1e4..f733f9bad6 100644
--- a/lib/eal/linux/eal_vfio.c
+++ b/lib/eal/linux/eal_vfio.c
@@ -1481,40 +1481,6 @@ dev_vfio_get_group_num(const char *sysfs_base, const char *dev_addr, int *iommu_
 	return 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(dev_vfio_get_device_num)
-int
-dev_vfio_get_device_num(const char *sysfs_base, const char *dev_addr, int *device_num)
-{
-	int ret;
-
-	if (sysfs_base == NULL || dev_addr == NULL || device_num == NULL) {
-		rte_errno = EINVAL;
-		return -1;
-	}
-
-	if (vfio_global_cfg.mode == DEV_VFIO_MODE_NONE) {
-		EAL_LOG(ERR, "VFIO support not initialized");
-		rte_errno = ENXIO;
-		return -1;
-	}
-
-	if (vfio_global_cfg.mode != DEV_VFIO_MODE_CDEV) {
-		EAL_LOG(ERR, "VFIO not initialized in cdev mode");
-		rte_errno = ENOTSUP;
-		return -1;
-	}
-
-	ret = vfio_cdev_get_device_num(sysfs_base, dev_addr, device_num);
-	if (ret < 0) {
-		rte_errno = EINVAL;
-		return -1;
-	} else if (ret == 0) {
-		rte_errno = ENODEV;
-		return -1;
-	}
-	return 0;
-}
-
 static int
 vfio_dma_mem_map(struct vfio_container *cfg, uint64_t vaddr, uint64_t iova, uint64_t len,
 		int do_map)
diff --git a/lib/eal/linux/include/dev_vfio.h b/lib/eal/linux/include/dev_vfio.h
index c018079ba7..e057fa6c08 100644
--- a/lib/eal/linux/include/dev_vfio.h
+++ b/lib/eal/linux/include/dev_vfio.h
@@ -240,31 +240,6 @@ __rte_internal
 int
 dev_vfio_get_group_num(const char *sysfs_base, const char *dev_addr, int *iommu_group_num);
 
-/**
- * @internal
- * Parse VFIO cdev device number for a device.
- *
- * @param sysfs_base
- *   Sysfs path prefix.
- * @param dev_addr
- *   Device identifier.
- * @param vfio_device_num
- *   Pointer to where VFIO cdev device number will be stored.
- *
- * @return
- *   0 on success.
- *   <0 on failure, rte_errno is set.
- *
- * Possible rte_errno values include:
- * - ENODEV  - Device not managed by VFIO.
- * - EINVAL  - Invalid parameters.
- * - ENXIO   - VFIO support not initialized.
- * - ENOTSUP - Unsupported VFIO mode.
- */
-__rte_internal
-int
-dev_vfio_get_device_num(const char *sysfs_base, const char *dev_addr, int *vfio_device_num);
-
 /**
  * @internal
  * Get device information.
-- 
2.53.0

