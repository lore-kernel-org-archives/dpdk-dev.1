Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D886606A336
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EK2LHTFg
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 62313401CE;
	Tue, 22 Dec 2026 01:15:20 +0100 (CET)
Received: from mail-pj1-x1047.google.com (mail-pj1-x1047.google.com
 [IPv6:2607:f8b0:4864:20::1047])
 by mails.dpdk.org (Postfix) with ESMTPS id E279A401C9
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:18 +0100 (CET)
Received: by mail-pj1-x1047.google.com with SMTP id
 98e67ed59e1d1-3bba79ca13cso137332a91.1
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898517; x=1798503317; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sIEu7J8T2El6CbvZICJF1f3Wdr97ztxFHT56gS5IqZg=;
 b=EK2LHTFggaR9H4oQcNNTkWvDtZlRgM1J5FKvqT8o/og2PpkqCBr33EWrG0QuaXdPoe
 aXqmtZwV81RwmxcCxb77y0Ko+GaEdM19DtjACBpBql2j7H0DlJHHLEhZxgfVXzoLUqfn
 J7942ckqPbOMgo6i0HWAcZxegVwuU0sPv2ZGkU/b9zzCs/oaF8Z8QJ9GSwkm6Vy2Bbnk
 qxqDB37yDsvEgMezMChwxthVRe62FQxYGCy4nOsnd3JWOCbDQjTlXwA5WPrzsM2uClvC
 Bnkf4b7Ogjh8XNh+0aWymPEQMkJ3zgAMTGNZ0TPEBQu+XcAOXtZFAt35pPISC3+WjeY3
 xJ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898517; x=1798503317;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sIEu7J8T2El6CbvZICJF1f3Wdr97ztxFHT56gS5IqZg=;
 b=HhtPI/F/YdkduUQ5Px+txLGHFlul7ojnFpD8Oo+0yxk35V36CPK5EU4+31RfDKogVR
 ImW7uHn/qBC2+PkuxppZrUU5HpmDts2CcKWezBi688WU3IaYdWt/M5exhWf36bvMmU0F
 AFvpasmweT18ADAlQXH0QIoIjDeL59/Ep7CcBoEPVVnmK9M4NRGTFWa3LWlJk2rLSmd+
 G6I1faqFzyv3ELA05Ajw6nIh18RlcgNMOV4M+6P2PBj1GXIRe7esZXTqVkaoj98RNK0Y
 WeF+62rlTsSchI24AUBTx3pa0EM4IXxr+9/sBa5F0mB+h4PtlATYCTztG/c1Y5skn907
 Dsiw==
X-Gm-Message-State: AB4q+uFIZSyy5w9Nom8uTIsUkp/NBdzGzflgfDGO47qOZImmLkzrAo65
 HkjRFsWiOgFCq5JTNBj3dSdA4m3NhZ1nHSbN1oaLytTmV4N1ont8P4GFHdjkHLwSS2hxGyWcSxp
 IpeAZT3rjWBFZ9WECxjN7AppFitFhIOZqDh/nrvbRIHuDyOgsLvck1l0a7g0+YcjeYxO1L6kmjx
 0H9Q/WMhkNs49tjBl2bTVpviCL8+hNW/YlO/Gcz4p/X8gjPlEeQg==
X-Received: from pjbhj4.prod.google.com ([2002:a17:90b:40c4:b0:3b9:13bf:2e87])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a45:b0:3bb:ac88:1af with SMTP id
 98e67ed59e1d1-3bbbb48a76bmr342741a91.21.1797898517075; 
 Mon, 21 Dec 2026 16:15:17 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:01 +0000
In-Reply-To: <20261222001513.3953229-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001513.3953229-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-2-jtranoleary@google.com>
Subject: [PATCH v3 01/10] net/gve: free flow subsystem on dev init failure
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>, stable@dpdk.org, 
 Joshua Washington <joshwash@google.com>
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

