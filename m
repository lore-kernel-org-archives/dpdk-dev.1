Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7F960A5BCA
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gtzY3Zqz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E76BE42E02;
	Sat,  5 Dec 2026 07:26:51 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id F1CEC42DA6
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:45 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso889595a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452004;
 x=1797056804; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RrebAgMqDOr/jVMFCuTxgMbH6qmTQldzzkvHNgCrhKA=;
 b=gtzY3ZqzSj0C2C8NNPz8nZIiBFiCK7ASyu/0KCRmGXE8rEuz/Y4xNoPPbIhEqoUsF4
 WDS1G7bRt9v5AY2IPNlGkW98oaYudK5BDpLx90PvQqWKTCWTQA0FPfjfPofichxbTnxi
 5loEkahrqtBgc6skSVNjQqEcwKtbMqwoA2lcB/Loqchzke08TayggE1JcKIWAlRGvFYc
 KKrJSHL6YtvaOWlUC2jdveYqNoIkNRIh1lYKrNlJjrtW/uOEB/TngZxeMkEnmtaAkrzf
 ipjtc2K9qf8kQnig+d5FUEIN9zuoKxRIxHdgweSKCs7IJoR4LjmJdcih50z/pcTqDsF7
 pWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452004; x=1797056804;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RrebAgMqDOr/jVMFCuTxgMbH6qmTQldzzkvHNgCrhKA=;
 b=KTIp1Usq5mrL+85plHms8aHb2yPXqCjUzPrWvca1sC5kyombWcKzTNRqpeII1VeviB
 uhh79hseu7BRpZI+kEORp7qwtd2y6FmDqDws/TzqedysTRijEwpxXx6MKnRVRdTjhVA+
 Xj3srW0unE8OoWg1BfAftuBpaE/4pZI+FssZ/rCMgqsF1fNL5Ms2D6AQl4osWj5o6UUL
 xNycluOJ3B3FxaBEaBJpjE5uv3A8Ku2I5pcwt+cAfpnXHRmPP6IMriEA/K0frC2gc+29
 196xyC1+5Tvc+84cvXnOICd3RWVzdz2eg4okLZe6k3gJEq1zgp0aInEvU0oNrJIZHSnA
 rDBA==
X-Gm-Message-State: AB4q+uGIqbM33I/mgpDGwZUYRQpDIlwI7EguZxDFphPTW+RtX0ZX+cbq
 6c9Z1EN56eVkJCIjl6rYlHiWdsRMcC6UHRvep0OC0035CZXl3173icGHV6To109M6hk5GCJlOvr
 tB0MB
X-Gm-Gg: AZFdTZfIX6wH9cAE/qEFPyA3EFXFWM15A03uhg4RdaI4aiD2gguiiMTktHJ4DzriNIJ
 POGMfGxG6nJ3Idg0CTX4L2yjcqahYxoUlMjo+aKrY7C0RK/LzSoQhabJF7X0qSV138Byx5nB0u+
 bWaP+vu9g7vsTOZyW9Wld7wJNv1Ekf8PMFufbcBbcIpE5dIuUmOWIAum28l//DaQcufMbM0JGtZ
 u4w1AswX+0zwbK3r8giltLH3CWyvy9KxbjINjNb3pvfOLC3guslhZDz0ZCZ+59RWWYEbsiBqgAD
 7vnMIqjazIPY/VwYNBFeelbDxbmLNKoZZ5eIGWV55FRbUDsEmYfNA4NYQm+OmfivWLgboNVl8HL
 ibS8fAHfUb0uOh04gOHRREELyjaF/seDQHLObXTxrIQspgo9/R9WYopzLtCsMZ9/iEzw+26ZWhi
 b+rWPcl3JnhYylrcdAJ0kufAyLxpl73bYliaJz5wjwExs2e/MswI5AaPnFZrPWrKxrkJnl9O05H
 VYlMaVRpBCt9npbJ+VbTqy6tPfJzwrzW0gxcrL0DP+Qfx20EHumJFROxhyDEcGWULGXRskqZ6n/
 Ok5PPiuDrMv/jcJUgNiBD3DKKRGWtfwm6Xu1EJzW8L1W4aU2Grs2hFY7xrobkkq7lgZ7P8wgWif
 YA+Zvgnkq9sQFAQ==
X-Received: by 2002:a17:90b:55c8:b0:3b0:92b2:2e74 with SMTP id
 98e67ed59e1d1-3b5e064d8b5mr3395662a91.62.1796452004477; 
 Fri, 04 Dec 2026 22:26:44 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v4 62/68] dma/hisi_acc: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:39 -0800
Message-ID: <20261205062551.19553-63-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

hacc_dma_parse_queues() open codes the errno and end pointer checks the
helper performs. A queue count of zero is rejected by making one the
minimum of the accepted range, as before.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/dma/hisi_acc/hisi_acc_dmadev.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/dma/hisi_acc/hisi_acc_dmadev.c b/drivers/dma/hisi_acc/hisi_acc_dmadev.c
index 196aaadc05..7db93852a3 100644
--- a/drivers/dma/hisi_acc/hisi_acc_dmadev.c
+++ b/drivers/dma/hisi_acc/hisi_acc_dmadev.c
@@ -660,13 +660,10 @@ hacc_dma_parse_queues(const char *key, const char *value, void *extra_args)
 {
 	struct hacc_dma_config *config = extra_args;
 	uint64_t val;
-	char *end;
 
 	RTE_SET_USED(key);
 
-	errno = 0;
-	val = strtoull(value, &end, 0);
-	if (errno == ERANGE || value == end || *end != '\0' || val == 0) {
+	if (rte_kvargs_to_uint(value, 1, UINT64_MAX, &val) < 0) {
 		HACC_DMA_LOG(ERR, "%s invalid queues! set to default one queue!",
 			    config->dev->name);
 		config->queues = HACC_DMA_DEFAULT_QUEUES;
-- 
2.53.0

