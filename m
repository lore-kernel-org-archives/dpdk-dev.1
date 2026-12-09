Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1FE606A33B
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=XcK/CGLg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LULrcPgU
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7FD5640A4B;
	Wed,  9 Dec 2026 17:02:02 +0100 (CET)
Received: from fout-a5-smtp.messagingengine.com
 (fout-a5-smtp.messagingengine.com [103.168.172.148])
 by mails.dpdk.org (Postfix) with ESMTPS id 88AA4406BB
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:02:00 +0100 (CET)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfout.phl.internal (Postfix) with ESMTP id C16D1EC00C6
 for <dev@dpdk.org>; Wed,  9 Dec 2026 11:01:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 11:01:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm1; t=1796832119; x=
 1796918519; bh=oPqqUPA8Nx5WYSK38hxBNUSS5iulDSCt/7saU/J06l8=; b=X
 cK/CGLgii23HcOpmhVfD9LkEpdR82y+Eb3fJ1j15SieSyTtBl0lmZFzu4ncCnSv3
 Vkq9NafOjTCO7ULAAmupt47Wg8qTV2bHDzm/MTKKNewHtFVGUKH7/c6nTcxIlGH3
 +3xCoBsy1BUofcyZ612VL3OB6DjSWi/lpJ7x1QZShHGkcKFEvZWJzAKTww5RBOlU
 otsdBB2QqpEQjW44aElZ8UltU0s88PBFZemGMsOsJTJv4qvqy9FqMTx07rcd+NMD
 2fh9BuW3plhrYO3eiyYzuwsc/GTHQFlfgBVMuCXRE79L/J//9XSxwi3/m3nCsNdl
 RLOiVipcjKgpW8C4vyjgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:content-type
 :date:date:feedback-id:feedback-id:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:references:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1796832119; x=1796918519; bh=oPqqUPA8Nx5WYSK38hxBNUSS5iul
 DSCt/7saU/J06l8=; b=LULrcPgUQEKnv0y4SmxX87N97MB5OFbmSu8+ZpDTqlFI
 +PQfEhOZ+ag+Xh63xaPe1TcgHzvzWRLU8IzIYGvK+fjkwUwTNnkkORaCZgwJ1g+Y
 41jNPp0Ztp2PSFDxUL3g9pbAhorwpYEL07gt8N2LJbDqMXFwcynrTM0Z3c7nRCMP
 vXLkfhHSz9MoEm9R71h0XGHNLDqFoBYSCc1QkolPEAQt2AKA+bRfHg6JebIdP1BR
 /PpsDXUXQkbKFuWjSMjHo+KDcs0bP89y+eU1uGXctPrjtURqA32be1P9dwpu8OLz
 8hB7yCvBnMgT0BGnrQ+vp/VL6gWYJPWOYYB7ysyD1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796832119; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:mvKtKEPCxi8YAIhjgMLwgGn+41usEQdegmlwSuK7Maeqt1a
 Z3gfDqqjaKukmm+yTR7OQGbkU8BCBWs5OdnrT/AoThevW371sEANCGa22diIQZv7
 JozJDZsH9a24e7c2UkmLj9x0SWNp0qkUMpKSEcfJ9Iq5UJiDiGYs4ga8uh0u9f0H
 aFww/APXRJVwlhDsA84+nay0OURZcVeW3/QvDT3DvyfuznlYbaOBh0toTEvAjFiU
 uGraC6W5vkuMD2DtysSgZT8ZAsjiY5++TfKuScMlS/iHvEKjE96yRXXTLlzuEbWs
 SGakMhcxrkTKaRNqNt6P5Otdod+QuBpGZ9+S7LA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
 message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:Ed5FxFj6zM4tYPRV+OoMN0cAIe7qJgmLiBZo3S/vNqY=:MZVTsogl+Duvh78Ls3ANPG7PbzUVo+XcHV2qloL2znE=;
