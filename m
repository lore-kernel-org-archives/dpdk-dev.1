Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322C7606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 04:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrrSbyiZ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 25584401F3;
	Thu, 31 Dec 2026 05:27:12 +0100 (CET)
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by mails.dpdk.org (Postfix) with ESMTPS id 863BB401E6
 for <dev@dpdk.org>; Thu, 31 Dec 2026 05:27:10 +0100 (CET)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-386bd881d39so12848941eec.1
 for <dev@dpdk.org>; Wed, 30 Dec 2026 20:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798691229; x=1799296029; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3lUAC4/jd9G5AmgUFdOt9xGx37o0ZwpJA7PCkZmGnkA=;
 b=QrrSbyiZ/WqgnzM64g/L2j3wbLYcEYT0qY64TELyRSW854Qk6sdnGvlSdBua7H76l2
 DtG1LMcK2ZTVctkn2hxzqhbMIB6qwCNfcbYeETGV2M88jOsUR9PNRNCG+6kXxKmYY2Vn
 UNk9KZUpOCqt/mY+PVwLozvoQEpQM+rjhCeDod5w4hB/v+ycgeejLiA++xX0iZijfKZV
 SxiZgjSK9UYQ5vt+eenYpgJQKpuofdbzmejbWYzhA6ge2C5x7F9w5MmmJQ/PF/GPUgsl
 ffz8niPKEFMyz84j/47qK4GK3HylYdTXxonXScRzAKmvvdN5vztoOs8izjyeSI6CgxGD
 yZ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798691229; x=1799296029;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3lUAC4/jd9G5AmgUFdOt9xGx37o0ZwpJA7PCkZmGnkA=;
 b=QlgS8CvBrbxfzPLzMMzqTAICxNgcYY8+T9PAB6T5psPYJf6tR8uYGdrXQ37+5IVsEj
 sxrtIvmwP+CljoOwgHjtSCGowcvXNYQvgng+7+s71jy7ZEbmc7jUp4lB9pZ6zQg4cy2K
 TlyB0whJaKG7nCS5H4Lh8ZXBXM2JGdcyTPa6kyx0dYGmxAaa1r1ls85BQlo8p0PP7zB/
 /VGia14UUz4Sa8XPfo1/fZlgyTwF+1dX+MpfOYb03PsAYWalV5mPXP0wzfMWD3HMGuNT
 IU13cdBjEvbAjkZVrE/so2ARcg1STMc6Uwe/eGT8fuxES4bVhBu13WskovRsRfijpSnR
 IPSw==
X-Gm-Message-State: AB4q+uG0WLe6fXSprisIfeogBMoixSJ1tOv6sy+/zhesnbWpuj4QV9ez
 KO1KJlmWcxZ9RWmCI+iua+z3dOW+oK9mfSKhfQVWVlI7KaXsUlUN9Erh5ke2+QDZ
X-Gm-Gg: AZFdTZdw6rxDzywvs7y50wqMF6Y6Oy9Smf/b/vWvGldDEjfsAmETARXgyN1z5d5M4at
 zqLmVS4HlscZuy/yUJMSqCHmGVcUspg+ptcBr41CakzVjiIBTkXXioa2hPj/F6MxpoxEv5cWchP
 WPdObsRhWCznO31cfugprulca2zH+W8wRc4+OCeioLahqm8ItpYTkCRXqCzBh0W/gBunmctSXgz
 +mixFJsIr75Rqg7xrH1ZVFwq8fRBQaQ5KGHNgITr78NKAunqPcKu6PmV7vjYLsSI2qxUMKHN5vl
 pRFflnC6hwvaeO7kAtBzYqoxsAia4Ks9vaFtRg6CbKL4KJCfAqEZ6fUOMT2F2VEFbk4tt4AOtYT
 TL0V+8VTavXJntyWXxY5SFNgoXDxr6AnTFtlXzRvIklhr3zLZDYb+yFY8T4uA3IGIPfaoDHFwMw
 2wUlFUjFNejHm2PDsvBECxjqMNcidnTZsgAPcvOmN9n76FKxKEJ6ApeaqtzZLoBg+RJIVH/XwwC
 06w4ydy6MuOtpPEYPsnsL2DlFFaOsHMhtSJ/VaMR7ZodT+cZbULo4m47TnVaagifgUdWi9fUTgq
 acOJ+4IOIF64b6dak7lGF8xEzfhUEBdtnUv34eSaiHYrv6fePA==
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id
 5a478bee46e88-38b278d04fbmr42049816eec.22.1798691228784; 
 Wed, 30 Dec 2026 20:27:08 -0800 (PST)
Received: from zizu.. ([2601:646:8985:9d0e:4bc0:f54d:1e61:4d6c])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3c3397f5sm52778722eec.6.2026.12.30.20.27.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:27:08 -0800 (PST)
From: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>
To: Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Akhil Goyal <gakhil@marvell.com>
Cc: dev@dpdk.org,
	stable@dpdk.org
