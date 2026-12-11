Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2151606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DKf3KUES
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D12F742E45;
	Fri, 11 Dec 2026 19:48:45 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 8027D427E0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:40 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so1101920b3a.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014919;
 x=1797619719; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=DKf3KUES5+VEH6hRkronAHIWUCb52gdPKUmt4d5OVB/swFw6sMihUJQZR8DtYqiQ85
 JlKUlGnfIdqZLD/AQTRYBi9sN4paU87MyGxJZjV1TkCnaCOVPST5QEQ/ZMeXiGeUk2CT
 4D6oFa+7+Eb8T7DxnJ66xVF1PItYt4Ya4sDi1NGe1vSeF12pv3yYOl4l2VrAhb1ftdcu
 11T1M7iAW3Fzphg9O2pfi4nmPoPyGK7Mq1xQJXSHhKujv3OiQ+CdAgen7dsI8hZsqqpr
 30eJ/xia3rhQgwGimTUXkzfU+tsR8zYW+lAsh8KAjNYp5hJ8qzKi4IP2r0WSxUESRy+x
 LStQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014919; x=1797619719;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XB6RtbGCs75r59uIazCBY+GYoE0Yxad3Ikw3zfigAfM=;
 b=pRx+umVH7w1P7TMsq1W1ZaMur+bdxH+ZCAG+FJmK9DdwysSDceDrn53HE0UrMm2XRe
 FSRgA8D2WsRPSV2l7tpk5g5lN1fs7B1KTwxbaJlwCyzdWzi2TIZfFS+MVOC4YC513GFG
 +MBxbq7uVrmDTZA3i9bduIj8mnR2F3QWaaz5fUUi5OTq3yBbjzhPcvWVfJD+5ggQmueN
 V7orRqfw7BCEjqtyxa5T7N+uxcHlU5cdRUAxiA7e3THn2+7Ia7u0P97Cxa1mHnMTjp8O
 9DebSRFkftUoAvZvzOnVuaSLBu97i+4YfrKdysIsRUQdtUiKq6dipQ18aOM471nuhGfv
 goLQ==
X-Gm-Message-State: AB4q+uFOgg6C+gYmji+w5Plj2freb0YKxKmWBz01J/o9VUrc6cVcYVv2
 CcX39odPLUFi+cS+g5ZNLzwDT1XLiBg85y9OR87DvkLcX3PS95rjUaGfuz3/ZrXXfASzbum+ugA
 ykrBBxqg=
X-Gm-Gg: AZFdTZem4iX18SJ2fS/jMBg6f9hji9OM3p3ZYkBs/SRk0PkH0WjdDYpqWHx/SEn6E9g
 xbXAmqOMknQ6Axfd6z0rdHVmdQxQtzNDpcpea/qVMYstRPGrMJWhXEQ/z2ciaAfBy+x9Z+vY8vX
 jXZfkbCYLiktXWvbiwt99zjP7UcelNWJ6yHs1ep0MlfknbQIg/F2wRlUWs/cri+Shnnqk3A1NRj
 HEcTId4uXDnwLgYI1BhzKuW3+R7RyJQjSLXDgLILQ1IDRw8VTDH3yzle1cZGhk79DttWwBid1yf
 JczKxaJze8Bx36eh0MIQCIIPZYz//V3lyNG9gl9cCISxoC16gFGMiIKowgWU2zyeqiCabLCR+4/
 ZSFjpx9kO8j2t/rByBZ9GmmM48CBLyluMlFYO7j2TFsJM9rc1B9E998dTPkfFnoTioFQIehQB6X
 n4WkkZa4q+Qoyk3MtH+QdUMcHpVi38OBfvRMhtGJny0ZamKDdKLObw0aK0G+MZSAHU2KZWNkcTm
 lqbnmsS+FAKrkM7FrUQ5iOGMdRYQL61U/WET0gOI5kjtw/oNJSXITc4icGO+84cdtA5Xkm+OK6f
 8rlW9qttQhTSWM3T229m8Flti1pG8cNkR5Im5ne3LfBdZFyKqOgXeExf7lqo/AjqCnOL
X-Received: by 2002:a05:6a00:2990:b0:8e1:d518:a2d6 with SMTP id
 d2e1a72fcca58-8e7c3fb2d8dmr3528036b3a.7.1797014918820; 
 Fri, 11 Dec 2026 10:48:38 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:38 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Akhil Goyal <gakhil@marvell.com>,
 Nicolas Chautru <nicolas.chautru@intel.com>,
 Nipun Gupta <nipun.gupta@amd.com>
Subject: [PATCH v7 07/69] baseband/la12xx: fix devargs parsing into wrong width
Date: Fri, 11 Dec 2026 10:45:22 -0800
Message-ID: <20261211184829.1063545-8-stephen@networkplumber.org>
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

