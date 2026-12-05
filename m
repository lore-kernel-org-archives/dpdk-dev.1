Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C960F606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ASZfnh+o
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 60B45427C4;
	Sat,  5 Dec 2026 07:26:34 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id CA0A94278D
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:27 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so1083012a91.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451986;
 x=1797056786; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=ASZfnh+o8BeGTbm8K/O958RxtxGVIB91TtBbxRc1dG2tmb/TAHqyq/z6aVnV0+ApLE
 eSb4Vr5IU9bq8YZ+Z/BVWWMetMqSNG4BjPN0LBmBcrdDgUh6+pHBgvareZJXG09wujPM
 C3bzknJqkHs6mDTOUWgOcCX7pyooE83GEJzp9q+meWmKvhmxflltCE8TmcvslsLojNq4
 QEWjlrW4PJ+S+s0kpWqSyYJM02ve63I69B2j1MM9VQb8ujLF0EDXz/6DxlZ8WLdNSYxD
 gpj7fufNLih2bmXwVylryic0GrK1kByvgBFAaVTnP4vqlJBNJavoKrnJl6tVq28d+fhS
 +5rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451986; x=1797056786;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qT4KPf6w+9OnwIF+8C6JST6kcSLSLKvsNz5UzEFanq4=;
 b=T6tX9u8XGJQ2Lt98ZVaSuFyS7OYe/U6tIZKXbDVmBMXMwFsEIkNhmMDTI7bfpKoR1C
 x0S1dJphPmOwo4PaWn1FDrN3hAvUokdwt1nUa6mD44cSVOph3JgkxUyQGbaGvotcIwRG
 +OmqF4idhQ/Yz78u90rOFG/TiTZccuZWdYAJHvZ+Jo+jdFatmWqx3mNczxK+0FGWPZcu
 70+4TNi1qP2FF1bxRC3B0HPwStc5ceXyTXx+Pwinatj5Zr9ficvHKGP6MDNdljMUWwXg
 eZu/jIQrQ02VLmnerThJNnLxLfXWskq9A4n+tDWoDr3A8Me0tOhATdkC7Nd11XoakuIH
 vZ7A==
X-Gm-Message-State: AB4q+uEubRdlCXJcUhQt6EjK3E23TB9wsNd/UO3FWDz1U3mrPmTgQ5Wv
 zyDWCSc8wDhJxDE7LLkTORabhjeqk0yQ8ukwnBH1NWTzYA5NrUdyjMb/ABNMUfvJ394avsMw02D
 rOQlpk/o=
X-Gm-Gg: AZFdTZcRjQD6E4I55vmylSQODH0EhP4P+sgAe7QskpO76bgq/1zYrrx1MxgzSxwr7jn
 2ZUxl1Lv3K6ZT2oHQTFT10oCBm5cDRi3uZ6pTeS0McyO5xWpt6EdV6A7Q2/NuwKRwhWU4GEI/IT
 /p4N3x619iygKXK3Tl6PGwuTgrrR9dtbfWeIHnqpyf29GztKtf/hxIcUOAUwLfywnd3ABC7Jm3h
 dSE35dDcKT1Y99YJxPprGuymLqn0Au/Bt+id+VGSz0yTkbET/f3A/PWkJQy0qnnZFCeRnPFugp/
 V/sWQBxyaFisI1f9rsm2z17lfincFnSBMxkO8CCV9tJsXpsxzWxuW02SGB9sz9pdWFSIhOlbolS
 KWj4BxlgN72FU16wVVAakxmoGtkM08zRHm8LH4OFNhQ9klQyNSZRMGiaAt9kHRAeHmikDLMKKnb
 bNXg1MNlhTbp6K/uknNoeNpgwRB+/HqxLdxNGzPBi193ZU2MLMaMtBG502F2eiGskO2A/Uko9lv
 PLxLz1A3Zz5uNNpEsetZuzaTmISJML8gJ58hg6Zstrh9K9rQ0ccNoZlkkIPqQ6znN/HMemRZKz4
 36hbv37sdowxhBFiyQUYVeuknhHd3oujVt63BxaxdheRdeff/yNcDqBindZiz6W1hUkn
X-Received: by 2002:a17:90b:528c:b0:3b3:c04e:4b61 with SMTP id
 98e67ed59e1d1-3b5e0695f89mr4129733a91.47.1796451986304; 
 Fri, 04 Dec 2026 22:26:26 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>
Subject: [PATCH v4 40/68] net/qede: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:17 -0800
Message-ID: <20261205062551.19553-41-stephen@networkplumber.org>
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

