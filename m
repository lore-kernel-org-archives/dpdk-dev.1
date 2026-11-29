Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF70606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RrMs4b4W
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4762F40B9E;
	Sun, 29 Nov 2026 21:50:33 +0100 (CET)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by mails.dpdk.org (Postfix) with ESMTPS id BE46340693
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:31 +0100 (CET)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-ccca948203aso6420409a12.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985430;
 x=1796590230; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iWfj8B3ea8nFFJP+hqJmHDVDVWTYgo/A7pc+F/7Fjmw=;
 b=RrMs4b4WF2Ipi0RFTGAfPQdAznXCqp+o7rYdRaaiRBSDbPMYxgSjveNYgTpYc8h93g
 38i/q88gXP+n5Oln8MiWNY7tPZCoafUwhRMJiGolfrojlGwUB3w85DpPrf92WKQwpD+Z
 1UNVLh9oTJ4kMbTL80HQk5bZ1awKlzLwyb6BkDvcCr2aSveUfdXGALSTElHWSHPs1glq
 mWc6Gc8vONgrSIYAUq75y89YLpzwoszlhMXIASljw+wYzoqtLvhmTe/UopP8Xa1G67mv
 mq+OfXgKRVUeQOiUrnYs3AMOKBjFcgqCqihzdAPSFNSh5gaQM/3onE7/JPLsUC03nISs
 ZWLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985430; x=1796590230;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iWfj8B3ea8nFFJP+hqJmHDVDVWTYgo/A7pc+F/7Fjmw=;
 b=hMdFv0zvskjyMukbGWJJja/8txMYIQkZo7gCL3a/nTZJ4ju5dMSNlZPCnaQd7RupV9
 txPU+/bexbp8dswe7m/Hx9j4PIG7JjBXRxXZkkfJDYK568h2z1EEhNtUWmLlNTuFk+E1
 CUzkC29lZryQBMjIAm+DivQeqU9EVlUO2C0jTs5stLfK83txKgJgVcpTjXd0rRkFR+nX
 QoX+CLXmZKIlEOlH5C6rJOIVfs5PNcnhdmCTPm7pmgY0HXYwjxMLzun/IL82J2IIQXUv
 Liwju0CsN3HuHhK4KWVgMXC54Blho36COdol7bVu79uQm+xBJ9CE6Bsvo77Xqb5YOLBw
 vTOw==
X-Gm-Message-State: APuU4Z9HCrAnhGWSm2ZubVoNgiD5xt8nkVdXoawQJ9CN1j85X2j0q4f+
 Bf1IB7a5cyJYRbAaKhS2tRr0lHFoQXINBS150mMrYOFhA7wUXXsVhUpwtMbqLgbCncC7W+UTEoP
 4wCWR
X-Gm-Gg: AZFdTZem3beqxQp4jFua0pm4ABL2P4Qq4mRsnUsme0BuCi2/sQytii8RXsj8B3NQrdE
 qC+jgg7Pp2+VBwovgeDmkC32gcK7DUQSQtm/Y96Pl3FZgCdR/0halhAi6uAO6gNhRE/sfMbdZMs
 URRrMg1Z32+1COPR9wDpzgP9ykGcvtV4RsJDenT14n89egaA8QUcRJYpAS2772VFa844rMVI6nZ
 0SsRIfG4+QYi5LjdS524APtqEnaSnzLj+iagslvIcciLTJMWrGiy+19M4np1kCPXbfiNVHCUXdW
 0ANOkpu4z498Mk8iDHP+WqiUOerqiJdKgYsbzDL7O7vDoGOq1IwQr7PLxD/rqsSf3YbgpS5PuYl
 fwJdIRFR/XPQHugpIF15lzjP69iqBXWGLlzeq9u+uEGgwII598+zRtRWzP6JQItB7Fcu7CcJuxx
 M/RTAkrvkQI9Kdfkff+tbZYMIEKkc7T6t0EkKbEYjDJ/j95V0XaoCGbB3vw76jJEPUCU//ldhve
 UyXust2lYAXdh+2j74iGQlZdNKp8C6uY1pMEzB8BGjAxR996faVNd0zVvdksRPrHblyGq8j8LIs
 sTnSZyv6s7SuY+z2+dWJaOBUI/IGfGmgDkKfOXIoXJZBmnh1YXHTyH+hCfEdElSoz821
X-Received: by 2002:a17:90b:3f0f:b0:3b4:393:452a with SMTP id
 98e67ed59e1d1-3b41c9120c3mr33529337a91.23.1795985430188; 
 Sun, 29 Nov 2026 12:50:30 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>
Subject: [PATCH 14/45] common/dpaax: do not export IOVA table dump helper
Date: Sun, 29 Nov 2026 12:48:59 -0800
Message-ID: <20261129205006.1440292-15-stephen@networkplumber.org>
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

dpaax_iova_table_dump() is a debug helper with no caller. The dpaa
and fslmc drivers do not use it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/dpaax/dpaax_iova_table.c | 1 -
 drivers/common/dpaax/dpaax_iova_table.h | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/common/dpaax/dpaax_iova_table.c b/drivers/common/dpaax/dpaax_iova_table.c
index 1220d9654b..f76f50378b 100644
--- a/drivers/common/dpaax/dpaax_iova_table.c
+++ b/drivers/common/dpaax/dpaax_iova_table.c
@@ -354,7 +354,6 @@ dpaax_iova_table_update(phys_addr_t paddr, void *vaddr, size_t length)
  * Dump the table, with its entries, on screen. Only works in Debug Mode
  * Not for weak hearted - the tables can get quite large
  */
-RTE_EXPORT_INTERNAL_SYMBOL(dpaax_iova_table_dump)
 void
 dpaax_iova_table_dump(void)
 {
diff --git a/drivers/common/dpaax/dpaax_iova_table.h b/drivers/common/dpaax/dpaax_iova_table.h
index 1f915eb270..f6cfc3e959 100644
--- a/drivers/common/dpaax/dpaax_iova_table.h
+++ b/drivers/common/dpaax/dpaax_iova_table.h
@@ -68,7 +68,6 @@ __rte_internal
 void dpaax_iova_table_depopulate(void);
 __rte_internal
 int dpaax_iova_table_update(phys_addr_t paddr, void *vaddr, size_t length);
-__rte_internal
 void dpaax_iova_table_dump(void);
 
 static inline void *dpaax_iova_table_get_va(phys_addr_t paddr) __rte_hot;
-- 
2.53.0

