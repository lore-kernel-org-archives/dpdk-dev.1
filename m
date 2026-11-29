Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E00606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O6bCa/Jj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1927640659;
	Sun, 29 Nov 2026 21:50:16 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 8A68B4064A
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:13 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdebab6fdb3so1727321a12.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985412;
 x=1796590212; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sctl2SZsiqyTuB1YxKEQmG7yUcBXCF11GpPuiOxiGIQ=;
 b=O6bCa/JjKpd54MbTZ2YHizJvCbct6fK5SxX4TecYXizwNziZohUvCh7thqT99wNWCG
 J6as0cQq2FHOqMCozXpT/DIet44Apmcz1adhZWF2m6ZKEYeDKtB8A2R+80O3RPErYbm2
 YlNfLOfKAzUvFSSP18ymOQSu7PfBImNh6niU5SfRMJgldvJUdkr3a2lZscqj6yM9GW4E
 1VgSR9a3KcpYwgGXXQtYUNU8OrmCg+gTamBew3oGGVY1tQeK84crNJqVtjXKZUq+8GUB
 rzuvtWtILbeTUqHa6E6Ziym4AK/P/v57VQYAX8j94omUThPivhLCTk4a6YsMjMp2/5eN
 wjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985412; x=1796590212;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Sctl2SZsiqyTuB1YxKEQmG7yUcBXCF11GpPuiOxiGIQ=;
 b=yJ/N3TDRPX/Nz+Yks8v/SW+T3J4u2Pe6BHRBZ65xCraXdNh5FsZiD0RfeoEA+AqvLw
 dF/79y8fqUFENoaw5bHkjGkoHgNMWV/Uyltqw5K2tA6hsU/MeVaj3fzS925vAKvkas+q
 VBD8mQ/DsO6RlWmVeV72wWgGfcAzo1q2aNcsTSEmu8igfLUABV8YuGH06zhoUBtFwHzK
 xdXhIaYKU65HimUXrycmHcxBaDLhX+atucZVpJoGHfdUNWlzE3UQPlpm+LgxY2ddNINH
 bsWpbwBD/ARz+C9GqF2/DD8poW+b2mO+IT9fJdTSK6cqL+z+fjigwfxrBvAmf729k8Sa
 s0Xw==
X-Gm-Message-State: APuU4Z+eXl1DZDwI18I2CN6lDdok2N4ZU6iqueo5EIRdM7BPbKR+jrz6
 9B2tK6hTMZQoRaiyOgmsLI0KAT8IOMdyRJGusBDwV/WZOY2zIIq5D177TiLakFHcDMWqU0K3Z+E
 UJgay
X-Gm-Gg: AZFdTZctoBsofPRxsPAkNCaaTM9zlbCi5SYzbgWKo+D7I7L4C7vyyeVHidD++peQgrq
 CEXblDan4D0TrPxaY6+U97WXnAZfBAfI/aUvvBmdW48xWcIKgwU6RScPvr7Pr5oBcedQdBfTgG3
 dtP4J5M9YNl53D3y/zEMN6T1fTGlvT24Ajca6KtrFDSl7E3AwuVVHQfJf5GkRImGP9Yyb/NcrSW
 YJ90d2vCPTDAeiwryNRnAmjtAgouLRYGGy6v302GlDje6T3iWb8gjqUZahdiKPv3dkDYsDk4wXR
 UC8648DQGiK5mxNYeR+ONwx8Q6c1I9cCXjNa8SBsunhUKQQTsanZgnwGCy3Y/VBD2pl9dJJlgyb
 Fn1lgQiAZFP+p+xW8p+rtEeDw1PEbXoKuQOEZCbIusIeNVSfj3l3G7igy66Q5q9gV+U9mDQ7WMh
 p6CWx2xA7z6SGfQb3xlwnkvxiH5VxEzZakMPOerX3Cs6ATyn3vX8jQXLYIL+Dv/iSbs6csOksCK
 xMDtPZ7pYvo6cD4pVi/iq+sveZTxIPzZMn3Btpg9PJalsyw1UnFGeYpP83nnjBAe4zGhXcv8hgL
 RALRj4P1yNT6cyZbYXn5yJE3yhoRrFg67TBejz+G2JHSdxJr726kBXfGzPFkfb/RG06MrygUF0/
 IkJk9KLAe60lzbA==
X-Received: by 2002:a17:90b:4b:b0:3b4:1265:740b with SMTP id
 98e67ed59e1d1-3b41c9cf6efmr27432210a91.28.1795985411932; 
 Sun, 29 Nov 2026 12:50:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>, Jun Yang <jun.yang@nxp.com>
Subject: [PATCH 02/45] bus/dpaa: remove exports for nonexistent symbols
Date: Sun, 29 Nov 2026 12:48:47 -0800
Message-ID: <20261129205006.1440292-3-stephen@networkplumber.org>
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

The variables fman_ip_rev, fman_dealloc_bufs_mask_hi and
fman_dealloc_bufs_mask_lo were deleted when FMan attributes moved
into the FMan node structure, but the export entries were left
behind. The symbols end up listed in the version map while no
object defines them.

Remove the stale export macros.

Fixes: 0095306cdbda ("bus/dpaa: add FMan node")

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/bus/dpaa/dpaa_bus_base_symbols.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/bus/dpaa/dpaa_bus_base_symbols.c b/drivers/bus/dpaa/dpaa_bus_base_symbols.c
index 0927e5fe2c..5fe7b72ebc 100644
--- a/drivers/bus/dpaa/dpaa_bus_base_symbols.c
+++ b/drivers/bus/dpaa/dpaa_bus_base_symbols.c
@@ -5,9 +5,6 @@
 #include <eal_export.h>
 
 /* Symbols from the base driver are exported separately below. */
-RTE_EXPORT_INTERNAL_SYMBOL(fman_ip_rev)
-RTE_EXPORT_INTERNAL_SYMBOL(fman_dealloc_bufs_mask_hi)
-RTE_EXPORT_INTERNAL_SYMBOL(fman_dealloc_bufs_mask_lo)
 RTE_EXPORT_INTERNAL_SYMBOL(fman_if_set_mcast_filter_table)
 RTE_EXPORT_INTERNAL_SYMBOL(fman_if_reset_mcast_filter_table)
 RTE_EXPORT_INTERNAL_SYMBOL(fman_if_clear_mac_addr)
-- 
2.53.0

