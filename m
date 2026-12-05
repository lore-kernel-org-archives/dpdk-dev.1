Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A347F606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t/zUrDRC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 47838410DF;
	Sat,  5 Dec 2026 07:26:25 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id A490941149
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:19 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so728639b3a.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451978;
 x=1797056778; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=t/zUrDRChwgQupNK0sBEw0y0W8W+05OvJT0OVc8zXKDItY9tOO14wtvuf/XIWmCIpA
 e1pEBq4NGR3LOsu2gHrIpUcwTd1rd4xziMxk2Wl9F/BrKOcRvrslirh/q1rlSpJ31AiK
 6YdGx3RYqb2+qVn/B2z5rij34I0kZC8eer9QDfsCAxFtPQHoAmLb6tp9x7ZYqGjI6noA
 tdBgmZLx59rZGvR0oTMqZgRpmI4/K0y7X+NYy3+QWPnq298fAXg5ZhDHJDDGHW1787X4
 AOspkUzA3uX30o+tVj12sgcAfuyHqung04lg8/m15RtUQz0dJgxGt1vdhEY1bDuuey1A
 5FfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451978; x=1797056778;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=LlT08Ss3FtK5jPDe0NCcZp4RYK6kPgkkqUtbP5GOV3wEMOt1C0sU8b9uUuJol/nkcf
 BwDThsKMOQAyTWKYOqg7ABzo9GJJ9or2yLllDYoyTfJqYzin3zUokHMK53dVpLLXAIaP
 db8/ckpeLguwjG2u1ZawLFl+lu0ddu67liVbg+jIjJ1/T2/p+WgACSS2dAWQUfGJK50F
 qSGirvApfIm4OKPu4WA+rShgUgeOQ4o67cUSykKSWleNvKb6JVfSDFSdZMGmH5Qc1bB0
 +l/mSeEXXI085QiSLwBhKbA0NFmYw0UedOJgEXYbIem89mP3iXXErmxnLFnVmF8XMRJA
 vn+w==
X-Gm-Message-State: AB4q+uH5fPz3Ndyaz3wv0EMrLMCWsASbvo3Cxcc3HYT4bHKbFVqdUDKl
 YJe1qv0gxvZhxDZSuAz3XanAekq6b77jedU/5Sl4b1J3f2b76PUESJtYlvpj0Su2Um1KFvAS2+e
 tFsy/Fms=
X-Gm-Gg: AZFdTZfjJw7wwsIrVyR4eioHKDZLY+Jxny5H6AeDA73b2YRXog62rJa75JlOumRhD2T
 OYBGRZml9DW4hbkRnIuurBQKlDZsHaC/5QQAz5c8/kJTRj44ynvDkWJbzSwtHgE4SDqNqo6U1mZ
 G8KHbsHr4qhcRIdZv6Fx8ZRy7MJVTDnk/emIpAPhbaVccdEG1NOIggscC3xq+gBGnKEGR5FOPGD
 g8tvUwDgugev/vkrmbX5YPHHCbpnlElOHxgN7S0iqKPBGQ4KrXqaVpZ4MAfv1REG+66wPaJboJx
 biZEOpHwxnBzgKA7P1eiMGpBqxoEuXvjFyItQcPTeni3JdUqnr65uElt77lW5kTNvRx3+2d5+tP
 /EgldgUBYdpoNKvjoAGWnDtK2PHI0xoeX9NKe71/oHoSfalkheF7Nwqp+AWhliteZKzAOPe+DHP
 dAu53peC9+Odxhls9ONQQrlTdmHY5g/cGZVNxC4LBIgPZ11t/mwW/gP9Uwm/c1L8RGbDX52//0H
 Thvf7bnwi97vktMYrXRL5rhFv1zGHyacGWK8R/xHJM8paB30LMGxfuImsHAxU0td5y2JhowYaRB
 tbghpjJLT8gPjSirQeXsc2oykA38zJuKidaLrnKi253b6G02P4Cy/dEYrr31sy4QYM1T
X-Received: by 2002:a17:90b:528c:b0:3b0:aaed:48d0 with SMTP id
 98e67ed59e1d1-3b5e0694e15mr4117931a91.37.1796451978113; 
 Fri, 04 Dec 2026 22:26:18 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:17 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Wei Hu <weh@microsoft.com>
Subject: [PATCH v4 30/68] net/netvsc: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:07 -0800
Message-ID: <20261205062551.19553-31-stephen@networkplumber.org>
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

