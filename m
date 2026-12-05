Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A7D606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TLOthL8L
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3240F40E6E;
	Sat,  5 Dec 2026 21:53:09 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 48715427D7
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:06 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so998712b3a.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503985;
 x=1797108785; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=TLOthL8L499IqcsK2Xm2ISPFriYmptP/Bi1cxnz2gekAKIp4+R7mcMBij8cY6zuNgL
 M+DifFqulIGmRofQJ1QRZs0kr5KEWCbhsjVC7IzZ3K6D89aUee4iaezUs1iGveg+9HGg
 iSGAe5a/15+x/YQosViBEZYyDHQ2hLTYMPW+66mC+iWQ+PHPPyfgfYsDC4U1PWxEc9LM
 16aOS0Gjkj49HP2cb/k/jxt8ajSljqKv7k6tcJiGlq3gXdj0cVhcGISvOWNnGERaxIeF
 PqrDIMY+C8Ed74C/mCrXxcgqe+J3G/dw2BYY3xeXOtAYPrpYS9MkDCHS1wX/ap9IyV4R
 JDcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503985; x=1797108785;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=43a7EYtpc24T4gkTQQrMnxztrVVGJQjBiz81tysFfcI=;
 b=S0pmhmg7EcA75EkpstFi407QnQA2NJKtAU9cW/wXfohhNZitcHeGT6fNWKS/pbV1O6
 3pr3rYME6VE1ZLSiYOFzeWEMB8FRpMl+rjc1kQ0zjdny1tOwVY3gXtNdZled+eraaWkX
 0297e6vmSxiLzXWlGrGt8Q5FzPPdZQhLbQboEZKp4OGcEjd98bFnHKud5bZmTXlVuguS
 xgwYS5KDHpAo0cs4LiKsTcsJFua3z8+vmasn+b0TO2i/65srQBUeo0LYYTVQ78/NKcoN
 WqmpqRPXyGeq0TryarOStMG3yg6CU+8r553+kZ1wSAuX2bv/rUlh9QJDOWtCD7vUA6k6
 /A1Q==
X-Gm-Message-State: AB4q+uF9iQZSQJfgcZpvqK76U2iESB9Zn8IHcC3o1pcB7itwH6zsG/Q6
 33fl5VwzIU7Qf/WXP43K3RMq/uyS60KJH4Fo6EAm+2FbYEEKomL1XAjM0sGcK31Sugno6lfkQyb
 Ulwr2
X-Gm-Gg: AZFdTZdT8rfvWQ32kGCWNXMoPMP/iBKwXFKHvPqRZlG9qjR7GuyYz41qFOnWIk3aW9z
 wIkP3HGoVtMxSpNILEbMwBw1VAX/3N0ZsYB06d4sQOHm5pYk1ggKxekisKqmT81KWtgmb7Ihyuk
 IoiufNvUVP+f+AvVABupE+gD10UsujBZzIyj80PL1W/Acirg8ytPSWJvTqrnq7e/lsYfKAcv79L
 P1ISpbNEV6FoJTymT0XLmJWe6PZWmqrCHmojWggyLAN3SvfjsRbMwJJ8yfCFjc3KTG10n/H33iX
 R5KRWQp2Snfbrqx/FPIFSFEdwhsW1NJhVAcA6P5SzKC3GAbYwZf47n3wYBrGyKCUZONpfE4aLYo
 LZv+NFHd/rE4z62aHlrFWAOw5XRaAWLOU6w7Ab3Zfv16uQwo25ME17kJl+UJqFkchiokBSJv2/O
 F10TVGlNTsPakXaYLFKIM+brcjoEziX0jfg7eTSvnZIz8xjnXO3GoZ/ZWq8mxMf+uN21/95xCUV
 w9ln25d5HjfwSrWr3qpX7czdbCRnjZHAxh7w4LziKl7+YY+u/ya3FoM/iOgvZuUSTkFyBKdmRdO
 i/K1cQSaJa5H2cCV4F/62nRMcv5+oJALOqNUvGI0H/KT0ReTFROi1+T472aMyatRopiF
X-Received: by 2002:a17:90b:4d0b:b0:3b0:9e2c:9b5f with SMTP id
 98e67ed59e1d1-3b5e054f0d0mr5294196a91.2.1796503983687; 
 Sat, 05 Dec 2026 12:53:03 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:03 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v5 34/68] net/idpf: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:05 -0800
Message-ID: <20261205205221.1131118-35-stephen@networkplumber.org>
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

