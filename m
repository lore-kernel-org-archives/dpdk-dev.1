Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA21606A324
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NSZIWfl4
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5279D401EE;
	Tue, 15 Dec 2026 12:00:29 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id B577C40169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 12:00:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797332426; x=1828868426;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/zlCQS3VH0ofNLeWRYxGUy6VbyfMTghLNK2vJRfAnO4=;
 b=NSZIWfl4cEXegMLCP8CaLoWYuefgD1EUHgUgtpboa1KHn1BtG7jonVM7
 7S9vsEWejERWbHxiLKJ5U24sxPGU9b1G46R3iDZP8CdoBQqW09Jjrsv2S
 fFHIDhq74vchqIC7bOkd84Ckb6WhlIVm/E+bqrRO4Kg4GMZBuopmDyD6A
 EmRyjA1KkMS87lo227hr96vxJwAom8mUuXWuQk+XbzgFc77GK7w5687hX
 YN2zIymby8qUDViSZxNUzsd0AVbbvgY7QJlhLTuzrRo7shrCxq1+Udu8b
 CavmUREAuD4TkzDsEn+W6GwHOvWK2McsRofa074cUcCsGe4Reu5rkRJKM w==;
X-CSE-ConnectionGUID: SaF3s9rVQfChhUqbjjovkQ==
X-CSE-MsgGUID: QCdPSFwOR1yFbcgf3P5s1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="647413"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="647413"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:00:24 -0800
X-CSE-ConnectionGUID: yGhVWAQhS4+SeFvO7GEMvw==
X-CSE-MsgGUID: 64631xRWR6yrWDIbnLEl3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16750466"
Received: from silpixa00401749.ir.intel.com ([10.20.224.233])
 by orviesa004.jf.intel.com with ESMTP; 15 Dec 2026 03:00:24 -0800
From: Radu Nicolau <radu.nicolau@intel.com>
To: dev@dpdk.org
Cc: Radu Nicolau <radu.nicolau@intel.com>,
	Kai Ji <kai.ji@intel.com>
Subject: [PATCH 2/3] crypto/qat: add SHA1_HMAC and SHA224_HMAC support for Gen6
Date: Tue, 15 Dec 2026 11:00:14 +0000
Message-ID: <20261215110020.359299-2-radu.nicolau@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261215110020.359299-1-radu.nicolau@intel.com>
References: <20261215110020.359299-1-radu.nicolau@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable SHA1_HMAC and SHA224_HMAC auth algorithms for QAT Gen6 devices.

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c | 21 ++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c b/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
index cf8d7cb93e..6fd192b63d 100644
--- a/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
+++ b/drivers/crypto/qat/dev/qat_crypto_pmd_gen6.c
@@ -15,10 +15,18 @@ static struct rte_cryptodev_capabilities qat_sym_crypto_legacy_caps_gen6[] = {
 	QAT_SYM_PLAIN_AUTH_CAP(SHA1,
 		CAP_SET(block_size, 64),
 		CAP_RNG(digest_size, 1, 20, 1)),
+	QAT_SYM_AUTH_CAP(SHA1_HMAC,
+		CAP_SET(block_size, 64),
+		CAP_RNG(key_size, 1, 64, 1), CAP_RNG(digest_size, 1, 20, 1),
+		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
 	QAT_SYM_AUTH_CAP(SHA224,
 		CAP_SET(block_size, 64),
 		CAP_RNG_ZERO(key_size), CAP_RNG(digest_size, 1, 28, 1),
 		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
+	QAT_SYM_AUTH_CAP(SHA224_HMAC,
+		CAP_SET(block_size, 64),
+		CAP_RNG(key_size, 1, 64, 1), CAP_RNG(digest_size, 1, 28, 1),
+		CAP_RNG_ZERO(aad_size), CAP_RNG_ZERO(iv_size)),
 };
 
 static struct rte_cryptodev_capabilities qat_sym_crypto_caps_gen6[] = {
@@ -192,6 +200,19 @@ qat_sym_cd_auth_set_gen6(struct qat_sym_session *cdesc,
 	switch (cdesc->qat_hash_alg) {
 	case ICP_QAT_HW_AUTH_ALGO_SHA1:
 	case ICP_QAT_HW_AUTH_ALGO_SHA224:
+		/* HMAC */
+		if (cdesc->auth_mode != ICP_QAT_HW_AUTH_MODE0) {
+			struct icp_qat_fw_la_cipher_20_req_params *cipher_param_20 =
+				(void *)&req_tmpl->serv_specif_rqpars;
+			rte_memcpy(cdesc->cd_cur_ptr, authkey, authkeylen);
+			state2_size = 0;
+			state1_size = authkeylen;
+			ICP_QAT_FW_HASH_FLAG_MODE2_SET(
+				hash_cd_ctrl->hash_flags, QAT_FW_LA_MODE2);
+			cipher_param_20->spc_aad_addr = cdesc->cd_paddr +
+				(cdesc->cd_cur_ptr - (uint8_t *)&cdesc->cd);
+			cipher_param_20->hmac_sz = ICP_QAT_HW_SHA224_STATE2_SZ * 2;
+		}
 		break;
 	case ICP_QAT_HW_AUTH_ALGO_SHA256:
 		/* HMAC */
-- 
2.52.0

