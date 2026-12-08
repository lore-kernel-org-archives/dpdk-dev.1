Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1EE606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CRUz2M3K
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5627D4278D;
	Wed,  9 Dec 2026 00:04:04 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id D19FB427B2
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:02 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso2493855ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771041;
 x=1797375841; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=CRUz2M3KfDIz//0XkV+3IQ9baJcm2Yl6nP+yQOmNBdalHfykdMOR0HBwuoL/eEUQbl
 dBgpDnTchd1HW/3lpZbGcCNrC5vOY7RCSO88YER/RVBWBSuJdmnvQb6Zx3ybwMHkPwR0
 VVBCU9PM0+16rU7OTcgzIIAnm11X4ucX0XdLwv6YGiAc+1p+ExMed6trOMyeTpy4lWIS
 L/fUGTeES2h01TnWyOI3iDQpa2yO8TYo4sc+RHdvuGhnTjIlPD34CEZU4PfMoqr6KZJC
 o59wDbTnj9vJD3TYZQsEzAZATs7Ml3QCalb5uGWalA9IQ5wZWQ7JsQK5xIHnkwX4WQ/A
 nmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771041; x=1797375841;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=JyfmA4WLa6PHR+M5Sze4iA8OCD9YsIYkGMDGMIjzOZ9abkRu1m7ahd8cqMQwfFFUWX
 7EVbtOz+70womOtMNl3NznsF5DGjSdPtHG8tXzrlPKaGStCbwBNlSdhenKGApoBdFJ3v
 Tttx8ZWjBN0g+S13jF50Kp5YU5V5VB+rjEb4ylGO9hwJEolH6DHdziFpgwVALqVKDizk
 t8It/JMj8NQazaWbrB7fn+65oyKuBt1O93wRpkrz6EFMLGLJwDuawOGydhFOIXmAITH0
 wTBSJq5NU4Wy1oWStOwTouCknL9JL85KVdXaeYNe3fkDsCU9p6hQDzmZqEOzFNNb9GcH
 fgsQ==
X-Gm-Message-State: AB4q+uHXJeFqD28E3ClpxFM4Q6/dO9oz+/OwYMraiQs/+V05EmDESpGm
 Hz/4UK/64j6RZpJnL9JA53rmuBcFmcGKoZZkeMpVx6JJ4Rw05p7F+GM9tvmRVyx8nrwHpacwPqQ
 o8a+yr/M=
X-Gm-Gg: AZFdTZel9NDn2caaH27RGhZVPUYA29RFcjTR00nOcldkINDm+vbWiwVUp+lN+0spWk6
 4pNgwDN7Q/Mjt4FvXn6je6HGRAa9IDjioqUb1XmH2bhNGGhctlKl1d11JTg1jsuf88t4n8dXzpt
 KRA6+r2lgMfQgF9KDE1A9n6RZ05LBhXIsJUEoh91Y4vLrOjUT5RQj/Z9j0K74+M4IBWUus15Xqs
 y/fnelWTf3H9jqZ6MUSbOxBudfRp5eNAQsTm6xnOhWUzUN6ZippE3BqqmtllnM7HKviNthA78fK
 JaeVlSHSMuVUtKmEJ8Mq0fiOnHrSemSbwP4nCl0e+uYknKvzWwM2/n9f3kGMn1uYbD9pdPDIC83
 YrP8J9sqXyqq4wc2CZIaeX3i0rp2rei6/nELWwjIoNJzHBq7M8Xc6mpoaTe6wEac613JgSf8Odg
 kEg/LVNw8trVJOBYYADg69/23lwZ0LBo3HxctxE2SZYeb6w2HCBu8wZTaObXqszGD7RCjfhmMgn
 zdxibQ+j72o6DGbR97f6Bsfu+pV28kV+wFoWgGlWIDJTdR2Gr8oT0IiEKXeLLk5tY6otsH31CFX
 Jl+gLvi1qgUm8a8Rf1+VQypVU0VBL17v90lPqLRXoPSG3Ah1LADEKfc+4ira5sihQLTp
X-Received: by 2002:a17:902:c412:b0:2ed:3032:ec21 with SMTP id
 d9443c01a7336-2f42c55d1bamr5931125ad.21.1796771041119; 
 Tue, 08 Dec 2026 15:04:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Nipun Gupta <nipun.gupta@amd.com>,
 Nicolas Chautru <nicolas.chautru@intel.com>,
 Akhil Goyal <gakhil@marvell.com>
Subject: [PATCH v6 07/68] baseband/la12xx: fix devargs parsing into wrong width
Date: Tue,  8 Dec 2026 15:01:51 -0800
Message-ID: <20261208230338.1352062-8-stephen@networkplumber.org>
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

