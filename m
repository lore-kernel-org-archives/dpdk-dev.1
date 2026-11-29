Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CB6606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IaB8aKpm
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7640440E42;
	Sun, 29 Nov 2026 21:50:57 +0100 (CET)
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com
 [209.85.215.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 3916240E32
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:55 +0100 (CET)
Received: by mail-pg1-f178.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so3259712a12.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985454;
 x=1796590254; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cERcLDQ6iljltHr9Hu8q79rMZaQzAbtLvPFivo+DWOU=;
 b=IaB8aKpmqgveVuv7Mfs03J7VLVARhOwVwQTRqOxb25m3+1ZqDTkkSRBvCZtD5TH4AY
 8EdPfU2R/0NTKbMtIw4ZNvMlzwV1g72fbEn95yAQI+b+WlsEUFuCu3/Ik5M+44CGj9zT
 WBGDZw1tdoQomUyVpNZKzPx9BnGOmKMWlEPNXszG023uzKRhK4uq9VPe8jt8V4RXIfV6
 C6J9S+qAcs0MbQP0CItxBCPQhaZL1VH0z5hktZru8CbI9lUQiRYJneU+j/VF2ucvfkzb
 mdnuurWCItw+sdlW4fGDZKcZxTJYvPH6JzaSph2eUC5m+e4kmym2akrp6yL0CJXRLHb1
 1voQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985454; x=1796590254;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cERcLDQ6iljltHr9Hu8q79rMZaQzAbtLvPFivo+DWOU=;
 b=tftGQLuIRd6fmFenhe9lcwpFz+M439BKdEIhHBEo8k8qhRD4hPhziKhifUnnzW6ws5
 lRai3uB14SIz6BSW39jeGiemn8bEIfPuy9pZ3uuGho1d4sYWstOW4pRPTKxzwRkg2lHe
 AgfwRjRRZw17pm7jIAYAdIC5FBP8fQBdczt3Mb2N11rbjlSsfBiAO6NyDdxfiDnyZSGh
 8TKD3uOuaHhkqJ2l4H3KhLPDjpb7S9JFHE8FzykZcQpueYGpC4I/TZ/KIH6KuDJZSE9W
 epEvNuzuBtLEd4URxpKFTSX/7nwzzT30hMImIv7WYXcqbAhxms6JIJRTtlATIDBTOSNX
 j/qA==
X-Gm-Message-State: APuU4Z/Z6Mlq1YcpOQuGUKt4IsKpYAH48c2tYOqm8qhhZ5Kfc6shKsL5
 ZOicTelSoX6c80iBUmbDU5W8HFt604iV7EP08wt2oWCLPxJO4Yn8bCtXGn9pAtYt75ImXruxPl2
 0Qqyj
X-Gm-Gg: AZFdTZfz40Yuszgxl4G8ZhWqKGOVxIqpQDOnrkv22f4V8rLz8E+OCYyE/gm/vOxgdG1
 BjYu52zhnKY1oQfVMpF4Fouc6785BJclT89K8vpRWA6GfdDeALkWtg2KRJXBPecaYhRhRLzR5q1
 x7P8whnmUBsq6GVRjXmVDYkQtjLlYg3iRzEcJLia3oxcahAQ+1dVI1CLEtsv9t2GBLNsQifP5Mq
 uGE9IbGFIdS07SB/BFkY/RhgXAJ8sP6vHOf+CXJgzOaQ9Tzv/AoCBm0vuJHcjBJO6TfcbHv4ffD
 IreMG+C5d+1FnW4lPqtNAPE3CsYRIJ7hFgro5jJ5u6B6PAt+3A7L+whJJ+bIuZVUcPoh+ncExzS
 RZ0hhiflBhpCHE2AITJkQHlz6Jsms2InKY50Bc0Ea9W9n55resMfjiTBVP52QiwWWgBLXmY77Kr
 /ZSp+PigHGAVI8lI0KgldRepMWSBfFVqJrjvVBcObH0nAAql+Ffd80Iyz1PDy/ck5jTDXjq5L4B
 6Fc9H3Gux0/DVdAQie7f5wfAUzMvoYzOETkLsvF+3kDD3DLVb1eJM1z9URA3BvpQ6TLo+OhTvSU
 SxOVJZoAgzTz2OCxzqwhnKQZZYPWPZQVJwEKrhNljnLL9Z0IWJasRWZTyNpiiTnh4K57
X-Received: by 2002:a17:90b:4d86:b0:3ad:4a8b:c6fd with SMTP id
 98e67ed59e1d1-3b41c93b159mr26688954a91.28.1795985453609; 
 Sun, 29 Nov 2026 12:50:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:52 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>
Subject: [PATCH 29/45] bus/dpaa: remove unused FMan and netcfg helpers
Date: Sun, 29 Nov 2026 12:49:14 -0800
Message-ID: <20261129205006.1440292-30-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

fman_if_get_fdoff(), fman_if_discard_rx_errors() and
netcfg_release() have no caller. The netcfg teardown path frees the
configuration directly.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/bus/dpaa/base/fman/fman_hw.c      | 34 -----------------------
 drivers/bus/dpaa/base/fman/netcfg_layer.c | 11 --------
 drivers/bus/dpaa/include/fsl_fman.h       |  2 --
 drivers/bus/dpaa/include/netcfg.h         |  1 -
 4 files changed, 48 deletions(-)

diff --git a/drivers/bus/dpaa/base/fman/fman_hw.c b/drivers/bus/dpaa/base/fman/fman_hw.c
index 3aa502c6e1..42e4f677a4 100644
--- a/drivers/bus/dpaa/base/fman/fman_hw.c
+++ b/drivers/bus/dpaa/base/fman/fman_hw.c
@@ -572,23 +572,6 @@ fman_if_set_fc_quanta(struct fman_if *fm_if, u16 pause_quanta)
 	return 0;
 }
 