X-ME-Sender: <xms:d3sZa5XFHZjMdZxiaax7f2VldqGucW8K8nzFwHOWFHGQ3GvnDtGedQ>
 <xme:d3sZa_ePKlLRWeCjdje5SiEnq-chQr-45X_2pZt1vtZ0fnKzUIb5xm-HUO9Dxeo5p
 enVmggsvah70Z4ZNSvWrwnD6wtvQeYrmid3Sp1cl6s85wH-sxjKtw>
X-ME-Received: <xmr:d3sZawcD3CsRMK747GPT2mg765dfX5ZoMlmn0Rr0OswEvl8v6QtrWyTKflL-5Mb9pr0UmFO-QBnYLienvm8N8-RkdBz7>
X-ME-Proxy-Cause: dmFkZTE+zFUjB9z1WJ6FY8wN9XNYkSnlifupV1qpRqyIBbhpqXigRWK8paFHUwhfGEFLlA
 RZmdkYXS8OgyjcusFAF6jYSdycuxtP1YzGe17fvSNmkl2L7FPFuKGs8O4Xx9y3YC8cDmvP
 R+1AGAyrHWAxgR9y5s9hnOW1GHu/+Vc9kM9dF5RpB9bzdJrSXv7rwcM8dwrvGyllUn3HR8
 SEy2Yh69Mz4L/aH5XVfM7O06fyCM5Mzotf0AvuCs/jEttZ6TtHhQQhfJRk6tsBBZADYVZ+
 CPFP5vrnr+8ckVNYWw+t7b65fgkuR43tl8Ir9gQliWJHh8QvcDAr3ql6eFCTEP2PYBHZtO
 ZHEXU0gteTAeTKC7HvKxL5R1YYTu+A2k9Zd7Dt3iYDs0kEKvwy5AIWIRRY8iTduePWAyAW
 7LzVZgbUJI2Ih5xtLVkIoVpbWcIM1qwwBBSR/09xFsA76FuWdGUnMK5xIGXduLMnANr8df
 bkuTmh2qnCI0CPwtPwVr7+f2DjGWPFHe8qRapBTG0+NclhrMaXI62hM7LMwBJKEp41dKwA
 qgDtTeBDE/gt7fEadyikniwZdxZsUQgO9KxNj+jpxj96dMHm6Zms6OI32aBNs2QuDIy4ka
 952WqR7xm9wyxuutKZykB55mOXPgXFAVTQj+WBttABT+oTkUHPvDYEQOdL4w
X-ME-Proxy: <xmx:d3sZa5Koedpssi3iGVr8yTfz5fV_BXw0rrNn2sl9rpIIKz-XkyRWJA>
 <xmx:d3sZa3Jd-tG9Yanm1LHWn0ZNlJUy0HMWFx6eeFLDy0DMxMLwtheO2g>
 <xmx:d3sZa7G2G8EyayIRhqwNf9R3cFIkOvtJk5ru4OaQRSjXKcmZMh-G-g>
 <xmx:d3sZa8nEQKlv3cQKRT5OH6Uk3gadif1WUHzuL05ac_y3RhYix3sEzA>
 <xmx:d3sZaxV8hrQKgOJ0jCxrdD-ZvQw064ZeGl3dt4f8aQJ9snoupGNiEbyc>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for <dev@dpdk.org>; 
 Wed, 9 Dec 2026 11:01:59 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: dev@dpdk.org
Subject: [PATCH v2 2/3] ipc: increase hotplug devargs limit
Date: Wed,  9 Dec 2026 16:18:13 +0100
Message-ID: <20261209160138.1144689-3-thomas@monjalon.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209160138.1144689-1-thomas@monjalon.net>
References: <20261103170717.1243319-1-thomas@monjalon.net>
 <20261209160138.1144689-1-thomas@monjalon.net>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The maximum size for devargs in hotplug IPC messages
was defined at 128 (EAL_DEV_MP_DEV_ARGS_MAX_LEN)
while rte_mp_msg.param can use 256 bytes (RTE_MP_MAX_PARAM_LEN).

By defining devargs as a flexible array,
the maximum devargs length in multi-process mode is increased
from 127 to 247 bytes, excluding the terminating null byte.

