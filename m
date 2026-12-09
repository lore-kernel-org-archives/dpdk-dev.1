Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94170606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=3cMz4u8Q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K9h5tSeV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4CE4B415D7;
	Wed,  9 Dec 2026 17:02:11 +0100 (CET)
Received: from fhigh-a5-smtp.messagingengine.com
 (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
 by mails.dpdk.org (Postfix) with ESMTPS id A605F40B91
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:02:09 +0100 (CET)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.phl.internal (Postfix) with ESMTP id C857914001AC
 for <dev@dpdk.org>; Wed,  9 Dec 2026 11:02:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 11:02:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm1; t=1796832128; x=
 1796918528; bh=Ebo4IL0yuFc/NX427Me62kwPC2diZWv2Qu2e1YBtlQs=; b=3
 cMz4u8Q49SI4PzO3ZSPxLEoumvXfiazuGBOFOZ5xAtFAlEGDcB7QcITy+DrltpvN
 C1+mXmZjTVI7uBXKCL675/su2oT7Y9qYQfvSdm6zWpiYlcSqtdGALjVAGQLJfFKm
 I88S+r1G/Y75c5eTDHNA5NChkgCCo55vjQkakrlLZJA0bvtcMhSpZuVOIuL9aQ1P
 JTzYoJwKmhGsMRW+bKKuwM4spVuOY28KVYv6atTxuHyDeCepMrsq1U6xvL8+l5sb
 lhc8N75YfWcqhWHfdsHlSlIzFS0iA8LGSl3d7DDNxVf1HwCTGqvjkJOG9WmX/GzN
 CdKNODPTELGMvybQyTIhA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1796832128; x=1796918528; bh=E
 bo4IL0yuFc/NX427Me62kwPC2diZWv2Qu2e1YBtlQs=; b=K9h5tSeVt0097ZILZ
 +mKRf60qCCMb4gZFxs0GtnLjk2otwLGOdLYc7yBjkstRGHsM/v6lGk2OeL1focoT
 9B9VauYSIFRHOBOSwujzD0XSrcUPt0CmAWgyA8u3KuX88gyppYQR9AhVT9RjQXLW
 lPrumxhpe5SPv7D2bDx+JaGDWmth77AGGtDF3hTFout34zOjRpbW6ixKQRorpN84
 KPy/ipVbMH7n6BEBQZ7DNOKxAJJ3XCYlf5RPGt3v3TscfwYw0DAgTTqxBWq16wzn
 eQnRoeOp9GcHnSJvaD4f+1yLdbyLz9oKJnC4gk3Its9PL+fajOo1i5IbNb11mNYZ
 hMcAg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796832128; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:KabqDiLODcCgG0O6m0BE+QKiiTH1GIOXRaLAEzXqVBoBcJp
 BH9fRDuu/VGFxb7EFmE0OeddEKyV71tRk5ZRypNUovD/fbQGtQZbZAU/xf9aKAfh
 +F/0vfnIeR/dQrRt5d8FWu7nf6Dx/qvxJMgfdKihKgeDvKiVZC5VzmzeW+Pma1ub
 AU1zN//dDKrQggcwd8+RK4k2ONL69MF+DfKqviE0hBmpQ4KmUHxvlQKMP6i039RC
 xw4JFeXp9ozF2L7YxiJkwkP0LsrAPQ7xP6swQHC42qS5qobnHkGrd5kUD8/6iDbm
 35ZlmVKeCMbDMsi3EaOnobbTyV0xDXyqx/jkLyQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:uOVB8CsRJVNpZemKS/V5NWZDs9nG8fVMAY4gtAYHobI=:bIc38CC0clMj6O8bJa7XYLVRYZh1zG6iRGZRu/oRYTg=;
X-ME-Sender: <xms:f3sZa_q-0-y46YpM3J0_bktP5YVPPkuWpQaqACVB4ZqZvKIC1C04-Q>
 <xme:f3sZayvio0fxvW5wBJX7FaviGSvFqAmbcGvPWVsdA9n8ur_f7aYhnM8OLc9Ec-9OJ
 HIBdHP6oVc6Bc4-EdmOyJuuCIpN4zq0d13DPLVzs9FgBxVHaWJUSdg>
X-ME-Received: <xmr:f3sZa1RLCozFuXKxgs_HCKJ0LBR5sY7A8Vjphav8rH-aRiH3JSSg3Rd2V2rD66ByBSMzFK6LFFMFK3tuoIrCXQsv9RBG>
X-ME-Proxy-Cause: dmFkZTEeb5JQHd/A2UbS5pABTM2/jFTJER9D+ZZjx/74zKPxuB6FZQYX4kVOtnPWy2iALi
 1EuvB9NEiwL6NKKe9SJl0JzU1Np7nSypgBfAAxWLDozvAg4d4MvVhQfbFUtJmTMuM8tqde
 gSCO88f6MevONjFp25FlX6Au2GE5X2Bba6du9xOegLWBaYQDIvhDQJ7KZR1Gm1khDXFOEm
 NLmAdI262PErmJdTUSaLZqCc+4Ul2jN6QHdqpyxZkjo9/kUMEMgj0mV1ugOu1N9XyCEBbD
 S6HCH6n8P+B2gFfnZmYApVfo4Xw4YgWGRgGGnvdVWSgHV6pnGJQJlVpYoOUjvY3SVM6FIc
 VMqlk1sRl2TMQohGm66nkQIlgk4YxiWwtRm+wbPDeLWBzpIulxqsnDr/QylkZqUf9uludI
 e/1P1wPAriDiN169nmvGy7iZ6TAc0ENIuL54GxUAo579A7XYb3cMxYOEYyEyjje2+MDPmO
 onQayEWe5PLhw28lXXrr+nOsbhEa5Y2WCuuVRVUgsELioBff/ALLhyoky4oL1/cExqyDKo
 GC+u0iNFWo6Hah2lWfdnW8enw3E0z+Sa1kQ8R2bbDSYtt3CqGHCVMeL2f1X+AlVE5oWYBH
 POUKqg4BYRynngIN0EBN4FtX51pEhWTnW177SQ3iwBs+rFIoM4iFeZ2B3kaA
X-ME-Proxy: <xmx:f3sZa-oJYkqwtcSESmkUAxdsvd_1xw7yqIZk7ify3IgWkfwrjbk86w>
 <xmx:f3sZa4J7NiccOsRfrrABJY285ZKvXEFN42sgrFgLyx8owiG3djcvxw>
 <xmx:f3sZa5MZsiTZO6fN8HrafGyDdDnSBJbA-4J9kFArFja4plO50Rj7FA>
 <xmx:f3sZa7rK2uZcnWyV5MxYumh1O2WIIzS1W7dmVGjBCIhjqKNb-7pKXQ>
 <xmx:gHsZa5LNq_9nJ2WGOlJDJhCZGyT0ll5fTRlR89HLyaoxF1xhsCEje73T>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 11:02:03 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: dev@dpdk.org
Cc: Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>,
 Dariusz Sosnowski <dsosnowski@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>,
 Bing Zhao <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>,
 Suanming Mou <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>,
 Kai Ji <kai.ji@intel.com>, Ciara Loftus <ciara.loftus@intel.com>,
 Maryam Tahhan <mtahhan@redhat.com>, Shai Brandes <shaibran@amazon.com>,
 Evgeny Schemeilin <evgenys@amazon.com>,
 Amit Bernstein <amitbern@amazon.com>, Wajeeh Atrash <atrwajee@amazon.com>,
 Xingui Yang <yangxingui@huawei.com>,
 Chengwen Feng <fengchengwen@huawei.com>, Wei Hu <weh@microsoft.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Jakub Grajciar <jgrajcia@cisco.com>,
 Jie Liu <liujie5@linkdatatechnology.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>,
 Reshma Pattan <reshma.pattan@intel.com>
Subject: [PATCH v2 3/3] ipc: check message parameter sizes at build time
Date: Wed,  9 Dec 2026 16:18:14 +0100
Message-ID: <20261209160138.1144689-4-thomas@monjalon.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209160138.1144689-1-thomas@monjalon.net>
References: <20261103170717.1243319-1-thomas@monjalon.net>
 <20261209160138.1144689-1-thomas@monjalon.net>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that each IPC parameter structure fits in rte_mp_msg.param
by adding static asserts after message parameters definitions.

Note there is already check_input() function doing the same check at
runtime. It is still useful in case the message is modified.

The static asserts validate any change of RTE_MP_MAX_PARAM_LEN.

Signed-off-by: Thomas Monjalon <thomas@monjalon.net>
---
 drivers/bus/fslmc/fslmc_vfio.c             | 8 ++++++++
 drivers/bus/vdev/vdev.c                    | 4 ++++
 drivers/common/mlx5/mlx5_common_mp.h       | 5 ++++-
 drivers/crypto/ipsec_mb/ipsec_mb_private.h | 6 +++++-
 drivers/net/af_xdp/rte_eth_af_xdp.c        | 5 ++++-
 drivers/net/ena/ena_ethdev.c               | 8 +++++++-
 drivers/net/hns3/hns3_ethdev.h             | 6 +++++-
 drivers/net/mana/mana.h                    | 7 ++++++-
 drivers/net/memif/rte_eth_memif.c          | 5 ++++-
 drivers/net/mlx4/mlx4.h                    | 6 +++++-
 drivers/net/netvsc/hn_ethdev.c             | 4 ++++
 drivers/net/sxe2/sxe2_mp.h                 | 4 ++++
 drivers/net/tap/rte_eth_tap.c              | 5 ++++-
 drivers/net/virtio/virtio_user_ethdev.c    | 4 ++++
 lib/eal/common/eal_common_proc.c           | 6 +++++-
 lib/eal/common/hotplug_mp.h                | 4 ++++
 lib/eal/common/malloc_mp.h                 | 5 +++++
 lib/eal/linux/eal_vfio.h                   | 5 +++++
 lib/pdump/rte_pdump.c                      | 8 ++++++++
 19 files changed, 95 insertions(+), 10 deletions(-)

diff --git a/drivers/bus/fslmc/fslmc_vfio.c b/drivers/bus/fslmc/fslmc_vfio.c
index 5ffa869e6f..7454c8966c 100644
--- a/drivers/bus/fslmc/fslmc_vfio.c
+++ b/drivers/bus/fslmc/fslmc_vfio.c
@@ -76,6 +76,7 @@ static int fslmc_mem_map_num;
 #define FSLMC_VFIO_SOCKET_NO_FD 0x1
 #define FSLMC_VFIO_SOCKET_ERR 0xFF
 
+/* VFIO IPC parameters carried in rte_mp_msg.param. */
 struct fslmc_vfio_mp_param {
 	int req;
 	int result;
@@ -85,6 +86,10 @@ struct fslmc_vfio_mp_param {
 	};
 };
 
+static_assert(sizeof(struct fslmc_vfio_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"fslmc VFIO parameters are bigger than the IPC parameter buffer");
+
+/* Memory IPC parameters carried in rte_mp_msg.param. */
 struct fslmc_mem_param {
 	struct fslmc_vfio_mp_param mp_param;
 	struct fslmc_dmaseg_list memsegs;
@@ -93,6 +98,9 @@ struct fslmc_mem_param {
 	int mem_map_num;
 };
 
+static_assert(sizeof(struct fslmc_mem_param) <= RTE_MP_MAX_PARAM_LEN,
+	"fslmc memory parameters are bigger than the IPC parameter buffer");
+
 enum {
 	FSLMC_VFIO_SOCKET_REQ_CONTAINER = 0x100,
 	FSLMC_VFIO_SOCKET_REQ_GROUP,
diff --git a/drivers/bus/vdev/vdev.c b/drivers/bus/vdev/vdev.c
index 02d719a44d..7abcf2cd76 100644
--- a/drivers/bus/vdev/vdev.c
+++ b/drivers/bus/vdev/vdev.c
@@ -390,6 +390,7 @@ rte_vdev_uninit(const char *name)
 	return ret;
 }
 
+/* IPC parameters carried in rte_mp_msg.param. */
 struct vdev_param {
 #define VDEV_SCAN_REQ	1
 #define VDEV_SCAN_ONE	2
@@ -399,6 +400,9 @@ struct vdev_param {
 	char name[RTE_DEV_NAME_MAX_LEN];
 };
 
+static_assert(sizeof(struct vdev_param) <= RTE_MP_MAX_PARAM_LEN,
+	"vdev parameters are bigger than the IPC parameter buffer");
+
 /**
  * This function works as the action for both primary and secondary process
  * for static vdev discovery when a secondary process is booting.
diff --git a/drivers/common/mlx5/mlx5_common_mp.h b/drivers/common/mlx5/mlx5_common_mp.h
index ab8bcccba6..0f623e2e0c 100644
--- a/drivers/common/mlx5/mlx5_common_mp.h
+++ b/drivers/common/mlx5/mlx5_common_mp.h
@@ -47,7 +47,7 @@ struct mlx5_mp_arg_mr_manage {
 	};
 };
 
-/* Parameters for IPC. */
+/* IPC parameters carried in rte_mp_msg.param. */
 struct mlx5_mp_param {
 	enum mlx5_mp_req_type type;
 	int port_id;
@@ -62,6 +62,9 @@ struct mlx5_mp_param {
 	} args;
 };
 
+static_assert(sizeof(struct mlx5_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"mlx5 parameters are bigger than the IPC parameter buffer");
+
 /*  Identifier of a MP process */
 struct mlx5_mp_id {
 	char name[RTE_MP_MAX_NAME_LEN];
diff --git a/drivers/crypto/ipsec_mb/ipsec_mb_private.h b/drivers/crypto/ipsec_mb/ipsec_mb_private.h
index 5509dc21f3..9adc6cc8a0 100644
--- a/drivers/crypto/ipsec_mb/ipsec_mb_private.h
+++ b/drivers/crypto/ipsec_mb/ipsec_mb_private.h
@@ -13,6 +13,7 @@
 #include <cryptodev_pmd.h>
 #include <bus_vdev_driver.h>
 
+#include <rte_eal.h>
 #include <rte_security.h>
 #include <rte_security_driver.h>
 
@@ -156,7 +157,7 @@ enum ipsec_mb_mp_req_type {
 	RTE_IPSEC_MB_MP_REQ_QP_FREE /**< Queue pair free request */
 };
 
-/** Parameters for IPC. */
+/** IPC parameters carried in rte_mp_msg.param. */
 struct ipsec_mb_mp_param {
 	enum ipsec_mb_mp_req_type type; /**< IPC request type */
 	int dev_id;
@@ -175,6 +176,9 @@ struct ipsec_mb_mp_param {
 	/**< The request result for response message */
 };
 
+static_assert(sizeof(struct ipsec_mb_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"IPsec MB parameters are bigger than the IPC parameter buffer");
+
 int
 ipsec_mb_ipc_request(const struct rte_mp_msg *mp_msg, const void *peer);
 
diff --git a/drivers/net/af_xdp/rte_eth_af_xdp.c b/drivers/net/af_xdp/rte_eth_af_xdp.c
index 9c99dcec20..7faadde1ac 100644
--- a/drivers/net/af_xdp/rte_eth_af_xdp.c
+++ b/drivers/net/af_xdp/rte_eth_af_xdp.c
@@ -113,7 +113,7 @@ RTE_LOG_REGISTER_DEFAULT(af_xdp_logtype, NOTICE);
 
 static int afxdp_dev_count;
 
-/* Message header to synchronize fds via IPC */
+/* IPC message header carried in rte_mp_msg.param to synchronize fds. */
 struct ipc_hdr {
 	char port_name[RTE_DEV_NAME_MAX_LEN];
 	/* The file descriptors are in the dedicated part
@@ -121,6 +121,9 @@ struct ipc_hdr {
 	 */
 };
 
+static_assert(sizeof(struct ipc_hdr) <= RTE_MP_MAX_PARAM_LEN,
+	"AF_XDP parameters are bigger than the IPC parameter buffer");
+
 struct xsk_umem_info {
 	struct xsk_umem *umem;
 	struct rte_ring *buf_ring;
diff --git a/drivers/net/ena/ena_ethdev.c b/drivers/net/ena/ena_ethdev.c
index c2d0194e51..24cb34e56f 100644
--- a/drivers/net/ena/ena_ethdev.c
+++ b/drivers/net/ena/ena_ethdev.c
@@ -381,7 +381,10 @@ enum ena_mp_req {
 	ENA_MP_SRD_STATS_GET,
 };
 
-/** Proxy message body. Shared between requests and responses. */
+/**
+ * Proxy IPC message body carried in rte_mp_msg.param.
+ * Shared between requests and responses.
+ */
 struct ena_mp_body {
 	/* Message type */
 	enum ena_mp_req type;
@@ -395,6 +398,9 @@ struct ena_mp_body {
 	} args;
 };
 
+static_assert(sizeof(struct ena_mp_body) <= RTE_MP_MAX_PARAM_LEN,
+	"ENA parameters are bigger than the IPC parameter buffer");
+
 /**
  * Initialize IPC message.
  *
diff --git a/drivers/net/hns3/hns3_ethdev.h b/drivers/net/hns3/hns3_ethdev.h
index 836d0c5de8..0b3900aa74 100644
--- a/drivers/net/hns3/hns3_ethdev.h
+++ b/drivers/net/hns3/hns3_ethdev.h
@@ -7,6 +7,7 @@
 
 #include <ethdev_driver.h>
 #include <rte_byteorder.h>
+#include <rte_eal.h>
 #include <rte_io.h>
 #include <rte_spinlock.h>
 
@@ -756,13 +757,16 @@ enum hns3_mp_req_type {
 	HNS3_MP_REQ_MAX
 };
 
-/* Parameters for IPC. */
+/* IPC parameters carried in rte_mp_msg.param. */
 struct hns3_mp_param {
 	enum hns3_mp_req_type type;
 	int port_id;
 	int result;
 };
 
+static_assert(sizeof(struct hns3_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"hns3 parameters are bigger than the IPC parameter buffer");
+
 /* Request timeout for IPC. */
 #define HNS3_MP_REQ_TIMEOUT_SEC 5
 
diff --git a/drivers/net/mana/mana.h b/drivers/net/mana/mana.h
index a259a12f66..de892a30d0 100644
--- a/drivers/net/mana/mana.h
+++ b/drivers/net/mana/mana.h
@@ -7,6 +7,8 @@
 
 #include <pthread.h>
 
+#include <rte_eal.h>
+
 #define	PCI_VENDOR_ID_MICROSOFT		0x1414
 #define PCI_DEVICE_ID_MICROSOFT_MANA_PF	0x00b9
 #define PCI_DEVICE_ID_MICROSOFT_MANA	0x00ba
@@ -601,7 +603,7 @@ enum mana_mp_req_type {
 	MANA_MP_REQ_RESET_EXIT,
 };
 
-/* Pameters for IPC. */
+/* IPC parameters carried in rte_mp_msg.param. */
 struct mana_mp_param {
 	enum mana_mp_req_type type;
 	int port_id;
@@ -612,6 +614,9 @@ struct mana_mp_param {
 	uint64_t len;
 };
 
+static_assert(sizeof(struct mana_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"MANA parameters are bigger than the IPC parameter buffer");
+
 #define MANA_MP_NAME	"net_mana_mp"
 int mana_mp_init_primary(void);
 int mana_mp_init_secondary(void);
diff --git a/drivers/net/memif/rte_eth_memif.c b/drivers/net/memif/rte_eth_memif.c
index 0680dc3947..7f46eeed06 100644
--- a/drivers/net/memif/rte_eth_memif.c
+++ b/drivers/net/memif/rte_eth_memif.c
@@ -81,13 +81,16 @@ memif_version(void)
 	return ("memif-" RTE_STR(MEMIF_VERSION_MAJOR) "." RTE_STR(MEMIF_VERSION_MINOR));
 }
 
-/* Message header to synchronize regions */
+/* IPC message header carried in rte_mp_msg.param to synchronize regions. */
 struct mp_region_msg {
 	char port_name[RTE_DEV_NAME_MAX_LEN];
 	memif_region_index_t idx;
 	memif_region_size_t size;
 };
 
+static_assert(sizeof(struct mp_region_msg) <= RTE_MP_MAX_PARAM_LEN,
+	"memif region parameters are bigger than the IPC parameter buffer");
+
 static int
 memif_mp_send_region(const struct rte_mp_msg *msg, const void *peer)
 {
diff --git a/drivers/net/mlx4/mlx4.h b/drivers/net/mlx4/mlx4.h
index f68eeb991a..4de49b4f18 100644
--- a/drivers/net/mlx4/mlx4.h
+++ b/drivers/net/mlx4/mlx4.h
@@ -20,6 +20,7 @@
 #endif
 
 #include <ethdev_driver.h>
+#include <rte_eal.h>
 #include <rte_ether.h>
 #include <rte_interrupts.h>
 #include <rte_mempool.h>
@@ -74,7 +75,7 @@ enum mlx4_mp_req_type {
 	MLX4_MP_REQ_STOP_RXTX,
 };
 
-/* Parameters for IPC. */
+/* IPC parameters carried in rte_mp_msg.param. */
 struct mlx4_mp_param {
 	enum mlx4_mp_req_type type;
 	int port_id;
@@ -84,6 +85,9 @@ struct mlx4_mp_param {
 	} args;
 };
 
+static_assert(sizeof(struct mlx4_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"mlx4 parameters are bigger than the IPC parameter buffer");
+
 /** Request timeout for IPC. */
 #define MLX4_MP_REQ_TIMEOUT_SEC 5
 
diff --git a/drivers/net/netvsc/hn_ethdev.c b/drivers/net/netvsc/hn_ethdev.c
index 5dc91f9503..5510b38b92 100644
--- a/drivers/net/netvsc/hn_ethdev.c
+++ b/drivers/net/netvsc/hn_ethdev.c
@@ -67,12 +67,16 @@ static struct netvsc_local_data {
 #define NETVSC_MP_NAME "net_netvsc_mp"
 #define NETVSC_MP_REQ_TIMEOUT_SEC 5
 
+/* IPC parameters carried in rte_mp_msg.param. */
 struct netvsc_mp_param {
 	enum netvsc_mp_req_type type;
 	int vf_port;
 	int result;
 };
 
+static_assert(sizeof(struct netvsc_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"netvsc parameters are bigger than the IPC parameter buffer");
+
 #define HN_TX_OFFLOAD_CAPS (RTE_ETH_TX_OFFLOAD_IPV4_CKSUM | \
 			    RTE_ETH_TX_OFFLOAD_TCP_CKSUM  | \
 			    RTE_ETH_TX_OFFLOAD_UDP_CKSUM  | \
diff --git a/drivers/net/sxe2/sxe2_mp.h b/drivers/net/sxe2/sxe2_mp.h
index c5bbe35848..dff503e76b 100644
--- a/drivers/net/sxe2/sxe2_mp.h
+++ b/drivers/net/sxe2/sxe2_mp.h
@@ -30,12 +30,16 @@ enum sxe2_mp_req_type {
 	SXE2_MP_REQ_RESET_STATS,
 };
 
+/* IPC parameters carried in rte_mp_msg.param. */
 struct sxe2_mp_param {
 	enum sxe2_mp_req_type type;
 	uint32_t port_id;
 	int result;
 };
 
+static_assert(sizeof(struct sxe2_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"sxe2 parameters are bigger than the IPC parameter buffer");
+
 union sxe2_mp_shared_payload {
 	struct {
 		struct rte_eth_stats stats;
diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.c
index 0476a327a1..7152f7cb47 100644
--- a/drivers/net/tap/rte_eth_tap.c
+++ b/drivers/net/tap/rte_eth_tap.c
@@ -131,7 +131,7 @@ tap_trigger_cb(int sig __rte_unused)
 	tap_trigger = (tap_trigger + 1) | 0x80000000;
 }
 
-/* Message header to synchronize queues via IPC */
+/* IPC message header carried in rte_mp_msg.param to synchronize queues. */
 struct ipc_queues {
 	char port_name[RTE_DEV_NAME_MAX_LEN];
 	int q_count;
@@ -141,6 +141,9 @@ struct ipc_queues {
 	 */
 };
 
+static_assert(sizeof(struct ipc_queues) <= RTE_MP_MAX_PARAM_LEN,
+	"TAP queue parameters are bigger than the IPC parameter buffer");
+
 static int tap_intr_handle_set(struct rte_eth_dev *dev, int set);
 
 /**
diff --git a/drivers/net/virtio/virtio_user_ethdev.c b/drivers/net/virtio/virtio_user_ethdev.c
index 59db585e86..49ab828868 100644
--- a/drivers/net/virtio/virtio_user_ethdev.c
+++ b/drivers/net/virtio/virtio_user_ethdev.c
@@ -43,10 +43,14 @@
  */
 #define VIRTIO_USER_MP_TIMEOUT_SEC 5
 
+/* IPC parameters carried in rte_mp_msg.param. */
 struct virtio_user_mp_param {
 	char port_name[RTE_DEV_NAME_MAX_LEN];
 };
 
+static_assert(sizeof(struct virtio_user_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"Virtio-user message is bigger than the IPC parameter buffer");
+
 /*
  * Per-process private data, referenced by eth_dev->process_private which (unlike
  * dev_private) is NOT shared between primary and secondary processes. A secondary
diff --git a/lib/eal/common/eal_common_proc.c b/lib/eal/common/eal_common_proc.c
index b70e9189a4..493b820a82 100644
--- a/lib/eal/common/eal_common_proc.c
+++ b/lib/eal/common/eal_common_proc.c
@@ -60,8 +60,9 @@ enum mp_type {
 	MP_IGN, /* Response telling requester to ignore this response */
 };
 
-/* Message sent from primary EAL to secondary EAL */
+/* Name of IPC message sent from primary to secondary EAL. */
 #define EAL_MP "mp_eal"
+/* Parameter of IPC message carried in rte_mp_msg.param. */
 struct eal_mp_req {
 	enum {
 		MP_REQ_NOP = 0,
@@ -69,6 +70,9 @@ struct eal_mp_req {
 	} type;
 };
 
+static_assert(sizeof(struct eal_mp_req) <= RTE_MP_MAX_PARAM_LEN,
+	"EAL request is bigger than the IPC parameter buffer");
+
 struct mp_msg_internal {
 	int type;
 	struct rte_mp_msg msg;
diff --git a/lib/eal/common/hotplug_mp.h b/lib/eal/common/hotplug_mp.h
index ff67710e47..5d7d70e9f4 100644
--- a/lib/eal/common/hotplug_mp.h
+++ b/lib/eal/common/hotplug_mp.h
@@ -21,12 +21,16 @@ enum eal_dev_req_type {
 	EAL_DEV_REQ_TYPE_DETACH_ROLLBACK,
 };
 
+/* Hotplug IPC request carried in rte_mp_msg.param. */
 struct eal_dev_mp_req {
 	enum eal_dev_req_type t;
 	int result;
 	char devargs[];
 };
 
+static_assert(sizeof(struct eal_dev_mp_req) < RTE_MP_MAX_PARAM_LEN,
+	"Devargs message is bigger than the IPC parameter buffer");
+
 #define EAL_DEV_MP_DEV_ARGS_MAX_LEN \
 	(RTE_MP_MAX_PARAM_LEN - sizeof(struct eal_dev_mp_req))
 
diff --git a/lib/eal/common/malloc_mp.h b/lib/eal/common/malloc_mp.h
index 43dc2a81a2..2a2361053f 100644
--- a/lib/eal/common/malloc_mp.h
+++ b/lib/eal/common/malloc_mp.h
@@ -9,6 +9,7 @@
 #include <stdint.h>
 
 #include <rte_common.h>
+#include <rte_eal.h>
 #include <rte_random.h>
 
 /* forward declarations */
@@ -46,6 +47,7 @@ struct malloc_req_free {
 	size_t len;
 };
 
+/* IPC parameters carried in rte_mp_msg.param. */
 struct malloc_mp_req {
 	enum malloc_req_type t;
 	union {
@@ -56,6 +58,9 @@ struct malloc_mp_req {
 	enum malloc_req_result result;
 };
 
+static_assert(sizeof(struct malloc_mp_req) <= RTE_MP_MAX_PARAM_LEN,
+	"Memory allocation request is bigger than the IPC parameter buffer");
+
 int
 register_mp_requests(void);
 
diff --git a/lib/eal/linux/eal_vfio.h b/lib/eal/linux/eal_vfio.h
index 980bdae0ba..36c1c79aae 100644
--- a/lib/eal/linux/eal_vfio.h
+++ b/lib/eal/linux/eal_vfio.h
@@ -6,6 +6,7 @@
 #define EAL_VFIO_H_
 
 #include <rte_common.h>
+#include <rte_eal.h>
 #include <rte_spinlock.h>
 
 #include <stdint.h>
@@ -183,6 +184,7 @@ int vfio_cdev_setup_device(struct vfio_container *cfg, struct vfio_device *dev);
 #define VFIO_SOCKET_NO_FD 0x1
 #define VFIO_SOCKET_ERR 0xFF
 
+/* IPC parameters carried in rte_mp_msg.param. */
 struct vfio_mp_param {
 	int req;
 	int result;
@@ -196,4 +198,7 @@ struct vfio_mp_param {
 	};
 };
 
+static_assert(sizeof(struct vfio_mp_param) <= RTE_MP_MAX_PARAM_LEN,
+	"VFIO parameters are bigger than the IPC parameter buffer");
+
 #endif /* EAL_VFIO_H_ */
diff --git a/lib/pdump/rte_pdump.c b/lib/pdump/rte_pdump.c
index 3d494592b3..dc47dafbb6 100644
--- a/lib/pdump/rte_pdump.c
+++ b/lib/pdump/rte_pdump.c
@@ -57,6 +57,7 @@ enum pdump_version {
 	V2 = 2,
 };
 
+/* Packet capture IPC request carried in rte_mp_msg.param. */
 struct pdump_request {
 	uint16_t ver;
 	uint16_t op;
@@ -70,12 +71,19 @@ struct pdump_request {
 	uint32_t snaplen;
 };
 
+static_assert(sizeof(struct pdump_request) <= RTE_MP_MAX_PARAM_LEN,
+	"Packet capture request is bigger than the IPC parameter buffer");
+
+/* Packet capture IPC response carried in rte_mp_msg.param. */
 struct pdump_response {
 	uint16_t ver;
 	uint16_t res_op;
 	int32_t err_value;
 };
 
+static_assert(sizeof(struct pdump_response) <= RTE_MP_MAX_PARAM_LEN,
+	"Packet capture response is bigger than the IPC parameter buffer");
+
 struct pdump_bundle {
 	struct rte_mp_msg msg;
 	char peer[];
-- 
2.56.1

