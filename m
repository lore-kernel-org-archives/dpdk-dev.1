Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C56606A335
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTo++Ys9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B161142DF0;
	Sat,  5 Dec 2026 07:26:52 +0100 (CET)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com
 [209.85.215.180])
 by mails.dpdk.org (Postfix) with ESMTPS id BE20E42DB4
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:46 +0100 (CET)
Received: by mail-pg1-f180.google.com with SMTP id
 41be03b00d2f7-cd69954c755so1592781a12.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452005;
 x=1797056805; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=NTo++Ys9idlTa9Jws7V3abt7ZDxQML5L8uuiSZIhsOD+FN9r+rmnQMzSJsH4PkpqzZ
 2PxEtQSf+lvrCdixaa7GQ4rJFF46uLg9yXRBQi5pnfxd7i+dcd+Iie15I9ThxKD1g3GU
 a9Bp21yF1daF8vYjjo1P2Mu/aapV/i4sleZpV+darwNyyNprGohIgU3LpGRfVKURDcSx
 ENqLXe4ZFyRUe8WgvuZXzpAAKYhB23d6lhg+/AptfH5ZT6PpPoNtrRQhAIU3ynnjBkNa
 myWDeztcNwH5hsmm9cYGMfRNoAjGiBVq5KoHz3YXkcQehg7Qx6n27NN0iT665mpA6PMt
 7Xbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452005; x=1797056805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=L7M5YphqhNI8F75JG2+pDEgK3FEsUkDVtnN2RtBIpDagpcJUNZxZrbwE/DsGyeBY17
 ostbiGLrYn0RMGjXSfi5JZN0Eg5DVbdThL3CKxNoeQrU3WrcS/cOP7iKV5dsl6oh41tr
 ISKgudKuiJTYDgELZbR8bsYSzstwryqFn6x71WDyOqc3WBGsT8l/dw7n6cbFv7u8OXR3
 B3M7C8BiB40yrzuCq29HoEqmsTdRWE44qHWn0g1wS1R/VyLAeGRMJ4fijqxsvUZEXMpI
 a+vACFFO1pnbMPfPoQzAJfEXPMR9Bn5dRPbo2mAbz5uC9VpxqIzA3HIEM50wewyBpx1k
 ut9w==
X-Gm-Message-State: AB4q+uETbOFLp1MEAkioJICwhS1SZg3m06asu9gf2uynIDl2I2nQ631X
 R3JCyI5BEk145H8MxiVHeOFuAtMS6oRAEwjFNmXVbVAYEmJJMnCSoN1EaD6wGQXqdXmcssT0Chw
 Y9bvSyfg=
X-Gm-Gg: AZFdTZcaiqP3BFV7X6X/JLeFwjwl8B/tjUmb8rbB8dc+I0xvb2ZBQy1E6eH3e9lfHwG
 1th5JE3ubZ+XwIO0zKNRgLb1Wu1kXvzENgKjYvP4ADwTIuKMFx3jPQGbBj1jABrJfEYW4raYTRR
 aekCtCda6fApNomXNYJHlkpNuDMww7iBWGQIlMpd/9rbE4d28f9bD9LN1dBxx5y0WJxX44HSpFq
 m5vvraIKy5s0zYOV7rDjnYyvJl4pPPRhR6Vg4Y45eFpqAOpL/0lSY5tx+pQVOLt4hxkYLDyEVt5
 7RoYFa2guypidCRXvCCfJA/HZFKEymSbMmGESm+Ljv4RjCsqR6jdQHATHw4Ssact2K6SBHgwpJQ
 uX4zMulegLgtcxIWqYFdlxPGuIHRngPGiuFnXtBi1lL8XXM/FcPtQhZ7bRg/SRaytf5PnJvnRlk
 pUMfXJTOVInlYlWOTitNQFBU4vVnixCMf/+OXiXTZVx78nL8HIGyjOpYGJo1F7n9zjtHY0XX8Hr
 1J3C9MWGR1Ye/6M55DTL5wVmSVLKnxA4aPLNifppdu1Y7U0281/1WRZj249BYfQtgX5hUQWoKaQ
 LPWwrdY9k2zSaSQ9byzJed56ogdSQLdUz80ZP7DGYto8XJSsxLeShhCKNV3AP/HcQ2VS
X-Received: by 2002:a17:90b:58c5:b0:3a7:3474:b1ee with SMTP id
 98e67ed59e1d1-3b5e06a4e51mr3896197a91.60.1796452005191; 
 Fri, 04 Dec 2026 22:26:45 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jay Zhou <jianjay.zhou@huawei.com>
Subject: [PATCH v4 63/68] crypto/virtio: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:40 -0800
Message-ID: <20261205062551.19553-64-stephen@networkplumber.org>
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

get_integer_arg() never checks the end pointer and returns -errno, so a
malformed value such as "abc" leaves errno untouched, converts to zero
and is reported as success. It also used base 0, so a leading zero
silently selected octal.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/crypto/virtio/virtio_user_cryptodev.c | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/virtio/virtio_user_cryptodev.c b/drivers/crypto/virtio/virtio_user_cryptodev.c
index 4daa188e1d..9844debeaf 100644
--- a/drivers/crypto/virtio/virtio_user_cryptodev.c
+++ b/drivers/crypto/virtio/virtio_user_cryptodev.c
@@ -345,23 +345,6 @@ get_string_arg(const char *key __rte_unused,
 	return 0;
 }
 
-static int
-get_integer_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	uint64_t integer = 0;
-	if (!value || !extra_args)
-		return -EINVAL;
-	errno = 0;
-	integer = strtoull(value, NULL, 0);
-	/* extra_args keeps default value, it should be replaced
-	 * only in case of successful parsing of the 'value' arg
-	 */
-	if (errno == 0)
-		*(uint64_t *)extra_args = integer;
-	return -errno;
-}
-
 static struct rte_cryptodev *
 virtio_user_cryptodev_alloc(struct rte_vdev_device *vdev)
 {
@@ -432,7 +415,7 @@ virtio_user_pmd_probe(struct rte_vdev_device *vdev)
 
 	if (rte_kvargs_count(kvlist, VIRTIO_USER_ARG_QUEUES_NUM) == 1) {
 		if (rte_kvargs_process(kvlist, VIRTIO_USER_ARG_QUEUES_NUM,
-					&get_integer_arg, &queues) < 0) {
+					rte_kvargs_handle_u64, &queues) < 0) {
 			PMD_INIT_LOG(ERR, "error to parse %s",
 					VIRTIO_USER_ARG_QUEUES_NUM);
 			goto end;
@@ -441,7 +424,7 @@ virtio_user_pmd_probe(struct rte_vdev_device *vdev)
 
 	if (rte_kvargs_count(kvlist, VIRTIO_USER_ARG_QUEUE_SIZE) == 1) {
 		if (rte_kvargs_process(kvlist, VIRTIO_USER_ARG_QUEUE_SIZE,
-					&get_integer_arg, &queue_size) < 0) {
+					rte_kvargs_handle_u64, &queue_size) < 0) {
 			PMD_INIT_LOG(ERR, "error to parse %s",
 					VIRTIO_USER_ARG_QUEUE_SIZE);
 			goto end;
-- 
2.53.0

