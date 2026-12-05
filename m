Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE006606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ofD1YV6g
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2C19F427C8;
	Sat,  5 Dec 2026 07:26:35 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 8EB3D4279C
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:28 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso975146a91.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451987;
 x=1797056787; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=ofD1YV6gNsHfba0mmaaTbqjfRupYJvHq9lpzs+A+ipqOFg1R71JGKaYbHf/T+t401q
 ojHZrYzd9VHllJKmrYJjeKNQaIWf+UcobKgAgSrvrw/z/sNVkC1ITln8Y2wZw8HIvvot
 KdRXw+xQCd0ZmhNvuJGyrEkNDHKUP6RkoTvLbIy+2wHUShjW6D+yPR2wSvOTV6cmqSTC
 2C973rIdtqQBDiVGuocfg4snQucUG59JD1/VYYVgrAaT5mVSYKO5uOaf2ezo9qbLZSvw
 OY1Fz5NP+Rss3zcC7BrzPqt/ddUBtmwZC2wsZzMOoQAjQ4wd7WsifWrEZpfpOZAGJwH7
 5gGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451987; x=1797056787;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=EVhBMMZcBhNKkKDitKV6125oYHYkvQaCSbbauPYGIEeBEO7bfmWFaC1GMDEvlKkhwW
 CG+K5E5FgT35cR+Nr40PNofE969YM+DMey2d7VzlPRqvU0J4z18/89/cu0MCyiM94Vue
 YKdYxhshF5O7AEDN0PDShwPzZfWwcj0YH7z6jXh7sJFs+0tsI7sl8nL33e8Rdc7V4qa3
 bk9pAGsOrr8GoaaTiA+JZR/nymtXo2qiG74IWBRUyrCMmBuBkaQ+OTGZ3OR9FFTxIRtB
 GaQ3KiKl/A1XLzhjDdfCfCmPkOhQvzPGRtkVG5eX4hrsh/F97GB15Oymso77lU+EiIi2
 NU7A==
X-Gm-Message-State: AB4q+uGlX42pLTnS5gti96sWrTcBuKab1ogOhd5+3kkmfWgUR/ChV1x9
 oTVHZMy5RlROoC63trIDh2OfN/nRGh/yA4FMdA12S1/SKsqlu8dX83Xm/FAzNarlfu2Orq2Zrj5
 XjAHut9k=
X-Gm-Gg: AZFdTZdj0Phw8bAHjVdWwsFjfY3wMDAnsRfJnx1oUCOhtEwoipWR8fJY+8T/wvUDn3H
 CDOPQa9kf/EH35+RtogIgblwdDb9Y6XHptpBs8TfePuiwjTzamxpEjd+yStCbfBCk69Fz7ENKAx
 tjQfzde4i9YTsClLWoVAuM91S7AJcutJT7Mb2U5qB8dvS2K6Z9w3gNfGLQwoKPKbKrcFbBiH2BX
 Pdlpw3TlP7jcyQ42CNV2dItWC919k9+E9C+SVm/bIE8DGa3zb3Hc82SFCdRL1ivYXBQLlOjmssy
 bRYTMzGnvYdPpxGW709JA4w+CZ3Ap10Rgpqvxih5ongGLyTZdwClJ2QAOw2Q9c+WnZ+LHtAm0gC
 FWRYEd6uL8J8W4fzddGVr2pUJObw1SWuBHFTpqIi8/ffEckfnr3NtyaBxYwqTQVTvQ1EOIMt/ir
 4DzjOmnhXTRYGZmkWw1/LTJGxmdvgX4XQaZsUJXK+kDwLCu92UbBfJoKd6UwRmPTVTlL7+Xsdb7
 4jQH6WBml3FfA2RKm8nsTmi+NupCzgH7rh4DyxpEHF705J0Z+9GzZ5ICvksK9g0UtkNdz4R/dVF
 Be95hWHWyzZHa9JXR9XYIfw1oDz8jR36Uvp8TisiLJGjoeU4i3sskKeMWs7OXdBO5zmz
X-Received: by 2002:a17:90b:4a04:b0:3b0:9a1b:b708 with SMTP id
 98e67ed59e1d1-3b5e06f12b6mr4113111a91.62.1796451987055; 
 Fri, 04 Dec 2026 22:26:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Martin Spinler <spinler@cesnet.cz>
Subject: [PATCH v4 41/68] net/nfb: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:18 -0800
Message-ID: <20261205062551.19553-42-stephen@networkplumber.org>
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

Replace the open coded isdigit(), errno and end pointer checks in
nfb_eth_dev_create_for_ifc_by_port() with a range checked conversion.

The "port >= LONG_MAX" test was redundant with the interface count
check that follows it, since ifc_cnt is far below LONG_MAX.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfb/nfb_ethdev.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/nfb/nfb_ethdev.c b/drivers/net/nfb/nfb_ethdev.c
index ba7c849a4b..f2ad831c08 100644
--- a/drivers/net/nfb/nfb_ethdev.c
+++ b/drivers/net/nfb/nfb_ethdev.c
@@ -965,19 +965,14 @@ static int nfb_eth_dev_create_for_ifc_by_port(const char *key __rte_unused,
 		const char *value, void *opaque)
 {
 	int ret = -EINVAL;
-	char *end;
-	unsigned long port;
+	uint64_t port;
 	struct nfb_ifc_create_params *ifc_params = opaque;
 
-	if (value == NULL || strlen(value) == 0 || !isdigit(*value))
+	if (ifc_params->map_info.ifc_cnt == 0)
 		goto out;
 
-	errno = 0;
-	port = strtoul(value, &end, 10);
-	if (errno != 0 || *end != '\0')
-		goto out;
-
-	if (port >= LONG_MAX || port >= (unsigned long)ifc_params->map_info.ifc_cnt)
+	if (rte_kvargs_to_uint(value, 0, ifc_params->map_info.ifc_cnt - 1,
+			       &port) < 0)
 		goto out;
 
 	ifc_params->ifc_info = &ifc_params->map_info.ifc[port];
-- 
2.53.0

