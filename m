Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D15606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I9h5zBzt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2A0C240653;
	Sun, 29 Nov 2026 21:50:15 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 3DE6B40272
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:12 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3ac9f49b984so5372959a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985411;
 x=1796590211; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sptqfyF2ej3gt0rUKJn4PukYX3k2AHP6mhRJ4AJy/ZU=;
 b=I9h5zBzt1VetWz3fRMzvdR5gbIjeKW3CRCyBPaTCyeOtXzMKIQqSVmbfXZRhYRw+jU
 qji5wxSDOi41+Wnoga2LHzl1HehmdVVrMO4KqWIMhgDhIXmXpByyXDFfU7ClusCSSJDO
 AqrrFzIAbTclxpcF67ynNZ1g7rjjDas95sl9dhOHUuI4XgXpJmhSYoKxLfbp9qOENTKO
 kanI8NL3eFIV/peETIemZBM9d/I4CJpPH5N+ODVG6lkfS4qSKVtexocUcQ7dXCR27kFX
 9udTOpiirV1tkLRb3MPvBeIh5gf0nwsGd43EOOhiq0xrDJvkPytR205Y3vAGeg/d3/Vc
 voSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985411; x=1796590211;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sptqfyF2ej3gt0rUKJn4PukYX3k2AHP6mhRJ4AJy/ZU=;
 b=I0bb3PR6QmUeDGyA/2TwVv7IeGILZIhzFhmFFR+RwDMFUlZjUJAOxPq8EBVNyzZB2u
 NoqUL2Tjphen4wE1pA0INd7qGCsQStmwKfk6M+K9Z/UBzCcvl1k6rv6/9DdPYLAHga0a
 MIls+rYN/VZMmqBEiDsILkQoT89G3u51JoIjHAVbT8VVCpr8bQLVMM/iHktdBbQ9L1Sr
 fv2cVjyzVMg+Y5W4nAX2ukeaaJMjU0MPAi0hKG+OWR02/O2RXXFmDXSmsr8EsWpkatga
 bDfWwqijrx/8sGUc3EU1z2+xO4fhmVn8W1QhywL7BcZR9BOjLkpT3UsiDZ8bN3ZlAxi0
 et5w==
X-Gm-Message-State: APuU4Z/bgOjnsDRzci8hCEENl++XodR0JUtiYM4IPjJXD5MXNEU8OUYO
 QQPiqU7K6Ma3ZxYwTiTTkV/IyTWbvD/fZZ6tu/JZE+fHE0A3gYMvS4i2uSbxDvYbfKquVQV+GU/
 VljKtUGQ=
X-Gm-Gg: AZFdTZfYcOA3vWCx3Bk4WdpIOqySAuGtoygG+3zzVdr+Lov/OapVBv611m8fZDnxLX/
 eAgE10Xr48wBlEEoAyODgN8B6EDwba1iBAKwTK6FqAIUSBP5KQjctaohQfwUOjTmfaZRUEvSmok
 bUpKNU/1li5zIEN3T88ajnH6h2jsoayKzL7c2zcKCCGn2i18hIy1NvqhXXjy4tp92dqI2vj3Ycu
 YqWt94yBH591ojk65vvsIpBohVLBjG9kJdfC99g++igrILMy4y7p1WJCFAelGtLqSHCzXiC8e3O
 D7Z3QWokZwI4WW/jHajtSiORdG6SyZcXaiGZr5fh4JWNmOYPRe0olja83DQKZCVjs6RTyROXYJ2
 BAM7qACHK2i+KUYLLyCsK47eE+wVkmRgx+T4P/XxRW+L1j54RFxfY3bShIyBHGNESrxW0PaAngI
 O5JQax/QXboscV833wPFta89Q8MLwxjhG6wO57EVmeS2thuYiMy08zKw3AbyYCPbg+SxJa/Nyai
 Kk2Tftz9xsm7HNFhG2trHD5tXCnEBMd0niNYLmfTtuNP170067LCWqgILl0jdEC1Se6xou2hlwK
 5tq40LYDX2uJcjyFoHdmwzzAWHoO6vsZV2JpXiRpZi0WyT3LyD4vvtSF8Yivs+W36UMc
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b41c981a67mr21434580a91.41.1795985410667; 
 Sun, 29 Nov 2026 12:50:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Wei Hu <weh@microsoft.com>
Subject: [PATCH 01/45] bus/vmbus: do not export unused internal symbol
Date: Sun, 29 Nov 2026 12:48:46 -0800
Message-ID: <20261129205006.1440292-2-stephen@networkplumber.org>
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

rte_vmbus_unregister() is not called anywhere in the tree. The vmbus
driver registration macro RTE_PMD_REGISTER_VMBUS only references
rte_vmbus_register(), and no driver unregisters itself.

Drop the internal export so the symbol is no longer part of the
version map, and remove the now inconsistent __rte_internal tag
on the declaration. The function itself is kept since it is the
counterpart of rte_vmbus_register().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/bus/vmbus/bus_vmbus_driver.h | 1 -
 drivers/bus/vmbus/vmbus_common.c     | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/bus/vmbus/bus_vmbus_driver.h b/drivers/bus/vmbus/bus_vmbus_driver.h
index 706ff1fcf5..3f5d379afa 100644
--- a/drivers/bus/vmbus/bus_vmbus_driver.h
+++ b/drivers/bus/vmbus/bus_vmbus_driver.h
@@ -91,7 +91,6 @@ void rte_vmbus_register(struct rte_vmbus_driver *driver);
  *   A pointer to a rte_vmbus_driver structure describing the driver
  *   to be unregistered.
  */
-__rte_internal
 void rte_vmbus_unregister(struct rte_vmbus_driver *driver);
 
 /** Helper for VMBUS device registration from driver instance */
diff --git a/drivers/bus/vmbus/vmbus_common.c b/drivers/bus/vmbus/vmbus_common.c
index 4c64856abb..66e403dfe6 100644
--- a/drivers/bus/vmbus/vmbus_common.c
+++ b/drivers/bus/vmbus/vmbus_common.c
@@ -199,7 +199,6 @@ rte_vmbus_register(struct rte_vmbus_driver *driver)
 }
 
 /* unregister vmbus driver */
-RTE_EXPORT_INTERNAL_SYMBOL(rte_vmbus_unregister)
 void
 rte_vmbus_unregister(struct rte_vmbus_driver *driver)
 {
-- 
2.53.0

