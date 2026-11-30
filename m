Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C5B606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AYuc+o2t
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 097F84067A;
	Mon, 30 Nov 2026 22:52:21 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 55976402BF
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:12 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so5211898b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075531;
 x=1796680331; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HDNk0eiFPL+Bb95WTW5HLLbJjEm1gbmzVH4lRfmMLwk=;
 b=AYuc+o2tMtLYqclm7o7AH0cAdnStie1TSGMgEvgD8tQ7Wh7fkeN4xBKH3f4Ufgb6YN
 9N5GRSDEyTWJciImGV6tdId+yPRmaNSHA2wRIcDCl7d+/bHVqTf03aeAq8ptukVG5I8N
 AXR2CfpjwpYswQYClb0RZRW4F7hyYoVWspFCS5UZCnNYivxlRyogHc1SyVT3DjKePrnj
 zm599mWEP4eosggBTEbKS0Rr0y0XRO7R2KhCrYj1F8UtC2EyRzuDrOb6gnwLmtgZwujM
 DCyeYyUTf1+87kIfcVw/1NaUG+vqBasZaT+ZDQQ/KimecEDa136JLSGb3vYiT2Do99VL
 e7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075531; x=1796680331;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HDNk0eiFPL+Bb95WTW5HLLbJjEm1gbmzVH4lRfmMLwk=;
 b=L0TBr2BQ+v7stt/qyHffvBN0UNeRIFn/6tUI25fQ/gzStiCKhwg/FfByu5+CK51pkC
 momHpgl7sTmm7Uz6fPfumAEG0XgIjQx++Gpko3eqD86hBYSnoKRFyYX/CbbbWZn5oNbI
 rxUhdJRYGJfIneKPVRCrjc6/HZprlHErKn1z7etPRPLIcHIwMOpIZfXplgUtYGptuEdK
 XJ59ceBkJrKGs9N6oScme5Q6Lg7KG8ZShXnYU3RuKaaUuRB9bODme5an+0o/MDSEZUKB
 lwmGcRoKWc+lKvE7JC27ei3JZo+rKVn8pjXTHKy/edoD+PfkigSbd9Hhq/DFvCHwcQ/T
 ASWQ==
X-Gm-Message-State: APuU4Z/due6mFZ4u7NGZj+YrwQF9CG1qWOvRSbkl3Hzbl5J4vcTLNWBd
 wzXyL1o09GmepxOnCOyTBgmEzCH8qevX84RnorViCxwgLxYvemk9IZtLUPS7Rw5x5sCFv8zyTdO
 B9U/IIgU=
X-Gm-Gg: AZFdTZe5ZRVbwpqnLwmXdNPuoa5i5Cmp0iPxNIHmwkNG0zKUooLjmzzEmQ/IAEZs+c9
 8gpd0uQnA32jK6bw4gWYzVspAAEryCxb3X/VfKGsDFeIQM5gkLL2lAJPpYaubF9Iof2myMFoNZc
 OcUo9urx68qiDQj44g4gN8rbTmZ1RQTkv3SeBhI9NEUEGpuo7pOaecuLB+mVo0zZjTYVvhhYRSC
 I95uTrxr5xm5PZioXC23Nk6JOnAyVP325Z2HqC/Vvjo8fqjpLYi1mS3+wrmbTWwHxrd2KzIW4rc
 J9mfCxAgsH83hdGTX84pAuM3XJ/hFurBPxP32pMMCGMFlbfMsZaTolGSL2CRBLSjfSR5ed/5UwN
 /rpnSmrJesX/ViLOBYDAWxBr1bPkynquly6r3qHUfZ0fXqcQc2lNfqs/KYiZ7GxjBJ1IJyUWGn4
 ge1ViVy6E/yYAlui7vI6+E5CB0ovTgQtu9ulcC84LwJIbYIRPGuE+GGWdCCkX//VZOszwHc+lFs
 c0KoncGuJd2bJP6dqmavPBH7BMnITBU5d30noh5zoaaF0UgISry9cEdo6+8+7r9rwO/A5TwkeOI
 Wk7cA2U+fCMNmwFCA6nL+cV/RoyQR0Ntw4skZau2csBdCuBCPWkZ3icWk8644H976g3Y
X-Received: by 2002:a05:6a00:a117:b0:8bf:cc92:55c0 with SMTP id
 d2e1a72fcca58-8c87ca5202dmr30634978b3a.37.1796075530794; 
 Mon, 30 Nov 2026 13:52:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	stable@dpdk.org
Subject: [PATCH v2 07/38] net/dpaa2: remove debug abort in flow destroy
Date: Mon, 30 Nov 2026 13:49:13 -0800
Message-ID: <20261130215203.886245-8-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

