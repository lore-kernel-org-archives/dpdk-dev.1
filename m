Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F71A606A332
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LVMmi8VL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8201942E47;
	Sat,  5 Dec 2026 07:26:54 +0100 (CET)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 6B95042DC5
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:48 +0100 (CET)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce12ecc2af9so383678a12.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452007;
 x=1797056807; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=LVMmi8VLtbdm5zu3bgbHm/NOHDuO62IjCskPh8j9rPvtvu7pkN0L33kFy8hBJh7jch
 DraGbwA2to/LqBlEZf7pWYnitk1uqTacIgTX8BKkKFk6uMr6cfRYYZ62F/Wcq4Y86/Eg
 3izj6H+poTNB3JOeHt9h+8gyA9xk7YeqyFnzBYb0R+68GFvGrg9WLOl/dSqNsI6ybekg
 aCY/Z9fo+bTDlDPjZiaGx1xcFrfVgQg/AVbv6JV658XkoCocmgwoOefAgbHcAsfpmkc0
 6ervnTwGCSUdVzItPp09bIMvWz54ECVHTTb3icZm9n3EhAi09Q2fkfVlSizcj8Jfx2ny
 XifQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452007; x=1797056807;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=a7useZuJHG11itnJFZ2F2QvsHsYEELH14aachrwx7W04zuHvV21lhga1zdm6cLTuPi
 E9oUtRiEYV2W29gTZLgB5ZOcsqPqIg/rJptBKe/HbVh2vcKO8kCgB+bnyryRXKo3K9xZ
 777Uo7f5ApKf24QxNP8GI9eo5yi1VfbgVVF0LyubHvD3uwBa4orlhUZo+MqldZA4sy9d
 KSdBAZIhCVz2y/hFKcoOl93M+tLqlxdeJ9qv70LMFHUzmqZSnNz4LoGycP+y2ePLkN+l
 zFwOQk65j3mhnLvi5VIsH0paTP5fqqGkAZsjvQrRzH0GrkxHhcunXFIes9AZhSmu82gB
 D6Lg==
X-Gm-Message-State: AB4q+uGCMuG3xZhTFuCWDoAdzqx30c4La3MdYsAKJQ1AmzYWE0ZsJ+W9
 /6zJ14iDDDeT1glX8sDtmuDn9RGp11MDD/ULiHdIVDbnmlTOB0Vq74uKSeAceiXSeA0KPuHSNF5
 vpKjo
X-Gm-Gg: AZFdTZfjmoekhFckMIUSx5TaOUfuEcsmUvaw593OFw5HrFtM1cIPQ4O+m4ZpEnHsbp2
 j7HIwDFBcRQU5pAbTzPedJ95Z5D6w4+J+S7rEWzTXYLheWKnWXfNRZAa4IC6djzmE7/tt241+BM
 emODXZayoTYkBeU6q0UySMxbXmAohhjn/AUHTDstgnLPU2okku+ePq5fxSob/pVFAl6KAs7HT70
 kDF/hvtQffl47E2hdBIEKIbWvqrqif09XlLuZCqlwat6GYQZh8SoAcjyGWSHF222a59uxdxNNa3
 ILHmw6wr2GAgIHSlTeHlcw13sI45KessOpn1/hl87IkAFqDakIhD9VbdrLAh8brsbDpYofi8rrV
 xv9/l/9ldcPk0dqyQshoOYVC8HjNrXyZs9EcJtiORT2zXMmhlmsnYx5VkkjloWAEw0wdu2rNQi8
 EVkADpIUrfforJAShvL48C3teh9ZTZooNEgZcNhIw8hn66MybBRlinvG+PWtYUrzQ8ocTJG99Kw
 hH4bB9Bo3bHKKlP1pNno1SIvBbMUDc6H3JtdLTXYDE+YWKiYm1eUt7D0+BU2tnd6eGXLbYvye4z
 RWEsLhiFq+hASdnvdZhCYKlx5ndPJgf9XPZjAiGj2Cz7ovaCsZPRwOQs5LYTwelZfeA9
X-Received: by 2002:a17:90b:50ce:b0:3b5:35eb:5ea8 with SMTP id
 98e67ed59e1d1-3b5e0631c6bmr2873252a91.24.1796452006875; 
 Fri, 04 Dec 2026 22:26:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:46 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Potnuri Bharat Teja <bharat@chelsio.com>
