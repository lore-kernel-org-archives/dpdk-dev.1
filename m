Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9F2606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GmLvnR9x
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0535E42EF0;
	Fri, 11 Dec 2026 19:49:08 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 47EC342E7E
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:59 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so632219a91.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014938;
 x=1797619738; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=GmLvnR9xFQyXM8+JFVdG+OUyASknQCEBdNCTqoagTqPuOQgyHM+0brBm32hKyA7yiP
 nGyxoGV1HVEuWlQWAJsvZhZ33QkaXF+ehCTOhnFIBq39+Dfx6GQjRsIzx8sklaU+nD2f
 JQ1z5b0FFXWKUK4Gzc5OzZf1u/BCNiKJQHnGnby/po4X6yJ045+Ogllz9sc1nI5gzVAW
 0NBclcyOL+XUxe2tTIPwxgWE/gABtq/K/+AjBeDbnCP7FCB3O24a4ltil8Qz5C7bUTgv
 yeIFsRZO+iKGuxe+CSWVsZz/hVb0lNQI0PJelmz4eTV4KVR6uhZLej/PAn/TO2HSkiUb
 hz1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014938; x=1797619738;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=kvAHkPrIwd/4rWNEPhy/0KX+kimK1no7SWNMPVd751VfETKs5FAANq1w+1oewcw9xt
 QpbDw9uP0qAOixXM1K3rwtQ6n9yit+edXrmGRCUshlQXUmMvy3VbU7ruJY+uf6cVZu3Q
 lHU98LP2rW1XJGKGOMevfh12AF8RCJalx9NBlDhiuZFpRo6EMJyxtOSNS4oo4/f3NZRA
 yJ8KwXTeyfiU1F2bcDCYin888HJzjWMijWSKzMPM1MY77q0qqF6MN4Kt7HEbioohqK+N
 yzBA9QmJ9SUIV5CiJ+QSYSqbiNPNv7nFJkoqt/pU7WAx39ETSwVz2rCfQcRBCdphBiEF
 Bxbw==
X-Gm-Message-State: AB4q+uFywZ+K5epfJfiQGQuNNat/TS/Q8pIpI+EQR9rEtx29T7XqcLxz
 Z21bN0h07Pwn74gGYnc/jAIXjR+AtIS5kYOPQRzuyiwIKB7TJbWhz803niLbJOxbv1Tk0e9+KeC
 97GivQo0=
X-Gm-Gg: AZFdTZcGJQbgqwzaOuX/c2W44JdWeU4JjmmWcfXYFM6+tfJ1Ej3ciQ7FHG/J1UyrBLQ
 7M69x7S9hXG0whOnJ55TL4h1MYYzj1CQsYDNj9wX37DiRWlqKaPMgoQVmmdxpsNDVPF5/UFWN0X
 SjYhSWF3f2stYWjrr9mNuzKdfTasO55FL38y0J9ps59QdXvFgc5SRp7FVmjQkdCb0wijIR/YdGx
 SZSHpHgldULwPoo25sxTfg6E/sne0+LtY/0h3iPdE1uWtz1n61g5t0/wMX5souRfNEuwuuV8ywA
 veSubqLeR5bns8i6dxtmM9Toap1LcdugNffFiurYCOcmGFO8dTErQICHplRT1ikoef2MwaS8Xn/
 gmBGpLrcUm0RQtPPYYumDyaiATs9lfryI+i2GAqTVilSAdv8oFRvGxnVhI2UZiRgXfv3LhRnoyS
 uQb/9Ei5q8lijUN7uIyJnr2gh17/vU3igFETDU0De6SM2iccxQ1sxoVOgWGAmi+4VGD4WFP5s33
 5fuGJUOsUZtGZFKoA51/RJUL3K6b4zRFFuwwWAaZlc4t0EICbKUKIH4CNGT4YJ6nw99rjPUIGcU
 mMKVqmzSe4eJ3qTNKgEUynsdEI0CqTxv7qTIJ0fdSwL1d7MCZI973FLwQnu0Bv364Yl1
X-Received: by 2002:a17:90b:46:b0:3b3:fd13:683d with SMTP id
 98e67ed59e1d1-3b8ba86a405mr2371143a91.55.1797014937703; 
 Fri, 11 Dec 2026 10:48:57 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Wei Hu <weh@microsoft.com>
Subject: [PATCH v7 31/69] net/netvsc: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:46 -0800
Message-ID: <20261211184829.1063545-32-stephen@networkplumber.org>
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

