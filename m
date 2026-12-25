Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6DB606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 25 Dec 2026 02:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I7kTx6XA
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 553D140260;
	Fri, 25 Dec 2026 03:52:12 +0100 (CET)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
 by mails.dpdk.org (Postfix) with ESMTPS id 0AD5040251
 for <dev@dpdk.org>; Fri, 25 Dec 2026 03:52:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798167128; bh=0/49PWnJ4JCfb06JM+8fAIWPDEG9Eq8nfmF0I6ZtVPw=;
 h=From:To:Cc:Subject:Date;
 b=I7kTx6XAhyc6aPp9nWCX7Xz3wYZYBGsznhcYMrE2qS9uKPGXjuCtOJHUGNfvNSdXK
 ZglSAdpWkw4L7ctMjQUI7ctXf/P0VAiAU/QXHDFoAqUlmOTJkeXi00gYAhmt7pQEgl
 hmQ9ElQhS0X0KXK+dCyvn+e4SI56kI3L8Ucsuu40=
Received: from DESKTOP-GF31P6R ([124.70.231.10])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id D041227C; Fri, 25 Dec 2026 10:52:04 +0800
X-QQ-mid: xmsmtpt1798167124t431c8ar5
Message-ID: <tencent_100D59C58CE10FA13DEB6D4322210196DE0A@qq.com>
X-QQ-XMAILINFO: OMWobnzXvksRTNxcdOQ02q756UU/jxEN31JNa/1WiJL0TqZiTwtgFIG3J1DAik
 qE9AOu3CkYm6pu2kfnB6/1XXHZ1P9NY/lO5XiURQRZ+sJ1MfpumqnZEnIVwb/zfsAFzpndRGREPB
 i47qyf6eM2KmnQQoxoaEaX2+0K7AyL25Ejh3lemV1rCwVxlRrC05RYUroqxMtFWtJX1QcLG+8ADe
 oOeXbSnUYKPoHqZSvbSHwm+5rq6V7uOZ4UiVE9Iw5nFgIPvnXmpWHjR58shpj43j26nZP/KJsAou
 pFIFhQD5Elp/jbycMqXmlH7fAuegyqeNhVd7O0CRjyvezNuZkMnqpxuPPRhqdKmglS/fytDlMyJZ
 vgNM/fbwcqr+8siuyrn493Kt30/nGHrbWY8XGlIYmn/PSz1jXTvFxa5PQMoPByUfc54UZA4QPbbo
 FxWRYeHApSAM9soGQPEYwpLN6qWL46CSUQ+DNp/HD6EhGK48yHzbQKK+5aTUnY+vJF2aVdsv0LGT
 XyunFVYaQlVOHmHYee4LdKwKihWZS9CrJ49mi7n6+ICgq18wZcWG6ChuRAar2YmrfpfybgpCeLRN
 0MRFGMNDWjPannBVwwIeJ1+ToMd1rlme4LQtGpSPT6y1LGrF29hjok3PNM+tdq6d2eVCqhTqQgtd
 fGDY16uLBwW8Lgft/GGxgOoKLODYzM9NZmJeSllm0PyYK1hE6S7Jma4Fvaq5gmMH1QRVHNAPD9w7
 haIEPcfW2ziJdj0gf9amSIvkyw0aBVGafT2ARYqmiyVZb8DW+RX67qiUiTyP47eFoc9p2bbnurQW
 4XXenUTVl4bueYFT0Nghs5D30i31p0iuBcFASO2vFb8d6s3YknqKewgJMrrw4JCUCssY3AHMNjA3
 j9ctSu0ULyVk9xQAYiinEPYpQOEBE2Xnlh7x5MfLHnioD+mblqlZsGrHtir6ZAliHEDb/Cv8bhHp
 ZmMGeyUyTCKEtopseVU2EFHaEuqjeiwzASoSUzHce9XBuumZfszLFJacJgOWgm87A8xoXqmw4N5m
 2M2yfihT6hmMJCr/UFcClK5DOzq3/JcL/fryuUPsiDigSSbDi9lmqEFReFbQDTqM8aiyKa6JEr8y
 B+EAh86XT5WwWACJhMZkgoM7FeP1PVQtegpvKsIjIBXZcTkZrUEwRSNg3Izw4QMiguY4P5RFad7c
 9gKSqhA7Lds0899jjalya4EzFV5EYdeCimfPA=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lehan Xu <1969244321@qq.com>
To: dev@dpdk.org
Cc: Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Lehan Xu <1969244321@qq.com>
Subject: [PATCH] config/arm: add support for Kunpeng 920F
Date: Fri, 25 Dec 2026 10:52:02 +0800
X-OQ-MSGID: <20261225025202.1741-1-1969244321@qq.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

Add HiSilicon 920F (MIDR 0x480fd220, part number 0xd22) platform
configuration with mcpu_hip11, 1024 lcores and 32 NUMA nodes.

Signed-off-by: Lehan Xu <1969244321@qq.com>
---
 config/arm/meson.build | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/config/arm/meson.build b/config/arm/meson.build
index 5e7f9d9398..7c812f72a7 100644
--- a/config/arm/meson.build
+++ b/config/arm/meson.build
@@ -263,6 +263,15 @@ implementer_hisilicon = {
                 ['RTE_MAX_LCORE', 1280],
                 ['RTE_MAX_NUMA_NODES', 16]
             ]
+        },
+        '0xd22': {
+            'mcpu': 'mcpu_hip11',
+            'flags': [
+                ['RTE_MACHINE', '"Kunpeng 920F"'],
+                ['RTE_ARM_FEATURE_ATOMICS', true],
+                ['RTE_MAX_LCORE', 1024],
+                ['RTE_MAX_NUMA_NODES', 32]
+            ]
         }
     }
 }
@@ -725,6 +734,10 @@ mcpu_defs = {
         'march': 'armv8.5-a',
         'march_extensions': ['crypto', 'sve']
     },
+    'mcpu_hip11': {
+        'march': 'armv8.5-a',
+        'march_extensions': ['crypto', 'sve']
+    },
     'mcpu_hip12': {
         'march': 'armv8.5-a',
         'march_extensions': ['crypto', 'sve']
-- 
2.53.0.windows.1

