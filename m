Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49415606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K5pWSeKu
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D95F401E3;
	Tue, 15 Dec 2026 08:49:17 +0100 (CET)
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72])
 by mails.dpdk.org (Postfix) with ESMTPS id EF5E9401EF
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:15 +0100 (CET)
Received: by mail-oa1-f72.google.com with SMTP id
 586e51a60fabf-45a07949855so455188fac.2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320955; x=1797925755; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wJUh1wuaZPNcFLF1pkOxdnJZvgFA0dJqhNlmWUhnwa4=;
 b=K5pWSeKuQGiHwrU356gxxE4Rq5qH/cgNEVk8XfGU4NUVzagK2rbpo2rrxu8ha07bSS
 TeP/QdY/L2fHP8T7vgdjGmiYguhAMsLpR0c+U47bcsW9Fp152hqhzdegedE36v/x7Un2
 WAmhwYRMWSpGcF4qvOtIeIZCqHdMIVmh2iavMbgkSlyxju0oVuDZ7At+PWkIVuEOMCio
 W7SGI6SI0Fj/6Si6lC+q69JnpL+gkTAi0GyEUaf5Hq7o3WHNNKwe9/F2PtxpQfbxrE8/
 uzxGrNO/ww0RwOcIDGL1fJtIve+muiLB6ZIGrX3C/qHxzdVd2b8da6SOxwW6VNamZ1zM
 LpBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320955; x=1797925755;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wJUh1wuaZPNcFLF1pkOxdnJZvgFA0dJqhNlmWUhnwa4=;
 b=R5lzSkKmHDgrxiQLoOW1Pjzo9DaI7Crq2ndhjUR+Mcps19sSQXXWBwqnpXUo3d6M/Y
 S7i4sdOxl8FZVid2/4k/ezj9XWEEJ2MqNT222KcsBbMBn8JW78+pKmFmmuZ6upJKU62/
 6CEhsuw72VBdluTeSCmtQo1TlF/L2TerJvfApRahNH3dowCMCmcsTOjNZ4syS1KkgfDu
 xtJfsumPAcLgS7jnBQGU9/hPsxG40lC8ED8PRYk98QfGusLOIc4RML55o67O/8SAeICt
 vFLf/O7yDxeefziRM7GxKfhm8+N6ssb5BKNLsWQ96DO2v/h87MvwoDSmRgmD2ZWrC02d
 94uQ==
X-Gm-Message-State: APuU4Z8XehGlVpyZEM3nO8FGuxr3uX0IaEdQbmPHbkxIM3j6FJNrvwBL
 GHJqLDBmdPyrcJystf0fz144PQwRxXzWt7k+VobcsNY0+7dpWHMfXsFbR45KN9b9W56tjbDc6Ib
 TsKuMYh305f9uWQ==
X-Received: from iljm11.prod.google.com ([2002:a05:6e02:deb:b0:54f:e332:65c0])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1342:b0:71b:b200:2697 with SMTP id
 006d021491bc7-71c62362432mr7952232eaf.24.1797320954536; 
 Mon, 14 Dec 2026 23:49:14 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:51 -0800
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-6-joshwash@google.com>
Subject: [PATCH v3 05/12] net/gve: do not count unsent DQO Tx packets as
 oerrors
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>, Junfeng Guo <junfengg@nvidia.com>,
 Jeroen de Borst <jeroendb@google.com>, Rushil Gupta <rushilg@google.com>
Cc: dev@dpdk.org, stable@dpdk.org, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In DPDK, unsent packets in a burst due to ring exhaustion are returned
to the application. Such packets should not be counted as errors, as
they were not dropped, and the packets themselves have no errors.
gve_tx_burst_dqo() erroneously counts such packets as oerrors,
artificially inflating the statistic.

Count only packets actually dropped and freed by the driver
(nb_tx - nb_sent) in errors.

Fixes: 98e3bbc9159b ("net/gve: support basic stats for DQO")
Cc: stable@dpdk.org

Signed-off-by: Joshua Washington <joshwash@google.com>
Reviewed-by: Jasper Tran O'Leary <jtranoleary@google.com>
---
 drivers/net/gve/gve_tx_dqo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/gve/gve_tx_dqo.c b/drivers/net/gve/gve_tx_dqo.c
index 72730eb1c5..db432fd2f6 100644
--- a/drivers/net/gve/gve_tx_dqo.c
+++ b/drivers/net/gve/gve_tx_dqo.c
@@ -480,7 +480,7 @@ gve_tx_burst_dqo(void *tx_queue, struct rte_mbuf **tx_pkts, uint16_t nb_pkts)
 
 		txq->stats.packets += nb_sent;
 		txq->stats.bytes += bytes;
-		txq->stats.errors += nb_pkts - nb_sent;
+		txq->stats.errors += nb_tx - nb_sent;
 	}
 
 	return nb_tx;
-- 
2.56.1.987.g2ec0ab4260-goog

