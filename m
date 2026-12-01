Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D16F606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 23:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SopXglyc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 46963402ED;
	Wed,  2 Dec 2026 00:26:00 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 23C54402B5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 00:25:58 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso1847564a91.3
 for <dev@dpdk.org>; Tue, 01 Dec 2026 15:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796167556;
 x=1796772356; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O5GUDnMJW72b6/PwKNho9EU0JJ9xUzibkpgvvOJzwUQ=;
 b=SopXglyc223mhGdQzc99IXUa2JcEDCReq0dT40rFPtwssv3la+HQ1fDFQ5iy/hTZGG
 dG6c77UJUitoHm9U96ycpmkSTOVYQ35JnK2THVzKyNsf+FRepuoumNki+xnSJ0pdNLxl
 hZ8Dj34BPIkDNVenfLXaHvEQv00CseAxmeMBtn4H/p5SvY8xvbB5DKV//kLwRqPblhRh
 k91p1wY84Ljw1ZsIstd3yLpBu+XyOpe0Rd4AbHmJdFKeeZJMRaBpbNxPAW4s6gq/toyX
 c63G9ldJFOoq8KDbCvLXq/h7roHLgauhnMvTxt+puF8b7g9ZR5fcjZR6SzsmYYkR2U/i
 GxAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167556; x=1796772356;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O5GUDnMJW72b6/PwKNho9EU0JJ9xUzibkpgvvOJzwUQ=;
 b=q2iC3SKd6VF/egKkl9uvbauIEYjm6BVOOwPIfHOTNYUkbgPD6aYMQ94zw+nl23vzH9
 /EUw/oIPUv2mRR2I0WJgI5bMyRhp1Yayu6ktewJW0O8yyT/dvHuD9P58lUv9YZMLKu8N
 j72YcSrjmk4B4QD6LByhxSBi9l9z928L4MNI9kxfF4hoN1GWVdYPTc4yMEBXiKIN/0xd
 3AVWhhFgXiEjJErz+UH1ipP5qvlEP4SFyHbWkfcKK8m8On2x3c44AhLjVe2SGgsb58Pf
 8fKC1V9vl3B498NbvSYoKJ56QUIxfIof8Yz+kFsj9z1EmxonTEy+wlJMX3AGHqdiLEAf
 lSNQ==
X-Gm-Message-State: APuU4Z9q3zCtspPWmMj/NoOy4wakiZppQ5B80be/QX3QxfQ4CDMh241Z
 8XyqsiLDIiQwuNzAfjk0A50dzb0lfNOvVZ+INSpja2uKFspuwvWyD9gsjOQ6RTOZeXxfLpTsiIy
 QJqFhWFk=
X-Gm-Gg: AZFdTZd/abU+9963Y6+PwcyWfkL52jhRohCPN+y5oXixlqxkgefG25zX77+abrC4/A8
 09qkqvzZs93GgesfpJP/c0G0LPGhSZDuVyfZsgtc6UfAurwRZPdKqoebxF09JYS5AloCSRiPt+O
 XzvdUVP5uNzjePDMjo9l8C7RHCgzliNh3eXScXWdvRpEHgHP/E+f7guJDXNq9zNLkfjqwJg8p62
 hpxLnhyYU/BLk/hV2tENbeVFRyOM97VUu/KPpGbgJ1VK2wjomYrP7/+iV7twVs4GKWw6TBLECbI
 fE3oKiu0l7UW7b60GjHDH9B/PJj8mVjwRMzvjTKy1oWIk3jMIjDkRbcEY1JBpYFo9JJnpewIThy
 XEJOkxpYXKBCLNPeYJNy1Cm4+MlUVtZPWE3Sd8Voo9RAJ9m3udGR9XeVRtHAf54ZkL4p121N40H
 ly1E5UWkg+IhPSa82BGt/PqVRWXC/frKLEjG3wVlfn/aQx75JyFZ5tv/Kiap8Im8ZYqJCD8nfru
 pFhjAkhd6sJ4o0UcXbwJo0tAzRSVhbnNTi0pJyxq7eGfpQ1p3AgJBb/2Ixr5fOj54tgV1IRls4r
 KM8I8vIes+EgAtx2wRaVbrKvcJi1C0yeoKMD0+z/pt3iQDAXHGJgSceZbQxX3Z4duMKD4Q==
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id
 98e67ed59e1d1-3b41c96764dmr40273667a91.49.1796167556605; 
 Tue, 01 Dec 2026 15:25:56 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm301263a91.15.2026.12.01.15.25.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:25:56 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vamsi Attunuru <vattunuru@marvell.com>
Subject: [PATCH 2/3] net/octeon_ep: remove unnecessary null check
Date: Tue,  1 Dec 2026 15:25:52 -0800
Message-ID: <20261201232553.2143504-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232553.2143504-1-stephen@networkplumber.org>
References: <20261201232553.2143504-1-stephen@networkplumber.org>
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

No need for null check before calling rte_free.
Found by devtools/cocci/nullfree.cocci

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/octeon_ep/cn20k_ep_mbox.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/octeon_ep/cn20k_ep_mbox.c b/drivers/net/octeon_ep/cn20k_ep_mbox.c
index 8140ea07c7..3467dcae1e 100644
--- a/drivers/net/octeon_ep/cn20k_ep_mbox.c
+++ b/drivers/net/octeon_ep/cn20k_ep_mbox.c
@@ -415,8 +415,7 @@ otx_ep_cn20k_setup_mbox(struct otx_ep_device *otx_ep)
 	return 0;
 
 free_mbox:
-	if (mbox_info->bbuf_base)
-		rte_free(mbox_info->bbuf_base);
+	rte_free(mbox_info->bbuf_base);
 	rte_free(mbox_info);
 	otx_ep->mbox_info = NULL;
 	return ret;
@@ -430,8 +429,7 @@ otx_ep_cn20k_delete_mbox(struct otx_ep_device *otx_ep)
 	if (!mbox_info)
 		return;
 
-	if (mbox_info->bbuf_base)
-		rte_free(mbox_info->bbuf_base);
+	rte_free(mbox_info->bbuf_base);
 
 	rte_free(mbox_info);
 	otx_ep->mbox_info = NULL;
-- 
2.53.0

