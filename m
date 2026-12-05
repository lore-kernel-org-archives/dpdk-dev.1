Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F07606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Rd/AR9Yx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D776942D9F;
	Sat,  5 Dec 2026 07:26:45 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id BDD7F4281D
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:39 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f03920c477so15477845ad.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451998;
 x=1797056798; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=Rd/AR9YxxcrULbFCKj6Amr5DNfo8bJfqkjFmRSs/4rIjucVAK91MDFdWVSnXFBuuaX
 Go3kfR4bLZEjhPqjUP687kNAqzXWOAV49wclnavVWbXnsAV52tYi/rP+FK9Z5t5pgn6z
 ya64aEDeGYh44TGDrbkdNmCFAXbtTPgQ/zstS0+YijYk671SFT5wb08PgygisCtj5XFU
 nUjwlXYb5VzshuYq2rn5e77JGuPk4Fmp2TwFUgAfEOHcn+MBoOzMY3sQr3unTr5kHqYM
 DGnl2j78HvZ7wYhxJYpSl+zx4BxVHZygJpXKwDr5lC17NhuqLtdDy7XA9rp6hX4kNC2x
 c8VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451998; x=1797056798;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=OCO5ywbt5LKuu/ILhNi0G7pemCmu3blcFa9VXkH2sFVir+5FKdIv7QT4dfXH4EYMk4
 60GDUDF9MQM2FRxSi+zxhQ98d6d6gYopx/LVDPOn85skqLjlTVcruLEm78L2+ozDhj7k
 I8bdYSgfeaFjlTFN41x66WJe/9F44BfrYXctpxT+8QaPIHayMEBR0gCRVpDVerLnoh8S
 dcWPmak2iTeNTRoKhLB3mRFLEJMS5In3gEsRRk5KiQV18pCH7snSdh4PvSYbHC0QPNuy
 89aakFfqvjG4UXKFoYdkfnxRX6X2v6hcGsWH41wr2nPt71oFyRgViHiXERAlZuGS3gxh
 9qCQ==
X-Gm-Message-State: AB4q+uGZioRoMeYuvGyY4Rra3jp05bAUlMXcpLO8vsMiNNLUaVupPmQC
 tjPyllv2vWezuFwjFtXaROE/D40Y519sCv4H2trG2dMdgIon/GC2DidikNh5h9UIvreajUWIGdC
 qk373ndg=
X-Gm-Gg: AZFdTZeomptkK0Q2B8GMVrT66uif+6mkNzD2iXNU5eGSUje8gMp1fhzQ7RWAo348/FD
 T8LUjoox2nAauNmSrZOxA9N6FUCR/MTGBszy36OUXEUagHlw+UFxJHUPNX4xe5tb04WEP2nZelx
 L72n62VwT3stMasysrzX4Wo8pC6J0A20uI6nWNssdmDWtPNi7JGAemQCEE6ZT5dApfEFwZ8PkG3
 M2y10uE4+ZP/MEmpskA2WJGCtVHWuU5VGwqrogtCHbEPnobpW+mK/vPjPO4qtvww76dSFJFMFAW
 5SfMxNZwth/0L6z6dpkeIJ3JWAphWC14KWy1qrPptQobKIj69eHWGSTlTudQx7fg71E6MQb6qSU
 SZT76GaG4pdEY7Gq57KDjzWwgvnLuSW1gna3UHBSUIKyNBHjLrv3qfJNTmGzjTMIeX4+6RLjVKG
 7BlLPptoQRUBiICp7V6AH/NUfjz4aLYT9MmMSGSUx3nRLAcWuZYN8T36PgczhkpmtTRwqRlZ11i
 +r3uYI07KcoLqSzj6A99R7v+cyWHhxFEG3fiyTyJkbz0MP79/y/Rvx6o2yJl/eLFJVRnMBhE4Ki
 cJ6TEr4FZ1TNhDy8+0jwx7eQwsZk9g15Ic/+yWTSoNf4eJFm7TieBSxUnbtNN7IJGiGz
X-Received: by 2002:a17:90b:2ec4:b0:3b4:fa58:73d4 with SMTP id
 98e67ed59e1d1-3b5e069f22cmr3751057a91.50.1796451998280; 
 Fri, 04 Dec 2026 22:26:38 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:37 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Michael Shamis <michaelsh@marvell.com>, Liron Himi <lironh@marvell.com>
Subject: [PATCH v4 54/68] crypto/mvsam: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:31 -0800
Message-ID: <20261205062551.19553-55-stephen@networkplumber.org>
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

