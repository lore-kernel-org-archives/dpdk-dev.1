Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBD4606A32D
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VRRtzYc4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2DB9A40E5A;
	Mon, 30 Nov 2026 22:52:51 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id AAE9940B99
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:31 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so6527039b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075550;
 x=1796680350; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CFQozCmlfL/UdA5eLKxcH5xuNr/UpIfD+LkaLOI6oeI=;
 b=VRRtzYc44RbJ/0/SAEcC92QUFloUyUqTfxblcogXiP4AMw2Cnr4kijMuSpJ37qhIG3
 n3Zuncb5/mHBIs0Bfc/7w4pBESjMidtNxda68cWeBwKncWz90duWL0L793TbPC/VPMg+
 ANPpO3fo6s+7ztMoy3WZ6qZufLuy9ioU3ao0V1+yL/GkcXXjtCKmagCz+A/g+v3qzlrd
 VNV8hAZOciT2oPFU+26s7FJ5CfbnkUaphzQ77qJiku3r3IWoj8HlCSNTBxIZ176RDgg4
 gB+57q5MGxgBXpuO3VslnuvepuVYvSv1Ja+XO9Pfw7CqtVuTZ95fT5gjRrQfuskyjdSx
 PA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075550; x=1796680350;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CFQozCmlfL/UdA5eLKxcH5xuNr/UpIfD+LkaLOI6oeI=;
 b=LPwoLJpx5eGLVXwrhuXXiHjW/RMxvS4HFdrrR3fNU/tkik2UE12MuicuHyQxes6E4O
 caGaPdX77DGBX2rA8vpD16xOvdCV7GuAH+mosiKBq445SD/4KFSW4SIoPK2hhgTpUpYN
 E51A0CGvJdyH2Ago23cWT9BY22bNAoxvXbcc/IUM27GAoOMi8HDFnrxhvItmLHDgBUkI
 7ZRUOuyj5Uj1Leryfccm+H2yRfoy8l945GmojbhxPwtSahkVs8UVtseiMm8nOYXtBfys
 Evv+XTX1xCdqaYbQxeTGfiHXP/ElQ3ujb13vvQpHq+I/ITM15XAT6JvtOJYqxtk4/gbk
 FaCw==
X-Gm-Message-State: APuU4Z/tjz1Nbpd/dg918odbndveOCnXUs/jf6IKzYH4CVSdyu5bo0Em
 yK8PfSWzrOcFkNtVqUhFpq6TJRHtTiNWbVRDzR4m0cujh/5jM7bsEnairZZNBMGpNaeheT3rUsv
 daugmF/U=
X-Gm-Gg: AZFdTZfZ2MqwLWlblimbMyg2sqb0Qxpp/doIf1bOoQ7x5hLasTFMogza9S7LCb/Nd+Y
 W+iRrd/J5r2kanZMavQLn26tVGCM7DL8cnaS+Y/4WZYNib1DwAbMTk39IX7WKOpy+uCIOgAnnfG
 d7CEhviKDP71LxB/6REzJKQjOsDoc6fmn9sIoUiVpzLM+8/ucKyr8Icw6Uuwxt5F50wHo3hiSgQ
 3VuLII6N7+cVZTBZk26eLAaCPxa7kdI9yNtPGWC+yS1/udSVFoICNQRkuPbFio9v9NyfKAjaLkf
 jLPx8aDdWo8FjtyLEM2O37xlLocD8wuv9mF/A2N1rzQSONxYqUOGxpGNr9EJ/L6WZE4SD1ZS66V
 9MM7bk7ZEEHdM4aUeodEOdboik/XaHUXoHhdDGAxnfOm22NDX3GevfdOZJ6lGVf2BL1H1lIBdZn
 2+YjRs+3LA7gzif40E/VpJG0mOu/a0iezOy2bJhF5ITN/L03NfSUMU2mpT++9ONC9joSmdxh8rp
 +1iPFfAEgiBPX60JYVgRVoLwsndJnjaKavrBRDkTBMMndm7TCztswV13KI9xepxEcnhQA84BKx4
 0yKdFRlfiNwSRrH6ILI3vecnCjjZ8AODe5b9bYg5RelC8YkP4Q0NPKEPzlYCIaHsvdOimw==
X-Received: by 2002:a05:6a00:2e1e:b0:8b9:227b:c0a with SMTP id
 d2e1a72fcca58-8c7db1ecac6mr24970243b3a.5.1796075550126; 
 Mon, 30 Nov 2026 13:52:30 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 38/38] config: enable unreachable code detection
Date: Mon, 30 Nov 2026 13:49:44 -0800
Message-ID: <20261130215203.886245-39-stephen@networkplumber.org>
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

All the unreachable code reported by clang has been fixed, or
excluded in the drivers where it is in imported base code, so turn
the check on for the whole tree.

Use -Wunreachable-code-aggressive, which adds
-Wunreachable-code-break and -Wunreachable-code-return to the plain
check. Those two find the dead break after a return and the return
after a switch where every case returns.

Note that only clang implements these warnings. GCC rejects
-Wunreachable-code-aggressive and documents -Wunreachable-code as
doing nothing.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 config/meson.build | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/config/meson.build b/config/meson.build
index 9f501589b7..14c50b501f 100644
--- a/config/meson.build
+++ b/config/meson.build
@@ -338,6 +338,7 @@ global_cflags = [
         '-Wsign-compare',
         '-Wstrict-prototypes',
         '-Wundef',
+        '-Wunreachable-code-aggressive',
         '-Wwrite-strings',
 
         # globally disabled warnings
@@ -372,8 +373,11 @@ if cc.has_argument('-Wno-shadow')
     no_shadow_cflag = '-Wno-shadow'
 endif
 
+# test the positive flag, GCC accepts any unknown -Wno-* option
 no_unreachable_cflag = []
-if cc.has_argument('-Wunreachable-code')
+if cc.has_argument('-Wunreachable-code-aggressive')
+    no_unreachable_cflag = '-Wno-unreachable-code-aggressive'
+elif cc.has_argument('-Wunreachable-code')
     no_unreachable_cflag = '-Wno-unreachable-code'
 endif
 
-- 
2.53.0

