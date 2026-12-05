Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A367A606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WHB5HmN0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 847B4427BF;
	Sat,  5 Dec 2026 07:26:33 +0100 (CET)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 1F3C24279E
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:27 +0100 (CET)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f0414c1062so10929525ad.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451985;
 x=1797056785; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=WHB5HmN0sL1BB0Wzl9MsfkUJTkfHvND0G/m+dJlncwvPdn9WFwXhuUayT7a7zcnbcw
 JRWH+TjDGw9mYDTZpfXOOdmP8wQiEYhvcccGhzlSg6bNJ4a2zkzWv5vw6O/8ZgNq4BjG
 oJqbxFq71Q8+bOCwheeOOaAFD7CygK4mdoQBzIVt54be0XpodYj1MkDXfzshtfy7JKAE
 ppexNpRqshXUobTCe6V61lmmRb0T8SkyYFpjKApM9xs+YLCt3UEdZLIVX2E3SadPFo59
 FcjrasgaDTtekBaaZWzoTvLnqtnHOMZIuxtQJGBszpF1s3jRfVKuKjlfPYkfpX0Y6Ra+
 JQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451985; x=1797056785;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=vSEjpZij5iluTVVT7rd+hDExVEDVR7vkk/EbRcmWwGvukNidaNuXOAVlJwKjF5FYje
 OelKwWk919lx62pXMsdUeAITVjiAvKFsNk4qojPgbBJWB9+pKdfe/BpQAneLJirgOG+/
 pCTwCY23NZulgoa9XOIBNohIiiIjljpNCi3XbvjLr9LAU0kk34D6MfDad/BrHytmk4YX
 WRBVOYAeKdUYhAAjAIsMU/ikfpyB9HpGGFCS4Dc6/0OD75MY23hBzDO757KldlKFEfWL
 uCtyre/H32wY8ckHiCGuUEc1YJnq4qraSqh9HVYFIl5UkX4orkyYJqib5YJC+rOO4ws0
 BKgw==
X-Gm-Message-State: AB4q+uHtnAJPMmEIUevKjyXYOQ1ykWndXCsmZ/DS8glLs1wBBXVOnN7h
 WKfQHmatTqZeRPqG3A7oq0tLbc3jcW9rFa1S8MV9tNLkKTS+/MtZt1bcjzb3y3XOCg/7HDwFe8J
 PeO+wK8g=
X-Gm-Gg: AZFdTZc2v8069iDlFRIKVdLy2131qSbeAxvBB4rqwb2G8dQCf/6nBhwM3myXYEmeGD8
 Kykl9lByiCxNEOMIY9yo5gO6j0XNneIKSWk+40pkY7RxB5rWng1ZNeM5NwC9P7S/sUMSlldQ1gJ
 XQdr7hefFcBZ5dFmgYIRg32Xf0D09atAjGtYxFZ3fin9JXz1pdHMVlyKZvjvxyr0lNCJFgEpCrN
 Qt8oNS/8BECB7ju0fxKw7OyNgp4FIEgo8k4Y4Syq9szai2I1HDOy6YC+n3FD2CSIPVzMZ8lxIfg
 YWJrAPq+eUDOOCrBkzbvIWh0ylD9GdwbS5UUPivPqr0q/JtA7Pakhaz7n2bkp5yKbFDwpO2PkCh
 Sc3bFBHJw2JHLS1mjMj45GzujFzfllOjYRIibSun6llgoT3WbosOWPLsPGedkpKAOWdP8choxHj
 lKw2mMce7rMytO6kMb/2dkG0X1rkRAWpNo7u2Xm9K86hic+bZ+isgj2419HXth98V/xiWEfB/Y5
 dVZ71tHfGLuzfVMjsoMGwXVrsgwfZvYlV+EJCWCZZfcJcp2UKXZw5p4Ioaxh41LsSCKJAjCEich
 aSY0bV4JT8XUf/XOpmWV+4SJRnjok+ltlY+AE50zBKgz3gfDvq3TqeWjNsg34bpVHVxU
X-Received: by 2002:a17:90b:3a50:b0:3ac:a139:1b13 with SMTP id
 98e67ed59e1d1-3b5e0652af0mr3593403a91.29.1796451985540; 
 Fri, 04 Dec 2026 22:26:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vamsi Attunuru <vattunuru@marvell.com>
Subject: [PATCH v4 39/68] net/octeon_ep: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:16 -0800
Message-ID: <20261205062551.19553-40-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

