Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE5D606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUPqrydF
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9BE5D402A4;
	Wed, 16 Dec 2026 19:22:20 +0100 (CET)
Received: from mail-dl1-x122c.google.com (mail-dl1-x122c.google.com
 [IPv6:2607:f8b0:4864:20::122c])
 by mails.dpdk.org (Postfix) with ESMTPS id 38C2C40240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 19:22:18 +0100 (CET)
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so4200593c88.0
 for <dev@dpdk.org>; Wed, 16 Dec 2026 10:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797445337; x=1798050137; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KGFii0jjMq36OYEvtVEEyUlLLVIkDM60cH4tHgshN1Q=;
 b=PUPqrydFxRUi7hCEdqcXS+aU4bZ17sdMXY7di4C3qHQL4UnOk/qFGDxilZfWrIm3Pj
 7jAhp+n2Fj4BiQHSllyax2iDpDUqSJcOF5qgH/eotDvUEA+wUngw9IUl+MVWPwsxvZlz
 PnXLCaCKh9Zd2ZD0ICyTpPQOP/PXS37i5owrt+lINMggmb9l9ox1ko/ZburWKRCfZqu/
 MqvA7hedoUCnFiyocn0iaSYdW/NDvFrS4zTqsWNveTXSFra0x7qPN70ah7x5cft9bR0Q
 /MLuL+oPihADQlAQVa8iczwSPlYTxUCbxdUWKQwHoGqx0c4oUAI3idpO1j/WW/0ovFwJ
 F8ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445337; x=1798050137;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KGFii0jjMq36OYEvtVEEyUlLLVIkDM60cH4tHgshN1Q=;
 b=nCfdrYL9t9YjP3xuzY9z+2HZwM5hQYysNsn5XUxKO3IdqEnJTpSsL8LQMX65v5akxV
 UCZbkO3EjE2Lq0HEo6doF553QFo6Jx4m23vWkBynEAEH5DwADFDZI2j8Cw3CkVMPrhT2
 vDvRXlGzJco5OzURpYgNtK4Pq54FDSZku4GovM7WnP7qsYnTW1q/6hpTmqv5qIp8xXao
 AICXqOqe9geKS/0cI28J4tn3t/a3FcIjr62Nw/DgJXEGYrHHot0LsztOK1JbVM1/n/cQ
 zQXc3pXhz/eaFI6RzZfKLpYUPbigBEi9d4cMSeNSRKZNgTVnRKBpTIrxf8WMkBDN/znG
 IroQ==
X-Gm-Message-State: AB4q+uFu3cUlXjfIDNukO2kdYzkNf9Ki7rdza0Md5QU3BosEJjTTqoS4
 4DhcI1sL4n2Q99DYZPg3/ygYLGeQy1UbPraasF1Si3pQ1V2ABgH74iyfbbp7bf5U
X-Gm-Gg: AZFdTZfLmXE12lHDh1CKACb2O6I4vEfnv7fqak0WNK+7MidAgZTMJsQ31Dx1bXHmDa4
 R0jqBl0jq09KjBElJw/xykG+8HhekHjnrVyt4dNe6r69bb6inPyhyy8Qy/CTOK0M9gzaCtxf+c6
 9KUhq4pBJh5XurvWA0z97dqfuOCrKPV0k3XLUEVdq6TopiKrh75y8Llvz2p48S2GVRMysz/9Y79
 Hdvdf0YlOWZkDkYtSSOS8mrvfsuQ0bwz+BxHH0XwgPGMQ0aNWcF7B2/yyAJG0YwQtgy/j7NIKVF
 rZOSBv5SHk+7Y9xmwL2WLrEIvOIKZSz7cifdLlmNTQ6a0cmOi5rG3th0gPMZ0+MLqDvlVyrKqbv
 jhbw/FKkbBbU0RnKtvWk8aC1C7vVDOC+6zNy7deiS3gMQ3bewJjgdShUygk7gkIGu5JA6FJlLv6
 Sl141LA996f948IQ916UbIs5EovrE9PeDSVGI4ZOqW4nTmVHg5iLEFY0Y9nTl7uhmP2nAA80qYs
 MtLKiTDH/7C+7oEYbUbI1tOOPEiTGpLAlFWa127Zg1n9mPtozm1gxWjY29znJCOQnLQtgImJNEL
 eUgmbigJ9OWfVELCYyKh4OkFnJZVWRGzsiIh4hr++Nkb3rcgfSdZJTBYDmOSNXBX3OcX0Yp4BLg
 VwoaL5bcZHD6JQHS29Zq8Fe904rM=
