Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120A4606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X2vA07dR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9032A42D45;
	Sat,  5 Dec 2026 21:53:13 +0100 (CET)
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com
 [209.85.215.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 87B7F427E9
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:11 +0100 (CET)
Received: by mail-pg1-f178.google.com with SMTP id
 41be03b00d2f7-cd69954c755so1909425a12.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503990;
 x=1797108790; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=X2vA07dRR9QpDVrRY8Uil5iK+Jvifho1lg0oRF8SCnZFGN53HShl/co1X/gk8R1mUz
 cAZ0tU53hw+4rpbAzNluQE0ZY1HDZuZb5OYwe0X+/ctLwIppSKaKqwSZZMXnWNNnCC5f
 oLiplsfeVtp74UIZ6STpxbiXY9ZTJJQP1rX2kMCuilUziVhOCJhXPd+BWYE+jAO49gAz
 /zd+2AHzTp5nRTQhhM/g80c+KaGxM0Rchxny4ds723137a6gx7lsPZdYlL+jhfVHScpH
 /TyZYOE58FN7AHe66jGqnxx0MdozBMufdSY+8g6zb2o/5l0H4h4+Z/MjQ18xD+8xMm52
 0Lzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503990; x=1797108790;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=JIkk3s0w0BhmWmBsmswh9AODpZQfOqiP4cfaxFZeGDRVrz/B6lOu3G3NaTgWpr97XS
 Z/GAdI2Pp6RzLA9y8m4MyEWUgcoAjhtiZ4RemOQbiCNNWRmjlAedOga6GtRmtywysGMd
 cmAcPI2y0DXRSnjHXOwOJIokr9sDhnAi5O+YBEYa6uUb7sUilZ1I+D5937ZsgE0+IGhG
 s3m9H9iEnu1Zl/6uK5xBWWdxoW5s0QZFHW+Sszk5Kh7bL9KUAcYUgaajw5ZdH+hGJi0u
 ouPYj0MUgjNinlc3MOobmTlYdIjyLrgyv5LdtdpFF9af8LHy4+/f3+B+uPTUYkY5cgui
 oFng==
X-Gm-Message-State: AB4q+uFennQfCLXZbL0lkouA/ono82OLA5xN8zDNGdaE3Y6/1oQEHGEM
 7wMM4ZgSaotSH3QtoynQ0zvWpWI4vqhlk6SvxoS86dYgdjxSlmY/fmDotrmMtzI3KUnHBMh4GL2
 0CV5X
X-Gm-Gg: AZFdTZdtcRFumNeO3VRMAkLjU4pYEL4Wp35uY9TNO8XXgnemsKed0oHpEIGptOfB40h
 jeiOGHlD5A8CbXM9OblYkkf68vy9re6RsYNLe1eLkHdcA7jSDlxDQvHmcwKZd5q68mvqp9A73iZ
 ySQY0XmPyRQ4XJv4W4ZwbmYS2+MtdiVG4MXevfliJGoZcjk7TztmHJJuXlOd8pbzp2mNl7Mo9Hg
 3rVm5FCSXE1LqsmqVrt1duFVq2zkjnxUmfWaJOfm7tzz0UgdZ9ChoYpVr8yanbsMMhRo2qY9Irf
 iDtAaltxaCEahTUFfOhjRsqnGnQgqwt4kvoapAG6dEA9nJLO2TPqW0GIzHQYgxU6Tt+MnLj0Kq9
 fC9kz6VQQYHl5PLFvQGhf5As2hFEJTTtywpVhL2XYuc2FX9fMuapaihmjfm7oFqN/kLX5kjn6k4
 TYx0S5Vtu6wGRP/h5Syd5J0ge1mLCSLSSEfhgXA9oxH6NZJgJsyDZF1xtRFU+YeBGx6WuZrz+1N
 wIhfRY0cO13ATc3mLJkobC5W5B3g6IovBb8iX7jpLxGAyRXglOZmES4EoevxbGzgjlIOY5M5tUQ
 itclo9+e5QeX3DjrGPPz+Vj3kJiewKmBz5Qp30Zq12jDrRU731I4sslsu5OHgkCdc80D
X-Received: by 2002:a17:90b:58c5:b0:3a7:3474:b1ee with SMTP id
 98e67ed59e1d1-3b5e06a4e51mr5642990a91.60.1796503989959; 
 Sat, 05 Dec 2026 12:53:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vamsi Attunuru <vattunuru@marvell.com>
Subject: [PATCH v5 39/68] net/octeon_ep: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:10 -0800
Message-ID: <20261205205221.1131118-40-stephen@networkplumber.org>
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

parse_flag() uses atoi(), which cannot report an error, so a malformed
value is silently taken as zero. The result was only ever used as a
boolean, so use rte_kvargs_handle_bool() and drop the local handler.

This also accepts the usual spellings such as "on" and "true" in
addition to 0 and 1.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Add missing error checking for bad devargs strings.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeon_ep/otx_ep_ethdev.c | 25 ++++++++-----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/drivers/net/octeon_ep/otx_ep_ethdev.c b/drivers/net/octeon_ep/otx_ep_ethdev.c
index ddd3d092c3..959f872b24 100644
--- a/drivers/net/octeon_ep/otx_ep_ethdev.c
+++ b/drivers/net/octeon_ep/otx_ep_ethdev.c
@@ -32,42 +32,33 @@ static const struct rte_eth_desc_lim otx_ep_tx_desc_lim = {
 	.nb_align	= OTX_EP_TXD_ALIGN,
 };
 
-static int
-parse_flag(const char *key, const char *value, void *extra_args)
-{
-	RTE_SET_USED(key);
-
-	*(uint8_t *)extra_args = atoi(value);
-
-	return 0;
-}
-
 static int
 otx_ethdev_parse_devargs(struct rte_devargs *devargs, struct otx_ep_device *otx_epvf)
 {
 	uint8_t max_rings = CN20K_MAX_RINGS_PER_VF;
 	struct rte_kvargs *kvlist;
-	uint8_t ism_enable = 0;
+	bool ism_enable = false;
+	int ret;
 
 	if (devargs == NULL)
 		goto null_devargs;
 
 	kvlist = rte_kvargs_parse(devargs->args, NULL);
 	if (kvlist == NULL)
-		goto exit;
+		return -EINVAL;
 
-	rte_kvargs_process(kvlist, OTX_ISM_ENABLE, &parse_flag, &ism_enable);
-	rte_kvargs_process(kvlist, OTX_MAX_RINGS, &parse_flag, &max_rings);
+	ret = rte_kvargs_process_opt(kvlist, OTX_ISM_ENABLE, rte_kvargs_handle_bool, &ism_enable);
+	ret |= rte_kvargs_process(kvlist, OTX_MAX_RINGS, rte_kvargs_handle_u8, &max_rings);
 	rte_kvargs_free(kvlist);
 
+	if (ret != 0)
+		return -EINVAL;
+
 null_devargs:
 	otx_epvf->ism_ena = !!ism_enable;
 	otx_epvf->sriov_info.rings_per_vf = max_rings;
 
 	return 0;
-
-exit:
-	return -EINVAL;
 }
 
 static void
-- 
2.53.0

