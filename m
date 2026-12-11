Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40877606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IbOni7En
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3863542EA5;
	Fri, 11 Dec 2026 19:48:56 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id DA63742DC7
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:48 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso581203b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014927;
 x=1797619727; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9pUooY53uVCZKwfNU+Z6JvuiVGmSX+iquVmxesHbs5Y=;
 b=IbOni7En9CuYZqaj16eTtSax+vvNYuWns6L/hqtXpmA8DX5QP32wk0zL4eUI/k5OhS
 bJrVI8xlLphHXOclqfusHKfZFX8XU3yL46UgLBAZESUBf4ZbDr7pNnH/gyTUUzF9d030
 e3Lfu6FXsJACx6RI4qKLM1X1Z69wCLCvTMNWdtkvLPvTr6zrNWAogVRIbjqqqWX2MC8h
 hFXJTvKMUnEvVFd4xQxoQnoJfgkb9PK/M+WErymSMlATBj1lRabpoBFca+krkG1GjRLB
 Td+1suUOEGjtSxLDq0W04Qm8jW2WcxcfQ8BYuV/AJEQn3XMGn4gbmohlBjgYkjE5llak
 XiNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014927; x=1797619727;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9pUooY53uVCZKwfNU+Z6JvuiVGmSX+iquVmxesHbs5Y=;
 b=hSjRnDA+L2xPe6pBTZ1pOV+9uZ7BeJTs7tEa0m30ZNGg1hCZQyJw56a//L/m9U20+/
 +2DnCi2ReUga4EfxJmUngHpou8KfzbmMbqqXBVgfYWjJKoV2QLnGqYgRSuRBe2yb+9It
 yf+28N/b1m+yv1VVsAgW9JEwUHjNrD3Z46kDnWV6tMs/egIJ608Q2aKvLGEJJ+1g+Iy1
 2J+s4EcgVpRLxBkbTaSClM+1MHTnYXEcMSLlUvZ53DG8p9K800C/bM5ibGZucuzKCmzh
 zworzvQ2dgXRRuY+dARkMfz5lkEl/8oHsYsWWht4TRIV3UgVp/qfUxRSjW4m43THkWm+
 NThg==
X-Gm-Message-State: AB4q+uEShBFuksjhH18HUWxndLkaoz68WdRoyNUtqfEuRbBAhSjFego0
 Hu5mJ+3jn5Lm6g08/LsfhZVwQ/vuDAZkmvdbaknBOCW/7MS32hycy00Iy3dz+AZSFqJpKiGFEUC
 pARPhf7M=
X-Gm-Gg: AZFdTZeedWjyosktBffDGVDAx5K8jAugonz1apEWPnI9AQmquzeIv28BN12Pw+5OzZk
 sA4thWytodC4FYiqERkyEWEZt0QokPUv7lg9CAf9R/aTT2q1g9c2fGjuzwKjioMtVaLveyHsKpK
 XoMB1nSTTfQJOxJrJR+TGrd0HC1+9ww4rdP3cVv8bnfHS/UO82m2a7V9B27O1XcnZoCtqzaay2p
 ioLrEM2cikWVeUcKi9GAO124QbIo1VK8j1vIO3fQ50XMwAjPWJwQmRlXjWMns5o62XFTxPi1b10
 74VONRxX51UMCrp5VDDAsptQ2tz7XFdRan5/hMre9JRpqh9KeDi9mrwBVleshkd4ZYrop2QqLs3
 TmkW4b3hRs62Gg3q/5vyzf6eysJYqtnIdo5kEfGGSL3ltd8FLj6Jl8rN/ZU0bQ9OaGks7jbw4aU
 R1J6BUHMYRv+dPCPyquyJfKIAWy0fMxIwjUXypP7tI3O1OiJ06Rvn2ntVwIp2sXp2m9R+DRnYrW
 Ye9vBSfTfrzTuNJhIO70FvD5b1kRAigPgNfcHYgUvgbf6j+Ckif4wgVz3FwBCaivJn2TD0kyFQs
 NLlfOgXqoiYhkEf54BEDLAtb4fBfb+T+DF/cNiG+44z+ibSGJvNHDqlte2jMRT6qZZgg0w==
X-Received: by 2002:a05:6a00:3c8a:b0:89f:37a0:b2cb with SMTP id
 d2e1a72fcca58-8e7c8c50f2amr3589972b3a.49.1797014927418; 
 Fri, 11 Dec 2026 10:48:47 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:47 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Kevin Laatz <kevin.laatz@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v7 18/69] dma/skeleton: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:33 -0800
Message-ID: <20261211184829.1063545-19-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

The lcore argument is converted with atoi(), which validates nothing:
a malformed value such as "abc" becomes zero, and the range check that
follows only catches a value which happens to land outside it.

Use rte_kvargs_to_int() with the lcore range, and log the key and the
range when it does not fit.

The parsing function returns void and probe does not fail on a bad
argument, which is left alone here: an unusable lcore still falls back
to the default. Only the "Parse lcore_id" message is now skipped when
the conversion failed, since it reported a value which had not been
parsed at all.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/dma/skeleton/skeleton_dmadev.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/skeleton/skeleton_dmadev.c b/drivers/dma/skeleton/skeleton_dmadev.c
index e287802eb9..44158d5a7f 100644
--- a/drivers/dma/skeleton/skeleton_dmadev.c
+++ b/drivers/dma/skeleton/skeleton_dmadev.c
@@ -638,19 +638,24 @@ skeldma_destroy(const char *name)
 }
 
 static int
-skeldma_parse_lcore(const char *key __rte_unused,
+skeldma_parse_lcore(const char *key,
 		    const char *value,
 		    void *opaque)
 {
-	int lcore_id;
+	int64_t lcore_id;
+	int ret;
 
-	if (value == NULL || opaque == NULL)
+	if (opaque == NULL)
 		return -EINVAL;
 
-	lcore_id = atoi(value);
-	if (lcore_id >= 0 && lcore_id < RTE_MAX_LCORE)
-		*(int *)opaque = lcore_id;
+	ret = rte_kvargs_to_int(value, 0, RTE_MAX_LCORE - 1, &lcore_id);
+	if (ret < 0) {
+		SKELDMA_LOG(ERR, "Invalid %s, must be 0..%u", key,
+			    RTE_MAX_LCORE - 1);
+		return ret;
+	}
 
+	*(int *)opaque = lcore_id;
 	return 0;
 }
 
@@ -673,9 +678,9 @@ skeldma_parse_vdev_args(struct rte_vdev_device *vdev, int *lcore_id)
 	if (!kvlist)
 		return;
 
-	(void)rte_kvargs_process(kvlist, SKELDMA_ARG_LCORE,
-				 skeldma_parse_lcore, lcore_id);
-	SKELDMA_LOG(INFO, "Parse lcore_id = %d", *lcore_id);
+	if (rte_kvargs_process(kvlist, SKELDMA_ARG_LCORE,
+			       skeldma_parse_lcore, lcore_id) == 0)
+		SKELDMA_LOG(INFO, "Parse lcore_id = %d", *lcore_id);
 
 	rte_kvargs_free(kvlist);
 }
-- 
2.53.0

