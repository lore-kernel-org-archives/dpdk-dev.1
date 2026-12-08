Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF96F606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BC6ZPOex
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 91BF142D2B;
	Wed,  9 Dec 2026 00:04:18 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id E419D42D2B
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:17 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so2138765ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771056;
 x=1797375856; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9pUooY53uVCZKwfNU+Z6JvuiVGmSX+iquVmxesHbs5Y=;
 b=BC6ZPOexNlhL1/SAWaDphjyuhRhQg6OvY43Bwr4Bqq9w1Nx4Xl2NZFk3z+T5C+XR6q
 Omaafy+gGK6SATYnlHD3H3l+LiOGuUTbxKftqI9k4M8FM7bZLxF9Y3+zIMW/7emMRE1o
 bkiqNKUXfY7xMbXY2G5wqOqZ/bimxa2rCo22GR91IWhfrm/xTFQ0NiOWQZ/ZLUSPoAIh
 RwyvAJixJUSReVAYpFWfdwaOzJ3niCdjAzy6QV2QAhooPdaBDbZf4dXwqv+QYCnPgMTy
 te31vE/BNUEqAbs5mCrtd0VSTDA4YOXKjBU7/Y2Fsw5dCE/NiInktzyEs6SA2pFiegFk
 F25Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771056; x=1797375856;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9pUooY53uVCZKwfNU+Z6JvuiVGmSX+iquVmxesHbs5Y=;
 b=eYihAVgv3iALnq2Dmr5xRrcbnQ1KNPVf84q9RaDxjiEQuEiIKRa3EvA1+jQPqkRsK2
 +Ubzn724ePHXUSkrqtyXv8VE3UXWskapvgEld8Xa3fG4y/mz19SQNTd8OHs0zS2raCLr
 l9kmNFX/Y5oLOULNA6vjMCZReoD9elvDVDtKxPT/lNa4sR5RwRS/ghjBhvicJRE5fvGR
 3FQ8oIFQzobgClH04thFP38Qw5TfHtfY1OqWOrOEVLZOi1InT7n1kzjyp6PSqC/xnX0z
 u3thJIs7aLKsOMbkzdo8lIHxpg+9PsPA90P/rjlYbueBS4taI+r2WZ81de/VXSkSbh67
 /fRQ==
X-Gm-Message-State: AB4q+uE6lZy8KY33Zvbj4PCTHY3nHatm7r4Siq02NCj3joRZR/5qgy1q
 Ws23lSrPx1pJn++v82oD8NZ+Jcq2wPJwGox23h8OcBqO4PK5KcNcjb4/Ro6YzA0XolxNIj8qSFj
 o6oEkIXk=
X-Gm-Gg: AZFdTZeuMZC/P0IwhdAO28pJO+nkPBMXCc8Hev1566qAeJOWIrsYvm5YdPTJm0ZsTE8
 l8DVgKc9lRWg+SLMca5nMKjsUFjpkYtmAiG2MHJrCnKPCLgwUd45TE/TI2l+P68SfN4WYiwdwGu
 NxtXqG96SKt8vB79+oo5F0emG7z770utZw9JMrttVEoRTPhnEUvGvh2UDLAl18UHanFnop/1o9D
 hATY2yEckKaguZhRlQs2+F57PbdcpTgZ5F0ilHzDEzZOo4+YaC/SsNmkRX3ZY+DALBzt7lxpnor
 Y3Vvl2WT/FrdTJoZNF07dOUbOmKK9SszJZ7N/j2QZ/+v26TRAUI7aErwzINjTuPHB8A6YHdFI1R
 gatsu9nm3aNR0m+A11AloEijn/IbCnawXwNDmwfT5JBGCc9x5C81sieHLCf4a4EbY9uQYbmr5Rw
 yCXZPFsCCl8h/t/MIBDRiEI24kzsq15zNb66TDqYGlQtDIrgpueJdiR4j3Y1pIQW7FeSOklE7MV
 rTV8QX9RUy4iKX/r6xViwNzmKufchEy4klTPJtFRKEpQUY6v7fs3tR7kJabhuDTQCK9a2IMcnUJ
 Zot2O4H9xeb1K5y60t9LlYVScNB55NoA2+UfXLPX7qZuCECPTtpQcxSQ3qzD/Eqe850L
X-Received: by 2002:a17:903:388d:b0:2f0:3e5f:2a18 with SMTP id
 d9443c01a7336-2f42c549fa1mr7355655ad.39.1796771056438; 
 Tue, 08 Dec 2026 15:04:16 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:15 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Kevin Laatz <kevin.laatz@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v6 17/68] dma/skeleton: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:01 -0800
Message-ID: <20261208230338.1352062-18-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

