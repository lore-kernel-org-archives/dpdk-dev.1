Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561A7606A334
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OCQKuA+Q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2A45F42EBE;
	Wed,  9 Dec 2026 00:05:10 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id CA9DB42ED0
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:07 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f0213202fdso2044525ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771106;
 x=1797375906; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=OCQKuA+QAXjceqdHuZIXjqn3G3dVsvtq0U58XyaTuHsIFjvlehkYLPkWvTTvjbwivi
 V592YYxVTLRRwWyIjAH33xkE1lEMVsirq3tNkM26F6+U2PJMa3SblGtyTxEvzd70qEqG
 KjOOiDk0UnicPlGXAwX0FO2hHj8DFoZwIYP2bFENnOzGWBQoYCI88c6/e3H/LjKJMvfY
 KM8aN/e/i1E71pHGKXXx62j2yWPVbGF66KHx4afQCsTUDxrGiwaN7RVQcfnBptPplaTN
 4zNI1qgBMLJtPxvgTnZEAIcOtTu+Rud49D9uREHBaaqhZkAbBA63/xb4KCCxc1XYhfyb
 Q7vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771106; x=1797375906;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=mw/gHq1cvvkITcDdAxLPOqMNGUXWTjuh4mncBCbwxwBoPJihdGVI3miaqoRnO2/wPO
 5leCCJpxf7C59aLfCw6807Vx1Wr58LUzg/20wl/cv6mdCxif21RUOsbhgWJsleJKlb5u
 GcfJHTgt75Bdqdev1iIBDu9jgYVVSbg8EApnA7Ints/blSGBfH00+TV8HVF5zoaVvE2Z
 IXuRtYtvfCEgg5eji2Y+AcE1dJWonpSBuzo1kfT6kn8cYvzS96qm4LbKxVr84/c1Os/H
 8d02zc9yiFczU9BUKQr7kFdBSplV9ESW/s2V0dNcvHoJgNcGMVQUTtx0N5y1NJ6BBTQ3
 j79w==
X-Gm-Message-State: AB4q+uEzbYNFc4Al5wQoPZ7IwjdybJnQEVTMJ9bB88exNdrC2VG/Y5dv
 97yFsVI9ldADipdOrq9C5SpRUWNVAoLftkG3UKHyRZc/ujzs/3WM4mz6YpBAMb8WkdtyY9Fyx0c
 fp6treHs=
X-Gm-Gg: AZFdTZf/i0DogA4L7soYtL6P/o6vuOgRhuZmtmfCek/jGYaEvQumbJmutASzvjr5/SH
 k1Z+M5Abum8ttt3ha6rLD7iivQbrxqqBboagWi1ye7MEiGa8+PP5b7vs92bXMb/DN9f19OBNmHm
 7/LNcisJI5qHRYPaVsvkafsCvKfkQbOd0/aPPaLFzSG+KH1v9neXGnMswlpMpweBp/P4Ce/Prxy
 YX2FZJnp4wHeNINQjxx+NV+NG/GalK/tM3IP16Cs+bS/cESCCyDTaV/DhXiF9Feq5wh+gYdDh1o
 CWVEZgGHZn0lsh4/r2YTLRD5CH03IWgx1RxesdLMjY0z6/lFQkN6XIzokZwOMW89H62UPhTu9Km
 2FjzN6labdQiXEYswAEXx3loy89G58iXZBkdHV6p3nPCpZtj+bqSs+kFbY63pqL7lQick3v3S/3
 R9vC46i+wzgMR4XC8qUfLP/4XpRtB4qeVnJrquougqFGJLq5Om4NK+dc12X/p3/kYLREm9HWP1P
 bgx0grkkBPYHX2P+vH0UFXAImRpegImycdG6bNvLufhxCqC44FNnzgBdPzJudq91dl/UFyDgUBm
 f+xVLqqsho1m3lnMmbkvxOsJXHLamrl5Ei5P40x7nf6cXP/yFG4liEtH+Xee3JoZORLp
X-Received: by 2002:a17:902:e546:b0:2db:3b35:1ac6 with SMTP id
 d9443c01a7336-2f42c348f20mr8152345ad.5.1796771106314; 
 Tue, 08 Dec 2026 15:05:06 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Michael Shamis <michaelsh@marvell.com>, Liron Himi <lironh@marvell.com>
Subject: [PATCH v6 54/68] crypto/mvsam: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:38 -0800
Message-ID: <20261208230338.1352062-55-stephen@networkplumber.org>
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

parse_integer_arg() uses atoi(), which cannot report an error, so a
malformed value such as "abc" becomes zero and the negative check never
fires.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/crypto/mvsam/rte_mrvl_pmd.c | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/mvsam/rte_mrvl_pmd.c b/drivers/crypto/mvsam/rte_mrvl_pmd.c
index 65a63c9d62..4ac9e209df 100644
--- a/drivers/crypto/mvsam/rte_mrvl_pmd.c
+++ b/drivers/crypto/mvsam/rte_mrvl_pmd.c
@@ -1117,22 +1117,6 @@ cryptodev_mrvl_crypto_create(const char *name,
 	return ret;
 }
 
-/** Parse integer from integer argument */
-static int
-parse_integer_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	int *i = (int *) extra_args;
-
-	*i = atoi(value);
-	if (*i < 0) {
-		MRVL_LOG(ERR, "Argument has to be positive!");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
 /** Parse name */
 static int
 parse_name_arg(const char *key __rte_unused,
@@ -1170,14 +1154,14 @@ mrvl_pmd_parse_input_args(struct mrvl_pmd_init_params *params,
 		/* Common VDEV parameters */
 		ret = rte_kvargs_process(kvlist,
 					 RTE_CRYPTODEV_PMD_MAX_NB_QP_ARG,
-					 &parse_integer_arg,
+					 rte_kvargs_handle_uint,
 					 &params->common.max_nb_queue_pairs);
 		if (ret < 0)
 			goto free_kvlist;
 
 		ret = rte_kvargs_process(kvlist,
 					 RTE_CRYPTODEV_PMD_SOCKET_ID_ARG,
-					 &parse_integer_arg,
+					 rte_kvargs_handle_socket_id,
 					 &params->common.socket_id);
 		if (ret < 0)
 			goto free_kvlist;
@@ -1191,7 +1175,7 @@ mrvl_pmd_parse_input_args(struct mrvl_pmd_init_params *params,
 
 		ret = rte_kvargs_process(kvlist,
 					 MRVL_PMD_MAX_NB_SESS_ARG,
-					 &parse_integer_arg,
+					 rte_kvargs_handle_u32,
 					 &params->max_nb_sessions);
 		if (ret < 0)
 			goto free_kvlist;
-- 
2.53.0

