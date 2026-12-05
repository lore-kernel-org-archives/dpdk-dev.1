Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B545C606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C4RtIOjK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1570740E44;
	Sat,  5 Dec 2026 21:52:35 +0100 (CET)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 8DAA240E16
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:32 +0100 (CET)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so907643a12.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503951;
 x=1797108751; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YdegCwJZe+8wV1ZkBZfClg126u7KdVJ2rIge1yrzoA0=;
 b=C4RtIOjKtw+f7N8vGg13FP3Z/Zrrv60xGACeGHtDIf9e1Ud2pYDakUu7PurRMR6xuL
 h9vTRb7kstQnAW8cMGGUw2+bXwHlpH3DGyER+7KHCgZYRLZMb20teqev+3SMlgSoyROH
 9eUTJiEN046Q9/NimIfBiS0+W3kIGcCpIY2vez1KEHip16T94VCwB5mR8pk4S1n7KxRB
 8umpwMAZ7foUF/i7Mgxa6x510+A7g9FrZhOz14TmXWtCSubd0y4D3FMGSOAIK8rVZoW2
 kW9hPKqOEUwc5ebuyTnSM06W9WIcVuVX+1ujbP/ukffxp3C6dBCmbFfzOdTwlIwC71/c
 QalA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503951; x=1797108751;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YdegCwJZe+8wV1ZkBZfClg126u7KdVJ2rIge1yrzoA0=;
 b=axkhTXK+JT0wpbEEYh7Nfdx7KKI7DqYYZ80A30+gXF7mCgfm2pWP1sOaZYprRCP9yN
 k5ZsySpFqlZE/62E4MYbKKc+gfbXOGmkayt+8fNVe4RcAZQFludpQfrvkXJlDaO1P0SC
 V9Gj6biVSKRzSPGi9dqYSyCUAVYb4FKu2eMdd/K8A2jaX2M2PiA3U1xt5AYN5x0Kp6Me
 Z2cobapj2p4DNvq+llQ99lHE/2ctF7JwZ5jb1UANDKMrCawC/sVnOUowvOoxGwvG1brC
 t0NbnS2Ynmd7TKk0m70/XdWaxBxXDp24iKbrfQTd6mRqVSZRzHYOYBg3xMeuAJEPomKf
 eWBA==
X-Gm-Message-State: AB4q+uEC0ToM8xCJenvZ0KiZ5+l2ZMAnBg4anMZNFOg9dA+lM/GdOnTE
 vQEgVN0kSLZCA1j2F+yqmPTlru4bTpXoKp4W2kChy/tJEC8Ncry/P10OD7PYTWWFfAdwZGN2M/k
 xnd0uA4E=
X-Gm-Gg: AZFdTZf6dGA7rG2RYoREKWDJuUD2ugQhlGJB1NMf3ZVNPY3hZzDwOuZ5HqDCKsq/5v1
 xWsUgrZ80ZqOaQ7nWs3UBPi4c6znHkodLbaRxjhuQGAZ/C28++Ku2dEIKP3mXW8PM9rA0r/+pLP
 FKsMq8zjqkI7CfSecvL5rcLpVgjgGNmsSmcmT83ULG7gpiKIV11CPWyqstZDhS+TQmri7aRZoY9
 FQ5kke30mkVEd407AbjcAH8/lcYiFZaVHSNyUCdg8pL3m/+BU2Y470v2GY2j/hRFZ1F4kYePC1U
 oe71VqWQqWxKot9X3MozpxXx6mEV3GQOYuEGeHm1Le8K/fnqpI0hXphwtmiRf59A6EnQpOgbepE
 qZxTMuWp/FzOT01T1UaexYdx+dHdg1/OqH80eQopjcw8YfjJQDXsSBWuUvMhyeqvhHGMFK25HnO
 3GhEbMbNOXMuh/F+vQfTUSkcgEM3RSJLqsbDwgFTarAmMCE76A4ZekhMGIAm6LNPO8rpHna6HAj
 4v8eMToImLi9LT1x/cIQLI0vWgz4MuO0Te67OgutuLqXQWh1ThsgWxNzBImybOPaarFIPJOo1UW
 asM+UsZEsEBG58/eovM4XJDORlyq6PrqtInSycZNhykgMBTzU0tPs3UhWKvek/BZ5kXHYkw4glJ
 mzV9zAgTMFjB/mg==
X-Received: by 2002:a17:90b:3c06:b0:3ae:521e:767f with SMTP id
 98e67ed59e1d1-3b5e066a4acmr4690821a91.36.1796503951080; 
 Sat, 05 Dec 2026 12:52:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:30 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Harman Kalra <hkalra@marvell.com>,
 Santosh Shukla <santosh.shukla@caviumnetworks.com>,
 Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH v5 05/68] net/octeontx: fix port count parsing into wrong width
Date: Sat,  5 Dec 2026 12:49:36 -0800
Message-ID: <20261205205221.1131118-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

