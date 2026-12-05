Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A82606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uS70b67F
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DD91941143;
	Sat,  5 Dec 2026 21:52:48 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id E649F40DC9
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:46 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8b5e5e64494so1168328b3a.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503965;
 x=1797108765; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IhRq59k12zTMRFLNUpvq0zS183zGa3EeTpW/mN/RCwg=;
 b=uS70b67FxqYRMGzIEYXvSYuvdNydct2Uor73m4MQ73wIwpXO5rSfKF0uY6z4jPeIzL
 UyGI9+7N+wQwYUuBcSRh1Eecd6RzQpYMFJdKtvmoGAEthr1/zTRBnv12CoxD8oPjcff8
 tEvNicjjsFnFZ6d0HEcY74fQ0mu1IvHDer1N1uenuraQzFpCUhHeczPgVBirZRcCQZur
 XDACHSbRdK36er+pzQRtJwSYKqgb1oZ8DYpAGUM3NX6NMGXmFdrQV65jhhRmANR0q4Td
 IACGsYvdiKR1oarBFB8gO3fZMgiToe8OJkEF7WrV0s9e7Ha5mSGhk1mmIobcYJ8wsL7e
 7xbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503965; x=1797108765;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IhRq59k12zTMRFLNUpvq0zS183zGa3EeTpW/mN/RCwg=;
 b=GqmFm0KmaC6zrJAvIUq9OG/r5xwTzImBizBteDFbO2cJj0Hj07uWRJy7EyPozocoxA
 ZZlbvHphrhFYzEep780GvLvZLBQDZ18RWYZHXjlX/mat69TRtl/XaFtvGe4amLIyFto/
 /jMnUaQeaVWZz72pUy1pEn3f77/MQXnGjm2lcxpdOvrH7nANmc7jCrxP7R8cOxmDNN+D
 XFcG+Szefir9458Mluln+oLIBoCRd4FIoy3Y43JXzMh2eV+6Uh1ICSL63A2jEQyffmGS
 YRHdzttt5mXTzih1t340uaEIXlLYr/FdTQsZ5Kr4sRxjCgziCAu4IA6vvaXOy6ehGlMF
 TToA==
X-Gm-Message-State: AB4q+uHjKruDVyl2KQf+19tfdzqbqKTO7zt5pB6xRuhpAxQ4B6q63uAs
 cbxiZh1fRMMNISse0+N4Pg6CFtBrBRnbHir+qJES+sYS/JMoYfRc1p8yOlIpWD2D+LkXOi1zrBT
 b2s12raM=
X-Gm-Gg: AZFdTZeYs0n48fT6ydXF5N+/ppadnh0qqd54jHKQgFXp5Ro3NezLx4sv7Mdu6RdpeuP
 mosRtQl6ScTm4MZYEP2os+99I3GK0tnS806wr6X8NdioChZCAw5TuliOnblIWkzhAEjoZAaruH8
 u9xjvv3nEssY/TT1yD9lEySKh8RUEAMwJh2CARqeDT12viVmNi+7qhxt61AbZTtpq1ksvrYV4yW
 hXuum62SLIF8COZlyEhuuyoOg9GQh+Xo1u1sp7oSrWE9F2iDFh81e3R2LQhKTUqYbduhx3HF2uw
 4P+mi30lNg7AWWJVYVM3fLiU1MsE0AQfOIZ/D8v0se43xnH4C+NIBIE3Od1i+1tY1wV6gD2gy4m
 aXKYlWPlcpMu0SSA83V4QQP/5yVLTriaTQpoJLYBsTuy3TIOsFrNc/Do65ywLwshpcXdENBCEZ0
 oOdlZ8UHBk+xBRRx0LIIpS0j8rZvqFu21MQR/fBwaols4OM7FIUQu7z6e2sfjCxvt/5gAUibpjD
 EDl+YJZOq+RQ5MDDX+Kq4Mb+YORFXNkVPBQPIU4UmRfa0QfvcEhyi9BZbJgRBf+8zWyKkuZxfPT
 xEe+iaJeAYoH3FZKU77boEoVSes3dP+uVTZ843bbZ0AN4GjycpiGVYKsQ5e+1xNv+dOR
X-Received: by 2002:a17:90a:d64e:b0:3b0:a831:5acc with SMTP id
 98e67ed59e1d1-3b5e062337cmr5401970a91.42.1796503965401; 
 Sat, 05 Dec 2026 12:52:45 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>,
 Kevin Laatz <kevin.laatz@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v5 17/68] dma/skeleton: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:48 -0800
Message-ID: <20261205205221.1131118-18-stephen@networkplumber.org>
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

