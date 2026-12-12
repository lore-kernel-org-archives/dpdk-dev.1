Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868C7606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 20:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kV0v7DNY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 16FEC40E2F;
	Sat, 12 Dec 2026 21:13:29 +0100 (CET)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 290F040264
 for <dev@dpdk.org>; Sat, 12 Dec 2026 21:13:27 +0100 (CET)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-38699cf08dfso2983152eec.1
 for <dev@dpdk.org>; Sat, 12 Dec 2026 12:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797106405; x=1797711205; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kVosasDAoUJFEdn2SVDJ+z/337uncOkrwuFtyh8oeho=;
 b=kV0v7DNYcw4WApLkA75TuG93JSUTyWw4HmnYJEpfqjz7+doRr2R8cIKYNdflWkZdR5
 BaIpq3Q9wodiQIrNvdjVeyu07zB4BtCHs4nQpziF5ABOhoESwp2zVM736IkkrXXBb54s
 2C6SmcMyXXnGHmGaALCI9YOgyslJY7CIFPENdcE9yrFzpj9iviQknKZTPP8Q2VGqbeeX
 DvrKhs1vOIjShbsZaVTugvgIdDIZGuQ8m9eujBsHuu2/H7H8WXP1XnIjj76XKU/4IJzl
 VSZdLd/1kUyXWqNH4d+T98grcbTNJukRyuk5Om7A8m3QcR/jPVaFxqYa9XZpiEclLdsT
 qq/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797106405; x=1797711205;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kVosasDAoUJFEdn2SVDJ+z/337uncOkrwuFtyh8oeho=;
 b=hznrgWRq7J1HGa/RDm/RpEA08wxXu3g3SZI52CtosxupewolNVM7Q6JBW67keNxKI+
 FGDs2yUvBOOU5W/6gzln+dDX5oe9ptOE0ezNpCoXkoDaqJCEWsGq6jLheTFBNOnlaWu2
 hujiabl3IRlZVAwb8Kt2LUn65BpS/iDXpEpc4AdDeYZdSN+vbjkKyUsKTgRzkesvwxeW
 ml+smnXXcfQ6GQW340J8NxjE6MZGKaW69EUPEFai6b2tcqBuidVJZT1U5gylfBRtQZLi
 mWhbvFn10gg3ua+2TPNrxUiyTzZ5C8kAqPyD6RGsPGv00By5JBLX5+DFD6ocei8jd3Ms
 c4tw==
X-Gm-Message-State: AB4q+uHSXoM/y7UNF8KbsBsXjacHqFnyrrcF+uLKhrBDITjUJ7AjNH4a
 bjGb/hHUW+/DpT6KHREgJyIwl/X5Bgf2G30HYG/KoLnFnB1M3b4W2F2JbJsCeQ==
X-Gm-Gg: AZFdTZcMIKqCvQ/O9UWb7RhyAEiGqDYYrgQVi/StU6qkEdcyuGk2cotbnTQrNGvzJRi
 uOeFNdsfStfHDxSw3WQsT/saKYdf8BmbvgO9L/t35jfQVlUxbTlwuhkef2LP5h4ZDhOkB9O1c2s
 E9WvAO95NPDwQgZR/gELWTDL1xafdbhYCuk60K/xYPgcz8O4Y/MbDmPgh/89HduI+SdqNPp57oI
 KTcSWwF8URp+544Rw8r6fgC90s06K3a1QMMTo9pvbi0jZ7mOIDO+jb1cyy6WIsbeTjdF5cgxZ+V
 1RfYOttW2q6dfPoWVY6trcWJd/w8issnzQX1aMNaatL6ydjkLWUdNzSeVYXCOiLtqLYaGcGmN/M
 2SXlceIiwthFxoNf3hAmgR5wbreetp4gIJ7ikdmwM+yiE7M2EJySU+BKvk+I82pZJwJtuIBw1pA
 rAzgf1nn9i/8nKcNDXlMXN96szyZewol/eCaBvyRPvSZxAKQ6sTaZYs/Oh4BgMgcHQq9jHXepPg
 DAjQ8pp7UTcHwMomvenqXoR//XpaxO+VZCb+eq+Nd4WrZcK1Flia+LYw3tdEz74rKizADjGJIcL
 S6nenRsS/9HB1jqGen/Wb/WZ4tl5X09w/cS6GmPzoxaEMNhorqpiNwxafrTj3zgFNVerCPM36nK
 wzlRLPSj6XXx0w28bgieT8mCUMj72owyj
X-Received: by 2002:a05:7300:30cb:b0:386:c6dd:261e with SMTP id
 5a478bee46e88-389fc93a7demr1717793eec.19.1797106405425; 
 Sat, 12 Dec 2026 12:13:25 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76d7677sm19422400eec.18.2026.12.12.12.13.24
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 12:13:25 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v6 1/3] config: detect liburing
Date: Sat, 12 Dec 2026 12:13:20 -0800
Message-ID: <20261212201322.73848-2-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261212201322.73848-1-scott.k.mitch1@gmail.com>
References: <20261204160714.25381-1-scott.k.mitch1@gmail.com>
 <20261212201322.73848-1-scott.k.mitch1@gmail.com>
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

Detect liburing once and set RTE_HAS_LIBURING, as done for libpcap, so
drivers and libraries can share the check, and list it with the
optional libraries. Version 2.4 is the oldest tested.

Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 config/meson.build                | 6 ++++++
 doc/guides/linux_gsg/sys_reqs.rst | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/config/meson.build b/config/meson.build
index bfac1cd93d..6b60971bc3 100644
--- a/config/meson.build
+++ b/config/meson.build
@@ -301,6 +301,12 @@ if (pcap_dep.found() and cc.has_header('pcap.h', dependencies: pcap_dep)
     dpdk_extra_ldflags += '-l@0@'.format(pcap_lib)
 endif
 
+# check for liburing
+iouring_dep = dependency('liburing', version: '>= 2.4', required: false, method: 'pkg-config')
+if iouring_dep.found()
+    dpdk_conf.set('RTE_HAS_LIBURING', 1)
+endif
+
 # for clang 32-bit compiles we need libatomic for 64-bit atomic ops
 if cc.get_id() == 'clang' and dpdk_conf.get('RTE_ARCH_64') == false
     atomic_dep = cc.find_library('atomic', required: true)
diff --git a/doc/guides/linux_gsg/sys_reqs.rst b/doc/guides/linux_gsg/sys_reqs.rst
index a3b23e8168..d6f105b926 100644
--- a/doc/guides/linux_gsg/sys_reqs.rst
+++ b/doc/guides/linux_gsg/sys_reqs.rst
@@ -85,6 +85,8 @@ For libraries the additional dependencies include:
 
 *   libelf: to compile and use the bpf library.
 
+*   liburing (2.4 or later): for io_uring, used by the af_packet poll-mode driver.
+
 For poll-mode drivers, the additional dependencies for each driver can be
 found in that driver's documentation in the relevant DPDK guide document,
 e.g. :doc:`/nics/index`
-- 
2.54.0 (Apple Git-157)

