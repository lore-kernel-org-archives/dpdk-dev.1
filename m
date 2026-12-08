Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDADC606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JtQ3Ebdx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3AE4642E56;
	Wed,  9 Dec 2026 00:04:36 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 403FA42E4D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:35 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo3384545ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771074;
 x=1797375874; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=JtQ3EbdxrDdXHfFJg7Zi/Tgaj4ZKSvQYf8WbHsatoXZ389gE2w7Xw41CIWzyC0zUe+
 HPW14FWnmM/Bg/l+9QuySXpHtxinMsC6bRrBit0H/1bmky32IHWj66ODWRJ1HxqRAtKs
 AA791s+HzN3qbqLeQdFZWDrfjEr0S6mEA6D8NCdlGFeQZTI2PsgEbGQEZkjjp0jgUIlf
 DMgCNDDXdKIxzI00X3e9OSpDwvYllBRLeOtWekdoH8LAWxtNUz3bu8xyN7z5gTZGTz1y
 dtcEbMa0Q4C3UnmFwQ61+X1Ndj9xleymjq7r7EYpjXP2oC4nruZWDgUUe+O3TdEj28eJ
 3Hrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771074; x=1797375874;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qHRwcOkrgoDFMRH8QrMu4iAZ+O+U58pQ3ctSlTTakB0=;
 b=vn+Sf3pAXfmXWFPaoek5PRvEy6SY+5+O4nE3ku5yoFqx7lvpp6AdFvb7zSj8fM3x4L
 Q68jF0sZQvoUJ4BzB5uO3Bsk4tcIiO0wGndJtAFisA3MWciNCXPKClj4XJn2/I+ZaFG/
 BO5hqTihG4Nrec5vs3Gq4aT1+/rw2tUHyXfdSBJoMtYKEjoCqy0xm/fB3I0w4UhZH9oK
 CQyYLFqOh3TCdYysXcEYdRBXNlpbVNu1QJKWNjVBILJBJ9WYR03A7fdZMgW3UXZi8UGN
 mdzIbIvqmF58jntob1C/h53nY69wkm8+N79yHomFbD5n6TBPD7UdACBSWRmALGltYU1j
 PKoQ==
X-Gm-Message-State: AB4q+uEqMMGPjVG1Bc3yKcvhx0ZNulEua/g/pa21+3EI6VdHpheKET4L
 RdbWZA/5IY9OwnrycQiCC4/iFNDJYB7OXcw8095PfTEYS2zlpOAHk9B76jO2Fd8nvz73XjXOfJq
 nmJn3v7I=
X-Gm-Gg: AZFdTZd7zJC1FOkdGimi6Ddj7Xmx1Vj45W0alkzt4du82xIyrVYpG26bBvMDGIYihIT
 NibPS+dwvx3Ma7DTIlm3hhW5sIAelyaPjmgJIxpRoPL2s63dyJFhmWKMdqEisNNLRQqRu+CcmAS
 Md8PTdhy4GBzWc5Tealq3jeWB7Yvlb+sHuW/eWNv/S5gPhVvgZZ2VG4T7va4VNdKkdovdk3DmuA
 GwKFu+1I05KMUejAzJ3Rl3wzev+l8s4letsCG4K8jH5N93U7aQW28GK6hUWbOeOO+H90l+f8/Ji
 VCl2qgSObBgecrI7ChWMEy8uBsMabV/N2T/z9UkYivX3rbQIm68YzmE/RpnEyufag5uVCCDY5HX
 gy3qVhOhM/mUYPD5bKN2VRBLoDc5HRuvEDA76sDtIDYUg4s1oB4viYFPUCf3vbEkbYFfGEJB5SI
 Io3Xq8BVWunBpSrSMJc1CgHwV+Phz0vekDp3OrydUNhy+/QYIHaPZNNJCQtCmgpoAGrsAyZsYmF
 fmIvrjJWQHGaIGPo8EVWXeouk1HgQmA3cNosjFvK/rouIzL0rLPVuEYMDM8lxZfmL9nZM/RLUXr
 Dj4LIzBfX2gNFaIwC0A6Obo5YSa/2KDNxt1iaUNVz1kAqXL1S+tzgik9aLaJUI+/BPT8
X-Received: by 2002:a17:902:c403:b0:2e9:734c:5025 with SMTP id
 d9443c01a7336-2f42c41e964mr8492575ad.21.1796771073745; 
 Tue, 08 Dec 2026 15:04:33 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:32 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Wei Hu <weh@microsoft.com>
Subject: [PATCH v6 30/68] net/netvsc: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:14 -0800
Message-ID: <20261208230338.1352062-31-stephen@networkplumber.org>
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

