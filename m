Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64267606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ak+qxm3E
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4632742797;
	Wed,  9 Dec 2026 00:04:01 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id F108B415D7
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:03:59 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so1001585ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771038;
 x=1797375838; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YdegCwJZe+8wV1ZkBZfClg126u7KdVJ2rIge1yrzoA0=;
 b=Ak+qxm3ETBtMf/w9+b8AfiHYRhZH8/K+mTA4otKgyieNtQF7lyxFH2B/xW22p0hMBc
 7x47BDtlmQvzqNPXUNlDpYv1L+YstFzfEtrgdgQimdjrW20xulx/SY/3M/ujhswVqVWD
 eGRIlL/O2fmpldP/RvOzo7DYP3J057VHV/d/ExiAhKZgUa4V9q8gEAx2qw1lr0hD+ksJ
 J7SmFkSPp0I80o8Cuho6+u1R+iTq0R7fLWRRikq8CAV22+kXLgtKTi0ow8h97saOwuos
 GvhYSW4Hy6Jx8wtAbWaqZnBqPUr/9n/0P5cLCyioCpukm5LUg40igb3ulZAeIU3CKKBb
 e+DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771038; x=1797375838;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YdegCwJZe+8wV1ZkBZfClg126u7KdVJ2rIge1yrzoA0=;
 b=StvU/soDFpM422+0mAmQMQZjADZ3Of2eW5PCVbzez6GcpBRprbKCWksmkXk082V+tE
 Vp83EzguJsfuTVGouNBZ037rkYOXDfdBgmiyx3eoWxsgl6mvuCJGky1QZ/ar86nzNal6
 IuCRGfEZkxsrmoAD60uTWOfFyZzM7/om3Z4QdjJGG9abpeLxf9F5XffXZw2jsA+JxWoa
 H/ILCMkzuPrpG2+GsX/9iOONX7A2s1L4eaHTb22M7eOUbt/3Fgg1qq9N6klGbqoFiNdz
 D9ax+OyVNiDghX7/g48UgE0tNJ/iXxXq/QW2tCKcC4B6XU4qFXGbgbgSLoxDmsAMlCxo
 zNTA==
X-Gm-Message-State: AB4q+uGDYTR1j+BQlS0KExAqq5y9qN/E0ijZj1rybFrzve2JX5rYe+2V
 IQJ8klk7HVY2yBP11lUNj0BRdUAXUmURMjREIFiF6yAKY7+qUkv5HuLtR8XKNT+NWbWze+6p2QL
 Z9Mj59/o=
X-Gm-Gg: AZFdTZfUCCHgSR+dyP/T0VqVsfzaqE+kQu8nIRXYzRVitL528iFmQIE6sw5CF2mgIxN
 9juAFrA6eX4x8W2XzuQjdfBdY1GQn1Uuh9Q5JJfsKSJJVqjpOecWaVbMRBtHAPg1emOpabLyDMw
 hVjaDDzEegh0Ty5ebMQYWKaG4I9dAs/7FPpYJjucC3KMrhWAu1d0BG4R6QVPsJf7XZGv+/lF8Bm
 3N52qVYrRtDqvQWgpZG3DLrmK6KbXzHvVgZx7XiXBgf4Ti1097rzSLbdzl2E2OZ8glm21zKidkT
 SsH5+3ObpodYSyi8DVDFpgFdWH4OsMdzzbonVCW5+rI/mTDQqn1Ty9dWxIsbcN/9jTl5YSzw9Hm
 0O+S6tP/2qF6KciCWdy7fekIaUg3e/kfE85ATxFC67OM0Hvd/BUkm244A5xVqtPH4J7USJrBOE+
 dwZvwa0UHX779mljtFbcLqeq5Jwwv9xez0aSAIB4TM/w2XKs37mno1O3itMwNEDvw6LhMAq/61h
 p81+GiRIskrGsBfam1Ot3H26jdO9ifhIQXzmk1DpyVXDUfYD1pBtmWmFV6imrrQUTPHe3hXqeL9
 qbtYU30M+cThEUKnTevFpqgUc6xK2m0+hYfZBSXaCNxlAZvQqgPEqMCdFhbJz0aduWKF
X-Received: by 2002:a17:902:d511:b0:2e2:d09f:d770 with SMTP id
 d9443c01a7336-2f42c577045mr8001955ad.26.1796771038339; 
 Tue, 08 Dec 2026 15:03:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:03:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Harman Kalra <hkalra@marvell.com>,
 Santosh Shukla <santosh.shukla@caviumnetworks.com>,
 Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH v6 05/68] net/octeontx: fix port count parsing into wrong width
Date: Tue,  8 Dec 2026 15:01:49 -0800
Message-ID: <20261208230338.1352062-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

parse_integer_arg() stores through an int pointer, but the caller
passes &params->nr_port, which is a uint8_t and the only member of a
struct octeontx_vdev_init_params on the stack. Parsing nr_port
therefore writes three bytes past the field.

Store a uint8_t and reject a value which does not fit one.

Fixes: f7be70e5130e ("net/octeontx: add net device probe and remove")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeontx/octeontx_ethdev.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/octeontx/octeontx_ethdev.c b/drivers/net/octeontx/octeontx_ethdev.c
index bde4c2c615..17c40f5708 100644
--- a/drivers/net/octeontx/octeontx_ethdev.c
+++ b/drivers/net/octeontx/octeontx_ethdev.c
@@ -70,14 +70,17 @@ static int
 parse_integer_arg(const char *key __rte_unused,
 		const char *value, void *extra_args)
 {
-	int *i = (int *)extra_args;
+	uint8_t *u8 = extra_args;
+	int i;
 
-	*i = atoi(value);
-	if (*i < 0) {
-		octeontx_log_err("argument has to be positive.");
+	i = atoi(value);
+	if (i < 0 || i > UINT8_MAX) {
+		octeontx_log_err("argument has to be positive and fit in a byte.");
 		return -1;
 	}
 
+	*u8 = (uint8_t)i;
+
 	return 0;
 }
 
-- 
2.53.0

