Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97275606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iTFWDlTT
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DEEE842E72;
	Sat,  5 Dec 2026 21:53:38 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id D562242E68
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:36 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so1441938a91.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504015;
 x=1797108815; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RrebAgMqDOr/jVMFCuTxgMbH6qmTQldzzkvHNgCrhKA=;
 b=iTFWDlTTErJbNB7dD2Z+zY0wHNzkZeE9Huc3aBGgN0S/3d/pFQbDr1Q9BHqmRKflXs
 glYsPXYuz7gioxb3NUiNA9jJXcctrzzIA/u/wG87V6X9HLKio+mwB+b4b8urQLYndHGH
 BbngH5TTJc+kBkyjboi0SSaquDsOdvqLkUFprnzsKjexnNTZAuN33q90z8Z47S1qjd0Y
 8zSyW6pG9plxbluZpOV3HK9tNJmUlUITF2BCZM/N/sOBrrFUaA8n+xRQKneJv2iTGG32
 Ab7V0cGVtkdYNIFlAhoPhvu5CJ/9veuXKdNswCNhXXEf/TUKMD2Ft4kHcA2k6C8gM7SF
 tlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504015; x=1797108815;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RrebAgMqDOr/jVMFCuTxgMbH6qmTQldzzkvHNgCrhKA=;
 b=bkZY1cOA+HVozeq07QHnGe2ui2OvMd3EatN8Tbcnrwa0OjWGk/ZQCbum6ugVk7nuje
 Pn5FvYsIyfT1/E6CayKKQ1Bz1sMw1f6pXkllcxwSDTrcv0Grcy/2oqJ0OPD1+TnKiTfJ
 Ouf6ya+5rEzHLOc2aPGL5s6k4Pyd4Lf0CLcXKxmVtMnX68+XTqobcXl+Od0lYXIWY2iz
 INwb04iqbokfyh1A3CyVZr7puU+aCIL2Feb43eBe+d8ynWQz56eV5URnIdhXKDvHgynu
 V/9aQAopvpaniEGGnDbqlGs3gQIMLpSPP/RPd61/YVFwP19UCPnX/lIV3DOmBnnuNU3A
 2lTw==
X-Gm-Message-State: AB4q+uGENqv5F0vt/XGnay/0HDyqiS7ogTL3msU/thoo/u8hK/WVUary
 bJeQBPdDDD+0pLq2wjcvf+bV2GzX4od36HeLi0K4R23gMokzH+R2Brq2+qizuUj8mF5pp94qhs9
 1KHsR
X-Gm-Gg: AZFdTZfinzN1SQXnDreZA+igPYe6C4FTFK9VMkF6GFxkSSBIv8O1iyWJWRFX+zOVIim
 RSP7iQsKIqHn/jfOf/H/xTuaQuF8cDEfqt+7XChSgc21u2/27mssp8QsmGS24zccr2QtERiB8W8
 Pl37CkfBX5ZUgYeHJ1nZz6jX2vHSuD53qBjI9DnJhCJNJpAZUXdK8wlv8eEk06lheFoABbMArVT
 YzBGupTfYVnBRwdIGXWXzc53a8P1QyJuvGUU8Ag02AVXKg3FvU/I/vjYFjlq8FZZQH/Uh7cd4hJ
 vLtC4aUVuCG9usRhLKA+0EAW2sdgSoxLSIv7/4Dw/g7OpVMuTn7u7gN9WNLgL/hkPwy8M+TVqrB
 jeolKYzrq54QnqBoLcerruBFtUaAioX/EPP7qYW1QO1QJ3UNP8Zb6H7kCrFDDL7KFgnBj+2KmBl
 oPMcx2f4Uy6++IKbQqpNwsQZdoFiEZq7SpwNsd0ynuBrB7QewrnpJlx2pYbS0Ca+iWbxSqflouE
 Iz+w9INjL0xyMFLUSQTAbH7N6FKGIkVRDUEc9iKk6cUftH4PIew9TzWQmnsD7jluIVe08zNfFGq
 CdBuwy1o7mMLoMaOVoW/+MxwYUiiWeQWtVUmNtN2z3/wgcx1CX8EgWI7t4Xoay5n5g3U
X-Received: by 2002:a17:90b:4c50:b0:3ad:ce24:acfa with SMTP id
 98e67ed59e1d1-3b5e063eb70mr5714776a91.20.1796504015346; 
 Sat, 05 Dec 2026 12:53:35 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:35 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v5 62/68] dma/hisi_acc: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:33 -0800
Message-ID: <20261205205221.1131118-63-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

