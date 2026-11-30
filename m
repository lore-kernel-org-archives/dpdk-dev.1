Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00647606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KfOsk/2J
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 562C040E1F;
	Mon, 30 Nov 2026 01:28:29 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id 1EAA040695
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:22 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so6415798a91.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998500;
 x=1796603300; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U81RaDZ2mmIYJtK6Q35IioGAoBWtnxxZDIkxRJl7JS4=;
 b=KfOsk/2Ju6T8hRhED201WJVMLKxPPAE9iOSS6a24ut9iurbkpfqxfQvqdPv9evxnWs
 iHBaoNtvXEokvCFd0NuGJfhvxBpysCBpOyFNpRlDI7K0ocP68HydJaO8p0rxHjRRUPNv
 RDCRDHCJ1DVrHuRoxkf4IcToYo6W2IVfrocJq8bxEMZ4IcMcr/26+34frjWJp+2R1GUp
 01fxoqaevDY+FXO7xSyhmigY05gWaEJ69NIQ4+z16bgEipUsy/uQ6kOwqsLIYDTzHtMr
 Oub7AKhemH1boO3AngL/D1gHKJsHv8Am0fCvAPifWuF58EDhnVZxNFDfiGz4vORSDtXw
 OUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998500; x=1796603300;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U81RaDZ2mmIYJtK6Q35IioGAoBWtnxxZDIkxRJl7JS4=;
 b=A5ywyKR7Y/9LGSp22UgkZEzdlXiJel5+RBDOVznfz7XH0el2i94ZulwY/q0zFj++yb
 m53rwa40xk2+j4UbXWPvgeX3AcJBty5deqdB/IWBoCbLqukKJEh7sKQfI3e9YCKEq4Jq
 tWO+oWfu01VFdlyKhOWIjYq+YekOBXLmCfMy7ERUJBDRXVplHeORUSsSISyQ5iG08cut
 kCy9iDgUi+Nb3t5B7cPE8sXdnTAAKl3ViuRbUxtaRQa4Ym9a8HyoEE6MYr50qtiovOJK
 cXRoJna2EAZto1OQzsAmF8Mx/+kSw7pafewTEG9mwRhH1ANeMGeZi+q4kHOTHrDc0VuY
 pV7Q==
X-Gm-Message-State: APuU4Z9pcvBu2xxUmoWM5sw8lj4Yrta9j87H8auX43m+L8Y3pJA+nl42
 QdfK+1uMCftCDKdIb6FcQtCahMjnX6ActjRcKWzGee+EX57+/a4gvJhDHRbyr0vTGScib+VhfNR
 Tz2cGLfY=
X-Gm-Gg: AZFdTZcwEGxdoyRktxWx/asIF23vYhGN0Gf+EFg0d6TVvx22vhWcnjPvST/1f6Wrcoa
 kQOAi8tH/bXtNzeAAjgv24YankuMhJQcXZjNum0dg+1QOGvCq0bXtA++4XaF2jAXVo6RJRbk83r
 59qEhD5fX1TEDII2iFy36HNRygpTlwfkS+nq5TPOO220e0pByXX/HOGczu/dEK8BDZ4/ySZ2W+V
 WoKDSaDeVnMcGKHqYQrJXVLlRftShDeqkpgg7+lsXIqT3x1wjzCA56HQmYt/1wGeuOl/7OeknEY
 wvrv1T7XL+NrFxLDRLBiK9k2t4uEcXlbHAwt0jM2nZISEiliBsmNJYj5pL0mtj7sXw8PWoFRBjn
 sh01glKzxewSzhXc2sKMy+OMBWUZoOkFh//A2JfO7+lP0s2Twclf/XtFgqkLE45GHuz/ZBYr6RG
 X1Ifg+SPv6n92mA8m5Y0B4LiiybBFwWKYVFk+lS16KyIdkq5cIxWJJFZ0FBxLPlyoR8CV3LAy3/
 B055eiiRBM2xWv5yZvkU+mUs6Sjndl8jSOuRa21m6TFE7qp/wN8ddVUu8ERyjg4DfMsBXXf+LmH
 6ejzkdE+jAoQWSTP919bQsasPpmXLLrVsoJMRlcHK1obFgrBTFxJkdhO57IusdAa7jth
X-Received: by 2002:a17:90b:2b46:b0:3ac:7f4c:a68c with SMTP id
 98e67ed59e1d1-3b41cb0d0e2mr34245348a91.49.1795998500472; 
 Sun, 29 Nov 2026 16:28:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>
Subject: [PATCH 25/37] net/dpaa2: check port state before changing TM hierarchy
Date: Sun, 29 Nov 2026 16:27:10 -0800
Message-ID: <20261130002752.2342213-26-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dpaa2_node_add() and dpaa2_node_delete() had the "port is already
started" check stubbed out as "if (0)", one of them with an
"XXX: update it" comment. The error message and the
RTE_TM_ERROR_TYPE_UNSPECIFIED argument were already in place, so
only the condition was missing.

Use dev->data->dev_started, which is what other drivers test in
their traffic manager callbacks. The hierarchy is pushed to the
hardware by dpaa2_hierarchy_commit(), so building or removing
nodes while the port is running was never going to take effect.

Also removes the last two "if (0)" blocks outside base code, which
clang reports as unreachable code with
-Wunreachable-code-aggressive.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/dpaa2/dpaa2_tm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_tm.c b/drivers/net/dpaa2/dpaa2_tm.c
index 3057f4d031..70c5ee66f0 100644
--- a/drivers/net/dpaa2/dpaa2_tm.c
+++ b/drivers/net/dpaa2/dpaa2_tm.c
@@ -445,7 +445,7 @@ dpaa2_node_add(struct rte_eth_dev *dev, uint32_t node_id,
 	struct dpaa2_tm_node *node, *parent = NULL;
 	int ret;
 
-	if (0/* If device is started*/)
+	if (dev->data->dev_started)
 		return -rte_tm_error_set(error, EPERM,
 					 RTE_TM_ERROR_TYPE_UNSPECIFIED,
 					 NULL, "Port is already started\n");
@@ -537,12 +537,10 @@ dpaa2_node_delete(struct rte_eth_dev *dev, uint32_t node_id,
 	struct dpaa2_dev_priv *priv = dev->data->dev_private;
 	struct dpaa2_tm_node *node;
 
-	/* XXX: update it */
-	if (0) {
+	if (dev->data->dev_started)
 		return -rte_tm_error_set(error, EPERM,
 					 RTE_TM_ERROR_TYPE_UNSPECIFIED,
 					 NULL, "Port is already started\n");
-	}
 
 	node = dpaa2_node_from_id(priv, node_id);
 	if (!node)
-- 
2.53.0

