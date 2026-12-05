Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E33606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G62Mpfud
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2BAD942E12;
	Sat,  5 Dec 2026 21:53:29 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 28ED242D90
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:26 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8ddcf080ac9so1056356b3a.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504005;
 x=1797108805; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2d5I6RfGs4ozcuWRP0apnYYyVJP+5TNX2DKnH1VeMbU=;
 b=G62MpfudYGcK0E/AP13V8Wo0s00MNwExbDDcEOPKbfD08ALSRrHmmJWY9I7FEEgr+1
 GFMnQ5Glit0TKTmwMJbZKM20QoKtMq4cV+LO4ag3uaSZeqdzj57sIzBFul6ao8KjhjQp
 QvVbyUZr5O5oCgWD+4PgHGhSm5gD644O89KNkwBb+JU3rbIC15qzNRwU6DygvankxE0/
 OoKKzD9GaqdBOBZeri4zvVA2FcNQnCq5FzDNVNj9a89d0XlhNQAivCLJDCac/GMHVNHJ
 h2bXGoY7K6nxhlZkuZ0aJKMg7Ya7Y7t3RulwY8ZkP5fnF8ddexvXvRnrh8SJmGUkfLhc
 fLnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504005; x=1797108805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2d5I6RfGs4ozcuWRP0apnYYyVJP+5TNX2DKnH1VeMbU=;
 b=2Li5xx65OoH9/1RPrPfbonmXEOTI+4iiJoeYrHoCh5aMOKDkILwcnlQ+tKAzkfEMWs
 Yq+s2lZazU9JEGGrq3zn9p+g8u4QBImW3TR8dYU6tmrNK7uV32GtxUe4DnR7iSvHAP07
 GYZBew+K6TJ7YeNZtJoLjLBXS2qQ9paAb82kMBA/TvkeaM0G6fChi5iXgBiNkBQrNXE9
 wTB/gRXbKo8729PMypjItTlCkal5kOALeMy7aTOhuOBqAX7v/VR7SxpyLlk3HPTcFX3O
 DcGcV5T6rGTW7qZv9je6uqUid9c0FAmIgihftQY4rpjYx1LXHycndBoeLYsbc/h83+Bv
 AErg==
X-Gm-Message-State: AB4q+uH6+7lBq+9mMYYCSnMfS1ezLcrMgO7kQs60r/rGuR3IobOji2ae
 4NTA6KXdKs9MKYQqYzG2UsTQYeiglO2NsFFGndaaRI+2vZMame7I676OCXoR8Q1P3VIXVnRxoZS
 XgLTOVws=
X-Gm-Gg: AZFdTZehAFS5cocWq2GzFKG3t0wUw5Dmnon7juJhLwqg1L2uIpuuqaE72s3IaLQfXTs
 5waS0a5yeTuDoXdbWimkCBowWT5QMtfZhMSTzG4PNEdQdfak24hf3+NemEXzRHcOblshsTvyDth
 jFv6DfEmAzDWh0NtzRMaxsBOSzrdZdRuJ2n6jC0LdCUDDEqp8F2KqD8vWl86Ew/xjPHpUKGUj5S
 pPbWUsGn58Okz70oVLR1rIjUx8zbE2z5aX+E7OdB78qNneFewnEjXArxBzykkcMuFH0Qh1pZZp+
 rW4ixcHKTXZRcUSYYqAK/fOWAl8MNvCpR2GZvWJke8Deb6C+V9vftASjGtrMN4ZhsUcU8JMeZvG
 QgFMe8wyyTZyqnx4mLRoTPvic6k3uczcaX1SRoKw2tey6JboKYPKLI2i3DclaeBZVoZlc5FEGIA
 GqqCc+zDhjUuNzsuubsTlwCpLUZS1WPDqZWvwzfNr393xcpEDUNuGfsH/ugOJmdjC9nt2MQPxRR
 Vf8g1QbUBQDYYp9b0F9/fdetXJVw8xcHS7Gp9v3gc7dSgD6TH2aOkVFfs3Urz+wF6+NolblxRz3
 u93hHXAWqmzQzAuFBDeP8L/3nVUszT8jDh5uFQy/wxQypNMmMDsX+vQ+RciBD4aZCWqL
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id
 98e67ed59e1d1-3b5e06887b3mr5279822a91.64.1796504004597; 
 Sat, 05 Dec 2026 12:53:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Matan Azrad <matan@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>
Subject: [PATCH v5 52/68] net/mlx4: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:23 -0800
Message-ID: <20261205205221.1131118-53-stephen@networkplumber.org>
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