Subject: [PATCH 2/2] test/ipsec: create a null crypto device if none is found
Date: Thu, 31 Dec 2026 04:25:48 +0000
Message-ID: <3c3c03106104ceb600ca0ad34a9cd2a35c4b1534.1798690858.git.s.thilakraj@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798690858.git.s.thilakraj@gmail.com>
References: <cover.1798690858.git.s.thilakraj@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ipsec_autotest needs a crypto device that supports the NULL algorithms,
but does not create one. Unless one is given on the command line, e.g.
with --vdev crypto_null, the whole suite is skipped, including in the
fast tests run by meson test, so its tests do not run in the CI:

  $ meson test -C build --suite fast-tests ipsec_autotest
  1/1 DPDK:fast-tests / ipsec_autotest SKIP  0.06s  exit status 77

  USER1: No crypto devices found?
   + Tests Total :       15
   + Tests Skipped :     15
   + Tests Executed :     0

Create a NULL crypto device when no compatible device is found, and
remove it in the teardown. The suite is still skipped if the NULL
crypto driver is not built.

Fixes: 05fe65eb66b2 ("test/ipsec: introduce functional test")
Cc: stable@dpdk.org

Signed-off-by: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>
---
 app/test/test_ipsec.c | 57 ++++++++++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 20 deletions(-)

diff --git a/app/test/test_ipsec.c b/app/test/test_ipsec.c
index b02602f517..7cae7e7586 100644
--- a/app/test/test_ipsec.c
+++ b/app/test/test_ipsec.c
@@ -72,6 +72,7 @@ struct ipsec_testsuite_params {
 
 	uint8_t valid_dev;
 	uint8_t valid_dev_found;
+	uint8_t null_dev_created;
 };
 
 struct ipsec_unitest_params {
@@ -287,6 +288,25 @@ check_cryptodev_capability(const struct ipsec_unitest_params *ut,
 	return rc;
 }
 
+/* Find the first crypto device that supports the algorithms of the tests. */
+static int
+find_valid_dev(struct ipsec_testsuite_params *ts_params,
+	const struct ipsec_unitest_params *ut_params)
+{
+	uint8_t i, nb_devs;
+
+	nb_devs = rte_cryptodev_count();
+	for (i = 0; i < nb_devs; i++) {
+		if (check_cryptodev_capability(ut_params, i) == 0) {
+			ts_params->valid_dev = i;
+			ts_params->valid_dev_found = 1;
+			return 0;
+		}
+	}
+
+	return -ENODEV;
+}
+
 static int
 testsuite_setup(void)
 {
@@ -295,9 +315,8 @@ testsuite_setup(void)
 	const struct supported_auth_algo *auth_algo;
 	const struct supported_cipher_algo *cipher_algo;
 	struct rte_cryptodev_info info;
-	uint32_t i, nb_devs, dev_id;
+	uint32_t dev_id;
 	size_t sess_sz;
-	int rc;
 
 	memset(ts_params, 0, sizeof(*ts_params));
 	memset(ut_params, 0, sizeof(*ut_params));
@@ -313,27 +332,20 @@ testsuite_setup(void)
 	cipher_algo = find_match_cipher_algo(uparams.cipher_algo);
 	fill_crypto_xform(ut_params, auth_algo, cipher_algo);
 
-	nb_devs = rte_cryptodev_count();
-	if (nb_devs < 1) {
-		RTE_LOG(WARNING, USER1, "No crypto devices found?\n");
-		return TEST_SKIPPED;
-	}
-
-	/* Find first valid crypto device */
-	for (i = 0; i < nb_devs; i++) {
-		rc = check_cryptodev_capability(ut_params, i);
-		if (rc == 0) {
-			ts_params->valid_dev = i;
-			ts_params->valid_dev_found = 1;
-			break;
+	/*
+	 * Without a compatible device given on the command line, create a
+	 * NULL crypto device, so that the tests run by default.
+	 */
+	if (find_valid_dev(ts_params, ut_params) != 0) {
+		if (rte_vdev_init(RTE_STR(CRYPTODEV_NAME_NULL_PMD), NULL) == 0)
+			ts_params->null_dev_created = 1;
+		if (find_valid_dev(ts_params, ut_params) != 0) {
+			RTE_LOG(WARNING, USER1,
+				"No compatible crypto device found.\n");
+			return TEST_SKIPPED;
 		}
 	}
 
-	if (ts_params->valid_dev_found == 0) {
-		RTE_LOG(WARNING, USER1, "No compatible crypto device found.\n");
-		return TEST_SKIPPED;
-	}
-
 	ts_params->mbuf_pool = rte_pktmbuf_pool_create(
 			"CRYPTO_MBUFPOOL",
 			NUM_MBUFS, MBUF_CACHE_SIZE, 0, MBUF_SIZE,
@@ -426,6 +438,11 @@ testsuite_teardown(void)
 		rte_mempool_free(ts_params->qp_conf.mp_session);
 		ts_params->qp_conf.mp_session = NULL;
 	}
+
+	if (ts_params->null_dev_created) {
+		rte_vdev_uninit(RTE_STR(CRYPTODEV_NAME_NULL_PMD));
+		ts_params->null_dev_created = 0;
+	}
 }
 
 static int
-- 
2.43.0

