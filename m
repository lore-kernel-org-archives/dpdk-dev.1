Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38688606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C/Qb+X1e
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6C02E42FBB;
	Fri, 11 Dec 2026 19:49:25 +0100 (CET)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by mails.dpdk.org (Postfix) with ESMTPS id 25C5342F31
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:14 +0100 (CET)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so549007a91.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014953;
 x=1797619753; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=C/Qb+X1emWl/nY3yNRoFnqVmAFz7X7VAXk0tG0Y3GpCzeAbvLJckQmlFLa1LYlMld8
 r6JNOuc30CnBEFKelOmuMmPj/AlZGaazak4b5nLDBh7/4qt8/c8iJPECFON6UwGQoAw8
 ffkE9SHiZ2pvlkgF4z8V5dy+45fgn2Z9IkNugfhWXZh+v/+TODWE5Sp/9XbLAShs/ugg
 xvTej9Cc/bm3DZNHJwnsmjBnlOaE8ldu3BWUcYZ7P3H7VG+U3xN21Toc46FBpaKR/SiJ
 Yaqxl2ssoYc1FAx074wO7rEm544sRQ5CFYPIfiSrvO/o/IcIVzyHK7wCV4bXhDTriY8v
 ZAqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014953; x=1797619753;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D574+uCnceRAP6vSmKiTiGViZJS779f1qW3F9bdMGlo=;
 b=JbbgD+QVeFYaoMZmP4e0TkiPxsUrLWtZwli93ldesAuRSkxDip30l3bSWuBRomHZwM
 JAW+KcWKOqAsBbhRKAucN6VbaunWYdvnfE5bf/4WUzZx5g5zYxhCO6+BfpLPcw0ZUI4z
 Mo8EMpA4iB+iEdLLazu0Vyvc1pvZqyh0rYHQQ6jwq5+AqT670izMTsnAMabj24CAUP+o
 gJD0O6wY+VbIc8OvOrgUOTO8b/HngdHVq5h41Frm8kb+912SNalBaPwrSf99HJzwFSjF
 lGM2BqthIgsbwWrHA8N6J6HiLDGQYuzACXDAeq3xIo5li1OoDxIKMtwAv4LibPnIf3xT
 IXmA==
X-Gm-Message-State: AB4q+uG3DskLrmOXy0YDlj/Q7gqfuDFASaL26oEEeSMSNGL+kB+Owc0P
 Lm4YQTQiKU8KnY29/60XYgKKHk74udoZcXxzutolBgsRAFBM6+jNf1jDkCj2OJ96niUwl3IqiSG
 iG0eogZc=
X-Gm-Gg: AZFdTZf6pikqnP8PxZ+Uu0kgB7xKa/w+NXtlLJ+WUaXxphfuMT6CTVJHLtso23jxyhW
 LuhH0cCyJY6oNQGrzGaqpXzTMvJuTPAU3O+ZjvYiyyn9oLlEO2kUvk025UCsatdDJ95su7mJj1Y
 8LnOzuzMPtIOmCM5Fa55J7ID69F1/n0ie0Urpx6IMB2IYGBBdihNgCkwJnaKKnST53kI/cBJFqA
 7/8bIXDFPgMJE6jHLUVq3l52VEZTtkU/8fQ4eYloxujbKJVc3qrYkY+F+/GZFpjaskWGnT21DuF
 IGxJk3RyXrNUySUc5vgXDPRJO6BoNHsrWsxhiRIvHE2INrgYB9BDm1HuU7lif01Yifieie2vMcP
 rCTbEmmBiLAP5XkyigcN/NTmxd26mofxgiqboSfQP+vY1yyiTAmWOwduEryrHSwek4EZ4QgQQ+l
 BV3PuyH49Bnzp8BPVrlRZ8Xp/WrKYNpZ28rQxCoqRamJENACkHRxO6qGRTFtmOwtjNVn0YMOAkJ
 eWUDtspK0Q5yFQyR7NlNt0toBJ2m3DsBfh+Ehbz5dz70JgnHnHN+UeHfK+X0Bw5s40EcP5V5Yz8
 LSpNe15h3VboBqyffHTWZP4pX0MgxU1e2CxlyHKLYCl+WQ8ivswA83671hl98R0lqM6z
X-Received: by 2002:a17:90b:4a89:b0:3b4:184c:c216 with SMTP id
 98e67ed59e1d1-3b8ba86a481mr2707091a91.53.1797014952519; 
 Fri, 11 Dec 2026 10:49:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 49/69] net/nfp: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:04 -0800
Message-ID: <20261211184829.1063545-50-stephen@networkplumber.org>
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

nfp_devarg_handle_int() infers overflow from the result being ULONG_MAX
rather than checking errno, so the literal value 18446744073709551615 is
rejected while a genuine overflow of any other value is not detected.

Both users of it parse a boolean, so use rte_kvargs_handle_bool() and
drop the local handler along with the open coded 0/1 check. The
documented "=0" and "=1" forms still work, and the usual spellings such
as "on" and "true" are now accepted as well.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfp/nfp_ethdev.c | 36 ++----------------------------------
 1 file changed, 2 insertions(+), 34 deletions(-)

diff --git a/drivers/net/nfp/nfp_ethdev.c b/drivers/net/nfp/nfp_ethdev.c
index 2f7ce812e4..2ad1f12e5b 100644
--- a/drivers/net/nfp/nfp_ethdev.c
+++ b/drivers/net/nfp/nfp_ethdev.c
@@ -48,28 +48,6 @@ struct nfp_net_init {
 	struct nfp_net_hw_priv *hw_priv;
 };
 
-static int
-nfp_devarg_handle_int(const char *key,
-		const char *value,
-		void *extra_args)
-{
-	char *end_ptr;
-	uint64_t *num = extra_args;
-
-	if (value == NULL)
-		return -EPERM;
-
-	*num = strtoul(value, &end_ptr, 10);
-	if (*num == ULONG_MAX) {
-		PMD_DRV_LOG(ERR, "%s: '%s' is not a valid param.", key, value);
-		return -ERANGE;
-	} else if (value == end_ptr) {
-		return -EPERM;
-	}
-
-	return 0;
-}
-
 static int
 nfp_devarg_parse_bool_para(struct rte_kvargs *kvlist,
 		const char *key_match,
@@ -77,7 +55,6 @@ nfp_devarg_parse_bool_para(struct rte_kvargs *kvlist,
 {
 	int ret;
 	uint32_t count;
-	uint64_t value;
 
 	count = rte_kvargs_count(kvlist, key_match);
 	if (count == 0)
@@ -88,20 +65,11 @@ nfp_devarg_parse_bool_para(struct rte_kvargs *kvlist,
 		return -EINVAL;
 	}
 
-	ret = rte_kvargs_process(kvlist, key_match, &nfp_devarg_handle_int, &value);
+	ret = rte_kvargs_process_opt(kvlist, key_match, rte_kvargs_handle_bool,
+			value_ret);
 	if (ret != 0)
 		return -EINVAL;
 
-	if (value == 1) {
-		*value_ret = true;
-	} else if (value == 0) {
-		*value_ret = false;
-	} else {
-		PMD_DRV_LOG(ERR, "The param does not work, the format is %s=0/1.",
-				key_match);
-		return -EINVAL;
-	}
-
 	return 0;
 }
 
-- 
2.53.0

