Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE4C606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tIK9lt3N
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 03D3D42E52;
	Fri, 11 Dec 2026 19:49:17 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 2B54542EF0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:07 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so552371a91.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014946;
 x=1797619746; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=tIK9lt3NHgPxYyMbyqQqqz+irtAygzVeFtdXuJDMh3w8gdD8my0dLKdRGiPbiBzE+y
 W2oXpcWea26zbI+L9nqOP5LDSpPs4elx/JyiAvuLEFQZH3LhJKS8VXk3xErG2RcgY2Ld
 w3fUkjCkmmuE7y6FYaCVQpvewkxE8JXKsjIcvMoXsiri37O77f1w6tqgNW0XRGeamvgu
 LCpSYmMyOPVxVGz06H6q1oikJ4spb7tYwdnV/cZOANwuHQKs7NZUpYP5COZly53eME2C
 vgxpUnHNMc5x6gCqGqSyhipl4Vnj5m4kvOurBJ8zejOOigqP8kOL/mlciTehZrXjVsCO
 IiIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014946; x=1797619746;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=Op9fO0Z7vTL7J5Vc5eZX1qIa1MEsQJPHTm1APEvYpeFqeLtJq1hP2XjHeLzqhlP+Xz
 HQuV5xGi+at7cz//P5/O+JtQmMvc7Z6rDp9HPLlpADVzhut6r2oxtmqa5HVs/Dz1ew6C
 Melz9yJtQOOic9CAIm/juk4F4yz4dImSwRDIVdpRp1xd6UyzXSYKHciAQQKMZP6M/wbO
 mcXwApAYoq0NRS5fAc1vViNIqLC3OHj0Ljl7AQY5TLuL7DS6GC676RqsVBk+aD7CWZWv
 jz1ER1JERonAj+8EBd+3yphYqKwJFWd7we0+hkOpqx60jxVbE3wmBzH0z9wbMZosEMIJ
 1cpg==
X-Gm-Message-State: AB4q+uHh3M20GAVdsmhagJjP3RBrr8b3tG3fkd2TxW3/dYNtnoJSf6HI
 0lCjpOxfIBCiQOdyYq3dPO9PejZ+UXMy2TQ1uYS+VqrZL4viHdWhRQd95kC4u5dTzDxtDcDBvP8
 w/8J5QR0=
X-Gm-Gg: AZFdTZe5DPigLQ+aPwhelnfeMIRakMtYj3tDNYFBZBHOGVa8STxDse0FLsgg1Y+xZqL
 ksMsRlvlw8bj2lbwgG/tBQzzvCHThL7LolOc6ibgJ0Wdf3d9TnBAQwrmNdsU1Omrwq6P/EWeetY
 EO5S3s0waEVvTfSArrLw7z8LwZrNrejLwqpr/2T4/5jukbTAY63E5WiNOH4UuKOqLYNNUMLhjZY
 +jCimLx00jdCGvE348e/0yznTVXz/dY5CchGwRYURBLleSEIy/Tt45/GSLF2v11ZOKlv9mi6PJD
 XhGF0AXJS8GPj/0VoeGaSV16IgAyxMMoXjl4cuaG8Yv2cXUIan8QYONLb89fDjVHg/0Ma6XSfxY
 Vgt3jY2L1L3hGejyaZeeTc+aTnslkIctCYG+2NznXBC1QCMx3HM0D8IPTUGTE9ul+3lihuMLgeE
 5hXwdtCRYOtUulwiQNQBLUNOvfE2gEQ880e1Ev4nFGdQSIAmyx5UTkN1wRTNGhgqs/gv26DQ60N
 PtiOAUSV8LRMfaWZCPZdQXBW5kPiUooWOTp7WgzBgTdJaNiR4c/F8VjrBY720PXU+XMvUAyLTCW
 p9V+g/SLuUevn1o9EiCrc5923705A61BHdVcFuQ8Gskl+vG9P31WwK7PVA5CbTf5rOjE
X-Received: by 2002:a17:90b:3b8a:b0:3b4:f648:c41a with SMTP id
 98e67ed59e1d1-3b8ba82bf00mr2700329a91.46.1797014945540; 
 Fri, 11 Dec 2026 10:49:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>
Subject: [PATCH v7 41/69] net/qede: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:56 -0800
Message-ID: <20261211184829.1063545-42-stephen@networkplumber.org>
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

