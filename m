Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1360606A680
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eLSP/V7N
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A194942D7B;
	Wed,  9 Dec 2026 00:04:20 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 42CCD42D3F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:19 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f04fab527eso3183985ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771058;
 x=1797375858; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=eLSP/V7N0F7pjzJ5+A1+5poASMUGMb/oNwjMD+GWDWv5jkcMzgm3YJhmfGOOAt7kDn
 G+ZBss2Uy9JCtwRIfnKDzmIsFDULvtTfjhEWxueyAxDOye18YA5g7vm2tStMAsajc3HQ
 ZfcyBktk+J2xjV3Rjq+ue2KKTG+7js7ZJmpXbYApuhj8iEYEYFGsmLDiLVj+M3gzX33j
 xyEVdxQSWr9gVLJyFJfAZUcOzHU1ZhRIPcgh/nkKpoKSdKQtmL4TMhreD7Dr01zaipKy
 6OSB7UWykyz05LyVDxFktbHxpvt+uIH2QXLQgXLOxQgaaEoApJmlgHuEMnm/05LvZURk
 PcFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771058; x=1797375858;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=EBIj7FzBeocItKIFZ4LICKYFhfD7JQl1WEC8Jxat0p481bmXr/3xGN8AiEw9bdLhHn
 pr8yyWaR4VEg537sutHBpT8dNEKsjiThxFVKtBLtfm7UtuaEBVxYPnmLMD4PR0qqagN5
 gWKhM+fhAy48/Fdzf1ATkLzAUWOYvE13fjdrypWFwPDoAXcHIB1SHe+7mi29LN9CHCAY
 NqASdNuXiLec5JQpqFbiugUt/qvBtnAVrBmuN/G69ebFxFcsB7z9YO+1YuQ3oyUuTxDC
 YPGkT+8FEViQfLB/peE67cw/g2PFp1XvLX/9Ejy4NKZ0iRH3xRWlkAUVNQa5x/CUJe+/
 6XCQ==
X-Gm-Message-State: AB4q+uFymqTPwUEmSoCjDLCFfwd4cbWElnwuB+X1KMQLHsrUjs9Xugwj
 CQtJxwE/yV2WIe0Jne+YbCCwJPOxhB4l3tv7Rx0n92kTWQGYGVUzizm0gX6WWZcZbU2r6QHu9HN
 OxCCOhME=
X-Gm-Gg: AZFdTZcit7eZ4yLyMjta+f3vqQ2eZ7nFYv0XkPc7yoJ+Jy3JXOB9BDetcFQpR4BdiRG
 o6MIBVibBt15MFj8AoNAqqbh6uIRBnnedmzQGelivyI8aPZaqhnFOxgIpgJfBwHE0ADSCV7czEN
 7ayZPxt8GFX4vJXs5TVdTO5abx69WdwszoX4REaa0nr2Dg657pNZRZv8BBf37+u8SF75dgF2i7C
 d0FjVp6V7/IerMRDnRgWAaFxjElydV9kF5NYawwizeAJT+hCmmJMex13m3nUg/6zPsldYPe/sz0
 zEN39JcfzisAH/62/jFMelLGMGieGayQng2djkOeDsQMJZrXEJqcO5Ak4nLOJIPM78gA0ATIZTw
 ECwCLVyoUhHALdCronHpeCW6peCWIwBkMA1E5+SVSQIabnqJCFaUXdlPYVZB5HcFTafdQVD5b43
 O3HMGHaqQAMn8PXjGixtclqEidmyEDoaDg7gY+GB68IU0WPpotV5XkM+g0g13SgxOqKrkPptagj
 iLvIf1s2Ow4LU87CG3GNW00MNudYijlGSOfLOSCF0JhvJAOwBz+/77s9DfqjNnljNkjy47cOinZ
 jGilOb/ng2jzaMe7ezrVpwbi1sXM70NOBzPPNvEHDdD9f8qdhAVORzYKV85sywsExbrw
X-Received: by 2002:a17:903:22c4:b0:2ed:472:b9d6 with SMTP id
 d9443c01a7336-2f42c34b5a6mr8600885ad.2.1796771057746; 
 Tue, 08 Dec 2026 15:04:17 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:16 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sachin Saxena <sachin.saxena@nxp.com>,
 Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v6 18/68] raw/skeleton: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:02 -0800
Message-ID: <20261208230338.1352062-19-stephen@networkplumber.org>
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

The selftest argument is converted with atoi(), so a malformed value is
silently taken as zero. Make it a bool and use rte_kvargs_handle_bool,
which rejects anything which is not a recognized boolean and removes
the need for the separate range check on the result.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/raw/skeleton/skeleton_rawdev.c | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/drivers/raw/skeleton/skeleton_rawdev.c b/drivers/raw/skeleton/skeleton_rawdev.c
index 6e99d35536..4e20952e47 100644
--- a/drivers/raw/skeleton/skeleton_rawdev.c
+++ b/drivers/raw/skeleton/skeleton_rawdev.c
@@ -658,22 +658,10 @@ skeleton_rawdev_destroy(const char *name)
 	return 0;
 }
 
-static int
-skeldev_get_selftest(const char *key __rte_unused,
-		     const char *value,
-		     void *opaque)
-{
-	int *flag = opaque;
-	if (value == NULL || opaque == NULL)
-		return -EINVAL;
-	*flag = atoi(value);
-	return 0;
-}
-
 static int
 skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 {
-	int selftest = 0;
+	bool selftest = false;
 	const char *name;
 	const char *params;
 
@@ -693,10 +681,10 @@ skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 				"Ignoring unsupported params supplied '%s'",
 				name);
 		} else {
-			int ret = rte_kvargs_process(kvlist,
+			int ret = rte_kvargs_process_opt(kvlist,
 					SKELETON_SELFTEST_ARG,
-					skeldev_get_selftest, &selftest);
-			if (ret != 0 || (selftest < 0 || selftest > 1)) {
+					rte_kvargs_handle_bool, &selftest);
+			if (ret != 0) {
 				SKELETON_PMD_ERR("%s: Error in parsing args",
 						 name);
 				rte_kvargs_free(kvlist);
-- 
2.53.0