-int
-fman_if_get_fdoff(struct fman_if *fm_if)
-{
-	u32 fmbm_rebm;
-	int fdoff;
-
-	struct __fman_if *__if = container_of(fm_if, struct __fman_if, __if);
-
-	assert(fman_ccsr_map_fd != -1);
-
-	fmbm_rebm = in_be32(&((struct rx_bmi_regs *)__if->rx_bmi_map)->fmbm_rebm);
-
-	fdoff = (fmbm_rebm >> FMAN_SP_EXT_BUF_MARG_START_SHIFT) & 0x1ff;
-
-	return fdoff;
-}
-
 void
 fman_if_set_err_fqid(struct fman_if *fm_if, uint32_t err_fqid)
 {
@@ -747,23 +730,6 @@ fman_if_set_dnia(struct fman_if *fm_if, uint32_t nia)
 	out_be32(fmqm_pndn, nia);
 }
 
-void
-fman_if_discard_rx_errors(struct fman_if *fm_if)
-{
-	struct __fman_if *__if = container_of(fm_if, struct __fman_if, __if);
-	unsigned int *fmbm_rfsdm, *fmbm_rfsem;
-
-	fmbm_rfsem = &((struct rx_bmi_regs *)__if->rx_bmi_map)->fmbm_rfsem;
-	out_be32(fmbm_rfsem, 0);
-
-	/* Configure the discard mask to discard the error packets which have
-	 * DMA errors, Frame size error, Header error etc. The mask 0x010EE3F0
-	 * is to configured discard all the errors which come in the FD[STATUS]
-	 */
-	fmbm_rfsdm = &((struct rx_bmi_regs *)__if->rx_bmi_map)->fmbm_rfsdm;
-	out_be32(fmbm_rfsdm, 0x010EE3F0);
-}
-
 void
 fman_if_receive_rx_errors(struct fman_if *fm_if,
 	unsigned int err_eq)
diff --git a/drivers/bus/dpaa/base/fman/netcfg_layer.c b/drivers/bus/dpaa/base/fman/netcfg_layer.c
index 9bc4447dd0..3ac9f103f9 100644
--- a/drivers/bus/dpaa/base/fman/netcfg_layer.c
+++ b/drivers/bus/dpaa/base/fman/netcfg_layer.c
@@ -146,14 +146,3 @@ netcfg_acquire(void)
 
 	return NULL;
 }
-
-void
-netcfg_release(struct netcfg_info *cfg_ptr)
-{
-	rte_free(cfg_ptr);
-	/* Close socket for shared interfaces */
-	if (skfd >= 0) {
-		close(skfd);
-		skfd = -1;
-	}
-}
diff --git a/drivers/bus/dpaa/include/fsl_fman.h b/drivers/bus/dpaa/include/fsl_fman.h
index a4f6eb59fc..86869320ca 100644
--- a/drivers/bus/dpaa/include/fsl_fman.h
+++ b/drivers/bus/dpaa/include/fsl_fman.h
@@ -133,7 +133,6 @@ int fman_if_set_ic_params(struct fman_if *fm_if,
 			  const struct fman_if_ic_params *icp);
 
 /* Get interface fd->offset value */
-int fman_if_get_fdoff(struct fman_if *fm_if);
 
 /* Set interface fd->offset value */
 __rte_internal
@@ -159,7 +158,6 @@ void fman_if_set_maxfrm(struct fman_if *fm_if, uint16_t max_frm);
 void fman_if_set_dnia(struct fman_if *fm_if, uint32_t nia);
 
 /* discard error packets on rx */
-void fman_if_discard_rx_errors(struct fman_if *fm_if);
 
 __rte_internal
 void fman_if_receive_rx_errors(struct fman_if *fm_if,
diff --git a/drivers/bus/dpaa/include/netcfg.h b/drivers/bus/dpaa/include/netcfg.h
index 842ce95d92..c69a9464da 100644
--- a/drivers/bus/dpaa/include/netcfg.h
+++ b/drivers/bus/dpaa/include/netcfg.h
@@ -38,7 +38,6 @@ struct netcfg_info *netcfg_acquire(void);
 /* cfg_ptr: configuration information pointer.
  * Frees the resources allocated by the configuration layer.
  */
-void netcfg_release(struct netcfg_info *cfg_ptr);
 
 #ifdef RTE_LIBRTE_DPAA_DEBUG_DRIVER
 /* cfg_ptr: configuration information pointer.
-- 
2.53.0

