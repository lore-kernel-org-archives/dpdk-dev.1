Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EAC606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OA8TOLkw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8E28040E16;
	Sat,  5 Dec 2026 07:26:04 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 0829440E13
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:01 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so954779a91.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451959;
 x=1797056759; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=OA8TOLkwnq3+qswqeFn7Zpo7uxdkcEmAEJcmzE8qgpUqaxl940+EC/jShcPdHcQ2Eg
 qnmgU0s6kZPHcepGjWZDJe9AzDAugfWBmWtNkTDJ4hSwvLl3eXhFwzIGb3DB+fvNL2D3
 PlpCWoyhw13b5ZA9rpFuGGDN2AyBGVIn7gCIzUsiMWdvk48lFh2wG8F6OpEwK2Ut98K7
 SSxknU6XUvMgMeZ0C4sUcJMEi4x3SO2zAJ1j6eQpx5wThUyJbPUqPCY1bRYznS92ReXX
 lmGG2V6DUar9trowudjjAJRqZ/6ZK8knHkl/QO3EcHwoQjhPJ6sPMrdWXmDDZ/LWu5U6
 AIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451959; x=1797056759;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=eJCPuC7ugDHICJDtED+G8ejnrloqgXGa+Ye/ycXGbhATEJY8rd3wGsm9HE3n5CNHMy
 Loh371YLqpS7gUbmdxCCAunEoZMyV7xzBK5Q49YiX487xLg/P0ENJo5Wtx3AkK1M6Nd5
 rCK/gfSwlh7Dx3NfJKu418pnmUEAkQuaxrU9yj1AebUgpVTFANY5b415/OU2RycsRu62
 AJo/JRRIUzSrVGPHFJoWZuSNa+92+VV3JQ7UgZl6uUEp/MpNf10SSnJGMNbrBOGorB9l
 u9sNmr3LZZouy3I1Xjf7NMsPH4FVCA0sq9rkNP/SeScqhabqlOcagHsnkXcKC6vpjY5w
 zj5Q==
X-Gm-Message-State: AB4q+uFVKDarZdT14HziHgYYCuQtjxspcDRymIrIEMvxASE7JQG9BbAz
 At96BF6e4lpQi34LFXNdL0kxtsCCV2O7nuY4XtKQ1zPMaTkPgjX8llPhHAMxDv9KjycEEfB7CL7
 0CAU2
X-Gm-Gg: AZFdTZc/+MVY+mU4moKEqxOW9ZjBd4BSF4p7k0IzfJPqYyMKzw0MlWX4OVdYOsoZ2mm
 u/gKleiyq7u3m8Jxx9hy3LMyCtrjfs+SIKaBwng5vuJybzZoG9ff80AyzsEMi6hDKbRQVMefm7T
 wLrw33gaMLrmlTEunZgElQvRFVVR/U2nJQu0GBn2ROMlA3gif6sjED7mdlhoAp1KaxhM/aiannT
 x/vv0EbihMuWt6KH/JOvnoWYoCV4Zkzfy1WwhV5oZemAvqLzhFnzXD+xsDD6AQPYPkoEmZRKUtw
 FOC92w0jzPQEL72wMN61IjMLZjt+DjZx4Q8b/020Kk4JjS1KwxFHZdkbiuck2nDrFabfWfKfxdv
 h8Vw0raiOqOhX1kfWBY9atvRn/uiSbFZSTToS4TJ7NUmkf0xSz+4CRaw3K7lsw3sqKVKl+GbCOt
 Yd+LmCdK5LlUHF32ydti/8KKQ9n/I7Zn9xE//4hrXliyVynkXk2VQAypdAM7FZeihKhiqzZn9h7
 N//XAfbMoFeurQj5gLgVT0cLtb3hCbSQRszk2gl9EWbfX8m2XcW+pojju79k+s7QNon13+DNm6w
 czBoWpQEZKEEmWf3HkmGav287XT0Ou3qRlUWxF/kZuPIpIw8BCdXpvMO5/sPJSq+DsBZ6Tftg2V
 NuNLPqHre8hYBHQ==
X-Received: by 2002:a17:90b:498c:b0:3ad:6090:a189 with SMTP id
 98e67ed59e1d1-3b5e0699789mr4057327a91.45.1796451959520; 
 Fri, 04 Dec 2026 22:25:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.25.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:25:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Nipun Gupta <nipun.gupta@amd.com>,
 Nicolas Chautru <nicolas.chautru@intel.com>,
 Akhil Goyal <gakhil@marvell.com>
Subject: [PATCH v4 07/68] baseband/la12xx: fix devargs parsing into wrong width
Date: Fri,  4 Dec 2026 22:19:44 -0800
Message-ID: <20261205062551.19553-8-stephen@networkplumber.org>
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

parse_u16_arg() stores through a uint16_t pointer and
parse_integer_arg() through a uint32_t pointer, but both device
arguments are 8 bit fields: queues_num is a uint8_t and modem_id an
int8_t, and they are adjacent in struct bbdev_la12xx_params. Parsing
either argument therefore writes past the field and corrupts its
neighbour.

Store each through a pointer of the width the field actually has.

Fixes: ee36ba0f3042 ("baseband/la12xx: add devargs option for max queues")
Fixes: 915cdc075dba ("baseband/la12xx: support multiple modems")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/baseband/la12xx/bbdev_la12xx.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/baseband/la12xx/bbdev_la12xx.c b/drivers/baseband/la12xx/bbdev_la12xx.c
index 1116dacc4b..56fd255591 100644
--- a/drivers/baseband/la12xx/bbdev_la12xx.c
+++ b/drivers/baseband/la12xx/bbdev_la12xx.c
@@ -913,21 +913,21 @@ setup_la12xx_dev(struct rte_bbdev *dev)
 }
 
 static inline int
-parse_u16_arg(const char *key, const char *value, void *extra_args)
+parse_u8_arg(const char *key, const char *value, void *extra_args)
 {
-	uint16_t *u16 = extra_args;
+	uint8_t *u8 = extra_args;
 
 	uint64_t result;
 	if ((value == NULL) || (extra_args == NULL))
 		return -EINVAL;
 	errno = 0;
 	result = strtoul(value, NULL, 0);
-	if ((result >= (1 << 16)) || (errno != 0)) {
+	if ((result > UINT8_MAX) || (errno != 0)) {
 		rte_bbdev_log(ERR, "Invalid value %" PRIu64 " for %s",
 			      result, key);
 		return -ERANGE;
 	}
-	*u16 = (uint16_t)result;
+	*u8 = (uint8_t)result;
 	return 0;
 }
 
@@ -948,7 +948,7 @@ parse_integer_arg(const char *key __rte_unused,
 		return -EINVAL;
 	}
 
-	*((uint32_t *)extra_args) = i;
+	*((int8_t *)extra_args) = i;
 
 	return 0;
 }
@@ -970,7 +970,7 @@ parse_bbdev_la12xx_params(struct bbdev_la12xx_params *params,
 			return -EFAULT;
 
 		ret = rte_kvargs_process(kvlist, bbdev_la12xx_valid_params[0],
-					&parse_u16_arg, &params->queues_num);
+					&parse_u8_arg, &params->queues_num);
 		if (ret < 0)
 			goto exit;
 
-- 
2.53.0

