Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379E2606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QiNIlruj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E91F640E54;
	Mon, 30 Nov 2026 01:28:42 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id D128A40E32
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:34 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdb628232d2so5384993a12.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998513;
 x=1796603313; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CFQozCmlfL/UdA5eLKxcH5xuNr/UpIfD+LkaLOI6oeI=;
 b=QiNIlrujbIpc0ljN1xwEu3vVrZ2IfrGboNQih8jfqacu4kww902FRPF4sWVprL7jiV
 HIgn52k9x2bNG+uEQ1I0F/acpMAgL/bXe6sRQlCRsKWOHpExL+KhOR1KTUmoUig4l7yd
 jJENvl4DawcqWn67YRtFg4xZZsrZcH2n0zlX9AO4bzbni7zwrS4IOLWPaVyUgsVrR2kO
 qScNHs3al7qWie8tE9zA5NTeWUHTEo6Iz78TJacEy8NPpfL8GL3QXb+1NFsI0h8sVue/
 fGQJ/g7kkyEy8hrlpFHaBnYoKZdP05iTRvT1WV0FR2yDQMc/+al1Q3zNzHD4rMmkpdkK
 sj6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998513; x=1796603313;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CFQozCmlfL/UdA5eLKxcH5xuNr/UpIfD+LkaLOI6oeI=;
 b=jBAbrYllUA5WuIk20yEMxfxdSs14ifdyba1oRb/yUrQUBzclGbKuoBgiYlInlYxEhq
 TNz5hM8RT67sB+wubsEAbFDCt3FfVgXvFIIkn2vRubqQpPK+ybfkkfJwgrnyjG9meDJS
 jkDtb9lOKQ8q/lQFqA4q1ab2EcGFSCAPFs7LHR2USas/tQudiNGDG3BRSZEsoKhOCzRo
 szS5PoKZoWO87PSScaz3kqC6fguTY7lS1ulrUKdrtGR8eUHDKuTJ8KmD9FOMiOIbud3I
 3h2eWlafZE6mreJKg7jcLC6E6jnpmaC0vAC9CSrZB8tg3ZE2yLsiRhpAgCwH2BW6EESG
 thXQ==
X-Gm-Message-State: APuU4Z98/BusLPc3YOswtqHlnbfkA6kDhUz7eBQqo66RMLVnhTkosJbm
 pF2mNbwHRTfU0GxP5eL/t5VUfn2UJYZlsRaPw20q2s75LbPTwvukuDxqXwQrWEzQr8tY7fOkVC0
 NuwMqljU=
X-Gm-Gg: AZFdTZd/xB/eiRtLhCft0w6PxUc6GOWKF+fZrogvKDRI+oan4M+c2njFF+Z65fqvhx0
 E51YRPKC/cBLptPPLgizUuEoAr0yIsGki1ZsMIuXR27xzrkSVTdwNZ5uf7Z8VVqXGOQnba+D0lu
 BbTJI8jYhfpU+mnwrnc59dO2Nf0d7hb+GJLqK+sUls392H5RaYonmqyG5MYo4afw5qPgcucde3e
 i7tU/hW9Y6N9YgwY3s/4Gl/XOvSOJUHJgpmrl/cnWv2ttU0A6j59IQ1jUQ4BxbWxJXd6V0rmDY4
 v/voJzc1zJgPaGyBBg+STcZWzT1dv3DLB99J7UQdnb97j8kRYSO8LEQ+qRpG5ikwv0Gh6f6fulR
 ZWG3cCdLeISGLxLCI0Qc1KDCTi/dgNdial6aNcqdvbKd8ZwSb92uW9wivrmWsI+EvFRqc1Ql6Tn
 nPoZ+AquR492EonurjLUMrhnrypxiVDk5JpszGoZeijsSttXn24BX3nBwkcPe7GX6ajpAk5tNHG
 mZlQ6z3gYp0n17QO1YuK1B/TZUhaaNpr+tmy5kkQflVbbIlZ8s0wbO41KtHBfeUAf5+t6+w7Ydi
 PSllzSiuNMNRqekTIEKWm5KaDKfs2l2wC1/eoJeIYjfxqQ2e4BbfGnjfNxA4KI/cbGhK
X-Received: by 2002:a17:90b:3d4d:b0:3b4:402:b3f5 with SMTP id
 98e67ed59e1d1-3b41c8fe48amr34348250a91.22.1795998512877; 
 Sun, 29 Nov 2026 16:28:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:32 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH 37/37] config: enable unreachable code detection
Date: Sun, 29 Nov 2026 16:27:22 -0800
Message-ID: <20261130002752.2342213-38-stephen@networkplumber.org>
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

