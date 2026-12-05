Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF48606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WdlOrI+i
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6958D41156;
	Sat,  5 Dec 2026 07:26:20 +0100 (CET)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 5058F410EE
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:15 +0100 (CET)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f04fab527eso16411085ad.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451974;
 x=1797056774; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=WdlOrI+iBg/cIeglR//yU4c7wYuGXEw4OAfT1dVjavGiT9CxfPkxM2MQXGklTiibAl
 nI3tJ5RoYT2BKGmB51KYiXnAUvKTb4d3EHlopFR/kri6diGeM3VrrywYj5pVm6xVdoEA
 ubpF/Yp0CfED3vOzfjCwnri1aZnYR9zbipDFeocACy2f8tZJJoykPg3kxHYJ8Uniwdt4
 Ubam1mKTZhPh7K+bmML4CjDFqKLyVSary7W00l1KAiCMM43pJyykr3AbcIkXuMvrNQo5
 FPEkkIXC0xlFH1mRjPJWm49XCeMvBETO52iBlXSvuCznK2WQPWPPBTIdT04N8iMaZShY
 i/iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451974; x=1797056774;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=hwjk2qElLdJvcYAVjfz7lPh13pc7MQqRYEJb1LKw1wBsvZ2tHkPeVLKqGbZ+cbNJ6g
 LGFZmueVTL2fofSthxPw4SNDX8XmxbsykgwQo4IKnmdE9MB0CgWBQxCyVjW+MrV0l3sQ
 DDs7qSnO7lx/JQhiVUjC8NB8FA5vWtDo4aLuSxI19WcPnEHy5dX0weZ3wea5WStTQBN6
 ssbFdRHBeRTXQZDTbgRxdj6YP1ry90aZXELpFC20oVFx+OsunP4HnohOSl40BgLaa3Ft
 Tyno99Wc8gtZqE9eSCkcGmyv/HaXQjGVyCzgwROI72lH/8NSqf31/TyjDO9ISELAd4fH
 lP9A==
X-Gm-Message-State: AB4q+uFhUevjF4Mf7qBYexEqX5A60hSLqBlTQ7YPo+GfYt6CUKm0NHwM
 Zn/Nj3XTTrClyNl4D/A4TDJi/qcJMNant82n2MIViBESni8PRCGg6xxdJFBlxkG7HhwkylcRc1D
 KWmDYo0Y=
X-Gm-Gg: AZFdTZeKC0ZUpmjB+Bus3i7rjpmyu2e0Mxn/i63vbubyJVPCg5+/IJPitzD7MT3eend
 PVLIJuMoX3bCBlD/Zxh/JAW39dFZgNXCQGWG3BL4HmAgapWuYKl7TWmMjUANNE1KA7dyiFOZnG6
 n1KAJ0amDYTXdS8uJUZxDM/IKl5VceOq9XmO0F06yD5Fw7mKtuGftqzlCXMhP/VB9EvdEA5LmeN
 4Ptr0JgewAIwHvhIUKFmQdMF39KzXWc4dGUSJoOviwu1whVhFM9xnL2T12VxNQoDkWDFl2z4Qv7
 NFGkztSGrRbjWdx7QrrNc90Pb+vpHO0jOhDWZb19SOKgtkE77xMR3KFvHxww01tAyILmHE7QPUO
 QWxvLgPfURBl7+I5QEM/fjHqzfcPYWilKfY/gPkITK0zD5Vf2ZiFR1SAzBkyIvG/IJx+cWb5lWe
 XQ1+5mrgjasQzQ1tNvomekYM6Cr2rcXZzvMkTcLWevZDxblx0PwfcROy/ZVoxOzMrCy2xpSbJR4
 nPDdoBxuCLk5wbxQ3int+FWrFziaNgkhccKPq+YvUhq9QgEDat5aRFIj3+0oXhXx03Cv+DR+nrW
 qYxiR1HYN6O1o8qrtQjKZhxQASajCaJkU05Yj3Q3elJUQ/TnNXqKXqWDdUwklAsyVGVV
X-Received: by 2002:a17:90b:530b:b0:3ac:9df3:6b07 with SMTP id
 98e67ed59e1d1-3b5e0652ad7mr4152095a91.24.1796451973745; 
 Fri, 04 Dec 2026 22:26:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shepard Siegel <shepard.siegel@atomicrules.com>,
 Ed Czeck <ed.czeck@atomicrules.com>,
 John Miller <john.miller@atomicrules.com>
Subject: [PATCH v4 25/68] net/ark: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:02 -0800
Message-ID: <20261205062551.19553-26-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The packet director argument is stored in a uint32_t but converted with
strtol() with no validation, so a malformed value is silently taken as
zero and a negative one wraps around. It is also converted through a
signed long, so on a 32-bit build a value above INT32_MAX saturates at
LONG_MAX rather than being stored.

It is documented as "Pkt_dir=0x00110F10" and read as base 16, so use
rte_kvargs_handle_hex32(), which keeps hexadecimal with or without the
0x prefix and validates the whole string. Both the documented form and a
bare "00110F10" are unchanged.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/ark/ark_ethdev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ark/ark_ethdev.c b/drivers/net/ark/ark_ethdev.c
index d6b1abf383..c6784b64a3 100644
--- a/drivers/net/ark/ark_ethdev.c
+++ b/drivers/net/ark/ark_ethdev.c
@@ -896,7 +896,9 @@ process_pktdir_arg(const char *key, const char *value,
 	struct ark_adapter *ark =
 		(struct ark_adapter *)extra_args;
 
-	ark->pkt_dir_v = strtol(value, NULL, 16);
+	if (rte_kvargs_handle_hex32(key, value, &ark->pkt_dir_v) < 0)
+		return -EINVAL;
+
 	ARK_PMD_LOG(DEBUG, "pkt_dir_v = 0x%x\n", ark->pkt_dir_v);
 	return 0;
 }
-- 
2.53.0

