Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B03C606A327
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 03:02:18 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 35256427B8;
	Fri, 11 Dec 2026 04:01:21 +0100 (CET)
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com
 [115.124.28.100])
 by mails.dpdk.org (Postfix) with ESMTPS id A3D7740EDB
 for <dev@dpdk.org>; Fri, 11 Dec 2026 04:01:14 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.1063481|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_regular_dialog|0.0213388-0.000328035-0.978333;
 FP=16888916570379243895|2|2|2|0|-1|-1|-1;
 HT=maildocker-contentspam033037034254; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kLDTZxk_1796958071; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kLDTZxk_1796958071 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 11:01:11 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v5 11/11] doc: update nbl driver guide for draco
Date: Fri, 11 Dec 2026 11:00:51 +0800
Message-ID: <20261211030052.2011376-12-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211030052.2011376-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261211030052.2011376-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the NBL guide with supported Draco NICs and the PF coexistence
requirement. Add Draco support to the 27.03 release notes.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 doc/guides/nics/nbl.rst                | 8 ++++++++
 doc/guides/rel_notes/release_27_03.rst | 6 ++++++
 2 files changed, 14 insertions(+)

diff --git a/doc/guides/nics/nbl.rst b/doc/guides/nics/nbl.rst
index 81ed1633ac..2c39676fcd 100644
--- a/doc/guides/nics/nbl.rst
+++ b/doc/guides/nics/nbl.rst
@@ -34,6 +34,13 @@ The following Nebulamatrix device models are supported by the same nbl driver:
 - S1205CQ-A00CSP
 - S1055AS-A00CSP
 - S1052AS-A00CSP
+- S2055AS-A00CHT
+- S2025XS-A00CHT
+- S2045XS-A00CHT
+- S2025XT-A00CHT-F
+- S2045XT-A00CHT-F
+- S2055AS-A00CSP
+- S2048XS-A00CFT
 
 
 Linux Prerequisites
@@ -79,6 +86,7 @@ to be mapped to physical address (PA)
 with the EAL command line option ``--iova-mode=pa``.
 
 Only PF supports coexistence between DPDK and kernel driver; VF does not.
+Draco PFs support coexistence mode only.
 
 
 Prerequisites
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 3083ea794c..f045508e13 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -74,6 +74,12 @@ New Features
   * Added Tx burst mode reporting.
   * Added Tx queue copied-mbuf statistics.
 
+* **Added Draco support to the Nebulamatrix NBL driver.**
+
+  Added support for Draco PFs in coexistence mode and for VFs in
+  non-coexistence mode. Added hardware Rx VLAN stripping and Tx VLAN
+  insertion for PFs and extended statistics for Draco ports.
+
 * **Added NXP DPAA offline (O/H) port support.**
 
   Added a DPAA offline (O/H) port type that loops Rx/Tx frame queues through
-- 
2.53.0

