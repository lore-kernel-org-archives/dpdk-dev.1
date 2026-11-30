Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BFF606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iCjMtqGo
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 623ED40E09;
	Mon, 30 Nov 2026 22:52:38 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 9EF80406FF
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:22 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so5211940b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075541;
 x=1796680341; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WpjCrRuYI53hpmIGtwJkBhlJGXIRcURcQfp55AHTvBs=;
 b=iCjMtqGo5aSP3tQkhcGAw7NTsEf9P0OrX+eDLgsqkXrQYISYfkQA2e9o/Jkzd11xmy
 vQlZ3GfpmbgYBT2nbYijjLsle3LnNHmAHqJGxtcWIWnX+tzhpLAfaXnHMTjKSdUbj+Zw
 8DgWTDQK68hc/mMOEe3NmnEhQtku7NWEzIEjd9umbnGGZoRdzAktvBOv2dg25ea/JJ3Z
 hu4JsV4C1A22D4hfiguixE22DelLcoGqGeQUK1tG4aJEmkAwRzPKsoT23xmOfSwNeo8U
 Ewv8Pay4GEaOsiGmy+ylBbGkL6JFoIFjIiZB2fX+Ti3cl8472ljvcQGwmV3610xF+Dfi
 ACLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075541; x=1796680341;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WpjCrRuYI53hpmIGtwJkBhlJGXIRcURcQfp55AHTvBs=;
 b=OU5agKjx27arm69riGIypjO092I/530stbk2crXT3efO7STreMSmhagqVIja597hDD
 or8t8csnCb8yrOMuPhFa0lf+DgwAllb5wwW+GzWeDtG+X0v1VF0AE200pqlrjqWBeX1L
 w+ZgLvNIWsm9nH6Yd9LcNGxJDXfvs/mvFTv6BuHbAxh52QJ/P+CCfNb5ffPIj8nb0qKa
 ffzy6LpaCm1dzv2ezmLdJLchyZjWgw/xQoxBbpS57XvuxMO3CT0UUo3LzvqMW3I/F7tK
 Ghmgk+dE/CqfN590HibPvXk+G8lCkuJuGOOSN7h0qmcbKajW+JpdkAPtZLTcVWHxbrAx
 rP+g==
X-Gm-Message-State: APuU4Z9LXJy8dAS2CN414Z6TPChHO+dZ0d/MMaat2dgwEfAafgk7tYjI
 Rw/CQZIPKmUgFfox19IB/jGq612XhkSaPXwV1ieM2UG48JMywlRajUooEHQKkN6/qk5RtosoFHD
 X36tBf1U=
X-Gm-Gg: AZFdTZdBFxiJYsKwIjAv9CRPffGgr+i3Ts37JJAlEATbeW39Wk+yJgv5ZG1Ofy1EBUX
 RxYheBxWrebbga47mlvIag5ey9o6hno4eFaTY01Lwfmqk2Lp6XwTuivr0reeU8IGlTr86Inggl2
 cD6KsvEYSJnVmnoLc0rdxt9YY3RgXPSZRJ6v9flZICv4cLZTt9PSBJZSBbH4KUbmbuUvq18XTH0
 GAObNialaWa7oXcoVeXXw6aIWXgTJG/sR2bRa8BIFTFHoT9ibhsknKrAc9fQoStc0hfZd3jp+pc
 fveUNrS1lE1UoZ98FgSnACVjk481q7WcCPV/3ZZ/HhWycjS1gLbvdwAwfVqRHYeT2Of1poAFHvF
 pRy5cYcsjwTItTLeoEpcfWuk7SdPzSv/aqI4OHR1LHLgIxY1+fiuOSqzoL2Uwd5gwB2cEpYo/Vu
 8Pb44tNblNsoBehclMYSPWHxTd//OHv1zmlNGjEWS8qPejlWngO8b+JPZONvE4Uao1gTha0o0sS
 0JI6SrP1sIR7gGVux8XI7bp5Ris4ZdFwZOryrpydi+77btJTK4sGfidiCsI8DaEcsAj+lkoH7E6
 XzdK0jrABPeUVcyHN/KDaUpyPwdaKHmdWJu/NbE5mrjD/6F4TtX1NQy7JyfNSuE15fBj
X-Received: by 2002:a05:6a00:1c87:b0:8c6:71c1:e66d with SMTP id
 d2e1a72fcca58-8c87c38b626mr33450096b3a.30.1796075541064; 
 Mon, 30 Nov 2026 13:52:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 23/38] net/ngbe: disable unreachable code check
Date: Mon, 30 Nov 2026 13:49:29 -0800
Message-ID: <20261130215203.886245-24-stephen@networkplumber.org>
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

