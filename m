Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3E6606A321
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=infotecs.ru header.i=@infotecs.ru header.a=rsa-sha256 header.s=mx header.b=H8cgVgUJ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CCFF6401D2;
	Tue, 15 Dec 2026 09:13:00 +0100 (CET)
Received: from mx0.infotecs.ru (mx0.infotecs.ru [91.244.183.115])
 by mails.dpdk.org (Postfix) with ESMTPS id 969A9401C5;
 Tue, 15 Dec 2026 09:12:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx0.infotecs.ru 5B4E52C0AF8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=infotecs.ru; s=mx;
 t=1797322378; bh=quhTkCIh/Scdf3JENv+1f81XxnmZ34meKuXblZwx1Vc=;
 h=From:To:CC:Subject:Date:From;
 b=H8cgVgUJtoWtwr8Uk8ySkRB4Z9zJrRTEWkt+fzTGJkQvdluGQ7hGj9KGuK/sFhYb7
 3TMs3mPbeaRNGj1MD3CTeAt1P4rVeJPxTX2u/huhPuc2rzs2xzdRWOkyf52eCMxLbk
 Yu4mWQUm2t36uDUS+808SEfajhWeGatp9WO7C3Jo=
Received: from mx0.infotecs-nt (localhost [127.0.0.1])
 by mx0.infotecs.ru (Postfix) with ESMTP id 5B4E52C0AF8;
 Tue, 15 Dec 2026 11:12:58 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx0.infotecs-nt 245CA2C0A71
Received: from msk-exch-02.infotecs-nt (msk-exch-02.infotecs-nt [10.0.7.192])
 by mx0.infotecs-nt (Postfix) with ESMTP id 245CA2C0A71;
 Tue, 15 Dec 2026 11:12:58 +0300 (MSK)
From: Evgeny Sokolov <Evgeny.Sokolov@infotecs.ru>
To: Kishore Padmanabha <kishore.padmanabha@broadcom.com>, Ajit Khaparde
 <ajit.khaparde@broadcom.com>
CC: <dev@dpdk.org>, <stable@dpdk.org>, <stuart.schacher@broadcom.com>, Evgeny
 Sokolov <Evgeny.Sokolov@infotecs.ru>
Subject: [PATCH] Adding type casts for the case when the int size is 16 bits
Date: Tue, 15 Dec 2026 08:12:55 +0000
Message-ID: <20261215081255.835496-1-Evgeny.Sokolov@infotecs.ru>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: msk-exch-02.infotecs-nt (10.0.7.192) To
 msk-exch-02.infotecs-nt (10.0.7.192)
X-EXCLAIMER-MD-CONFIG: 208ac3cd-1ed4-4982-a353-bdefac89ac0a
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Interceptor-Info: not scanned
X-KSMG-AntiSpam-Status: not scanned, disabled by settings
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 3.0.0.9059,
 bases: 2026/12/15 06:00:00 #29111564
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 8
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Found by InfoTeCS on behalf of Linux Verification Center (linuxtesting.org) with SVACE.

Signed-off-by: Sokolov Evgeny <Evgeny.Sokolov@infotecs.ru>
Cc: stable@dpdk.org
Cc: stuart.schacher@broadcom.com
---
 drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)
 mode change 100644 => 100755 drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c

diff --git a/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c b/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c
old mode 100644
new mode 100755
index 81e335da59..c4ae5b1b89
--- a/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c
+++ b/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c
@@ -502,13 +502,13 @@ bnxt_pmd_global_reg_hndl_to_data(uint64_t handle, uint16_t *port,
 				 uint8_t *upar_id, uint8_t *type,
 				 uint16_t *udp_port)
 {
-	*type    = (handle >> ULP_GLOBAL_TUNNEL_TYPE_SHIFT) &
+	*type    = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_TYPE_SHIFT) &
 		   ULP_GLOBAL_TUNNEL_TYPE_MASK;
-	*upar_id = (handle >> ULP_GLOBAL_TUNNEL_UPARID_SHIFT) &
+	*upar_id = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_UPARID_SHIFT) &
 		   ULP_GLOBAL_TUNNEL_UPARID_MASK;
-	*port    = (handle >> ULP_GLOBAL_TUNNEL_PORT_ID_SHIFT) &
+	*port    = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_PORT_ID_SHIFT) &
 		   ULP_GLOBAL_TUNNEL_PORT_ID_MASK;
-	*udp_port = (handle >> ULP_GLOBAL_TUNNEL_UDP_PORT_SHIFT) &
+	*udp_port = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_UDP_PORT_SHIFT) &
 		   ULP_GLOBAL_TUNNEL_UDP_PORT_MASK;
 }
 
@@ -519,13 +519,13 @@ bnxt_pmd_global_reg_data_to_hndl(uint16_t port_id, uint8_t upar_id,
 				 uint64_t *handle)
 {
 	*handle = 0;
-	*handle	|=  (udp_port & ULP_GLOBAL_TUNNEL_UDP_PORT_MASK);
+	*handle	|=  ((uint64_t)udp_port & ULP_GLOBAL_TUNNEL_UDP_PORT_MASK);
 	*handle	<<= ULP_GLOBAL_TUNNEL_UDP_PORT_SHIFT;
-	*handle	|=  (port_id & ULP_GLOBAL_TUNNEL_PORT_ID_MASK) <<
+	*handle	|=  ((uint64_t)port_id & ULP_GLOBAL_TUNNEL_PORT_ID_MASK) <<
 		ULP_GLOBAL_TUNNEL_PORT_ID_SHIFT;
-	*handle	|= (upar_id & ULP_GLOBAL_TUNNEL_UPARID_MASK) <<
+	*handle	|= ((uint64_t)upar_id & ULP_GLOBAL_TUNNEL_UPARID_MASK) <<
 		ULP_GLOBAL_TUNNEL_UPARID_SHIFT;
-	*handle |= (type & ULP_GLOBAL_TUNNEL_TYPE_MASK);
+	*handle |= ((uint64_t)type & ULP_GLOBAL_TUNNEL_TYPE_MASK);
 }
 
 /* Sets or resets the tunnel ports.
-- 
2.47.3

