Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAB6606A327
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 22:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuW56UNs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BA9514028F;
	Thu, 10 Dec 2026 23:36:06 +0100 (CET)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com
 [209.85.221.170])
 by mails.dpdk.org (Postfix) with ESMTPS id F0F0C4025A
 for <dev@dpdk.org>; Thu, 10 Dec 2026 23:36:04 +0100 (CET)
Received: by mail-vk1-f170.google.com with SMTP id
 71dfb90a1353d-5f0253fb411so103305e0c.2
 for <dev@dpdk.org>; Thu, 10 Dec 2026 14:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942164; x=1797546964; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aTeWBXk7BYj0P/GTzFq5AKMMKun4LziYL6oeXv4Wyxc=;
 b=BuW56UNsqn/AAJtrktjTf/GTLhvJ+31TZnFMjLHEvPC1/7K0RpaeWO2HP0yz6xRLGn
 2PsJeRGxtDMHDvri5PF+y0PJR5mhWkY/qj2iIqqnMswlLeZhVAFyCP/GNwUhmMAMjZY3
 t+hHmgR2P3VCf1vXIPp4hR3XHkaXLdK3wsKpYbpTycgjquCfL1CawPLkTZVCO4DyGNIZ
 gTBE+cvb9CWQckvxcShCpTR4Fiu6b7dta7fFYWOArtOR1W2taolwYkt5egGGNa7vi8Cb
 Xdl6CT/YcTbSwOpOlRuZovqVP6q86/z8xsoiaXOZ/71Nyhn6q5Swqi97CH9ae0UmXeaP
 QrOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942164; x=1797546964;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aTeWBXk7BYj0P/GTzFq5AKMMKun4LziYL6oeXv4Wyxc=;
 b=dAVTYoRue6CxXrr8JyFlJsNDM+tuWXu9zz73rHTuxnpR8SbL6PrU9tY+HH0yTl1SGi
 JcmYvAftV3NZrbAXnxT3zx9H04sGVkQ74vWXfE1YpSnVy7WZih9xzQWFeY/69CWtpy2w
 Oogzx+A6o7jRiFvd5M9TYRvTgqujkvnocIL3GNi91CDqh1U1hbakJ4WylT1keAT2P9lG
 p6mCMTxnSlyhV1rduYNDgoqMTyJxtqOWbTQjRn2EI+YI4ke2lyEGzLrRtwKvaxiobM04
 VOOiVJcDJw9L7SzJFIZ/T1wER9owTNbdPxmPm+kanWOPyjOxkOlgPkvUrJ8IzfVStVZt
 QNNg==
X-Gm-Message-State: AB4q+uErME1935UKqGpGlkctWFsc2mw9No5Uj/ZoPvrQA2h5zMvBy0sI
 xrYsFNYTTwnf3FhKWWFFGL2NstFiyrOtFPFULjaADnrhRZa1BYr3r6E8oztmAcq8
X-Gm-Gg: AZFdTZet3+10mcDCVRdDrt4qhPm2m/F7jaIHZMVEjkWs1EsX16DtOVCwE8o46D4lS+D
 rzeCPrPQ8UktXLWfY2rMUJ9LhFC4fnvwYsWy6/wJcU9oxQ8sSLLbq1/uVHSYfi+cpJ+Sg4ygvPG
 2nERvKb+c2Hs1ChgUZHb/0rwhVS+OqLNf0IaghRPTxNGAa1mHXrR3sgitCWSBMilGaIu7uYCWb3
 Mn2XzyEqx7+ESCokf1RjkKlcpgRWgDdT7WftjmSaEUXwBvNVGWVX2KGyPlKobc8o9YR7pQNrTy8
 ecXcZpD5Y9S8oZUc540Kc7oTNLG5DKpgNNhPjS/Gfx65JueggeuN9br7uYi7WEgFVwyz0ETQtBm
 1Gt6JkXPWPcxIKaq5r7hImZyGHFHgXKh2zVsoq3DlFtT/FjPydlKXHoo0U8eRorVngIxL1HVvd9
 HDhT5R1y/PJrUuTOTyQLELvqtVtCCETEetmAdL2GTfO9ovigY2Qjf1VosGnDR9ddFaNLGOXFOXU
 +bDhbhBIJnJzf9VSsf72w2/IsQ41nmhB4xUBLCEDyMZGKidyOoBaqCvSJCB3HFWrGvqV4kTtKYf
 qB1GA4+fi8yiA0LRPqAW9xGZSNSueR8BseMIvAIpfqwf90F+Bp0XhtH2kfL1C+C26sZAQ5l6ENo
 216MU8l1yEkmyS0mpQmIPzZQm2aPTh0dkiPRh4otLZvobb8/8BPVIMPw5Ia2070ng401saBvK7S
 s=
