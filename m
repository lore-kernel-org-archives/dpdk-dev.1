Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75373606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=apfBhQxU
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 407B742F3D;
	Fri, 11 Dec 2026 19:49:15 +0100 (CET)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 75D3142E83
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:05 +0100 (CET)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so948508b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014944;
 x=1797619744; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=apfBhQxU06txaFp3XVasRAM+wTiDn3fKk5l04TEXZHr3NfpVHhcaCQgZ2VOtOAqykj
 H+ud0WeVr19uBkGmNDGygoHdKxGb7TA92ErciXNZuPZ94HmBHaQHfU7hbfuDlfzxTHjZ
 foPsWI7dkUmjuBTzX1aWald7EsBqZ5icwa+kzaj7HE/+3DxMlTqzoyto9T2Wh8mO5j39
 9WpgWrMmZ5enc9b5AexRiE+C/YyjUF5K5YSNCTTzPPSHEag581V1nOV9MfMilYSXtcmr
 /RqzOJXNWqnIV4wYpLS7ZUmCiLZRm0dFNGOsuPeLEqYkhktLFoUSjr+zIt8G499UF1ZG
 cZsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014944; x=1797619744;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vx1N6feZTIt74gHbhxWk+IAt5Y8fW3ihe8Md7WVNuw8=;
 b=yuyXTatCjj4tmSSq/HpBJDXTOvnot23KYvByW9AqFfM4xNAxApVDwCr0SuYfxu8zXL
 s2aIlM5w0ZxsoxyCShQkONR2F4s7iy0ut36Y4hWVEaKeXN8k87XzzN4ymWmQyIgB9VXb
 t9WEzfe8btxOu11CpRL+2i7ogd0xsVewhUZ7VAQvTB5rQh52js07PbVK1snEH5Qss6e6
 bctQZ4JOZcZSW0J+HfDWGiLxkdsPjTPjUxDMaljzbD8XdiG+zjAQVzHKL5XMsfD3CYPw
 RD0om7r38jQCY7KF+g/tlMMfhGchqX/XzcpnEY98opkFAMT03njmCjJojHyZe27lfbdB
 WtWg==
X-Gm-Message-State: AB4q+uG59mVPvaTaysC/48qKxS5vAljKdgfM0ARchzdR8VQ57cLOnhy5
 Qfe6ZuGlILrV8pGpr4RPveigoyzz8DovN3S71CCZkv30q/aFkA0ZobdvrTNqe70z89TIwCqwvmo
 GfDkcJpU=
X-Gm-Gg: AZFdTZe/mUrZTZIqQqDlONYPpMCtn7Eu6zUlKNfKem/xn9ghpeYQIh0CBvbmuk50xmo
 gGKwDKNSBQXYORCQ6CzTObL6PtlluHez77rMh8UVZ7rDCtSmjXEAOt+9DW8JaStupuHpdSQI3Es
 de96Asq7TmimXQbYQ6TZr3fiOqKen7d0V699RSQrhT5puAFIyrZgPZZ8+Oh/3pV53aBPC/lFYAe
 HDSvRcMsk5LlB76EkPTC9Bw9SiFeQdm2nL2vgq8wOw3BRSY9EcS+BZtc3taFwAx/H8yn6++BUjM
 aFa20ZQJbTly52fWLa4TOKDktb7PndhrNJyFe3GuFzdDiFuTxNpn+VtRshTi4KtDqz6Lmuh1ktg
 qgaSKdcnMMUD3myjTt4mJuXCi+WMC6yVplRY9WLw+nzAGxhpSMMJIjMYoA0HyvgZdhXnQ3nd8UB
 0Gzx38YBq/AVYazALE7T1XaRaCON6wE4Y89siAs74ItwulSLZXb9cQhwt2YGD+z91YDR06zLFkT
 12Pu5SR9K8t1khgRup8pdphwHbzl2Iv2Pm1OECHgwTEVcjM1wS6Os1SteOWVYTPbaLGmIZ8cj33
 wF7TOZ0Z1f4dMPYEVnse/ylu0NHkjUhNG4aVnnBIyg+O4GC1WA1XigxpL0HQU9uR2w6vSPV0a9f
 NI4s9hEwUN7QQ/w==
X-Received: by 2002:a05:6a00:2da1:b0:8e1:9dec:a1c0 with SMTP id
 d2e1a72fcca58-8e7c942b01emr3519581b3a.49.1797014943948; 
 Fri, 11 Dec 2026 10:49:03 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:03 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH v7 39/69] net/octeontx: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:54 -0800
Message-ID: <20261211184829.1063545-40-stephen@networkplumber.org>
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

parse_integer_arg() uses atoi(), which cannot report an error, so a
malformed value such as "abc" becomes zero and the range check never
fires.

It did nothing else beyond a range checked store, so drop it and use
rte_kvargs_handle_u8(), which both validates the value and matches the
width of the field.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeontx/octeontx_ethdev.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/drivers/net/octeontx/octeontx_ethdev.c b/drivers/net/octeontx/octeontx_ethdev.c
index 17c40f5708..c36be6e2d8 100644
--- a/drivers/net/octeontx/octeontx_ethdev.c
+++ b/drivers/net/octeontx/octeontx_ethdev.c
@@ -65,25 +65,6 @@ RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_mbox, mbox, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(otx_net_logtype_driver, driver, NOTICE);
 
-/* Parse integer from integer argument */
-static int
-parse_integer_arg(const char *key __rte_unused,
-		const char *value, void *extra_args)
-{
-	uint8_t *u8 = extra_args;
-	int i;
-
-	i = atoi(value);
-	if (i < 0 || i > UINT8_MAX) {
-		octeontx_log_err("argument has to be positive and fit in a byte.");
-		return -1;
-	}
-
-	*u8 = (uint8_t)i;
-
-	return 0;
-}
-
 static int
 octeontx_parse_vdev_init_params(struct octeontx_vdev_init_params *params,
 				struct rte_vdev_device *dev)
@@ -109,7 +90,7 @@ octeontx_parse_vdev_init_params(struct octeontx_vdev_init_params *params,
 
 		ret = rte_kvargs_process(kvlist,
 					OCTEONTX_VDEV_NR_PORT_ARG,
-					&parse_integer_arg,
+					rte_kvargs_handle_u8,
 					&params->nr_port);
 		if (ret < 0)
 			goto free_kvlist;
-- 
2.53.0

