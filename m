Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C709606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jnGNbsBc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2E39740E27;
	Mon, 30 Nov 2026 22:52:44 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id B77B340A82
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:26 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so7451993b3a.3
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075545;
 x=1796680345; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=httTBPSsh8HI0GJmvJMSjaag7QJlhz1jF/s8KTsPRLs=;
 b=jnGNbsBcxq/kG4JqKfBFHj85P2Rf+S1h6afJsPT9kJdJFdGieiF3aKQ7XClxNqF8VM
 Jd+O1v+42aVPAgL3gNbPXzyyI8okDDobN6wpwzpq4hI54fBBZ7EQIPr3DtYfTPQv+mCc
 Rq8VNXkX6pYK5ZCfGeS2E9l769CpR0IOJojI7BfhhkwGyPbmVvT4RH8s25fXsKsxlRD+
 tNX2h477Nwh/nyx7IHWWNsdv/IdCRcoVo8MuVQ39BFa61bcMzv7uJIjnSbNFavLTuMhg
 OHST9hmvnt9HLYCQl4oJ8qziUg+hDGVZOE8ekYV68XW6JLOhjqT99h73Rfi3CQKtmIxw
 Biyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075545; x=1796680345;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=httTBPSsh8HI0GJmvJMSjaag7QJlhz1jF/s8KTsPRLs=;
 b=Tnd6rEhcM1l9HojY06lx2Op/OjqXD3x8MAtM5L2ofshNb9BZlSoqM0k5b6liyj+DJs
 kMsPakGyNGir25chysMeUfGThCZtrgr1Y6se4GJktsZM52C5Bi8ZP03NEdmSVzDz0z/W
 DXVrQhjKATaf3mWVFIRyQt/6K/9UxE4rxdFna7+wAsSXAYXerSKj1srJhJhtKHN49DQT
 /kwJRipKLz/jEOB3l9q/DV+BDIRcvUcDepSE3Okn/BJ3ymK+7ytgN15i/WaZDZj61Fae
 9EtnNXLRCnfVIaKXwNwvCFOTVZK0LnaPvcO9ZaRNDq+VZXF4J01mu+vOTeT44Ahq3iS3
 8Zgg==
X-Gm-Message-State: APuU4Z9WW/q7rGF+Z0b8TDOhg5szImJ6dxSSOTeDM1+2VS5PygzMK1pQ
 oOOUm0nmrUWwXDhe3kx5EI4t42g7FcUv9EFSDhF+KdaBr3Zwy6zC2NJJ5MAtnCLWpfGwZbLBdX8
 nWwoI0Lw=
X-Gm-Gg: AZFdTZeu0Pvr58CY6VDYFK93WoE2CAZVyti0+DAj1ATE/M3HqVrGcd5BJABkTn5Ycj3
 +kCqyRt/3ifgFaxE3vtNpEBAD1EoTCGRQ/Ws6ImpTVk1ZbQQCeJhcNKdtFkpllN7gJdSIYVQzkq
 Zo8JleRH9bFVhVG1BY+B7ohb/45qYfaCa4s6d5dX8Nb1ceeQsTftUcVWs4l+ZfuaUVnsnsTaqt9
 gzkIpjg7SqkV9FfScLuv2q4A5JU8RoRWLWLtffam/nUpkWAxwJ1kVqDbSClkgHnHgv3n2uD814X
 Pt3+1HqfBkhTqkkvSL3CfEHuTkf8uZXK6aGGoMQYFhCWfeKn6nAnRWVr+KY0wekMUkhNDz/uSAQ
 h82LSEVK/yfBouWkMVRr5GTKk0eE16ebWPtaMlEU9czPQ5hnonYUibb6CkotP5o0QHo5xbryNiK
 qXah3xh5V0Gv66EZH6beEGxRtglRjOXUuWPjzi103uE97imBP3bysZqid2g94EnysxRjyiH9e+j
 zpdM30kc0CEb4HgNBvoMpcCm4kbQIHLYRsx6OwdMjTqkzmBoKv1I1P1ar5unqhKCSgKQci+hmtA
 IbK3MaZUXlH64JvhHC1kHdXUfJ+8hpHRQFG9Mc6RvNF+pXGZNn0iqekCXTCjNOfCR6Op
X-Received: by 2002:a05:6a00:1488:b0:89a:5f8d:2e35 with SMTP id
 d2e1a72fcca58-8c87d11a313mr35841810b3a.49.1796075545270; 
 Mon, 30 Nov 2026 13:52:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 30/38] net/bnxt: disable unreachable code check
Date: Mon, 30 Nov 2026 13:49:36 -0800
Message-ID: <20261130215203.886245-31-stephen@networkplumber.org>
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

There is unreachable code in the hcapi/ and tf_core/ files
imported from the vendor. Those are listed in sources rather than
base_sources, so they are not built separately and the exemption
has to apply to the whole driver.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/bnxt/meson.build | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/bnxt/meson.build b/drivers/net/bnxt/meson.build
index 67bfd3f79b..f183237899 100644
--- a/drivers/net/bnxt/meson.build
+++ b/drivers/net/bnxt/meson.build
@@ -66,3 +66,6 @@ elif arch_subdir == 'arm' and dpdk_conf.get('RTE_ARCH_64')
 endif
 
 annotate_locks = false
+
+# hcapi/ and tf_core/ code has unreachable code
+cflags += no_unreachable_cflag
-- 
2.53.0

