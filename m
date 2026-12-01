Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE20606A325
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q4h/SSLe
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5B56F40679;
	Tue,  1 Dec 2026 20:32:53 +0100 (CET)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 4C56F40658
 for <dev@dpdk.org>; Tue,  1 Dec 2026 20:32:51 +0100 (CET)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso8134064a12.2
 for <dev@dpdk.org>; Tue, 01 Dec 2026 11:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796153569;
 x=1796758369; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V5HHWMVdHAcICQmRsROpH4FenMv0yY1vrDUBK1f1+Kc=;
 b=Q4h/SSLeV6r+qLgigWeloycUFLSs5PbTyME+5dabq2Xf33AM0V7dI2h8FETMFEmCXq
 vIPoCf5DzsxKCxWMFSJJPHARz4+47QR3Ap54lYD4xCjk0zWSLTvjrhPWECEbfcRQENP/
 VukYQQyldOfrldtwW/ZyVfwBea6ETXj5xdDr89TU4nH4XzBoK9aBTDhb0qcDyAUM9NGk
 WbsbmF45qSAHdEXfp+kdGBv8UJtAcYgLTeYfLyFbezL0JiVQGBWXqPEFfN7CHdwz23+j
 bP86qMLgfPF9fVY7J3OmODyggsTrcWVU4RxMMXjyBd5PvVpao0GDDgatoRxARfFvn8L4
 Q5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796153569; x=1796758369;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V5HHWMVdHAcICQmRsROpH4FenMv0yY1vrDUBK1f1+Kc=;
 b=sjXrrzFLjnQwetlZxQAfCKlO3PFQhfMTKXPxkaZrsaVIGfwPhP+JKS6T5z4tBL1rfA
 ZFkgjEsZKavcjGgqId8h8K9yfeQ1pDmt5AAqSs1IqjdZt9s5AkDLvwzrt8OSYGll2ZyM
 bZ7/zPxQYgNOS2hnKjCPyXMrr0ywNW+WjYLusujA8UO3RjH0rL9qcVcc5leIazsvmfBK
 39ZmOxoiwtjj6H6/ryIQzx09H/A5cmI2vrLsBSKxFio4b8s5Rbu4t9DdiXVcDEDIn/GA
 cubAOSJET1/ex1Kn6psQfuW5JqpgB7kkjOXcOtpvYO+8rzTcc11D0f9rb3H0Kq7ds9e6
 fMDQ==
X-Gm-Message-State: APuU4Z9v7va0HiO/pIRWiOMj5UTmxz/cWZMIWSXu5rAHnfaHv4RZxnZT
 AxuxohZrnHK0cRs75FD4LPT5maqoiNCdokBq9DmCfNITHOY8pHedogy/hqwC03heGsAOwsieoPW
 x4YpF
X-Gm-Gg: AZFdTZcvRpXs4A/EZ4cxmcj5Uy9CxXQJTJMpWm84BFZ6IbOTQMLtq9yLpKl3035jc+s
 QelMUPE12Vs1vw1gtmn4L0ZPXa7rtL839o6jXiEUQf2jAI90DXylG4jJGCYOjigNhoSY6vY/FM9
 N27mvoWwSNx+SgWhqFyiFx5Vo6jiBOgTi0e8ahoQTvQn6hFb0XD5B27yjONfPgyV1NdRaUePIrA
 /bYGQNinvSQZb1TNN8LaNC3l1i4CgbmDsiRrm90MVvodH/ulp9UnwfJjGDAmJouINjIBMvoPoVO
 CiHzPyIpHpouWEKsULooWrthmwcBxyGfoJU6/DFie3oRnQj2nPi145dbd6JGDTl1CQXBkv6+nle
 U0d2wxdqonI1SMac3xVGtDe16m5RsK5/LbHaN0lJo3hentCpLLDtOxUKL5FZkk0K4lp5geaqSRx
 U0ePuCGd9XUhdLPXZnH9CrAVcHRqOhqbLbsAsnFrioeN23qegxgtdwQk3lN47jyXxy7HdpvyJoS
 t+PWq9ctiD++/7xxsBDCfvnH+X5xxfJZI3PNynpsNsQQALUR5/0Qw7eczKkJ8af0qfE3WlyKV2b
 CsL7bKWuOymwOR7eQn2g0ByHyJ4+dWox8cAVWSD4FoOCVMpUBP2xO3PkDI6Zy2oteTu8
X-Received: by 2002:a17:90b:17cb:b0:3b1:3598:f881 with SMTP id
 98e67ed59e1d1-3b41cb20b9amr39669247a91.53.1796153569525; 
 Tue, 01 Dec 2026 11:32:49 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm23264700a91.0.2026.12.01.11.32.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:32:49 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v3 4/8] pdump: release BPF filter on error
Date: Tue,  1 Dec 2026 11:31:13 -0800
Message-ID: <20261201193243.1008280-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201193243.1008280-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261201193243.1008280-1-stephen@networkplumber.org>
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

