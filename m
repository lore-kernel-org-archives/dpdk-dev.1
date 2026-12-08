Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7F0606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HR1hvwKg
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 604EB42E83;
	Wed,  9 Dec 2026 00:04:50 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id C595042E83
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:48 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so3237175ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771087;
 x=1797375887; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=HR1hvwKggEuxia+yNLTm5dr0ZP87OVARUXppgsLMbi5taIxvLlphNovreKS6sA9jC9
 F5aq9UN3sTKxVZmmqRJDX8PRtJG3UoqqjcaMiwXohfi7IWkwWsTLgvi+ug9fiHqhx+fQ
 qxNKbmBA2YgcDUXJmJJ5R07/HjiuTu4Cw2dDK04IY/47TJD2W3UzkKZIt+35b0b31Jnd
 YB8E7OUZvtaZ60h9EIc+CRqZEehtn8AG8I8tqpS0XfRnl8aT13sRf/lxRveXqy4GhVAY
 fR8kETZ6xUI5Pky1WqUk2mOle1381nsCAp7gUi8PrxxvLK0bjMbhBj+cmeyRJeuspfGO
 sVTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771087; x=1797375887;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=eHRIcPsU8x5lqT46AHpMVJ25H5BtSidTMIcsO0x/tQREcLuKHXKL2F0WE2cqTNCF+C
 e17r+2ADM0xI5gJBsX4CJdo11svPtWyIdX02DvN6eTzR1V7gMuVXWjpzRBop3s7ZGg2n
 h5QcsIc0oI3WCBH/7KvDdnxF4fP2AXNQw6XsKjbdSaNYNy2gMjOTSY7gmfqUbWA6UI6W
 3I+s7huH/JZRzckSTyJwAZsgnOCsRcp0fSAU2D42hDCvd5jtWERwQzPR4qOS4/OgiC0P
 Usb81t3Y0nlSmS0rDOuc7eAcETOoqdjgUxa9pAH+7YfgyhojeQ0haG4/FiWu3lG6MUNM
 AgfA==
X-Gm-Message-State: AB4q+uGEYL3/6HHNQB1N2rZkGhRzYPLXoDom1lYO/TV7wXCn/g0kJ16l
 7dM4uthUZpCXqbT8xJXTH8bIPc5uBNNn67zCdayaTcTwpJ29FvVQ7QxCMZz6dpGNqJKqnO4r8iA
 pRD4ZyAs=
X-Gm-Gg: AZFdTZdvFW8iSGyNt6WDTRJEWAahZpcxGlLcgfX7bOsAnkWWQxjcuXj/S2Zz90gaCRs
 9rPB6Hef64DlL2PkXTlYghIIfS502K2wLnL5kEXMOWLm70DPM3Y8pgGBmkXEWcxjOUbgAZvvzUj
 R349UEh5Nl2XtxdXQpjJMvQxOqBypHu1tRAB+6lp3SpEkOzn/xFjtm+FM1ddBD/4taoa9PVMVG+
 lrs1jUbNjGJvliTC/mb71CA04hSJx/01yaAUQOL/nj8ovspQEUavjib1WOzIZh0RZhnjrsTze5c
 MH/RPK+0QE8tDMlV2ahqyWQT/JlQ9gpE4MZTG5gdsqZmoV5JpEUCLPF0T2ej9xoKk/HFSMvag4J
 SuR2YIO7QpPgZwvdBH/0irFBeJRoRlnrxGq19o06jPEuUUMstWmPTJW8lS0kM7u0zq+pc15NbOF
 XwAaDKxqZHvy99o4zKsw9cxF1xfPtVYKZeBmW24lxB5sh1Qi/7lwvHBDJCZkLf+Rn345/4Kt5Ql
 1G+5QAYAYWOYmRsJTVLY7MOdYicgdwiT2SXsEEezL3GJ45/08n+NHdof4QvkA6A7cdnCuXfLnYd
 LkpBY2rH2o/rrfkd1KpCy41qzaV4OEqpasgf/p7NGEmU8QvDME0DYvlNoG7Fz3of8ZIZ
X-Received: by 2002:a17:903:245:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f42c3f8e8emr8521335ad.17.1796771087146; 
 Tue, 08 Dec 2026 15:04:47 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:46 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>
Subject: [PATCH v6 40/68] net/qede: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:24 -0800
Message-ID: <20261208230338.1352062-41-stephen@networkplumber.org>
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

