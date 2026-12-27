Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBD5606A320
	for <dpdk-dev@archiver.kernel.org>; Sun, 27 Dec 2026 16:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNmyUmST
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 62B57401BE;
	Sun, 27 Dec 2026 17:14:13 +0100 (CET)
Received: from mail-pf1-x42e.google.com (mail-pf1-x42e.google.com
 [IPv6:2607:f8b0:4864:20::42e])
 by mails.dpdk.org (Postfix) with ESMTPS id 955904018C
 for <dev@dpdk.org>; Sun, 27 Dec 2026 17:14:09 +0100 (CET)
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e9cec84da4so3192212b3a.3
 for <dev@dpdk.org>; Sun, 27 Dec 2026 08:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798388048; x=1798992848; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6PBHpNej0ycGE8T3JR8h3oHnNiH61inj6eo1D0tr3hE=;
 b=SNmyUmSTgKEbLcUT0XJ0LaLaSndvEMUqpytfRDwxpCEiI3WZbtkxd8BVlFZLLsTj9+
 muBjmXK1se0e4Gk05+Ylclfv9NPWCpKAyhla1lByAwK5d3C8fHypcGj+se+Dv6oIQHe6
 Z7+V7CPC3+m+OrGAQwUA1ny1M6aKG8tAu6svJTTNU6pZTdGyv/x1yEfsbeqTxrimpuN9
 UcpQtS0xv4L7K/6CDLeY449rjvyN7L6BHDCekQnaXhM2ZcuP6wYoF1fz4PEfR/n8YCWp
 r/rnL9te+FzWVhsyZrN0uWvIGwFphqIdQ35AV8JknajTQFmrlWDlPMG97i3ZVpGC+MDl
 SffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798388048; x=1798992848;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6PBHpNej0ycGE8T3JR8h3oHnNiH61inj6eo1D0tr3hE=;
 b=MYYfAfFWKPmGujMxo9KYnxJOqYghymTHkex8j8Z8t3DYXBJxpOG3YL6wTeBFsF9Ce4
 NZzUOxDph4yXFv4GNSn+pz+EOMdziRMBIOevbgaWtfXOUhL7bbbbnB3kcuxpw/T0iRwx
 BBrCoX2M6tmfuPFy9rDvr+ebclAQaKVpxejHpp5YZKJNMyxxrN2MSYDjmMwky65Lej9R
 yechHmx4z+6M4KR/5uG7LJI8Py/EUxFpNi8ZUp2yCA3MFDwW6rOF3K9jyZVQnJ3hSGyl
 PcxAwOnA/+H04GEIqUbWGYo9ukIq0wf25IWmRUMdKdTd7X3dQTbLbuoNHd+c9TzO0oWy
 D6Og==
X-Gm-Message-State: AB4q+uExeRxrgXhwjVZd+4Z7cjgW483bStRaWgERQmI3mZ0UN9kEA/uT
 moNRG+eITo2pKZEBuI5K64rwG/vDgckM1H6AcunSoUM856iuFvCaF6bm
X-Gm-Gg: AZFdTZffyHNDvC2rFIDx8Nx7SlqJI+tbv9cPYhokPUN7Tt0g148kkj/CbOVltuIqABJ
 YMKOLyRW4PvjnkYnBwU4bI2sHVtjem4OyZB3VN8+UEU7iHSdY7pI+6gUye241RV1yfXtFC0TFf1
 qBE1hIaQXEO0xqNm9nQ1x12UWVcmzFML+1f7tCzZxAOgAQN5PB+suxJqrlOK+NW/Si3MxiOdxAy
 eM6rkBaP+aQQFAlq41PmT6uENcIaufrcZKGM1d/zxm2yk6yoR5tzbf+cLYRqUPpOMstfhlAHhq7
 abzfewcSuMgsJpleDSvEEMiIGXcLpm61LjMi3A+731JwFMTQ3C4UWG/LhpVicPo1Jy6ORAMeywJ
 xPR71N4FNfw1MhOvIpwnIGzokhwB6l27ZEDsauEK3n5FXYiUkpmXHX75PJek5o6msGj21prIihh
 bYTqOcPSuhTnvJdbsURY+hTF6SiMXXMGMn4NjWeTCf0FID5gJndepn7Nm5IdvvPrtx63XyVkwCK
 86IprLpi66Q/R0Ax/JjyW87gAnVa+zOHys4E12XFjWzXV2QuV4Vno2SNDb1jnfj5jnR4j+h30uI
 8PrjOzBI+rAUIZSfjUrUffW7zXfdw03FdKS81fWNYLReDKG/gZ7Bf1ekM5A=
X-Received: by 2002:a17:90a:e16:b0:3bb:bfa6:69dd with SMTP id
 98e67ed59e1d1-3bbbfa66a07mr10334007a91.38.1798388047838; 
 Sun, 27 Dec 2026 08:14:07 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc659bf16fsm3377946a91.4.2026.12.27.08.14.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 08:14:07 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: anatoly.burakov@intel.com,
	vladimir.medvedkin@intel.com
Cc: dev@dpdk.org,
	Zhang Tengfei <zhtfdev@gmail.com>,
	stable@dpdk.org
Subject: [PATCH] net/ixgbe: mask E-tag tunnel ID to 14 bits
Date: Mon, 28 Dec 2026 00:13:53 +0800
Message-ID: <20261227161353.15786-1-zhtfdev@gmail.com>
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
Hardware delete looks up the rule with RAL bits [13:0], so a spec with
the reserved bits set cannot be matched. Destroy then reports success
and the filter stays in hardware.

Mask the ID with 0x3FFF when parsing, matching the accepted E-tag mask.

Fixes: 99e7003831c3 ("net/ixgbe: parse L2 tunnel filter")

Cc: stable@dpdk.org

Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/intel/ixgbe/ixgbe_flow_l2tun.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_flow_l2tun.c b/drivers/net/intel/ixgbe/ixgbe_flow_l2tun.c
index 6b29baa1e0..c701b98e45 100644
--- a/drivers/net/intel/ixgbe/ixgbe_flow_l2tun.c
+++ b/drivers/net/intel/ixgbe/ixgbe_flow_l2tun.c
@@ -71,7 +71,9 @@ ixgbe_process_l2_tunnel_e_tag(void *ctx,
 	const struct rte_flow_item_e_tag *e_tag_spec = item->spec;
 
 	l2tun_ctx->l2_tunnel.l2_tunnel_type = RTE_ETH_L2_TUNNEL_TYPE_E_TAG;
-	l2tun_ctx->l2_tunnel.tunnel_id = rte_be_to_cpu_16(e_tag_spec->rsvd_grp_ecid_b);
+	/* Mask is 0x3FFF, so keep only GRP and E-CID base (14 bits). */
+	l2tun_ctx->l2_tunnel.tunnel_id =
+		rte_be_to_cpu_16(e_tag_spec->rsvd_grp_ecid_b) & 0x3FFF;
 
 	return 0;
 }
