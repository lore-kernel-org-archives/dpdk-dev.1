Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC72606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q/wGOd9X
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 12E9240DF5;
	Mon, 30 Nov 2026 01:28:25 +0100 (CET)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by mails.dpdk.org (Postfix) with ESMTPS id A4BB240B98
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:19 +0100 (CET)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso441292a91.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998498;
 x=1796603298; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WpjCrRuYI53hpmIGtwJkBhlJGXIRcURcQfp55AHTvBs=;
 b=Q/wGOd9XgiZH7LdJuYm2KqPBxOxtT0OdeZX37deFQpmMrAW1Wcvg+iiI7Rr3X8Z01J
 9Zn2RXu7VFUnCVbIJe9fEwNO2s3RjwvCP0n7ta2sbHiuUgBzUxkhZhXIJB6kQ/OeBD8b
 LtSCJbgeRTlL6fJpZ/826LdLz4llmTmiY9wLA7H5jk9/2Urj2TuxENiSki+RPKOfhySl
 n6nPeQRDkO6S4hM+qEvfXAPybn9ox3aTVgtw1MCMQ+iO5qthbLkg+2SAT9Lry2XIqgbA
 VXcLIzp2VIYjjM1KUE7pzcCKH1TGZ5tVTpSqAM2hte1blhYW8B05mDSuTBXGYuM0TjDc
 pRCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998498; x=1796603298;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WpjCrRuYI53hpmIGtwJkBhlJGXIRcURcQfp55AHTvBs=;
 b=BSlL/aRmUZSNFuJwXh1n/1RibLm7mSl2okzP9dC8q8WO7qGMHtBJsf+ks02gfuP2Ck
 y/H7ZDjm+Giit6LURWkly6iQZ8shhzND05jfqxHtHylVOj+nrDJHS68F29bjaWa2gJ98
 EYBl90QJlaAOM3aNoR2s1tvJkjnGinfCGiIX8Yr4gIfqzugVnCMSWzBwIIagpx4vyfun
 0ROOkCm5QrBJwjeJcnXM79nhFYzagz8qkPTdeeiJDV4eB/u4Xi7qZstcPDx2AXZOhKpu
 ZKrW5W/IEkgQ/wLoVmkJaynWwabrnLwlfy3u+BLxKReJMERnvnNuvbt3E43uiUORdzWM
 cVYQ==
X-Gm-Message-State: APuU4Z/HOBVX3ulJjQAl1JO9AKtzDUPt3qajzpenxH37yqFV2w3OkI+D
 rRx0cC1rDAFXrHrvEcSmarBoIE9QskEv+2SgDd0M7SoBnZy3Qynr4duR8oFfUexiPO7w38zrj8i
 DSarLMnQ=
X-Gm-Gg: AZFdTZf+nrj/0dhaluhe20CRbTdb1k0rFAgaGbimZFytFQzru1TXbHaEX4artuhT4/H
 xk64BYh4eaoIsfi33zU0ntkGydZxb20QzwSAmcCWCP8QR7iZc4EwmuXXHxhOqDk6Tq/ru9Riy0T
 87m0xBHFVogjEVqxprqYqISVX12KXmIVJJ1WQUIVYcgl0SRxSUUeQux+byDZO+AY9kBq2iyMpbI
 7dpdjFcgVa0Iq12KbxM4sNkcmZG5MW1oJtkkA2HqVvS+NiNd7IFsJQttSXbqvCP1G0XNY++8JBf
 S52Fd9rx/n6T1s0B01lHyDrWZX0l7P1ZTEuwrMcQFdkHK1u16sz0MDE+6JhX3Gs4nin5YmXBkyN
 WGRFMWZZsWzJR9Kg65zATpNFGxttzetieCIW9h+qLygvjpSqfQquMosjBqc2gpVfloDDwBZtE1Z
 E6ulQ6wsWfegFITXdijVHik29HXy4hATNobjwjE0x/9cJ9ywXyJ4jm8HkEFkxaP4WX7jr3kEzp/
 UkBzkjmzzItmX1yTWTmJKAnaMfN/Rn2BrzF7sHN2FN2Fp52BTYyqEakQ4n4HxlXxZX7ikVl0sTC
 6CwsAb9RrLF4+dqRnln818veiqsPdyfVwCvwWS/iaitNkY6K9P4lonzcNGbuePA4nz67
X-Received: by 2002:a17:90b:3a4f:b0:3ab:5758:3757 with SMTP id
 98e67ed59e1d1-3b41c98bec2mr31972886a91.61.1795998498076; 
 Sun, 29 Nov 2026 16:28:18 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:17 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Subject: [PATCH 22/37] net/ngbe: disable unreachable code check
Date: Sun, 29 Nov 2026 16:27:07 -0800
Message-ID: <20261130002752.2342213-23-stephen@networkplumber.org>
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
 drivers/net/ngbe/base/meson.build | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ngbe/base/meson.build b/drivers/net/ngbe/base/meson.build
index 6932f648af..83844049b8 100644
--- a/drivers/net/ngbe/base/meson.build
+++ b/drivers/net/ngbe/base/meson.build
@@ -14,3 +14,6 @@ base_sources = files(
 )
 
 cflags += no_wvla_cflag
+
+# base code has unreachable code
+base_cflags += no_unreachable_cflag
-- 
2.53.0

