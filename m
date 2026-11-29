Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7C5606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nAybXZTp
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E839D410E3;
	Sun, 29 Nov 2026 21:51:12 +0100 (CET)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by mails.dpdk.org (Postfix) with ESMTPS id 3DDE2410D0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:09 +0100 (CET)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so4167233a91.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985468;
 x=1796590268; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UABq+kEzYixo4X3EsjLwE+zUhMBlNrpVrlJmrqWlfWM=;
 b=nAybXZTp5G+HkNd0ZBBEbui0u66jd6V/0DDFmt9deAHYLfkQBrZB5iIdjrrp4H0vlk
 IRUo2ioEjTD68SZerDNwItVIDSKgYUzMApQA4ghORb+5RtLRCQOTDKJI+jezTVwaKDlT
 gB2gAPAlfvJVdtEVjZxGizWs7r4U822/mY7Ng0Dg1M6wA2LAWWa/Jp6aBjkEeOOoI+DU
 KXNEOet2G1r25i9RZkXo0ygMnXbnSg10qhGd2pyWdph8xbu/N3KpsJWy4H6M+Yz25K7X
 D3+Nv84jPj7VDGskeFvGXXlytgl68Q2Ph+gQKkWg8fneVsC6N92I52QcX+EYE49h1P0G
 XsIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985468; x=1796590268;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UABq+kEzYixo4X3EsjLwE+zUhMBlNrpVrlJmrqWlfWM=;
 b=bNgLVUL0AjcCcA34A0jgZBeByNozVrpO0EIXtq+k/rPyEonyF5SlhmEMr5jMyX9OpL
 Rc+WrCTFNPCZSq4GMMInxdUXjDyzGqMhNHh8m/eVwOT6e0s2Zgl/79ylFndioW4EOBgC
 Q+RM1ZPSfeTIzxsDA85WKejjzNXLNBblXmbsLo8fOk6CHAJYiG6SlwYnfVLT+oDORpmg
 aYHvnp00x6bxOaDf0WyE916WKfqufzvCaf3WFFWp5elqvSLYySVmI5x5n+prbtAT7dQf
 8ZCYm7LAWhRQsMnecnpqLdmcEDaMZLkJjWhl/vHdfWUDLe3NcfeY3QUcd8SPE3MQlqGi
 9opw==
X-Gm-Message-State: APuU4Z/4hiqaqvoW81ei2CA1eJ55Tq6PH23Wpc5ITtnG2COf6a4rucyE
 6+JJkdM8zNGQ08R62iH01gnfAZQcB5qTUOkwDg6q147tMJqGfkmryrwobmuziiS8nTzATMyUqzN
 vRauX
X-Gm-Gg: AZFdTZe7I3jYj80YKal9+fxtq/Z5nhTloM8k+ZinRiz0OQUmnnAM+DeaEK0FGWbja36
 bdmBMFhOiR94HG/aJO+zu47WT+2Q5OciquMDiQkSWUaIndWFefAQw60Luz9aM205+a+1PiUCMd6
 xcFcwqwfc8yQFY779/zSk/lUdRbpl9A4Z5JIfcPFYhlfKhbVkLj5XLc8fGp3Ip8/j7HDsCyW4uR
 ebk2HTZ87771YEtCHTOsuOoig5gEjELMonb2lrd9NArG9Lvv7uEoctF7ECCD2FFETG9xmlIAiNZ
 CRxO+Uxjya5jmgwbkqpPyCnGEcHxoSBIq4cFfa5YHOTOAEpFR5gc3kZ9afkNqFifs3DhLCbaShn
 CF+12l+cZB5mLZtJoackT6cMS9x65ZEegZD2FH2LaUCKavxsydXE8NY4YrqZiLeFoRwSLO9RicD
 v8P1gPrP2MENxTNXlq4NilzB0iFbUh/eEG/pbnY8ooIQAFSEovltH8lM1/f3uQQlMw34UuOxZbt
 w9Lg401rn+NTWwNi3OGbKhX7XAw0sspJrHW4DTjU/N4HYz+pFM/G4L1DXzeU2lrrS7ySSfjdl3J
 I8aljgjdww1uUrLgOVExnn5Ry2enqZHhclgD9KXrSBOH3/muH4fkf0U9hj1qRqRVYs05GNulII8
 JsBsdBL2ZAiIMbQ==
X-Received: by 2002:a17:90b:3e48:b0:3ac:adce:60ad with SMTP id
 98e67ed59e1d1-3b41c98a343mr26890342a91.22.1795985467722; 
 Sun, 29 Nov 2026 12:51:07 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.51.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:51:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH 40/45] mldev: make device lookup helper static
Date: Sun, 29 Nov 2026 12:49:25 -0800
Message-ID: <20261129205006.1440292-41-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_ml_dev_pmd_get_dev() is only used inside rte_mldev.c.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/mldev/rte_mldev.c     |  2 +-
 lib/mldev/rte_mldev_pmd.h | 14 --------------
 2 files changed, 1 insertion(+), 15 deletions(-)

diff --git a/lib/mldev/rte_mldev.c b/lib/mldev/rte_mldev.c
index 2381af75c7..a40b7c5d4d 100644
--- a/lib/mldev/rte_mldev.c
+++ b/lib/mldev/rte_mldev.c
@@ -23,7 +23,7 @@ struct rte_ml_op_pool_private {
 	uint16_t user_size; /* Size of private user data with each operation. */
 };
 
-struct rte_ml_dev *
+static struct rte_ml_dev *
 rte_ml_dev_pmd_get_dev(int16_t dev_id)
 {
 	return &ml_dev_globals.devs[dev_id];
diff --git a/lib/mldev/rte_mldev_pmd.h b/lib/mldev/rte_mldev_pmd.h
index 6cf50662c5..6278cc5a2a 100644
--- a/lib/mldev/rte_mldev_pmd.h
+++ b/lib/mldev/rte_mldev_pmd.h
@@ -40,20 +40,6 @@ struct rte_ml_dev_pmd_init_params {
 
 struct rte_ml_dev;
 
-/**
- * @internal
- *
- * Get the ML device pointer for the device. Assumes a valid device index.
- *
- * @param dev_id
- *	Device ID value to select the device structure.
- *
- * @return
- *	The rte_ml_dev pointer for the given device ID.
- */
-struct rte_ml_dev *
-rte_ml_dev_pmd_get_dev(int16_t dev_id);
-
 /**
  * @internal
  *
-- 
2.53.0

