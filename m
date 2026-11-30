Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A047C606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HJse0iPd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0703440ED6;
	Mon, 30 Nov 2026 01:28:42 +0100 (CET)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by mails.dpdk.org (Postfix) with ESMTPS id B47D040E2F
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:33 +0100 (CET)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-cd6acc50b8dso4795458a12.3
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998512;
 x=1796603312; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ava+aO1T0Uf0vC87Di8UIUEs78giPModfduF4DoRXho=;
 b=HJse0iPdRGh5yLksxpp396uuP9FCgq4XRrPRYxURxeT3tXSNXBxYlPqNnlOr+rpq65
 jAJwLdhr5c0OsCs5kFrdx6yaFaEHV9CTrc6MtH5AZ0h89oXSSBUaa98zvqNqB0DUmECN
 RoQrpxTQ0z40bhaJ/jrZNz/VgfZ2Y6RmArdCqpbVnMgJ5jNLM2542ZoNI9LAzEeucwlU
 mu0YMPaOsT5HkSaW6NHY36VS5iaM0pAKyyIUpAHPIRUBs/pYE89/I95J8Y7GFFinS4oF
 Xdztu/wuGLtLHvnFdNmLGJAw1XidETSd+sVmKWP3t2YKOpl/KWMtcXEs0CyyhHWz2MX6
 YMUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998512; x=1796603312;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ava+aO1T0Uf0vC87Di8UIUEs78giPModfduF4DoRXho=;
 b=ArJgtBgd7cPGFPG+/4tTD2CXNtWXRQkhRKUsW+TCUh/j349lcBoK/6nbCVmcmpnRPm
 WpnIf8PWK++hX0r5zWLlb/TCYjGKK0hTMR94GCCqR4/10+3rCv0dIh0gIY5F2rI0LadM
 SQGjnfRwT3AvHukpockH+mIYUp3HPLnuVnv7w0RsGdvPp/QbroGgAgPwQOVetaUzL0DP
 6yNk2ldUpZFAPmn/QfIMoKTaoOUDxERnqZbs4b9qxEranno5/2UaWXQOW9LFgoOs4jIY
 fhqsSPP5y6YI5vOYx274lza+yfsoq/F6UfMJpgBo3AilJ6G/c/0BIG92wv2BtuaHfhnz
 Pm5w==
X-Gm-Message-State: APuU4Z98F0MrPvreMX/XpOjIsgO7AkqOn8N324r22Pt4r8QTIQXIIXRe
 aYfo3NBgI3zmhMXLp+i6Q4hU2rz4uO1YO61+6GdXvW97ou5ne8SOfSGLaZbBENAQ3AnyA/SHeg+
 bdSmx7y4=
X-Gm-Gg: AZFdTZc0yae5c+zELnIJHxOPTeglDM9wVDmPh6735Sm9LQuxWhKYlyElxnuEy5Nhs3R
 uaN6w3+yvg/CFmrUqnHy23FgkdqFxgVdx/GzetyNFR5F4DdqQyLzZGe/2wMmaAoQI+MWEYZaBUf
 iP+C8wioj1tIYu66HDF87FOPI1NmUErC1+wax/PDmgHSozPN8RYSf3czXi8QrdnkLXdyvVsIzJZ
 XsRE+JHzuvza4YUBdvKBdva3d5/PSvLEhzvqsp+VdRbhwtkXkicGPOum4cF8iHLyIV0YbGQeno4
 TF3ZlnPDPzz1qmqGftAr9mFc/io0N/jAJr8zCNWVOz0Aa1iFJzVv0vv7GWjpm5KXa2elvo4VEsg
 mg1US8yJ4vCpUWxPjgMQwcvE2005heQE7EVBeGbXKRfM9KH2l1RfOXqKd9Ki3dbJljrtGTdADRF
 gowjar/1MQkinQ4vL+Aq/HCvylnIauEhU2VoBHHnMsaLEe4LG8RedPfYcu2lENYOdjif7vLt9aG
 RV2zDvA71ee2cfReSC/xqU6K4laO5t757hhiCiNoDc14qFbxBRuai3kWm0bzsVuD8PBt+ioFDU8
 uK5CA09ZMZdy4N+cRZNOSTHKaq43+R7wkoVj4MM1nPxBtRxQ04IoFcxlw/MvTI5ZeOhG
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id
 98e67ed59e1d1-3b41c9080bamr31443080a91.32.1795998512153; 
 Sun, 29 Nov 2026 16:28:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Yipeng Wang <yipeng1.wang@intel.com>
Subject: [PATCH 36/37] efd: mark configuration dependent vector selection
Date: Sun, 29 Nov 2026 16:27:21 -0800
Message-ID: <20261130002752.2342213-37-stephen@networkplumber.org>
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

The AVX2 and NEON lookup functions are only selected when
RTE_EFD_VALUE_NUM_BITS is large enough to make the vectorised
version worthwhile. That value is a user settable knob documented
in rte_efd.h as being between 1 and 32, and defaults to 8.

At the default the NEON comparison is false, so clang on Arm
reports the assignment as unreachable. The AVX2 comparison is true
at the default but would report the same on a build with
RTE_EFD_VALUE_NUM_BITS of 3 or less.

Parenthesizing the constant tells clang the comparison is
configuration dependent. A preprocessor guard would stop compiling
the selection in the default build, and the generated code is
unchanged either way.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/efd/rte_efd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/efd/rte_efd.c b/lib/efd/rte_efd.c
index 9d5969e151..6c89d3dade 100644
--- a/lib/efd/rte_efd.c
+++ b/lib/efd/rte_efd.c
@@ -659,7 +659,7 @@ rte_efd_create(const char *name, uint32_t max_num_rules, uint32_t key_len,
 	 * For less than 4 bits, scalar function performs better
 	 * than vectorised version
 	 */
-	if (RTE_EFD_VALUE_NUM_BITS > 3
+	if (RTE_EFD_VALUE_NUM_BITS > (3)
 			&& rte_cpu_get_flag_enabled(RTE_CPUFLAG_AVX2)
 			&& rte_vect_get_max_simd_bitwidth() >= RTE_VECT_SIMD_256)
 		table->lookup_fn = EFD_LOOKUP_AVX2;
@@ -670,7 +670,7 @@ rte_efd_create(const char *name, uint32_t max_num_rules, uint32_t key_len,
 	 * For less than or equal to 16 bits, scalar function performs better
 	 * than vectorised version
 	 */
-	if (RTE_EFD_VALUE_NUM_BITS > 16 &&
+	if (RTE_EFD_VALUE_NUM_BITS > (16) &&
 	    rte_cpu_get_flag_enabled(RTE_CPUFLAG_NEON) &&
 			rte_vect_get_max_simd_bitwidth() >= RTE_VECT_SIMD_128)
 		table->lookup_fn = EFD_LOOKUP_NEON;
-- 
2.53.0

