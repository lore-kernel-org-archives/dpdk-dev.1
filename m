Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63AD606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=COr1lhrY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7908A43274;
	Fri, 11 Dec 2026 19:49:38 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 7F93F42F29
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:26 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so855953a91.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014965;
 x=1797619765; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=COr1lhrYIyhzHQByCxspIxlVllgQygtOEo2ERBD5dO4FVuaz1j2XjWHKU8AwGB5vzP
 SwR0/l0WlzYGtDQeue+RMMy4POKyJ1vlSc2PE0hpFY0Qvbq9UlcQqApmwx0CNIth7k0Z
 E2Yrxg0NKyT7TFHHpXh6gkEwSBbDfmURdvBB5ocAv/GuOCKgg0ZwPW7K1tj/RYfMd1of
 Yhus3BP85irlOaqc+xnbA1NaSAt7JGeSHjjU8LjrqjS8qvhs7h8uOnAazLeKDkkkHNGX
 yQIcd9c+h0WunNQ4qpPyW3S5+vKLAfAryB/VZ0m8OTGw7NcrAZthXcFatpxy43TlBHrF
 mRmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014965; x=1797619765;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=rbnE2LL/mvvJ2J44bRkJ64fc6KBOrAqOciTY/Mk7kaZNcEubpyjDL1LLB+7URtHdPg
 ZV+ZBhYmo6atZkUz/KgYbE2V4FxF7ff9kyWEmvtiCVsDHy3sOgZngw8hjWoQB2pPVcds
 UhlCsayp/475DQnLKFPLcpaAFMsiNrSVEZ3OGR9edcsF3y7NBLRIXDyQjDP78iqJHp2i
 nbE7yM488D9ES5MdzCnXtjX5kDJJrOUROKcNHiBYAuGA63Hua+d32+D44P2J+tYLnWPz
 W1VHUkRZCmvZ/5RBAYmaGQONgmFeHbGAfBwgHWifJrxfPmv4M/uaOmDRY0vjDHesI3ZT
 2RPw==
X-Gm-Message-State: AB4q+uHT+/gZ+kkyiWDJBI10cO4+VgdNds1AzNevetEyijiZ2FNWK42d
 0Qj4FK3Zca08hGYk/OpKetCSZLoLBLv6UtXeBu46fA0IjOmZqmoHlnRvI8UTxBfrHe4RjROlsk5
 ilFn051I=
X-Gm-Gg: AZFdTZeC+TZlvXBr0JH5o3PQ8sjYCytvcC2VeiiiPd9WHOsTlHjoJFPdbv1DAj4ihsu
 uyHeOmlcNqeipO9ouLjDyJW8MBP3JFTjKMpC15M2B/phnLT+5XTr6Zb0MdjUzkjQFMFbzOaPTDF
 VU0euG0CAs+QRC9Ay8ZgEXpwVsi5ux16NFfhJ7m2o6fm5rmQ6Cp9cwjW273n+TaaY2IKpt2eIpi
 MYssq39Kqfl+MDmvzsptcnrgHwiV4dN7xHnPzL84cnCbjuR9wJvxOtFee2ReyW4MRn/0OFLVprU
 tYCRiNVcXikERhxg9c4T51WR4jCDHUgNrFiTTHjS8M49LiNJXrGUh3ejcz9Xj95EZTAzyUlV3Dy
 Y67xznTDmKptMTPuqDu1oI5AJsxs30dEy6j8AhFcqjMMABaObqsP5Oy2pl+yOECP2Otm2tXDTTx
 /EMWgvsQ8nRdlc1Mzvv2gtaODV6lroHYNCkAf4H7pYFt5FJ9XHaOGyWoPvZ5/1jIHR+dgjo0Klh
 jf9f5sAPlOWmcqeHK9xFlIsHmd84ndeACR7rZ1iG112puUUAYxahccbX6TFCg2aYIesMEvr31bf
 4J1gNbIy4OhO7nE5zfYJIVdVNVPHB9sni88cy08pPTyOo4qJh7f/0prqXJxPx+RW5IJKR76KEPc
 SkFhQRvAc4kbk9sc=
X-Received: by 2002:a17:90b:5486:b0:3b3:ab74:74f7 with SMTP id
 98e67ed59e1d1-3b8ba7ddce4mr3124461a91.39.1797014964927; 
 Fri, 11 Dec 2026 10:49:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jay Zhou <jianjay.zhou@huawei.com>
Subject: [PATCH v7 64/69] crypto/virtio: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:19 -0800
Message-ID: <20261211184829.1063545-65-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

