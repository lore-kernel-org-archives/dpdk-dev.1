Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAEF606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gwa1MW7S
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D169F40151;
	Tue, 29 Dec 2026 00:17:39 +0100 (CET)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by mails.dpdk.org (Postfix) with ESMTPS id EE7F74014C
 for <dev@dpdk.org>; Tue, 29 Dec 2026 00:17:37 +0100 (CET)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so29990775ad.2
 for <dev@dpdk.org>; Mon, 28 Dec 2026 15:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798499856;
 x=1799104656; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Svo0vndg80B9utvI8hOi1hx7h8TVR8RT/IbLUJSiyRI=;
 b=Gwa1MW7S1Yel0aeRXyAEeLUa8YTUg1Jd1PJwi+g22q9Cii0ePk+/HkesCb6PazNEOx
 5JKy7lYq9wDWGwc0OfKG/rZv72Tk5jwzKBSgW3c6m1+ZyHgMpXysI9M7o6GEUexyqJMC
 80+sR7KKhEJxpOgm87tqyFJkUu0+ONDjYcdtLP9NBZIAWdY20fuulSnMs6xygqcPwmEN
 lZWKP9bCXHpLAM7573wXv2J4YP705Aq2vAHy248IBX8t5hIUYLPSJ6LmcDQdFx5PDPXc
 FMeU9VXoDS9VuQRomjO3lbCDMdcZOZi5CTD5v+bQ4fbuMGBN+NhQmtDTg6hj7PQwykp1
 6IPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798499856; x=1799104656;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Svo0vndg80B9utvI8hOi1hx7h8TVR8RT/IbLUJSiyRI=;
 b=qttuysA505gJnvMKtm3eQVHLzjQn30f5GKoQP10lNTLKS4A6tnaOngPHmaYog562Ul
 5at+Bm9z7515Rp9D33EyPfTJSxa3lnLOUCJKTVE+xFO9kV/UTF+hqV498JE8rMWqqG0I
 g8l3dAH1nemsvJV62yXzDUMgnlKmdCzPNqBK/GfuwH0rDtZ63863wfNb9DmOFC+8IfKI
 stQSdmhhfmylCEV0PmAV4MboatUqhelYJNdL6ly1eQ5YLaV74zl2VTUaLyXTcGOUeQ/z
 D3Paowgyfb5BNxkDSxRYx1ZNxqGOM4pqxG2rIo7T8PLkCB3q/FcyNP+foEva/WOYVlsN
 6OwQ==
X-Gm-Message-State: AB4q+uFoQ8oHxuYa+r41ZGfdKpybtu/cS+6OAoMOs5TgXyiIfIohJ68U
 7GxebKtKOXw4KPYPSTDyNKOaaSLt6aV3DoIyghFqSdhPUIGMJyZ6YoDL6kddkRaHm4GWZ3ksxUI
 je5TeMLs=
X-Gm-Gg: AZFdTZfik9xYXhT/rSy1cjNrsPn/Ti7RUrgBTBLitpn967lgH/YSZt0+N0DmISq9zBs
 qKpqBXWAIaefFe11jHIGAkOBf2zSZz9psHojH0iOTWxEZY7Rg6Go18/CKBfcId0ob6WgGbyh4q2
 1WhkRJsR8GRL9sL4jM0nzUuYAkh3xnROQRKbuSFysMgWT2/FtcRUhBG9fMZ7YQxQIeBSOO4Tm4P
 1SclndtUYe6tsJP0bn1cNLxVj7UyieP7GrhrW+m9jfpqWS2mcdDF+aF1YqxE2b61yK6C1r9F85+
 J+gnc8w4XhVOCKJJDTTaM6DJ65K/B6VuxSBTWVtc57kFpOjQcYlE36V+gpCHKRJImJWsHPev/lh
 KkO2GRuBbxC89MZTgnTBt4jaPpxcjbvKAeNNP94UC1cooK/Xx+pO6nnLig1iAdUF8Bg//yDkSPE
 a9KTzQMxLWcj5jcwCWMu77TNS2PwpE1JFxOSKXcTmvqgDmTYBRm9uZ+fM/wyzd6/yy7qDdpg8q5
 l2aplPlyVdRpxhVjcLr1ZALhI5b5ifJkD7n3Tfgj5mvWXcZybckQTAIS+SD7drLo9CCNKkpbU55
 kopnp5GNu4Jx6VKyY0dfAwxcPByWZIbRnM11Me/w1dTNx46+1NMpGoTNJ9AIr7n0i01cnol7Dm2
 Up1iHLBQd3n49Og==
X-Received: by 2002:a17:903:191:b0:2f7:17c2:88ff with SMTP id
 d9443c01a7336-2f7723f412cmr150338805ad.74.1798499856167; 
 Mon, 28 Dec 2026 15:17:36 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f83ecbd24fsm13590635ad.26.2026.12.28.15.17.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:17:35 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 0/2] net/nfp: flow fixes
Date: Mon, 28 Dec 2026 15:16:17 -0800
Message-ID: <20261228231733.1506248-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A couple of nfp flow support fixes, found while cleaning
up rte_flow arg validation.

Stephen Hemminger (2):
  net/nfp: fix out of range port id in flow item
  net/nfp: fix out of range port id in flow action

 drivers/net/nfp/flower/nfp_flower_flow.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

-- 
2.53.0