Note: longer devargs could be supported by extending the IPC API
for variable-size payloads,
or by storing devargs in an anonymous file
and passing its descriptor through the existing IPC API.

Signed-off-by: Thomas Monjalon <thomas@monjalon.net>
---
 lib/eal/common/eal_common_dev.c | 2 +-
 lib/eal/common/hotplug_mp.c     | 4 ++--
 lib/eal/common/hotplug_mp.h     | 6 ++++--
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/eal/common/eal_common_dev.c b/lib/eal/common/eal_common_dev.c
index faa09114cb..00a255aee5 100644
--- a/lib/eal/common/eal_common_dev.c
+++ b/lib/eal/common/eal_common_dev.c
@@ -277,7 +277,7 @@ rte_dev_probe(const char *devargs)
 		goto skip_mp_req;
 
 	if (strlen(devargs) >= EAL_DEV_MP_DEV_ARGS_MAX_LEN) {
-		EAL_LOG(ERR, "devargs truncated (len %zu, max %d)",
+		EAL_LOG(ERR, "devargs truncated (len %zu, max %zu)",
 			strlen(devargs), EAL_DEV_MP_DEV_ARGS_MAX_LEN);
 		return -E2BIG;
 	}
diff --git a/lib/eal/common/hotplug_mp.c b/lib/eal/common/hotplug_mp.c
index 3cc1901bee..438de71bbd 100644
--- a/lib/eal/common/hotplug_mp.c
+++ b/lib/eal/common/hotplug_mp.c
@@ -367,7 +367,7 @@ int eal_dev_hotplug_request_to_primary(struct rte_mp_msg *mp_req)
 	struct eal_dev_mp_req *resp;
 	int ret;
 
-	mp_req->len_param = sizeof(*mp_req_param);
+	mp_req->len_param = sizeof(*mp_req_param) + strlen(mp_req_param->devargs) + 1;
 	strlcpy(mp_req->name, EAL_DEV_MP_ACTION_REQUEST, sizeof(mp_req->name));
 
 	ret = rte_mp_request_sync(mp_req, &mp_reply, &ts);
@@ -393,7 +393,7 @@ int eal_dev_hotplug_request_to_secondary(struct rte_mp_msg *mp_req)
 	int ret;
 	int i;
 
-	mp_req->len_param = sizeof(*mp_req_param);
+	mp_req->len_param = sizeof(*mp_req_param) + strlen(mp_req_param->devargs) + 1;
 	strlcpy(mp_req->name, EAL_DEV_MP_ACTION_REQUEST, sizeof(mp_req->name));
 
 	ret = rte_mp_request_sync(mp_req, &mp_reply, &ts);
diff --git a/lib/eal/common/hotplug_mp.h b/lib/eal/common/hotplug_mp.h
index c12a957935..ff67710e47 100644
--- a/lib/eal/common/hotplug_mp.h
+++ b/lib/eal/common/hotplug_mp.h
@@ -13,7 +13,6 @@
 
 #define EAL_DEV_MP_DEV_NAME_MAX_LEN RTE_DEV_NAME_MAX_LEN
 #define EAL_DEV_MP_BUS_NAME_MAX_LEN 32
-#define EAL_DEV_MP_DEV_ARGS_MAX_LEN 128
 
 enum eal_dev_req_type {
 	EAL_DEV_REQ_TYPE_ATTACH,
@@ -24,10 +23,13 @@ enum eal_dev_req_type {
 
 struct eal_dev_mp_req {
 	enum eal_dev_req_type t;
-	char devargs[EAL_DEV_MP_DEV_ARGS_MAX_LEN];
 	int result;
+	char devargs[];
 };
 
+#define EAL_DEV_MP_DEV_ARGS_MAX_LEN \
+	(RTE_MP_MAX_PARAM_LEN - sizeof(struct eal_dev_mp_req))
+
 /**
  * Register all mp action callbacks for hotplug.
  *
-- 
2.56.1

