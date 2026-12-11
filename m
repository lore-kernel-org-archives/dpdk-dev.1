Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7609A606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YSDmRp+6
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 66BA642FDD;
	Fri, 11 Dec 2026 19:49:29 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id DD8C042F55
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:17 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b602512f9aso696168a91.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014956;
 x=1797619756; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2d5I6RfGs4ozcuWRP0apnYYyVJP+5TNX2DKnH1VeMbU=;
 b=YSDmRp+6PCm8qflZz1f2EGYCEbM4Fo5X0Nns0Bwmtaq0psGO327J+aqPIxtibniupJ
 KKKkgWjaDczrO9z89fLVTbG6Wg6zEv20rPCOyb+7bUniXWhRh+zTkErlKwvEADTdo3bw
 QUJ1MhlM9KbAp5X95nhRy619cYOkWxGJ0MOn1YemBaWQObKWHpbKM8M8hRng7IgiG6cF
 BE68O/ASarZmHiUoN7OoM+BH88GQiuvSmBHlqaxOKHNRupeMONFFkcAP3yuPHK7U99GV
 uvUjXjVbs/0JQUDy6L/fQz8YWwhFUWSS4L8GvsFIdM8jxegb943Guyukkuj4wesru+zs
 5G4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014956; x=1797619756;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2d5I6RfGs4ozcuWRP0apnYYyVJP+5TNX2DKnH1VeMbU=;
 b=mHE3IyTVz69JKbeOifmasrIdChAewswwHIwpIGLBuacFyGnIakeJ90I/wxPR7Jxh/M
 hUYHWrxTowbLruBWyJQ24MLYgzMBfvzMrVQE9q659aCJu2vu2xvUlj4JByhbi3ClLlet
 hKr1xgTT31+vllwcxOdINFDuKQJXcIAfty2Z5K1baC6CvakHy7m0Hso7U7dx3t5xRrrl
 xIf1hvG5wRXvkNB8IW2VDyZmTmVCSzgF/EFEnT/CpLv51W6bFGxJlzb4Lr1gjaZ8UeTN
 YmMyLpSnx6gJWyxueEfVn0dz6L6rxi7Cjmi+OFQRxR1trdgXlLCuZrYUNm7xSzv57fyd
 UnlQ==
X-Gm-Message-State: AB4q+uFxVt79/oHnCoT7XJt94kV2dq74Z8lQx04jUpIYpOKrp1VMaciv
 fl6ZR/POe9taEMLTgizsVuiThcFmPT7+7xr0pmfCx65RVb+362aNfBxcMIPL+DqYOM8/1GqhRtA
 DdFMndrQ=
X-Gm-Gg: AZFdTZcDsvGzm1+Yh+/kWg7CQ7eII26lbqGD4J0SAIJKIORP0W0uxITd568V+vfOpFf
 MgZA973yKkujJeWCHUzVWcc5H3M3hToHxTE7xFpUwsQJecDliXD9CwiBdrJhT6NyN/fz+BQvzcR
 32O3eidqFxupGKP6DP4QDCjirJ6Lx3hCXYVyd4LBkti0ao5e+VKRw5+4pvZ4LdnTq/X7HBGiEKH
 RlmpRfWyv4PVR3vc+RcI0bVupWQwYDAFP/NUv45jOQKOJkhd60hAf5M5rOa/vgSN1b5zoV1Vzpq
 Zt3LK3SPG8MhhuL8WzWTpu+lpAJrIEnLWZ12vm3CYX8h4s37fS3+sDdgqZMa/l7HUugh9zKlFtq
 zO5ZiY4LCdq4mU80ah8Nir4IF1SNJO2yapONHMDgyFlVN3DTjl+fjKDYMOUUyBqA8ZVoKLQxyLZ
 ieoHVB1B/5/73TjJC3xzl2Ehtx5LGXVdLqVoRklR+UnilWcnlxI74sirtp0QNo0LvayPX0GreYp
 lUSbJHw+P9X+6FRQs4T7nQVkwoyv1u8zzDJ9IMh2sLwW1BGce001J+I2nBUHnYhmj9KOp5hk86S
 qIp31utadRXdhOm2HqT1no5Ple4Ssuqvl97ItItiwU97K6M7IXJ/U+O8pL0BD67qpXRU
X-Received: by 2002:a17:90b:2683:b0:3ac:7842:bd50 with SMTP id
 98e67ed59e1d1-3b8ba6d6881mr2928083a91.15.1797014956333; 
 Fri, 11 Dec 2026 10:49:16 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Matan Azrad <matan@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>
Subject: [PATCH v7 53/69] net/mlx4: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:08 -0800
Message-ID: <20261211184829.1063545-54-stephen@networkplumber.org>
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

