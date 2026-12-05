Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A9F606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iT8fT+XL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A9EAF42E78;
	Sat,  5 Dec 2026 21:53:39 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id D465342E6D
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:37 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so72201b3a.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504016;
 x=1797108816; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=iT8fT+XLOJeA0uekpbiU841xYSY1mFF/s+PB0lRv+8FhGsmukcSa04kqSNtv90W6h0
 bJde1mm6pKvjTQ2q4Eg6KhX+9pCNdhyHNcf1nDKGSFE4Ql03eMKCGDtes7mlKjzCEIzS
 RmihqCwac+FEUnPBn6Q3Y4/oH35lB5DXWyvqJQB4GN9nPngCOpLUGqwYmMCJo+WWPvTq
 I8zNGINi1DaQjeGrPYv69Ic65oOKzf+mJ6X6wt235+yf8xdP9MQdVj5tmAQsJFTUvBHO
 qr+W80t4Izwiap4whmK8fQ9oChEiJ2mUCfxU24kr4kfdusH1T1t4X6f3190/UB7Cm8/z
 Swlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504016; x=1797108816;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=lWipLqA6y2OlyjdRMxieNBgpPNgCfJD4FJw6BpHWSnn4OmJN7+2wG9P6HafKXxvcio
 kxymJ5NJk4ehP6QjViEGwTUaQxLa7WLecTfUFnxl3VYV3zETcw0mf3JDzuFQ0mWGDiQF
 I3S3pv/8JKxfbr9M4qciw1h6+iWP5TGlsyMQoemYCg7Egb1QFRbo1g2YTKc3uHZ2xMct
 OkI3fGRRW1Jvz4BLMB+u/dAJGhiyDwaEAqx03eJZ3IZ2ANDFA1s7x6kgfNM94+AP1g+U
 Nt8+8jthcCI+aIKXS0G6w1/VKRq1fM6xHypvIrUEbvMxCMz1Akt/1CVagENluB8Wrfkp
 uTNw==
X-Gm-Message-State: AB4q+uGVRZ+v6DXVowzNfMxRvXlLfqC4P9itBiUMoo4XKQ0OhoOSRI94
 0U1tjfikoFXQq1/ZWJj/0+863gCO11zE9oh7HeBIE3qmaiQ0bPN+CviRBch8wGlR2eXzOWlLup9
 VZUnU07A=
X-Gm-Gg: AZFdTZcBJyF4mWUQUFKhH+ouqbnYTWhM6BtMgki5/h5krGJ0gumzcM0l8r3uWvIgJaj
 R6G9R55ZhkkEi6IF76bz3455vUHadn2R1WXjSXbohLuQTvDjenR+9A/1+gzDqF8J7bPHQPJCu+P
 TCNTNeFcjsgvuKsJMeX/Yn70h6W/5NWEBvTYBMaAs+5IwJLznM5OT85eukyykWnmjfS1CzW+W7U
 sCKEjBu3QjuagNTYItb8pAM8qsT5uL3MA7S+0M01oE4496PJQz/5mFhHFj6tW+oaUqzmoQTEkj+
 OTn++D+g6f1r4jfeAJ1XdEqqzJUHHeuplRkHiy6dosT5cSeAYJR6LkaRv1ZyaeNkSMC6+PYnx6R
 NXhAXArmzoAtOWAwutPDrEwVeX+BunAu4OYTSkrUnpHIjPxz8j78gQWh/l+R7CKC+hS5jSSutQC
 Lm2R+HVH0rjI5wlhI5SaFmSrFVk0dzziNGQvmqT6ZA8SAu4BtqjdoBZugMJe7IZFqzkzf/k2vsu
 0zUlHq0GCAKT7gKu6wN1doZwgZ0QWw77DZJ0YT2jJFwSlpQjcwA2jq2sO0Emv7g1I+0j6xKRP2y
 62VZ1/fqTLLMKAuv09f2uWVUfECEo5s4Kd7tZqVLBpek+sFFDmYNPWJYat6WGeLEFjvx
X-Received: by 2002:a17:90b:3c06:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b5e0665e40mr5386388a91.50.1796504016355; 
 Sat, 05 Dec 2026 12:53:36 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jay Zhou <jianjay.zhou@huawei.com>
Subject: [PATCH v5 63/68] crypto/virtio: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:34 -0800
Message-ID: <20261205205221.1131118-64-stephen@networkplumber.org>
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

