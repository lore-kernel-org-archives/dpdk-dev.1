Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200FA606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H+lA+PvL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 14B5741060;
	Sat,  5 Dec 2026 07:26:13 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id DC23840E72
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:08 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so875756b3a.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451967;
 x=1797056767; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IhRq59k12zTMRFLNUpvq0zS183zGa3EeTpW/mN/RCwg=;
 b=H+lA+PvLDTRzL7awq7nHJhOktY3AWrySJ/6ZbzhHk0NQTnNtssPyQ/CBsmQZIXF+be
 8FgFAQDe+rAAoOCSwL+raDSDYvZaFZbqG9XyIdGSxKj6j64TdDmohHAwO1MVLTr/v8Fo
 SJ2x7UqsqCCNenJlgumQMsti1WfpAMTBWMlvxAsPrMdaf51h1uRKygtWFDlqej1XJV5Z
 JljSo3HcrBi+mOZT0ECn0esLTH38NR8WlEUDm1AmULKdWDEeLSJlnbaepwv785ZMnL8L
 7ySG7k65tLEQ+O+9htKWaX+5EINVirn+IS41lTqok9n7sLtQuO8M50uouewc3kqqowS3
 V2Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451967; x=1797056767;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IhRq59k12zTMRFLNUpvq0zS183zGa3EeTpW/mN/RCwg=;
 b=0Lotk+HzjEd1ZdDkmwhPY9VyGDbSjNIfSTM9ZhnleUZQ7DIIqDDzGVP/di8pIt5vnb
 leDs0kkR5hH0UvUWYJ1hElYXpL55VkgKCHLidy68tb3KjkuXiOqMwwq21wtI1thm+f2A
 CoW/bYoH5Jy9VE/fhbqEYSvfCpOlVB4yney83OjHSASKlJyzLhx4ukgemLbfKKvmxvhS
 UJIwgebJf5itJFlM7fpEIl9cEPfI0L4WaLOTzI7MFmFcAfL2u6TJ6HITWWTDXiCM6LkQ
 fyk6QEE5eq4iRKJib8wD6miZLeWmzQC02BNHEgM9kO+j/s8TpwUd22lNeCtplTK2q03/
 2Hzw==
X-Gm-Message-State: AB4q+uEMDdPM7/PG7PWsXTKHDDamLMgiO0qICDLEPbJFdvaylTVr/nGB
 6KrNykGm908fyejMBk8InYOqFnILmcaeIeeacQHbT648itsuixOUW6mVb4W25zQC+blr4R25ji6
 QpD+/lN8=
X-Gm-Gg: AZFdTZfYqtKq4L7f5sUU5TynkCaQ6scMLuZ523shnDUatsNtf2jG+bgkhLc/GNZn4Xx
 tXMbUtuTkJj5NnzN80vTo36ZI1vTYvbpE9It7KHhw20jLwzi9Dt96PhufDs+sutJkgRpxiGw1Ct
 rKa5HnKm+eXIR56fvZfWI82g2jE3IRWqPMShXXShgpLLB2cywtINyg+D0iMHSgp96qwac9qRFmH
 OMlav3NkqS4Io18I9DTsX0mIh0tBWh3GQqpG2EI3j3rucid4xvsNXYDdUInxBh7lmIHuKtLxKgK
 wxe9zgg1S3ttqsYYU4DyOp6NS2liTb93sUjcXe6fp6M+etgfbZzrV24a2fhPH6AlOvYE0WGSNMw
 +SfT5bXDZFS/uxoM/7UHyVaR99TOCgl97vT099H8efHCoX4PTq8Vu/AJ9+Wwdc5sENO9y61sQCp
 3XsyQKpFjnGZL/XvAv8JdRLSa0nF7mgt/nYsXe4ze1ffoaVUZYOIe6P5s6dc1jrSMICq5HjbIkC
 jsyIsEzyozHhS31FoFpBYgvpggDwOE7ugjR9kgcibF1zzqENxruv3wiMjXir6HAozo5DrfHGWm8
 z2jzflQ4/E1j8tCAfFngXWGxO3WXTrHF9KIOlioRU2uC9u2B6JH4Mu4TSQobKiAOORJa8x21g8y
 Ea+l26KKl174C0w==
X-Received: by 2002:a17:90b:56cf:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b5e061a0d4mr3640398a91.12.1796451967377; 
 Fri, 04 Dec 2026 22:26:07 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Kevin Laatz <kevin.laatz@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v4 17/68] dma/skeleton: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:54 -0800
Message-ID: <20261205062551.19553-18-stephen@networkplumber.org>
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