Subject: [PATCH v4 65/68] net/cxgbe: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:42 -0800
Message-ID: <20261205062551.19553-66-stephen@networkplumber.org>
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

check_devargs_handler() is a single handler shared by all five device
arguments, which dispatches on the key to decide how to parse the value.

The dispatch is done with strncmp(key, NAME, strlen(key)), which compares
only as many bytes as the key given by the user is long, so a short key
matches a longer name by prefix. That is harmless today because
rte_kvargs_process() has already selected the pairs by exact key, but it
means the handler cannot tell which argument it was called for except by
accident.

The filtermode and filtermask branch checks errno without clearing it
first, so a stale ERANGE from unrelated earlier code rejects a valid
mask. The boolean branch tests only for "1" and silently ignores
anything else, so "keep_ovlan=yes" leaves the default in place without
complaint.

Pass the handler to cxgbe_get_devargs() instead of having one handler
work out what it was called for: rte_kvargs_handle_hex32() for the two
masks, which are documented as hexadecimal, and rte_kvargs_handle_bool()
for the three flags.

The masks are still read as hexadecimal with or without a 0x prefix, so
"filtermode=44" is unchanged. The flags now also accept "y", "yes",
"on" and "true" as well as "1", and a value which is not a boolean at
all is rejected rather than ignored. A bare "keep_ovlan" with no
value now enables the flag, as elsewhere in the series, so the
boolean keys go through rte_kvargs_process_opt().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cxgbe/cxgbe_main.c | 44 ++++++++++------------------------
 1 file changed, 12 insertions(+), 32 deletions(-)

diff --git a/drivers/net/cxgbe/cxgbe_main.c b/drivers/net/cxgbe/cxgbe_main.c
index 2ed21f2d66..b99704ef5e 100644
--- a/drivers/net/cxgbe/cxgbe_main.c
+++ b/drivers/net/cxgbe/cxgbe_main.c
@@ -744,36 +744,11 @@ void cxgbe_print_port_info(struct adapter *adap)
 	}
 }
 
-static int check_devargs_handler(const char *key, const char *value, void *p)
-{
-	if (!strncmp(key, CXGBE_DEVARG_CMN_KEEP_OVLAN, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_CMN_TX_MODE_LATENCY, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_VF_FORCE_LINK_UP, strlen(key))) {
-		if (!strncmp(value, "1", 1)) {
-			bool *dst_val = (bool *)p;
-
-			*dst_val = true;
-		}
-	}
-
-	if (!strncmp(key, CXGBE_DEVARG_PF_FILTER_MODE, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_PF_FILTER_MASK, strlen(key))) {
-		u32 *dst_val = (u32 *)p;
-		char *endptr = NULL;
-		u32 arg_val;
-
-		arg_val = strtoul(value, &endptr, 16);
-		if (errno || endptr == value)
-			return -EINVAL;
-
-		*dst_val = arg_val;
-	}
-
-	return 0;
-}
-
+/* A boolean key may be given with no value, which rte_kvargs_process()
+ * rejects before the handler sees it, so those use the _opt variant.
+ */
 static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
-			     void *p)
+			     arg_handler_t handler, void *p, bool optional)
 {
 	struct rte_kvargs *kvlist;
 	int ret = 0;
@@ -788,7 +763,10 @@ static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
 	if (!rte_kvargs_count(kvlist, key))
 		goto out;
 
-	ret = rte_kvargs_process(kvlist, key, check_devargs_handler, p);
+	if (optional)
+		ret = rte_kvargs_process_opt(kvlist, key, handler, p);
+	else
+		ret = rte_kvargs_process(kvlist, key, handler, p);
 
 out:
 	rte_kvargs_free(kvlist);
@@ -807,7 +785,8 @@ static void cxgbe_get_devargs_int(struct adapter *adap, bool *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_bool, &devarg_value, true);
 	if (ret)
 		return;
 
@@ -825,7 +804,8 @@ static void cxgbe_get_devargs_u32(struct adapter *adap, u32 *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_hex32, &devarg_value, false);
 	if (ret)
 		return;
 
-- 
2.53.0

