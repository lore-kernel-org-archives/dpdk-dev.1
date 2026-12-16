Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492AB606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 12:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnlPduhs
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9C4BC40240;
	Wed, 16 Dec 2026 13:24:46 +0100 (CET)
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com
 [IPv6:2607:f8b0:4864:20::132e])
 by mails.dpdk.org (Postfix) with ESMTPS id 8803640221
 for <dev@dpdk.org>; Wed, 16 Dec 2026 12:41:24 +0100 (CET)
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38a2a394335so2645115eec.1
 for <dev@dpdk.org>; Wed, 16 Dec 2026 03:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797421283; x=1798026083; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ijjzpXd6+Ek5761CSr3cSk2KcyFmP/X2dBHwmfQ/hYE=;
 b=rnlPduhslkMKS77cvoH5Yve56SdRMxTDiY5PtPSibaMqWXbuAfkYOdCUV3y5436lxm
 53+vIfxsrLm0IAYLzh5xo7PLACoOKwQONZIn7mmkeFfaceCHcKiVY+dXBAlTagq/JCa+
 AHrP60rWOsad3J1rSNlTL1V7Su1z31naBOQf4XINenfxX9UpR73wXywKegK534PRxZuW
 ZQfPRh09gm0u2mPzGthMexCD9D3nlCwA/nvc3bQDiKuWV3q4kdhP7h5U4frZ6U5q6JJs
 EkZ+N2aRLXtP5C3jK97glQJsZ26fT2AFl29lPB24JVeBR8VyfgRXRD1E9FmsFo+9bq7o
 ZMtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421283; x=1798026083;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ijjzpXd6+Ek5761CSr3cSk2KcyFmP/X2dBHwmfQ/hYE=;
 b=DFBagF+lgNOdiLROAore0EHd3yrmETandNOjFnjg1qpTXOl9e37z4LKoDDqeDtReJe
 zsJdTeNquTU3T41dAO0TXrpnPv+8ZqRJlMMlnptKbsEtwIGKEhgYO23aUjW3gyWR+rac
 OdH+ya/0eGL3wlUBOqG6cp12slAcEkX6M5SxIF2O5pQ2M0TUnZZquJlVoNpoJvivjU5q
 mLLE600jC0JNM0zpQzQENhPObUuwRdyEvMQsopt7PyVMTswpQcuFytu8g+EwEZeOM7lb
 dA1g0y9G21jk8nu3DhDIzGVz20oCpcOfCL7NI5ViRUzxcVyLWSs5cHiUC6eVUs+UeCtm
 Pjig==
X-Gm-Message-State: AB4q+uH+stP+23YCcPrnnkOtytJjSdObOPUtgUc28FNPzTWy5QQqBvyY
 afL4N3p8s9t2hsWElAv/PjYIZUTRArMAMEU/5ewxkFr6w18xeQr9YgwMEfA2Rg==
X-Gm-Gg: AZFdTZdKba4OjJP5fai/AFJEoU3HZH+azHXdE1h2FAFyy8uDMFekx7wr4GLhtFU7/Ph
 u2TFul9BN7SDDKA/pILIneAwXz4GnNZOgO6L2dY/Cb8OioBgVmTuLoQbHHQRpTJAZ1v3yOaY5LY
 VGYi/47Y5ESj3lBSXyO/6oh9OkVlKOKb2Q8uAsBdd9UwEAr4QpEaXzwlMdlC6B0BfbWl3tlXTL5
 WJBSsJMbF9TyZUrfsmUQQk+YUlXr7JcNDnJ3pddOnYobJTErkcNg0j2ETumi6fhpfg78a4YOU3w
 m9Zs0S3xPJFaL8MorUtNJQ0RKM8wSi5w2kUHq8annjXDL88mE+DclWOypuoymxGUfNIBDD2h8KN
 bN8+XIU9atSEfgC0vhJzPTsJq7Pjb7FssRyrK//66aa3nB90qSahHqqVay7fJS9QvkeBawxGZQB
 0AdfOKjYYMWymDMAG2HbgD3ZRuWWrrV0O0k0sKhf0B5ggKvdExiMbK2Q79RDJRh8LxZZxhmzfff
 v22c+DWTg9laV0rm8WA76A1kbYrmvTuBH6/LCv313dCdtaPAmgzgWZQLXW3wlLByouD9blr+BZ5
 FL/OL5zEX8QGPQLH8YITKfnhE968nnauoduL7ZYGKxCdlBw1OwN3uqJSPzizKXiehI7DIkixNRH
 4ogflv5kU/1ER9YFm/CMlzsft6LA=
X-Received: by 2002:a05:7301:10cb:b0:38a:5399:166e with SMTP id
 5a478bee46e88-38a577bc6c6mr2315995eec.24.1797421277946; 
 Wed, 16 Dec 2026 03:41:17 -0800 (PST)
Received: from amiya73TMT9m.aristanetworks.com ([49.207.232.16])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm990803eec.2.2026.12.16.03.41.15
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 03:41:17 -0800 (PST)
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
To: dev@dpdk.org
Cc: longli@microsoft.com, weh@microsoft.com, stable@dpdk.org,
 Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Subject: [PATCH v2] net/mana: fix port teardown in PCI remove
Date: Wed, 16 Dec 2026 17:11:09 +0530
Message-ID: <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214062156.33452-1-amiyaranjan.mohakud@gmail.com>
References: <20261214062156.33452-1-amiyaranjan.mohakud@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 13:24:46 +0100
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
the pattern used by other multi-port drivers such as bnxt. Remove
the rte_eth_dev_pci_generic_remove() call since the ports are now
properly cleaned up.

Fixes: 517ed6e2d590 ("net/mana: add basic driver with build environment")
Cc: stable@dpdk.org

Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
---
 drivers/net/mana/mana.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mana/mana.c b/drivers/net/mana/mana.c
index f624cde6b9..6ccb2f9d21 100644
--- a/drivers/net/mana/mana.c
+++ b/drivers/net/mana/mana.c
@@ -2562,6 +2562,25 @@ mana_dev_uninit(struct rte_eth_dev *dev)
 static int
 mana_pci_remove(struct rte_pci_device *pci_dev)
 {
+	uint16_t port_id;
+	int ret;
+
+	RTE_ETH_FOREACH_DEV_OF(port_id, &pci_dev->device) {
+		struct rte_eth_dev *eth_dev = &rte_eth_devices[port_id];
+
+		if (eth_dev->data->dev_started) {
+			ret = rte_eth_dev_stop(port_id);
+			if (ret)
+				DRV_LOG(ERR, "rte_eth_dev_stop failed port %u: %d",
+					port_id, ret);
+		}
+		ret = mana_dev_uninit(eth_dev);
+		if (ret)
+			DRV_LOG(ERR, "dev_uninit failed port %u: %d",
+				port_id, ret);
+		rte_eth_dev_release_port(eth_dev);
+	}
+
 	rte_spinlock_lock(&mana_shared_data_lock);
 	if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
 		RTE_VERIFY(mana_local_data.primary_cnt > 0);
@@ -2593,7 +2612,7 @@ mana_pci_remove(struct rte_pci_device *pci_dev)
 	}
 	rte_spinlock_unlock(&mana_shared_data_lock);
 
-	return rte_eth_dev_pci_generic_remove(pci_dev, mana_dev_uninit);
+	return 0;
 }
 
 static const struct rte_pci_id mana_pci_id_map[] = {
-- 
2.50.1 (Apple Git-155)