X-Received: by 2002:a05:701a:694d:10b0:1b7:7bb5:2d6 with SMTP id
 a92af1059eb24-1b8e7069e48mr2962097c88.3.1797445336626; 
 Wed, 16 Dec 2026 10:22:16 -0800 (PST)
Received: from amiya73TMT9m.aristanetworks.com ([49.207.232.16])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841be541sm12124668c88.10.2026.12.16.10.22.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 10:22:16 -0800 (PST)
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
To: dev@dpdk.org
Cc: longli@microsoft.com, weh@microsoft.com, stable@dpdk.org,
 Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Subject: [PATCH v3] net/mana: fix port teardown in PCI remove
Date: Wed, 16 Dec 2026 23:52:08 +0530
Message-ID: <20261216182208.96761-1-amiyaranjan.mohakud@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
References: <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mana_pci_probe_mac() registers each port as "<pci_name>_port<N>",
but mana_pci_remove() calls rte_eth_dev_pci_generic_remove() which
looks up rte_eth_dev_allocated(pci_dev->device.name). That bare PCI
name never matches a mana port name, so generic_remove returns 0
without calling mana_dev_uninit() or releasing any port.

As a result mana_pci_remove() frees the shared memzone and sets
mana_shared_data to NULL while every mana port is still alive with
its queues, MRs, interrupt handler and ib_ctx in place. When
hn_remove_delayed() fires later via EAL alarm and calls
rte_eth_dev_stop() -> mana_dev_stop() -> mana_mp_req_on_rxtx(),
the NULL mana_shared_data pointer is dereferenced, causing a crash.

Fix by iterating all ports of the PCI device with
RTE_ETH_FOREACH_DEV_OF() and explicitly stopping, uninitializing,
and releasing each one before the shared data teardown, following
the pattern used by other multi-port drivers such as bnxt. In the
primary process, stop and uninitialize each port to release queues,
MRs, interrupt handlers and IB resources. In the secondary process,
only unmap the doorbell page and free the per-process private data,
since all other resources belong to the primary. Remove the
rte_eth_dev_pci_generic_remove() call since the ports are now
properly cleaned up.

Fixes: 517ed6e2d590 ("net/mana: add basic driver with build environment")
Cc: stable@dpdk.org

Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
---
 drivers/net/mana/mana.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mana/mana.c b/drivers/net/mana/mana.c
index f624cde6b9..ad081771ab 100644
--- a/drivers/net/mana/mana.c
+++ b/drivers/net/mana/mana.c
@@ -2556,12 +2556,47 @@ mana_dev_uninit(struct rte_eth_dev *dev)
 	return ret;
 }
 
+static void
+mana_dev_secondary_uninit(struct rte_eth_dev *dev)
+{
+	struct mana_process_priv *priv = dev->process_private;
+
+	if (priv == NULL)
+		return;
+
+	if (priv->db_page != NULL)
+		munmap(priv->db_page, rte_mem_page_size());
+	rte_free(priv);
+	dev->process_private = NULL;
+}
+
 /*
  * Callback from PCI to remove this device.
  */
 static int
 mana_pci_remove(struct rte_pci_device *pci_dev)
 {
+	uint16_t port_id;
+	int ret;
+
+	RTE_ETH_FOREACH_DEV_OF(port_id, &pci_dev->device) {
+		struct rte_eth_dev *eth_dev = &rte_eth_devices[port_id];
+
+		if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
+			ret = rte_eth_dev_stop(port_id);
+			if (ret)
+				DRV_LOG(ERR, "port %u stop failed: %d",
+					port_id, ret);
+			ret = mana_dev_uninit(eth_dev);
+			if (ret)
+				DRV_LOG(ERR, "port %u uninit failed: %d",
+					port_id, ret);
+		} else {
+			mana_dev_secondary_uninit(eth_dev);
+		}
+		rte_eth_dev_release_port(eth_dev);
+	}
+
 	rte_spinlock_lock(&mana_shared_data_lock);
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
 		RTE_VERIFY(mana_local_data.primary_cnt > 0);
@@ -2593,7 +2628,7 @@ mana_pci_remove(struct rte_pci_device *pci_dev)
 	}
 	rte_spinlock_unlock(&mana_shared_data_lock);
 
-	return rte_eth_dev_pci_generic_remove(pci_dev, mana_dev_uninit);
+	return 0;
 }
 
 static const struct rte_pci_id mana_pci_id_map[] = {
-- 
2.50.1 (Apple Git-155)

