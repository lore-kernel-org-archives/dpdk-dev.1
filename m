Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648EE606A329
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=U4aVgHIw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2579440647;
	Mon, 30 Nov 2026 22:52:39 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 389AB406BB
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:23 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso5778272b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075542;
 x=1796680342; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=683mSRpqultRTx02bhe54sZGnhj+Xk4hQu9mEho7DCc=;
 b=U4aVgHIwOPpfp3J+Exsi1wekzjwQEXFa1OeeM4LJrd6NJE/hLmKWBou2zyjtCrbraA
 1i/3hjYaqCLB6qrjF4zruyPVb6vGz0+21MdbRSvQ0W1RsNAhVk7Li6cwBQf/nsOREYOj
 R3aZjksaRwFY9amE1AcU2jiduw2L6/kD3m3WWyjNgf1XjHeHw6AOcVf6aZLNkLnY8BEL
 B9xNbNciTlhNIY2ndSjroeDM073Kfegbmz8nRXRCW5TnZXokiwedRtB2qKMkjUcfSQOg
 qMWjUhngY+s2q9QCb4AgVHAS+TAGk8xfHgUv9MPsCxTs0dpdBI0BUPayPUjrcnQTtWgu
 i3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075542; x=1796680342;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=683mSRpqultRTx02bhe54sZGnhj+Xk4hQu9mEho7DCc=;
 b=xBy9+0b9DiRD3KqwpyUnsiOX8YLDiDTaERQ0ElhibE5KrFJ1dfB+kJgf4MvDza9BVL
 zeYtxNIlFtXjCTLJlXPHPeMZM6F6KiArJVvKmiFmBjcL+nlcigUTDvtx9NtfvDgetuM5
 IshGK+4rvgGVzQ+bj4lKpnre+OubP3yJDTBjvG4wMkHqddvMse1+AhIYTbgnEYt++NUP
 YIlu1srxxuctlK2Wf58a1OnZIze8EYSw27QwW5hgae5aXqj4Q2Aax/E5YmFFTWicK0A7
 vKBxXHQI1g6vwVa9SsLmsXKdDlitbI75oyizxQP4+FrquwkbL7KrK8Tq4t62HBPHSurT
 CH2g==
X-Gm-Message-State: APuU4Z+eoNX2jtXgPOMo0+phzyViJ/J4/7WM2TUPyOrv2rfPLGUgZaIW
 WwHwNnmetuCFfnLOml+ZMOI/hmBLBooosX41gV2enz89JMkiJd88T40BWlLtC3wQAlXOXSssSZX
 aNudK56c=
X-Gm-Gg: AZFdTZfe6h0EFDQIjSQEgGCYsZGr0pFTDIOxZzlQTp9Ima47ric/1MUx0xm8ML25rqq
 GUj/GspNFIF3fnefW0qAlpEbdFgAWyV7aOIYgJ1kwYUblXZvYqNSgoef4ihT4hmOQk8paBBI55t
 VE3V7SzifOJU2BGzGRhEt/EhFqZiACbGz6Gg+lmEFbQdw4V5v1F93jSuVF+4G5ehg3Kqne/9lHk
 WVNpS7o3AqM3tLnyYPb535cndSaUDNcAXfQnoB3OkpQDplHvJYSbq+LzSsdq6hzloEQdKbtJgUm
 QLrSYOPuTrPI96uz4JzIwlh2wyCRH6hvWqIanTJCbexZOA4haLcrUzMzISSRoCLx0S8up/AQjD4
 G0z/UTMRsa4WBGDZR4uPg9koCE6RyV7SOCOvH3jysiOoB3/onYk5gYEwJAksL3LlJYLxxpk26kR
 ZBSBrCSAmXtFYDq5hryPM2ACa4I4KEvTnPvJ3Ym8mu8UTkMdVlNON5uLV5uqqnaSaj+2/Efx/NK
 DBGTtOQ23HrXuSlUWIbypOV/yPMtT2HvxIY7/qRPHzZP9iovq3BO28l8S1vTd3w+5J+5uEIC8hO
 a26vnhcrgGvWblVieBeDcHGvQAaLF6zBizt1eACQ6Qtlze/vcqGzEJPbyCWHX0SdIj7E
X-Received: by 2002:a05:6a00:a13:b0:89f:d9b2:4a1c with SMTP id
 d2e1a72fcca58-8c87c482557mr34960650b3a.28.1796075541641; 
 Mon, 30 Nov 2026 13:52:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 24/38] net/octeontx: replace unreachable code
Date: Mon, 30 Nov 2026 13:49:30 -0800
Message-ID: <20261130215203.886245-25-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

The PKO flow control register value encoded the DQ stride with
"(PKO_DQ_FC_STRIDE == PKO_DQ_FC_STRIDE_16) ? 1 : 0", which clang
reports as unreachable because PKO_DQ_FC_STRIDE is defined as
PKO_DQ_FC_STRIDE_16.

The conditional documents nothing on its own: the reader has to
work out that it is constant and then look up the register layout.

Hard code the stride bit and add a static_assert() on the
PKO_DQ_FC_STRIDE definition, so changing the stride fails the
build instead of silently programming the wrong value.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeontx/base/octeontx_pkovf.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/octeontx/base/octeontx_pkovf.c b/drivers/net/octeontx/base/octeontx_pkovf.c
index 5326fe24b9..112b3a217b 100644
--- a/drivers/net/octeontx/base/octeontx_pkovf.c
+++ b/drivers/net/octeontx/base/octeontx_pkovf.c
@@ -2,6 +2,7 @@
  * Copyright(c) 2017 Cavium, Inc
  */
 
+#include <assert.h>
 #include <stdbool.h>
 #include <string.h>
 #include <stdio.h>
@@ -17,6 +18,12 @@
 #include "octeontx_io.h"
 #include "octeontx_pkovf.h"
 
+/*
+ * The DQ_FC_CONFIG STRIDE bit below is hard coded for a stride of 16.
+ */
+static_assert(PKO_DQ_FC_STRIDE == PKO_DQ_FC_STRIDE_16,
+	      "PKO flow control stride must be 16");
+
 struct octeontx_pko_iomem {
 	uint8_t		*va;
 	rte_iova_t	iova;
@@ -523,7 +530,7 @@ octeontx_pko_init_fc(const size_t pko_vf_count)
 			(sizeof(struct octeontx_pko_fc_ctl_s) * dq_ix)) & ~0x7F;
 		reg |=			/* BASE */
 		    (0x2 << 3) |	/* HYST_BITS */
-		    (((PKO_DQ_FC_STRIDE == PKO_DQ_FC_STRIDE_16) ? 1 : 0) << 2) |
+		    (1 << 2) |		/* STRIDE: 16 */
 		    (0x1 << 0);		/* ENABLE */
 
 		octeontx_write64(reg, vf_bar0 + PKO_VF_DQ_FC_CONFIG);
-- 
2.53.0

