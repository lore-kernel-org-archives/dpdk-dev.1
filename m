Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1A7606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ocvi7ppE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 19A8E40664;
	Thu, 17 Dec 2026 21:28:56 +0100 (CET)
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by mails.dpdk.org (Postfix) with ESMTPS id 02FC540623
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:53 +0100 (CET)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so657828b3a.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539331;
 x=1798144131; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t7K0GN4YK5pyHbsxAvZu0AKg9nTxkJT58V0+B93b8fM=;
 b=ocvi7ppEgq0sZqs6T4Uc43x6Lh6kJ6pDQfkg1NurKqO5I1MfdbwxNB6VjoeN5cigNS
 UDl+gqtZahJR7tOF64XtAJZe+X47bdsLl7oNd9bXJ9nB5CkMC55GQCHxb5lzwYo2caSo
 WQ02/8GfnejMKxAOQeLKKSIGBV4vWRsdPQ5aVWLJqtxxBcikxLExgj4E232c4iLtB4Wo
 XgqFlOcp0RFM7iQegbk6fHYMpBpoZBYuEkDDY7tEr+njwNsTcKp8BQImlDqmdUiGIpDu
 HR28n/WvGgMyGUFtgNdgye51SDVfTfG4wglTmQZqwhMVt0/Ztu3QDdEVfaoPCU4y6Rit
 4TWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539331; x=1798144131;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t7K0GN4YK5pyHbsxAvZu0AKg9nTxkJT58V0+B93b8fM=;
 b=j8iF2i/wGZvD+olgHxOa9HKraq+AVU0l6hX0K2jv2AxKoueIBIiCLopYaLk4DTds8o
 Ekx3glaXbp+gI4zdYB6XS9gzkx9VGsNbJXw7zf1Xeap/WrD4ijpLI9EJZaYOPznSBPJr
 Szfs65qtMVmw5fE7HzbuJwKnCzc2GzC3x+v69gvCix07HNrzZd2giowPG0WZjyCvVUGn
 RHORtG3jEPv53IUAHp5S+frbq6wBsHDmTQqsPznh4402d2BuKAtPYpoclbjyRD2X1Zqj
 n2kAoKz7kwuUznRt4FEuZgpww7gRH4UA9J/U4gbjn0zIP5KJZohCrsNHwAkKRtj3sdx1
 15YQ==
X-Gm-Message-State: AB4q+uFiWMeM+yybmE9T5pG1bJquC4u6J9ik07UEnQdsfVCaDnPTlyqe
 5/bMnkAksX4lEQ9wqC6WKzJvCniRTeF2DvYUD/1tjCA4Dea/3RRh0zXO2qiXBoKeIcn8vQWBv2e
 EykpY9nc=
X-Gm-Gg: AZFdTZce87bO8XNrIhMNsrbCoYxvQK1dEmPJMBy3TTKKvAVLaKtYbO7jiNpnGzA8Bml
 rmnjBU97fha979Ngwxcvy+GE0NeETcN8HklnYlVaRQ6U6XCQ1BRsAOe1D+K4p3fFPsRwMivSG22
 jNHfHQjsdFPp6+tK+zI50JU+XSPLJAwvPegRbJmYEKPnpv82tu194h0v/YbV7GKC3p99zHX0jxo
 vLbgBzlrGKuzcMyPsMrsHIbOCszTDNR6DS1k0bcPXD4Ra0Jw3vR5s3tqXsmI7GdgsPyHtLEWyx1
 qSTNV6qPw5+lfQZNdoaqPh9UFDhEa/OiZTsu+qTYoX0cUp+fs1XUbjlbzVS6u+Fkw9PNbdTCOXg
 F1YsaubTOhhF/0MVv6qgQJcUgJmQwJRyUdyvN6T4PdwaGcPJSUpOJxnMUIqQUnzNPJAg2Mly5mb
 BRQ5vz+XCBfediZyR6/zNX3ofMC0/3YiNITyaWaArAbAXrq9a2YDTYlG020V+cacC0EihFY7l7P
 cqseaqeAOBjTX+J7BnAvIxIFHb5Y0NwK6ZNyMKFe2iz8DrIsRHBYqUy1dORBkzbpJ7VuRwFmx41
 v/QKbY7OmONILviO7H1qegppYH8gh4T48xMl3FDLfF0fc6E4WanfRyS1k2+r47KUaavfG4BDlf6
 YYU68ApMOPYvxmA==
X-Received: by 2002:a05:6a00:2eaa:b0:8e1:af82:d3b3 with SMTP id
 d2e1a72fcca58-8f211bdda52mr2305305b3a.23.1797539331489; 
 Thu, 17 Dec 2026 12:28:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Ori Kam <orika@nvidia.com>,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH v2 04/22] ethdev: mark flow error reporting as cold
Date: Thu, 17 Dec 2026 12:27:16 -0800
Message-ID: <20261217202845.1535754-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217202845.1535754-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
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

rte_flow_error_set() is only called when a rule is rejected, and there
are over three thousand such calls in the tree. Marking it cold lets
the compiler lay out every one of those branches out of line, without
each caller having to say unlikely() at the test.

rte_log() is already marked this way for the same reason.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/ethdev/rte_flow.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/ethdev/rte_flow.h b/lib/ethdev/rte_flow.h
index ff1ffd03e7..d406efcfb3 100644
--- a/lib/ethdev/rte_flow.h
+++ b/lib/ethdev/rte_flow.h
@@ -4745,7 +4745,8 @@ rte_flow_error_set(struct rte_flow_error *error,
 		   int code,
 		   enum rte_flow_error_type type,
 		   const void *cause,
-		   const char *message);
+		   const char *message)
+	__rte_cold;
 
 /**
  * @deprecated
-- 
2.53.0

