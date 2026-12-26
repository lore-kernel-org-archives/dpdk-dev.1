Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACDF606A324
	for <dpdk-dev@archiver.kernel.org>; Sat, 26 Dec 2026 11:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yN5h0I/G
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 87C6640192;
	Sat, 26 Dec 2026 12:16:19 +0100 (CET)
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com
 [IPv6:2607:f8b0:4864:20::102d])
 by mails.dpdk.org (Postfix) with ESMTPS id A2D684018F
 for <dev@dpdk.org>; Sat, 26 Dec 2026 12:16:18 +0100 (CET)
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b9c2ca9474so1781769a91.0
 for <dev@dpdk.org>; Sat, 26 Dec 2026 03:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798283777; x=1798888577; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ve9SMwSitRlQ8P1+d2kbi0Oqfr8zEyFpW119ZV3PJYE=;
 b=yN5h0I/G/fxPpIxt/dtUrgURa+XY23vsherKBbQ+M1CruP+8MSAuCMmA7eZBEIQh1G
 XbFdX9G5SjiCU2nTtsknBryO2DwbAQOMQdh62KiOpfaGuwV5qpeqzHKsDX/SlPhF9oKW
 jZjGZ6YrUmjtCO/1DlAB+hVGKxxkIRnXg34Dhch0ZkfR4wsd0qtYMbdfEAsAAg2wNSHC
 yOFfAa2vLEB3BM4YUc1oXWCRpqkTZDejr8HXKu3nGUl+ktVxguQrUSP4t9ac3HY0B+vG
 2BdkqHnNEXw5s0I5PUp6omLN7SEnzifWOoWwI0GZtqfRHXb2jBNMOHjPOzMzsDTFU3Hr
 52mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798283777; x=1798888577;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ve9SMwSitRlQ8P1+d2kbi0Oqfr8zEyFpW119ZV3PJYE=;
 b=NHLnGu+t123gJiARgKkRGcw7hOWlt2P1cnFJCePBK2ri7TSpKa8i+7DxcO6Hm1RJyp
 sasDvX5gBp52Va+Nczo3eVajVq5D6qkROG8+uC0OJtY+nvxRgclxlvp0oBFgE8IvZ5jq
 yH70GVnEKGY0uXtok3UHN2UEYdObtIbj0ZXkfM5CTe11NY+Qa2Jes7lzSXtCdC8LTqmd
 MpQePFKSg+xSnO+vf0jPXbjRsJivqPXEO2ILYvoeOpThPUqxkQ+PS58h75s9iMWiD8WM
 hhpv3pN9qx8bPLrQ+z043U/nW7q0+BkTxu6dIh7dsaz3uEDxKIQxASJlMOyaaYp0k4Co
 s0RQ==
X-Gm-Message-State: AB4q+uG7rF0P68qj83z3ALu73mLUTxXFLPL7U2ILIs6jq98U/aj2/Teg
 7LmHdiuov/ozyLsnCrQInMwy53J9nu3kgfX3iB+bFkWi5ZWBm1Nvb1X/
X-Gm-Gg: AZFdTZfr5h6nrQyyKhSM7gwEqpqa+EIlovtM2HdULdKE+yzxBFz/LwFEPz+DAj+3mLB
 QiwSX19FDdCZUYPih6Avqb3tCChXlq+utQXWieqeFvhnLf2TdUKDoNpNIFJdxKRbVN1hnmjj18h
 dO6CMK9NUKRpVna0sj8bYxOc4ePgKQEAoi5GRkuppgFy3s6drzjVxVVvGMcoWUdXj/xbqELIJI9
 c9geXbg4JhrEnOsacLjmuUVoH6dS3oqkEWJrm/SZnwiFkY/hDHX5fcE2T31QpJfnNVz1cz8LxIK
 hvgCwpWz0enwnDHQPYzMB3sWVcrEMex+1zmqFDHkOwdIdMPPudUWuGGvTPaRTZ7qMF6goCqFwvH
 Sm5xL4Gt8pJBm0qLNgdvfPH9skZQj797hWY8n6lhjqk506xBhxZivQ0DGVrHb8yS+TPTB1uKKHN
 tbAdvmGC5oW7d28FFtCDAmhcM5LcthCIzWEuILooqByPmPX0UGqddp+2LrfOgjCxVHDs4msxv3t
 J38TNmTUSHiGCBYGFRRpuYSR8uWI1F2ZQ/j5Ebu91fZwc3y3ERnNVOd6L/vPsCMTrbJFcj9oaN2
 T8PVHasL8pBcXlLpDiX/B4MQe1cukIeT2XUh3PLuzXGMPSGJRlK/ro2C/m8=
X-Received: by 2002:a17:90b:1fc8:b0:3b9:47e9:5b18 with SMTP id
 98e67ed59e1d1-3bbbb7d8e28mr11868699a91.43.1798283775968; 
 Sat, 26 Dec 2026 03:16:15 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246264330sm16298406b3a.32.2026.12.26.03.16.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:16:15 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 Zhang Tengfei <zhtfdev@gmail.com>, stable@dpdk.org
Subject: [PATCH] net/txgbe: mask E-tag tunnel ID to 14 bits
Date: Sat, 26 Dec 2026 19:15:35 +0800
Message-ID: <20261226111535.12223-1-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The L2 tunnel parser stores the full 16-bit E-tag field as tunnel_id.
Hardware delete looks up the rule with ETHADDRL bits [13:0], so a spec
with the reserved bits set cannot be matched. Destroy then reports
success after the software rule is removed, and the filter stays in
hardware.

Apply TXGBE_ETHADDRL_ETAG() when parsing, so tunnel_id keeps only the
14 bits accepted by the 0x3FFF mask.

Fixes: 2ec4b0e2765d ("net/txgbe: parse L2 tunnel filter")
Cc: stable@dpdk.org
Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/txgbe/txgbe_flow.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/txgbe/txgbe_flow.c b/drivers/net/txgbe/txgbe_flow.c
index 39d94eb1ea..6bf36e8280 100644
--- a/drivers/net/txgbe/txgbe_flow.c
+++ b/drivers/net/txgbe/txgbe_flow.c
@@ -1192,9 +1192,11 @@ cons_parse_l2_tn_filter(struct rte_eth_dev *dev,
 	filter->l2_tunnel_type = RTE_ETH_L2_TUNNEL_TYPE_E_TAG;
 	/**
 	 * grp and e_cid_base are bit fields and only use 14 bits.
+	 * The mask is 0x3FFF, so the reserved 2 bits are ignored.
 	 * e-tag id is taken as little endian by HW.
 	 */
-	filter->tunnel_id = rte_be_to_cpu_16(e_tag_spec->rsvd_grp_ecid_b);
+	filter->tunnel_id = TXGBE_ETHADDRL_ETAG(
+			rte_be_to_cpu_16(e_tag_spec->rsvd_grp_ecid_b));
 
 	/* check if the next not void item is END */
 	item = next_no_void_pattern(pattern, item);
