Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833A1606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GcePj5QV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F105D42E6B;
	Wed,  9 Dec 2026 00:04:42 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id BEFE342E61
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:40 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso2496885ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771079;
 x=1797375879; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=GcePj5QVW2aXoip+jvvMAzwkww88+z0v2h0sOz5SjoihfgPZTqC4tLL8k5Kh876JLP
 j0FLD35yLqJIlwdKVgVctaggCpMJXddtw9E+6PufOAgFRiowtrIGivZs5k2z5fgx7zvF
 dbSw9q32lkzqYo9K2VIKiAVrdIGy2YaGaTyiqKgIDsYttvGGZyNYDuKjzu/aIsMGZENQ
 yYZXvAeiyKsx9EdxLH0GiGVusTO5I/TcHRaPdgzUJj/BpLjRB4v08HZQINZiB0L0ll85
 Vncr5YphTVCamuEG815KPV8QoXPEYWFuihG623u1PmTt+mylVfsxk1P0lj2ozy9JZOsR
 c/aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771079; x=1797375879;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MCQ02DTVNX/MM/nlc0jLN8Mj8OgMldXV1Aub6vit8P8=;
 b=0N8iDpbeqCYfLIvsYrd5aBH6p9xRXgycbCjq7DvfMzAYyQ2wEgFvSiYbKg6rcT+tgL
 x2KCynP4L+sC+9rqE4+c0VyiFqH/UfCxZs2d1izbOTec8F4hZtzl+x7S3EkRfGEVTYlk
 7Cl1zP6skfG5FwllyVFUtcijsWKqR9cAGrZGZbBtprFlCZ4CuUp9zug4FfDpsB5GKQhS
 y8Ic6gwRv1UwyNd+Q68MWrHVaqEaWykF8I/uxahFpM0aRQrQ7vhBsgme6bK04RbvPtgN
 DYFHLZ+3BeIFx3RdCIVtmQhfT2IM85gaVObw45cHsyyhPSAi0d8xTDmfKNPWXYS9Ol9Z
 mSig==
X-Gm-Message-State: AB4q+uFtpGWuEX6vhvZzqdysm0vyX1bJE40pcYTL2zRqFs+J/q9v4e6T
 c9lS/ZUXZxzXFFO9T09mD5pyJPzTw3Ia5QRktbb/T7ri07bB7aZ6zLLnWY+JoHeugjDdDB8Huhj
 3QP2VbwQ=
X-Gm-Gg: AZFdTZf9ivQ4Xe4ar6CkfxwlFI+MP1uTsu8r5ya6hn0yhpcghk3SuC6z/U4m96vbDJM
 n37tUFbuAgpnBJj707nZ3e2k862h97XzhYSEQd12CRXX+NNB/sDLSB1i03fT8/hR6W4webdObe8
 Y7bbRi8qYpWuZ2Vf0/vUxFbb+6PBkeis8gL2T73JWcn6ZBjuqBeUfTF0dD1+zyaDPjkUgsS/Chk
 uUUbxnJT6izcB395kAwMS3OFp4lo8btBc1Jq34N12yoJSae4yxKohYdt7staOcU4oreirg8jiAX
 yIGaL7RHBArKsdlqxKFIDpXvOAREuCgb+SyoU3mbLEnRiO6HvtbxjUnBgwC8/AmT60RFxcGScnh
 N+PUqKb7SzZOKp0ByKTtJHQ/jQPUKueibdWgzalR5gb+DT4xYi/r1eXpmRabTL8ms3SCW5rbf7F
 sTjYynTSvHOQdKrOXpciwRJmpHCpPL2FKJPvK/qObmkls8cwvLPzd+ZLjj3fPyiW+RbTEBZbTyU
 c8Tj3+IrZGT7p80deLCB41HpcbN0+TjWftm41KoVHq8doLA8MdUBYNpHputE419xY6RP34ZES7w
 RTE7DjBMYoG97jxUk41hTENaVT8EQr6YxM4IStjzwDLAzoXAcrJkrKvf1ycnmT+6ompN0g==
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id
 d9443c01a7336-2f42c34e718mr6357085ad.2.1796771079158; 
 Tue, 08 Dec 2026 15:04:39 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:38 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Praveen Shetty <praveen.shetty@intel.com>
Subject: [PATCH v6 35/68] net/cpfl: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:19 -0800
Message-ID: <20261208230338.1352062-36-stephen@networkplumber.org>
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

parse_bool() only tested errno for ERANGE and ignored the end pointer,
so "1junk" was accepted.

The handler did nothing else beyond a range checked store of a boolean,
so drop it and pass rte_kvargs_handle_bool() directly, which also
accepts the usual spellings such as "on" and "true".

The booleans use rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/cpfl/cpfl_ethdev.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.c b/drivers/net/intel/cpfl/cpfl_ethdev.c
index fd84d9b21e..856a682778 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.c
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <rte_atomic.h>
+#include <rte_kvargs.h>
 #include <rte_eal.h>
 #include <rte_ether.h>
 #include <rte_malloc.h>
@@ -1544,27 +1545,6 @@ parse_vport(const char *key, const char *value, void *args)
 	return 0;
 }
 
-static int
-parse_bool(const char *key, const char *value, void *args)
-{
-	bool *i = args;
-	char *end;
-	int num;
-
-	errno = 0;
-
-	num = strtoul(value, &end, 10);
-
-	if (errno == ERANGE || (num != 0 && num != 1)) {
-		PMD_INIT_LOG(ERR, "invalid value:\"%s\" for key:\"%s\", value must be 0 or 1",
-			value, key);
-		return -EINVAL;
-	}
-
-	*i = (num == 1);
-	return 0;
-}
-
 static int
 enlist(uint16_t *list, uint16_t *len_list, const uint16_t max_list, uint16_t val)
 {
@@ -1742,12 +1722,12 @@ cpfl_parse_devargs(struct rte_pci_device *pci_dev, struct cpfl_adapter_ext *adap
 	if (ret != 0)
 		goto fail;
 
-	ret = rte_kvargs_process(kvlist, CPFL_TX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, CPFL_TX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_tx_singleq);
 	if (ret != 0)
 		goto fail;
 
-	ret = rte_kvargs_process(kvlist, CPFL_RX_SINGLE_Q, &parse_bool,
+	ret = rte_kvargs_process_opt(kvlist, CPFL_RX_SINGLE_Q, rte_kvargs_handle_bool,
 				 &adapter->base.is_rx_singleq);
 	if (ret != 0)
 		goto fail;
-- 
2.53.0

