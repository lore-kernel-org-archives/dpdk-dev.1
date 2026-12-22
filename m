Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07818606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 18:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=eDvM6DqF
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 05B87401DB;
	Tue, 22 Dec 2026 19:46:32 +0100 (CET)
Received: from forward504d.mail.yandex.net (forward504d.mail.yandex.net
 [31.44.14.20]) by mails.dpdk.org (Postfix) with ESMTPS id 68214401CC;
 Tue, 22 Dec 2026 19:46:30 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-48
 (mail-nwsmtp-smtp-production-main-48.yp-c.yandex.net)
 by forward504d.mail.yandex.net (postfix) with ESMTPS id 1954810000D;
 Tue, 22 Dec 2026 21:46:28 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-48 with ESMTPSA id
 PkkEXk9eCW20-9JXEmJBC; Tue, 22 Dec 2026 21:46:27 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797965187; bh=SzEpvn6PkceeaClbV/RgdwSQKYPbajGPCDBsIzWEOSE=;
 h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
 b=eDvM6DqFV8BeS98Jy3LCpeh2FKBrDSNN7sACDYuAjUfMt1O5BIiryhjuLkq+jCB4M
 JBiYCWByxlwlitjaA0j60tvpzkFpBFl1ytKeDZaQ/742t6IiOlFUVlKVrJON1BBJLr
 m+Y8ap3bK4bCrBeLAAIaw9wZcgxKdoSjsKL3SpIc=
Authentication-Results: mail-nwsmtp-smtp-production-main-48;
 dkim=pass header.i=@yandex.ru
From: Roman Khromenok <roma55592@yandex.ru>
To: dev@dpdk.org
Cc: thomas@monjalon.net, andrew.rybchenko@oktetlabs.ru,
 stephen@networkplumber.org, skori@marvell.com, stable@dpdk.org
Subject: [PATCH v2] ethdev: set dummy fast-path ops in secondary process
Date: Tue, 22 Dec 2026 20:46:24 +0200
Message-ID: <20261222184624.1036680-1-roma55592@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222093244.2fd5cf43@phoenix.local>
References: <20261222143704.973282-1-roma55592@yandex.ru>
 <20261222093244.2fd5cf43@phoenix.local>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a secondary process, rte_eth_dev_attach_secondary() does not call
eth_dev_set_dummy_fops(). The per-process rte_eth_dev fast-path
function pointers therefore stay NULL until a PMD sets them.

Many PMDs set only rx_pkt_burst and tx_pkt_burst in the secondary
probe path. rte_eth_dev_probing_finish() then copies the remaining
NULL pointers into rte_eth_fp_ops. After ethdev stopped checking
callbacks for NULL, calls such as rte_eth_tx_prepare() crash in the
secondary process.

Set the dummy fast-path ops in rte_eth_dev_attach_secondary(), the
same way rte_eth_dev_allocate() does in the primary. Drivers that
install their own ops after attach still override the dummies.

Fixes: 066f3d9cc21c ("ethdev: remove callback checks from fast path")
Cc: stable@dpdk.org

Signed-off-by: Roman Khromenok <roma55592@yandex.ru>
---
v2:
- Set dummy fast-path ops in rte_eth_dev_attach_secondary() instead of
  the TAP/TUN secondary probe paths. TAP needs no driver change.

 lib/ethdev/ethdev_driver.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/ethdev/ethdev_driver.c b/lib/ethdev/ethdev_driver.c
index e6f8d6fe85..d16fc4b142 100644
--- a/lib/ethdev/ethdev_driver.c
+++ b/lib/ethdev/ethdev_driver.c
@@ -191,6 +191,7 @@ rte_eth_dev_attach_secondary(const char *name)
 			name);
 	} else {
 		eth_dev = eth_dev_get(i);
+		eth_dev_set_dummy_fops(eth_dev);
 		RTE_ASSERT(eth_dev->data->port_id == i);
 	}
 
-- 
2.47.3
