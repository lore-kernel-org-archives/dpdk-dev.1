Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF02606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EAprEsYf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 244B140E39;
	Sat,  5 Dec 2026 21:52:34 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id 4673640BA3
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:31 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b5e015ce05so1385353a91.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503950;
 x=1797108750; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M0aXevf/m053aCjnp2XF7NrRT3u4bVXDZIg/H4VPNZY=;
 b=EAprEsYfK6fkW0qpVvORLZkNX1brDnAGVWfPhwgYK6jWlI8657JIzEWln7I0O8aXlb
 iQBLMD67hAHJK5x2hEZTpNa3aUzMGRbHL3v7qJDc/fx6nGnq6GlJlra+JQbv2X+x89K4
 7u8uWnw9fZj/wZRR9uE2yXl4QaSKm4pCA5shz+ZlMpwqo8sIF4sKPsX/yetISvPXw8wW
 LWyI7OKA+0oRBp/BPZJSQ+hSI4NKBxFW+BRqiDsUOCQQHiIsBPZQAeCYEitQVs3kX8hT
 FjO1/S5rHtNGWU7/i3ZRxOcp+rJXvFWYHHIQaTGWNczKaVA9WCBup9NXaL5QpOkCL/aV
 AxJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503950; x=1797108750;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M0aXevf/m053aCjnp2XF7NrRT3u4bVXDZIg/H4VPNZY=;
 b=TE1TV4MlSfNmhkgRCUdE2na02b2XNvld8Lg2qS+Et9onzlSOAhPOuCne9QwINxtRyr
 147PtoPPFAenYnRbtXlZYXhWwseix/5zEXWcm0rq9aBvs/sW+DEGONi7rrCAtAngrZPE
 QzatPNfYFsSEDE9kP5vUh7/L6GAFdBFxaCWHalZMyktvpx591IAGwkDJEdu3j8q2pSIO
 ltg02coNl+ckiuxT9PGK0f5/dVyt4HMcxx7s3oWexdpfdqWhafHDKDM735ktZ4GSiA18
 ujSacWHBn70Pbwug0IWVZg0VJxTb+h8YmE5PsdMWAM5pCnER4cRxsjayBpDDRnvPl+LI
 n5GA==
X-Gm-Message-State: AB4q+uFAWUOC7KFXZzoHQHeD3mL1FkTQwgbTeO3riDrjw6NQmg3ndPQq
 HdnjlbqMkwm1yI/2VY0ezr9YcTxbBbb4ldGaWzboBuTdqNUA/ebJQr485UVwvVXFG/m5R5NRO4l
 5JnRNH0A=
X-Gm-Gg: AZFdTZeo6HXLxKDE88JyvDQXjP829PGuWu26Ug/qCOh6AkTKuSZ2joAEsUXN8uH4SvB
 0/h8IQk+xiawnD7E7xHsxZofZZuQsUk66y2zlHfOJ9zN6iMYXi0Na8CBWZUUQlpPwhmz0l+9C/W
 r40RPdx08pW5B4u0yCJikA+Xq4fXu00PgTN6+hGIzKCanpE44keottEF1y1qqetoz9d3UwHTbPK
 ZPDPKUu9rrFteJQWAc6BUdqo5/jgp5vCFLuBn9UwrfznnizVtBZFBbgY63pKaJBPP/1K2F0hUiB
 gIPKH0RwR+l2B16mJ0kKJUHZEixrA1AvxIrHFz7LaBijxlUkvvwpzwThM+C3rzYr3XnGZAfLNXH
 ICE42AJAOoXwYk9iDfiwYGzetjTHC7npt2jH8huMTSUFtVRb6NMcKvOeRaYxxwMNybdz2bdXETj
 IfGwsWlgI8IStY4ukOk7QRkA7sykkhegBjXA8ZYgRWgPDv0V/fs5+rUgSHnNS5gQnVW24L6755M
 t8WsDO+M79/VeOxipsdaEiMJAHCsAMzBndSo7rI6zPYZBjbrO3rGtM+qnIg6lLNzgH3TuWRkZYt
 dLd+uuaSy3OdN1T1Bm1jzuIFIT4PSxAEeAIAAvPu5/WxZjUinfCX7Li72ZK55eyDPglz
X-Received: by 2002:a17:90b:6c8:b0:3b0:a757:4f85 with SMTP id
 98e67ed59e1d1-3b5e053b59emr5194821a91.2.1796503949691; 
 Sat, 05 Dec 2026 12:52:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Nicolas Chautru <nicolas.chautru@intel.com>,
 Amr Mokhtar <amr.mokhtar@intel.com>, Ferruh Yigit <ferruh.yigit@amd.com>
Subject: [PATCH v5 04/68] baseband/null: fix socket ID parsing into wrong width
Date: Sat,  5 Dec 2026 12:49:35 -0800
Message-ID: <20261205205221.1131118-5-stephen@networkplumber.org>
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
index d359bdcb5e..ec93c2871b 100644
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
+	if (*end != '\0' || errno != 0 ||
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

