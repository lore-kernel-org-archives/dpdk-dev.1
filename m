Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36378606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KHh1VZSt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 530AE42F7F;
	Fri, 11 Dec 2026 19:49:21 +0100 (CET)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by mails.dpdk.org (Postfix) with ESMTPS id 8E19842F05
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:10 +0100 (CET)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so712310a91.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014949;
 x=1797619749; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=KHh1VZSt+xOyTVQBWQpxPx1HSF0q9ynTBu8eHQ/2tOmhQSyGbvGBgpaY9g8UTY4YyZ
 Rlu0eztVZkle2r3JwD8VZXXAdInTNiB+P7MIpKhkUFwOEIMAPIO1mubufOH1pmlaBgMz
 qEp2gBvXefrSQxjsxCwO+QOQ7rE+6VPJ6JjXBPts9wmMfPbKFSXSwYCRDngUakW3q5Tu
 6O31jtraX2SojofzkLY/d4po0auLT/tlQ9L9aiMZLuu7dvPxKXRt8NB7Tv+CtHWuJvBw
 ty0oSMtuD5XtiqaVM0yyHGPG3gr3g/9fUll1PhAwqLrWtyBG5IS/aHlhzOOszFHasRQb
 d42g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014949; x=1797619749;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=RyPFk4XfIOKkdaThsBN2yPbyCPV5gljboGqDD1WrHye+EK3+0ogGppHMa1PQXswLUI
 pokDqq42Rp/AxXiV7h+MQytfYBqiVPsg23nvxiaJvALwcJX3DCWGmPpsR2zrPpEySd9I
 XrZ53YlbRJSZsC82v/0u6Z0qzL7ta7aTJVqbqy/Pd06kmwhytHBRK/c1aEairGtab8P6
 YVi7RgkfHS2JL1ODM3rLC7tP5+EN0J4grg7doAohdXWrF4hTDfYOt1OgKNjYBZstgoBc
 wfKqwsahhnoOuVHW5epYSD4I9WnEf6N02myKXR0R6V29KhWzk5bjDAfRztjVY7iX73Pu
 /mUA==
X-Gm-Message-State: AB4q+uHvyXCYAGC2L2xAKIaB4bb/duu2kfL0OoK5fHEg0Pm+AiqbxTSt
 FhDEX9/A/40KZzNLnq1rt02SCP9509qvTKu7Hj5qo5E2ycyftF+wHq3nZLF6d5ylak5iKmt9Y4V
 ApBFHpp4=
X-Gm-Gg: AZFdTZenmS0OyDbNwAAE/ifV86ocFIif7HXbrQRdXgdBJWEp92TLQRe7K2jJKGRzEYh
 pSpM45tJ98D20ku+IT2O/tMI6L2WWTETkVma8YFlb5Z09tlX6MHqPXoS2n1GoPTbA6ymsXie200
 NVUuY4SsZnCriHHUs/UI/wv6hX4ZmWHZIECFqAFTTECtNPLbeR1yZ5oxn2RaLZG5yh3+OurqT/h
 W+os4EMqghYo/NEehtH2eNW+OOB5PXeRn3rkODdQBaFH1Nz7zHpSjPEMfJbte8nurM6Jh7RoSHS
 HQgguLrizduvNhsEZBpcFrRfL88bWQEgHGZfTroIU9lLilwq0/vJeoG8AcWYqVuYu/yzksbuct6
 cwzN+0fFdNF/iqkkAfcDtZdVCv34klKPOloCrzbO4tT63b+X3MRxtHQp32hu8UR2+F6+9UvNyGt
 UQs3KIXy3tImIECkqno0PcbBVb1kqsawC4N72VKPt0mcDAWl1tRgV6sa3HzrYzV0PKLr7xQnn25
 zQnQNeOC7tfd4f1nGVmnszydR9B0xtGOyyisf2dY5oqBa3ej4w7DfgoVt8hQFm710DSWlBPFiif
 cthCslrIua+kJzb4YntFqmtHCvDFt6BJAvHuHc+1/BviVF9Qs7xe/OH462VZ+1D8SP0h
