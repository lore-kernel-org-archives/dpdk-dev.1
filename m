Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13454606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PHfXHr4O
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DBB0640C35;
	Mon, 30 Nov 2026 01:28:18 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 77E364003C
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:15 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cde1479f76fso5164387a12.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998494;
 x=1796603294; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U8nkXEfTTKhhm1fDkld/7iGEY9VNQW/tfYWgEVT4o8g=;
 b=PHfXHr4OSbLt7Ija5LdE65UjN4grZas05aEZ7Vpy7r/juUXmw8+5vuqM1FgMejVFuy
 bfSfV4T5pkMhp0Rc0eKP9ff0583wOhF6hKkDK1HZC//1fyQElFRCO3NEoOLIxIhx8nID
 XK5nZsei8kVYzgP0PNhbvShrdXcvTTsKmU/lawBuS7+WEYF6JYS6pp1UMiDNfOQo2e0S
 RqudbiRS3KKm2lfDd7FN9hD2bqTLLPEFIGvzVbFb2yQmF55rsSesT2sQ4HI+N3ueMUI9
 nrafTdXTK+QdVfrr3j8Jty5zZF6CZ4K8PEGAgewM7KNnv4bNr0NjlLbSomiFupoQez7N
 5pDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998494; x=1796603294;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U8nkXEfTTKhhm1fDkld/7iGEY9VNQW/tfYWgEVT4o8g=;
 b=DT0QcgZfvGs8Ha9p9+CmXmAHyqnm/ruueuBLGM8LElXLNJOHNVC/9iBgBQmyR6bSV1
 AC0bU/3lpiXdpOqbWAIuILnexWbH/NOfWZG1UykbkR//tz+pDdoaGot4DVGfBeKawRHp
 cYR+rEM9z5XOKSX7PzAUUEJ57iNyG46uORxv8bke4IbJDeetVDoLbnOb5SMAj+KicnWj
 EHhhBLNy+I7G2np3XHyVdnA78qGd/QsTo3V/qHT2Jdp2LvrbSCbcGjgk7suXndf0tcmA
 LZNsF96T6gv1pvnzhAEAvjtyaNqOPV3xNZXydzRRS1opXx53Op4QInVz/UltmFDQqDj2
 Empw==
X-Gm-Message-State: APuU4Z+pPc7i3MSmIXQJaqkbY/+T8Bvnj+/thFQvfknBBsaD+MTo6COQ
 hPlBdplyJanM4Wei0F42tjf9Svb/Wddf3aIMGLQrgWom3DqqGrR215PHk3cc3v4I3Jf20qzgvzi
 KMmDo9Hw=
X-Gm-Gg: AZFdTZcqt4jG312IvXQdwnw7npYK7drW+X8ALiG91TZ9cAziPqCpZ75rIow6MTC0wIj
 J1kQjrLfmrcKwAq4lxI5ZUy+rKEtiRg37MoyvHn0K19HdPk7VfnVkMk7S+qReB9s1sZGBZaUurR
 AKOVX6J5wySTDgUjJS1RXaRAglopCrRQcuV141ITh8oO2i8jVBdzgnsrA3/3SAyeAoHFl6Oyxnx
 8kJn68Oh4LNF2SE5vfMSjp1rN5MWBLe4608YyDsicrgC6/vNL9S1ebGYRHdZAft+9wkyH4vgZ0l
 o4Ev4ZEUlToS3DIImc6ZQ3wQHwTmxDy9/+pGGEt0l1bvl9c9FkmZGG6SZ2rgPdc5afsYWhilF/o
 7d58o+svBpSScwELj+ZeyAknfXz41rTLmtgxmtn5O9w8IPfkLRQZMgR+5dXe5uz4ySTRWU8n7Z1
 C3W+lidZ7ES1sk/yaUVXi4zmy+yepYFwXflAcI3tLNL7bsPI2BK+kuti6tY5AbeHMeji6QF7fan
 BAQEwmJ8kh5wL8W3Lf2A9LOxVHCyo1L8iQT9QTfJ0qXeSUZyr99DCBJ2BEKwRPzuHprtaOg9l75
 nd3m7/NMLDlx3nP+QkT3J32pRhMJQ7sLFdRy3HgpnIKh8Rres0+JUPHtRc05A1JnjQcgww==
X-Received: by 2002:a17:90b:3d4d:b0:3ab:36c4:b502 with SMTP id
 98e67ed59e1d1-3b41c90329emr32070377a91.30.1795998493838; 
 Sun, 29 Nov 2026 16:28:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH 17/37] config: add per-directory option for -Wunreachable-code
Date: Sun, 29 Nov 2026 16:27:02 -0800
Message-ID: <20261130002752.2342213-18-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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

Unreachable code is usually a symptom of a real bug: a misplaced
return, an inverted condition, or a loop that can never iterate.
DPDK does not build with -Wunreachable-code anywhere, so none of
these get caught.

Add a no_unreachable_cflag variable, following the no_shadow_cflag
pattern, so that the few drivers with unreachable code in imported
base code can be excluded when the check is enabled.

Only clang implements this warning. GCC accepts -Wunreachable-code
but documents it as doing nothing, so finding these bugs requires a
clang build.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 config/meson.build | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/config/meson.build b/config/meson.build
index bfac1cd93d..9f501589b7 100644
--- a/config/meson.build
+++ b/config/meson.build
@@ -372,6 +372,11 @@ if cc.has_argument('-Wno-shadow')
     no_shadow_cflag = '-Wno-shadow'
 endif
 
+no_unreachable_cflag = []
+if cc.has_argument('-Wunreachable-code')
+    no_unreachable_cflag = '-Wno-unreachable-code'
+endif
+
 # per-driver option to disable -Wcomma if supported by the compiler
 no_comma_cflag = []
 if cc.has_argument('-Wno-comma')
-- 
2.53.0

