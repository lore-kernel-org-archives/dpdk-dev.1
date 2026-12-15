Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF20606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oj7eORvm
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7DDD54022E;
	Tue, 15 Dec 2026 11:20:41 +0100 (CET)
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
 by mails.dpdk.org (Postfix) with ESMTPS id E9B6B400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:54:26 +0100 (CET)
Received: by mail-pj2-f1.google.com with SMTP id
 d9443c01a7336-2f1a3901066so1118655ad.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797299665; x=1797904465; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1t3aUbcpCY/Ro/3y6lu0HLLvB7MDGcJfZzqz3qdxNPo=;
 b=oj7eORvmCxKyYNcwspZ7cPY3od1hEA+l0sda3tPK9UNT5OV7Na1z6JWBfArDzogUYL
 fJ9qhYXiagLrKOikEJ3aBYSVV8AFHQ3C6/LtgbFaskMT0JRlmYOiPQL9ubXwVHvt2rqu
 F86SknJ6Pkjmftn0PordS9lp36RkIpzScfcazQ6Tik6NBHdnaDozKGzyXpzowiFidvlj
 y4bihmeFEq4/3cP1DqH0Znq2NKcFvaME5JcWmX/fF2CY0PMJt7Re0oaio9lnbuPzVzU3
 yGmvBgS9IWR9oak4TUILBh+5nsX2popsiN2qbms41L/gwrqOgvWDG1fBA4/8Xe4b6qWa
 xUHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797299665; x=1797904465;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1t3aUbcpCY/Ro/3y6lu0HLLvB7MDGcJfZzqz3qdxNPo=;
 b=p8XlcCOzvqXYZ1mJvV2siu/+kP4dHnroAh69lgZ+mIrnLvdKrc/bVZru7o4LRvwzE4
 BHzwfARdPzAboDx3Iy7ClJsuFujphZSoL5v/5NDymQ2KhFZgcdFejRztGXaT8lq0gy6n
 PJEQ6ZA4smZvgh1oRysga8ClMzxyXahA1okRBkh98bJ2e39jI7DttkUStyLM3qvv670m
 6nYixXqnvruQ5Gmbj9erBiCK6bZS+BTiCRkIokqJLP0DBsWw/Y10+5+uhs7+7vOcqtj2
 4qLc/PeoMu6K/8WYJJ1YQUwYz1dDm/ovUSvVLtfLtiGDl5aAXcHqEZF2bGfrKgC3DX4j
 +nDg==
X-Gm-Message-State: AB4q+uF53Nc/oEROHCPEi2RXvHeGjE8I9t7mrcCjWYmQqzzuxsDHz//0
 UPclWvdt1lI/nwQ4Na9uaO5q9VDjT+2JZpAYLCLViW0fRi6+2qZb/BYV
X-Gm-Gg: AZFdTZdqnr1eWbPC8IIZDFpKZwKAe00s865dp7PH3ij81MZdimCXKRgalY1jyIrU80V
 VlUOdl+UQpgDyTZVZB0OQcFwX5SPg2QfRKrXjL6qv3NLZPvjD6dzO936UtTPmwk23RIv/Jj/sDB
 9d/7ux5LUMJN2nosxPxxpX5Y6jcois7sZoDqcT+oe/TzSIEQdm2s5DVLxD4oIIPBL/chbs4UT0a
 psyEjR8kN5AP88ECcocH94VSib9PPqN4Mg0ak9Z1+wAytJv5+/o3ZCPUaUudAIdf0sEklvfJLjn
 O0H8YLXwUBlH4gM76TqNGLyOs8pG0KXlkQeEAigsaT5F6Unu2z8bgYZeQ+96MKNWJ54gEvEYVlO
 sgphZD4Qk9uz+PuGsBeJbHkr5kvgxBcoMZqXmZEW0mU2dgJYQfbSvRUoKBJXzd7cdKdcolcnMlo
 yRQrzrY24c4xTbFAwaqdKICbuep4VZGLJ99GZEbmMCvkhB+OTrNyjcfZ6xxvsP8OmxljiyxUHKK
 T+rpppqRpN/pqulflqY3EgKYR1yK+7TBJtFroUU67H7oewXTBt/lvcls6bnslH4EVR+B14B4K49
 AdTKF1y4yPDQo/+5tpFWjd3XHiMbO8NI77FZuJUZV1Pf1wXGPK3hxTJU5R4xBCltS3C0Uwn+7Tn
 aWDSaVZQRrZQNNPw=
X-Received: by 2002:a17:903:1103:b0:2ed:697:884b with SMTP id
 d9443c01a7336-2f4a92968bfmr65953795ad.12.1797299665345; 
 Mon, 14 Dec 2026 17:54:25 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9adbdsm1991955ad.49.2026.12.14.17.54.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:54:25 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, yangxingui@huawei.com,
 fengchengwen@huawei.com, olivier.matz@6wind.com
Subject: [PATCH 1/4] eal: add per-level cache line size macros
Date: Tue, 15 Dec 2026 09:53:36 +0800
Message-Id: <20261215015339.3359462-2-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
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

Allow platforms to specify different cache line sizes for the levels
targeted by rte_prefetch0(), rte_prefetch1() and rte_prefetch2().

Default the L3 line size to RTE_CACHE_LINE_SIZE and let each inner
level inherit from the next outer level unless explicitly configured.

Suggested-by: Morten Brørup <mb@smartsharesystems.com>
Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
---
 .mailmap            |  1 +
 config/rte_config.h | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/.mailmap b/.mailmap
index a0096fb..0d0203b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1169,6 +1169,7 @@ Minghuan Lian <minghuan.lian@nxp.com>
 Mingjin Ye <mingjinx.ye@intel.com>
 Mingshan Zhang <mingshan.zhang@intel.com>
 Mingxia Liu <mingxia.liu@intel.com>
+Mingyang Wang <sugarbliss1206@gmail.com>
 Miroslaw Walukiewicz <miroslaw.walukiewicz@intel.com>
 Mit Matelske <mit@pt.net>
 Mitch Williams <mitch.a.williams@intel.com>
diff --git a/config/rte_config.h b/config/rte_config.h
index c2593d1..69ac3d6 100644
--- a/config/rte_config.h
+++ b/config/rte_config.h
@@ -39,6 +39,17 @@
 /****** library defines ********/
 
 /* EAL defines */
+/* Line sizes for L3, L2 and L1 data prefetches, respectively. */
+#ifndef RTE_CACHE2_LINE_SIZE
+#define RTE_CACHE2_LINE_SIZE RTE_CACHE_LINE_SIZE
+#endif
+#ifndef RTE_CACHE1_LINE_SIZE
+#define RTE_CACHE1_LINE_SIZE RTE_CACHE2_LINE_SIZE
+#endif
+#ifndef RTE_CACHE0_LINE_SIZE
+#define RTE_CACHE0_LINE_SIZE RTE_CACHE1_LINE_SIZE
+#endif
+
 #define RTE_CACHE_GUARD_LINES 1
 #define RTE_MAX_HEAPS 32
 #define RTE_MAX_LCORE_VAR 131072
-- 
2.33.0

