Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0394D606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WX2rGcYy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5548A427E0;
	Fri, 11 Dec 2026 19:48:43 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id D048B42DB0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:37 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8e1e3569cf9so585240b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014916;
 x=1797619716; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=71Ee5dh08LSNn3DVFcN+ephV7ntOyudXVokNb70cmAs=;
 b=WX2rGcYyDc32/excCM97FWwW1t0vyiWxjd6VFxmHhXo9IFmy1skSZO4q+Ltlw5+ytJ
 ZyaPWZGO6/3GeT9dmogy49nyCmL2ie4y919IeHQafzVbcATz2uFsSZQtZ8QfkiZ4hFRW
 d8cjXmVBxNVjcOTuiqrYYkdouPcpBAtmb0BoTe2RnnZA9vhy5XYQC0XwXM+QCc/tvKOY
 vb09Vw6Jo165jKdhEjl1eC2OemyMSyb/0lkCXQPpxKWOR/mOxDyiPnAq9Ox6YyR7olIQ
 mJSki1BMa/FMNdg1R/rL31ToRXXesiliG8/LVB+xg/nZbTJ/jZ1zeb83VM7x1XBNO+va
 YT/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014916; x=1797619716;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=71Ee5dh08LSNn3DVFcN+ephV7ntOyudXVokNb70cmAs=;
 b=jqXAQ45k8Zr4UTV38FPcziDH3WacOq4rpjMcqklOtsmEH3cAatTixB2Q9mUH+Kvblj
 JLM93ZcxvmuaybksMcV90z5Np4rktXN/lpGmnXuopgHKra7ZIalaCwelKmiCxOjoNb+O
 5mUkBM66+id0ZIYwLIlp7Y77k3cG9V2iFB7pJmpGSdt/LK1YjXC73+Fa+dlubj3PTWQa
 edK2qSnh2yGGJJ8PeFgaIpkv8VOwwLREd/bW4lsU7B+z8I8PIb1Lbg1mxgJ1j0Py3mIL
 Nj/gxLeUSgywPEG3t3EqFDLlTOvD/JGCulcwOisdWYqU+OCleiXt79JH5cG42QjvDJh6
 KUFA==
X-Gm-Message-State: AB4q+uEiDk/svmbNWjMrfIhV6hkBGaK8ozwgOmuHXZ4uK71dJlEpuvIm
 AQzrJ9a9Ishzz5eIg1Yv+c2DFxjotgOry3NLdrNUXcAXsY7Qxp443UYyhRg30LXNjWuNAzg1jI9
 qcj6sm+E=
X-Gm-Gg: AZFdTZdCg/4/TR/pX3gJAR24mxlXofjiUQUt6ZGChixGAR09sew+eFe7h6KQ8SDUzj0
 XwQqr5qK7rp8dfwZH6mrRBIgAmTuzz9ciOGbQhHtWzVncEDoxWqGzVGLn9i0kdvk9/h29p2IhGX
 qG5k/Bm0S78cVh2T5osm9CUH/JAMsbSxWBj6euitiXmIDx1PArYmTZaBUHzmabR7TbEEPoZRuom
 c5NR/mEuiuoKo0529204k9VAWW7xktcAgRKgToAkN556fDNnFq/DzmS/nkuB+7rgYglMP4ivH6t
 Yojuxszf8HCRdQ+BBI8MVjZCKaIEsxzRGeZyz1blZWMCXG6EGNY8Nl2qEUOJB4d4SJ35PEFWeu4
 +1zKkF78WDhO19jgRXjwnqK4yrWZuA7M6joFtaWfVBrvyoYxhAsKAdCK7TVTwX4qf3fcVVKu2Ra
 x+uFd/AhPFyqALEG4DRGLu6EQYaPoNceDK+TdkyMBtr8sHT436luxV8uTiANlwyfVKAN5na1W5l
 9lCvJnORAoO00QEdpTAzVli6ic6dL1SECRrNsW2ykrxAVLfPpojXrVunJcK6MsfEWnEL+Ab3YgR
 ofWEeYz35gwZwtw5B+PG0rdfteshJ04uJ4s4nG15BzChs7azX2Y52KnxuIF3hR+oyLDpfA==
X-Received: by 2002:a05:6a00:4fd5:b0:8b5:f313:9f54 with SMTP id
 d2e1a72fcca58-8e7c903c721mr4012101b3a.56.1797014916159; 
 Fri, 11 Dec 2026 10:48:36 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:35 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Nicolas Chautru <nicolas.chautru@intel.com>,
 Ferruh Yigit <ferruh.yigit@amd.com>, Amr Mokhtar <amr.mokhtar@intel.com>
Subject: [PATCH v7 04/69] baseband/null: fix socket ID parsing into wrong width
Date: Fri, 11 Dec 2026 10:45:19 -0800
Message-ID: <20261211184829.1063545-5-stephen@networkplumber.org>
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

parse_u16_arg() stores through a uint16_t pointer, but it is also used
for socket_id, which is an int. Parsing that argument writes only two
of the four bytes.

The existing range check also only tests the upper bound, so a
negative socket id is taken as valid.

Parse socket_id with a handler of its own which stores an int and
rejects anything outside -1 (SOCKET_ID_ANY) to RTE_MAX_NUMA_NODES - 1.

Fixes: 7dc2b1589440 ("bb/null: add null base band device driver")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/baseband/null/bbdev_null.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/baseband/null/bbdev_null.c b/drivers/baseband/null/bbdev_null.c
index d359bdcb5e..2c267b06e2 100644
--- a/drivers/baseband/null/bbdev_null.c
+++ b/drivers/baseband/null/bbdev_null.c
@@ -221,6 +221,27 @@ parse_u16_arg(const char *key, const char *value, void *extra_args)
 	return 0;
 }
 
+/* Parse the socket id, which is an int and may be SOCKET_ID_ANY. */
+static inline int
+parse_socket_id_arg(const char *key, const char *value, void *extra_args)
+{
+	int *i = extra_args;
+	long result;
+	char *end;
+
+	if ((value == NULL) || (extra_args == NULL))
+		return -EINVAL;
+	errno = 0;
+	result = strtol(value, &end, 0);
+	if (end == value || *end != '\0' || errno != 0 ||
+			result < -1 || result >= RTE_MAX_NUMA_NODES) {
+		rte_bbdev_log(ERR, "Invalid value %s for %s", value, key);
+		return -ERANGE;
+	}
+	*i = (int)result;
+	return 0;
+}
+
 /* Parse parameters used to create device */
 static int
 parse_bbdev_null_params(struct bbdev_null_params *params,
@@ -242,7 +263,7 @@ parse_bbdev_null_params(struct bbdev_null_params *params,
 			goto exit;
 
 		ret = rte_kvargs_process(kvlist, bbdev_null_valid_params[1],
-					&parse_u16_arg, &params->socket_id);
+					&parse_socket_id_arg, &params->socket_id);
 		if (ret < 0)
 			goto exit;
 
-- 
2.53.0

