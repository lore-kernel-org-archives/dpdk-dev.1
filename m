Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0041606A69C
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jJqfyO0G
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4D2CF40685;
	Wed,  2 Dec 2026 19:08:30 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 5CEE14065A
 for <dev@dpdk.org>; Wed,  2 Dec 2026 19:08:27 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso7975926a12.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 10:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796234906;
 x=1796839706; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V5HHWMVdHAcICQmRsROpH4FenMv0yY1vrDUBK1f1+Kc=;
 b=jJqfyO0G5QDeb0gd7WtkrQR46wR2YMMWNMIE37nlkgi5xs82Werv/N3kLB+Jy+9GDN
 74VVFfLGF2S5yuA771tVw+gYBqoS2HePslR838h+apLyt4Dk6+o2pY/7cfT8YpQ4oUIy
 4el4v0ahcT16o95wE52alOngmscn9dx75s/eqDROOLV2FSIAcIAxsZfs4WN0oqCJITer
 rNE9f8NC22fSG6dSNk08g9AZFipVX+S5fZWDqPzalx+LPSovt1f9JAut90QIpz7uMB8/
 3m/tJra6r1hn0qO6xCBhbk80jf1IGVdgBby1XeijoMJbtoyjARFY5kTzx9P5b7PjEKsJ
 FKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796234906; x=1796839706;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V5HHWMVdHAcICQmRsROpH4FenMv0yY1vrDUBK1f1+Kc=;
 b=mWUgHCB6hhn4tiDUWfVPZKqVPgkB0YnnhPL95gnKLvnbtiiQAscsr7b/Zde4E0OfLD
 X4Zne1X4S7v8TWwo7Tu8sdn6iqovw/OWbxycjRRpck1P94SA0GzBWZ6BUJTCGiFUUDFS
 eJ+tDvw2n2eYL+3NeoQWyn9wkm0sas/swC3ByCwBshkRCegDrg4mdcP8/5JUZu+RCK+K
 CsJ6viqjRfGPXDWtFsKYlWValnK21zAEeijVjsHhADWM9pQulwvXHdUyp5AevILo8ip+
 l3iW3LxDHhK1/5FvjtwwKbbmHA18es635zynFQ6RguN40HYZ1vXJzYrUbq5vo+9Af7Am
 g+2w==
X-Gm-Message-State: APuU4Z8BIsGP0/BvJ+xnp3i7A1RNbAXNS6u7yCHYQxhkMqHQYQ3yFauu
 832zIIuyHwJEDHG4th/3mN2mHBBllA588p6W/MALjuRuRLmCo8wfWJgxymqW3Kggu1R53P2PXvl
 9gjggCGw=
X-Gm-Gg: AZFdTZfyotyikCQhbUkxSwv4dA3XU1oyc3QG+daASXS+aEMfvb4r0eezZfDUwV0fD3C
 eTeXSKHD8BK3kT/l23xb426Wzhp+FDaiaeY9BxwJuatdwks5bCbW80hFHN4dd+FSwZsIQMELY0b
 6qvIoQBwBZzf1YsazksM4fuRhfQRMNrUVT/q1470DCL8fsjb2iQFsASp+xGmUl1ee0hdTVmzClN
 mqtbSk4u4C2DqQkweLrIjhRLSD2VzTKX3x8TqWg54bXWSB/XbkYMJhGKglxwVomPwovr4hs6RyV
 AoHkSyP17zCW/toBy7Rikzh89lbcEW3ott9zV/ttzA+L7U2hvjAFuQjrz1rxCuZaMf1VOzb91RD
 c4kXbawxKvWkUJ7WqyKwHuI2R07dIdYaiqWbTGNyjef9bsvLbzfxzNhfIRNbsgOVT/KQ5/5qKgI
 qBUhyvWdpTNJEC1rX8WRQ/mW6a+kxd6YTEmA8rEg4kBj4dt72sESpW53BdI7PETjo5y2oxN593O
 5toXPvTwG0cQUtlOkgxvmb5Xe/YrQeRrMNz6mnKocbsG/YjpmwaoAPoOLzHKzpbetLUA+LqrQbr
 NUS4rTdMYxQC4a+ev5ucGLparponFS6CZJSsK1qsdZNKjuugGlpDCA5OmSmmrpK1zJ00
