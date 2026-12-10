Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64FC606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=HYngorC7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6BC0F42EC9;
	Thu, 10 Dec 2026 13:30:29 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id A000942DB4
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:30:05 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 7748460000BE;
 Thu, 10 Dec 2026 13:30:05 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FL8dPhaZ-QCY; Thu, 10 Dec 2026 13:30:03 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 299C66000482;
 Thu, 10 Dec 2026 13:30:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 299C66000482
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905803;
 bh=mFgV7ogz0mp6pJhueJ1D2L+99Vh/gSmuMZxktbLvzEQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=HYngorC7pbDQdeUogEn55B05iJj5GQ276PCWBff79XPa+aW+pIUkTqqrgDm1Nnz32
 AUuos4yt8CUTMVVe+J6A8kv8bqKZf9uSKkF4E9QtC/HhgZrYmdILt93AukiB++4I5U
 g7oXu1snZvX2WabfVXoK5zN1MlNBhto0En3zwdfkdm6I7lVX+oDPKMtoCnlwx4IzT7
 AoIywUsKTY4z8sR7VRvhoABl2T809xZsg8ZYuWrIatR4qpRDn+cMuffUnhRNIM/hLN
 hvQUAQrJAunNZJIXLtrb8L0QpOBVIXtWrkTgyRaEUJFXPmV++G1dWa4kBh0hfGWwIu
 WPO+zhoKNFe1A==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A8E9A1800230;
 Thu, 10 Dec 2026 20:30:02 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 43/60] net/dpaa2: unify flow and Rx error dump helpers
Date: Thu, 10 Dec 2026 17:59:24 +0530
Message-ID: <20261210122942.1609436-44-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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

From: Jun Yang <jun.yang@nxp.com>

Route flow-control dumps through the DPAA2 NOTICE logger while
retaining the DPAA2_FLOW_CONTROL_LOG switch. Emit each extract on
a separate line and group key and mask bytes into 16-byte lines.

Add a common hexadecimal dump helper with an optional output stream
and title. A NULL stream selects NOTICE logging; an explicit stream
delegates to rte_hexdump() without log filtering. Advance by the
actual number of formatted bytes to avoid index wraparound.

Rename the Rx error dump helper and use rte_pktmbuf_mtod() for
payload access and snprintf() for segment titles. Preserve direct
stderr output, payload formatting, ERR-level summaries, and existing
Rx conversion and buffer reclamation.

Document the flow logging controls and unchanged Rx error payload
output behavior.

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 doc/guides/nics/dpaa2.rst          | 15 ++++++++++++++
 drivers/net/dpaa2/dpaa2_flow.c     | 32 +++++++++---------------------
 drivers/net/dpaa2/dpaa2_pmd_logs.h | 29 +++++++++++++++++++++++++++
 drivers/net/dpaa2/dpaa2_rxtx.c     | 17 ++++++++--------
 4 files changed, 61 insertions(+), 32 deletions(-)

diff --git a/doc/guides/nics/dpaa2.rst b/doc/guides/nics/dpaa2.rst
index 0d48929f57..940eb8d5d6 100644
--- a/doc/guides/nics/dpaa2.rst
+++ b/doc/guides/nics/dpaa2.rst
@@ -582,6 +582,12 @@ so the last valid value takes precedence.
   packets, so that user can check what is wrong with those packets.
   e.g. ``fslmc:dpni.1,drv_err_queue=1``
 
+  When the error queue is polled, packet payloads are dumped directly to
+  ``stderr`` through the common DPAA2 dump helper, preserving the original
+  titles, offsets, hexadecimal bytes, and ASCII representation, independently
+  of the DPDK log level and configured log stream.
+  Error summaries remain at the ``ERR`` log level.
+
   Error-queue parser dumps remain enabled independently of
   ``drv_rx_print_parser_result``.
 
@@ -637,6 +643,15 @@ which are lower than logging ``level``.
 Using ``pmd.net.dpaa2`` as log matching criteria, all PMD logs can be enabled
 which are lower than logging ``level``.
 
+Flow-control dumps enabled by ``DPAA2_FLOW_CONTROL_LOG`` use the
+``pmd.net.dpaa2`` log type at ``NOTICE`` level and the configured DPDK log stream.
+Use ``--log-level=pmd.net.dpaa2:notice`` and ensure the global log level permits
+``NOTICE`` messages to see these dumps.
+Each extract is logged on a separate line; key and mask bytes are
+logged in hexadecimal with up to 16 bytes per line.
+Rx error packet payload dumps retain the direct ``stderr`` behavior described
+above and are not filtered by this log level.
+
 Allowing & Blocking
 -------------------
 
