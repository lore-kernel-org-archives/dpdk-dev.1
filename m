Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC063606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 14:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=ffT5I+Sc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9480340B9A;
	Fri,  4 Dec 2026 15:47:51 +0100 (CET)
Received: from pmg.amicon.ru (unknown [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id 918B940291;
 Thu,  3 Dec 2026 16:15:04 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id 875EB101A36;
 Thu, 03 Dec 2026 18:15:03 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1796310903; h=from:subject:to:date:message-id;
 bh=7fLuq0VjDooyUEmxm3njWxEv2gbSxMJsVVS8yLiIiyU=;
 b=ffT5I+Scz3cxQ4jnPXtqHpi2ShUcTQ9l5Xqc7M5ZC7V5iWJGy58X83bXFEf9GbxI5Ni+s0vwRuu
 KXf+0CBKVJzou4SUwISJ9VyrbJYhji2e4t9+Q1f3O7Q6ZQ5j5S/ehV2hTYF4jx2JwjSWAKx4VSWs5
 hRzVbDBm1PLxLlFszEwHSAD2p3RNO6KkppXvFG0yRSC7hKjKypEhiQ2rUbEAAZeLS5DeiKlrHiQgI
 jDzoCZFAXVohwaG5B8uXxaio98i45pxhzBlzUdBIEENBTgRyOfVCrT6mvUI+edP5BW9THtYK94Lki
 Y9XOLsGUclFkcCa0qGxBvIByvsUJScxA09LA==
From: Artem Novikov <naa@amicon.ru>
To: Bruce Richardson <bruce.richardson@intel.com>
CC: <dev@dpdk.org>, Wenzhuo Lu <wenzhuo.lu@intel.com>, <stable@dpdk.org>,
 <rrv@amicon.ru>
Subject: [PATCH] net/i40e: remove dead code in TM node parameter check
Date: Thu, 3 Dec 2026 18:14:56 +0300
Message-ID: <20261203151456.1857389-1-naa@amicon.ru>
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

The non-leaf node parameter validation rejects any non-NULL
wfq_weight_mode pointer because WFQ is not supported.

A later branch checks the same pointer again before dereferencing it.
This branch cannot be reached because every non-NULL pointer has
already caused the function to return.

Remove the unreachable check. This does not change the accepted input
or error handling.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 03a249b62bbd ("net/i40e: support adding TM node")
Cc: stable@dpdk.org
Signed-off-by: Artem Novikov <naa@amicon.ru>
---
 drivers/net/intel/i40e/i40e_tm.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/intel/i40e/i40e_tm.c b/drivers/net/intel/i40e/i40e_tm.c
index 6f7e8cc801..1d7355aa41 100644
--- a/drivers/net/intel/i40e/i40e_tm.c
+++ b/drivers/net/intel/i40e/i40e_tm.c
@@ -401,12 +401,6 @@ i40e_node_param_check(struct rte_eth_dev *dev, uint32_t node_id,
 				RTE_TM_ERROR_TYPE_NODE_PARAMS_N_SP_PRIORITIES;
 			error->message = "SP priority not supported";
 			return -EINVAL;
-		} else if (params->nonleaf.wfq_weight_mode &&
-			   !(*params->nonleaf.wfq_weight_mode)) {
-			error->type =
-				RTE_TM_ERROR_TYPE_NODE_PARAMS_WFQ_WEIGHT_MODE;
-			error->message = "WFP should be byte mode";
-			return -EINVAL;
 		}
 
 		return 0;
-- 
2.43.0