X-Received: by 2002:a17:90b:4d10:b0:3ac:9669:846b with SMTP id
 98e67ed59e1d1-3b41c852826mr41209723a91.9.1796234905732; 
 Wed, 02 Dec 2026 10:08:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm214204a91.11.2026.12.02.10.08.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:08:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v4 4/8] pdump: release BPF filter on error
Date: Wed,  2 Dec 2026 10:07:37 -0800
Message-ID: <20261202180820.4107462-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180820.4107462-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261202180820.4107462-1-stephen@networkplumber.org>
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

The BPF filter loaded for a request was leaked if the request
failed. A successful enable keeps it, the callbacks reference it.

Fixes: 278f945402c5 ("pdump: add new library for packet capture")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/pdump/rte_pdump.c | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/lib/pdump/rte_pdump.c b/lib/pdump/rte_pdump.c
index eb4bd11acc..6b1de5c3ad 100644
--- a/lib/pdump/rte_pdump.c
+++ b/lib/pdump/rte_pdump.c
@@ -486,7 +486,8 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 		PDUMP_LOG_LINE(ERR,
 			  "failed to get port id for device id=%s",
 			  p->device);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto free_filter;
 	}
 
 	ret = rte_eth_dev_info_get(port, &dev_info);
@@ -494,7 +495,7 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 		PDUMP_LOG_LINE(ERR,
 			"Error during getting device (port %u) info: %s",
 			port, strerror(-ret));
-		return ret;
+		goto free_filter;
 	}
 
 	if (queue == RTE_PDUMP_ALL_QUEUES) {
@@ -503,25 +504,29 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 		if (nb_rx_q == 0 && flags & RTE_PDUMP_FLAG_RX) {
 			PDUMP_LOG_LINE(ERR,
 				"number of rx queues cannot be 0");
-			return -EINVAL;
+			ret = -EINVAL;
+			goto free_filter;
 		}
 		if (nb_tx_q == 0 && flags & RTE_PDUMP_FLAG_TX) {
 			PDUMP_LOG_LINE(ERR,
 				"number of tx queues cannot be 0");
-			return -EINVAL;
+			ret = -EINVAL;
+			goto free_filter;
 		}
 		if ((nb_tx_q == 0 || nb_rx_q == 0) &&
 			flags == RTE_PDUMP_FLAG_RXTX) {
 			PDUMP_LOG_LINE(ERR,
 				"both tx&rx queues must be non zero");
-			return -EINVAL;
+			ret = -EINVAL;
+			goto free_filter;
 		}
 	} else {
 		if (((flags & RTE_PDUMP_FLAG_RX) && queue >= dev_info.nb_rx_queues) ||
 		    ((flags & RTE_PDUMP_FLAG_TX) && queue >= dev_info.nb_tx_queues)) {
 			PDUMP_LOG_LINE(ERR,
 				"invalid queue %u for port %u", queue, port);
-			return -EINVAL;
+			ret = -EINVAL;
+			goto free_filter;
 		}
 		nb_rx_q = nb_tx_q = queue + 1;
 	}
@@ -531,13 +536,13 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 	if (flags & RTE_PDUMP_FLAG_RX) {
 		ret = pdump_check_queues(port, queue, nb_rx_q, true, operation);
 		if (ret < 0)
-			return ret;
+			goto free_filter;
 		nb_queues += ret;
 	}
 	if (flags & RTE_PDUMP_FLAG_TX) {
 		ret = pdump_check_queues(port, queue, nb_tx_q, false, operation);
 		if (ret < 0)
-			return ret;
+			goto free_filter;
 		nb_queues += ret;
 	}
 
@@ -549,7 +554,8 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 	if (nb_queues == 0 && operation == ENABLE) {
 		PDUMP_LOG_LINE(ERR, "no queue available to capture on port=%u",
 			port);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto free_filter;
 	}
 
 	/* register RX callback */
@@ -589,6 +595,10 @@ set_pdump_rxtx_cbs(const struct pdump_request *p)
 						    DISABLE, p->snaplen);
 	}
 
+free_filter:
+	if (filter != NULL)
+		rte_bpf_destroy(filter);
+
 	return ret;
 }
 
-- 
2.53.0

