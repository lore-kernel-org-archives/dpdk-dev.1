Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC31F606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 14:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lprDRLKO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E08FA40A79;
	Fri,  4 Dec 2026 15:47:49 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id D212A402A7
 for <dev@dpdk.org>; Thu,  3 Dec 2026 09:12:54 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b0e0e65adbso6272458a91.3
 for <dev@dpdk.org>; Thu, 03 Dec 2026 00:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796285573; x=1796890373; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aeT5OmfkuT8q0HJ0ijtJQcjgF5MTiCx0RrWlZDMgMOA=;
 b=lprDRLKOxFqMNRDQufMdwgsmXIHxM8ekr5z2+VrxdZZ1XkJqqDdkTdFDoIYj5drhX7
 qSc2WP2lNkiYl27o+chCrD63bkrrL7usuNy/zN5xawcRI+kVgX5KxRaRXfNU2KmMQYLr
 +zeb72m6/MAYTiZLJjAqtoR0okhgSVe6bzt6jX2qiJ+ywJm4bYnZzzcWVwa77qVH7/AT
 gzVORnAb3zHw5W0ReKelXN72mN0oVt4mW6rdwUOEPdV8/KXvRy4ZKD606kXb2SsjSnG5
 n4UOIixsnRuWPPkzHN+n1qF13kL899giElyya7Iss3EvjJSf4Q/u6H/APZ72W14nVKJz
 jRbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796285573; x=1796890373;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aeT5OmfkuT8q0HJ0ijtJQcjgF5MTiCx0RrWlZDMgMOA=;
 b=BzWJZkk7Myl1sjAP/zaQg6Dm7u1WJulDXsqmTNLy14pUuF7NxMl+UcX4iRK+MY/sfu
 SxucFUyIh4B0c9QW3MRZ32cSOTTBP/LfmPW9vzLST64naSMSl4duJsjhGaik1r4HcSgW
 tofgUc6Qgb2o2wLK+pEbHCYxZJ0VrvygsEVYppB0w/PbrkkScPZiHHkejnseoixPQREv
 dN3T2uHIgaA9f16OmYYa7UcOVvCHBvaJPbNhTnpKB0AitbI+syJ33T1yxeQ7bC5kcG/M
 eH60Cc9iWsHuLtEGgp0dFm7IHQZJ7EuO6NI5HUiHQews7o2Ka1uKvAwfli13/OiXpHHK
 YMhQ==
X-Gm-Message-State: APuU4Z8atHKH0tQq5MWCho5aBb0CEVB0XNmHXl7FM0C6ke83nrIGOSFQ
 m6xamkcuyrWRMGidSGQyzSl842YCfAAbMs6ttE++f/hbFBwpFgzH19ld
X-Gm-Gg: AZFdTZef5o6ctcV4vs4mR51zcowhrmvuAHxwEhx/IhuFfpzo8etv/Hg04K065soS/bD
 bjDFCMJd7qDUz9RWS+HDCdPhnkWsAaCRSLO4i9IAWyPtdGU+9kftc4EL0qkbKFC1+IANVExaHRc
 QSUFxjeCbFGUqob9GcD+rYy3QaS2vemCsVVZIUp8YCTO5uSGVVdyIdwiUA8Dvs7GEahg9sg8u9R
 TYyEZx9DMiIQLAuutfK5yXDbeosRSAlxThvLhGOCgichPfeKC/8D62Ein2EAep9swBTRgeOWE8m
 7K2X++rB50ikDVFlzXwO2nIPvzn4hyaFhtskvuH1EXNICh5/uSYOBcGGV75FKi3f2/htQ75Mgie
 UfvUfyFQsDnF/zgqqpXA2enSld9XCVBL4sEVHka2NNv4iMfURq7XrmzMtn9QfmKBNVSlEoB9YG/
 R8VC92b4E1BrJn1z97rP5WXda8Dmj/jxIKyyoRrgd3+hym0DLaUu8go2tvsEkM5b+i0agnUB1jH
 gMlQM9iO2w2aFf3nT78D9XCb3+mrAZHooipnMmfrfTvPZvFz9owB8D/P1ZcbeAMBk13kNGXSdmq
 pSUyI766ILlhZji7QwH+8l3gGSOftY9kVRhjb5w90skIRU3/DzBKqEbGlAgPAfvVhzxVHLI=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id
 98e67ed59e1d1-3b41c92a389mr38810979a91.40.1796285572960; 
 Thu, 03 Dec 2026 00:12:52 -0800 (PST)
