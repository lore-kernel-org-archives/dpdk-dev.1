Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA5A606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VrTDO6g5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 74FE742EF1;
	Wed,  9 Dec 2026 00:05:19 +0100 (CET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 13EB442EF1
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:18 +0100 (CET)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f037bc348dso2866595ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771116;
 x=1797375916; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lm7aADYFVgHQ887edQ0CjpiJw+vF9ZXPORHf8ANgbyE=;
 b=VrTDO6g5/GElsERUgeSGzgT6o1HRrGsImB7MysF7zSpv+aJYfw+Z4cKZfaBarJ2npB
 ep8oWbWzk13woVThOqxraS78vpw5v6KJfD9LYB2xmT5HUtauuuOEJOBDXl3YrCofM/lQ
 vLSxGwvq2gBOAHib7iAb2Yako5jqZXgzv9+Z+93H+X36UvnKfKp6pNaLQBEq2dXAEoee
 9e9TAqvLOhqJiQHQPmjr4fNQ0Xkpq/o7Lk8ly8WwOSd2lEtSme6ESZsPD6YF2ZV6WNOK
 uNYgWl422POHeqjgRQtXBq24zfJPY+bAHKdT/7odfyW/ZeRtJyB1aok7O13qODLILS0c
 O62w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771116; x=1797375916;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lm7aADYFVgHQ887edQ0CjpiJw+vF9ZXPORHf8ANgbyE=;
 b=dG/rrircxk8CJ+kZnxQgy08GvH1aoXGrbtlNcJ18ISmHJCYyujv98ltXNf1dAkm1/y
 CtAcV0Mq8+gvMSK5MUZoyl9WDm7DuhoMiaF1EsXRZdLFHUjR/bwBGa+xq9ukLmP/o6M1
 z29+1GRoX0NzmwBQZxpqkCFhNYPlNZsUtPcDwbK3vcqaz7pUGsa5pAADX4yQkxATFruF
 TOJJ2NlwDEoDrFPOLzIksSVjdm/Bs8IQGMAVPDLtCll4i/RQiQZYFYab4R6CRmQ290Ap
 fX1Z4bqFi6LKAAoQe5Bk85Ar7zoA/lA3XBHl+HS9KujBSIDDsaz0ivOzIw63RJfyOUWb
 CzSQ==
X-Gm-Message-State: AB4q+uES+Ay4xNxwN2MW+6UnPZy12UdzWptu/5Yis4Lnggi5KJwnfVZ9
 6Jik5D1FyFR7oEIsk6SJkgEhMTxhCVkgKMC1xgQcbb5dBdj7LnmxC5msXR1yYSmUokIYD0xFZT7
 QHvjnTH8=
X-Gm-Gg: AZFdTZdCltewqFj2uP11u53lLYzflt3OZ7DlHqmAz3c5MGKXG8/qUGkVDpINeXZwiHk
 7ow8MXUJ6uI6gkLcJ9Bc4Kehobw6VPd87LL0r2OAV93Gv7b/xvlIwZBcFaMDiYVOcfiPYL5LT6e
 eINlj+Z8qOY3ubZ6lKtiNnX5Z9tqc4RHnuyfzmUS/RwTmg6oLUwvxAbRHTtJrk1e79Ig7nQr/Bx
 pDwaUU//dUEf4wfS7zZPpOPKFl34tx6xsv/uWfyci+DXs4Z7vDnHJP0WU1mOitPY65saf9VEtO2
 pJG1yv4uI9hXlgoJBkIbhvFHRvwPIWvzofAEgFJEXFpkNpRPiMWPVHRX2uozOCgprJJA/jqy4b1
 67IvLAARUm26tpPGWU9DaYaUVm2WU2e+HcBEeqq+2VX3T3OVrvmwSMwUJZDCYTWdHa5MRvkdZg3
 ub3smK4a0iRGHI7Cgp3l+mxdpuzAXAKbcmvPorah3kp9KDAIxhplIp1S0mig047nT8cIh0vFN1F
 vVRzJY4roVfWB6Oj4ovT8Xl9uhL36X8rDFmv4+8+4XdJasFr/HfVOZi2uUdsbxYxHD08SepU5kN
 EBl+YhPCJxMQivWowXoU7n9DiiKZWKheAVTACah/n2JBAgDO5XSThmnq5kvljT1BVv+ITkyUyro
 t5sooAPmQgS8NXw==
X-Received: by 2002:a17:902:d541:b0:2ef:f2b9:d1ea with SMTP id
 d9443c01a7336-2f42c55f57emr7712495ad.39.1796771116598; 
 Tue, 08 Dec 2026 15:05:16 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:15 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v6 62/68] dma/hisi_acc: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:46 -0800
Message-ID: <20261208230338.1352062-63-stephen@networkplumber.org>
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

hacc_dma_parse_queues() open codes the errno and end pointer checks the
helper performs. A queue count of zero is rejected by making one the
minimum of the accepted range, as before.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Chengwen Feng <fengchengwen@huawei.com>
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

