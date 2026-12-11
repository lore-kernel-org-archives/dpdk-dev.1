Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86860606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nf7oQmfH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9DF9C427E2;
	Fri, 11 Dec 2026 19:49:11 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 7D43842ED1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:02 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so521291b3a.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014941;
 x=1797619741; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=Nf7oQmfHsB5Hvw5SdGDJK5VS4N24bGVKH4W3dDqvdO0AAKhRlVeZqBM8MACYJ2QkxB
 ibdNeqIRZQy9oCwDdRttWu2OfeSrb7X+UNGiZt4JQhWv1IWy8lf8ZAv9KNQutCDbYVNC
 buzBf3oLhkxTl20qSqhN3hS6piH5ctVlNzLz0MHOIk5yfdTh6pp5VE/xFYNiT/oNhnD5
 FWuAbAP8OdPDyWiZZmeIyW+YKZfvTI/qAJxwARlj3NdlhRBcef1WkKjAu7ZqWkug3OXd
 SsXlK7//S3mGrp4o6OvLbQno9NHlW1Lq8En02QM4QxfD9Xe2hXalKIwGwayynh3iOdRR
 MZOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014941; x=1797619741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=vmDKBUtgY9gVp0Eg6/ETEOnnTnO7d+BtIF7LtQyrA7/havtxkUS90T2DEloeK8UmLr
 KavIFTtnbqMAY9l63zjeigH56fNOCPhJ0MnAXLyZOgRdaUEkoGsYQUjmbIJbRrnbN4zC
 3Pum6p37Oo/MPAWflWGlJ/fJH7oaMAEuVJrVVwbmcGWLZt5wrxnsrYlIoEFPVcsWNMH8
 W4BQbyKb4I1wrxajwUxFb3/XWinC7lYfvCBHmEwIas69MfxojvVqdLf2c5vdiDJG6bXT
 QVwZTqF/AAN+9WGyDzLv/WUmPH6/2iKxCL4hzEOe/zVom0N1dxcJUUAIBBTPsYdd3nQS
 Og5A==
X-Gm-Message-State: APuU4Z9d4RmxgekvlbzGb7crs0hGtHe+a6nfTQJI7V4ncvWujmBM+uJH
 FbuUsaw4nXQyiP5N/XcuxAYPjN0y+xrl3lMIev77L8nmHGU+io1Fl0ID0I2p7MNMhvVgwJli7Jg
 et2v3sqI=
X-Gm-Gg: AZFdTZdg5sEBw5t6vUFxMZs+FkuKHSLKyfnROev97OF/coTqi9cCKrb/qdob/2FtTeT
 0KBky5LSmabyCacvMwFr0jp+/s73bhcU/Kp8qzFZXbNESpwkWJ5PlG3xMONPQCuksE/3ScElSjm
 I+/Z+4GnbNOjBAIXgMLw6LctB1cPUvhZChO7qsin1RSpf/RjQvVdJr2WDjD2r3zAzMvo4DFmdhJ
 o4mv+7WvBVCcmx5SRc425oKkHN0pBZrb6mTwAJrk0U7nkzqhswVL3DN92tjgkn+FqLTrpyDWkpn
 bZ4jXdJLRJJWNiGk9fGL/Ev/ZTROISDOJoRVhG3oYwlI6co/pGHNQQAwLAuXTJi98NzU2rVGS7+
 FkJdYPt8Yk6yQ/mcWUgUXmvQTFYohT5I4zX62pUI/WhrN0SShZTzkVEdd+SFCIIZuJTGaQEzRRg
 VdpGlQB/hnKUvvEwFH5Wigk2pzfn8cgCXnpAf+FJsia4++Fp9Pc3n24n3wltUqToLUjQvIdQdRT
 iQHbhEPj5rH+nsPMrobg3IBU0bdQPR8VJAtdTr1vZBZG+euCY5kkYhxsZhIS+5n9aTTayTd3QOE
 DpNz7q9newLeFz8GikGJnDKEMBTIcb6FQfo4OYJ2Z2vfkZkS5Se/NDtVu7tUIdoaMqUw
X-Received: by 2002:a05:6a00:1408:b0:8c2:5120:4218 with SMTP id
 d2e1a72fcca58-8e7c4699a58mr3080151b3a.7.1797014940929; 
 Fri, 11 Dec 2026 10:49:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v7 35/69] net/idpf: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:50 -0800
Message-ID: <20261211184829.1063545-36-stephen@networkplumber.org>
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

