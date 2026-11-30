Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E89606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eembeNMM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9AFF940682;
	Mon, 30 Nov 2026 01:28:07 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 9CEDD40679
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:03 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so1303387a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998482;
 x=1796603282; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HDNk0eiFPL+Bb95WTW5HLLbJjEm1gbmzVH4lRfmMLwk=;
 b=eembeNMM7DNzlLjlC9CuzbzRLIlvMkECxG37ZNUJp5lb4BsXCj8ify0tcu8gQWSqcT
 ZDLTiKjWE37apfVJPtNjQbJmNI+32aISalObZWpqgcynVnXIWVWmV1wxz6XMHJ0SSG4v
 WPu2pImboTwCMBW+UXl68pJZlj4nmLVm/qv2R9xHZCgLLgPiO6vni+jNjiwJ7zKrz75R
 me36ECivXfhToinhBfhfuuIsqwRYWYjMRGNiWr6GvqoREya2I8Rn++YOJdGwmfXxgeEi
 MxsLDTOD9iFoqvgnmR7BGBVY2m0hFoHiHxK4tJtL+MpX29YMo+MEZO5D+9qoDA7+uzhg
 CLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998482; x=1796603282;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HDNk0eiFPL+Bb95WTW5HLLbJjEm1gbmzVH4lRfmMLwk=;
 b=CZqaMQmB3+OKeGb4K9/9MrSb9vZlr0HDHD/4zC4zTLN8PUcWZdQ7yhoUu/oMP+57nD
 eqQXjLbRs9H5H5YMccAfqow17lc0PClJMp6QE1qse+dhamoMCqGDMwlzAn/5465Vr+zc
 F59UT5y6y/YqNnCe3/IM5A9YyEvLTSOMEhBJoC37/Y4EgggaanIDibPjlDkBp0lO6Zfv
 gMpel24Oz2yWxso3uj9AeS/OCc7HT7qurmvkgAurqQ5fw69ZQvBFCpcAUIDH8xVjo0a4
 +suPk/Vlle9891dtigYA8ALg7Ir4zLIYih7Vr/Md5AmnCVBhdafVE+c1gKSzLLramx4T
 RpHQ==
X-Gm-Message-State: APuU4Z+/7uJu/3rsKvFMTajzsAkaxX1f7GSf+dUqpeOrOcalH2U6oX0J
 yPoHl8/y5tWHzNNXuCuXRpQe8fE/CwyeUHqNS8KACZMe3M7NQR+cLHdJe0Iqxcln17FcFJo02yV
 unhgHpL4=
X-Gm-Gg: AZFdTZedPYepgvyE5khrQ/lDlIFA6FSN5A4AgLIe19tql2bZBIAjV8z5zVHb5NTIcVi
 0dAmlXBwNXUvZxTlvqu4uGoAZdYtXGrbA0MvKZUXsBCvs7yBqKL9ahuOqZUpYZhIJ1SqJsUjnrM
 enlvIBf3Oum3fTKZjtgAqZlcGw2Q/gWlxnq5fYItf8MQUbOY8GhOM8S2lRsHxxJTeZO+cqXu9nv
 fYSC8TngLOmKmD4RXuV2mK2dCk5I+86DFR6oHCXWLSBfW/0Pqh65CRUkfhBkRW0Y6GRAPdTFfpS
 sxsjXhjhOMo2xcv++KYAf3ryHLzQwgq+dwLx+7yjFkh3TqYBlZi2DYkhtSDYqL7L4hXoP34fv79
 T5RHKkFUFPT/eunjXJ0Kie6DD997JYleKMq/DLkYM2inSpHFc5WZzFf1txRsgRoQkqBWNTQnypD
 or8h+Agveepcx+JN9IW7owORxiwy8xhOsg9vMwkeIzZH15PdCAhJEA5/jnSC6QBr0P0ZFOe+MG2
 34jhcDZ6VTeBMwDHFZmb6QQ/8At2gYN2diz5Kzko0W9HQZJDHvUYLMJvpduD5Jcs8Ixq93n95VK
 N6jitxNk8xVArlBCUpYV87/iFv54W0IqmYaqKWU3kJBKd4UYls+fYaIJKP2MmrrWPl32
X-Received: by 2002:a17:90b:3b52:b0:3b3:b9e4:e3f5 with SMTP id
 98e67ed59e1d1-3b41c92a524mr30896902a91.30.1795998481984; 
 Sun, 29 Nov 2026 16:28:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:01 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>, Jun Yang <jun.yang@nxp.com>
Subject: [PATCH 05/37] net/dpaa2: remove debug abort in flow destroy
Date: Sun, 29 Nov 2026 16:26:50 -0800
Message-ID: <20261130002752.2342213-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing a QoS entry when destroying a flow calls abort() on
failure, killing the application. Clang reports the following
"goto error" as unreachable.

The abort() looks like leftover debug code: it is the only one in
the driver, and the identical RSS case below reports the same
failure through the error path instead.

Remove it so the failure is reported to the caller with
rte_flow_error_set() like every other error in this function.

Fixes: 56c1817d532e ("net/dpaa2: refactor flow engine")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/dpaa2/dpaa2_flow.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/dpaa2/dpaa2_flow.c b/drivers/net/dpaa2/dpaa2_flow.c
index 979ab4cae0..cf2d66ed26 100644
--- a/drivers/net/dpaa2/dpaa2_flow.c
+++ b/drivers/net/dpaa2/dpaa2_flow.c
@@ -5398,7 +5398,6 @@ dpaa2_flow_destroy(struct rte_eth_dev *dev, struct rte_flow *_flow,
 				DPAA2_PMD_ERR("Remove FS QoS entry failed");
 				dpaa2_flow_qos_entry_log("Delete failed", flow,
 							 -1);
-				abort();
 				goto error;
 			}
 		}
-- 
2.53.0