mlx4_arg_parse() checks errno without clearing it first, so a stale
value left by earlier code rejects a valid argument, while a malformed
value such as "abc" sets no errno at all and is silently taken as zero.
The end pointer is never checked, so "1junk" is accepted.

Base 0 was used, so a leading zero silently selected octal.

The PCI_SLOT_NAME parser is left alone: it reads sysfs rather than a
device argument.

mr_ext_memseg_en is a boolean, so make the mlx4_conf field bool and
parse it with rte_kvargs_handle_bool(). mlx4_arg_parse() serves several
keys through a cast function pointer, so the boolean gets a call of its
own and the generic loop skips it. The one bit field it is later copied
into stays as it is.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/mlx4/mlx4.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/net/mlx4/mlx4.c b/drivers/net/mlx4/mlx4.c
index c5015bc03c..c3794cd798 100644
--- a/drivers/net/mlx4/mlx4.c
+++ b/drivers/net/mlx4/mlx4.c
@@ -70,7 +70,7 @@ struct mlx4_conf {
 		uint32_t present; /**< Bit-field for existing ports. */
 		uint32_t enabled; /**< Bit-field for user-enabled ports. */
 	} ports;
-	int mr_ext_memseg_en;
+	bool mr_ext_memseg_en;
 	/** Whether memseg should be extended for MR creation. */
 };
 
@@ -532,12 +532,10 @@ mlx4_ibv_device_to_pci_addr(const struct ibv_device *device,
 static int
 mlx4_arg_parse(const char *key, const char *val, struct mlx4_conf *conf)
 {
-	unsigned long tmp;
+	uint64_t tmp;
 
-	errno = 0;
-	tmp = strtoul(val, NULL, 0);
-	if (errno) {
-		rte_errno = errno;
+	if (rte_kvargs_to_uint(val, 0, UINT32_MAX, &tmp) < 0) {
+		rte_errno = EINVAL;
 		WARN("%s: \"%s\" is not a valid integer", key, val);
 		return -rte_errno;
 	}
@@ -545,18 +543,16 @@ mlx4_arg_parse(const char *key, const char *val, struct mlx4_conf *conf)
 		uint32_t ports = rte_log2_u32(conf->ports.present + 1);
 
 		if (tmp >= ports) {
-			ERROR("port index %lu outside range [0,%" PRIu32 ")",
-			      tmp, ports);
+			ERROR("port index %u outside range [0,%u)",
+			      (unsigned int)tmp, ports);
 			return -EINVAL;
 		}
 		if (!(conf->ports.present & (1 << tmp))) {
 			rte_errno = EINVAL;
-			ERROR("invalid port index %lu", tmp);
+			ERROR("invalid port index %u", (unsigned int)tmp);
 			return -rte_errno;
 		}
 		conf->ports.enabled |= 1 << tmp;
-	} else if (strcmp(MLX4_MR_EXT_MEMSEG_EN_KVARG, key) == 0) {
-		conf->mr_ext_memseg_en = !!tmp;
 	} else {
 		rte_errno = EINVAL;
 		WARN("%s: unknown parameter", key);
@@ -590,8 +586,21 @@ mlx4_args(struct rte_devargs *devargs, struct mlx4_conf *conf)
 		ERROR("failed to parse kvargs");
 		return -rte_errno;
 	}
+	/*
+	 * mr_ext_memseg_en is a boolean and has a handler of its own; the
+	 * loop below covers the arguments which mlx4_arg_parse() handles.
+	 */
+	ret = rte_kvargs_process_opt(kvlist, MLX4_MR_EXT_MEMSEG_EN_KVARG,
+				     rte_kvargs_handle_bool,
+				     &conf->mr_ext_memseg_en);
+	if (ret != 0)
+		goto free_kvlist;
+
 	/* Process parameters. */
 	for (i = 0; pmd_mlx4_init_params[i]; ++i) {
+		if (strcmp(pmd_mlx4_init_params[i],
+			   MLX4_MR_EXT_MEMSEG_EN_KVARG) == 0)
+			continue;
 		arg_count = rte_kvargs_count(kvlist, pmd_mlx4_init_params[i]);
 		while (arg_count-- > 0) {
 			ret = rte_kvargs_process(kvlist,
@@ -783,7 +792,7 @@ mlx4_pci_probe(struct rte_pci_driver *pci_drv, struct rte_pci_device *pci_dev)
 	struct rte_eth_dev *prev_dev = NULL;
 	struct mlx4_conf conf = {
 		.ports.present = 0,
-		.mr_ext_memseg_en = 1,
+		.mr_ext_memseg_en = true,
 	};
 	unsigned int vf;
 	int i;
-- 
2.53.0

