Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC66606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=arxuxVF1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9D92642E44;
	Sat,  5 Dec 2026 21:53:30 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 1334542DF1
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:28 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so1169396b3a.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504006;
 x=1797108806; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=arxuxVF1vEQFvAAlejRUoCTplahqz7f8m07L95BRbZ9iAo4qEQ/tcDOgB+cN9NLbXz
 0I3pHzOFNJUcP06kyV3LKxaytZS8UAUM5ks5HOnaeoGEfB/BiKy9tx55JAkQFdolY/2j
 Bgl17QQ4Ic+1CPkcTl0O/QQGNNLSHFSYnSUgMea2D6Gsg6FmN2SgCh2RVHWRTaorYj0h
 us2XwVInRClRG1ny7eTsXsywPqMZJv9+FbU9XUxtPVKoNtH7myqCeST5GkGp7BlTveVZ
 3zNbB1s6Pvfr6cm84QCjyFmxWxffrc2bloZuCGuboehdmg24dpffvUTLyai4pR0IAEQ0
 5+Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504006; x=1797108806;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zjQxHwWra9VECMTF5QrFVGN7ypRQxN+ubNghPHmRiqc=;
 b=DgWNcJaoxAF1+qGRVPWF49MGeDj/2k6tr0L8/9R2KSlDtYoU6FVJBsEcksBdB77NUy
 /gKuGMqgRxywGQVWKrVV4AVzLl/82TSZGnc8UsbiEsuQ/YRin+NVcwruPk7rgVMCp4mF
 jnroarZm2A8eLf5xa4ppD87Pj7lJ1lH8B6J6XI4Li6VpVuVGmcKkLQDpZ2gFYOnND0jb
 5emiSF1EFbcz8wbfqdigr7Vg3IBXDDM4J6/XiUDfWGujNKALeY0JGwxOZ9qz4vefYZLF
 j7SuwRPXYHZFX6hdKSBbMqqNqRmrEBNbOsRA51D9zIt+mmwDeseQz128Bvzwn4pUdoSF
 a6Fg==
X-Gm-Message-State: AB4q+uFmw6MDAQiqzFs18o3at5ZfqykUJcdRtXevpL1r+6SS8kvhaiHV
 KWKXK3GlPAf6wWwtHDQFtk0XLHOvI7MW/GF96pE4ZU18Hvif5s7gd5v4AYqChQCQZLE7+uSFSJ8
 T7Msf3ZA=
X-Gm-Gg: AZFdTZdeeJVXd1qgqjE+juVdeqdVurQGgO9bFr59MIwdkjdwp8YD3l/WHE4RQOy7WDD
 AZkbN4dtmiuFHw+7zcFADo22FgP4xP27qV5R90h4AOlERKSCIrmo0BOUuDqGH/GH6IyWZTqAIbE
 v4D5lHou6DHPKYOsOaVnTDJGcxoxBrJQz5+1X9Mgf9QXvnFMVHcUFDktQM0iNTQAhXNB5yl6UMM
 b1EjsYC1qxJl3uv78v8oqFlrS05RoxD/7ooqsLRTm7gOkgTHQbT5sXwaB5B2WCIAj7ytOqmnmGg
 O2XKbTaeWhE63b+oEOzrsONCln0grNYNjk21BqnXGMpsfEy2DJFiet8J2xc+pr7FEEiWgqN4z+R
 fY7EGsyU+c87Mmb3qFwQonv7L7wFnY0z92LpZDIAtPbQPOWt8r6ZjRatpL8JieJ2bjbkhD8aG0s
 UxPbJMxbVVObOMM+3XVFsuOW4ivtfupPahCl1RHptEaE/Ryn7Gezh3+yGByFTj2vSfji8uXNLCi
 KaIRadEWfsacSEKpKWv9Xs3WCI0zU369F8O/Qf3vgWJGsIjBMMtka/l/D1TXquLVJqi6oUCK6K1
 ffWsQLxIsog6tEBmUvW0ljeXIuvI9J82XuPzrn8BrlqEwpnqN2Iy0OWVURHvZkOse01a
X-Received: by 2002:a17:90b:520e:b0:3ac:36c7:c144 with SMTP id
 98e67ed59e1d1-3b5e064a0a2mr3542521a91.28.1796504006552; 
 Sat, 05 Dec 2026 12:53:26 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Michael Shamis <michaelsh@marvell.com>, Liron Himi <lironh@marvell.com>
Subject: [PATCH v5 54/68] crypto/mvsam: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:25 -0800
Message-ID: <20261205205221.1131118-55-stephen@networkplumber.org>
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

