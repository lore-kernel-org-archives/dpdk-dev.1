Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B7E606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZM0qtH8q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D30D340DF8;
	Sun, 29 Nov 2026 21:50:43 +0100 (CET)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 2C1D240DCB
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:40 +0100 (CET)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-cde5a7d7849so4185269a12.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985438;
 x=1796590238; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2H3XoDQW1crXdf6SpkBNfpNikPNjFvtiuHZNXE6JBeo=;
 b=ZM0qtH8q+8JNhJVHjfQ2RgUUJ5cRoW/wOqBAsobyqX8JMvjotUsh71xgYKiGtICkfJ
 l+zj4GnlnrZQTlH7THESd2zL9uY8/tSwgJMwbVrK2iw/YUxXsdBGcnopUT2lyqyCRifq
 wjHXph+OSNdj92jF2HoVPR8a5i0DWJ8hJMEti2XWygZ6NqaSya4n0p32gE2MXdC1SR6z
 OhWudUAaq/u+X0eef9G4Qs9tgQAqbdRwp5Vb9IgOt4kOL+Z5z57u5u/jZJS/mfrwxQkw
 DLOeBxmSk00FgVc4R/534pU1eqEiaToy+uEaOamHuHE7UPcm8ls9ZyPHmEwyQ8W3MqVN
 TLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985438; x=1796590238;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2H3XoDQW1crXdf6SpkBNfpNikPNjFvtiuHZNXE6JBeo=;
 b=FigIEk4gsaYrXce45nypsnl/WsSxRSMZ5Wnb0eOcSEo23LmDL5ABMRBsAsCeGRlNJv
 DfUiYQCr4LJx7lZwT680U119B7l5sDOnx5VkwhXNGKcgLu3lbsgECEZDGbQ1R7R+7S1x
 NQOAN7/TQY6B0GfmmoltjQdWq8tbaPTZ5SZ7mOvYjDR9MFdYX/vnZHulSqSMZTfsD82Z
 4xAwGmTkwLpeIWSbJ/PVdwy6q9TsadikgUqqVt74LblkSjgFILlS2KzYFXMi6gP7dNw7
 RGrEWb9c4nOI9ggnAnQYKfTGN0Dg6Rg3stdioD5PziTWT0VPiv/0v04qkmXyE7KB1VED
 wP9g==
X-Gm-Message-State: APuU4Z+eDbWOMUFh0LxK8IOg+Kqqax5eTNeSvu71l0dX2OOVLa3Shu8O
 R1NdcpJtOR8gMUbalKmcFhpKECjli3EcPjqiw3cUBJ7WVIP4TB8OVTPOpD+1uUjti0mYwCS9GYp
 PHWPaaqA=
X-Gm-Gg: AZFdTZdaJP/vfA1poLb6Ei+f6h0VcV6AK+RQ5WN287UA9GOZhPuJp81TsUmMZpVFAra
 y4V4T5nUxMmpuYkOyl2gbFCF5hQdjXT6o5zV9xgJ1CATg3UBuGZFf/BO/b9TADSYICcgZ+hXQVD
 vCvnzRq6eGjD4nJVnXrOkaxflaSSkuKKp/CTBKLogDq/4v0e5ewO8IGIAPuH7OTYsKAaA67zbk3
 SBpp9Zc5j1AqkC6C+uwhfeZfhDvDjWp38EcFvUVGinnJuQuXdcSPypPYJW844ldHYpRdEVwBW7w
 d2R1Q2LpdhkMg1Qh71kvhQzz90a5qspmEsAAsj2fXYE6I77e37mkKNWY7hR7nzsweo9vckujzr+
 uK083zGiZAtXlOQYfZ6xg71sR0toJPlS4nHYCIVtB27kK2n+bRNywVcwbpvjjRERTA6erutFUWR
 HwUjnDoJXfaDLATc/rNPvsU6wuoxYzzoV/cmt7nNOdTdO8BkIShbp/Amo05PMvd+ATEb6NoLq0x
 zkx5FMHRyYJEo7wwBVLkTIMfI2UolF8nWb03KY3xxzlBSB6MtF67BaEQXxgfBOlT+QjABdoSfdY
 JpKvzhLzU8QykeXzIzEmovOq3GLJfrD6m3t38eQw+NNnugmiMKwA/IH/AIgNr6SDfgOD
X-Received: by 2002:a17:90b:3d92:b0:3b1:2237:3c93 with SMTP id
 98e67ed59e1d1-3b41c8de8d7mr27412431a91.18.1795985438635; 
 Sun, 29 Nov 2026 12:50:38 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:38 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH 19/45] net/iavf: do not export VF reset function
Date: Sun, 29 Nov 2026 12:49:04 -0800
Message-ID: <20261129205006.1440292-20-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

iavf_vf_reset() is called from iavf_ethdev.c in the same driver.
The ice driver, which also builds the iavf base code, does not use
it, so it does not need to be an exported internal symbol.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/iavf/base/iavf_prototype.h | 1 -
 drivers/net/intel/iavf/iavf_base_symbols.c   | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/net/intel/iavf/base/iavf_prototype.h b/drivers/net/intel/iavf/base/iavf_prototype.h
index 5d2ee0a785..083d3d7547 100644
--- a/drivers/net/intel/iavf/base/iavf_prototype.h
+++ b/drivers/net/intel/iavf/base/iavf_prototype.h
@@ -87,7 +87,6 @@ STATIC INLINE struct iavf_rx_ptype_decoded decode_rx_desc_ptype(u8 ptype)
 __rte_internal
 void iavf_vf_parse_hw_config(struct iavf_hw *hw,
 			     struct virtchnl_vf_resource *msg);
-__rte_internal
 enum iavf_status iavf_vf_reset(struct iavf_hw *hw);
 __rte_internal
 enum iavf_status iavf_aq_send_msg_to_pf(struct iavf_hw *hw,
diff --git a/drivers/net/intel/iavf/iavf_base_symbols.c b/drivers/net/intel/iavf/iavf_base_symbols.c
index 2111b14aa8..4566b48299 100644
--- a/drivers/net/intel/iavf/iavf_base_symbols.c
+++ b/drivers/net/intel/iavf/iavf_base_symbols.c
@@ -11,4 +11,3 @@ RTE_EXPORT_INTERNAL_SYMBOL(iavf_clean_arq_element)
 RTE_EXPORT_INTERNAL_SYMBOL(iavf_set_mac_type)
 RTE_EXPORT_INTERNAL_SYMBOL(iavf_aq_send_msg_to_pf)
 RTE_EXPORT_INTERNAL_SYMBOL(iavf_vf_parse_hw_config)
-RTE_EXPORT_INTERNAL_SYMBOL(iavf_vf_reset)
-- 
2.53.0

