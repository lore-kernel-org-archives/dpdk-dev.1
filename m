Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97997606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q6xiX4N+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C346942E82;
	Wed,  9 Dec 2026 00:04:48 +0100 (CET)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 500AA4069F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:47 +0100 (CET)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso2331565ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771086;
 x=1797375886; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=q6xiX4N+yaFTQzXDvn7LWn/Q4DJUW+VKxV7KAIM5E4KWGZx7ahN+jQxhoSjJNsaQZK
 GYgz449O0GQ1FZ2Em+N0W8QeXtM3yf8LDMP9L65TmUcINU8Xspk5I4k4Ilk1rT1PkojV
 5wL8BwOBsfGc3Nt4eEAAcSXBLzeprx63+4CIVpSgwg8Y4CNVSD16OUOBv12oyUbkt6HW
 nAfZCL3+TbOLB5N5IUN6Iqb6Q4Knzt8GXqK2ajHJqQCWKYxEnH3eXV2K5XK9QIHyUvPw
 sb1RpXTC114ZzF9aM3/VJcyiXgNfBRXxj6i5tpWnANi9dhE1goTpDhua8X1C6USi6I7W
 g9Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771086; x=1797375886;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L48OYv5qy9/oEI1ijPYg3XOd0PweHZNyR18g+Xm5vBA=;
 b=KC9wdY5BFID0XuNxkp7aipuTdUc0K6ANWpCrYomt22KmN32q0lM677utiTuMAj/tkV
 FkHBprP5DBhtYKjv/RYMZvN/Uo4y2fhgHFRnYsb98w7Xt6LFSr0PpUe6NBcMtPuU+HA7
 ChyyGzpsqIfbBVZuaL9TIAw3iizLCnnGl4NNGgaunxB810pwpw/gyzHlrsYewLMXqkju
 WSlLxG/iUXFRa4bLPZ/1q+b/WVeZo6U1G3ukEDqTJQAJQfKoBmdyvK70jcIz4L9gLAGO
 MKTVODfibAWp/RXgLpK0Z3r8su+2ngppP/zMMTIM56SVdgktAnn9EyHf/9juSrlnOgVz
 //eA==
X-Gm-Message-State: AB4q+uGUDV63NWJ+jKbn8DXY6DXDzsrEjtQq0XpYylGHqrq80O3YGreU
 6pCkB+OWTU1kFfhONx7voi3YhgwjhIg/k5Za5LJ9wMHAdlXUurV3vxiNaDbIBBFcAbs4aZuEHKh
 W3O23Ze8=
X-Gm-Gg: AZFdTZfXyd2iys024DsyuCf2f6Ez2RgNhVjJPCVa/rbd+ujon165QVfeEusjXjOYiBm
 Z3Hx6Oqm8VuPhMtcgyuXOG2c3gF9Ss+hBqA15hR/rhADNUQo53phNkQ922ZZIZDYM0g5b0elIsq
 oP/UWY1FBYBBunBZwTqbnkWHgKKlTe4wvsptWZ3lEdrWj6OGc2KAkuDfpKmHkjSUUB+0yxW8qgp
 mQ3CLEo9g49HsA7sRGOQF9BNgj63H63StM9jbMOWgWDOzBmTNM9UTLlk+a4LiV7FaDeEajRvWGM
 G3PTvAPlA0XYVTQtd6pEEXrknnoBz9X4i4oNbnWF0ocDuQyeB1vVHBTVyLUAu8Q0o8WNTAe2094
 yeEliQMPCq26szwIHESz34qZ7cnNWTJgUHSVXnJknOPqNJ8oCb+WRPIC6Y3LaUrjPM5VUtfBhSs
 UM4a7n8WySW4rlw8sTjsfpxmn/pb3aENEEhle62APl5jS+dD7qplfThLgkOyW8tdF2ZdI+EVR+x
 nGawgaxc0UXoJdXSCoU2KztRrOFYbLlRccDmOKiZR469RAHCmNdlj7J0Le1JdT+ZilmKYktpKEL
 LcnJ0FtGi0dtOsT+YmSZh+bfDOPBtOAQSOl7IgoC7Or0zAbVPk7WsmZye+3F8a5ZsUjYxYZ3UZS
 enQKPpfMJbA3TCw==
X-Received: by 2002:a17:902:ecc6:b0:2ed:e22b:77a2 with SMTP id
 d9443c01a7336-2f42c5731e1mr7904105ad.55.1796771085831; 
 Tue, 08 Dec 2026 15:04:45 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vamsi Attunuru <vattunuru@marvell.com>
Subject: [PATCH v6 39/68] net/octeon_ep: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:23 -0800
Message-ID: <20261208230338.1352062-40-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

