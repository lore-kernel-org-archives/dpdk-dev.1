Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B68606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tQkUu13y
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 64ACA42ED8;
	Fri, 11 Dec 2026 19:49:03 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 3D3E242E8F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:55 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so630579b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014934;
 x=1797619734; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=tQkUu13ySpHsWjgEgX4DSF0UvEWyfGmzElFtJtiOoG+bqpk0cUPzVjOe4IOT8WpQqP
 JRmnXVT6PTkbMX5yNGZxVEg+GTnacQUk/kP9HNeyjyXzM0eD164A9KIYwfEj3/tVz2mS
 pjuWmIF1SL/UL7W90Dz87y3q4zpRzfhjjX9uMrCrtIZYsfI57/G+wzQoDAuPG3XIHioF
 GDDkidA2dBL+jmAYxKB7/LCqnQWYJDlQREdB9NIulXSBOUzSnCKBCPnIDvmST+P3Q4Qz
 6T8+V3Gpbfr081Z+GTcJ5JqvO9r41FxiJ1vGq3Yjq0B5rPuwpW0e5HpywVY9X4H+cw+4
 ZD0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014934; x=1797619734;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=KHsPwrbErgIW5UzbSfiE1i0Eye6KQsTrxPqk1+S6Q2Z7eC4kuWnCBm3JInjuI2qoXe
 4DW/nVCaAXRoVj2INPmv5VrqN7UV380otf4NJFbxii0mdjWj4neivsjrjwmIyb3+yZGl
 17AN/cMW5sKDgIYGL/ZsO2mkjRJ83YCz9zszgQfLFaspyeu82jk7T98LUmdxFzvTmdM/
 +W0Y8COTe4rukPVDd8oSQEYFcDeigSvAXZV2UIiAcIsTRISXVhJgoqkWKYiwV/ZKzRBc
 TVTD0IKrUugYTYctslVEiYNmJQDXi4GMglDQTNhCs0uWRd6fZB0qJWXwywwohBzXMhgV
 B4YQ==
X-Gm-Message-State: AB4q+uHc/7fKmANWC+a4GcFkJrZM8+QvIX6Xjzqu/WyPQaYjUxsNFO7Y
 fpUkf6jUHyBNmbEf3zaNEeLNSNWwXEMQEFqF89OUJ8khAWvwJxWJSKPxttENx/31F42bt6v97zm
 wP2mjgFU=
X-Gm-Gg: AZFdTZcTnDmpQ8zyaqZDo2nMdDT9ZsCijRjSsp0sJ7AQP9mY2esLS/60J3GEbchDS/P
 1PW/kSqFLo9cFSbzC9r2y5jP1YeuobRkl+X2ZjIBnmaRCJSu/0+9RAvj57RfTsjZnEwvaJtSoB/
 fS1ApTN2fo7y1dBdhYast+tbiRjhGgNjyDXEuM21SJFtWy6L2XGMcIvOj5OtRFy3Fm2T7CTXN/4
 nglx08R5LYPIx6FklH6oYvbenePpN8s08tM1VgYVqqRMzkMcwHFew6M2ff3bFlJ77MJf1Qq0juC
 bOGXBKDkA/N0djI9j6ruA3i+44jDKT+SYIEYqmmZeyolrbCHwoT8lMKzSqM8FhW8AGWRjd2jcRg
 JqOEaWf1E5+ua87bWziqsJs9Rio+V42RVUutNq6c5XNH68xNBWi5QkWoGy5qTv5x7z5uXI3Xz8U
 CZqYPtHGL7sHSPD7yXtvRMq6xdUcTsDAEQRJ0oQCVcFZNN6Kip2iY2KfwtRuOa1nb/YZnMC609m
 8zSDrZaoXCNH+T1nQd/y6/fIc87aICrMgZ1dkj3iwaFQDSPdhR2R79KKIOQSKZnpevyTsAAKyvg
 P5Z4WjwV57t2VOpt4LT6JZuLDHVcRxJAC7ggAMP276n/n1uqR5ifpvovbAFqblVszchV
X-Received: by 2002:a05:6a00:3e16:b0:8e1:7f90:1c13 with SMTP id
 d2e1a72fcca58-8e7c866cd3cmr3443525b3a.49.1797014933727; 
 Fri, 11 Dec 2026 10:48:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shepard Siegel <shepard.siegel@atomicrules.com>,
 Ed Czeck <ed.czeck@atomicrules.com>,
 John Miller <john.miller@atomicrules.com>
Subject: [PATCH v7 26/69] net/ark: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:41 -0800
Message-ID: <20261211184829.1063545-27-stephen@networkplumber.org>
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

The packet director argument is stored in a uint32_t but converted with
strtol() with no validation, so a malformed value is silently taken as
zero and a negative one wraps around. It is also converted through a
signed long, so on a 32-bit build a value above INT32_MAX saturates at
LONG_MAX rather than being stored.

It is documented as "Pkt_dir=0x00110F10" and read as base 16, so use
rte_kvargs_handle_hex32(), which keeps hexadecimal with or without the
0x prefix and validates the whole string. Both the documented form and a
bare "00110F10" are unchanged.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/ark/ark_ethdev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ark/ark_ethdev.c b/drivers/net/ark/ark_ethdev.c
index d6b1abf383..c6784b64a3 100644
--- a/drivers/net/ark/ark_ethdev.c
+++ b/drivers/net/ark/ark_ethdev.c
@@ -896,7 +896,9 @@ process_pktdir_arg(const char *key, const char *value,
 	struct ark_adapter *ark =
 		(struct ark_adapter *)extra_args;
 
-	ark->pkt_dir_v = strtol(value, NULL, 16);
+	if (rte_kvargs_handle_hex32(key, value, &ark->pkt_dir_v) < 0)
+		return -EINVAL;
+
 	ARK_PMD_LOG(DEBUG, "pkt_dir_v = 0x%x\n", ark->pkt_dir_v);
 	return 0;
 }
-- 
2.53.0

