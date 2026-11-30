Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB693606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lWDoIxYM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 65603406BC;
	Mon, 30 Nov 2026 01:28:08 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id C0452406A2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:04 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so4207496a91.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998483;
 x=1796603283; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q9qcL23TX+rcuFHpz9pUynj1kRWxPuwAJBKVKV+zUII=;
 b=lWDoIxYMqcCXobfKGZQE+rsFdiFkVvgMnx3G7IITXka+Ss1mJIDZCwovb3MHd04GRb
 J9e66zUclPgdpCrr/rM5JHPg0wqBdE0GN/TAqm1aITnVaiPNo+9xWnbbuyd4gLIOfenT
 I4E+1wg6CidicmVl+xOROy5+PbqJRWaUTTr75AKuJsd+iURenT3U0ul0Xx9xPM9BaDY4
 tOFSAMxM/UuQpj1NJuAEppI37TxFtFUC2q/faDVN74LBVCGHKw7do1kpZ5E2oemSNKTH
 gdNCZaecH8VsohpQxD7QmB4N5qXgMj4bZYFtNGw5xCZ+DoN/LCvKXrCSuLkDQ6FRb74Z
 v+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998483; x=1796603283;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q9qcL23TX+rcuFHpz9pUynj1kRWxPuwAJBKVKV+zUII=;
 b=WX0cnesZgevT/kg8ij6YSOCQ8gg+RLxyZ973d7PbFZAraxcpnxe1Cu6ziuQxzm7yEG
 fS1IA1YaDaop/P0KeHM7y1XnXjPgTBil3wpLyS89CXSbThiul4iwJ1p2gpZk7cWdrqvT
 KiGMERz6yAOgrj3JAMP9qY47Jtz1U0ivlF6AeWvjx86yoDQpMeQuhDwSy66RuiD0I3yK
 grwWkqwy2YzQodPjDfSqyQRqQluj96Je/d99ZGTsqjkyr3A/wDijEk9UozrLzgE2zBtX
 0n07C4PCDKUa95HKLu4cbo/ZDCK94TgtH9ctAt4P8mL+tf4HdzC2Y/7MliR5oSt5b7QX
 r36w==
X-Gm-Message-State: APuU4Z8dZMx/UdjThXCAPTYJ+MRSUGIiZcfIw6OiKBnIkTdPAvXLUYWk
 sKoEZsb1URVbIXNUSXR8iwyuiF9YmurwQIuQAnNuQxlkX2Sx4YMNpJboDIEhNcU72YVRXSrXjSf
 S7ipPMA0=
X-Gm-Gg: AZFdTZdhC6TmjrYKyKSeiVJwwbljbzitggi8jNzzFVm41LJwE7EJ8ossUk4kGXcnETz
 Qn7OOh6uCYzgdlcU9RjQ+MIKI6t/i5CXglUK+ofC7Qv5k0TPaXQNCAKvXn6v/nDwXSh6XHBhHNL
 7Q4YtIGt90hq+T/c6tF+yGBWVNFBL54J4A4WBNNsP3ZZQQ6T5qVbZiRUBMyIQMXyUhegtEU+XZT
 RT+Z9VQRO5jrlJ7ulxIyXXoBskPQLp3YQUKr7puzpi0VXNZUNc2mJVLptuv14s2zgxzPX4LC1xV
 jZzySxwSGPOsp42nRakythUfb9lMSJNZUfAReP7XIXpqrPQ8ac4lxx2N2ZQBqT5c1URWKKauY5v
 M9rupWgo1kZk/sZsAQIllCPfbsgMK3LafKI00PZDebRZR1cql9IiiMfUn+J/okVnZSoZUfDC3oW
 zDsZZfxDtW81g6QxnCaE0QoHW3srZKRZ/qT8nNJWuL1vvIEvysfdpZL1l7Y21uXMYipiAvyLbcp
 XPCOu9KPklh/wbf4wFY6HTJaxI7ADuqRG4l/4qXateu008V6NsEZ/HPRta9JIWUQHq5ChyIax7N
 gz/+oqOF9T1Tgvf1VEzfRXb5k5cB8QKquUWJSNS7B45yKoin1/HZGKUbQnPvmgS6TAKeGw==
X-Received: by 2002:a17:90b:4a06:b0:3a4:9dd7:296f with SMTP id
 98e67ed59e1d1-3b41caec8a1mr30635732a91.40.1795998483197; 
 Sun, 29 Nov 2026 16:28:03 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:02 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Aman Singh <aman.deep.singh@intel.com>
Subject: [PATCH 06/37] app/testpmd: fix unreachable VF traffic error message
Date: Sun, 29 Nov 2026 16:26:51 -0800
Message-ID: <20261130002752.2342213-7-stephen@networkplumber.org>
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

In set_vf_traffic() the ixgbe specific code ends with a return, so
the generic "not supported" message after the #endif can only be
reached when ixgbe is not built. Clang reports it as unreachable
in the normal build.

Put the generic message in an #else block so that exactly one path
is compiled in either configuration, and drop the now redundant
return.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test-pmd/config.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/app/test-pmd/config.c b/app/test-pmd/config.c
index 8986d6998f..5f255d2630 100644
--- a/app/test-pmd/config.c
+++ b/app/test-pmd/config.c
@@ -7301,12 +7301,12 @@ set_vf_traffic(portid_t port_id, uint8_t is_rx, uint16_t vf, uint8_t on)
 	fprintf(stderr,
 		"rte_pmd_ixgbe_set_vf_%s for port_id=%d failed diag=%d\n",
 		is_rx ? "rx" : "tx", port_id, diag);
-	return;
-#endif
+#else
 	fprintf(stderr, "VF %s setting not supported for port %d\n",
 		is_rx ? "Rx" : "Tx", port_id);
 	RTE_SET_USED(vf);
 	RTE_SET_USED(on);
+#endif
 }
 
 int
-- 
2.53.0

