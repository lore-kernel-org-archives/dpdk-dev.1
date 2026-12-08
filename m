Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CFE606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kBUgMUBs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6185341144;
	Wed,  9 Dec 2026 00:03:56 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id A8B8F402D1
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:03:54 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so3232135ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771033;
 x=1797375833; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=kBUgMUBswq3BjdrI+gZITOQGSHPnEpFcgr02UKoZPzIXiWD71YVrNFdSno8zsNmZMU
 3d8l+llrzNgCQrMq/cJcssJhJ+tyR3Jkw9qklF90iByuyan8l6HxgYRA6MDGAWFXHluT
 Qr0TytBZO8dpsI5q45MvzeP4T3l9eA6n3bxauQW0SYMElVuSSWYa1viu5G0wvy8T+PxQ
 MLonjzKId9ufvoHTwKs1zR5EeTBHxk9ZmPEqkFvcueGHq9Upd7049uSyRvHoIIXeAV94
 l5V9C5zKEpk2/cjLPUdbhBw6M1MT4kq+A5uPh/0JS/btseAj9c6BOVbs4zg90P07qsqZ
 x2Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771033; x=1797375833;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=fv4TayOzB3l/2KO/lhyhF6MRP/Fo3j6eWfRKjFYGFpQoKAmnbAaEEs1fcktF5ECmDc
 U24YzT2gJzSKpeAoB+X/MOgZJwWUT93ubwDz3qtJQyeX2WCUd6o25HrMDWC+FAASTRyz
 De4YkoneUCoOqMAZBbBRiutcsaNmzrMaA8oDcermmJMbeyVgk/xXcssAvOvY/VFDVhVC
 PcagQiDjgd1sB8tNnJMxEjOlkiIURvCOVFjLV4BBBV6my1cfHo+IO6Z5vMrhjlBv9oIk
 ESD1K6sXORWs45buAryZ/XQtGXUwMcBbMoWe6IxHCJ47ZgmFO2GjyNx7Pt03QMCW2STT
 OVCg==
X-Gm-Message-State: AB4q+uEygDJy1FsgQ8/eMx/kWdPMzS1TNCbKzLQ/E7SkbasPZuwVPbkE
 0jk6e1xZ9en2Sy7sJMpwX9kNmKnxTAZQe+FCUeE0+U6QN/s4x9jBsOtq0tJoWKfRHxEuuGISPQd
 liVI0dWs=
X-Gm-Gg: AZFdTZe6RMmV3UrIjsgJffQ9EF1lmvOOJvYjSw4u6PKj0BsXNdP9DmFX7i19/M+vx5m
 T99GQfB1gvAkgfOEESkKTrgcoNR0uMz5TTFwEipmEeaZW0+VX5uWD/Wn/9omQv4ZIRDYmEp3RgN
 DAKH5TTdW+WMCUrEx/Q/cA6kr0W5jIJKuTiQTGMBLnZvrzytREk6pkQgiq/YsgJfi70DTHAiRNZ
 huFQxiXodqIeqFEIFY/FqQ5dZeYLFb5avTAagQt0TX7Olaf/Fg0EftkDWFhSaMtEsLO/tG9LjD3
 lTOUHsdRIoDEFYl0TP4y+UGciIsuhwZbT4kjMZZuZ270+gQXJg7O8FL4FRVdG3jGTfCgukg09tz
 ZoZYMI1WbPwPRnTReCq3yrCaB4UglXrv7uX83J5y2KymnLFrA9Eqtjx2J5ekujgm7eXsFY5MMqU
 5mTMiw0nQ+8/9Af9MtKxSSd53eYCHIDl+iZ5rguS+IpKBoLH+M5HokIAkRP/8ceg3StS56/v1mL
 nZES2HnfuEoSAjNYpL+5+K6sEY82EG/dPJe8LKVWdRdZ0ccFKy/oQytBrYbSAhbweHKMzvQGJoq
 CxDHASNIbvL3LyN1iEnb4gXFanrtU4Zuz5SQ0kCKKItmLeyzN9kj7Aff4qBV87HZK1aA
X-Received: by 2002:a17:903:1b50:b0:2e9:b7ca:cd5e with SMTP id
 d9443c01a7336-2f42c55cd3cmr8531905ad.62.1796771033203; 
 Tue, 08 Dec 2026 15:03:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:03:52 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Kishore Padmanabha <kishore.padmanabha@broadcom.com>,
 Ajit Khaparde <ajit.khaparde@broadcom.com>,
 Lance Richardson <lance.richardson@broadcom.com>
Subject: [PATCH v6 02/68] net/bnxt: propagate devargs parsing errors
Date: Tue,  8 Dec 2026 15:01:46 -0800
Message-ID: <20261208230338.1352062-3-stephen@networkplumber.org>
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

bnxt_parse_dev_args() placed the "err" label immediately after the last
"goto err", in the middle of the fall-through path, so the jump skipped
nothing. The seven handlers that follow it ran even when an earlier
argument had already failed to parse, and their return values were
discarded, so a bad value in any of them was ignored entirely.

Move the label to just before the kvargs list is freed and check every
handler, so that parsing stops at the first bad argument.

Fixes: 29ce7059e8e7 ("net/bnxt: check kvargs parsing")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/bnxt/bnxt_ethdev.c | 47 ++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/net/bnxt/bnxt_ethdev.c b/drivers/net/bnxt/bnxt_ethdev.c
index 4ecd2effdf..fc417cda07 100644
--- a/drivers/net/bnxt/bnxt_ethdev.c
+++ b/drivers/net/bnxt/bnxt_ethdev.c
@@ -6379,65 +6379,78 @@ bnxt_parse_dev_args(struct bnxt *bp, struct rte_devargs *devargs)
 	if (ret)
 		goto err;
 
-err:
 	/*
 	 * Handler for "mpc" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,mpc=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
-			   bnxt_parse_devarg_mpc, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
+				 bnxt_parse_devarg_mpc, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "app-id" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,app-id=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
-			   bnxt_parse_devarg_app_id, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
+				 bnxt_parse_devarg_app_id, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "ieee-1588" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,ieee-1588=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
-			   bnxt_parse_devarg_ieee_1588, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
+				 bnxt_parse_devarg_ieee_1588, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "cqe-mode" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,cqe-mode=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
-			   bnxt_parse_devarg_cqe_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
+				 bnxt_parse_devarg_cqe_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "representor" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,representor=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
-			   bnxt_parse_devarg_representor_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
+				 bnxt_parse_devarg_representor_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "scalar-mode" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,scalar-mode=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
-			   bnxt_parse_devarg_scalar_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
+				 bnxt_parse_devarg_scalar_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "app-instance-id" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,app-instance-id=1"
 	 * This argument is required for enabling truflow hot upgrade feature.
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
-			   bnxt_parse_devarg_app_instance_id, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
+				 bnxt_parse_devarg_app_instance_id, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "func-error-support" devarg.
 	 * Invoked as for ex: "-a 0000:00:0d.0,func-error-support=1"
 	 * Opt-in only; default is off.
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT,
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT,
 			   bnxt_parse_devarg_func_error_support, bp);
-
+err:
 	rte_kvargs_free(kvlist);
 	return ret;
 }
-- 
2.53.0

