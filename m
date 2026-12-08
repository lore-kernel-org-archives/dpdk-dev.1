Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CAD606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LDZcOs8R
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 510EE4069D;
	Wed,  9 Dec 2026 00:04:00 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 6C6A441153
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:03:58 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0918f9e6cso1566375ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771037;
 x=1797375837; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=71Ee5dh08LSNn3DVFcN+ephV7ntOyudXVokNb70cmAs=;
 b=LDZcOs8RH65dzcza6YIPhV0OcskoMGAprai0idOOOi/Xbwq+z4QE5Vx3RxF/NEZM7X
 krQBSUbmBOyaEW4LBenAFrOshZcNwdKuweEAzAYIEgfgYLP1o9SqfKxWxkidm7ty6VzB
 FbPzGWo/pb3ICTgXvjjCXR+NSoJIN3qtspPv/bX1rlpr2KZXdSXET97yCY5VFXXEs/CL
 C16PuaT1FlgmorBsAlC+OC+U2kgpBh86IOQrl6BLkZZdUMrZgEkm9FthdJ0Uw+MQjxd7
 ytfKwOTbWY/2P/vShx51uXe50B0GICyjWMswTIh32MEd812KB/jB5hZfLGjQkcN8dQy0
 8MAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771037; x=1797375837;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=71Ee5dh08LSNn3DVFcN+ephV7ntOyudXVokNb70cmAs=;
 b=Ha6HLVo5uEn0v4Ty+GglytbkPQTu1K68elY6gvsOMSEkta6skajrVY2XQx86hnMh4r
 EPa2nKdIoQ0OHga0lJub6VbE4CTa/cfMxXmyDbntkID5v03EPr3vtBtr3t2KZW4dUnps
 Exnf2dclPFHInnnl+/G7HtaH5Qg0Tk+LUBgLu2SXOlVtg8zOvt9XQJI055FBUCfkfeSn
 SUn/6Ci2gnCueo4ANh9o8X3CRROeIJoRt2Sh6PsY3/hCCBDnOc5s2TK/dclCsquaC7sy
 EJhvigNpgc0deJcNRjyfgfr65JnmHC6eCdTrr0ldFmsXzh/HMgqSTwv/qCuzvhkKksRs
 RSBg==
X-Gm-Message-State: AB4q+uGj7FmLEBVS5CvbFkybEf8mIvv2vWrYEHNcwlpwOPQwjlJhbjvL
 YloWHoKPDrgEI5YMbM6nBhkAWLYHhE0+kLAvmmInlgeRJmOkkBpv/S7Mn9PGMkOGbdlLBE2LRzK
 0iXEuKeg=
X-Gm-Gg: AZFdTZd+Jjkzm9Km3pb8g/I6/CZGAT54QdhBO4JZoqtXYD5Bgq0BV0ePmo8G/Nx2APH
 4liGLGO0ZW7pqTHD3O4q6zMeCzlX/B3WoiHFToxrBFoN7m0gSV2IAGKTmFGD7VqrqCve5PdudYq
 H+DlkwLrtgNI6mcFoMIJV0qISHyeCvbipfnmlWM2Gq45zq6U0KBh03uIrDj6M17h4a6gZyeWEaK
 iJmYiYuRML1RIkhXqPYoTxwgI2Aikk25/nErdbwgvu4BK/AEt+i+8UR1/Jlj9bJviqhHPnwx4Gu
 g5vTrW8Spc6UtHwx2XlaTDkw2HhFsJrqD2SXqyP2rpSHWls1PGBGI/P+wXFQDzCSAxVJyN1g41w
 0hdKqU9bKT3q0BmOLVbMfuNqJQas/+FNzw66yRxUCFUDXMy0o3VF96/qAzihF7g8hVcEFFKpdHf
 NAaK2e4r9xUs/pAee6Docv2VMYGhhnFl7IaTJ9YQF2hlVDK3uhJTGHJijRKQAyHWaGEXHAognfC
 L77N0o6h7fKjO+iSkPT3NejRkT+YW+aJaM/X/boZu10sevLe3MIs1lrEhIHNytXSNiCrbFMRXj3
 tJ6Gj8HbZXmojFBfx9W+OgWNILpzC+qJWWdRjNqSYYMMMqIBeRBzeyN+rm8Ea5JHmI0wON/+/ws
 jq4hubxJsnpQT2Q==
X-Received: by 2002:a17:903:298d:b0:2ef:d46a:aa2b with SMTP id
 d9443c01a7336-2f42c538a63mr8380865ad.38.1796771036453; 
 Tue, 08 Dec 2026 15:03:56 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:03:55 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Nicolas Chautru <nicolas.chautru@intel.com>,
 Amr Mokhtar <amr.mokhtar@intel.com>, Ferruh Yigit <ferruh.yigit@amd.com>
Subject: [PATCH v6 04/68] baseband/null: fix socket ID parsing into wrong width
Date: Tue,  8 Dec 2026 15:01:48 -0800
Message-ID: <20261208230338.1352062-5-stephen@networkplumber.org>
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

