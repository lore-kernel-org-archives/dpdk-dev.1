Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE8D606A31F
	for <dpdk-dev@archiver.kernel.org>; Wed, 30 Dec 2026 08:32:21 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0D83B401CC;
	Wed, 30 Dec 2026 09:32:18 +0100 (CET)
Received: from spam01.hygon.cn (unknown [101.204.27.37])
 by mails.dpdk.org (Postfix) with ESMTP id B8CEC400FB;
 Wed, 30 Dec 2026 09:32:15 +0100 (CET)
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jzjx92qbVzg1ck;
 Wed, 30 Dec 2026 16:32:13 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jzjx74pYZzg1cl;
 Wed, 30 Dec 2026 16:32:11 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
 by maildlp1.hygon.cn (Postfix) with ESMTPS id 070E44DA8D;
 Wed, 30 Dec 2026 16:32:05 +0800 (CST)
Received: from kk5.hygon.cn (172.19.22.47) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Wed, 30 Dec
 2026 16:32:10 +0800
From: Liangxing Wang <wangliangxing@hygon.cn>
To: <aman.deep.singh@intel.com>, <stephen@networkplumber.org>
CC: <dev@dpdk.org>, <stable@dpdk.org>
Subject: [PATCH v2] app/testpmd: fix reading peer MAC addresses from a file
Date: Wed, 30 Dec 2026 16:32:53 +0800
Message-ID: <20261230083253.20951-1-wangliangxing@hygon.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225065926.3841202-1-wangliangxing@hygon.cn>
References: <20261225065926.3841202-1-wangliangxing@hygon.cn>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using --eth-peers-configfile, fgets() retains the trailing
newline, causing rte_ether_unformat_addr() to reject an otherwise
valid MAC address with the following error:

    Bad MAC address format on line 1

This affects all multi-line configuration files as well as
single-line files ending with a newline.

Stop at the first space, tab, CR, LF or '#' to handle LF and CRLF
line endings and allow inline comments.

Fixes: d036e6a149b7 ("net: be more restrictive with ethernet address format")
Cc: stable@dpdk.org

Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
---
 app/test-pmd/parameters.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/app/test-pmd/parameters.c b/app/test-pmd/parameters.c
index 9967e49881..7fb38a8f75 100644
--- a/app/test-pmd/parameters.c
+++ b/app/test-pmd/parameters.c
@@ -581,6 +581,8 @@ init_peer_eth_addrs(const char *config_filename)
 		if (fgets(buf, sizeof(buf), config_file) == NULL)
 			break;
 
+		/* The address ends at whitespace or a comment. */
+		buf[strcspn(buf, "# \t\r\n")] = '\0';
 		if (rte_ether_unformat_addr(buf, &peer_eth_addrs[i]) < 0) {
 			fprintf(stderr, "Bad MAC address format on line %d\n",
 				i + 1);
-- 
2.43.0