diff --git a/drivers/net/dpaa2/dpaa2_flow.c b/drivers/net/dpaa2/dpaa2_flow.c
index f5752a6e0e..8c6cd489e3 100644
--- a/drivers/net/dpaa2/dpaa2_flow.c
+++ b/drivers/net/dpaa2/dpaa2_flow.c
@@ -194,7 +194,7 @@ static const struct rte_flow_item_pppoe dpaa2_flow_item_pppoe_mask = {
 #endif
 
 
-#define DPAA2_FLOW_DUMP printf
+#define DPAA2_FLOW_DUMP dpaa2_dump_print
 
 static inline void
 dpaa2_prot_field_string(uint32_t prot, uint32_t field,
@@ -320,11 +320,8 @@ dpaa2_flow_qos_extracts_log(const struct dpaa2_dev_priv *priv)
 				extract->extract.from_parse.offset,
 				extract->extract.from_parse.size);
 		}
-		DPAA2_FLOW_DUMP("%s", string);
-		if ((idx + 1) < dpkg->num_extracts)
-			DPAA2_FLOW_DUMP(" / ");
+		DPAA2_FLOW_DUMP("extract[%d]: %s\r\n", idx, string);
 	}
-	DPAA2_FLOW_DUMP("\r\n");
 }
 
 static inline void
@@ -362,18 +359,14 @@ dpaa2_flow_fs_extracts_log(const struct dpaa2_dev_priv *priv,
 				extract->extract.from_parse.offset,
 				extract->extract.from_parse.size);
 		}
-		DPAA2_FLOW_DUMP("%s", string);
-		if ((idx + 1) < dpkg->num_extracts)
-			DPAA2_FLOW_DUMP(" / ");
+		DPAA2_FLOW_DUMP("extract[%d]: %s\r\n", idx, string);
 	}
-	DPAA2_FLOW_DUMP("\r\n");
 }
 
 static inline void
 dpaa2_flow_qos_entry_log(const char *log_info,
 	const struct dpaa2_dev_flow *flow, int qos_index)
 {
-	int idx;
 	uint8_t *key, *mask;
 
 	if (!dpaa2_flow_control_log)
@@ -395,20 +388,16 @@ dpaa2_flow_qos_entry_log(const char *log_info,
 	mask = flow->qos_mask_addr;
 
 	DPAA2_FLOW_DUMP("key:\r\n");
-	for (idx = 0; idx < flow->qos_rule_size; idx++)
-		DPAA2_FLOW_DUMP("%02x ", key[idx]);
+	dpaa2_dump_hex_print(NULL, NULL, key, flow->qos_rule_size);
 
-	DPAA2_FLOW_DUMP("\r\nmask:\r\n");
-	for (idx = 0; idx < flow->qos_rule_size; idx++)
-		DPAA2_FLOW_DUMP("%02x ", mask[idx]);
-	DPAA2_FLOW_DUMP("\r\n");
+	DPAA2_FLOW_DUMP("mask:\r\n");
+	dpaa2_dump_hex_print(NULL, NULL, mask, flow->qos_rule_size);
 }
 
 static inline void
 dpaa2_flow_fs_entry_log(const char *log_info,
 	const struct dpaa2_dev_flow *flow)
 {
-	int idx;
 	uint8_t *key, *mask;
 
 	if (!dpaa2_flow_control_log)
@@ -423,13 +412,10 @@ dpaa2_flow_fs_entry_log(const char *log_info,
 	mask = flow->fs_mask_addr;
 
 	DPAA2_FLOW_DUMP("key:\r\n");
-	for (idx = 0; idx < flow->fs_rule_size; idx++)
-		DPAA2_FLOW_DUMP("%02x ", key[idx]);
+	dpaa2_dump_hex_print(NULL, NULL, key, flow->fs_rule_size);
 
-	DPAA2_FLOW_DUMP("\r\nmask:\r\n");
-	for (idx = 0; idx < flow->fs_rule_size; idx++)
-		DPAA2_FLOW_DUMP("%02x ", mask[idx]);
-	DPAA2_FLOW_DUMP("\r\n");
+	DPAA2_FLOW_DUMP("mask:\r\n");
+	dpaa2_dump_hex_print(NULL, NULL, mask, flow->fs_rule_size);
 }
 
 static int
diff --git a/drivers/net/dpaa2/dpaa2_pmd_logs.h b/drivers/net/dpaa2/dpaa2_pmd_logs.h
index d50b28a20b..438029d87b 100644
--- a/drivers/net/dpaa2/dpaa2_pmd_logs.h
+++ b/drivers/net/dpaa2/dpaa2_pmd_logs.h
@@ -10,6 +10,7 @@
 #include <string.h>
 
 #include <rte_common.h>
+#include <rte_hexdump.h>
 #include <rte_log.h>
 
 extern int dpaa2_logtype_pmd;
@@ -52,4 +53,32 @@ dpaa2_dump_print(const char *fmt, ...)
 	rte_vlog(RTE_LOG_NOTICE, dpaa2_logtype_pmd, fmt, ap);
 	va_end(ap);
 }
+
+#define DPAA2_DUMP_BYTES_PER_LINE 16
+
+/* A NULL stream selects NOTICE logging; an explicit stream bypasses logging. */
+static __rte_always_inline void
+dpaa2_dump_hex_print(FILE *f, const char *title, const void *data, uint32_t len)
+{
+	const uint8_t *buf = data;
+	char line[DPAA2_DUMP_BYTES_PER_LINE * 3 + 1];
+	uint32_t i, j;
+	int pos;
+
+	if (f) {
+		rte_hexdump(f, title, data, len);
+		return;
+	}
+
+	if (title)
+		dpaa2_dump_print("%s\n", title);
+
+	for (i = 0; i < len; i += j) {
+		pos = 0;
+		for (j = 0; j < DPAA2_DUMP_BYTES_PER_LINE && j < len - i; j++)
+			pos += snprintf(line + pos, sizeof(line) - pos, "%02x ", buf[i + j]);
+		line[pos - 1] = '\0';
+		dpaa2_dump_print("%s\n", line);
+	}
+}
 #endif /* _DPAA2_PMD_LOGS_H_ */
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index 5649a01a7d..3418ba2087 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -15,7 +15,6 @@
 #include <rte_memcpy.h>
 #include <rte_string_fns.h>
 #include <dev_driver.h>
-#include <rte_hexdump.h>
 
 #include <bus_fslmc_driver.h>
 #include <fslmc_vfio.h>
@@ -1001,7 +1000,7 @@ dpaa2_dev_free_unsent_copy(const struct qbman_fd *fd)
 }
 
 static void
