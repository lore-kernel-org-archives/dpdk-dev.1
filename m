Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CABC606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zjujr1vs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1606842F43;
	Fri, 11 Dec 2026 19:49:16 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 4215D42EE9
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:06 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so548902a91.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014945;
 x=1797619745; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=Zjujr1vsfNur9c3tMDT1B5yVA9I5/8TnW1dccBy3FbEbp4P7iZ5RgYaJojCT5aZQ4t
 WnuyR+ebaN4EU2kfQS6Jo1f9Zl+PUw10IkYwy4WO3PeGz54rZ4HXQ7uZcKbLc/6QaplB
 24/sEWmlM+Os2Qit5VNe/tGGWCWZ9281s6shgWQuIR5q/fWO99iXjVSOULx3prEL/pZ6
 CaIH587XkErbOOlhBJA4+0yGAU8OoY5erwo/BWOBwthFsaykiqItRitnPQXU4DAkuD/6
 /bFw8i7veRXeF9EsjWdnrA+UxOHt5Tk9W4FM/FUJNREa9PXcsoyFCrCPth315vNy4aQL
 apjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014945; x=1797619745;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=pI7iEPG9fCanoYp43gA8VpuVG2kTy9OS1dsZMComK7GbHNhBqd4p8gvnWQc7qSBdry
 xPDu8uKeirblex89HAvelh0XqitVh0OhhNLFoFfSuFcuOZwcSsQns6G/pdWsfNIwRhVm
 y0IXWpTN3HoZpc1GaWj+xTT3yfS2HNEwA/chsyCqvGYaNBq+9WwHvxLXV84p5wKP6S+e
 HT8ejmcV/t7KZwQJgsewfJo8Jwmhx9ZVVbO4Yywi5KiukJWEV8WA2aRDOaS6yk5qnuiT
 ueN42YjvYMBc07wJOGSrRsQHNnYACsLXGf4II4Qy0Ia+C5mVy0tGKp57b6YyT/7TOmRj
 FZeA==
X-Gm-Message-State: AB4q+uEiuN6INErrjzOXDQqD6BDJWlYfwLixDWfyOajPHBdUT25i5GHp
 sQz6m6HR10evf5LOuzn8Zv+guyw1bRw0nSPOX++7w0btWST3nbLx6daKDHQ6vf9Ilqc2d88HGO8
 eQ01E7cQ=
X-Gm-Gg: AZFdTZel6eZ/vmfT7XOcJNKitzsBg1uZBsb5jAY3rQD9GjJFuaJYi/7+KuupKWmLulx
 jTIZFYy8wcgMXQaPBhpxDQYiqL1csj18RVjNnSlylnEllKUdVH5piAuNA9V0T4RBiqXWB3M1SNt
 9Tl/S3gU9M/shrGWzjHdAKAg2jfD9QqVJGImCMpUK9P7brmG4nyOuVb8D4Z//EUl1P29o6+AjLx
 vyfIxpo0frT1BEWJETYcexozVy22NHhZB/V/Mmd3B1KjeTDkDGe1rDJmy/puu+wzLCJX28xLnIq
 n3SLtuuTcWHwhN4A7ZBVvAAzPPqzfivt2WKPv9uKXeWK+ZyysjoF76c6RUJeNVwNGAv/HViYG5M
 ksnsbrBELTJg2NR6ECrXCb72JNK8hjz7oVitbvIPKi47D0sYET+GbGGm6OA2W3VVVtKsEKGQKua
 qtr9SrjGOWMFVkD/c4nJiIxHUP1/dH/E0GCUuIHwjXi/FBokMks32tuJ9h3pBg+QQYorL7lU7MM
 WS6wDknDgbHZLAUHJ/hmngcu4sCog1TC+V4/soGn+8+UjAXQfL95IwaVgpWpL+erWaoxlqnwSiV
 gpAN5vRre8BGzEx2l9rWqAbQDnTnunlcIp4E7lFBUpkjAHD7+pTLgP+D0dsWS8fLu/TGLCRDMPz
 hmcSK+cBZaWSdrw==
X-Received: by 2002:a17:90b:548c:b0:3b5:35eb:5ea2 with SMTP id
 98e67ed59e1d1-3b8ba01d7d0mr2543273a91.0.1797014944731; 
 Fri, 11 Dec 2026 10:49:04 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vamsi Attunuru <vattunuru@marvell.com>
Subject: [PATCH v7 40/69] net/octeon_ep: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:55 -0800
Message-ID: <20261211184829.1063545-41-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

