Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828A9606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jl85psCb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BB28A40BA3;
	Sat,  5 Dec 2026 21:52:49 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id A577C40DC9
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:47 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so1076155b3a.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503966;
 x=1797108766; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=jl85psCbM+YKP56/sN24L2RUHh7tdYXr+BcmKEt4Ccu/0f8v4pGL69tY+nhrPVX5Kr
 k98StTNZ/I5z5yvT0RAlhQGaCcDLgBV35juvC5CFNC8nuULclELOK3uWat6Ei5zSa9MG
 riyXHSrxA7h1hjpu0Z/skl4YUXIVSrBq8aAmCaFO56IHqNZ8spMXGWmljcjjs23b7l9U
 J1Tr1xlhm63P29oRX0emBeZHqKF7cKPk3QhVLeGAf6QXO7gKc/voM7F5QopAgluqgdlJ
 sm+QwpDUdZeprnXCtIIVXzFO0YgnzPoUjH9khP5gJWltSlk902g6Urz7D17ygAKG5BNJ
 2FuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503966; x=1797108766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=S1Jg0mmKTf4nrqnUE1Bfda4xbHv1LxkBe+BVIRjXiUc56KJ2stX0+Ov07Z00k5snJo
 oyBkvdTBmN6E/qUCgv9T4xbalXCsR1p1S7etycZIl32i4P3g/AxTj106vuZV2I4RbTiD
 Njj7jnFJ0wgEMcsEQd3OyaScCdDuTFEk0jRqjcAu6ZWvfJLzm0w3z13dWTKYpS/SiCI1
 5n1Mtu9HXbdSQ76p3FeEtUFO+4oxoBWn/dajwQCVkzS9AemjeQw1O0gquiratmRYCT1L
 lD+3ASc6fHHZtYqplI3ClvJHq00G2AACs9fDclkQCb9GwHOgMkrbMdokaVn5zRVzzhwm
 mtFw==
X-Gm-Message-State: AB4q+uH81mZgEr+G7a8Tab9SLO4NIg9iw3vDy+LvJL//M82GWFwit3AB
 2oqPSMNJtEt09H2A4HJelC/E+w5N0ZT/n9f3N9uWy4JIIP3K1pwFUkNZRkU6gdVaHI43nhK6wuW
 B+ryNWEc=
X-Gm-Gg: AZFdTZf0j7HKNOZTZmsK2rJM9mJ4q99t1Tqdu0RK4LeeeHCahAYi++7fAAEBK3g1G4J
 qx+1CZIkHIEiLEREy2YpBoHdmQ6YlM4y268IDBnPfYwZpDR5jvUTy7mUOmvCva4jgjyTSGYhXEh
 fPtCDzH7gzoKexCvSICxlTZDsTW32BV82hDHZPRzHuFFAhn9x4Jy+iDsq4CQTtDvfW1JrpyW+qU
 TOuAKBMCfOCTz5wxJhcNu57nlPSLYvmyc5ZswhbN/kjiBV8ofppPcgdpJdM87xF8oIYWY+Q8y76
 R+uMvzFQmrB47ED4Bpto/cf46gIMmjg1I+6dijGEncmPza7hoFzFTXyuCuf8zTEHgZRfzQymNov
 0Qum4nXliATR29xdg9lQkgzoIYVykSgypB+0QG3cG8np5zusbEn++T64o3glnBNLksjLO9yqwRN
 2fm9Ax8t/lBdheVm0j+5gNfkum3aYFUEJI8x3/yyjCgcUuvSvYlxhOrEqJdq56WUO2cf+Za3QIj
 Anx1LrEPKKR0DJ2Rs24k3esagRfJZLnsw77kxxADeqYi09519ycnqwGf4dic6dY7XRtYTSrERDu
 g5B/4e2Gd9BdRJvmrAUi3sgXA+IG0pgPnVXk+f3TGoV2KzAWgWQLL38CZ4NtGdCsdrgc/w==
X-Received: by 2002:a17:90b:58f0:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b5e0650f69mr5224538a91.64.1796503966152; 
 Sat, 05 Dec 2026 12:52:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:45 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sachin Saxena <sachin.saxena@nxp.com>,
 Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v5 18/68] raw/skeleton: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:49 -0800
Message-ID: <20261205205221.1131118-19-stephen@networkplumber.org>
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

The selftest argument is converted with atoi(), so a malformed value is
silently taken as zero. Make it a bool and use rte_kvargs_handle_bool,
which rejects anything which is not a recognized boolean and removes
the need for the separate range check on the result.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/raw/skeleton/skeleton_rawdev.c | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/drivers/raw/skeleton/skeleton_rawdev.c b/drivers/raw/skeleton/skeleton_rawdev.c
index 6e99d35536..4e20952e47 100644
--- a/drivers/raw/skeleton/skeleton_rawdev.c
+++ b/drivers/raw/skeleton/skeleton_rawdev.c
@@ -658,22 +658,10 @@ skeleton_rawdev_destroy(const char *name)
 	return 0;
 }
 
-static int
-skeldev_get_selftest(const char *key __rte_unused,
-		     const char *value,
-		     void *opaque)
-{
-	int *flag = opaque;
-	if (value == NULL || opaque == NULL)
-		return -EINVAL;
-	*flag = atoi(value);
-	return 0;
-}
-
 static int
 skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 {
-	int selftest = 0;
+	bool selftest = false;
 	const char *name;
 	const char *params;
 
@@ -693,10 +681,10 @@ skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 				"Ignoring unsupported params supplied '%s'",
 				name);
 		} else {
-			int ret = rte_kvargs_process(kvlist,
+			int ret = rte_kvargs_process_opt(kvlist,
 					SKELETON_SELFTEST_ARG,
-					skeldev_get_selftest, &selftest);
-			if (ret != 0 || (selftest < 0 || selftest > 1)) {
+					rte_kvargs_handle_bool, &selftest);
+			if (ret != 0) {
 				SKELETON_PMD_ERR("%s: Error in parsing args",
 						 name);
 				rte_kvargs_free(kvlist);
-- 
2.53.0

