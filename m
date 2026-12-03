Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A0A606A332
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 14:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=O6oORm6S
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C420C40B8C;
	Fri,  4 Dec 2026 15:47:50 +0100 (CET)
Received: from pmg.amicon.ru (mail.amicon.ru [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id B335340291;
 Thu,  3 Dec 2026 15:59:08 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id ACD9E1019B9;
 Thu, 03 Dec 2026 17:59:05 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1796309945; h=from:subject:to:date:message-id;
 bh=PxmK5ZaxtopRIk/LBgk08d2mV+mGAUcnEEH8bdUIuT8=;
 b=O6oORm6SKYneXlcjTg9vvaRiBU4z13dwTfIVdhmz//12ba1J8pI7TBDmC9cfhaBtxnbToxHT11k
 shL9aKOzxsQ+tLrGcSmPkizgOmXN1BNaGW792ev27aJ/gWc+M7y8dFm8KvoTtTCs6kdR94iD1CA2E
 tIwgWgIpzuC60q1+0Uz0CjeDSiw5w+PFwQzyzzkonuofSOvxfvDrNJntHDwMK1wxaec/DvhSk5+O3
 xsLWkZSkaf/qGuJwwThwhVJCM7yNCjYWojKk/3X2+3yF4B48PmOCr659cqEVKXALE6iO7KvObaxmc
 vrQghek2MACdhJhG4qAvRJNf5GcV/EzORoWQ==
From: Artem Novikov <naa@amicon.ru>
To: Bruce Richardson <bruce.richardson@intel.com>
CC: <dev@dpdk.org>, Beilei Xing <beilei.xing@intel.com>, <stable@dpdk.org>
Subject: [PATCH] net/i40e: fix buffer underflow in PCTYPE name handling
Date: Thu, 3 Dec 2026 17:58:20 +0300
Message-ID: <20261203145821.1741271-1-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Fri, 04 Dec 2026 15:47:46 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A PCTYPE entry with no matching protocols leaves its name empty.
Removing the trailing separator then writes outside the name buffer.

Skip entries with an empty name before removing the separator. An
entry without a name cannot match any customized PCTYPE.

Fixes: e163c18a15b0 ("net/i40e: update ptype and pctype info")
Cc: stable@dpdk.org

Signed-off-by: Artem Novikov <naa@amicon.ru>
---
 drivers/net/intel/i40e/i40e_ethdev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/intel/i40e/i40e_ethdev.c b/drivers/net/intel/i40e/i40e_ethdev.c
index 498c5c7ec4..ef2fc8c876 100644
--- a/drivers/net/intel/i40e/i40e_ethdev.c
+++ b/drivers/net/intel/i40e/i40e_ethdev.c
@@ -10815,6 +10815,8 @@ i40e_update_customized_pctype(struct rte_eth_dev *dev, uint8_t *pkg,
 				break;
 			}
 		}
+		if (!name[0])
+			continue;
 		name[strlen(name) - 1] = '\0';
 		PMD_DRV_LOG(INFO, "name = %s", name);
 		if (!strcmp(name, "GTPC"))
-- 
2.56.0


