Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF7E606A32C
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=nIYL713w
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DE090400D9;
	Mon, 14 Dec 2026 14:52:32 +0100 (CET)
Received: from pmg.amicon.ru (unknown [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id 639A34026D;
 Wed,  9 Dec 2026 12:38:54 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id 5FBF4101DBB;
 Wed, 09 Dec 2026 14:38:51 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1796816331; h=from:subject:to:date:message-id;
 bh=KPxhCqUOiRXJbJeQD051R8a+2JzxPhU5jLLq6FLSkIg=;
 b=nIYL713w3Ks8D71fjZeeg3VgHoIkMmvGg/1bTHbvTSCoCHu0BvRzB3aYRRcl8WUyqFO5cl/Sr9D
 5IqVmZnnMpzOQUQujHlSOmNNLW5LWS5NTEOLY5pWecIRc3SxCe6pb09Zlfnym4UfOtujLemFYN7Ka
 tFejsnyjY0nYzplZ7zqWR9CyRELaKYa1dpkosTaC04uZfpkSRNGaO+6VGOxG5AUlZC8RAp1pM2uPF
 DkvkHfcJMVHNW8U8FugiiEmkSRd04u3uoHgmFDEKVab5bGHecPjoqWnlW8epdjyD3jCKBFtfeCYIw
 CvhNFh6F1yMUgrTEFHEUgf0AK+Sal4te1XEA==
From: Artem Novikov <naa@amicon.ru>
To: <bruce.richardson@intel.com>, <anatoly.burakov@intel.com>
CC: <dev@dpdk.org>, <stable@dpdk.org>, <rrv@amicon.ru>,
 <paul.m.stillwell.jr@intel.com>, <sdl.dpdk@linuxtesting.org>, Artem Novikov
 <naa@amicon.ru>
Subject: [PATCH] net/ice/base: fail when a new scheduler node is missing
Date: Wed, 9 Dec 2026 14:38:44 +0300
Message-ID: <20261209113844.34002-1-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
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

If a scheduler node cannot be found after ice_sched_add_node() succeeds,
ice_sched_add_elems() breaks out of its loop without changing the zero
status. When the first node is missing, first_node_teid is also left
unchanged. Callers such as create_sched_node_recursive() then use an
uninitialized or stale TEID after the reported success.

Return a configuration error when the new node is missing, so callers
stop before using the output TEID.

Fixes: 93e84b1bfc92 ("net/ice/base: add basic Tx scheduler")
Cc: stable@dpdk.org
Signed-off-by: Artem Novikov <naa@amicon.ru>
---
 drivers/net/intel/ice/base/ice_sched.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/intel/ice/base/ice_sched.c b/drivers/net/intel/ice/base/ice_sched.c
index 7e1defa955..723f9c49b3 100644
--- a/drivers/net/intel/ice/base/ice_sched.c
+++ b/drivers/net/intel/ice/base/ice_sched.c
@@ -993,6 +993,7 @@ ice_sched_add_elems(struct ice_port_info *pi, struct ice_sched_node *tc_node,
 		new_node = ice_sched_find_node_by_teid(parent, teid);
 		if (!new_node) {
 			ice_debug(hw, ICE_DBG_SCHED, "Node is missing for teid =%d\n", teid);
+			status = ICE_ERR_CFG;
 			break;
 		}
 
-- 
2.56.0


