Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD4E606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Dlm/wNmX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AF5A640E6E;
	Sun, 29 Nov 2026 21:51:01 +0100 (CET)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by mails.dpdk.org (Postfix) with ESMTPS id D9AB440E54
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:58 +0100 (CET)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so1612812a91.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985457;
 x=1796590257; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eLxCB20i2V6p72CstdVpAs5W6Wd+pZcVxQjznVCJg9Q=;
 b=Dlm/wNmXikF60/kIlE+D4Qd1xfpyhd3HXdAz9ClcNs2D/3yUC8s1BYROVyg3H9iarx
 9+C0EyDn/u1RXRP5bAoYpNVvqJRm+MVMew7G4mJu4uc5Hlpvmj3g1Anq1gLIWfRB46GS
 U2Gb2xVG+MYE/y/fhaaHlbLLfQ/Cla1a+ucfUhByB+Ue6OfsIt6sZK2pfS57ebF5cMa/
 KHJ6EveGFTsAODiVreuSgC7NBW4AE+h1ZoReCuOORXzasb3ehppOdsNlol7/0SKj++uF
 8ulm0N0PQ3z5TL+iKtsmbLruhApY1AmL4ESKKLmMGIsaWX8U87behJf4fbR2NcBmYK05
 y03g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985457; x=1796590257;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eLxCB20i2V6p72CstdVpAs5W6Wd+pZcVxQjznVCJg9Q=;
 b=kSoyh9NcQwUR9IlZrBS5TlNnFuTKho3U5Yhf3ns6e3kZibFiNVZBKyupccpAQG703+
 7ZjlBtFie1aw7th4EKRWn8NnmKlKXHIRnOJ4mbwJ4JfiuhRcEyBDQNNMM04YUQnV57kh
 fNN+kqm5E4QixxLL/8s+yz+1cMaN2OnTA6mVe4Y75xvhtcKmn4fJGuUIX+wX+Lqr7YL/
 3plnYh1FgMWtXwfiTFoxRBtrBL7/N0L1K7cmZ4lNI8FRETpQ30TBD/4rsSchWHMWVb4c
 DKcR7oUJiufwj0VH/ysd4ko0jg3yaVy5PsfEepoY0IsvFeiz11l/lfVnxacFzhFHRMWW
 CbOw==
X-Gm-Message-State: APuU4Z/yZQ2V6EiOslntYfbxO9uOzjKBnvT3O07M2gIKE/omlgCb4e1p
 ADyF1Xdhyc3FUS/Rgf78ek08SsISOmBTJGDChLYFNImAI/YEQ3wItlleOTEM9N4rNKlK76UBnm2
 iQ4RhcYg=
X-Gm-Gg: AZFdTZeU+3mJSGPEJ3afUEoybF93grGqol8JqdaJDNoZa16K1MDKBjHuqj9Y53wjwMN
 MaLhDLsUA+25eSvJ8FdUH6zmO/yKkUa3vdO/+dIaM46hwNpogcjssSyBPcns10QB65ENw9GQd+1
 LwHzrxwuzVRpkyRUPoalFPEgSEGvHYf5TL/itE7tqo46Ki0VyxiVeLa8YexJ12BGdmuLTbQPSVR
 uoOar6fRBh8Y/iYVD2CY5UrEM9dbl5ULNTmJgC3q8DDvUIq9HWamFp5SNKMAnnDWcM033MEtG+4
 eNXurpOx7/m7RmuwvB0LaPLoMMoOgCgw/+n2FbEe+Wzv2M4wxiXE2HWtGmdruQKdZIun1zv9Cf/
 3zcNre/heVFPObdo+Yx7efPABlfmX4Jv9K7a0JwQ/5d/jKaVYknuehTLvGFcdCShEryy1gikrAd
 ofoi0lNaxLko84SMtMXOZb8eJtdD+WVJ0w8X2Nx/hv17PATWUEr9r0/SEupWPznNlLSik4IUqjG
 hJoNSSQFqt1YdHOayN7cU+0NITx2pPyk6d9ig1fE+jrPtdsJm2ou4fWr8iGlmtWvk+GfKXeRJUz
 MTDJuAeIXtihdkuhsBGnzdwd3WmgohNcHrDlrxzSp/+24Lu5dt/T63x59mt4tGrmm62vhojDYaw
 78RYF+QG5GQdCoCM=
