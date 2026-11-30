Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F45606A32E
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Vde5nUWW
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 818A940E1C;
	Mon, 30 Nov 2026 22:52:41 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id EE11440A71
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:24 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso4708441b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075543;
 x=1796680343; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K5JkLUI8+vlX/IX9e7TvSAs3ig545/NX1vsQnOTeWdA=;
 b=Vde5nUWWecta7PJ/23rGdqvCKXGXrCkwVa6/0iQy4DM1kny4v2AZhPoKrzx7yKOjZi
 EaZDM/JomUDCV74+yvxgIFAFJv4wxrJILy3IVmj0asMWR6ArN55QPYlCW+N/h6qxDZDD
 AretG1ET5mY07xQOv3EbZkcmBUqrdx6GajQa/jyv/iGFNHLe5onjYNLXtmL9IfDozAzL
 GHjtGLdxaHAA1obAhCORpR08NolyjW2reN7AD8DV3unhSk5CSFE8VP4EgEbgHr7QIDx/
 nYaoynvHTIRFKDND+/ExUsxGykypjD3HAWUVXYubiQGHTqz09c0MZTecFYGw9y8OG13p
 fHpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075543; x=1796680343;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K5JkLUI8+vlX/IX9e7TvSAs3ig545/NX1vsQnOTeWdA=;
 b=ZVe3B4qRU9wbtYHLWC3pEyNFnNCTmG0Sm2MRUCwp6L7TsCnwfTm1vrpRvqkPWpPHKf
 ZV2ZiG/pHdaWTKE4swx61sFkVmlUPmjzXi9R/e+xSRFGXX1HQrvonBm8Oi4i7OjTttKS
 mXUA9brABDBft8pnPFjRYBRda3XjFmWO7MTk4aH+YB99JZGR+Laft2riKMB188YmLMa/
 QXUH838vK0NKWNG9N56lh3oSyYCkbWRHVGikgXIiuMURxm0TwvmRWgkssBOLcsuO3Elt
 MI7CGi/uoHWgwEYKVfvggNGAskrpofpd6w04P4e6hP4CQE4t0p5/9JMNeKhD5vzxLh+W
 bI9A==
X-Gm-Message-State: APuU4Z+AgOUUKG2Ym4S+7MTDPgpKlwCJYEHayWgr8bZlSqJinJzEvCR9
 InBl6Fi/fLI8CGTnBBdENcqKLSxGbPglmRroZ/nf2KH4sq1J5Yro+rlFqki9wyK5i++QE+icBSN
 qLAXd7iw=
X-Gm-Gg: AZFdTZepNDT3O+N4oSWLJii3REuhx5VaFXQIdalB+QKcXf5pignFMf9bfz1An4vABEx
 vCCWRd7MoYMR2ukWGVfiYLyYH199NR+SClkOzoXG0gXUCfweZmZ7SDB0KE1jJr0JiodG2H8sZYe
 jrLmgGE1U1OP5sCsIS/k8XVAm8zR23ADQbjiBMgtCz6u9NDDNfNhD2j4x27eVunVb4zaw0B+jqu
 ZkSR9q3x+VWTB+DtNc8qD60a8Y9iwBa0Iy8/sa69lgw5xsvcUSvDzG2f69wdWx8O3C5Kgqlo11J
 8zvxIP+TSU92m2xCx10BctLM4LkJ2rRX5HHhFSoE2xu3yEE702xzx27yYz6YMuQ57NNADz+wceH
 0Ii9wKmX991OvX7u8l1hyo3fWIAze3ACnZ7dDMzqJ+K79Z/jwe55+rG7DMmAPqyu/8Kbmoz4HMS
 I4K6TpTGBI7KI/vojA+ujraR3o5mMVCNlixyca/OaSlPAyZz7FXM+c8E6pt4PcSwe9Lhr4iUzpL
 YSeMtmwQgNOV3X9Bb4KwtkQ5BsnuSlFDbVspNP+w7uB5yxQ9RIG2EQrDEgn0508kyYNc69cbbZ5
 iG78sZGHdCGnj19sl/FPGcdjzYyPVeFBcNdAmijwUL2ykKYp79WyWueq5KbqQQB9rnKnJg8oTSz
 eybygsa++//zakw==
X-Received: by 2002:a05:6a00:2196:b0:878:3538:8f77 with SMTP id
 d2e1a72fcca58-8c87c6701c8mr34305776b3a.37.1796075543463; 
 Mon, 30 Nov 2026 13:52:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v2 27/38] net/e1000: disable unreachable code check for base
 code
Date: Mon, 30 Nov 2026 13:49:33 -0800
Message-ID: <20261130215203.886245-28-stephen@networkplumber.org>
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

There is unreachable code in the base/ files imported from the
vendor. Disable the check for the base code only, using
base_cflags, so the driver's own sources are still checked.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 drivers/net/intel/e1000/meson.build | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/intel/e1000/meson.build b/drivers/net/intel/e1000/meson.build
index 6f1e300718..4c35db5067 100644
--- a/drivers/net/intel/e1000/meson.build
+++ b/drivers/net/intel/e1000/meson.build
@@ -22,6 +22,9 @@ base_sources = files(
         'base/e1000_vf.c',
 )
 
+# base code has unreachable code
+base_cflags += no_unreachable_cflag
+
 sources += files(
         'e1000_logs.c',
         'e1000_osdep.c',
-- 
2.53.0

