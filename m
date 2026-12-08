Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25451606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XJZ4fvoS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4228A42EF4;
	Wed,  9 Dec 2026 00:05:21 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id DBE8042EF4
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:19 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f0621eec70so3007875ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771118;
 x=1797375918; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=XJZ4fvoS/I/eaue793ouUsEHQ5v/sbtvk9sYg0rkHXqNvS4kmUllDPnht+xElwNlb+
 YEyMs4OC64p2aHZx1n5s7BB4RIEJjJG0XYW3c/3SEHEJJcQBZvFgnflSLsNk1J/nWjAs
 AUwYcTHF49Hqa5XtCp/J1+cpIixtxaKYPVEKahK5w4SKrjTp0qE3a0wEIF5BBY52UC7W
 9JL0R+CaDeoprEp0bF73MvE2X7lQOFxdpTOt8Z6YLwSS0F2gZR4b3kGmoQX/AHdNKadx
 6tP8/aPL4+3kB3R0XugGy28pyipMAdIaOfPGPECpzLUMEpv3C5xLhvT2/71Lp/mp6uxG
 Znpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771118; x=1797375918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E7LdRaVIiOnMmTXoirBvKNaSBDsLcUf7FAS5HHnsk00=;
 b=joTQ9uCVayMZg/D49ozGWFRK5JjQ8Y9j/XZI6m4k+d0dqn8iPIX2usUOQEPHaj7uDo
 EH0KRJUtJW5LM5PijDD/e/rxH49R+kVjQC3oyRa7PqmIfEcjgYpsVCCo5KQOfTlLrDP/
 HfD8LvES8xvJDASmBYnWviPRDKQXdwiWHnvVMbAwHjvX20YB0xMvlXylQ66K00H8tYlA
 CRNnp66fxrbbbbx7lYE464DBuDsdJjZmepiz2KznOoO8XbaD+V/cnrACEDIm3MWFmmMt
 et1RWttuTL7yUilM5PDtqv89CWcS5D4vY1UUaeLK/e19kfa+KIORihbJ6owB8IWgeO0r
 SPlA==
X-Gm-Message-State: AB4q+uHD2HwMmPUEjzpb6MrzloiZqQvzbGduOjyFlYiPv+qN4fesFV8W
 0qo5hYhW+m+2xm1KwObEFETr2mJse9LfaNqmKp94akHMHmTgWfxs/hBQjZWioObjb14jTHoDgrb
 QyLNGrzo=
X-Gm-Gg: AZFdTZdFyjgILTqkeMXkDwGbiDcn8GcyJ7jXlSCNFNASRZOU54JFvk3SBhFXhLrsi17
 iP1YANHpbFKRT1EKpldMK822lgGJYjiYGTvqPqAS1SrlNPBUcNuiVA7wENwRG9bt3JAzHuXf/br
 dfRuNhI4UNozDdY+L+rGbOYlRbk53EPb/aLKa/1JLKx6EpdhId/frOZYdSpbuxRGtET/DrIh3Vv
 U0SfoRxyeTynBvSCJ6YtMaLzs6Wanpi3rg0l5or8H+2vcuzOFx+lFqPlnddQOxO4Vcmw3ku/NqR
 Y18lcsHujLpyEeDFTBQcTtcQORnWWK2kBugnvWjJNqsE+ODsBPCk/h7JsY0WGRJh5ynJnu2sEb6
 t6FepKbhfWek7j8vb6kFI5YjUy3g7vUZUAbm1LLIjNZ/8tTlsU+q0HTS8APOXfX2wodO+vktcWs
 +h5U21CHFDyxGTF0V4y6+LBqrqQN+wtqcgsnkL4bq+Yx+L54qa3C994xI7/Ocf4L+eFLdN2oI47
 aSHYxZgLO35FfRqSDjfAOMZRLiQdYrUzNfud0VOg7JjdFFxdfQKgUofLa60s1Is8/Ug7Q1/3U+T
 xEJVa26CfGij2K9iCkKF5BRbPEi7DwcuI7CD6PeUBgGXnc0uViQc3Sbss0ZAMr0IiBBd
X-Received: by 2002:a17:903:1a0d:b0:2f0:436d:bdce with SMTP id
 d9443c01a7336-2f42c56fd8bmr8585925ad.46.1796771118447; 
 Tue, 08 Dec 2026 15:05:18 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:17 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jay Zhou <jianjay.zhou@huawei.com>
Subject: [PATCH v6 63/68] crypto/virtio: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:47 -0800
Message-ID: <20261208230338.1352062-64-stephen@networkplumber.org>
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

