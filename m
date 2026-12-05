Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427E0606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gPm0rlZb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 697BB427CF;
	Sat,  5 Dec 2026 07:26:37 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 352C6427B4
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:31 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8dfe501002eso111145b3a.0
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451990;
 x=1797056790; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=gPm0rlZbVOWiSeKLv9jy6I2kcCBayqtpqqaR7KB3WpWkspIlhwEGUovu5DrXsKPdbD
 C6qLUkB0Ljd+ec7D5mjzXZbR1ZJCNw/5qL98oDKe3AfT186mcms5iozYbjyMqa+Ir1QC
 +avvE7iMLKGi6h+ozGIqm9WA0rve2qfBYmURdnB257tCNlyT1N3aVyCkTRu7rfdDHugG
 5+TXD0ITBXJJH8HFwqfpjaQLl0GlVrzoOM46fO+5SNyNcfGS4imM6NaEQqI3qAOltQ33
 GN4PYCZelKf7nUKL2T1RdVMJ6Td6iTA6foGCnKzZpurQv7Qa3TdV5hxFJoyGMypWYWO7
 U+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451990; x=1797056790;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xLPm7t7KMuBTVWw5952p6vaxvJ8B3+9NwoHqF8bnKJ4=;
 b=pQsQqGcY2IXOhj/+tbNLngQbU394dCUrK7rYJAdFIHyW4NgsoR+6/wIYzZeGVEjnXn
 JNVUB2fjOmaWB47buVJ8WkU1Lnv4LQtA0q4xn7qEguERbW62s8hXZlfAmoSZIJhO9QIA
 RpGAlItouyQ3HuL7cXmqq5YZlXuHOrOfDjTxjllF/Qi/eeJSyVWJRMWoFQUre4iMDLwp
 nG09WcS3npOqOR+M7JBZD30sThTVv1RGoOUXXaY139EBAzHn67fADTzFvn38qcbmIXs9
 kUwptLiJMJe0TIuDUlv/Sx6fIMy8qeOTDCIPwzvu1bs83FpURPy6qLkqdYWX166WgTlF
 Z8Ww==
X-Gm-Message-State: AB4q+uHEyPNimpYtbQpONOU7lD+2ndsPGb01CVfK4CRzE9DxOMaoJiSw
 E6+vKXkuW6E1k/jtBQTenLnY4qq6WAIg9AGkwy0R35cmKJK2VD1LMvn8kA2C7pxn6fFHe7u+vkp
 t4TM8omA=
X-Gm-Gg: AZFdTZfzkp7zGXW5rKnOfJ0fG49uR7MLqoGunTblitDBOAHCjvBey4slGmk+I4e+1oX
 mZPx0hs+ZnuKWz1iHoaZ58S8p01XAS5GUwXh7HHfjqDJUAapnzNsgWQCk+4SnoocO/S+iN8msOY
 tpxz0w/AM8kxlojDsKYEQLo5o869lN/Vypq0ulVPHtrpWPzhBk3sN2ODDQH6DliJO3jTt89ir+V
 lJUaVi+InT0SG9QNMajsn28hyjZklXVQAh9m6yQBnaPUtWdhDEF/xjrPK7+K62ev6+NPdLj+7n8
 pXVAlacIV8/J5HafKoewf2Qn5x0QOuEe+KZI4RmJlF1un+UefuWVUZDZtKEOJDT7myxg/9lNsxI
 urxDr4eCWHqCMUGP/w7hTq8curEd7ir8c+yQIaCcFyAl/gCXTyU2h55akiyCE8WaKQh7alonY90
 JZIZA9IOFM5DEJkDeVzqA1IvfcZA949BtPCeWzcBRklFmquU/sKj/lN3YHLmUB9G+W3ClKhl/Ie
 edU8u79Xv6+Un2yJi2Wsy5UfBYB9VCAj3CbYdtOEXDPffKJVFgBIgzz+o//QZt5HvsCjhxpD9Ia
 KGCcI1GobS6BPxp1HsyjGkN1fCu3N/D4D3xbCs756TLQjFjEWPRyjqgI/+PnY2a3NifW
X-Received: by 2002:a17:90b:52d0:b0:3b4:139d:33ba with SMTP id
 98e67ed59e1d1-3b5e054940amr3767581a91.4.1796451989640; 
 Fri, 04 Dec 2026 22:26:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Renyong Wan <wanry@yunsilicon.com>, Na Na <nana@yunsilicon.com>,
 Rong Qian <qianr@yunsilicon.com>, Xiaoxiong Zhang <zhangxx@yunsilicon.com>,
 Dongwei Xu <xudw@yunsilicon.com>
Subject: [PATCH v4 44/68] net/xsc: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:21 -0800
Message-ID: <20261205062551.19553-45-stephen@networkplumber.org>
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

