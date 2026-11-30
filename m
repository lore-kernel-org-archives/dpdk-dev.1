Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C54606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IzVTCbrv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 33BBB409FA;
	Mon, 30 Nov 2026 01:28:09 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 72E4E406B4
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:05 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso73421315ad.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998484;
 x=1796603284; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QI7qw6o5yj19eMrTfmb3z1Zp1+n9zcjAN+NriCn8Tts=;
 b=IzVTCbrvxk/vRwQ3eHjoUwZVfYEuwQoj52T18jLuoYS0L65kfm2t+ri647FHgY2mH9
 ngWeLzi6CnDVHaGQm8EI8GRqVRYqt9jXVoiMcJWZyKE7Xn9av++5MOZutFXcPd2HL1rn
 VBTpNDtnHbTYwCfkeb219vh4nNXJzyuGgf6LdjeKJraNbXNaPIratoY1hYSeuZlvfZ+u
 CVD3iFEhX82oo4JBWUTJXr9ho9yPEZpj2+B6EqyGQVRyTZ4QIWJoJ02BgCtlVq7faTkC
 p75q88z4ftio3nMJM6pU+bAC5ErCWyiK1/+Nly8mJDQWXX0o/fT8achy3zm8+wLTakz0
 z9rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998484; x=1796603284;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QI7qw6o5yj19eMrTfmb3z1Zp1+n9zcjAN+NriCn8Tts=;
 b=OFmI1/j2nL7E+5I4iW1R4TtII9K5LzfYmobNK81iKqNooNmZLblQ/Lqs5O74j8OYYr
 ZusC+I4QqLgmtdI/e9VQVQ1VjwB/eAxTJ72FrlSbQQz3Jhw8lL+UblTcv9uho1ObyF3o
 qE/w29dj/1HtFemS16OVzWjbue1DHARfDPoFVqaYJOuN/qzg6umInvSjjnJEDnA20YSv
 4Q7yV4TFMDz9r7YdsOXSb2ZPTh2bCZAtZWSedY/inxv84geFTsSTCccMGXBD0kzocrkj
 YGq48f13kvuiQXFpW/QO7CkcHkLeiKzGyTwvs3x1iJzqMxIa4TvgKmvVZGERnrJb0Rcb
 C1UA==
X-Gm-Message-State: APuU4Z/3vsCEb7dfQR7HKlOGPsni+kS/0cGGehuPo4T7PUoRGZOkZRlv
 sCsSzmv3/iwr92slIaFOr5c2GzO7TnoNMWML4s6XylJNhwWT54Lf3YSqO6ZOs+Lv0xkO2KTkjOG
 /UWcYReY=
X-Gm-Gg: AZFdTZdBN4S+JcmOAsdpHVLOghfI3cCQbYp1cDBI9xPVKGbJTobV9NNMLngewP2w/fD
 JmHALVD8gxmeKRKQXOOunEhWCEO1dKFQ/KlUbZJPg9cduZL1FIMSVjAUh8EryXuedwPKCJu9LjI
 UnHd7ZSNG2qwsr8KV3NQm+ZeIp3XsxBV1Lom8tQjEuKjMkhv0a32N+IkmVJVF/D7IRqHKphM6Ax
 SFer54RZ4aKypYp4JCb34/P13/LRDQrs4eaRT943fKeYze29MeuydmK41+RSvLM6ivvlAuPhDh6
 2MmRcSOTX/ugesI7OA80O1WT6Oxx708i79yXaxrnF0/un0iv4CS7AKeTGk4C+ClIX3DI9E0i9sL
 GrqYDwMB4BMYU6js3A3/rTgAIMEqgJwGG8YfoYu7+5rvdvD07MladfXWypTBfmDVnDZLudEBC6k
 4j71zA5YVmQRo3MzV7SvxTLapiAkXdDxYGSJFKDgqFF8A+E5YYHjfWnO2DEdCF5j4RFcSfCz/ST
 cgDg+kVvO1/uN8KokneG8+sgBNhgIk9pFQuPQZnRExKGwzwr8+Xmr0Rf1dOanjeTKF24ESC1uZq
 CusayOLe695pZEX4n6xPt4uLZWC5oAbgmt6OXkJcqVfUDY1/bgdTmvi4APu3Te+qnMeU
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3b41c9758d8mr33064297a91.49.1795998483875; 
 Sun, 29 Nov 2026 16:28:03 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:03 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 07/37] examples/eventdev_pipeline: remove dead continue
Date: Sun, 29 Nov 2026 16:26:52 -0800
Message-ID: <20261130002752.2342213-8-stephen@networkplumber.org>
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

Clang reports the continue after rte_panic() as unreachable.
rte_panic() does not return, so the statement can never execute.

Remove it and the now redundant braces.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 examples/eventdev_pipeline/main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/examples/eventdev_pipeline/main.c b/examples/eventdev_pipeline/main.c
index 00f409a07b..2c9b64655d 100644
--- a/examples/eventdev_pipeline/main.c
+++ b/examples/eventdev_pipeline/main.c
@@ -437,11 +437,9 @@ main(int argc, char **argv)
 
 		err = rte_eal_remote_launch(fdata->cap.worker,
 				&worker_data[worker_idx], lcore_id);
-		if (err) {
+		if (err)
 			rte_panic("Failed to launch worker on core %d\n",
 					lcore_id);
-			continue;
-		}
 		if (fdata->worker_core[lcore_id])
 			worker_idx++;
 	}
-- 
2.53.0

