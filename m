Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646B8606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XRm19gtj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 37EBA42E58;
	Fri, 11 Dec 2026 20:30:23 +0100 (CET)
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com
 [209.85.210.72])
 by mails.dpdk.org (Postfix) with ESMTPS id 3E6CC42E52
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:21 +0100 (CET)
Received: by mail-ot1-f72.google.com with SMTP id
 46e09a7af769-862b952fb06so1118909a34.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017420; x=1797622220; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wJUh1wuaZPNcFLF1pkOxdnJZvgFA0dJqhNlmWUhnwa4=;
 b=XRm19gtj6XzT82ao5tpXEXKZgfFBL3+sY1NyNTYH0Dcrvc9JpS4CYJFOV69PE38FZF
 qc2h90Kt3Uuge9Qxr6vr0pTBt9ShEPiwq+eMq/TcFD5kEN931V9aOIcfAqRCzbWnB8N1
 JwfWbQp0zxKddHEoiI5XvCj7xgwwq9+9CawO8h6OQcMCn84bfrBGWGPshRG7lqIvtjWt
 FhpYdImZkAaq7C6hJig8Ft2tE3TA53s3m08bOKeLqpt2FhTJ3oyLAcdQyrpglb2RsDY4
 THDZXQjVWEbPWJQytmE+BG5PkXcwl4B0Cj8qn6JyErcDMIkPp0bDsDaIiEgM1ToPk+d4
 HOLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017420; x=1797622220;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wJUh1wuaZPNcFLF1pkOxdnJZvgFA0dJqhNlmWUhnwa4=;
 b=I/x4txqVFgz9ie3FZKgUmBwBG42Go5OwtGZ/tYY45IGzt4Kk4zIwwn7szNIJjrljCL
 ESMyvXeckmBNKvAyarwTfSoSC668pKAfMEpq8GmebOi8DTm+2pdDhTmqo3Q7ubAOX2+A
 cXQOXSh7bXiWled48byDBvRuZ1WbXuXQ0nqMivoKuB6ifxDQAu2Lkg6VEfsqtStVGRMH
 82qLs6hEdGWsnZ1hDMyVZGjG/cwRDQ01Z95CA197a1VAaJ1Hph+ctMBK2L6cpddMbw5v
 gXD0SiKmyCj/iWhjtDSkspHd9RbAR262p/g5+WwRu7Te+X+sQcKjoEpQ3yPK81THGoXe
 JfBg==
X-Gm-Message-State: APuU4Z9EqTyHuN6rFEUZDQ+fNXLFDIXo3nrS8mlAevfWzNUB1GeFUE1w
 LHjB9GgUnMCPTe5Mg73mWPA0zPua4UezCa1ca2J15iBftQpI3TvIXUx3NKUE//yReeAwvyh5o19
 Fyyq7+SvWJ987zw==
X-Received: from jabkc9.prod.google.com ([2002:a05:6638:a509:b0:601:e61d:c88c])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3196:b0:567:cbf5:bb96 with SMTP id
 5614622812f47-57fc6335dabmr4006105b6e.44.1797017419723; 
 Fri, 11 Dec 2026 11:30:19 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:57 -0800
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-6-joshwash@google.com>
Subject: [PATCH v2 05/12] net/gve: do not count unsent DQO Tx packets as
 oerrors
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>,
 Jeroen de Borst <jeroendb@google.com>, 
 Rushil Gupta <rushilg@google.com>, Junfeng Guo <junfengg@nvidia.com>
Cc: dev@dpdk.org, blasko@google.com, jtranoleary@google.com, stable@dpdk.org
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