X-Received: by 2002:a17:90b:4ec5:b0:3b0:d35d:bb86 with SMTP id
 98e67ed59e1d1-3b8ba810b3amr2914098a91.15.1797014949008; 
 Fri, 11 Dec 2026 10:49:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Renyong Wan <wanry@yunsilicon.com>, Na Na <nana@yunsilicon.com>,
 Rong Qian <qianr@yunsilicon.com>, Xiaoxiong Zhang <zhangxx@yunsilicon.com>,
 Dongwei Xu <xudw@yunsilicon.com>
Subject: [PATCH v7 45/69] net/xsc: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:00 -0800
Message-ID: <20261211184829.1063545-46-stephen@networkplumber.org>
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

xsc_dev_args_parse() uses atoi() on each value, which cannot report an
error, so a malformed argument is silently taken as zero. For pph_mode
and nic_mode zero is a meaningful setting, so a typo quietly selects a
mode rather than being rejected.

Fold the three copies of the lookup into a helper that range checks the
value and leaves the default in place when it is rejected. The defaults
are now assigned up front so they also apply on error.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/xsc/xsc_dev.c | 50 +++++++++++++++++++++++++--------------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/drivers/net/xsc/xsc_dev.c b/drivers/net/xsc/xsc_dev.c
index 478f489516..78a0984295 100644
--- a/drivers/net/xsc/xsc_dev.c
+++ b/drivers/net/xsc/xsc_dev.c
@@ -199,34 +199,48 @@ xsc_dev_alloc_vfos_info(struct xsc_dev *xdev)
 	return 0;
 }
 
+/* Parse one optional numeric devarg, leaving the default in place if unset. */
+static void
+xsc_dev_arg_get(struct rte_kvargs *kvlist, const char *key, uint64_t max,
+		int *result)
+{
+	const char *value;
+	uint64_t val;
+
+	value = rte_kvargs_get(kvlist, key);
+	if (value == NULL)
+		return;
+
+	if (rte_kvargs_to_uint(value, 0, max, &val) < 0) {
+		PMD_DRV_LOG(ERR, "Invalid %s \"%s\", using default %d",
+			    key, value, *result);
+		return;
+	}
+
+	*result = val;
+}
+
 static void
 xsc_dev_args_parse(struct xsc_dev *xdev, struct rte_devargs *devargs)
 {
 	struct rte_kvargs *kvlist;
 	struct xsc_devargs *xdevargs = &xdev->devargs;
-	const char *tmp;
+
+	xdevargs->pph_mode = XSC_PPH_NONE;
+	xdevargs->nic_mode = XSC_NIC_MODE_LEGACY;
+	xdevargs->flow_mode = XSC_DEV_DEF_FLOW_MODE;
 
 	kvlist = rte_kvargs_parse(devargs->args, NULL);
 	if (kvlist == NULL)
 		return;
 
-	tmp = rte_kvargs_get(kvlist, XSC_PPH_MODE_ARG);
-	if (tmp != NULL)
-		xdevargs->pph_mode = atoi(tmp);
-	else
-		xdevargs->pph_mode = XSC_PPH_NONE;
-
-	tmp = rte_kvargs_get(kvlist, XSC_NIC_MODE_ARG);
-	if (tmp != NULL)
-		xdevargs->nic_mode = atoi(tmp);
-	else
-		xdevargs->nic_mode = XSC_NIC_MODE_LEGACY;
-
-	tmp = rte_kvargs_get(kvlist, XSC_FLOW_MODE_ARG);
-	if (tmp != NULL)
-		xdevargs->flow_mode = atoi(tmp);
-	else
-		xdevargs->flow_mode = XSC_DEV_DEF_FLOW_MODE;
+	xsc_dev_arg_get(kvlist, XSC_PPH_MODE_ARG,
+			XSC_RX_PPH | XSC_TX_PPH | XSC_VFREP_PPH | XSC_UPLINK_PPH,
+			&xdevargs->pph_mode);
+	xsc_dev_arg_get(kvlist, XSC_NIC_MODE_ARG, XSC_NIC_MODE_SOC,
+			&xdevargs->nic_mode);
+	xsc_dev_arg_get(kvlist, XSC_FLOW_MODE_ARG, INT_MAX,
+			&xdevargs->flow_mode);
 
 	rte_kvargs_free(kvlist);
 }
-- 
2.53.0