-dump_err_pkts(struct dpaa2_queue *dpaa2_q)
+dpaa2_dev_rx_err_pkts_dump(struct dpaa2_queue *dpaa2_q)
 {
 	const struct dpaa2_dev_priv *priv = dpaa2_q->eth_data->dev_private;
 	/* Function receive frames for a given device and VQ */
@@ -1098,16 +1097,16 @@ dump_err_pkts(struct dpaa2_queue *dpaa2_q)
 				int i = 0;
 
 				while (seg) {
-					sprintf(title, "Payload seg[%d]", i);
-					rte_hexdump(stderr, title,
-						(char *)seg->buf_addr + seg->data_off,
+					snprintf(title, sizeof(title), "Payload seg[%d]", i);
+					dpaa2_dump_hex_print(stderr, title,
+						rte_pktmbuf_mtod(seg, const uint8_t *),
 						seg->data_len);
 					seg = seg->next;
 					i++;
 				}
 			} else {
-				rte_hexdump(stderr, "Payload",
-					(char *)mbuf->buf_addr + mbuf->data_off,
+				dpaa2_dump_hex_print(stderr, "Payload",
+					rte_pktmbuf_mtod(mbuf, const uint8_t *),
 					mbuf->data_len);
 			}
 			rte_pktmbuf_free(mbuf);
@@ -1143,7 +1142,7 @@ dpaa2_dev_prefetch_rx_common(void *queue, struct rte_mbuf **bufs,
 	q_storage = dpaa2_q->q_storage[rte_lcore_id()];
 
 	if (!by_channel && unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
-		dump_err_pkts(priv->rx_err_vq);
+		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);
 
 	if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
 		ret = dpaa2_affine_qbman_ethrx_swp();
@@ -1404,7 +1403,7 @@ dpaa2_dev_rx_common(void *queue, struct rte_mbuf **bufs, uint16_t nb_pkts,
 	 * the channel/interrupt path owns the ethrx portal, so skip it there
 	 */
 	if (!by_channel && unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
-		dump_err_pkts(priv->rx_err_vq);
+		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);
 
 	if (by_channel) {
 		if (unlikely(!DPAA2_PER_LCORE_ETHRX_DPIO)) {
-- 
2.43.0

