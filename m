Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DF2606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mFhZPZ5e
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 52D6D4063E;
	Fri, 18 Dec 2026 14:56:25 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 9C3654068E
 for <dev@dpdk.org>; Fri, 18 Dec 2026 14:56:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602183; x=1829138183;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=tHjXCZXTy34BbLDtKHRRF9gO2sNuDpEVpJCJAB4j+c8=;
 b=mFhZPZ5ecPuZC3aOIqysncFPdkCzEUmBpD1qOpGumtYwnyk1FVyybWI1
 harz2i7sagWr2ym0zuq2D2TwPf4V86Efa+PlJg+dyFHhKSfXa6WC8usNV
 7QorsAKtAB7n18T6AOeP2N9gXbSHvvz6Y53VWJ6w/K7tiWx1F7J6gPkfi
 nmAAQxtTwQWnE4K4SRp8bi/fUtfCUH5jKTktCVpvazW/O4szYPs+tC/mH
 j4SphSRzhBRUGj+b1wvasBuF40MCPh27fs3mJ5Xt74gQw9v4fTp/UKJND
 /OlrN4DOEXFJ+BlZpMaDYWwKvJC158yLljHTLuThUNhHCgsgzessyH1G9 A==;
X-CSE-ConnectionGUID: yANV4iUxSqCXRZzXQM+C+g==
X-CSE-MsgGUID: tFmCWihRQBapwpehATQXxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1521220"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1521220"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:56:10 -0800
X-CSE-ConnectionGUID: Lg5caCPxRYavK31El53dSg==
X-CSE-MsgGUID: qdQ3D6uiRqeJgHC9gnKrhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17926608"
Received: from silpixa00401119.ir.intel.com ([10.20.224.206])
 by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 05:56:09 -0800
From: Anatoly Burakov <anatoly.burakov@intel.com>
To: dev@dpdk.org,
	Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v1 3/9] net/iavf: reference count security sessions
Date: Fri, 18 Dec 2026 13:55:56 +0000
Message-ID: <374e8ca76c6e2dd1e87a1730e471725d13a408d2.1797602094.git.anatoly.burakov@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1797602093.git.anatoly.burakov@intel.com>
References: 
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A flow must not outlive the security session it uses. Give flow engines
helpers to take and release session references, and make session
destruction return busy while any references remain. For the same
reason, tear down flows before destroying the security context on
device close.

Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
---
 drivers/net/intel/iavf/iavf_ethdev.c       |  6 +--
 drivers/net/intel/iavf/iavf_ipsec_crypto.c | 59 ++++++++++++++++++++++
 drivers/net/intel/iavf/iavf_ipsec_crypto.h | 10 ++++
 3 files changed, 72 insertions(+), 3 deletions(-)

diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf/iavf_ethdev.c
index 10069feae2..2c1146175e 100644
--- a/drivers/net/intel/iavf/iavf_ethdev.c
+++ b/drivers/net/intel/iavf/iavf_ethdev.c
@@ -3254,9 +3254,6 @@ iavf_dev_close(struct rte_eth_dev *dev)
 	/* Clear reference to the MAC addresses in priv */
 	dev->data->mac_addrs = NULL;
 
-	/* free iAVF security device context all related resources */
-	iavf_security_ctx_destroy(adapter);
-
 	/* Skip the virtchnl-emitting teardown on a PF-initiated reset */
 	if (!vf->pf_reset_in_progress) {
 		/* remove RSS configuration */
@@ -3265,6 +3262,9 @@ iavf_dev_close(struct rte_eth_dev *dev)
 	}
 	iavf_flow_uninit(adapter);
 
+	/* flows hold references on security sessions, so tear them down first */
+	iavf_security_ctx_destroy(adapter);
+
 	/*
 	 * Prevent sending VIRTCHNL_OP_RESET_VF during PF-initiated
 	 * reset recovery.
diff --git a/drivers/net/intel/iavf/iavf_ipsec_crypto.c b/drivers/net/intel/iavf/iavf_ipsec_crypto.c
index be0a0d0df6..576cbaf52c 100644
--- a/drivers/net/intel/iavf/iavf_ipsec_crypto.c
+++ b/drivers/net/intel/iavf/iavf_ipsec_crypto.c
@@ -34,6 +34,9 @@ struct iavf_security_ctx {
 struct iavf_security_session {
 	struct iavf_adapter *adapter;
 
+	/* number of flow rules referencing this session */
+	RTE_ATOMIC(uint16_t) refcnt;
+
 	enum rte_security_ipsec_sa_mode mode;
 	enum rte_security_ipsec_tunnel_type type;
 	enum rte_security_ipsec_sa_direction direction;
@@ -64,6 +67,11 @@ struct iavf_security_session {
 
 	struct iavf_ipsec_crypto_pkt_metadata pkt_metadata_template;
 };
