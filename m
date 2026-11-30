Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E678606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oWN+ZuOQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 76B6140E01;
	Mon, 30 Nov 2026 01:28:32 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 3281B40DFB
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:25 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so6338190a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998503;
 x=1796603303; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1GwQRRVyUiXxtnComu0xxkVGnADqQh/TRfzy/jwf08k=;
 b=oWN+ZuOQNEYmplOzIclwg+4wkWpiRbB3FsdKYTTmcLPGDqplY7sV98YzsAXU328KY/
 g67o0BLi058HvaTE//2/3exEZMbI+kctDZO5DqVTrIwEIb5xej4m0DjwS3dbxODslhLl
 ttwge7YZ9nOZ1uZ3MLHcGzd/hPH0yW1lmn5rN9xRH7WzzuyYK6G6LbpLow/osPjFg2rW
 /9s20in9Yim66D5a0AExoPkES3DOOIzeqnYBaD17daPg8sRCOzg8GvmD0Sm1VrmenPSW
 6u92Ib1kvjI2xt5HAqjfWZVksgV5yoyYggmwLG76qA8csBVAbxmI1a4kZ7v2dxLRVoL9
 Iuvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998503; x=1796603303;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1GwQRRVyUiXxtnComu0xxkVGnADqQh/TRfzy/jwf08k=;
 b=p9SIfZjMAgOUlfbG2/3w+VAnoUboyq/8LDskTVCnN1y10UMUGRP5L9nezb0dr8RKaE
 GBYN6tTHgVuyNzQUVCnOmafN2bicDkXvCWU1TunUe2AJTWzfk81DQqeYwaUnDu11G/EY
 jwzSsKB5xMc1KlXQtehbIiGVh9y6oj95rrmgEpvMmIlgFiJsJ/503Hh1aZquZLKU1x3l
 T66CwqJKw+zrXtep6VaTrSfe95ae8aSlh3TcBZIi1crPAZDFJPAbxcSCuIq+iaEuC+wO
 pQB2pMQPmvZa/kixiUYDX+KEuJJgNAo0U/E5iZxfLS129s1pwCe/4UYamlV5pTmNZwvw
 4row==
X-Gm-Message-State: APuU4Z8gT6vrsyReiM9cUw9T23SHzMRLbX4S0pw4TXOf8Mrx73lyvbCl
 l37gTPYCa/GRpn4wV7sa5L1iwjA6IaFCkgU8eJel4/WLU2skH1jVUrvTiK91Zz5uW+F1ab36G5j
 xEvLrtc8=
X-Gm-Gg: AZFdTZea4kbhzZBVKR456ymemiCP2nQ3Ox0Jfu1cH26t1LaZIFoxANclSHfT5pai5cM
 yHpXcGX4vZNUW9VSQzK9k1/qMv9cQxzlpYGbQCbx7UykyUSWYtYYuNr4d/tGIvtziA6cOMfL/Dd
 OdYbLUWhO5mvMLSbsdmPOh+G0KxWE2l3/etcphYLM3vaZV3LHLvCnpmBVC8Jls7kWxUsnul/tdq
 gubF0VY6SnkWjtK0cCYvLxeyzszNxbvQlMrpQ0z3/NjbJ4K/6nXfNqr95PrvCdK34/MzJn0zMse
 ktcmqDc6/nUdV4XjnmDpstUCe195Ev//fB0vVUljVTd6V6z+x8yBddDoKxLT8YaaB0j9QiPwtw+
 UXtLxI4zOS2OTrrDZ2sW1qGsM52KvFgpGnB5IkX3mvYklaP7OOYsIpoQrDLIL9S1ARRvP0DkO8w
 i156gnLqj2Ciw1RI3z2xeyAlUgqbYyvWWkrFyLFSGvAUVhZD/C2eVXsdBV+ogh/yTF1unh7Xm63
 h42gS4hTxM1VeMNHcNZ8MWXEexlWje17au2Hf3X3K0a58mWO5t9xqllDa8ULByFFUJcuD6ovlpA
 RW6fDeYOctAz3ABa2t1ybfu8tv74xVWvi7mAPHyTH0lP8TRMBrfEQLBoCF5Y3YVr4txC
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id
 98e67ed59e1d1-3b41c7e0d55mr28579042a91.6.1795998503624; 
 Sun, 29 Nov 2026 16:28:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Rosen Xu <rosen.xu@altera.com>
Subject: [PATCH 28/37] raw/ifpga: disable unreachable code check for base code
Date: Sun, 29 Nov 2026 16:27:13 -0800
Message-ID: <20261130002752.2342213-29-stephen@networkplumber.org>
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
vendor. Add the flag next to the -Wno-comma already disabled for
that code, so the driver's own sources are still checked.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/raw/ifpga/base/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/raw/ifpga/base/meson.build b/drivers/raw/ifpga/base/meson.build
index 225bde052b..ad344674a1 100644
--- a/drivers/raw/ifpga/base/meson.build
+++ b/drivers/raw/ifpga/base/meson.build
@@ -25,3 +25,4 @@ base_sources = files(
         'opae_eth_group.c',
 )
 base_cflags += no_comma_cflag
+base_cflags += no_unreachable_cflag
-- 
2.53.0

