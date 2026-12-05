Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35A5606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kk3QHmzb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B9003427A1;
	Sat,  5 Dec 2026 21:52:56 +0100 (CET)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 77A0740EE6
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:54 +0100 (CET)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-ce13884dc47so125677a12.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503973;
 x=1797108773; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=kk3QHmzbAUmw0o/g49wkfzakj4mhGPOTWeGU19/97fo/SxznQf2JZZfG1PODVH7W4C
 JfBfqSJENiKLbLLGk5jCDUK8vzGzqRw6JnLIMvZqM7kWqrEQjlJ2CgKNQdvv208CeKFC
 u7nN5x8UhGzvC56JDwIXQeAX1026SXFRkwKzbtRNUx3ff8u4HkSuZVVBuD2iTG5j1Gvk
 lFSDweWGseTbc3dEsh5KvbceDbJMCxxn0qwK6o4dHexZ7n+UZigAVT8+572+i54++Dph
 0/VrK2WFavOKrsnzIu18ru+PnPEZbiZ3cFQtl4tBE6la0jaOk1d3JTWlGZylSiszjt0w
 50Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503973; x=1797108773;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sKvyOzFTCnK5BpQp3U6iWp7DPcr5YGlrqACcXd1UO0U=;
 b=uWLwLHpIJaIYgJodmoUZ8520TrbIepZ8MFwCanzNwOD4pv2EMoIcHfcYgcPyHS+4L6
 NRiE/rlKkRzRzdxskkyVHNo/n3E+xscLb3U6foZz54xthZ6dUa64gTVfoeRjVU0zAalj
 rE4Z7N5dbQswjgZLomaSXZtXN4mNWMmoVRQSHvxUb1CBZWpyWAWC3gFH6LTGxmkIAAFP
 nh+sM5sEPGXIyRyLJg/kCN5c7mmatf31thCojFUzX2wMddWwH6pRRIVns0MZqu7qICR/
 dQPlYG2I0QS1+lhoDglkZUZ/WayBpS4Mn1cHcO2rMWmog3/3O8Dk66dfW0lfBJOVHkPt
 rr9Q==
X-Gm-Message-State: AB4q+uHUTt8WuEN8nqOF+WoveiRwXlptGT7O3ybcr/+jRp4kNTZRj3yg
 6N2GhRECCw0CwrJ9MF4fIph2OXBlwn5iFBVoQNDfFfGxnJ+KHSz/Ugn+6uU1tX7JpphhYSM5Cbt
 S0jwGqco=
X-Gm-Gg: AZFdTZfHx/43wthSoFelzXgt/Zsf9IrIVCe3BJCKukaAPHjAaxX27iYRo+orT/AETMA
 qwtImfnpohil+cipnHEvtJkuX0WbhjSw10Ejmuj0hIumYH21ejYYd+Mup29LDK4f5dD772qQSWz
 blLaE7AbhJQJ5G3ipTq1F+3B51neeYum2nnaIX0OkCcP0hyb50WjSc5LdpCEd1z3ALbu4K8WLUO
 OLXTRznn+T9T3jLbJSbLjEgjiGLXV1/aRchqY5a4DstO4nxpwS7GPCpNFVE7K4ebvuRQRnPfOiI
 YCtufYRvyfLMlSw4iYrebu817QbUKtUxG4co3Zi6ZvXtS5yDv+V4Wtns24kKEWMTBeu8pgCMOBY
 uklEaC1NaBWVc6o8DdWqhzhB7TUkqtxil4FBFB5MYEz+sDkNfxNwF7zuymIrrrTOnNH/lwvkIRK
 dd+tMcKOynkeYB0YT+8sOnEY8bi4HesfHkEzreFbGO+/A+3a96FRYSu97mvjGp4LiutHBgXyjbE
 RMO7ZQut+iB5ML0hEEYyo6NxPWIylJEdF3BEZ4aPWEuUh8W0LHYKQKxNuDEem3q3BZZU97fgoI5
 BELmqYHwHTAWMcdUzepS3eiGjYCezeUbot16EeCH5sk3Vpiag7qnjcnx7SBLmzovIEEo
X-Received: by 2002:a17:90b:35c1:b0:3b5:a3:4425 with SMTP id
 98e67ed59e1d1-3b5e067eb26mr5053602a91.42.1796503972960; 
 Sat, 05 Dec 2026 12:52:52 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:52 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Shepard Siegel <shepard.siegel@atomicrules.com>,
 Ed Czeck <ed.czeck@atomicrules.com>,
 John Miller <john.miller@atomicrules.com>
Subject: [PATCH v5 25/68] net/ark: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:56 -0800
Message-ID: <20261205205221.1131118-26-stephen@networkplumber.org>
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

