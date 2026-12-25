Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4871606A336
	for <dpdk-dev@archiver.kernel.org>; Fri, 25 Dec 2026 08:55:29 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D866C40260;
	Fri, 25 Dec 2026 09:55:27 +0100 (CET)
Received: from spam01.hygon.cn (unknown [101.204.27.37])
 by mails.dpdk.org (Postfix) with ESMTP id 7154A40251;
 Fri, 25 Dec 2026 09:55:26 +0100 (CET)
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jwfhD18j0zTGxM;
 Fri, 25 Dec 2026 16:55:24 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jwfhC2yzXzTGxM;
 Fri, 25 Dec 2026 16:55:23 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
 by maildlp1.hygon.cn (Postfix) with ESMTPS id CCEED110B9;
 Fri, 25 Dec 2026 16:55:13 +0800 (CST)
Received: from kk5.hygon.cn (172.19.22.47) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Fri, 25 Dec
 2026 16:55:22 +0800
From: Liangxing Wang <wangliangxing@hygon.cn>
To: <aman.deep.singh@intel.com>, <stephen@networkplumber.org>
CC: <dev@dpdk.org>, <pascal.mazon@6wind.com>, <stable@dpdk.org>
Subject: [PATCH] app/testpmd: fix stale source MAC on forwarding restart
Date: Fri, 25 Dec 2026 16:56:04 +0800
Message-ID: <20261225085605.3863629-1-wangliangxing@hygon.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "mac_addr set" command updates the default MAC address in ethdev
but not the copy cached by testpmd. If forwarding is restarted
without restarting the port, modes such as txonly and mac still send
packets with the old source MAC address.

Refresh the cached MAC address of each forwarding port before
starting the forwarding engines.

Fixes: 5852bf6ae1fa ("app/testpmd: add default MAC set command")
Cc: stable@dpdk.org

Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
---
 app/test-pmd/testpmd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/app/test-pmd/testpmd.c b/app/test-pmd/testpmd.c
index d6211a9a8a..1bbb008c68 100644
--- a/app/test-pmd/testpmd.c
+++ b/app/test-pmd/testpmd.c
@@ -2590,6 +2590,14 @@ start_packet_forwarding(int with_tx_first)
 	if (!pkt_fwd_shared_rxq_check())
 		return;
 
+	/* The default MAC address may have changed since the port started. */
+	for (i = 0; i < cur_fwd_config.nb_fwd_ports; i++) {
+		portid_t pid = fwd_ports_ids[i];
+
+		if (eth_macaddr_get_print_err(pid, &ports[pid].eth_addr) != 0)
+			return;
+	}
+
 	if (stream_init != NULL) {
 		update_queue_state(RTE_PORT_ALL);
 		for (i = 0; i < cur_fwd_config.nb_fwd_streams; i++)
-- 
2.43.0


