Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDED4606A325
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZsGRq4rO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EDCF34067A;
	Sun, 29 Nov 2026 21:50:59 +0100 (CET)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 649DB40E39
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:56 +0100 (CET)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-cc758830601so7019265a12.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985455;
 x=1796590255; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PjqUx90IFJ8h5aGaWZEiYXLoshkBfZ4AqbuWmO24UNA=;
 b=ZsGRq4rOmQmCEY8wW/uuutFg1CgKWWsjP98qFr47VpxRZ74Ar+ISzOiVYB8SCAYHFe
 AQ/VHQiLd1x+S+9mMjt/kfiOq44BBnBbl3CWzQkCVpsZUh+40lo3p4WFkd0rY1+XjwiE
 Czxf2TR4llPowmHKqd6Sj4mu/MTo15ZyunQMAKTjgIpjEtZHjvSDITcqFnxCiOJCLajC
 oGoWdT1EOF6WKB/WazBYkjtUDclO0sEGLeSxUGxcmBtgGi8yc6gtIBt6TdOENIs3pdPM
 ta+D1Mk5UcDdgHZWqq2/J987lt1JzfihsKT1mXH6fQ6nNJnYdpnHB2ILqWLefydwOB5F
 Anew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985455; x=1796590255;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PjqUx90IFJ8h5aGaWZEiYXLoshkBfZ4AqbuWmO24UNA=;
 b=X2HlMvMzxtzPWY51uemMEMNhCy41urtASwoEnri0TEpsVpQZ5Ph+qLv8RqmqzVC4iJ
 S29Nhs7jptEWd6Zbbf1eTiGfBiyJyRy9dlJWadXTPCs/Q+fLEa3UIDqaE3X27CuzD18u
 Sh5JutWELiQHKRbdNWEpaQ470QHkI2W0EKUXFLqzTeE4MSvbHfhdnW/1vLl5mU4lKg7f
 0BghXjjgdICX7ZZ+7Ax+qSANTwpeXJ76sJB1yjVtoK7E6exeJD/nqVFJDR1F6NH8mXJQ
 PxfTpknzXQRlp08hE2Vyo9DDdwwdq2uD7HdRWWQPr5SYB+kCqnsHTnG+hRyJ/r6V0NrW
 I8nw==
X-Gm-Message-State: APuU4Z9U4yZfwJ/B9IDLzaom39CSWGlrmCUBB33wKeGcHDCN46lfwAmW
 jUFlTduwL6KckLjMv7I4jZrB5hq5W3luVPW8Gwp7tciYTj507nLuntrsXalYq7YTiX3IDvtPG42
 r/WUrJDg=
X-Gm-Gg: AZFdTZffmQ59TaIChN2Sybf2EpbHl3HseyZzfPXhbXRkGArTiKpr92aHtdgRZ84cwfL
 dUPne8pz5+RnRRaldK8te9DZCBlLis2A4XNCaX6puF9tUPCpyA1cyPFLcqGoHR6HuY04kVRSDvq
 lrmdMbRisCMwSMtoM7d6AQzRfwT/6yk7GcaGMeyNL6KDqiDNXz7VuW1XKIIT5AMiX2b25FtIJdw
 14UV3/GOke9oV6172kqUE4RWmUJP1lwL7lOR37Ow59ksyLmNeBgy40HhT+wA4QCaQH3YQfclkRN
 0v6hGhNPqwqVQlu5ySlGCA6ikggUaJn//cnPj+xyT4gERfNxT3x65+/S5hY2+K/gj7QqHTRCeVX
 jf51ShsBTNws7aWOALAp6848b3aR/rEufGDXtYgGlMHz6lJqlUF4kgHo6VlTA3w+rKVCsdgXZv+
 vihT11GxvttfVuH6/zMJxnODT1sVnxYNYJg5LCqfJ+wuorEUM0U24cZZ4Pw27Lk9KG6DNjmQ3XK
 JGvnvcEyALTNIGq0jnxdYnPciEdIYPCG6zBVvUsE2nuOlTIPg8LPsjjLmwH4xEDlADmhvgY+Fa+
 tZhG+3JncwjRspIU8oNSq8zomY8/WbDnmzGsyRLzqh5iWaUkpP03flWZZFQcBkENJx+1
