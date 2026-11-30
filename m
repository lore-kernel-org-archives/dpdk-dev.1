Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC34606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KraFQ72H
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 44A1640E24;
	Mon, 30 Nov 2026 01:28:30 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 3D4AA40DDA
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:23 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso4222989a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998502;
 x=1796603302; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xsNwWdwvD4Uj9LB17fDKa5EE0nsC4tVS05z3FGlkx6o=;
 b=KraFQ72HtD9WY08HVx2uELNpeceY9svKIkuF9fgOapS7BcL/gfK2y9XN2Gqv4GmML1
 I+s13yN+5emhntnquAVaKMVIxbnEBml66ZiBjjRiONQQUYNSaK8oFtVIcA7RbK3n1egY
 UGKcA4QwpkdhRaFsj3+UzbEqXQCtAPAnEfxkV/Mde//raLs21oNkwYyG8r3s1usIOtbt
 9dwZJ2vs7gRerXEsHar5pYtEr2BecvMiOyItf+uC+vVnFPamJVRm/ZWBeMRpO83HRU6L
 KcrWgINury/+3jWaC/kWa6D7w/mlwsn9lRbzQEc9EY+BErC3yWIHFtG3LihYLgdaUPLr
 GK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998502; x=1796603302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xsNwWdwvD4Uj9LB17fDKa5EE0nsC4tVS05z3FGlkx6o=;
 b=YKNYGOQwKteOcds+hMqNh23nLmjSsPGo7otUmA+A5PmNM6prR5zbry/YriDGOCP2Wt
 eRzhxYbtT0/SihitQ/rKAxcP/E6IEV5ijHhbOtY0I5E2aHtEY/klhakrxmT9ooWUUQSL
 3Q8r8WEOpMLzNSz3Q9RFccaEjIi2E+Z6jVdfhbMkYy5yFOUx8fMUQcM2BaqtH86p5/dz
 i0mngqjrzyshvYtKm2aMHPmoTgcJ6O6VWjcWrGWVS0lxaOEHZzFOmDFzXER/7QOzemyR
 ei7emmbXsTy9JixtJdqtgqCK41RBQRzQ20djBrbrsMaJQT3IJuxXIm1D9G6hCE0b+Vdt
 Oy+g==
X-Gm-Message-State: APuU4Z+VkdABbalp2cqy50uqbl51vgamYvBVEVAkTEqk7prfC8cJR5yq
 0KohsIZSrMkTNzAJe91FMwM1NRFoxaKh+fjb3riPmuqUzzXJW5gCBogHM3QwW/HVrIZ9FmNVgU/
 i0ZZ6a4I=
X-Gm-Gg: AZFdTZen0S+H9TQTyCXzEd4ijjX1nWb9XMmzMuHXYpCX+Z5D/Dr16thiHuEiEy5S9vJ
 1cOvxg0wpFxNxYfUnJDQApnuHav7+dDNfxFPsD9Ze/8RzCq3gFGcWPoS4FmX/Wc5zqjqIkeBh4X
 3kHXPzZlgDQL5RJt1vNxZD/AaQdhy08Zc8oCslk2r3y2Cv3uPhSW2WZ9zwqxaIx1PQ8Kl/vualC
 KXIqpvttDOyCic86/H94ZgNAFREb5eiC2O6f+QKPR5I2nmsx/JkoJJU1yyVzwQmvtvS4k+rUPo7
 jNGFMtSZ+bqPMBDUjgmHwgqhYeIC0ZtBXJoo1RfintCOnsvOkQBQ0Oivb/4ry0PM7lti3UybMzK
 zKBTiax0F3eoueT+yfeSgo+hsuhXBNu9nenxDdfBA9w46+Zhn2B2emK/x5rwRJkOFBwYOkKlY2l
 PjX/aELO0pSwXHBw8h/+AKNfrqjkHmCiiqrrIb3QfCRIVKvqEVMmpRUmDFQdjFD4m9HvbS5Hvsl
 qMAxShp5H4P9x6VCCgh+sVhMHA6bbO3ev44tZBMlISD7DbvpdpQlmkHkQ97rjuQcY/vtQgYR9Gg
 XzjdnxryVs8cOg83YoXCxUAwFf6o2n3AMOlI2f6oDofLkRkHZC4YsdHDopzduPjpBvg9
X-Received: by 2002:a17:90a:d607:b0:3ac:9e5e:d195 with SMTP id
 98e67ed59e1d1-3b41c9759a5mr30030225a91.61.1795998501645; 
 Sun, 29 Nov 2026 16:28:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 26/37] net/e1000: disable unreachable code check for base code
Date: Sun, 29 Nov 2026 16:27:11 -0800
Message-ID: <20261130002752.2342213-27-stephen@networkplumber.org>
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

There is unreachable code in the base/ files imported from the
vendor. Disable the check for the base code only, using
base_cflags, so the driver's own sources are still checked.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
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

