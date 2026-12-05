Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1DF606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AQAm/16s
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0CE4F42DB0;
	Sat,  5 Dec 2026 21:53:19 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 7D3B0410D0
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:16 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso1352198a91.2
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503995;
 x=1797108795; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=AQAm/16sLD4ULByffs3pRjP1giZWW+A3E3GoCI9JEBNPgNzF2MmmeuU+cL4Ib+xg5X
 VxcaDZTLal40xbG7tpoLYVE7KBLXQzjQMNiq/PkFj7q89Apglw4cnOpVd5VeNw81euok
 n3sThh7fl1q/tKpnwVRqQZuoTqvnr9QWB2FIglv7Krg/Iud1EaLqrB1Kag+QOUOufLaV
 AyexJqZL7hqTA8YKDTbMZjhJqCcj6srgMdjOanq53x/LVulk3I2W2Kc9Hw0zaRV/58Lu
 QiDgM0UmKfc03OS1Oc5z/OBL72Oq76Pq6JULt79ARvBqLWQR8dafiiojcJwxSwoHCLft
 CWaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503995; x=1797108795;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=ZF+6hnEyYVGPeUikvxdRo4HLtSctFS+NJ+YDbH1anQLAxK9G81Hr9ocFq8tIiE9ICM
 cfH+KQ07zYAMeg6SQQBIyt0hhFX7jj6jT/wX+bnYs7hrrmyvQO3t4S3K+NLhcm+sVjTo
 YpZSqgOUmeDRdk3+XEXzyL7ibr1zWukBs6uI19IsdiY1eBDVwp8i/TVALTm+JRD8FaDa
 A/nfyqRGmvby1K/u/tGRdglq3cQAJAi39l3BFhrAJF2h0Snnv40BCDcK/g768CKiBNzv
 AbjgibtYLxhc/RGDvdJXBA1MAYRkI4eFnthRWgwdRQ6Kd2KlAJFxZvd5NfSFHDoy7bNV
 LqRw==
X-Gm-Message-State: AB4q+uHcK4Qb66PgMDdnEHHZbYVTyK2t44NwyKdgyjgH7CQNngOG1flk
 y/zTUi1VyuSRPPub5OkdaSSZEoTNTQxBVfXlv/WNbGmkOE/BFVIq6e+CBfCWkuQ+FMJqWawysjb
 /Cd4WPk4=
X-Gm-Gg: AZFdTZfvnhZQyVVHjZjPXceOD/aePRn2iALwLycdt22uzpi6ZMhkSkb5Ukpk7CL9FAg
 RIQnSpl45vP157VnKdXiI4w+XolINKjxsMBC8PMeI23IQ07HlwcPFFtKEmtblkDDSojdenAJqSt
 7c6j1aTX97QPvieyK3nByaoIEz0O6Kf545L/sHQ6k99p460Ng6kz1OWVcAtm0bVRdaCuwpGWiN7
 GBhpduQMW0WO0bvEwtevvlbYBDjkXdYLYmmmgU0H3spWQMHW8BaSdDZL1au8ed8Yo9tAepmJjhj
 uQZcdyk+YPcgEBjf3eRfrKfrpspvbi6bzQDskHIFvI1rMIQXKtva9cVWTMq3fyHUiNKbzWVrTh/
 o9bFLgYsA/meEdoOmnfdD83evVEhLCLvKZz0raEG2tr2Jx11Z25eIsAX5L0DdWJq3Koan5nufVW
 CBT4WetBrqYmdYGGrUd/bS/jx+kFETha2zkFnekTK5MgkPWR9nviQKC3bMrDcqNaSea9I9kPV5a
 qHj2i8HYlX8fu/I/pVIGuvKt/fu7FonB2gnLLoqCDwtL74A1ndmE3Lxfk6L3JzVueu/AXDv+6Rg
 yfShVCJK64FLN3PLpVptBZV2KKid0VyyAr+t11pnHgPPHRYwZMF8tjb8klAIwClbZXv3
X-Received: by 2002:a17:90b:2cd0:b0:3b3:cfc5:60b3 with SMTP id
 98e67ed59e1d1-3b5e06bff17mr6181377a91.63.1796503994981; 
 Sat, 05 Dec 2026 12:53:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Renyong Wan <wanry@yunsilicon.com>, Na Na <nana@yunsilicon.com>,
 Rong Qian <qianr@yunsilicon.com>, Xiaoxiong Zhang <zhangxx@yunsilicon.com>,
 Dongwei Xu <xudw@yunsilicon.com>
Subject: [PATCH v5 44/68] net/xsc: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:15 -0800
Message-ID: <20261205205221.1131118-45-stephen@networkplumber.org>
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

