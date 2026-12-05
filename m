Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0212F606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l/yXW/XH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 841DA42791;
	Sat,  5 Dec 2026 21:53:03 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id AFE6B427A2
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:00 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f045b921caso14185115ad.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503979;
 x=1797108779; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=l/yXW/XH08yszj7Pu85rhHzXB+OAzJC2YgnBUp/3ea7KrY5zWJAVarApzR65v5s3I5
 MkWytOlSLABVdZ+mS8WqKCACR8+QS/hrxUUOd8vkoqNP4vRVyLCGM9DC2HvxBV758v04
 SBYIJbxVt9xVG0O3hO6/M5vCEldXQmxEtqCYRSBBOmDVllQzAjRASOg/T5BuDY3g/FSs
 9VTOLx6bpmZEcZ19k2JUpe93yHDCf4xFQ2reX6nmTSSJ/Z9xapP7Qv+2P3nuADP1ZFAl
 TxgINqeak+Agc9VMzPgybCu0KHFaGcebQrxPETsEt35PNPz7LDIwKJVYd2vp6SO2ybdD
 5d0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503979; x=1797108779;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=LwvpfPKXRt5QciaEQgbyDhOzHwakSx9kdp/N0DVrB2YiYT7WId+C536lu2vjjP8svW
 /phpRSUPlAK1vlz9Bv6T6eA/3hz44/CWEq6J+8CZBA+8oS2M64ok/c2pJErMWoFYby6v
 DNNa81EkdkptiHrIGcVLXbXlAShUxwIM+XP6jwohW0pfDNhuAyr1mxE76ubrCK+7Vmgt
 OnZN791SJ5O8TbzjsX0iZo/kcVxl7vji1xoA98TrwxmKvVqBPGyqqwlhZm4ZizWXAbrN
 nOb/zDfVM5sFhqSj5U2r29asvnvd+8BQYZJVc2FhV9Cy6DoSaqDAsBmaBzUEhOBVE2CA
 Ns0g==
X-Gm-Message-State: AB4q+uEFwOvOMS//HEChyn+6LC+3tkJiXsCPOm8zf+a+XUpBw1YXz2GP
 TZ5Wi7QNLMofOZaqelDNqA1zHGEanZ9/RMBUExjnuYOJp/mWIrbvNgcoQ955x7ikWU8GW0Gu2Ai
 V0tv5tsM=
X-Gm-Gg: AZFdTZexPQ/OIfmoscpEAoVIbpbilhosFJ19rFYE8+BrX6d7klTe/OU+/Q3SqmHCbay
 Uq+TpsV2+W1fF1iounSv6WXfSXs+sPg7cOLmW44w5bCmDHGJmR55njfY2rk/OMaNa7CXAnSNNYc
 ruFSrObkoDbjC7d9OKNyN4flyOo1gy8ck07+jgkC7iVxCYNV8c3hfxmncV8ArgEwA51Xe7vXf8K
 a0ptjdrEb1BjnNjUM6TSN9SB9Cxx+BGD6V6Mrecjb0oQo4XLLPdxHZrfOEbtbpPVkfODg3M28Oa
 s9z65aqOOkrdA1/pzBB/UDii5svFR9yc/o7NbhmI91INmvs/OlVw8qde4xBrI3ZkZdaXNJ2pdLd
 6zR5H1tIR2N9gL6BTF0VY3sbjA+ZvixBu3BKfAcJvugDD4KXVuEaqAc0t3lN+1Q9qoUSPgRupu3
 H80CMJdEJGx8dgHmFqa+r6AVWi1eO3wagaYMMBZuOaevT1CGLyc2UiP2ZJJ4GDQ6w2JSYkXOGXO
 BqfA2y9ky9vOlruiIEL7X0ekmJC9KwmikwkIGyGZoBFuStCl9eK7HWQ547jZU+kgHmAXHgnJqS0
 0r5C15mn1042aTS4MmvlbFCuFRpMxWCSVJlvvwhaQn47Q1+/g9Fj/Dlu2bOH3jJu3TfX
X-Received: by 2002:a17:90a:e7cb:b0:3b4:fcba:8c57 with SMTP id
 98e67ed59e1d1-3b5e065781emr5400237a91.20.1796503979191; 
 Sat, 05 Dec 2026 12:52:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:58 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Wei Hu <weh@microsoft.com>
Subject: [PATCH v5 30/68] net/netvsc: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:01 -0800
Message-ID: <20261205205221.1131118-31-stephen@networkplumber.org>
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

hn_set_parameter() does not check errno, so an out of range value is
accepted as ULONG_MAX, and the result is stored into 32-bit fields
without any range check.

This also drops support for octal, which base 0 accepted; hexadecimal
still works.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/netvsc/hn_ethdev.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/netvsc/hn_ethdev.c b/drivers/net/netvsc/hn_ethdev.c
index 5dc91f9503..f39a6f8ecb 100644
--- a/drivers/net/netvsc/hn_ethdev.c
+++ b/drivers/net/netvsc/hn_ethdev.c
@@ -202,11 +202,9 @@ eth_dev_vmbus_release(struct rte_eth_dev *eth_dev)
 static int hn_set_parameter(const char *key, const char *value, void *opaque)
 {
 	struct hn_data *hv = opaque;
-	char *endp = NULL;
-	unsigned long v;
+	uint64_t v;
 
-	v = strtoul(value, &endp, 0);
-	if (*value == '\0' || *endp != '\0') {
+	if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &v) < 0) {
 		PMD_DRV_LOG(ERR, "invalid parameter %s=%s", key, value);
 		return -EINVAL;
 	}
-- 
2.53.0

