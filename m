Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A04606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IvQmjmRs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6773740E19;
	Mon, 30 Nov 2026 01:28:28 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 41FEB40695
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:21 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cddac941ed1so4358908a12.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998500;
 x=1796603300; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h4m622UslyVc3RF+tpNkfXqEl4NneoAMOIym+nXVpOc=;
 b=IvQmjmRsYP09Y83LTBoOJkKnVgjtTZM8B7+l/AwxywvttU3xNF3VM5B32X9OyQP9tY
 exiiDn34edKi2wyHZ/CWrxm+hKb0FKPwJxjFiGAzxGLkCSOF4BkQrLPa3SxpFoccWiZp
 TlDAazJlcD68eaGnShAhmPWt45yO7C2IJ2RAwpAO6Hxf1Pyz+9gxqbAsE38g/E1sk0fV
 lxe4Su+8jdqHvmI4O76CDvF+uWYuR+FfnzwuRcMx1DcNDas+CpqybqHf0Y4B5U6YrpJi
 ZckyfwpXjYi8KrritTLBxNmWzz8QXWQ1AmjJnvqO6m7Xvp8y6EYp6Va65g8vRAVfGTsL
 GNoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998500; x=1796603300;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h4m622UslyVc3RF+tpNkfXqEl4NneoAMOIym+nXVpOc=;
 b=i8uJwruvgQYLcSrim8FNyCpwl+E0yiSHJ8mH3bC0RU9CqS4KplOtjTLLaPSro/hhF6
 tVPGC7v0JtUDgEv5vqd4lHqZ/6SZ41HfX7DYRjmN6QNP4suMD3S0vS3uargmGr+fMVW8
 T7Mj/xbv/BPJlXoRcgsz0AkW3dhjDO+G5kpzDDY7IrLCiRbhaPXIcbxLx3HgpibTMI86
 dqSd6Qjrieo1a65PoZQJYIJJv2tHaEKomHR4Bwms4G4XZwrr0M+oFWo7kShbklqyHdyb
 drAey+QX2hEG1R4EnAcxsv5B2QaYsrN55irrw3VyRfxS+AoGQ/nF3elwUNsAVdRWKqdi
 Huwg==
X-Gm-Message-State: APuU4Z82obHDhQUOLKUiXvWZXNxKY+LtRFOgEBCiSPRyyoYFRT3IIwqq
 sMEEWtA/fTUMsrK2TwO1DFfMyBhTEk5jIygTWkCcpGgY1BInDTrHhlBjetpHj6FggKnA1sPYiiX
 2M+sKTFQ=
X-Gm-Gg: AZFdTZeqWfNbpLxp24bTxpeiQUjLeiHcyAZ8zlww7bOnVPxlrqZzCzCXCeXirPzAxJV
 kT06pdkC4iMo1qfIWGUh6xCxiWHu5s2TUQopLNNjqmHZn0k2K3E5a2pv75myWuRyVPECpm4hAxy
 ITJNFBsHbhZ7BoobuD8r8LePPWCSw6bluROGxjvDjnUfE2cs3z3LVbH8ryqQNLW6XTZPp6m+Bt7
 YmgMAeuUusIREJqwxk83utwUFA73r/Xwp6kljyIN00XWfdJHUqD1n949cFTe21xN/xZVj24hYas
 6caX/KvRgMCE4tJRKTxBLGU+PMDjZC9uDNNfA0WwLIjS8zfkpBQK7dZbPXz4iT0LlX4Fg4Q7khO
 fppkVNWXk9m+ubLYelxoLQh1CqGK2rCHcEwTJo9JY4n3vM+/z/aIxhlEN1cu/ycgqSfs0ZoxpHQ
 5zRmK7Urq6mTgYsiq+O5/ssvmZshi7jzj7rIGVOJssru9NE5fF76h8FYxdpLc55lQuwEL2SrIDE
 UgiUIJRLf+dvfphLuBNfm3gjPtbToTUO8k/1xf6T7QhWueZgIZjHrJxBtjqaaJfMH3ewtYIbB6M
 Fc8aWFHolobavKfDz+KW0bZYklxUtYuCoA3XM1Ef7epaTZ5q1n0N929gzVqNdj9MUg7t
X-Received: by 2002:a17:90b:2e4b:b0:3b4:e3e:647 with SMTP id
 98e67ed59e1d1-3b41c55f771mr31895863a91.0.1795998499725; 
 Sun, 29 Nov 2026 16:28:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:19 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH 24/37] common/sfc_efx: disable unreachable code check for base
 code
Date: Sun, 29 Nov 2026 16:27:09 -0800
Message-ID: <20261130002752.2342213-25-stephen@networkplumber.org>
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

In efx_mon_init() the monitor type switch only has cases when
EFSYS_OPT_MON_MCDI is enabled. DPDK builds with it set to zero, so
only the default case which jumps to the error path remains and
clang reports the assignment after the switch as unreachable.

The code is correct in the upstream libefx where the option is
enabled, so add the flag to the list of warnings already disabled
for this base code.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/common/sfc_efx/base/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/common/sfc_efx/base/meson.build b/drivers/common/sfc_efx/base/meson.build
index 78383a38a2..885bf837cd 100644
--- a/drivers/common/sfc_efx/base/meson.build
+++ b/drivers/common/sfc_efx/base/meson.build
@@ -80,6 +80,7 @@ else
             '-Wno-unused-variable',
             '-Wno-empty-body',
             '-Wno-unused-but-set-variable',
+            '-Wno-unreachable-code',
     ]
 endif
 
-- 
2.53.0

