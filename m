Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC5F606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nGpvW7lv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DDF2B42DD3;
	Wed,  9 Dec 2026 00:04:31 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id E789D42D90
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:28 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f0621eec70so3003265ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771067;
 x=1797375867; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=nGpvW7lvV5mcNAknPEd4LcAnIug9Qurex8F1aQC0aLZ3wgDlrSjuXMoqbD/NxriGGx
 H4Ia3o42qDqXQ1pkceiXwl5Wd5hC5wukQ/kKywokRS2NDuTWzTS/ftYLqYiMncsxLav+
 b4YwAN005S67wy+UiVcotM+QHvy0NMePMg9weCOshRYv0Qb1hMP0DPXfaqtmPyv6SsRz
 ZQCRLrpaP21xtcJ0zVKETN9UwN7CmRwoiGHZActW2XPA58gJGNFQqSu8WMvfqGY30KXr
 sZ1CKjXLAby8kcRuFpujUux2oCis8vQ6eu1cFe4n2BaBmL25Uu/su0oBoXGI4xyR6d5r
 9sBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771067; x=1797375867;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=coOkkg8n6nLOJYvGlI695zgjM+lG21SWysfmcLhYbsI=;
 b=tfEU6Y2xlNUtC5ZpEccDdzu4ffvLH1tVIkI5WqsTMM3IbZnW0wOjvuYRetsNypotEi
 aLi5ma1/nG3hvMYx2EAdV9JxlEdYLZImBXE5ujTj9yY9kKaAq0g5Wc0r7CbJacmLmNIE
 J7FnzHzjWcCP3IUCkvYKuldrNS97f7vDPscWht8SZxjsuzrgzxgBXBgcwf8Oc2WyKoYJ
 GnGO7JFyANV+SnHCTCaxe63bkyj+tEZ+kP9nZEEZ/C8TL/YgQHDryhM2A9F6L6EaTz7H
 mAdzJcGuekj+IbPnMcNb5NKRxlWYIeCe4xwRy+htgsnm/L3zwN3h3BtkRjZ8H9Ewt59N
 1kgA==
X-Gm-Message-State: AB4q+uG4fLDP+kY5KbbzRDQEqfqSV8rORa8WDKpl83Hvc1F+t28mODtP
 tUYX43DLJgqccQuiuOCAS2uPQEdmz4eg+mKpeOoEXZGq8WrUA8jATDm7051ZM/dF32kRUkk3yEb
 BsUoTbPk=
X-Gm-Gg: AZFdTZeZviXhqh0sKudNREt0m1UI9ftabNVLvvCng5AMxHifjkeUffRGVCRw5wAmuME
 +C28/EfA3CKhiY/QI+spgcM6u/aFnUfpCRUITwybWbf9t3AVN8+3e80RBLVwzSCNl+aHFH35XQv
 H2jPCB0Mncz/X+f0dmCg5h6thUZ2AHCQOziKO4SR/bgAo139GsxlSPbnKy3IUS/MeL+OBOOzJIW
 uDcjWz0XW87IFTHEp9zop+Ckmt7mE4ZsRq4zhjpq8svyDKAMDxdfz4FsFSJJzpz/tEvXGLEX7or
 yc5gOvN3fBnNxdOnzsVyWuyPHWSPqGSfcVEaF6SEfLaXZZkeryCDP9Du7Xn/yK6tm6tm0UHlCzR
 FXIPL12ArDAimaK9ZCHo6c4NoPLYATcq0/YRSdafU9HXuXfYiIMLIODNMVnATcrqcwogf7UVavI
 9hWsJJFrbRGRbcwhSgeQuvL4UhF0JNRCP5gptVZFxV7Ree8jDF8heS0ibHFA8Zrd5fFjjp4MDOB
 VWtckHr6DopkueWeclw3oR8oV6U5pTI75cNhMj30CqO33xu8cuO4Whe+rmX4OnxpiBVO4af6Kmx
 +6cxcmHr+ejcEo0YcF3DXonW6/KTi2thQfPwua37bihjbEBrvoMjvkdd894kT5boQ0uV
X-Received: by 2002:a17:902:da8d:b0:2dd:b795:9cb6 with SMTP id
 d9443c01a7336-2f42c42f517mr8089465ad.21.1796771067469; 
 Tue, 08 Dec 2026 15:04:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gaetan Rivet <grive@u256.net>
Subject: [PATCH v6 26/68] net/failsafe: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:10 -0800
Message-ID: <20261208230338.1352062-27-stephen@networkplumber.org>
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

fs_get_u64_arg() returns -errno on failure, but errno is not reset
before strtoull(), so an unrelated earlier failure is reported. It also
accepts a value with trailing garbage, and base 0 means a leading zero
selects octal.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/failsafe/failsafe_args.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/drivers/net/failsafe/failsafe_args.c b/drivers/net/failsafe/failsafe_args.c
index 1b8f1d3050..f256a9f6a0 100644
--- a/drivers/net/failsafe/failsafe_args.c
+++ b/drivers/net/failsafe/failsafe_args.c
@@ -345,24 +345,6 @@ fs_remove_sub_devices_definition(char params[DEVARGS_MAXLEN])
 	return 0;
 }
 
-static int
-fs_get_u64_arg(const char *key __rte_unused,
-		const char *value, void *out)
-{
-	uint64_t *u64 = out;
-	char *endptr = NULL;
-
-	if ((value == NULL) || (out == NULL))
-		return -EINVAL;
-	errno = 0;
-	*u64 = strtoull(value, &endptr, 0);
-	if (errno != 0)
-		return -errno;
-	if (endptr == value)
-		return -1;
-	return 0;
-}
-
 static int
 fs_get_mac_addr_arg(const char *key __rte_unused,
 		const char *value, void *out)
@@ -416,7 +398,7 @@ failsafe_args_parse(struct rte_eth_dev *dev, const char *params)
 		if (arg_count == 1) {
 			ret = rte_kvargs_process(kvlist,
 					PMD_FAILSAFE_HOTPLUG_POLL_KVARG,
-					&fs_get_u64_arg, &failsafe_hotplug_poll);
+					rte_kvargs_handle_u64, &failsafe_hotplug_poll);
 			if (ret < 0)
 				goto free_kvlist;
 		}
-- 
2.53.0