X-Received: by 2002:a17:90b:3d4d:b0:3b4:402:b3f5 with SMTP id
 98e67ed59e1d1-3b41c8fe48amr33932007a91.22.1795985454842; 
 Sun, 29 Nov 2026 12:50:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:54 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>
Subject: [PATCH 30/45] common/dpaax: remove unused IOVA table dump
Date: Sun, 29 Nov 2026 12:49:15 -0800
Message-ID: <20261129205006.1440292-31-stephen@networkplumber.org>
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

dpaax_iova_table_dump() has no caller. It is a debug helper meant to
be called from a debugger, so say so if it should stay.

Remove the function and the comment block that described it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/dpaax/dpaax_iova_table.c | 41 -------------------------
 drivers/common/dpaax/dpaax_iova_table.h |  1 -
 2 files changed, 42 deletions(-)

diff --git a/drivers/common/dpaax/dpaax_iova_table.c b/drivers/common/dpaax/dpaax_iova_table.c
index f76f50378b..3c9b817a8a 100644
--- a/drivers/common/dpaax/dpaax_iova_table.c
+++ b/drivers/common/dpaax/dpaax_iova_table.c
@@ -350,47 +350,6 @@ dpaax_iova_table_update(phys_addr_t paddr, void *vaddr, size_t length)
 	return 0;
 }
 
-/* dpaax_iova_table_dump
- * Dump the table, with its entries, on screen. Only works in Debug Mode
- * Not for weak hearted - the tables can get quite large
- */
-void
-dpaax_iova_table_dump(void)
-{
-	unsigned int i, j;
-	struct dpaax_iovat_element *entry;
-
-	/* In case DEBUG is not enabled, some 'if' conditions might misbehave
-	 * as they have nothing else in them  except a DPAAX_DEBUG() which if
-	 * tuned out would leave 'if' naked.
-	 */
-	if (rte_log_get_global_level() < RTE_LOG_DEBUG) {
-		DPAAX_ERR("Set log level to Debug for PA->Table dump!");
-		return;
-	}
-
-	DPAAX_DEBUG(" === Start of PA->VA Translation Table ===");
-	if (dpaax_iova_table_p == NULL) {
-		DPAAX_DEBUG("\tNULL");
-		return;
-	}
-
-	entry = dpaax_iova_table_p->entries;
-	for (i = 0; i < dpaax_iova_table_p->count; i++) {
-		DPAAX_DEBUG("\t(%16i),(%16"PRIu64"),(%16zu),(%16p)",
-			    i, entry[i].start, entry[i].len, entry[i].pages);
-		DPAAX_DEBUG("\t\t          (PA),          (VA)");
-		for (j = 0; j < (entry->len/DPAAX_MEM_SPLIT); j++) {
-			if (entry[i].pages[j] == 0)
-				continue;
-			DPAAX_DEBUG("\t\t(%16"PRIx64"),(%16"PRIx64")",
-				    (entry[i].start + (j * sizeof(uint64_t))),
-				    entry[i].pages[j]);
-		}
-	}
-	DPAAX_DEBUG(" === End of PA->VA Translation Table ===");
-}
-
 static void
 dpaax_memevent_cb(enum rte_mem_event type, const void *addr, size_t len,
 		  void *arg __rte_unused)
diff --git a/drivers/common/dpaax/dpaax_iova_table.h b/drivers/common/dpaax/dpaax_iova_table.h
index f6cfc3e959..19af27c310 100644
--- a/drivers/common/dpaax/dpaax_iova_table.h
+++ b/drivers/common/dpaax/dpaax_iova_table.h
@@ -68,7 +68,6 @@ __rte_internal
 void dpaax_iova_table_depopulate(void);
 __rte_internal
 int dpaax_iova_table_update(phys_addr_t paddr, void *vaddr, size_t length);
-void dpaax_iova_table_dump(void);
 
 static inline void *dpaax_iova_table_get_va(phys_addr_t paddr) __rte_hot;
 
-- 
2.53.0

