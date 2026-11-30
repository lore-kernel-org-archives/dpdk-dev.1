Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC29606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FYDbyM4h
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 97CB740DFD;
	Mon, 30 Nov 2026 22:52:37 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 0883B406BA
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:22 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso4708430b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075540;
 x=1796680340; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MV0v5XLNhwrqQUHCAQOS3H/uU4WsG2bvklIKeqmc2Ag=;
 b=FYDbyM4hIeI9bTW5BTROjzWa3V0O6YfyCpevdcBz+DDVk1hqwpINvo6mcQP2rhKWTX
 5yg1cGMJLBCWtUyO0hLMk1oJQ1+frm/oWc+GKy4EDSXCihbeu0Zk4/MJNiU9za895K3/
 nwMmaQ3uJtjmmNjCXfn+BpLSkz1J3w/hJ654br16CvuwTM9KX+zJtuFNOTkb2AE+Jv7d
 jrIS+tduO/uJY/UpTqfLaMjNUbxOBdhBNhUZJHHDjatBUcdu9M5m1sp1/qQVpSZRcOeU
 zYdv5q0t6mw43bJDKhwAQ6NrhX9dkufPPyHhZSDVGsXZ7eJKz/Sy33R/JnvcK8mruwr2
 O0Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075540; x=1796680340;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MV0v5XLNhwrqQUHCAQOS3H/uU4WsG2bvklIKeqmc2Ag=;
 b=zEHj3I1W4lJC5LpQ57lIF5oAghh0axkhccqhBa7z1vIQDA7xXOsF5EpIrKSh4i+OMs
 t6ZFxLdW8sfoINXuUulTjUmave36hOqZU7+o3+jE4q+TzPGk+W/yhsCIuadNEwDIIhdk
 n0872v/lItDFvno06cV7IcptOywNEzNBqgFVFygIn2s5ii8ScTzXsqMnIKVhF/5Up98w
 KAWUTtRFhTwSxl3k1GVcpa0LooBxRiYK7RZ91G+NWkKGcGVkUpg3C+1UXjir60qyvtuT
 eR+4h+k1oy2ioeJjKJF3CUDsaNU0mdvkOCpmEBW66eEVeZE+PI7IZRl1WzG3u/gdu1qa
 ukZA==
X-Gm-Message-State: APuU4Z/+8v3k0PoFdrqvA7cIQvfQZIFAXIerqcwQ87XHrwqkPwgqSEjH
 ArL9+C2qGnya06nG95OAaGIpaSlUDTH2VI4QmcLqWkzRHx0mJ4g4Sa1Kgy4XL4NM89Aw5an2fO0
 zYVa2exo=
X-Gm-Gg: AZFdTZeKmnYg5uPkI2SMlm+pvOV914rGjQbMxpPeyENT1eSxWT4bnjKcWm/zxD4lCfa
 Sp2qpcqekfE1D4wZ2GkkbiXsOhKwKLD+Zrjgam83gFDq021et+j83B7HBabW/B8k+aLFfwu/FXs
 2mSb/uyX2T9L/ILMG29bpid/3GPBz4tysCBNZGBQPtrXB4+eR4hbSUax4qdcMQQQOT/vQnQM+47
 xvsVBZvf5CAkiOoMlhAtsXsbrs61g8F2qHQgbG00n+NW5ueli2d5RFUB5WeiD0Sb5xwHD1h4e8V
 tZ1DowU29tqdyhX61hqxWUCSbCelDvWYTn1Oa0Ov2Ytb4a3jzkmkCtG2kkJLFnyse0OJzKmGCYj
 f8y2vy0BkJCILhIyYwyFtjwnzRno33X9G9LOml0DhI/xukB/cNGNYqEWkWGY4grTEh3oQ4VtT1I
 O+CZ57389QefHwPKk2dSdHDNlTXRw7hvSOk97I7bOvgSlzQzd8ZPlXNk2eLTIVjJjM9R5Mag/h6
 RLYCy9jJxlbca8COUMBnKXRLyawEsLH+Y/uHEwQNZagf4Oro79PwjwUAvbEBcm+cxBL8vL6cVOb
 oSLYfqC/2sRD1/p7qtUTzS+jnZqFKRwDvr2eTlLDr3OuQ6mzp/yJ3LNzfqN8g3OxErX4
X-Received: by 2002:a05:6a00:3d0a:b0:8b4:b88a:c2d5 with SMTP id
 d2e1a72fcca58-8c87b8da815mr37636913b3a.13.1796075540468; 
 Mon, 30 Nov 2026 13:52:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v2 22/38] net/ixgbe: disable unreachable code check
Date: Mon, 30 Nov 2026 13:49:28 -0800
Message-ID: <20261130215203.886245-23-stephen@networkplumber.org>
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
 drivers/net/intel/ixgbe/meson.build | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/intel/ixgbe/meson.build b/drivers/net/intel/ixgbe/meson.build
index 7e26700835..a3d6979b2b 100644
--- a/drivers/net/intel/ixgbe/meson.build
+++ b/drivers/net/intel/ixgbe/meson.build
@@ -20,6 +20,9 @@ base_sources = files(
         'base/ixgbe_x550.c',
 )
 
+# base code has unreachable code
+base_cflags += no_unreachable_cflag
+
 sources += files(
         'ixgbe_82599_bypass.c',
         'ixgbe_bypass.c',
-- 
2.53.0

