Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906F0606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HBzTXQSf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 68E1942F17;
	Fri, 11 Dec 2026 19:49:12 +0100 (CET)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 458EA42EC7
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:03 +0100 (CET)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8e292a53ff5so656164b3a.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014942;
 x=1797619742; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=HBzTXQSfZlSywCbYRC6djqEiQDG27m4UHX1PZTVx1KasI0wWc1Xxf1//wHywED/AsF
 BIPOAnbHxe5XOB0HK56H79C0QZcpAY/qkvQWFvZMaeefze4fNV9VqaNM6AXT4Q6fESB3
 cHuTQJcCTcLLerLMRU7X393M1PEaXRSUlBQtTDtg8HUaq79kHFwnlr1rX/Jluzo2CV0L
 XOPScdyYeYj6eRVyZi5YU/zIxRXopYP/B5oOKMkUh6CJ86qXBe5HLiiah+ScVRjO4Mgv
 6leFD5dBaYWfR4JjK371XFOC78HGwrZIj6n6JCiyozvSRLjf7GENT5esDiPYkub9Hu3L
 dPwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014942; x=1797619742;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=T24tJcJJC7vNYJlFMrbj48uzZ9t2AUQ9SS2OwN6S3f5u1dFN5Zk15DnMmXU6oA7R+P
 3oFFpUf8gv8pKLevMBnB5jftWGy0JtkFuuOhw60VEJE4+zzHI5K92nfmTVC2i+3Jw36n
 3FtMGEqbCcd5xcxxtwkXXXuePIBDKrsmUSe4G4SC9g/bQovcp4kYo5yOjVpb3h9UyUpF
 ym2p/4WZ8DOsJuxX+LyyYatL9/n1uiJIlbDcGkCgOSWPGbv/kNmCK5xODdCLXzLKNX0m
 l8PSGUjQLAtv+m3SwOx8Xi/b27lwVBBn3cWABjy+rPPsj+5cD+zzPkXgUpELLQNUVbMO
 FZ7w==
X-Gm-Message-State: AB4q+uEXsrY4hdYF4VUlUxoKfHZolFZBsAMvfir9eOGj/YwP6D9JBZwV
 KwqwvWsLCyosC7gi3ageUUN3rwV/bXYRCTvdNU/F45JwaoU+vhv+FHsQkAdRyM4wO0VOSjwhiIC
 kNY9lO18=
X-Gm-Gg: AZFdTZdzcm1YvxQZaBlSawNwc0zg65j2+7V4ounH2r3iLe+0CKVzAinmMKAgCmkhDO0
 yhUUstEy+QqGDn14iFKfTtasJ0V+vC/NaymAgi2aam+WdS8XBJjBBicdSx7Jh53kKggWP7Ljmew
 6A8G4KjYN4xWMttXnFrTIXUR3z0lvxTPRS1EQQAD9HEzU+JryCmB/XdvZasHUN3EEIUoCHSIrup
 qPLlPzkLxIsQO+nijgmuy2dnzSuIuzsA5PbfZE/TVL2N6nkuHGI1FARQVOuvFUy4MTDJzlunjSc
 zF7Xf1P0AZy5LaBD9zpbg6jNTCa/pNe6kbUBEDWWXbw8L1HfzP54uNadMrOdvChRxeCpm/jyG6l
 bBUFQH87IwcM4B8c0KD6tmSvQiGrcvJXPEGslgL1qVLRm2fj4TW3CkozzC8CvnEW7f5Xif16E29
 GmMw+5+ZA6UVJBswD9doGO56eefi/O1K2TqBeML7ALYBqAj82ToYEyhJ7VQv7OEGRPCEjYxgAZ+
 n6rJejN5FTiSUNgGVfFlYloMgDDymL+cHs2wgSJEEtFuxsRLmuMP7UJbjG2McRVkZ7AafW8zDF5
 l/MPJssZUxhy93Q+2vyNzKf+CsaUbjn8gbLi8/1bUBPW6oAAjTjKO8cUNOlvbQ7kF+Vu
X-Received: by 2002:a05:6a00:9298:b0:8c0:7517:b9de with SMTP id
 d2e1a72fcca58-8e7c4c7be73mr3856841b3a.32.1797014941716; 
 Fri, 11 Dec 2026 10:49:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:01 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v7 36/69] net/cpfl: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:51 -0800
Message-ID: <20261211184829.1063545-37-stephen@networkplumber.org>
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

parse_bool() only tested errno for ERANGE and ignored the end pointer,
so "1junk" was accepted.

The handler did nothing else beyond a range checked store of a boolean,
so drop it and pass rte_kvargs_handle_bool() directly, which also
accepts the usual spellings such as "on" and "true".

The booleans use rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index fd84d9b21e..856a682778 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <rte_atomic.h>
+#include <rte_kvargs.h>
 #include <rte_eal.h>
 #include <rte_ether.h>
 #include <rte_malloc.h>
@@ -1544,27 +1545,6 @@ parse_vport(const char *key, const char *value, void *args)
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
 enlist(uint16_t *list, uint16_t *len_list, const uint16_t max_list, uint16_t val)
 {
@@ -1742,12 +1722,12 @@ cpfl_parse_devargs(struct rte_pci_device *pci_dev, struct cpfl_adapter_ext *adap
 	if (ret != 0)
 		goto fail;
 
-	ret = rte_kvargs_process(kvlist, CPFL_TX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, CPFL_TX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_tx_singleq);
 	if (ret != 0)
 		goto fail;
 
-	ret = rte_kvargs_process(kvlist, CPFL_RX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, CPFL_RX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_rx_singleq);
 	if (ret != 0)
 		goto fail;
-- 
2.53.0

