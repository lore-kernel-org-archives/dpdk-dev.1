Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE10606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a3lP8w5Q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3A8D9402EC;
	Mon, 30 Nov 2026 22:52:10 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 7825B4027B
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:08 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so4212945b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075527;
 x=1796680327; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=03YIQeZWMi701z6mQLCeoSwBKvXYtDLuddsFRyp0bnw=;
 b=a3lP8w5Q779emANV8forX7Boak87AP/x7B8L000kmdTsg5ssDxOlRF4UZ61ten72p7
 HkpOdwRCsFC4wMHfCg5Mj7ibdoPTiqqwTEYFxpef2sBZCtUT2nyrkEYN7fPWkyB8HEFT
 OHlrL9/TCH3/kth2sL5T7S5vwbRJ3JxCyYXoDu0CPWZQsOA2FOT5zEyuLF/3fYpvyO3Z
 WtwJzHolNOR4DOkE/T2/aPti5odsyeewu3tpwSUjUgiWcRh+PQ6mVgD24nAj9xi7+x6I
 lty6vcHjFLVl5VMwfVeJl2NeI33QCdiz/v2orH5i2Rbr4yyUzBSO5kh5HAwj5nSJ23GE
 3ePg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075527; x=1796680327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=03YIQeZWMi701z6mQLCeoSwBKvXYtDLuddsFRyp0bnw=;
 b=w5Be87ZeOUPlwOEQvaBYMBUTtSlLO1w3BVRg2QP2YSJfF4zLrBf4cQCA/X+jg8D4zN
 MfqNvRD/zk6qZntyIrKTDXw4O+xOE4N+/XL/zIgeb9xCwYBwEg+Uuq+qCl8/7MpHxXe0
 yDQiqLzIPek6J0A4d60RRkMfuT2CCT0CUvN4VUvyUGb4gUv0cFDtDVk2jOs3Pl3vPWwy
 zcQ2vjcd5LqiBg4unNj1FfJp4Hw/bJjb+6GiXZDLngTSF+wIPNEJf7tJhYgz19C1pJPV
 TTNB1U97VADmhjzJdc0IFVEniWi1SHiu4XIZ5uggSytBKR8B5s8mxvWDcTNhdb1jvR32
 UUIA==
X-Gm-Message-State: APuU4Z+TSh/Bqe5g+PTDo8XupJLINL6P6nV8vM8dPPSfaRJG50c/SHr2
 ApM8NOBuFqT3q9NCAMWV1PVRZGJpbQF/U3Selx3K90iAaAiOQw0DWAhsqorNPOZCBouial38dbO
 r038Q4kY=
X-Gm-Gg: AZFdTZe5O4uGFruWjRIben3x/wMzeRJ4oEK02vgsgV56wBc6rwkeQaL7YX7po44uYFe
 HcjCKuZsFBXmsgYt8v9kBWdHnB8fj0rlTgNBl2RFGF+NmWpCpO/4DeH1kwEmJ60sM4wISTwfLK9
 JJozrI0wjHiMDU0DX5+PnFKLxNYH0Da9EpJsrH3R+rwoAFruE7PgokLg4tRo9faLdASJh6+Tx1G
 fEpM5Boxhr9fCQCam0bpNmWl5tIs1G89VE8TRWHs06/xWSsw92/KRBp/gVqM1ZS9m6rFB6ECNfY
 7dvcQEq+utvvpZDZX31mEPPIa40BYrw7zivCVKfNYJZRwM6/95LtkQD9a37FZOvP0J9bdxB+BQw
 egsJrjRnBBMvSmkltouRvGD+MSiDJpQfBEsVYw1RrP/nf46iBNXEH02m19cU3CeVK9BLedwCTAy
 pcaW5fgDILWsSyY2Ma69vQtH50ZrFZNqNx+4aFoolQrDS+PmunM5fwJNAY+2P5QZNj4h8kCxOhW
 Gzhu529zK71Vq1Z61sFGUR54pdBAVi5wvDwkcLlzZ0OoF3RINnIDVO4YnanBDqJdkkZGni0Ez6M
 sNAQOv7BUEWKkA2p3HAmQN056wlNWb3UdDPmdF5vWBzKmvQYskxnKUClXWI5t/3MNH5S
X-Received: by 2002:a05:6a00:124c:b0:890:bd5c:5710 with SMTP id
 d2e1a72fcca58-8c87cb4707cmr30772862b3a.41.1796075526862; 
 Mon, 30 Nov 2026 13:52:06 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:06 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Dariusz Sosnowski <dsosnowski@nvidia.com>, stable@dpdk.org,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 01/38] net/mlx4: fix unreachable code warnings
Date: Mon, 30 Nov 2026 13:49:07 -0800
Message-ID: <20261130215203.886245-2-stephen@networkplumber.org>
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

From: Dariusz Sosnowski <dsosnowski@nvidia.com>

Building with clang and -Wunreachable-code generates warnings
on variable declarations inside switch block in mlx4_flow_prepare().
Move them up to silence the warnings.

Bugzilla ID: 2139
Fixes: 267d07dacdeb ("net/mlx4: tidy up flow rule handling code")
Fixes: 078b8b452e6b ("net/mlx4: add RSS flow rule action support")
Fixes: ac8d22de2394 ("ethdev: flatten RSS configuration in flow API")
Fixes: ef134c8daa08 ("net/mlx4: fix ignored RSS hash types")
Cc: stable@dpdk.org

Reported-by: Stephen Hemminger <stephen@networkplumber.org>
Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 drivers/net/mlx4/mlx4_flow.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/mlx4/mlx4_flow.c b/drivers/net/mlx4/mlx4_flow.c
index b520664d95..f812884c34 100644
--- a/drivers/net/mlx4/mlx4_flow.c
+++ b/drivers/net/mlx4/mlx4_flow.c
@@ -747,6 +747,13 @@ mlx4_flow_prepare(struct mlx4_priv *priv,
 	}
 	/* Go over actions list. */
 	for (action = actions; action->type; ++action) {
+		const struct rte_flow_action_queue *queue;
+		const struct rte_flow_action_rss *rss;
+		const uint8_t *rss_key;
+		uint32_t rss_key_len;
+		uint64_t fields;
+		unsigned int i;
+
 		/* This one may appear anywhere multiple times. */
 		if (action->type == RTE_FLOW_ACTION_TYPE_VOID)
 			continue;
@@ -758,13 +765,6 @@ mlx4_flow_prepare(struct mlx4_priv *priv,
 		}
 		overlap = 1;
 		switch (action->type) {
-			const struct rte_flow_action_queue *queue;
-			const struct rte_flow_action_rss *rss;
-			const uint8_t *rss_key;
-			uint32_t rss_key_len;
-			uint64_t fields;
-			unsigned int i;
-
 		case RTE_FLOW_ACTION_TYPE_DROP:
 			flow->drop = 1;
 			break;
-- 
2.53.0

