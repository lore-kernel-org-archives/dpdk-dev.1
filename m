Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B419606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mL0/TFOy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C5CC242EC3;
	Wed,  9 Dec 2026 00:05:06 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 2566042EBC
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:05 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f07a960666so1447605ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771104;
 x=1797375904; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2d5I6RfGs4ozcuWRP0apnYYyVJP+5TNX2DKnH1VeMbU=;
 b=mL0/TFOyAUz8HaauGPaoXOrB6Ly0sdlSTlb+AUd6h5Cfxg0lau3jlCquSksHXuL8bM
 /iH59KNquL+aVSPXm1N1IUM5+klxR1sTIcEqpaCuiaq+3jBCpzQazn/YqUl552539NLh
 gIZN9kqB/Au3h7sjmzHxVx4OAZ+C3O4YDzfBDpEshGJQYcoGcDHO+tzHbk4Egj6ECx26
 FceB5DCxNPZpLeEY3Fgkeei5UjIJ/kS2OpfByErIs6SfiswhUu65PFoDRFlChCO0Of3J
 OSP/5kqORQSs+/6YM4riWpzntDsFxSbLrQ5plU2xMspYicOgl7qABOaWGStg5PaWeHk5
 uNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771104; x=1797375904;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2d5I6RfGs4ozcuWRP0apnYYyVJP+5TNX2DKnH1VeMbU=;
 b=uWKFG+5qMcDy+uwfoGIGxp1jTWxRBpFLLa4Hkh0xZhQve+zVwvcRhO0d4QQoVR5cbq
 qMVwVhyYl3+esp8wexVreetLNG4pTMExjRLo3Y7aPdSpPzl2awZr2bXNAlVpmOVlmaWs
 60p7Kl6z3EmV1GtlreWvMuHKrhCrBnpYxA74JLGNAWgK654qExxKKYL8T8PdmD/fODv8
 S2WKOxarUnapF6w5h8zWb5AdMMXSU5ujVtygrUaquzBug39NqA7QNeY10QJDYShAOvS2
 9ASBDeDlNA70p6vtpRGl1b/r3cDaz67+mLKRvqcBDmoNzAVZtjnwL5Qeet+n4yAG5ASh
 8+rQ==
X-Gm-Message-State: AB4q+uFvmvywVO0aDME5vY9TEjOTn2UDCPqDEO6eeq7EB3hG6zej1Ked
 zheSYY0j76i3R5kdgjc2DxWyfmRANoY186ORYcacJc4iv8ueyGdM6gjolysQTRzkhH/oBDwde1G
 genUvXvM=
X-Gm-Gg: AZFdTZdXLg1XYbD6k4RwZ0GXRYSZgCaBtDeZrIBu4ASW16aTkB5oHCzWmKWdTNwS9Al
 oy0T+t6TTghFhfHB8if+vF2sSI+4Cbd1uhDHHTu8CIGiMugaQihAns3uN41Jg9z76Fg+h+x5Qfj
 xIKT3MIipVT60ySXPEbXIiDLpzEWO0TazC1nE87OgtVZcNgamScD+DwygOzZvtrvjlfTFBlk11z
 uK6cAmRttMc2ev0bX1pWa/lkJfU+fnpa51AgBzJYDKhBh48A2WerAK6EiBe6UbcztghMSG2XvlF
 BeZ56f0EYtGYsOYzh3Yqd/jaFn1s7YFhJl4l4vUXK6jokeMpP7CviE1SUz/LtPRFXQD4V6yTdbd
 V3F5b0JDYexPs4D3qe1CoPtkLk3zIWT9r1r7j3gTdmto0kchqXhV1+mHmTbKirImYLd+3dUPGoV
 H6lMjMJ9O2k6PKT6CAlilaShoPGaJs6TSWekQvOWiNrsDMVhmucBTYp1x6XMWbRw8IgbPDd3jK8
 o2ydQ03+qozG9QMIWhj3KB3veIZJIsVofgU3BFwAii24ai8/qx5KUJ8qluraWSSl8VlNSq8jhnD
 Dp0YIO8lU8RtbRERiiWy0V7sdjWzh5VU9KvjLFSufCou7N4dwogJy/L5A/uAA3HYJu7w
X-Received: by 2002:a17:902:fc84:b0:2ef:d54b:fb64 with SMTP id
 d9443c01a7336-2f42c42cb84mr7587195ad.47.1796771103679; 
 Tue, 08 Dec 2026 15:05:03 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:03 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Matan Azrad <matan@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>
Subject: [PATCH v6 52/68] net/mlx4: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:36 -0800
Message-ID: <20261208230338.1352062-53-stephen@networkplumber.org>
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