X-Received: by 2002:a17:90b:3810:b0:3b0:9a13:c5d5 with SMTP id
 98e67ed59e1d1-3b41c8fed56mr33725712a91.16.1795985457320; 
 Sun, 29 Nov 2026 12:50:57 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:56 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Elena Agostini <eagostini@nvidia.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH 32/45] gpudev: remove unused attach function
Date: Sun, 29 Nov 2026 12:49:17 -0800
Message-ID: <20261129205006.1440292-33-stephen@networkplumber.org>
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

rte_gpu_attach() has no caller. It implemented secondary process
attach to a device created by the primary, but no driver or
application ever called it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/gpudev/gpudev.c        | 49 --------------------------------------
 lib/gpudev/gpudev_driver.h |  3 ---
 2 files changed, 52 deletions(-)

diff --git a/lib/gpudev/gpudev.c b/lib/gpudev/gpudev.c
index 11e8728211..78bfd5bed3 100644
--- a/lib/gpudev/gpudev.c
+++ b/lib/gpudev/gpudev.c
@@ -245,55 +245,6 @@ rte_gpu_allocate(const char *name)
 	return dev;
 }
 
-struct rte_gpu *
-rte_gpu_attach(const char *name)
-{
-	int16_t dev_id;
-	struct rte_gpu *dev;
-	struct rte_gpu_mpshared *shared_dev = NULL;
-
-	if (rte_eal_process_type() != RTE_PROC_SECONDARY) {
-		GPU_LOG(ERR, "only secondary process can attach device");
-		rte_errno = EPERM;
-		return NULL;
-	}
-	if (name == NULL) {
-		GPU_LOG(ERR, "attach device without a name");
-		rte_errno = EINVAL;
-		return NULL;
-	}
-
-	/* implicit initialization of library before adding first device */
-	if (gpus == NULL && rte_gpu_init(RTE_GPU_DEFAULT_MAX) < 0)
-		return NULL;
-
-	/* initialize shared memory before adding first device */
-	if (gpu_shared_mem == NULL && gpu_shared_mem_init() < 0)
-		return NULL;
-
-	for (dev_id = 0; dev_id < gpu_max; dev_id++) {
-		shared_dev = &gpu_shared_mem->gpus[dev_id];
-		if (strncmp(name, shared_dev->name, RTE_DEV_NAME_MAX_LEN) == 0)
-			break;
-	}
-	if (dev_id >= gpu_max) {
-		GPU_LOG(ERR, "device with name %s not found", name);
-		rte_errno = ENOENT;
-		return NULL;
-	}
-	dev = &gpus[dev_id];
-	memset(dev, 0, sizeof(*dev));
-
-	TAILQ_INIT(&dev->callbacks);
-	dev->mpshared = shared_dev;
-	rte_atomic_fetch_add_explicit(&dev->mpshared->process_refcnt, 1, rte_memory_order_relaxed);
-
-	gpu_count++;
-	GPU_LOG(DEBUG, "attached device %s (id %d) of total %d",
-			name, dev_id, gpu_count);
-	return dev;
-}
-
 RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_gpu_add_child, 21.11)
 int16_t
 rte_gpu_add_child(const char *name, int16_t parent, uint64_t child_context)
diff --git a/lib/gpudev/gpudev_driver.h b/lib/gpudev/gpudev_driver.h
index 3f06bf89f0..7a569beb67 100644
--- a/lib/gpudev/gpudev_driver.h
+++ b/lib/gpudev/gpudev_driver.h
@@ -94,9 +94,6 @@ struct rte_gpu *rte_gpu_get_by_name(const char *name);
 __rte_internal
 struct rte_gpu *rte_gpu_allocate(const char *name);
 
-/* First step of initialization in secondary process. */
-struct rte_gpu *rte_gpu_attach(const char *name);
-
 /* Last step of initialization. */
 __rte_internal
 void rte_gpu_complete_new(struct rte_gpu *dev);
-- 
2.53.0

