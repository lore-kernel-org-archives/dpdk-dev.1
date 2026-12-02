Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057E4606A681
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ee4tQPyK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7FBBA40A81;
	Wed,  2 Dec 2026 19:08:34 +0100 (CET)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 2A4FC40691
 for <dev@dpdk.org>; Wed,  2 Dec 2026 19:08:31 +0100 (CET)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so4910438a12.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 10:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796234910;
 x=1796839710; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ox0W5oSxWx4lKImUwqwXV9y6UIM6kVEf5NsJljyMwPw=;
 b=Ee4tQPyKAS82Ct2ShpJYliARLFvRM5+g72s2f9UGdqEKuPjwuBv49Cp38dBGmT6+eB
 K7OIhSQ4bKgtDk510lR5tEfk+GgdAIrVFiHtUn27+wF4slvJSdhL+XATVRF5DMHltwuK
 Zo493bM7M2Cv1SAb8F9z7ara+buO/ofQsBVFFDZE428yltCxc2h2d6c7ZAgyq55eWvcp
 42xQMHwTiyBQ0cF7moOPEG9mq0vY8PMwoL4P5LaQgvKmD9MwF4mUZStaYLI2DOFGkQj2
 py45d5oLVnGKop5oKc/BbeGVkF+5rteqsfcgbX2OmLEMeGq/sY3D73sbcijbgMzDSm6L
 cZbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796234910; x=1796839710;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ox0W5oSxWx4lKImUwqwXV9y6UIM6kVEf5NsJljyMwPw=;
 b=qHwTv0zf1woJaN0So9sCqVaT9eSTOF5zD4y1e9ISNdebKlXlBv2hTrlqmspUQBCSem
 5nEusWdMWSjs0tEZFs6ugP4lTz23Ee/1EuYHXryiPpJPazO2nGBDyINYmMCQczV34Mnh
 +zm6T7kaeyvn2UvXBVSK3MU1MZn187rc9NGUfbiZfnT1JDAOIsXfX4rS/BIE7G5v+2Yj
 03evFBhU8eIHtXetG7OxID6JUyGVmIf/JYKveHOZNG7QSj7JylDSGEy93dVyXpBsKup3
 v6/vzAGlzzXEnphiauqTL5mgpMc1oRUI8q6lw+RhdByr4ghwV/Kyp355WTRBfOXxRAmg
 vH1g==
X-Gm-Message-State: APuU4Z8D01a4Fnq0H2qneBo2cV64998hZHqTL4oggHsLRg6ybJNeH1gA
 se+z2iEDnSaEpbMf2Q9ZEyAj9Ln/UPu04A1U9QRVXM59kZ0wk6a23hoTxNE3iMUw1ui48UlOiBj
 vk3FReOA=
X-Gm-Gg: AZFdTZeuuAT9LAe9LbZnP6igepHOvZ2HAzIi9CE1C4YMMY5BJvnpr+hldSQDmCkpm33
 4nYrQ0872pIFdyHPDG02nTJMuhbDxV4k/B5tNJGambo+xV+AWq5VbuKSOIhenwxB8rVlWMxyLed
 8aYYs3kbYwusywWA52hFj3cO+FSmB11cvBqH2RH0KUoUxzLb70MXAL1feJecHmxhZeiLPNnuMDA
 imMTx0cWsN0LogHhUapOAhCupoG3WoCHNOJXSDrfKvh6NVM7FdT1bDvYw3/vmuE1d+XBfydYbBs
 zFE0nZBogfFrWhk28YxchPmN5E43gGpGpQZ7Mliwt8icPblEsh381LkUB7zfWHZuiiiSujRm41Q
 VSVGbOUK5NnW7Xs9k1lDJ91vWBXQgcrGIO6C/wGeq81pmv9Fy8oQ58z6hGw9xwtXGoau/cJwPRI
 1n/o8MM4T1QkOfI+j/e0JVr9DLbFhFRT+VDBYEkiQ0YakI2Y/8aRwcrtDXRuxBK4Kgv5M6aerC/
 THL6sggBPc6SCtTIyAXvFf+oa+unJDbRMWZfBMbq34gdG08VCUmdpsx8vdIYMGfmd4oZ4f4VeYl
 T6T/enKv6Uq8NKX/J2+eh2vRSB6GLIiru5GFjcYuMrcFs3Srlr8MaIvjNlt3vDOXtVaN
X-Received: by 2002:a17:90b:2cce:b0:3a4:967c:6947 with SMTP id
 98e67ed59e1d1-3b41c909001mr38651377a91.21.1796234909603; 
 Wed, 02 Dec 2026 10:08:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm214204a91.11.2026.12.02.10.08.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:08:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Naga Suresh Somarowthu <naga.sureshx.somarowthu@intel.com>
Subject: [PATCH v4 8/8] test/pdump: check secondary process result
Date: Wed,  2 Dec 2026 10:07:41 -0800
Message-ID: <20261202180820.4107462-9-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180820.4107462-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261202180820.4107462-1-stephen@networkplumber.org>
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

The test passed even when the secondary failed every pdump call.
process_dup() returns the raw status from wait(), which is positive
on failure, but the caller folded it in with ret |= and test_pdump()
only treats a negative value as an error.

The client secondary also never called rte_pdump_init(), so it had no
IPC handler for the requests the primary sends it.

Check the launched process for any non-zero status, and initialize
pdump in the client so the enable and disable paths are actually
exercised in the secondary.

The test needs a secondary process, which cannot attach to a primary
started with --no-huge. Mark it NOHUGE_SKIP, same as the multiprocess
test. The secondary has always died in EAL init there, but the status
handling above threw the result away so the test still reported
success.

Fixes: 086eb64db39e ("test/pdump: add unit test for pdump library")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/test_pdump.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/app/test/test_pdump.c b/app/test/test_pdump.c
index f1c9bd9d7e..fa0e497c84 100644
--- a/app/test/test_pdump.c
+++ b/app/test/test_pdump.c
@@ -56,6 +56,12 @@ run_pdump_client_tests(void)
 	struct rte_eth_dev *eth_dev = NULL;
 	char poolname[] = "mbuf_pool_client";
 
+	ret = rte_pdump_init();
+	if (ret < 0) {
+		printf("rte_pdump_init failed\n");
+		return -1;
+	}
+
 	ret = test_get_mempool(&mp, poolname);
 	if (ret < 0)
 		return -1;
@@ -119,6 +125,11 @@ run_pdump_client_tests(void)
 	if (mp != NULL)
 		test_mp_free(mp);
 
+	if (rte_pdump_uninit() < 0) {
+		printf("rte_pdump_uninit failed\n");
+		return -1;
+	}
+
 	return ret;
 }
 
@@ -192,7 +203,9 @@ run_pdump_server_tests(void)
 	snprintf(core_str, sizeof(core_str), "%u", rte_get_main_lcore());
 
 	ret = test_pdump_init();
-	ret |= launch_p(argv1);
+	/* process_dup() returns the raw wait() status, not a negative errno */
+	if (launch_p(argv1) != 0)
+		ret = -1;
 	ret |= test_pdump_uninit();
 	return ret;
 }
@@ -220,4 +233,4 @@ test_pdump(void)
 	return TEST_SUCCESS;
 }
 
-REGISTER_FAST_TEST(pdump_autotest, NOHUGE_OK, ASAN_SKIP, test_pdump);
+REGISTER_FAST_TEST(pdump_autotest, NOHUGE_SKIP, ASAN_SKIP, test_pdump);
-- 
2.53.0