+
+#define IAVF_SECURITY_SESSION_UNBOUND		0
+#define IAVF_SECURITY_SESSION_REFCNT_MAX	(UINT16_MAX - 1)
+#define IAVF_SECURITY_SESSION_DESTROYING	UINT16_MAX
+
 /**
  *  IV Length field in IPsec Tx Desc uses the following encoding:
  *
@@ -595,6 +603,9 @@ set_session_parameter(struct iavf_security_ctx *iavf_sctx,
 	sess->sa.spi = conf->ipsec.spi;
 	sess->sa.hw_idx = sa_idx;
 
+	rte_atomic_store_explicit(&sess->refcnt, IAVF_SECURITY_SESSION_UNBOUND,
+			rte_memory_order_relaxed);
+
 	if (conf->ipsec.options.esn) {
 		sess->esn.enabled = 1;
 		sess->esn.value = conf->ipsec.esn.value;
@@ -1024,6 +1035,7 @@ iavf_ipsec_crypto_session_destroy(void *device,
 	struct iavf_adapter *adapter = NULL;
 	struct iavf_security_session *iavf_sess = NULL;
 	struct rte_eth_dev *eth_dev = (struct rte_eth_dev *)device;
+	uint16_t expected;
 	int ret;
 
 	adapter = IAVF_DEV_PRIVATE_TO_ADAPTER(eth_dev->data->dev_private);
@@ -1033,11 +1045,58 @@ iavf_ipsec_crypto_session_destroy(void *device,
 	if (unlikely(iavf_sess == NULL || iavf_sess->adapter != adapter))
 		return -EINVAL;
 
+	/* the SA cannot go away while flow rules still reference it */
+	expected = IAVF_SECURITY_SESSION_UNBOUND;
+	if (!rte_atomic_compare_exchange_strong_explicit(&iavf_sess->refcnt,
+			&expected, IAVF_SECURITY_SESSION_DESTROYING,
+			rte_memory_order_acq_rel, rte_memory_order_acquire))
+		return -EBUSY;
+
 	ret = iavf_ipsec_crypto_sa_del(adapter, iavf_sess);
 	memset(iavf_sess, 0, sizeof(struct iavf_security_session));
 	return ret;
 }
 
+int
+iavf_ipsec_crypto_session_acquire(struct rte_security_session *session)
+{
+	struct iavf_security_session *iavf_sess = SECURITY_GET_SESS_PRIV(session);
+	uint16_t expected;
+
+	expected = rte_atomic_load_explicit(&iavf_sess->refcnt,
+			rte_memory_order_acquire);
+	while (expected != IAVF_SECURITY_SESSION_DESTROYING) {
+		if (expected >= IAVF_SECURITY_SESSION_REFCNT_MAX)
+			return -ENOSPC;
+		if (rte_atomic_compare_exchange_strong_explicit(&iavf_sess->refcnt,
+				&expected, expected + 1,
+				rte_memory_order_acq_rel, rte_memory_order_acquire))
+			return 0;
+	}
+
+	return -EBUSY;
+}
+
+int
+iavf_ipsec_crypto_session_release(struct rte_security_session *session)
+{
+	struct iavf_security_session *iavf_sess = SECURITY_GET_SESS_PRIV(session);
+	uint16_t expected;
+
+	expected = rte_atomic_load_explicit(&iavf_sess->refcnt,
+			rte_memory_order_acquire);
+	while (expected != IAVF_SECURITY_SESSION_DESTROYING) {
+		if (expected == IAVF_SECURITY_SESSION_UNBOUND)
+			return -EINVAL;
+		if (rte_atomic_compare_exchange_strong_explicit(&iavf_sess->refcnt,
+				&expected, expected - 1,
+				rte_memory_order_release, rte_memory_order_relaxed))
+			return 0;
+	}
+
+	return -EINVAL;
+}
+
 /**
  * Get ESP trailer from packet as well as calculate the total ESP trailer
  * length, which include padding, ESP trailer footer and the ICV
diff --git a/drivers/net/intel/iavf/iavf_ipsec_crypto.h b/drivers/net/intel/iavf/iavf_ipsec_crypto.h
index 3d4b1da127..f8eb9f66c8 100644
--- a/drivers/net/intel/iavf/iavf_ipsec_crypto.h
+++ b/drivers/net/intel/iavf/iavf_ipsec_crypto.h
@@ -159,4 +159,14 @@ iavf_ipsec_crypto_security_policy_delete(struct iavf_adapter *adapter,
 int
 iavf_security_get_pkt_md_offset(struct iavf_adapter *adapter);
 
+/**
+ * Take a reference on a security session on behalf of a flow rule.
+ */
+int iavf_ipsec_crypto_session_acquire(struct rte_security_session *session);
+
+/**
+ * Drop a flow rule's reference on a security session.
+ */
+int iavf_ipsec_crypto_session_release(struct rte_security_session *session);
+
 #endif /* _IAVF_IPSEC_CRYPTO_H_ */
-- 
2.52.0

