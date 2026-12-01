Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AAA606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4BX0c/s
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2ECB0402D9;
	Tue,  1 Dec 2026 23:00:50 +0100 (CET)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 04C7F402BD
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:00:47 +0100 (CET)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38190551625so23036478eec.1
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796162446; x=1796767246; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aZWuS4NnV/tVy9TdrF3+JMgKQUmeZydj9sxWfoLQt7k=;
 b=P4BX0c/sxs2BbePNFzWrv1ulCpqoekiziNuVtmYLsek2n+TFQJ2wnXTup3fNGSukLG
 Mfvg2CfS8gh32xumPT4pn2Vcjc5U61hCIfLPToyQsTMzleW+00elXJ8JiGM12kdnDvYM
 2L503EoY+zcfUQjN42WwdUd8RQIWBLJvFu0RaedsyGWj7EF1s9aDcd4SCUulnZE/Vf4s
 eK94kiGrDvKiZstXmZwxdthPqqF3qLApp5Hr7F6FwAuLCuAnmYBhhxa8AUvfMtVAm5fv
 vQhLfRX5BJwrYkXs6DthWNn8eLdlerp0hHq1ccp0tFM22L9UUAlTcVKYTUhdVdQTKo/3
 ilAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796162446; x=1796767246;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aZWuS4NnV/tVy9TdrF3+JMgKQUmeZydj9sxWfoLQt7k=;
 b=scUxPL5pdj/mMig7KuN79+JUpR5hcWLfnwBvAQ/0KsmConEoC0WWXC2xRaKvznHlSF
 xi2+f9lGfAX6R5F8d5Oisjdxxz6a6jjkdsExKNC6rzAWweBHAlW97mr9udK7AUJLFJKZ
 jdUy0NTnEehrlm02Uu7CcRQCh6nohWBvBQ2kosfrHh0KnsSSauboHfkZZgUs5iLP7NRW
 Oh5vIwtK5VNPfmiKcwHEAeNMuxQX0EgHl7f+YxnWBT7ijkTP76vneltED7+ja1mcnvQA
 j/WZdIlfRjeMfX5Uiwiu1gT1FRQmpqTrU1yWou1wPQgDnQJgLMteRcTDlKPG/0Fun4N7
 uIbQ==
X-Gm-Message-State: APuU4Z+UTPp3ELWj3F10O/7VkWwzlxr3ruOUyi0rhMRYlQtz7CCFhDJb
 ebmvuqrNUgn7HPOXdauuQPKUv42OE361n03Uf4aEP+3oyRbRQeFYumDko6s7Vg==
X-Gm-Gg: AZFdTZc2TJsTJ0txBUj2WEHH9EUbZM7Q/sz0MHlqLNJedo2dLcuX5Mc5XEvVOaCzAjF
 UcAUZJd3jUf1cLai6nbsT0myAuGJfZiMH0Dkt80/BoG82mJx3mqHJJSVBvwmekbC57j4tUJFGVf
 Ka3CQVD8PDQN3bHXIHZYWiZEQi+tOPAVzUSPGtGNT1iaHZMbT83d1avveCqAzG9aW4Zt02auG/O
 vlKEx8tLIQzft6QUY5gzf2pOSRhQPSMJ3Enw0nhkEJbta0KN8LrLo+FMXePpxlpTlq4WFArZqaS
 oZLV7AL/3JSihPKDF4YBphT9KT2Gfi73Up/gd7pTEoeeBnrnbWwe1Tfxis36N06cTU8A1YV5YTL
 zlQLn8/3U9PzZCI61xmuOFYc5wmSlAdFsQsIHzqwHuMVAzLPYKKYDCUwzeQbgOXGdfVTL/5Xgkh
 aFRmPgzZgNtg1ndB6keIM3DTgpUZVldONvK4J7vfzosaoTkeUAkj4SjxRJzWeIBRBxfjsdYrk7L
 eiqxvXwNzv8kUwkJc0SV8Lng8AZ9zAdBOqzN6fvwx33LRyWCx+zjs41JOnro1cYEVXa2gzGo+Iy
 72KubmFgKj9EkfxbsUU/qh+gPekh5derBnHH/HLVVdY/gX5uuWT7IdJHtaeYea3sPfNbsPUN/n8
 6Y7lsCEir5YBrod3IL2A=
X-Received: by 2002:a05:7301:7187:b0:386:bd8:7ab3 with SMTP id
 5a478bee46e88-3860bd88965mr36428854eec.29.1796162445803; 
 Tue, 01 Dec 2026 14:00:45 -0800 (PST)
Received: from mr55p01nt-relayp03.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm141255023eec.11.2026.12.01.14.00.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:00:45 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Olivier Matz <olivier.matz@6wind.com>,
 Scott Mitchell <scott.k.mitch1@gmail.com>, stable@dpdk.org
Subject: [PATCH] test/cksum: fix EtherType of IPv6 TCP packet
Date: Tue,  1 Dec 2026 13:59:21 -0800
Message-ID: <20261201215921.67854-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IPv6/TCP test packet has EtherType 0x0800 (IPv4), so its IPv6
header is not recognized and test_l4_cksum() skips it. Use 0x86dd
(IPv6).

Fixes: 30a65c6cb769 ("test/cksum: add L3/L4 checksum API test")
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_cksum.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/app/test/test_cksum.c b/app/test/test_cksum.c
index d94539820a..7eba82fe16 100644
--- a/app/test/test_cksum.c
+++ b/app/test/test_cksum.c
@@ -42,7 +42,7 @@ static const char test_cksum_ipv4_tcp[] = {
 /* generated in scapy with Ether()/IPv6()/TCP()) */
 static const char test_cksum_ipv6_tcp[] = {
 	0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x00, 0x00,
-	0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x60, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x86, 0xdd, 0x60, 0x00,
 	0x00, 0x00, 0x00, 0x14, 0x06, 0x40, 0x00, 0x00,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00,
-- 
2.54.0 (Apple Git-157)

