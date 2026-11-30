Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAEC606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pwCW/Ut5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1F0D740B9C;
	Mon, 30 Nov 2026 22:52:31 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 3F5A940671
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:19 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso5778247b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075538;
 x=1796680338; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U8nkXEfTTKhhm1fDkld/7iGEY9VNQW/tfYWgEVT4o8g=;
 b=pwCW/Ut56WQhq8mZPyI7H4UoNmVD/2aMJ29r9s7tKPY6qCN+i2QNTLt7ta++lk+LIW
 2cI/ujEsC6JXyN8r1pEPEC35wCx1tGNSarTiN1RPj4aZAAS04WmKU/UO0HprOSx9FTCH
 cTgShjrcwImbx/TNkOIAncOhx9l9DcxEz76UYVH9S2pvPjWBhgxvyy+Uthlc6vnPnoNB
 sSoudX3QhVdWcQj7pa/Pc2e4WU3M62zZkwcmOW3HdWo2yVk/D8zLu8dFQFfdH27d/xns
 42KYNiF4AGJZ3uVpHvT1yqdQ40JNUYyvyKDLRPITBgIa8DklQcWCfdiWnnsn8J8Rrr9k
 8miw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075538; x=1796680338;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U8nkXEfTTKhhm1fDkld/7iGEY9VNQW/tfYWgEVT4o8g=;
 b=RBUOmqSqlLm/laYBZp4M8hkgtW67sWaRDYm8VQomZOJ1R1t01hD/AKjB0LstXi8fw0
 2rI5tb1GrlHy8W8NkFDKPz8naHkJfKGl7otd0IQfbziafZC4bYvoOcJWy+veUbrssDcJ
 r8fpQfjELFxT+CkYfyna4prNMA8JwFT3TltpTvhDLXKP9SAYgJEzYY3TOoyx2wh38N0i
 O1fPX4Gd6tD2R17jEyZuHYkpamL4iMkKY24zOAebMaM6MtOUEgvXErrY4szKsa4z4TP3
 z486Vpb6ncl9a40ezt58zldNeZ/aVDFnQOzrYd2ePW9QmyBzQo8QyGIOJJDanefjZLDv
 tE9Q==
X-Gm-Message-State: APuU4Z8SyQZ15zABjlImET/18Y2+qT6qk1eZO91y5gNx2RzA86YoylyW
 CExLyX6vp4CV9YyF1u/vVGuPH7cdZ29RU3wRGW2Z/PsMCCUeBfIgeZnWBUkl/mWLre1OvvgGBnD
 zGz6IbEc=
X-Gm-Gg: AZFdTZeZQDupzPUgaRNfezv6s5Z2Qk4fvtIW40XMVAqQjqPRdjzzm+AN9Re3vOYHs92
 uiqczcXjkTuW947n8F680zc2CKxRJ0kvXBi5e+EpNjuY1SAdP6gfz/pGsR+SgbiAVFhl5imTtuJ
 UTYWLY1inedr/TAG7rqsvS9Cp8LWKeXUSgCxIkW1N4t7GuMZiuJAr5riKSEl1b//TdhDPq7yJoB
 65kiUrhSYL7avJ0WYnAhIyNdzWYL8P8igOyNVDoBeBUFpeaN+Tnw4pHVgGP2wM4HUvTzpIB+IVW
 rBa5asTPWSnwSaJSM5lyBVQ/NGdkoDokQuwui5Sf2p+2R20XPJCbeOeRk3gbULwXUJ6JFMSwbae
 G7ApM13ismuYIeZlK14DuW0TAWU3zVJdY0e1fhdwhEHHbvHSpCCtceHhX+DM1HzfYDW+1bpTqna
 9c932mAXX9uOzdh0GwGSqQN5RfEP3u0NTND8lVE2r7j7m/8mVidEQNISn1dUEwaYS7sV89KTHJl
 PkXDLbOpknuAWj+xYXb+cgHUP/GMc5JaWVqFD90k1CtEjKIVc2Zl1l7YadVvV6DXp4gpZ1eLSG7
 QIQ4zGlpmBOGWJKpGuRahIk2KcO5RQ5WXe1/jkUh3HJJvevnn+7CvUL8neI2UMc2Oea/
X-Received: by 2002:a05:6a00:b704:b0:89e:a2cc:8263 with SMTP id
 d2e1a72fcca58-8c8792c35c4mr34973109b3a.5.1796075537698; 
 Mon, 30 Nov 2026 13:52:17 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:17 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 18/38] config: add per-directory option for
 -Wunreachable-code
Date: Mon, 30 Nov 2026 13:49:24 -0800
Message-ID: <20261130215203.886245-19-stephen@networkplumber.org>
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

