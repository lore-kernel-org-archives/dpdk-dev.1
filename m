Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9F8606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O2DDV2I1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DF8F842F57;
	Fri, 11 Dec 2026 19:49:17 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id DA9C342EB6
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:07 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so630713b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014946;
 x=1797619746; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=O2DDV2I1HR88rjH4gmXKRCb76zNdO5R611AUsWvdc5CrAJ/VOOak6VsxAQ84BQXcy2
 kwHcL2ETFp2+le9BnxgLUsGlzZjNhJ/mpKrVcvv2//jHDUghIx7CZGRjL3BTGs8KW93A
 F1YlL7ZsX+liLmY9R4KQ6ALVWLBo7nIuGptSC6L/znINn16w34t5FyqN5+UnFEeVCest
 lWCW7tJnLLn911Xx1S17uIjvPv0sXdQ4+gS9a8peE2aZNELbaqv+1yH3ldod6SKr2qv5
 nHzuhctU9/5fNyuds2h3+w6gb8KopZHHCmVbtMHYyjeZdBMxkTpkL0WIaS/aiRSMfAN9
 SEEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014946; x=1797619746;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cKZnu1rTr7c/Ijov9F9quRvUzuktu9AMTFQRsUw4NS4=;
 b=QjyVbiyzBus5e9zNdJh3i9nF9EKFBYyeq5e7TIgoDet+EgPG0SWTJWSshIffa1c5BF
 BLc41rwLT2QmF89uP2+1VAPJJzdCr3NfLYILeiwywl9L7CjBYyxQWGBQjoGOaWEYrDnR
 B42L+Muusn61rIT5KosIfOoeLeooIg0MOnBDjSISY0TAy16zNj/cRrXL/Ylry40Zp4Uy
 H6GbNjIEF/VATWe7d8hZZtdvnclKtwVKOGqErS0A1fpy5jvJqWoU7goMqZAFun5ug/Wf
 CRNnolkXyE6eycNlo9xHVZdIsTAl30a2hDeZ5ci5syqF000Dgrkb4Km7/fzbZich2h+r
 FteA==
X-Gm-Message-State: AB4q+uHF6258209Pu+W6nlnqA4lmWIrAZ8rhVa5TxLuG6kftrzh+c1BP
 SdGGH9Is+za3iaEcwT9qaHOsmh9hJWfG94MqpLG+gFavoszqpSDRZ5Tpf3l5noVBHYhGB+QnH+h
 R5fyzGIA=
X-Gm-Gg: AZFdTZeoTpFSF2/UVnC1kPbICYbKxlbrfSonQaUaSjY6veIcV/0oxns4+wOXagqPRId
 fBTbY80Ti+4hBI4pPZr4TUhrd/8LNch9sHYY9dpWiZzQS3+D+chow7gNDwNkJ3KD/C9FP/ZbK+f
 NrhwDyf+8xfb2qGBQPIFW01KN8mvCKOdtEJgqYQXbbFCYmthx68bx8E6qGZErGh/To4l8+Sk3BB
 2G7HW5d/yiOTe9iwuxGTwJcSwXLZFBIQ0UzJtIVzs2/5fB12OCqWePIeqg4FiMXGuOo5eHGQqEG
 t7lKPLHbz26CaiKvaqoFY6Jr0Lx4LSa9UstkCG/fHOA9TEJFs/qUfSAMiaNHqKL2bp8XBttubEF
 2cDnf/J5FKTeolX1mq6YEzAOEXNieyBnnz2yPBePosmeBDvwOS4oPjcVEqCoABIYoQH+Tl6NQXo
 ICmUO0vtnLRTYOokU3myrt3arsoNMZQLRlOpaA1MRUbpZ+sc19oP5rqODWAjhTBDi0W942JSsbc
 myWK0gTiIOqstjwHMv/oQsXY5EdCtvh6Lrm4W2wYiJkP04P+Etj1HbnHYHS7uxQAZi/YBODIGgT
 IrlwcLcrIkkLfLRANK4hl8+ns08lBFEQiJQ4CfIIM8H0Vg2kvH/XUi8kc17qERboEoiA
X-Received: by 2002:a17:90b:35c6:b0:3b1:bee2:223d with SMTP id
 98e67ed59e1d1-3b8ba87eb37mr2843929a91.53.1797014946317; 
 Fri, 11 Dec 2026 10:49:06 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:06 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Martin Spinler <spinler@cesnet.cz>
Subject: [PATCH v7 42/69] net/nfb: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:57 -0800
Message-ID: <20261211184829.1063545-43-stephen@networkplumber.org>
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

Replace the open coded isdigit(), errno and end pointer checks in
nfb_eth_dev_create_for_ifc_by_port() with a range checked conversion.

The "port >= LONG_MAX" test was redundant with the interface count
check that follows it, since ifc_cnt is far below LONG_MAX.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/nfb/nfb_ethdev.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/nfb/nfb_ethdev.c b/drivers/net/nfb/nfb_ethdev.c
index ba7c849a4b..f2ad831c08 100644
--- a/drivers/net/nfb/nfb_ethdev.c
+++ b/drivers/net/nfb/nfb_ethdev.c
@@ -965,19 +965,14 @@ static int nfb_eth_dev_create_for_ifc_by_port(const char *key __rte_unused,
 		const char *value, void *opaque)
 {
 	int ret = -EINVAL;
-	char *end;
-	unsigned long port;
+	uint64_t port;
 	struct nfb_ifc_create_params *ifc_params = opaque;
 
-	if (value == NULL || strlen(value) == 0 || !isdigit(*value))
+	if (ifc_params->map_info.ifc_cnt == 0)
 		goto out;
 
-	errno = 0;
-	port = strtoul(value, &end, 10);
-	if (errno != 0 || *end != '\0')
-		goto out;
-
-	if (port >= LONG_MAX || port >= (unsigned long)ifc_params->map_info.ifc_cnt)
+	if (rte_kvargs_to_uint(value, 0, ifc_params->map_info.ifc_cnt - 1,
+			       &port) < 0)
 		goto out;
 
 	ifc_params->ifc_info = &ifc_params->map_info.ifc[port];
-- 
2.53.0

