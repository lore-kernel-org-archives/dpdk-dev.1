Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93194606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IqfoloJn
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5ADBD42E66;
	Wed,  9 Dec 2026 00:04:42 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 10EC84069F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:40 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2efddf749e5so7216365ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771078;
 x=1797375878; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=IqfoloJnA5SuqyXV+UKd6uuqDThq+0qzO2BAoEd7RdslWzil6YK/gyqbhuXsWoUbyX
 THTR2znV6Zedep9a+UjuCvJykFiiI+1FKKxcyZrlWvZwseOxBdWNq6R84EaDldSn9pbq
 zD7X5EvHZ73L7TzfzHc4R/m+m10Jxd9eL8YjQkR+M7/4yqkTNRUJ+ytykkNEsqauc/5s
 eIEoBqKhxZdR/w7GqXhNvvQ9TXrQD6FZOJOYWi27trGwXKPyyZojF07rxD7A7H2KIRzG
 NPOHoAy5vTcWeJa583z66d7Oc8J6mcFHS+LXYDvFncESJ2LCmx7jIUmBQuxXbYZx7/HI
 JZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771078; x=1797375878;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=FtifUDOFLIHhwt/4E5WgXFA/RuvN41OMPxvf0rSJJwk2mDAmr93iw6U9LPudBORi42
 jx/zOLlbBg9G8sF50EQkpBYAYZMTOJ3/IKPiOq8pZsT6KTpV951+C96XZoJci4e1WgGC
 B84NBfedCGCVV4hnv9AIpW1IhgtM7yV4NC4quMDGRsyAr1GLuve20R5wXwGhS4Zcie4M
 k7ASnjlgJKH647WAZAPqDmQZYp0ECZ84bmcrXgkcLFb2VuNROmFpbMlp1lIXMMbjV87I
 2USXE0+3LhMRT5dKRevL8LTeuldPigdVnsR/uf5fDtb4dCT4RB/lanOOZy8a8eDJX5gS
 BpVg==
X-Gm-Message-State: AB4q+uGVj/yvsC1j8qPb9VEw373G2d/8rYpB31Dzmm8P3N/65jIsBx2i
 GpBhOtJB8zeF9S88ircbxx7CoB+dnlUDJD0T55emtcJS7shgKxjpwzQbgy7ukHkElKyMidCQFux
 o438QWQs=
X-Gm-Gg: AZFdTZe0NWOctS7cqrKv4sAe5JhS2vGBwCVPs5F2LtFcihxrTtGU12K8HOlQRQ53YP0
 DN9QuJbGuLxT3Ofmd8c8LRV/w5SUPemlZTW7IqsBzCX9yDsSWIGEbBbN4s+H28XjGlKHuidzL5n
 ICZaPnFXDYJE8BtL0+tRdAH8ll4PRovJp1hRkaeCF0cDZx+cxv+lhcuCUzqe+o14dEHuuf4A+az
 x6g1DjrB4SrTTgirrBQStJ9cd/XzU+RK93zvCTm+9Yn8jqD4cc8K2fL1M6KfqZboVQSpMTiLEd3
 C2zBglkCFjzZJWVvqx78dz/7udd3pDjSx02InW/FnpJTAVlXLoFch8/La7p2wxFOsnIV6EJdz8T
 5XujpyIFJjGMoK1JH2Z6QOClxA01d6GKN09cLQzZXUxob226d5CsiEUVI/PC977ffF04trCW5Qm
 I9OLlBLC0JYxClplEw4MtI5bawmmjhsRmSAiphlakteM71mAIlQhuatSzTBx6o9ubl+QB4eBLjp
 UhgsdTcYhC5ptpx18NzDqy68F+Txdn/ms3lAkCGPl1lTY8QBxT21a0kA7ayzlz0Sq59tcN63vft
 UljRmVBv/PZCb3F6zwksv6xfld/ed9xViT5VVQ4yW/ew/XgKDHCMqyiopcPwLKJl3dvJ
X-Received: by 2002:a17:903:2f8b:b0:2ed:fb0:bfd6 with SMTP id
 d9443c01a7336-2f3fe7ac914mr32851165ad.11.1796771078411; 
 Tue, 08 Dec 2026 15:04:38 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:38 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v6 34/68] net/idpf: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:18 -0800
Message-ID: <20261208230338.1352062-35-stephen@networkplumber.org>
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

parse_bool() only tested errno for ERANGE and ignored the end pointer,
so "1junk" was accepted.

The handler did nothing else beyond a range checked store of a boolean,
so drop it and pass rte_kvargs_handle_bool() directly, which also
accepts the usual spellings such as "on" and "true".

The booleans use rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/idpf/idpf_ethdev.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/net/intel/idpf/idpf_ethdev.c b/drivers/net/intel/idpf/idpf_ethdev.c
index 6a874bfa08..ebc986a04c 100644
--- a/drivers/net/intel/idpf/idpf_ethdev.c
+++ b/drivers/net/intel/idpf/idpf_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <rte_atomic.h>
+#include <rte_kvargs.h>
 #include <rte_eal.h>
 #include <rte_ether.h>
 #include <rte_malloc.h>
@@ -1240,27 +1241,6 @@ parse_vport(const char *key, const char *value, void *args)
 	return 0;
 }
 
-static int
-parse_bool(const char *key, const char *value, void *args)
-{
-	bool *i = args;
-	char *end;
-	int num;
-
-	errno = 0;
-
-	num = strtoul(value, &end, 10);
-
-	if (errno == ERANGE || (num != 0 && num != 1)) {
-		PMD_INIT_LOG(ERR, "invalid value:\"%s\" for key:\"%s\", value must be 0 or 1",
-			value, key);
-		return -EINVAL;
-	}
-
-	*i = (num == 1);
-	return 0;
-}
-
 static int
 idpf_parse_devargs(struct rte_pci_device *pci_dev, struct idpf_adapter_ext *adapter,
 		   struct idpf_devargs *idpf_args)
@@ -1303,12 +1283,12 @@ idpf_parse_devargs(struct rte_pci_device *pci_dev, struct idpf_adapter_ext *adap
 	if (ret != 0)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, IDPF_TX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, IDPF_TX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_tx_singleq);
 	if (ret != 0)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, IDPF_RX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, IDPF_RX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_rx_singleq);
 	if (ret != 0)
 		goto bail;
-- 
2.53.0