X-Received: by 2002:a05:6122:6081:b0:5ea:d14a:ef8f with SMTP id
 71dfb90a1353d-5f0675aed35mr785414e0c.4.1796942163714; 
 Thu, 10 Dec 2026 14:36:03 -0800 (PST)
Received: from Christopher.lan ([68.200.10.115])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5f068aca5a0sm139437e0c.0.2026.12.10.14.36.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:02 -0800 (PST)
From: Christopher Onyiuke <chrisonyiuke@gmail.com>
To: dev@dpdk.org
Cc: Jerin Jacob <jerinj@marvell.com>, Kiran Kumar K <kirankumark@marvell.com>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Zhirun Yan <yanzhirun_163@163.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>, stable@dpdk.org
Subject: [PATCH] graph: fix cluster array loss on realloc failure
Date: Thu, 10 Dec 2026 17:35:58 -0500
Message-ID: <20261210223558.57652-1-chrisonyiuke@gmail.com>
X-Mailer: git-send-email 2.47.3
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When realloc() fails, cluster_add() assigns the result directly to
cluster->graphs. The original array is lost, and cluster->size has
already been doubled. Use a temporary pointer and update both fields
only after a successful allocation.

Bugzilla ID: 2110
Fixes: af1ae8b6a32c ("graph: implement stats")
Cc: stable@dpdk.org

Signed-off-by: Christopher Onyiuke <chrisonyiuke@gmail.com>
Tested-by: Christopher Onyiuke <chrisonyiuke@gmail.com>
---
 lib/graph/graph_stats.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/graph/graph_stats.c b/lib/graph/graph_stats.c
index b87b5707f7..19ef5ee25b 100644
--- a/lib/graph/graph_stats.c
+++ b/lib/graph/graph_stats.c
@@ -340,7 +340,8 @@ static int
 cluster_add(struct cluster *cluster, struct graph *graph)
 {
 	rte_graph_t count;
-	size_t sz;
+	size_t new_size;
+	struct graph **new_graphs;
 
 	/* Skip the if graph is already added to cluster */
 	for (count = 0; count < cluster->nb_graphs; count++)
@@ -349,11 +350,12 @@ cluster_add(struct cluster *cluster, struct graph *graph)
 
 	/* Expand the cluster if required to store graph objects */
 	if (cluster->nb_graphs + 1 > cluster->size) {
-		cluster->size = RTE_MAX(1, cluster->size * 2);
-		sz = sizeof(struct graph *) * cluster->size;
-		cluster->graphs = realloc(cluster->graphs, sz);
-		if (cluster->graphs == NULL)
+		new_size = RTE_MAX(1, cluster->size * 2);
+		new_graphs = realloc(cluster->graphs, sizeof(*new_graphs) * new_size);
+		if (new_graphs == NULL)
 			SET_ERR_JMP(ENOMEM, free, "Failed to realloc");
+		cluster->graphs = new_graphs;
+		cluster->size = new_size;
 	}
 
 	/* Add graph to cluster */
-- 
2.47.3

