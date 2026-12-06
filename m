Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ED6606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 19:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aGyrDaFw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A325040296;
	Sun,  6 Dec 2026 20:57:31 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id B6DFA4027A
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:57:30 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8e0fb8ca55aso219733b3a.3
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587049;
 x=1797191849; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JN6/IK9NQIpxtQBI6GlJbEt2Obdn/euJ+7lAwnGyw5A=;
 b=aGyrDaFwKQzib4ax2yrf8ket1jHd6L0XrHXA3G2CP2Gkf2mcTAP3WPrnF+urfCJeA3
 6dwxLmex/zlPTRhERMAOZfWTapjCBlZvWUN4KyQi2I2YtkAc81Yo0uKARxnJdqznxqSt
 AFhpB7YMbcW9477rLxLQRTPStIxvCA1rfO/pPoIoORHw0wSr0wMvr4V3sV7ISUcZqL5M
 Z8eZSP1apbXZBMNhznMKQb11onuSIO+q/G8bT3s+s4lbtaITMx4hMWHAMfdSeLMjx8Pj
 Og58oG1gUwy9cssYKRo0z7Cam3LZyGPUjgVRpYZjgMexbLlQTp6z2kTEbQpXALEqaw/T
 2+Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587049; x=1797191849;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JN6/IK9NQIpxtQBI6GlJbEt2Obdn/euJ+7lAwnGyw5A=;
 b=KJGqqF8FgIFXKqR3+C8osujyOu+3hoNkfGgwzEx7mXwurB93zNkKNgZP1V3RCAURnm
 05U39uW62pemaoJQRarvsRN6aN765ShNEHpBDCE4ec68AH/Xu3rx2Eaf0GMj0Jw4P2Ca
 DAU7XkU2nmqqrzRFZeOE4N2r1b6mcSnseqba+2322HSgBtV/3Cu77Toig8AwYoQrNhDm
 CmL1UFG9h3zrirCqvms5aXXqX2CK+Tuc/K34KzSLYU0lHh9xXyg6erTgl8DxDgqBmv0n
 uf466NDaYv319uH39zZPUJeP0dhTEnUYRCyUzhK/KfzYMNgSqWBgiCdSnMElConZZhgq
 0u+A==
X-Gm-Message-State: AB4q+uFw/znCqj2VRZYto7IhIT32GJODVbw0y85b6gJRtDLHoTkZvKE5
 81nwz56jXeDhdiUrjeKSPHG3OD00WD6XaBGpTtiuiawbd8K9quTIrTj729VPlWS6Qy5Xj4KYDnG
 uYgUQ
X-Gm-Gg: AZFdTZdCfqgEHN9TxLk3OlKoHA/o4I+ft3oe3JCdE9tnI0iU41S0cwOHKZ5mYktzpAh
 pIuwVLgxbk8Od02UqBTpVi06mH3J8mbdw35Ntxh9KwjroYYKFLYGc5uwQ2WY9yzSiS8IAzNtzLa
 qnBaflwR+xy1lI+Kj+jPe+zvVZGysS7QAFIBcFTYm7fDWqQ+gNLRF6KRmsNWOLGLS2oyKoZs4AL
 GU2/cgwfGjQonnBnkIkvZblZG/5vKNECHSKqgE4MkrSfBD6MmJvEStwDBT306oahrFZUEjcOzP+
 7VcmS8AkoOZLqqopyFxFcvMnYfowf+DrKaEPvvT5AN+cAMvIwWZ7iO+OMylgFNi2J9JYCuyuVjX
 DIszUloip6ZRuVgj4jGArd28YkQDS3dpdbDwIREukDu/HrbXwglOqrXDNgC98C+Zh/xeXmirl46
 nzIjaGBMbEQlxmWaPqpqABsYTODCym2BUd3b097WSi6lSTmIYyTfZk+BC3IJSQogJYSHevVI+fO
 kSa4pB5wdQ4Bt0HgKPzBxHm6Pcr36i5cwbnGXGxijwA90Wu9J1NbMCaVrDIkVXUNfwkURzUP9fF
 By2CboVwcif3yi573NIuYOfmHJBIPQGpxBFKCWf79532ucMbfn/7RJPnDS4cVLvopzc2
X-Received: by 2002:a17:90b:2d81:b0:3b5:35eb:5ea4 with SMTP id
 98e67ed59e1d1-3b5e06a6759mr7247820a91.55.1796587048947; 
 Sun, 06 Dec 2026 11:57:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5de04dbbasm13073488a91.6.2026.12.06.11.57.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:57:27 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Robin Jarry <rjarry@redhat.com>
Subject: [PATCH] net/tap: fix segfault in secondary process receive
Date: Sun,  6 Dec 2026 11:57:25 -0800
Message-ID: <20261206195725.3173106-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

The receive MAC filter dereferences pmd->dev, which points to
the primary process copy of rte_eth_devices[]. That address is
not valid in a secondary process, so receive crashes there.

Look up the shared device data via the port id in the rx queue,
as the rest of the receive path already does.

Bugzilla ID: 2171
Fixes: 213e70b3220d ("net/tap: add software MAC address filtering")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/tap/rte_eth_tap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.c
index 0476a327a1..ba3b904d4b 100644
--- a/drivers/net/tap/rte_eth_tap.c
+++ b/drivers/net/tap/rte_eth_tap.c
@@ -444,7 +444,7 @@ tap_mac_filter_match(struct rx_queue *rxq, struct rte_mbuf *mbuf)
 	if (pmd->type != ETH_TUNTAP_TYPE_TAP)
 		return true;
 
-	data = pmd->dev->data;
+	data = rte_eth_devices[rxq->in_port].data;
 	if (data->promiscuous)
 		return true;
 
-- 
2.53.0

