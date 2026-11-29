Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110FC606A325
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RX5IYfI2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 80E2A406A2;
	Sun, 29 Nov 2026 21:50:21 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 26FE94064C
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:18 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b413997581so6810951a91.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985416;
 x=1796590216; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5MPM4c70u3Kpgy9S1BPxbN/m79BQeTTQJIqCNu6armA=;
 b=RX5IYfI2SmMCG4+hO6f+UzfMNnLtw/KraiOWG0I5DL/7O9/1dMu87jZxoIaTkRywR/
 IXd+hYRhyA1xPlVuY3PYR6op7qTrMQyB8xfPyQQmVIY44xFjED1RsO47+uTDnYnF7G21
 ialK7ZLA/b7T1kmad0tEk20oMiaDXe3EKhZJtFpQ+ZZ9OPq2mMAcI7L35KmWIpV+gpeZ
 v3uqPwkdPBSLfEgCvKm/OdayQjrVs9vWjGAiRVEHcYRup/SenQw+I0NpeuHqr3kBVFvL
 Twup7TtflBq0zH6k1fFzu6hD8djzatrE44PLWXrPdnSKEoACnF/bGgEIyHIphSKWjqkP
 jmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985416; x=1796590216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5MPM4c70u3Kpgy9S1BPxbN/m79BQeTTQJIqCNu6armA=;
 b=S73ndyMDg2CQ+Mc2kb1QDS0hVYDtKVI8MXFI/eiewf5is6BenzmNxWz1VJr56cVlCn
 rqwDFom+tVuLRQ1d4OH32RHgHqgZouCoQy6HfU0NZp3A/iVUNBh37yNMg6x+Snev4WEW
 TCWdTra20/6ddmETOUlat0DKc6qQq1sFI/2nLM8a4gY8h8PrTSQBzUWg7JYpBO8gdfjB
 09v3VrLrtc4yA68QnKJ4eHD0cIpRiBd6pOfCJxFMVYZB1j/xNMVZ/VsSgcfPfZ3ZDOFX
 x1vzUcq3bQZH6H6IKogD4R1NipYv5jr+fZIiVJ+iPXzvlPGpBbjQFRW5059PvYBd87kE
 KgIA==
X-Gm-Message-State: APuU4Z+DlsaQO4/+RxwD5qUCTZZQ+VLiwWCjfknDyTzoxr+wB77HSyoB
 JUZj0ANATFhgAnPFyoyiDHCcjNagKQkQlye7+9YcYPyuIN8lpaIgY+LTZOKxGbEFUt9ZdqGaMK5
 jYC0xFlw=
X-Gm-Gg: AZFdTZeVMAm9MZgm+0wq/McPjMpud7Edqd8uyAZ7T+QOcLp7Q3edSvAJnTmwVNZWnyl
 UApNoVYmh9MD5I+eEcGAeA6UtAinXvgD2NKjKJq1i98P5CRMs2J+zWX8OX81Z+ar55ZvqVRSwuA
 JNBwCTypYTcUyVWU3x2ysZZwgv4qXITGzrJ2J67ihoc9FTaGPLwVBYc9bmOP4t7XEpRU8mlabQk
 MuLTh4SbNqua8WMywenHmGGBUhbD7zT8aGfDYw1NppJ9YFncMhilCSYQhb4WCl6gGr1wa+89FcF
 V6mmVYG7urd+0nrIuDQNFFN2lCMewCLUy26Uvi+wlo+BZMm6v0u/O8lymgwxSsjPhW2sM6zlJbi
 cGDHU1QC3Qz3jCXcFa+qmHAylO4BcDkvpLN32dkJdpZX5sJppcY6W6+Q6czqhmoh/w7uJN5aXOA
 xZj0nDVtN/R8J60ifGt+J1yK4/DVuOzwIPQ6dFTSiypvCsBagvIA601JctpszEWzSZi+lKSozQv
 R5mR3pLipnxAkuOKLIZUlVwDu+XvsXGZG2Sx3Q+CxgCs/6wYLasYqCIqEkS2xAgZ/xdoBL7DcXH
 RDSrdjd19THwtpT2m49l8Kj4WiDFvjaY5Vbhir0Ufp7BSnpbKQ8xKonJIvb9J8eG09pFBMYsuO+
 7mjG2rV0ZbAtLAHQ=
X-Received: by 2002:a17:90b:57cc:b0:3b4:f23:43f8 with SMTP id
 98e67ed59e1d1-3b41c908fa4mr27688619a91.20.1795985416576; 
 Sun, 29 Nov 2026 12:50:16 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH 06/45] mldev: do not export internal PMD device helpers
Date: Sun, 29 Nov 2026 12:48:51 -0800
Message-ID: <20261129205006.1440292-7-stephen@networkplumber.org>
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

rte_ml_dev_pmd_allocate(), rte_ml_dev_pmd_release() and
rte_ml_dev_pmd_get_dev() are used only inside the mldev library.
ML drivers get their device pointer from the probe callback, so
these helpers do not need an internal export.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/mldev/rte_mldev.c     | 3 ---
 lib/mldev/rte_mldev_pmd.h | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/lib/mldev/rte_mldev.c b/lib/mldev/rte_mldev.c
index 7fae867882..2381af75c7 100644
--- a/lib/mldev/rte_mldev.c
+++ b/lib/mldev/rte_mldev.c
@@ -23,7 +23,6 @@ struct rte_ml_op_pool_private {
 	uint16_t user_size; /* Size of private user data with each operation. */
 };
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_ml_dev_pmd_get_dev)
 struct rte_ml_dev *
 rte_ml_dev_pmd_get_dev(int16_t dev_id)
 {
@@ -49,7 +48,6 @@ rte_ml_dev_pmd_get_named_dev(const char *name)
 	return NULL;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_ml_dev_pmd_allocate)
 struct rte_ml_dev *
 rte_ml_dev_pmd_allocate(const char *name, uint8_t socket_id)
 {
@@ -123,7 +121,6 @@ rte_ml_dev_pmd_allocate(const char *name, uint8_t socket_id)
 	return dev;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_ml_dev_pmd_release)
 int
 rte_ml_dev_pmd_release(struct rte_ml_dev *dev)
 {
diff --git a/lib/mldev/rte_mldev_pmd.h b/lib/mldev/rte_mldev_pmd.h
index 47c0f23223..6cf50662c5 100644
--- a/lib/mldev/rte_mldev_pmd.h
+++ b/lib/mldev/rte_mldev_pmd.h
@@ -51,7 +51,6 @@ struct rte_ml_dev;
  * @return
  *	The rte_ml_dev pointer for the given device ID.
  */
-__rte_internal
 struct rte_ml_dev *
 rte_ml_dev_pmd_get_dev(int16_t dev_id);
 
@@ -84,7 +83,6 @@ rte_ml_dev_pmd_get_named_dev(const char *name);
  * @return
  *	Slot in the rte_ml_dev_devices array for a new device.
  */
-__rte_internal
 struct rte_ml_dev *
 rte_ml_dev_pmd_allocate(const char *name, uint8_t socket_id);
 
@@ -99,7 +97,6 @@ rte_ml_dev_pmd_allocate(const char *name, uint8_t socket_id);
  *	- 0 on success.
  *	- < 0, error code on failure.
  */
-__rte_internal
 int
 rte_ml_dev_pmd_release(struct rte_ml_dev *dev);
 
-- 
2.53.0

