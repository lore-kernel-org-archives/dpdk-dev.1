Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC469606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C1UNtJ4+
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1ABAB406B8;
	Fri, 18 Dec 2026 22:37:14 +0100 (CET)
Received: from mail-pg1-x546.google.com (mail-pg1-x546.google.com
 [IPv6:2607:f8b0:4864:20::546])
 by mails.dpdk.org (Postfix) with ESMTPS id 79B87406AB
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:12 +0100 (CET)
Received: by mail-pg1-x546.google.com with SMTP id
 41be03b00d2f7-ce412136ba7so410809a12.1
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629831; x=1798234631; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sIEu7J8T2El6CbvZICJF1f3Wdr97ztxFHT56gS5IqZg=;
 b=C1UNtJ4+B1tdJj1FtPzH1BxZIPvbvuyxASx496R93z9AjqKnWcC1lpzt6LJQRnogPy
 mVt/0abtunm2RS/xFYRBv7sO7fSO5yJqYqLrRCBdF3pozKFt6ldA15v2QbZYSJpi995Q
 vJ2t+5PjH/N0lyikI7tORm0lUgTkez5bgQbKJsKi6co1PhsNy++clyD4JZzEWTVXcH0H
 0fmojkchNX9xOea5RNVqJMSJAmJHZbTSoGI+zHqO5WOyWfoztiv75UxCEnpl4myOS2Ib
 gK7qICx1RhlR/ad5+HeIlGOEW5BNJ31jUc48bL6O06KHE9ViUH8GPmWlPhVHSe93Oaz1
 45iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629831; x=1798234631;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sIEu7J8T2El6CbvZICJF1f3Wdr97ztxFHT56gS5IqZg=;
 b=V6RUsDdfPJxlZuroys4xS9JWDtrvtwycaOVzwqKCscC+M24ch2jJK00GbmHWWNmIJ+
 Er9cldO3go7sLAAKv0f5yslPiBlxMs7IL5P3/PheaUVw++QD8moD4k/6ByGW9WLkPAGj
 cjRC+owfIicmevSPeiGprJ+XCSLQ6y1x41WT7MC+symykQJIdHVmokTMOmS8wedC3dik
 mK/tcVRfExxAg3w11V3w098yXV87VeEiKK07Qd4ZU25EnW0SpcdMlnG47VSIZwXYgaVV
 VEkMWvcb9f+vYN8+CR3ahOaKS/LB9uDgFitCiV+hNdjRYugchmL7YyhtrTTFheHWw+Du
 jntQ==
X-Gm-Message-State: AB4q+uEBr6iiLLng2RUiOgTKAjSMgAvrqUj2UceW7pwvlk3IqBWXCG40
 V/3PD3hDEL1lyBY0oxz6cdGTXTsjZdpdVGcC8bjfJXAjzom0p0Ivw1JfhBLYB1s3KcpTtlNIFHm
 mbVrRiTFfNHQRdQ4w03YlsQ3JCA==
X-Received: from pjbfv21.prod.google.com ([2002:a17:90b:e95:b0:3b9:7ec7:88d3])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4fc4:b0:3b9:47df:639 with SMTP id
 98e67ed59e1d1-3b97013dd36mr5762000a91.11.1797629829823; 
 Fri, 18 Dec 2026 13:37:09 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:43 +0000
In-Reply-To: <20261218213656.1138869-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
 <20261218213656.1138869-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-2-jtranoleary@google.com>
Subject: [PATCH v2 01/10] net/gve: free flow subsystem on dev init failure
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: joshwash@google.com, "Jasper Tran O'Leary" <jtranoleary@google.com>
Cc: dev@dpdk.org, stephen@networkplumber.org, stable@dpdk.org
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

If setting up device resources fails during gve_init_priv, tear down the
flow subsystem if it was initialized to avoid leaking the flow rule
bitmap.

Fixes: 82ef40fb2e7e ("net/gve: support flow API")
Cc: stable@dpdk.org

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/gve/gve_ethdev.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/gve/gve_ethdev.c b/drivers/net/gve/gve_ethdev.c
index 90cd58b90f..003c1a3827 100644
--- a/drivers/net/gve/gve_ethdev.c
+++ b/drivers/net/gve/gve_ethdev.c
@@ -1843,8 +1843,13 @@ gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
 	}
 
 	err = gve_setup_device_resources(priv);
-	if (!err)
-		return 0;
+	if (err)
+		goto free_flow_subsystem;
+
+	return 0;
+free_flow_subsystem:
+	if (gve_get_flow_subsystem_ok(priv))
+		gve_teardown_flow_subsystem(priv);
 free_adminq:
 	process_priv->ctrl_ops->free_ctrl_plane(priv);
 	return err;
-- 
2.98.0.rc2.307.g244b56dba8-goog

