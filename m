Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE36606A326
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 20:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qDrvMwtj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A27AB40EE4;
	Sun,  6 Dec 2026 20:59:49 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id DAE7E40E48
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:47 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso181871b3a.0
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587186;
 x=1797191986; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ftEZFI82LU3hb2lRY4KnqKX6y7MqyKhamO2z+jpydqk=;
 b=qDrvMwtjGVG9RwJQbZisDV8B/8OgpJ9iDnt5UhfhfCMRzz2f2GoDgNf1H1+YyDrO89
 Sjuxg2mxp9BFNUcR0AfPXd7FBdXwj92MLPug9aHOGhciz+vd1en3Y78b4U2dfheaFXxO
 Ydjvm9KfmfghkiQx+BwOZ+40cX25BHbiWTWFVPeusygEUBaciIJuyP04FhLA/IvierIR
 SW0KZklCsYP3qvii2rKk6CLRGzEBZARSX7vt9iqO/BXx1FMRx9B7sjA+6eYrzDKptfp2
 VCE4PhM7/nkiP5Zr3lg3MsxP9Vg9ho5xLHu6IUWjs0P8DrCjPLYiozE0gYf9camV8oC2
 7zug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587186; x=1797191986;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ftEZFI82LU3hb2lRY4KnqKX6y7MqyKhamO2z+jpydqk=;
 b=R/vEKkjm6/q7AKueWGWTX2g71/JrbulO9ae/iUmkmNAoLUWJVEwGxTlf5MmmgJbB/L
 4LgewEwZdkGaTvoybI8aJAL+pnwpnyYersn42Y40LRt4F85io7vQ8x0BgguPKP71kt+i
 Hxv+FWc+KAb57eyPm1yN5usuBXUUOPzP87CQXZ2b+qXHvs4K5kpW3XyNm1HIjaXD14Ui
 D8gPJz/uvUCAXdIjWmAaaqali3cZndnFZxtjnCvIgGhBw49LjUSogObGv+wCwc+9GQD+
 aQMiDQUk3JKVKzFYJ1+uRYOLiw/QCx67nJWDTDAnVj0/u3zI+eCNloKERkLQTZ/dcEEU
 7UcA==
X-Gm-Message-State: APuU4Z+uLD2Czbo4kJYBOcCriJ5tUfr8TmcDV47OOdXdsCYWcvy1cnY7
 XbEJRoXT9AzOE/EPtOoyXDBHJXjTR9NovFwIpJMn5OpjKr5D1X2a2cdQ9mLGUxIK5PGXxhsmZoY
 0O6Se4vE=
X-Gm-Gg: AZFdTZeiraBc/hcj8CDgZbvoDbch5fvOT5gr1u7buRgSGi6FbaP6G++qyiJ2vC5TJdF
 vm3UzyEJWvekPuOHqdF6AWLDtHhEUBcYpWHqkYsqUBbsmUtwl3FXSwPFxV+9B5NO7FUTbBR2fts
 424OzlEu41P33zWsz+hSTD5JyjG/f6ZcQhXtQOLoIMTNtGL3EDgW8nN9qiuh3iptMgL6vogNGjz
 qsx4hTPaAkKK5Z3BIKOo/UbEfKkIPbxZBRZ92zZokLpwHt4nGvznyBlC0F8y9Z1dQK517XJCCrk
 SMGXyvPwGKfvof8crOMOcVgfmHD802BpZBCr3l60eBG0yQJYCV+S5do/0k+/ciYfC2mqlVkK4zQ
 Ojden56sTLrYSt+0+eYpRAp6cN5VlW/uEanxR0cQ+Hn36gmG4AszO36KukE+kwzjfnwK3LhzbOI
 2JM8eWe5bZzxczeMOhRc1H9UZD7r90t646ayqWFS0KfKk5aXtc6WpNmV0Xda88boyrIHdHwI/jX
 5h80GSAMsLoQ7B3cz764sCNnAday6Sc6ZOgq9Om7yZ70YNzrAzG8q711Zr/nHVyur7HLjora1u8
 O9tV+owtvm+AJwiJrdtvxNF9Bn5viidSwdhQm8GFM2Z5ZDD8xvZBwk2t3eR77f3Cg3flqhZHr9/
 UqFJNX3YqTX2IKQ==
X-Received: by 2002:a05:6a00:4391:b0:878:34d7:697b with SMTP id
 d2e1a72fcca58-8de2d81b173mr7076307b3a.41.1796587186390; 
 Sun, 06 Dec 2026 11:59:46 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:45 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v5 4/8] pdump: release BPF filter on error
Date: Sun,  6 Dec 2026 11:59:09 -0800
Message-ID: <20261206195937.3185438-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206195937.3185438-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261206195937.3185438-1-stephen@networkplumber.org>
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

The BPF filter loaded for a request was leaked if the request failed
before any callback was installed. A successful enable keeps it, the
callbacks reference it. The filter is still not released on disable.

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

