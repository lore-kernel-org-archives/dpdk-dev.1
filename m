Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986B8606A329
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mf4RtD01
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7071640430;
	Mon, 30 Nov 2026 01:28:01 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 6A2AD4003C
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:27:58 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f11330e550so12624045ad.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998477;
 x=1796603277; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=03YIQeZWMi701z6mQLCeoSwBKvXYtDLuddsFRyp0bnw=;
 b=Mf4RtD01xvImI/xBv+JZHiTGfKH5BJ/4ovHUKEgkqwHPtOqEE7e1I3cv8lu5KydJLc
 A1K6H65SJ1+CUr+g2pMm9XBDGcgp97n7PeZJB4j7lce6cZiFcrhcws2Q7BXPOO9/scVG
 00U1tGgRk9Ejo3qDIi3rnwgUAiPXTsoVp54Cq++4v89koWRRhH1w8LcFFkMlCg6pzzhd
 s+S6N90W5MQxxbRD/ae0l+o+hPIHdhHtjPc9akznqoQOW7wgT+oBetsN/dze+GQ4WlL3
 fZyPHiM31+qo8/U9vpKyAAOIIZwxr5EEWUodALs0WMZ/qLGbw0n4AFzwxIIsHUrLTA2E
 ELOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998477; x=1796603277;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=03YIQeZWMi701z6mQLCeoSwBKvXYtDLuddsFRyp0bnw=;
 b=rP4OHfGSjJuvcJExCgutY5wwqNjLmlndIdm5v+wHe4B7L9iN/Dyl/m2185Q4LCLpNv
 ZF3oel8qqKviNYLc4T4YO5hC6unabj3Lx+PmFCfhgcZ5VRhxMZpzWiCBFqqCMNwqI47I
 f2ZBuY+B5troprprV5varBx6hqIcZ6OK2p/YyriTfNnREJUpL8Dc3pz9gbHVSuECUS77
 31Bd26Yj301j+x0kJmLi0I48qu04SwdNh20F6N7rTnnvS/Z2NnTzwAcFGb3m9/94mbZF
 XfuTg2kdxbCzSrMFMDi4N/qUSINgk7RJqmHcEevMH+8zJ2+wT2lNbyuDa8WX69ayP6X8
 6h/Q==
X-Gm-Message-State: APuU4Z+v08AWxXx6LH3Qvme+Xz/L8Gq+eyRdrmT8vtA4VoAmIOytbUiy
 B7KVikSMS8BvzXdkSMHgE1FUaXZDklZ0MPvGpkuuDbYFdOI1uTlxAXISqZd45v6dQ9yFGc4ff2l
 OD2psxj8=
X-Gm-Gg: AZFdTZcbf3bXNPc7pte7EkREwUCVaJMP6zQ972G2vby9U7Mw7xd8BX2nYKio+gdsmHB
 36zizdpParT3H3p4MnIdWsD3bDhFa3oYHAYTDtweisRz5Wbl2jbAZx4TYzBbqTgEMU0qV7kIp8Q
 hTHslR9jESt2RfrNY2NybnIb1gTmHzlh7hEv0KDuvDIsOGmkItBptMPs2mN5xt6uQsN3MW76qpl
 iWIB04lKdWFDPHOmZ1HXv2G1oTwQw0v/67a8V8cdAUCMOqhuOc8WSHP3ojX9YiKKebalM9YR4VU
 HydqdQwZGi3k7AhAHREDFtI2PKjvnpVPriDc4bMWwIDhi3JIBtUiIKyg82U2GrQPWnNp31/kxrr
 TJ6yTCZ9R/EfvdCNicpQZR8j/yUx2W/ffFa4Huh9/DIGcWQ3LeQtRP/GjBOeWS8WJfZBFPetmvo
 SfzltSus++Sqgn87+98psAo4RdCId9+DWHfnRD350ARJ6yuilyfXsCGgFXdBBpQvtSrjHN4UX4S
 N2GzUOE7iwwdKBX9GtAZmqt7NIBmlKvI7eegD+pU2ZDKOmnUGVmvL/fShaJSQGG4lWBg6rPgTDs
 eIGJfzF8SU9KF8Ak8ivD3lf4rCt0L8M/ROmsu0DTkfY1PsPbl38yWMgH7+LvHpGJ84XD8dy2EZ0
 kIBJGk6pndSS38Q==
X-Received: by 2002:a17:90b:288e:b0:3aa:f875:3385 with SMTP id
 98e67ed59e1d1-3b41c907e21mr30573187a91.26.1795998476862; 
 Sun, 29 Nov 2026 16:27:56 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.27.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:27:56 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Dariusz Sosnowski <dsosnowski@nvidia.com>, stable@dpdk.org,
 Stephen Hemminger <stephen@networkplumber.org>,
 Matan Azrad <matan@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>,
 Adrien Mazarguil <adrien.mazarguil@6wind.com>,
 Nelio Laranjeiro <nelio.laranjeiro@6wind.com>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>,
 Ferruh Yigit <ferruh.yigit@amd.com>
Subject: [PATCH 01/37] net/mlx4: fix unreachable code warnings
Date: Sun, 29 Nov 2026 16:26:46 -0800
Message-ID: <20261130002752.2342213-2-stephen@networkplumber.org>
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

