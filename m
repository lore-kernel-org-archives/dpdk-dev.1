Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDDB606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cRR9BHx3
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5168A42D78;
	Sat,  5 Dec 2026 21:53:14 +0100 (CET)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by mails.dpdk.org (Postfix) with ESMTPS id AE0F642D28
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:12 +0100 (CET)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so1012685a91.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503991;
 x=1797108791; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=cRR9BHx3yppepSb/cC3GCjPJmEtrzwBw3qUTTkgW/2SoYHCNNcpXtgTJ1VGtMuwuNk
 JWYQAxr9wVI1mWaa6nAmPWeXW8BnoZ9Hjt3ACw8/SgwD4dJFIyJHU/sVNcOtnXkT86fL
 /Kd1RcrV7aRnd3JbQPD29/gjcXyHUq01B28+BxD+sGbGxxwgs/zeDYBpNpQ7/KXB3f7v
 1mkCMIduMBlqSBONyUIFJrmjWuAyBxH/lgbe5amJnq6QXgBMXBfJil2f6YgRoY3lt2t0
 14GrNjsORvu8GYHluZowxTz1e20vQe8Fa8VhIcGJbOjmojtoLY77yo6Jk0Z4DSS5ktLQ
 A6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503991; x=1797108791;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=h4Rcaik52LahndOaLQVK3VSSREjD2ANLMAPYN//H2ik3TcH7IuL+cJzFU8iFo/HSND
 HNv4bvNgISJC2vxdAhngbavXfLF6T7Xfc0n+RLQjzxxciEmY++NYduZetXGyIZ5HKf5r
 K8VQeo0p0pnHRF5gEhhpx/jDMW839pzKU7fPwp3HKbObyNiigR9RiPyDAS/5xQFxXQhW
 d1u9P3YutIoRuf+vfuqOvVlTIfHktb9PgZkRCsFfPuKsCN92Qze0e8Ie4E7EY1B+bimu
 wR2SPH20Ocs4GfjV+3+3gV7GbJmr2DO2S0AwUY4kB6Pfph42Joml5TrsxCP6F+Krgjv0
 T9Bw==
X-Gm-Message-State: AB4q+uEQq/z5j2VLXMGbJ/hoy09ezfQAhDb99MbsW92umBFHgMr42VWK
 XoaKdXC9NUtk/ylZ7hB+PQFwQtuO4FnvMe8EJ5NH9PlWf/R87H8agYc8PueivsPQyog6KnbVoao
 ygAmrqvE=
X-Gm-Gg: AZFdTZf/8x5v78n/vuto+sWAfzm8fvcuhE6WTKaPyj8EDg8LxXDL3zctBUNoNaSkOLj
 pj0xYh2fapikNtDSuMBzHIkA1xdIvS0K66+falL6+UJrxiEm4XEh4yRFFULGfTKeqsuotUnqFk/
 jyCCAuxe8l0z7+sumBwAZ8zk5uZfCyByn5xUuu3C5nRfrBL77iH159+EhFXe8K4UrYgol0LNsSQ
 XOLUfqWuYeS7UbGmzNcLf78rfnfnTHtC9MRcb/QmTrd4uIgyoTXfvW8f7Ky8qkvBLNMnVIZNJPM
 4se7tinVIDm0FPUKSzETuIarghlxVmumBIuVbqB45ZQ6WqA3zStzgV//qLpCWwTGMVMp+uW5y3V
 XJc4zFr+M87/qXgjfC/cHl4y97Rf9guB2/2r6Ipm+3fF3r57jnS+ZFKr8/QuDJTXwz90LSfMXj6
 pvjpdGb3lxcYmJtQzkvGyzck4VJLJANFDtmvHZvbqe4oIbkkvIqVJRoKso/E1T1qBw39D6E+ziY
 Je0lnbu6mM/1lbuVPllF+I7lqMcy5OFc1fOIxAy1stEc7s72QoZzeZyQiRYAq7+5bdEGdBTQgri
 awpE8cZ26MjH88e0OMo0Ggew4Ydbw/BrMxJijEDPg9fzztiMw5K2daoJ9WS84+rbLUDB
X-Received: by 2002:a17:90b:514d:b0:3ad:4a8b:c6fd with SMTP id
 98e67ed59e1d1-3b5e064cab3mr5148061a91.28.1796503991189; 
 Sat, 05 Dec 2026 12:53:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>
Subject: [PATCH v5 40/68] net/qede: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:11 -0800
Message-ID: <20261205205221.1131118-41-stephen@networkplumber.org>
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