qede_args_check() ignores the end pointer, so "1junk" is accepted, and
uses base 0, so a leading zero silently selects octal.

On failure it returned errno, a positive value, where the kvargs
handler contract expects a negative error code; return -EINVAL.

Both arguments are booleans, so drop qede_args_check() and use
rte_kvargs_handle_bool() on qdev->enable_tx_switching directly. The
handler needed the device only to reach that field and to apply the
VF argument on a VF alone, so the IS_VF() test moves to the caller and
the loop over valid_args[] becomes two explicit calls.

The old handler accepted any integer and reduced it with "!!", so
"vf_txswitch=2" meant true. It is now rejected, along with the other
values that are not booleans. A bare key enables tx-switching.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/qede/qede_ethdev.c | 55 ++++++++++------------------------
 1 file changed, 16 insertions(+), 39 deletions(-)

diff --git a/drivers/net/qede/qede_ethdev.c b/drivers/net/qede/qede_ethdev.c
index 93fc75ad0a..62ab4320f2 100644
--- a/drivers/net/qede/qede_ethdev.c
+++ b/drivers/net/qede/qede_ethdev.c
@@ -1201,39 +1201,14 @@ static const char * const valid_args[] = {
 	NULL,
 };
 
-static int qede_args_check(const char *key, const char *val, void *opaque)
-{
-	unsigned long tmp;
-	int ret = 0;
-	struct rte_eth_dev *eth_dev = opaque;
-	struct qede_dev *qdev = QEDE_INIT_QDEV(eth_dev);
-	struct ecore_dev *edev = QEDE_INIT_EDEV(qdev);
-
-	errno = 0;
-	tmp = strtoul(val, NULL, 0);
-	if (errno) {
-		DP_INFO(edev, "%s: \"%s\" is not a valid integer", key, val);
-		return errno;
-	}
-
-	if ((strcmp(QEDE_NPAR_TX_SWITCHING, key) == 0) ||
-	    ((strcmp(QEDE_VF_TX_SWITCHING, key) == 0) && IS_VF(edev))) {
-		qdev->enable_tx_switching = !!tmp;
-		DP_INFO(edev, "Disabling %s tx-switching\n",
-			strcmp(QEDE_NPAR_TX_SWITCHING, key) ?
-			"VF" : "NPAR");
-	}
-
-	return ret;
-}
-
 static int qede_args(struct rte_eth_dev *eth_dev)
 {
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(eth_dev, *pci_dev);
+	struct qede_dev *qdev = QEDE_INIT_QDEV(eth_dev);
+	struct ecore_dev *edev = QEDE_INIT_EDEV(qdev);
 	struct rte_kvargs *kvlist;
 	struct rte_devargs *devargs;
 	int ret;
-	int i;
 
 	devargs = pci_dev->device.devargs;
 	if (!devargs)
@@ -1243,20 +1218,22 @@ static int qede_args(struct rte_eth_dev *eth_dev)
 	if (kvlist == NULL)
 		return -EINVAL;
 
-	 /* Process parameters. */
-	for (i = 0; (valid_args[i] != NULL); ++i) {
-		if (rte_kvargs_count(kvlist, valid_args[i])) {
-			ret = rte_kvargs_process(kvlist, valid_args[i],
-						 qede_args_check, eth_dev);
-			if (ret != ECORE_SUCCESS) {
-				rte_kvargs_free(kvlist);
-				return ret;
-			}
-		}
-	}
+	/*
+	 * Both arguments select the same thing. The VF one is only honoured
+	 * on a VF, which is why the two are handled separately rather than
+	 * in a loop over valid_args[].
+	 */
+	ret = rte_kvargs_process_opt(kvlist, QEDE_NPAR_TX_SWITCHING,
+				     rte_kvargs_handle_bool,
+				     &qdev->enable_tx_switching);
+	if (ret == 0 && IS_VF(edev))
+		ret = rte_kvargs_process_opt(kvlist, QEDE_VF_TX_SWITCHING,
+					     rte_kvargs_handle_bool,
+					     &qdev->enable_tx_switching);
+
 	rte_kvargs_free(kvlist);
 
-	return 0;
+	return ret;
 }
 
 static int qede_dev_configure(struct rte_eth_dev *eth_dev)
-- 
2.53.0