Received: from ws ([103.197.28.179]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c79a37b1sm3182448a91.16.2026.12.03.00.12.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 00:12:52 -0800 (PST)
From: Xiao Liang <shaw.leon@gmail.com>
To: Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>
Cc: dev@dpdk.org, stable@dpdk.org, Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH] net/virtio-user: fix interrupt handle cleanup
Date: Thu,  3 Dec 2026 16:12:21 +0800
Message-ID: <20261203081223.1350-1-shaw.leon@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 15:47:46 +0100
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

Clear event FDs before freeing the interrupt handle to avoid false leak
warnings since 67813957d876 ("interrupts: warn on leaked event FDs").

Use the same cleanup on dev init failure, so the allocated handle is
released.

Fixes: 3d4fb6fd2505 ("net/virtio-user: support Rx interrupt")
Cc: stable@dpdk.org
Signed-off-by: Xiao Liang <shaw.leon@gmail.com>
---
 .../net/virtio/virtio_user/virtio_user_dev.c  | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio/virtio_user/virtio_user_dev.c b/drivers/net/virtio/virtio_user/virtio_user_dev.c
index c38ac059df..bf2e6e9d76 100644
--- a/drivers/net/virtio/virtio_user/virtio_user_dev.c
+++ b/drivers/net/virtio/virtio_user/virtio_user_dev.c
@@ -582,6 +582,27 @@ virtio_user_fill_intr_handle(struct virtio_user_dev *dev)
 	return 0;
 }
 
+static void
+virtio_user_free_intr_handle(struct rte_eth_dev *eth_dev)
+{
+	struct rte_intr_handle *intr_handle = eth_dev->intr_handle;
+	int i, nb_intr;
+
+	if (intr_handle == NULL)
+		return;
+
+	/* fd is not owned by the driver, only clear reference here. */
+	rte_intr_fd_set(intr_handle, -1);
+
+	/* Clear event FD references before freeing the interrupt handle. */
+	nb_intr = rte_intr_nb_intr_get(intr_handle);
+	for (i = 0; i < nb_intr; i++)
+		rte_intr_efds_index_set(intr_handle, i, -1);
+
+	rte_intr_instance_free(intr_handle);
+	eth_dev->intr_handle = NULL;
+}
+
 static void
 virtio_user_mem_event_cb(enum rte_mem_event type __rte_unused,
 			 const void *addr,
@@ -893,6 +914,7 @@ virtio_user_dev_init(struct virtio_user_dev *dev, char *path, uint16_t queues,
 	return 0;
 
 notify_uninit:
+	virtio_user_free_intr_handle(&rte_eth_devices[dev->hw.port_id]);
 	virtio_user_dev_uninit_notify(dev);
 free_vrings:
 	virtio_user_free_vrings(dev);
@@ -907,10 +929,7 @@ virtio_user_dev_uninit(struct virtio_user_dev *dev)
 {
 	struct rte_eth_dev *eth_dev = &rte_eth_devices[dev->hw.port_id];
 
-	/* fd is not owned by the driver, only clear reference here. */
-	rte_intr_fd_set(eth_dev->intr_handle, -1);
-	rte_intr_instance_free(eth_dev->intr_handle);
-	eth_dev->intr_handle = NULL;
+	virtio_user_free_intr_handle(eth_dev);
 
 	virtio_user_stop_device(dev);
 
-- 
2.25.1

