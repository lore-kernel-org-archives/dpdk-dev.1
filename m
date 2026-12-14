Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5807D606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtFukhA8
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C928640204;
	Tue, 15 Dec 2026 11:20:39 +0100 (CET)
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com
 [209.85.216.51])
 by mails.dpdk.org (Postfix) with ESMTPS id 67A3C400D9
 for <dev@dpdk.org>; Mon, 14 Dec 2026 18:22:22 +0100 (CET)
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so2210612a91.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797268941; x=1797873741; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eVy7aQ2nZDYly5SYYh2pIDoXWYaPqtsQYKHHGhF4pJI=;
 b=PtFukhA86Bm0S/U8ntE36zQml5ouIsch4sQ5FG8UG0N18wlWqsl2aANE6714NszR66
 JF9Xj+X5eoLeDRPLQOSPnN1o/c+02WgHh5BcoXUpbkDfpZAzPUeM/+9WVxnUstlr7Zdh
 g0EmXGQ65KrJqrwkO4MAM7STXBByrl75HKGxmKo16An/fx9jZTwwBqfPW0wDVl4tgKCe
 eYWvGYEFPMWLDkRv4URcIHq2YoDTGgVEsL30nmdH0+g4RY9tjqkFUXUKNRmUxvJ0krz9
 LpbmBJRX60rzJAjN2jkU4bsx1MD3vdA8XdfmfcUo5mSR3ANs7DBQAqhk3SKy0aOqUJgH
 NZIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268941; x=1797873741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eVy7aQ2nZDYly5SYYh2pIDoXWYaPqtsQYKHHGhF4pJI=;
 b=RUXIYOw2Ldg9fZF4mJf7yoGgciD0OegXY+3VM1CLq2rTQlsyc81D2IcTYYLfoZX2sI
 HN8EXnwOu8E+NXtP00Q3xsYz7PlCXvEECbyoDYfsNP+iBbN3a2Wu76MBhPoMnP6i+0x1
 39/4pqaVkE4xwXJvBexnIYegHY9UaUsvmCLaOUaoYqfd8w57UR+sczPLC21esrcTj6ju
 +zMTB+5Nv0l3vNiLDGV4yqeOLkM/1/ef1TYgE7mM2flLw3CgBpEuYCawTqtpxXUZC39C
 q3eYRv2V5h2LLny3UJEcqtSBlnQqyM99I8ALEWjewWzT+g3YyPugSBZdqKQOWSKbXlS4
 GE/A==
X-Gm-Message-State: AB4q+uHxUoYvzhlyi5NBgIiVu18TGtC+deAe8Tex/6bw7qgsbgxXHrUC
 ZCmWsiiHngUooKohUo4et8XOWMyi/joWu14CsGJB9vqA6yzAlXoMtFtf
X-Gm-Gg: AZFdTZdYRpLQySRPmmN0QUq5XZFIecivhlXBPpDfuFIxy4wK8/RYeP7CCH5HFG4Oplt
 oGuzQCRJSLTaLcBw6NzFI8WAQZANXoTZOcocuzl0i12lLnBqcBe/5jFWYcBQU8S55iVtCb5fhep
 NQQECMvZtKrvEY6hpKNB704RgJPXfvYBrlei9LNBqKtIMCgbX4N6aAp12QklGzQD3ugMQDVm3Kp
 3LAVh9z+g9oQl1rhpeVnQg3FJs6HqRGo2K+mU6+pNQWB0oX0ngwkikUZvSnZGLtbXPFDKl1rbuJ
 xB+L/EexdAK6rQj7drih8OUXdS4nrn7b1u1OuxmcRYQvk4ad4hqtvAHRlDSxGEA03wht1VbBetN
 B/vlEAE16j6ICF4q/YIsk4fIptkyZeS1RxhEzVBVnnphP8vfgPBa9F1SNv5nSaXLa9Oh8ytVuhF
 egSAUifk0AGZGyo0HTwM2icP90svfh2d3aF+YcExJWlRbJZwRk0J2kzhHP5C5cQzhcipS4/N1mi
 Ed742i6BGYKM1u1YPf5rtWbarDYss1mjII1Z5TdO3AXkqna8VavrRToD8MqNTTF8LFhkGQEBp60
 Pvrny1QCEDSNcdzAqmG9tNr5cusd49yXqZxmDSk7PepV5Z2/bUDLFxCnuPj9O6+fj/5gag==
X-Received: by 2002:a17:90b:4987:b0:3ac:9e76:aa97 with SMTP id
 98e67ed59e1d1-3b8e9d2be69mr5545096a91.6.1797268940771; 
 Mon, 14 Dec 2026 09:22:20 -0800 (PST)
Received: from localhost.localdomain ([188.254.126.3])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5ed397sm1013467a91.8.2026.12.14.09.22.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:22:20 -0800 (PST)
From: Mark Bulatov <ms.bulatov7@gmail.com>
To: Long Wu <long.wu@corigine.com>, Chaoyong He <chaoyong.he@corigine.com>,
 Peng Zhang <peng.zhang@corigine.com>
Cc: dev@dpdk.org, stable@dpdk.org, Mark Bulatov <ms.bulatov7@gmail.com>,
 Alexey Simakov <bigalex934@gmail.com>
Subject: [PATCH v2] net/nfp: fix bad copy paste
Date: Mon, 14 Dec 2026 20:22:00 +0300
Message-Id: <20261214172200.5977-1-ms.bulatov7@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261111165515.6157-1-ms.bulatov7@gmail.com>
References: <20261111165515.6157-1-ms.bulatov7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nfp_net_flow_merge_ipv6() function contains two blocks: the first
iterates over ipv6->src_ipv6_mask, and the second over ipv6->src_ipv6.
However, in the first block, ipv6->src_ipv6 is passed as an argument
to sizeof() instead of ipv6->src_ipv6_mask.

Fixing this by replacing ipv6->src_ipv6 with ipv6->src_ipv6_mask.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 9f27cb889246 ("net/nfp: support IPv6 flow item")
Cc: stable@dpdk.org

Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
---
v2 changes: Correction of the 'Fixes' tag

v1 link:
https://patches.dpdk.org/project/dpdk/patch/20261111165515.6157-1-ms.bulatov7@gmail.com/

 drivers/net/nfp/nfp_net_flow.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/nfp/nfp_net_flow.c b/drivers/net/nfp/nfp_net_flow.c
index 0e5003ebe3..80b4db1f4f 100644
--- a/drivers/net/nfp/nfp_net_flow.c
+++ b/drivers/net/nfp/nfp_net_flow.c
@@ -296,7 +296,7 @@ nfp_net_flow_merge_ipv6(struct rte_flow *nfp_flow,
 	ipv6 = (struct nfp_net_cmsg_match_v6 *)nfp_flow->payload.match_data;
 
 	ipv6->l4_protocol_mask = mask->hdr.proto;
-	for (i = 0; i < sizeof(ipv6->src_ipv6); i += 4) {
+	for (i = 0; i < sizeof(ipv6->src_ipv6_mask); i += 4) {
 		ipv6->src_ipv6_mask[i] = mask->hdr.src_addr.a[i + 3];
 		ipv6->src_ipv6_mask[i + 1] = mask->hdr.src_addr.a[i + 2];
 		ipv6->src_ipv6_mask[i + 2] = mask->hdr.src_addr.a[i + 1];
-- 
2.39.5

