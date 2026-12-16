Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0516E606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RrTqeqS2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 105FF4027E;
	Wed, 16 Dec 2026 12:16:19 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id BE47340243
 for <dev@dpdk.org>; Wed, 16 Dec 2026 12:16:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797419777; x=1828955777;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+vzbDkoMX6ESMM9ggNo/gLE4KE3xIYr3ymmtNGJw6oc=;
 b=RrTqeqS2iGlh9rlSDELf7NK+r1jrA1jPK97xMk7DOMoAzdrGaqwhddPL
 hqc8wq1EFu71GGx943X7hKqN/Seqa/8XqTzQalsxIIX6pF8uJyf3WAvXd
 HgllwC8M85fHLY6qDI3Pi2C0rdVi/+ju0nzsknRwxA7Y/kaXQbIc9NZwi
 Zd5mrSGmMneqgM6QVMHhif85z5j9W1zdyL7Zu4lqVrUl5jmzW3af3wDyy
 xQzagsygIX1M3ibc5yahexhPMrytK19Dz5ch+RIGQ7A86tY00dF9xRmWi
 JmgzMf/sFTB3/DBwE+R0qVTihil+nzotZ6OqC4QDOsDRs9Wru4uBZcG0m w==;
X-CSE-ConnectionGUID: O0C+uLPVST+wCf4k/JJu/g==
X-CSE-MsgGUID: EQ38IsWMQrO0TM3jaOi6nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6523375"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6523375"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:16:16 -0800
X-CSE-ConnectionGUID: VR6RyhL6RnKSwXp9ouUwXg==
X-CSE-MsgGUID: U8slDK6+S+y7/ArDdWXlEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19041779"
Received: from silpixa00401749.ir.intel.com ([10.20.224.233])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 03:16:15 -0800
From: Radu Nicolau <radu.nicolau@intel.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, Radu Nicolau <radu.nicolau@intel.com>,
 Kai Ji <kai.ji@intel.com>
Subject: [PATCH v2 2/2] crypto/ipsec_mb: inline functions
Date: Wed, 16 Dec 2026 11:15:52 +0000
Message-ID: <20261216111611.492617-2-radu.nicolau@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261216111611.492617-1-radu.nicolau@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
 <20261216111611.492617-1-radu.nicolau@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use __rte_always_inline on functions on the critical path.
Small performance improvement noted especially for bursts of small pachets.
Every instance was evaluated for measurable performance improvement.

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
Acked-by: Kai Ji <kai.ji@intel.com>
---
 drivers/crypto/ipsec_mb/pmd_aesni_mb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
index f8fac82c6d..a084bde36c 100644
--- a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
+++ b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
@@ -1819,7 +1819,7 @@ aesni_mb_digest_appended_in_src(struct rte_crypto_op *op, IMB_JOB *job,
  * - -1 if invalid session or errors allocating SGL linear buffer,
  *   IMB_JOB will not be filled
  */
-static inline int
+static __rte_always_inline int
 set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 		struct rte_crypto_op *op, uint8_t *digest_idx,
 		IMB_MGR *mb_mgr, pid_t pid)
@@ -2223,7 +2223,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
  * IMB_JOB job structure for submission to the multi buffer library for
  * processing.
  */
-static inline int
+static __rte_always_inline int
 set_sec_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
 			struct rte_crypto_op *op, uint8_t *digest_idx)
 {
@@ -2368,7 +2368,7 @@ post_process_sgl_linear(struct rte_crypto_op *op, IMB_JOB *job,
  * - Returns processed crypto operation.
  * - Returns NULL on invalid job
  */
-static inline struct rte_crypto_op *
+static __rte_always_inline struct rte_crypto_op *
 post_process_mb_job(struct ipsec_mb_qp *qp, IMB_JOB *job)
 {
 	struct rte_crypto_op *op = (struct rte_crypto_op *)job->user_data;
-- 
2.52.0

