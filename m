Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DC9606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8Sg4F8j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvR0EqKu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7EDC14069F;
	Wed,  9 Dec 2026 12:05:57 +0100 (CET)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by mails.dpdk.org (Postfix) with ESMTPS id 3FC6340EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:32:56 +0100 (CET)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88R0Zx2100401 for <dev@dpdk.org>; Tue, 8 Dec 2026 08:32:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=F0sN0zllGGk
 F5n++KBuG+gr6NuuH9vF6l6ReMWYVamI=; b=i8Sg4F8jfAfTdkovNM7hbu2U/J8
 1yolWSTYDRg7P7czDFPgCoaSFieSZYxoqWa/8/g+fPFEQ5jQ75Q6DsrRVtaHtTNa
 68WVi8Xz6OIWoBcgsXkXnIKZHfmQb8yGY0UskfPuUH2W+XUrQTT2nwBFlfxc496Y
 MUrgm3qHsv4KAdEJIPiV5GlW8+m5jpKq4NVMIKleH3Zbml2/CXVhW2hIVD8EXS5j
 fMJR5tSOul1fv7BRogpCfWUxPHrdOld7rpQeT42zkkHZY0KyP6VrQDHYAmdUNfEQ
 7wxwEZBH+Se0lypjei+UtfjWj5qUDtZxiykJfzOqJmYru7SlMzOmi+0Zpdw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4g0tp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 08:32:54 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869accaac2so567433eec.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796718774; x=1797323574; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F0sN0zllGGkF5n++KBuG+gr6NuuH9vF6l6ReMWYVamI=;
 b=hvR0EqKuGnhLi1gdWEFmC9znqhNtymr5AP/6EYngjHCicqaC+Ok3KiIVlL8j+uHaV4
 zZOKLdDJMulKG2+982uMLL4Qz/cvh67SpXwU+ByFb8ePOiauZoDz+dwTod54AKuy2iPc
 SPOERWnFFqMtnbnLLqnMOLvUKDjKStkXwXrorB6p6G9tcBEOjOXkuaWZjJtFewLhu7Xc
 AFtqRNmd17bsPd9mqvuI1jOB3dtpOXPtj+3vpL9w0O82enb9rm0HpzrnZ1gxJ7qeJu/m
 NBP63yNeS9EuoaYBxhq707EyLk6ps9GjnK4azKlh3OE1q56+w6y2J0D8NzPSmAKj5Kw8
 nv9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718774; x=1797323574;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F0sN0zllGGkF5n++KBuG+gr6NuuH9vF6l6ReMWYVamI=;
 b=b/k75VgnTid530WafqNXAmpcQWlJwXbi76HB8SkEIf10phWWPvXini1sSNcO13K4w7
 tVeMYlKswGn3bB/aGEbvsVfY3wJwHFeIJ7bviPjOiyHEVXxwKzepjWiyI3k3t/siZiWr
 wRgSRAF8eE9Y4iQKTHrGnGvWtJ+Guk1Ud/6A/wwEnwFrg2qAkQ6U3iJ+Vf9+OqxlMv2U
 0T6IiJ7dVuvziW6YCzrY/GG5lOxSyNzg5qETXTybM49jhWeIj0WzbLVry5aZXNxLSXji
 7QwNgPzw/YCdn+GShbOWiypCzbIqAdrm+oygVBc8GmqbIiN5tLMBhLoWGTdyomngFibX
 hT4g==
X-Gm-Message-State: AB4q+uE1B9ZThMnepk4oTmfXIRnzp2OX4uxOXMcPJ4o0OI6s04nit+mm
 /q1H4eoywNV2QHzRJaYOpmNVWmIvMMXBAfe3gqxvgvUV+Eos0Avq7ixEDpQAaOqwDLjxYl55Msn
 9g61yzrF8ps4lNUvtIHPa74RWvlF0+tHNUBrztl9vHrCQp3H+dQIqfA==
X-Gm-Gg: AZFdTZelj6Cp9wOqmti3+3d5BZCxvE26VDsz7YYDZvdDTx26AIGu6+UCalBZOgqYUeJ
 snxMc6kz24jkbcvo1hxLvExZiJJH4xWfNVLGrePmdOYn61uFXu1HxdhXpyFjMXs0gB/5aGLFGWN
 6/L8ncrsQWvLFTUYkOxcUcy+fda1NhkjoHKsXSo6XW4QsfySguhG+sJ+sei6wZonyJQe5a8/ryO
 Egmji31wjAhee4GQ/efQXRW/NkV8vsvIvudyKpHhxgAn7TJlIlhxVuzLkAIDAvoKEknnhqZTW5c
 4OiBOKEB9u7IsBcPHfVx7GyiyuPBbaoJ68UsADFSNxHDVot6IWIyRsDtLtStKCFjyzCOGU6b8Ld
 6qT8VAK8DtSRNe1BBtazZvyaNT6S9iEnP07XMfMVSzzW2UPCnckYLT1+BUYmuz3CLlm5L0IE=
X-Received: by 2002:a05:7300:10a:b0:386:a10b:f709 with SMTP id
 5a478bee46e88-389ac05e1b7mr2234206eec.21.1796718773273; 
 Tue, 08 Dec 2026 00:32:53 -0800 (PST)
X-Received: by 2002:a05:7300:10a:b0:386:a10b:f709 with SMTP id
 5a478bee46e88-389ac05e1b7mr2234175eec.21.1796718772340; 
 Tue, 08 Dec 2026 00:32:52 -0800 (PST)
Received: from hu-pkiran-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd32sm48045702eec.9.2026.12.08.00.32.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:32:51 -0800 (PST)
From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
X-Google-Original-From: Kiran Patchala <pkiran@qti.qualcomm.com>
To: dev@dpdk.org
Cc: Kiran Patchala <kiran.patchala@oss.qualcomm.com>,
 Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Subject: [PATCH v2 1/5] net/qcom_ethqos: add skeleton for new PMD
Date: Tue,  8 Dec 2026 14:02:34 +0530
Message-Id: <20261208083238.1127320-2-pkiran@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX9e1ugQtUWzrB
 LazH6YHAnHzsPqP13xPZ1YyeK6Pw6CFErcBkfpEvVCHJMYclbOVEBiFnyl5lUadu949YVXlq0ek
 W6fs1rDPlRxTABClCIyVYrEjmEF+RZw=
X-Proofpoint-ORIG-GUID: 0P2Zgbs1cAMyV_rpRJCfcAanUrSmJrh9
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17c0b6 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=YYF7fsvRAAAA:8 a=n9Sqmae0AAAA:8 a=UgmFQtdPLH83IKtb-agA:9
 a=scEy_gLbYbu1JhEsrz4S:22 a=A1P4WKtVarNJ2X4oDzNE:22 a=UmAUUZEt6-oIqEbegvw9:22
X-Proofpoint-GUID: 0P2Zgbs1cAMyV_rpRJCfcAanUrSmJrh9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXzG6ltYV1x5q9
 tyngzQ5yWHN/NKY8QgX90lGX1N7JwOL03enLREuurnfIVNLaY3qqSdmcq/35z5xUZtV/y03TsGu
 ZdOgixlNn7TxIDn5f4AhapMxb4BYIMNCsmW/Vc5V6tHfhk5EE7C8FDKxv4zh3FDVAAP3ljtJuRU
 VncuxA0xqvSy4UR5Nr7fI4rTGzSfwcJKgr5C6UikYP58hcusc+9YcylPUnj2TTVMQMgpkbXgHIQ
 LAhrsiIuN2rdquLHdxBYGMCSkT6PE5uK3eYIXwVd4Yh3IngMRYnd/15Z3ytI/j3NGu9nnZf4Sbr
 15et4tX6cJv6t3cuXfb2KpSJq22g25c3xVMil6KdJzGx6J3qIA4nzf1pPDrCm+7SyrKyIGlDP6x
 39l7yBJ2QN6EgEyD6XNvqiNctWMWBcXY2Kn52yEdZjjo112U6uBKLKjAvegPcGl+SzMPKziUBK7
 z55jtmehvm0MlGJicoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:05:56 +0100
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

From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>

Add the skeleton of a poll-mode driver for the Synopsys DesignWare Cores
Enhanced Quality-of-Service (DWC EQoS / GMAC4, "stmmac") Ethernet MAC.

The device is enumerated by the platform bus and bound to vfio-platform.
The kernel recovery driver handles clock and PHY reset before the PMD
takes over.

This patch adds the build files, the register and descriptor
definitions, the platform probe and remove, and the dev_configure, dev_close and
dev_infos_get ops. The DMA/MTL register layout (EMAC v4) and the PHY MDIO
address are fixed in the driver. The device DMA is not
cache-coherent and needs DC CVAC/CIVAC cache maintenance, so the
driver is built for 64-bit Arm Linux only.

Limitations:
 - Single DMA channel (queue 0 only); no multi-queue support.
 - Single-segment mbufs; scatter-gather, TSO and jumbo frames are not
   supported.
 - Tested on arm64 only.

Co-developed-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
---
 MAINTAINERS                             |   6 +
 drivers/net/meson.build                 |   1 +
 drivers/net/qcom_ethqos/ethqos.h        |  81 +++++++
 drivers/net/qcom_ethqos/ethqos_ethdev.c | 282 ++++++++++++++++++++++
 drivers/net/qcom_ethqos/ethqos_logs.h   |  25 ++
 drivers/net/qcom_ethqos/ethqos_regs.h   | 298 ++++++++++++++++++++++++
 drivers/net/qcom_ethqos/meson.build     |  14 ++
 7 files changed, 707 insertions(+)
 create mode 100644 drivers/net/qcom_ethqos/ethqos.h
 create mode 100644 drivers/net/qcom_ethqos/ethqos_ethdev.c
 create mode 100644 drivers/net/qcom_ethqos/ethqos_logs.h
 create mode 100644 drivers/net/qcom_ethqos/ethqos_regs.h
 create mode 100644 drivers/net/qcom_ethqos/meson.build

diff --git a/MAINTAINERS b/MAINTAINERS
index 096232e5d3..da4eae9f23 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1031,6 +1031,12 @@ F: drivers/net/nbl/
 F: doc/guides/nics/nbl.rst
 F: doc/guides/nics/features/nbl.ini
 
+Qualcomm ethqos - EXPERIMENTAL
+M: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
+F: drivers/net/qcom_ethqos/
+F: doc/guides/nics/qcom_ethqos.rst
+F: doc/guides/nics/features/qcom_ethqos.ini
+
 Realtek r8169
 M: Howard Wang <howard_wang@realsil.com.cn>
 M: Chunhao Lin <hau@realtek.com>
diff --git a/drivers/net/meson.build b/drivers/net/meson.build
index 4e8ccb945f..899869426b 100644
--- a/drivers/net/meson.build
+++ b/drivers/net/meson.build
@@ -52,6 +52,7 @@ drivers = [
         'octeon_ep',
         'pcap',
         'pfe',
+        'qcom_ethqos',
         'qede',
         'r8169',
         'ring',
diff --git a/drivers/net/qcom_ethqos/ethqos.h b/drivers/net/qcom_ethqos/ethqos.h
new file mode 100644
index 0000000000..58fb6a53fb
--- /dev/null
+++ b/drivers/net/qcom_ethqos/ethqos.h
@@ -0,0 +1,81 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 Qualcomm Technologies, Inc.
+ */
+
+#ifndef _ETHQOS_H_
+#define _ETHQOS_H_
+
+#include <stdint.h>
+
+#include <rte_ether.h>
+#include <rte_ethdev.h>
+#include <rte_mempool.h>
+#include <rte_mbuf.h>
+
+#include "ethqos_regs.h"
+
+#define ETHQOS_MAX_Q			1
+
+#define ETHQOS_DEFAULT_RING_SIZE	256
+#define ETHQOS_MAX_RING_SIZE		1024	/* Linux DMA_MAX_RX/TX_SIZE */
+
+/*
+ * Descriptor overlay: raw 32-bit words, interpreted through the bit macros
+ * in ethqos_regs.h, as the kernel driver does for the GMAC4 normal descriptor.
+ */
+struct ethqos_desc {
+	uint32_t des[4];
+};
+
+struct ethqos_tx_queue {
+	struct ethqos_desc	*tx_ring;
+	uint64_t		tx_ring_iova;
+	struct rte_mbuf		**sw_ring;
+	uint16_t		nb_desc;
+	uint16_t		tx_tail;	/* next slot to fill */
+	uint16_t		tx_free;	/* next slot to reclaim */
+	uint16_t		queue_id;
+	uint16_t		port_id;
+	void			*chan_base;	/* mac_base + DMA chan(0) offset */
+	const struct rte_memzone *mz;
+	uint64_t		tx_packets;
+	uint64_t		tx_bytes;
+	uint64_t		tx_errors;	/* TDES3 ES seen on reclaim */
+	uint64_t		tx_ring_full;	/* burst stopped: no free slot */
+};
+
+struct ethqos_rx_queue {
+	struct ethqos_desc	*rx_ring;
+	uint64_t		rx_ring_iova;
+	struct rte_mbuf		**sw_ring;
+	uint16_t		nb_desc;
+	uint16_t		rx_tail;	/* next slot to check */
+	uint16_t		rx_refill;	/* next slot to refill */
+	uint16_t		queue_id;
+	uint16_t		port_id;
+	struct rte_mempool	*mb_pool;
+	void			*chan_base;	/* mac_base + DMA chan(0) offset */
+	const struct rte_memzone *mz;
+	uint64_t		rx_packets;
+	uint64_t		rx_bytes;
+	uint64_t		rx_errors;
+	uint64_t		rx_nombuf;
+};
+
+struct ethqos_priv {
+	void			*mac_base;	/* resource[0]: MAC/MTL/DMA block */
+	void			*rgmii_base;	/* resource[1]: RGMII IO macro (NULL if absent) */
+	struct ethqos_chan_addrs chan_addrs;
+
+	struct ethqos_tx_queue	*txq[ETHQOS_MAX_Q];
+	struct ethqos_rx_queue	*rxq[ETHQOS_MAX_Q];
+
+	struct rte_ether_addr	mac_addr;
+
+	int			link_up;
+	uint32_t		link_speed;
+
+	struct rte_eth_stats	stats;
+};
+
+#endif /* _ETHQOS_H_ */
diff --git a/drivers/net/qcom_ethqos/ethqos_ethdev.c b/drivers/net/qcom_ethqos/ethqos_ethdev.c
new file mode 100644
index 0000000000..73d07f324f
--- /dev/null
+++ b/drivers/net/qcom_ethqos/ethqos_ethdev.c
@@ -0,0 +1,282 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 Qualcomm Technologies, Inc.
+ *
+ * DPDK poll-mode driver for the Synopsys DWC EQoS (GMAC4, "stmmac") MAC as
+ * integrated on Qualcomm SoCs (RGMII IO macro, DP83867 PHY).
+ *
+ * Scope:
+ *   - DMA channel 0 with one TX and one RX queue.
+ *   - Polling only: the platform bus has no interrupt support, so TX and RX
+ *     completion and link state are polled.
+ *   - Single-segment mbufs only; no TSO, PTP, or secondary process support.
+ *   - Link state from the DP83867 PHY (BMSR and PHYSTS), using generic
+ *     IEEE 802.3 clause-22 MDIO.
+ *   - The RGMII IO macro and the DP83867 RGMII delays are configured here.
+ *     The kernel recovery driver handles the clocks and the PHY reset.
+ */
+
+#include <stdlib.h>
+#include <string.h>
+
+#include <bus_platform_driver.h>
+#include <ethdev_driver.h>
+#include <rte_common.h>
+#include <rte_cycles.h>
+#include <rte_eal.h>
+#include <rte_ethdev.h>
+#include <rte_io.h>
+#include <rte_malloc.h>
+#include <rte_memory.h>
+
+#include "ethqos.h"
+#include "ethqos_regs.h"
+#include "ethqos_logs.h"
+
+RTE_LOG_REGISTER_DEFAULT(ethqos_logtype_pmd, NOTICE);
+
+#define ETHQOS_DRIVER_NAME		net_qcom_ethqos
+
+/* Shikra EVK PHY (DP83867) MDIO address */
+#define ETHQOS_MDIO_ADDR	7
+
+#define ETHQOS_DMA_RESET_POLL_US	1000
+#define ETHQOS_DMA_RESET_POLLS		1000	/* 1 s in total, as dwmac4_dma_reset() */
+
+#define ETHQOS_DMA_PBL			32
+#define ETHQOS_DMA_PBL_SHIFT		16
+#define ETHQOS_DMA_PBL_MASK		(0x3fu << ETHQOS_DMA_PBL_SHIFT)
+
+/* MTL RX/TX queue FIFO size fields (see ethqos_mtl_init) */
+#define ETHQOS_ACTIVE_QUEUES		1
+
+/* Qualcomm RGMII IO macro and SDCC registers (offsets within the rgmii resource) */
+#define RGMII_IO_MACRO_CONFIG		0x00
+#define RGMII_IO_MACRO_CONFIG2		0x1c
+#define SDCC_HC_REG_DLL_CONFIG		0x04
+#define SDCC_USR_CTL			0x18
+
+#define RGMII_CONFIG_FUNC_CLK_EN	RTE_BIT32(30)
+#define RGMII_CFG_DDR_MODE		RTE_BIT32(0)
+#define RGMII_CFG_PROG_SWAP		RTE_BIT32(1)
+#define RGMII_CFG_LOOPBACK_EN		RTE_BIT32(2)
+#define RGMII_CFG_BYPASS_TX_ID_EN	RTE_BIT32(3)
+#define RGMII_CFG_POS_NEG_DATA_SEL	RTE_BIT32(23)
+#define RGMII_CFG2_TX_TO_RX_LOOPBACK	RTE_BIT32(13)
+#define RGMII_CFG2_RSVD_CONFIG15	(0x7fffu << 17)
+#define RGMII_CFG2_RX_PROG_SWAP		RTE_BIT32(7)
+#define RGMII_CFG2_DATA_DIV_CLK_SEL	RTE_BIT32(6)
+#define RGMII_CFG2_TX_PHASE_SHIFT_EN	RTE_BIT32(5)
+#define SDCC_DLL_CONFIG_PDN		RTE_BIT32(29)
+#define SDCC_USR_CTL_DDR_BYPASS		RTE_BIT32(30)
+
+/* DP83867 RGMII internal delays, set through the MMD indirect registers */
+#define MII_PHYSID1			0x02
+#define MII_PHYSID2			0x03
+#define MII_REGCR			0x0d
+#define MII_ADDAR			0x0e
+#define MII_REGCR_ADDR			0x001f
+#define MII_REGCR_DATA			0x401f
+#define DP83867_RGMIICTL		0x0032
+#define DP83867_RGMIIDCTL		0x0086
+#define DP83867_RGMII_TX_CLK_DELAY_EN	RTE_BIT32(1)
+#define DP83867_RGMII_RX_CLK_DELAY_EN	RTE_BIT32(0)
+#define DP83867_RGMIIDCTL_2_00_NS	0x7
+#define DP83867_PHYCTRL			0x10
+#define DP83867_PHY_ID			0x2000a231
+
+static uint64_t dev_rx_offloads_sup = RTE_ETH_RX_OFFLOAD_IPV4_CKSUM;
+static uint64_t dev_tx_offloads_sup = RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
+				      RTE_ETH_TX_OFFLOAD_TCP_CKSUM |
+				      RTE_ETH_TX_OFFLOAD_UDP_CKSUM;
+
+static int
+ethqos_eth_configure(struct rte_eth_dev *dev)
+{
+	RTE_SET_USED(dev);
+	return 0;
+}
+
+static int
+ethqos_eth_close(struct rte_eth_dev *dev)
+{
+	RTE_SET_USED(dev);
+
+	return 0;
+}
+
+static int
+ethqos_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
+{
+	RTE_SET_USED(dev);
+
+	dev_info->max_rx_queues = ETHQOS_MAX_Q;
+	dev_info->max_tx_queues = ETHQOS_MAX_Q;
+	dev_info->min_rx_bufsize = RTE_ETHER_MIN_LEN;
+	dev_info->max_rx_pktlen = RTE_ETHER_MAX_LEN;
+	dev_info->rx_offload_capa = dev_rx_offloads_sup;
+	dev_info->tx_offload_capa = dev_tx_offloads_sup;
+
+	/*
+	 * Ring sizes follow the Linux limits (64..1024). Sizes must be a
+	 * multiple of 4, one descriptor cache line. One segment per packet.
+	 */
+	dev_info->rx_desc_lim = (struct rte_eth_desc_lim) {
+		.nb_max = ETHQOS_MAX_RING_SIZE,
+		.nb_min = 64,
+		.nb_align = 4,
+		.nb_seg_max = 1,
+		.nb_mtu_seg_max = 1,
+	};
+	dev_info->tx_desc_lim = dev_info->rx_desc_lim;
+	dev_info->default_rxportconf.ring_size = ETHQOS_MAX_RING_SIZE;
+	dev_info->default_txportconf.ring_size = ETHQOS_MAX_RING_SIZE;
+
+	return 0;
+}
+
+static const struct eth_dev_ops ethqos_eth_ops = {
+	.dev_configure		= ethqos_eth_configure,
+	.dev_close		= ethqos_eth_close,
+	.dev_infos_get		= ethqos_dev_infos_get,
+};
+
+/*
+ * Address width the DMA can drive, from HW_FEATURE1 ADDR64. The descriptors
+ * and the EAME bus setup carry the high address bits, but the device cannot
+ * reach IOVAs wider than this. With vfio-platform in IOVA-as-VA mode the
+ * IOVAs can be wider, so check the memory the EAL provides against it.
+ */
+static unsigned int
+ethqos_dma_addr_bits(void *mac_base)
+{
+	uint32_t hwf1 = rte_read32((uint8_t *)mac_base + GMAC_HW_FEATURE1);
+
+	switch ((hwf1 >> GMAC_HWF1_ADDR64_SHIFT) & GMAC_HWF1_ADDR64_MASK) {
+	case 1:
+		return 40;
+	case 2:
+		return 48;
+	default:
+		return 32;
+	}
+}
+
+/*
+ * Keep the RGMII IO macro clock enabled. Without FUNC_CLK_EN the DMA reset
+ * can time out because the PHY clock is missing.
+ */
+static void
+ethqos_rgmii_func_clk_en(struct ethqos_priv *priv)
+{
+	void *reg;
+
+	if (priv->rgmii_base == NULL) {
+		ETHQOS_PMD_WARN("RGMII region not mapped, FUNC_CLK_EN not set");
+		return;
+	}
+	reg = (uint8_t *)priv->rgmii_base + RGMII_IO_MACRO_CONFIG;
+	rte_write32(rte_read32(reg) | RGMII_CONFIG_FUNC_CLK_EN, reg);
+}
+
+static int
+ethqos_platform_probe(struct rte_platform_device *pdev)
+{
+	struct rte_eth_dev *dev;
+	struct ethqos_priv *priv;
+	unsigned int dma_bits;
+	unsigned int i;
+
+	if (pdev->num_resource < 1 || pdev->resource[0].mem.addr == NULL) {
+		ETHQOS_PMD_ERR("probe failed: no MMIO resource[0] (MAC/DMA/MTL block)");
+		return -EINVAL;
+	}
+
+	/* a secondary process cannot allocate the port: say so instead of -ENOMEM */
+	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
+		ETHQOS_PMD_ERR("probe failed: secondary processes are not supported");
+		return -ENOTSUP;
+	}
+
+	dev = rte_eth_dev_allocate(pdev->device.name);
+	if (dev == NULL) {
+		ETHQOS_PMD_ERR("probe failed: rte_eth_dev_allocate() returned NULL for %s",
+			       pdev->device.name);
+		return -ENOMEM;
+	}
+	dev->device = &pdev->device;
+
+	priv = rte_zmalloc_socket(NULL, sizeof(*priv), RTE_CACHE_LINE_SIZE,
+				  dev->data->numa_node);
+	if (priv == NULL) {
+		ETHQOS_PMD_ERR("probe failed: unable to allocate ethqos_priv for %s",
+			       pdev->device.name);
+		rte_eth_dev_release_port(dev);
+		return -ENOMEM;
+	}
+	dev->data->dev_private = priv;
+
+	priv->mac_base = pdev->resource[0].mem.addr;
+	/* DT reg-names = "stmmaceth", "rgmii": resource[1] is the RGMII IO macro */
+	if (pdev->num_resource > 1)
+		priv->rgmii_base = pdev->resource[1].mem.addr;
+
+	/* the MAC registers need the RGMII clock */
+	ethqos_rgmii_func_clk_en(priv);
+	dma_bits = ethqos_dma_addr_bits(priv->mac_base);
+	if (rte_mem_check_dma_mask(dma_bits) != 0) {
+		ETHQOS_PMD_ERR("probe failed: memory is not addressable by the %u-bit DMA",
+			       dma_bits);
+		/* rte_eth_dev_release_port() frees dev_private */
+		rte_eth_dev_release_port(dev);
+		return -ENOTSUP;
+	}
+
+	/* DMA/MTL channel layout of the EMAC v4 (emac_v4_0_0_data in the Linux driver) */
+	{
+		struct ethqos_chan_addrs ge3 = ETHQOS_CHAN_ADDRS_EMAC_GE3_INIT;
+
+		priv->chan_addrs = ge3;
+	}
+
+	dev->data->mac_addrs = rte_zmalloc(NULL, RTE_ETHER_ADDR_LEN, 0);
+	if (dev->data->mac_addrs == NULL) {
+		ETHQOS_PMD_ERR("probe failed: unable to allocate mac_addrs for %s",
+			       pdev->device.name);
+		rte_free(priv);
+		rte_eth_dev_release_port(dev);
+		return -ENOMEM;
+	}
+	for (i = 0; i < RTE_ETHER_ADDR_LEN; i++)
+		dev->data->mac_addrs[0].addr_bytes[i] = 0x02;
+	rte_ether_addr_copy(&dev->data->mac_addrs[0], &priv->mac_addr);
+
+	dev->dev_ops = &ethqos_eth_ops;
+
+	rte_eth_dev_probing_finish(dev);
+
+	return 0;
+}
+
+static int
+ethqos_platform_remove(struct rte_platform_device *pdev)
+{
+	struct rte_eth_dev *dev;
+
+	dev = rte_eth_dev_allocated(pdev->device.name);
+	if (dev == NULL)
+		return 0;
+
+	ethqos_eth_close(dev);
+	rte_free(dev->data->dev_private);
+	rte_eth_dev_release_port(dev);
+
+	return 0;
+}
+
+static struct rte_platform_driver ethqos_platform_drv = {
+	.probe = ethqos_platform_probe,
+	.remove = ethqos_platform_remove,
+};
+
+RTE_PMD_REGISTER_PLATFORM(ETHQOS_DRIVER_NAME, ethqos_platform_drv);
+RTE_PMD_REGISTER_KMOD_DEP(ETHQOS_DRIVER_NAME, "vfio-platform");
diff --git a/drivers/net/qcom_ethqos/ethqos_logs.h b/drivers/net/qcom_ethqos/ethqos_logs.h
new file mode 100644
index 0000000000..6748240227
--- /dev/null
+++ b/drivers/net/qcom_ethqos/ethqos_logs.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 Qualcomm Technologies, Inc.
+ */
+
+#ifndef _ETHQOS_LOGS_H_
+#define _ETHQOS_LOGS_H_
+
+#include <rte_log.h>
+
+extern int ethqos_logtype_pmd;
+#define RTE_LOGTYPE_ETHQOS_NET ethqos_logtype_pmd
+
+#define ETHQOS_PMD_LOG(level, ...) \
+	RTE_LOG_LINE_PREFIX(level, ETHQOS_NET, "%s()", __func__, __VA_ARGS__)
+
+#define ETHQOS_PMD_DEBUG(fmt, ...) \
+	ETHQOS_PMD_LOG(DEBUG, fmt, ## __VA_ARGS__)
+#define ETHQOS_PMD_ERR(fmt, ...) \
+	ETHQOS_PMD_LOG(ERR, fmt, ## __VA_ARGS__)
+#define ETHQOS_PMD_INFO(fmt, ...) \
+	ETHQOS_PMD_LOG(INFO, fmt, ## __VA_ARGS__)
+#define ETHQOS_PMD_WARN(fmt, ...) \
+	ETHQOS_PMD_LOG(WARNING, fmt, ## __VA_ARGS__)
+
+#endif /* _ETHQOS_LOGS_H_ */
diff --git a/drivers/net/qcom_ethqos/ethqos_regs.h b/drivers/net/qcom_ethqos/ethqos_regs.h
new file mode 100644
index 0000000000..a1882acd3a
--- /dev/null
+++ b/drivers/net/qcom_ethqos/ethqos_regs.h
@@ -0,0 +1,298 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright 2026 Qualcomm Technologies, Inc.
+ */
+
+#ifndef _ETHQOS_REGS_H_
+#define _ETHQOS_REGS_H_
+
+#include <stdint.h>
+#include <rte_bitops.h>
+#include <rte_common.h>
+#include <rte_io.h>
+
+/*
+ * Register and bitfield definitions for the Synopsys DWC EQoS GMAC4 core
+ * ("stmmac" / "dwmac4" in the Linux driver family). Offsets and bit positions
+ * follow drivers/net/ethernet/stmicro/stmmac/{dwmac4.h, dwmac4_dma.h,
+ * dwmac4_descs.h, descs.h, stmmac_mdio.c, dwmac4_core.c}.
+ */
+
+/*
+ * Per-channel DMA/MTL register base and stride. The EMAC v4 layout uses a
+ * 0x1000 stride.
+ */
+struct ethqos_chan_addrs {
+	uint32_t dma_chan_base;
+	uint32_t dma_chan_stride;
+	uint32_t mtl_chan_base;
+	uint32_t mtl_chan_stride;
+};
+
+/* ---------------------------------------------------------------- */
+/* MAC registers                                                     */
+/* ---------------------------------------------------------------- */
+
+#define GMAC_CONFIG			0x00000000
+#define GMAC_PACKET_FILTER		0x00000008
+#define GMAC_HW_FEATURE1		0x00000120
+#define GMAC_MDIO_ADDR			0x00000200
+#define GMAC_MDIO_DATA			0x00000204
+#define GMAC_RXQ_CTRL0			0x000000a0
+#define GMAC_ADDR_HIGH(reg)		(0x300 + (reg) * 8)
+#define GMAC_ADDR_LOW(reg)		(0x304 + (reg) * 8)
+
+/* GMAC_CONFIG bits */
+#define GMAC_CONFIG_IPC			RTE_BIT32(27)
+#define GMAC_CONFIG_ACS			RTE_BIT32(20)
+#define GMAC_CONFIG_TE			RTE_BIT32(1)
+#define GMAC_CONFIG_RE			RTE_BIT32(0)
+
+/* GMAC_PACKET_FILTER bits */
+#define GMAC_PACKET_FILTER_PR		RTE_BIT32(0)
+
+/* GMAC_HW_FEATURE1: DMA address width and RX/TX FIFO size encodings */
+#define GMAC_HWF1_ADDR64_SHIFT		14		/* [15:14]: 0 = 32, 1 = 40, 2 = 48 bit */
+#define GMAC_HWF1_ADDR64_MASK		0x3u
+#define GMAC_HWF1_RXFIFOSIZE_MASK	0x1fu		/* [4:0]  */
+#define GMAC_HWF1_TXFIFOSIZE_SHIFT	6		/* [10:6] */
+#define GMAC_HWF1_TXFIFOSIZE_MASK	0x1fu
+
+/* ---------------------------------------------------------------- */
+/* MTL registers                                                     */
+/* ---------------------------------------------------------------- */
+
+#define MTL_CHAN_BASE_ADDR		0x00000d00
+#define MTL_CHAN_BASE_OFFSET		0x40
+#define MTL_RXQ_DMA_MAP0		0x00000c30
+
+static inline uint32_t
+ethqos_mtl_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
+{
+	if (addrs != NULL)
+		return addrs->mtl_chan_base + x * addrs->mtl_chan_stride;
+	return MTL_CHAN_BASE_ADDR + x * MTL_CHAN_BASE_OFFSET;
+}
+
+#define MTL_CHAN_TX_OP_MODE(addrs, x) \
+	(ethqos_mtl_chan_base((addrs), (x)))
+#define MTL_CHAN_RX_OP_MODE(addrs, x) \
+	(ethqos_mtl_chan_base((addrs), (x)) + 0x30)
+
+#define MTL_OP_MODE_TSF			RTE_BIT32(1)
+#define MTL_OP_MODE_TXQEN		RTE_BIT32(3)
+#define MTL_OP_MODE_TXQEN_MASK		(0x3u << 2)
+#define MTL_OP_MODE_RSF			RTE_BIT32(5)
+#define MTL_OP_MODE_TQS_MASK		(0x1ffu << 16)
+#define MTL_OP_MODE_TQS_SHIFT		16
+#define MTL_OP_MODE_RQS_MASK		(0x3ffu << 20)
+#define MTL_OP_MODE_RQS_SHIFT		20
+
+/* ---------------------------------------------------------------- */
+/* DMA registers                                                     */
+/* ---------------------------------------------------------------- */
+
+#define DMA_BUS_MODE			0x00001000
+#define DMA_SYS_BUS_MODE		0x00001004
+#define DMA_AXI_BUS_MODE		0x00001028
+
+#define DMA_BUS_MODE_SFT_RESET		RTE_BIT32(0)
+
+/* DMA_SYS_BUS_MODE bits */
+#define DMA_SYS_BUS_MB			RTE_BIT32(14)
+#define DMA_SYS_BUS_AAL			RTE_BIT32(12)
+#define DMA_SYS_BUS_EAME		RTE_BIT32(11)
+#define DMA_SYS_BUS_FB			RTE_BIT32(0)
+
+/* DMA_AXI_BUS_MODE bits */
+#define DMA_AXI_WR_OSR_LMT		(0xfu << 24)
+#define DMA_AXI_WR_OSR_LMT_SHIFT	24
+#define DMA_AXI_RD_OSR_LMT		(0xfu << 16)
+#define DMA_AXI_RD_OSR_LMT_SHIFT	16
+#define DMA_AXI_BLEN16			RTE_BIT32(3)
+#define DMA_AXI_OSR_MAX			0xf
+
+/* Per-channel DMA registers */
+#define DMA_CHAN_BASE_ADDR		0x00001100
+#define DMA_CHAN_BASE_OFFSET		0x80
+
+static inline uint32_t
+ethqos_dma_chan_base(const struct ethqos_chan_addrs *addrs, uint32_t x)
+{
+	if (addrs != NULL)
+		return addrs->dma_chan_base + x * addrs->dma_chan_stride;
+	return DMA_CHAN_BASE_ADDR + x * DMA_CHAN_BASE_OFFSET;
+}
+
+/*
+ * Offsets relative to a resolved per-channel base (chan_base already holds
+ * mac_base + ethqos_dma_chan_base(addrs, 0)).
+ */
+#define DMA_CHAN_OFF_CONTROL		0x00
+#define DMA_CHAN_OFF_TX_CONTROL		0x04
+#define DMA_CHAN_OFF_RX_CONTROL		0x08
+#define DMA_CHAN_OFF_TX_BASE_ADDR_HI	0x10
+#define DMA_CHAN_OFF_TX_BASE_ADDR	0x14
+#define DMA_CHAN_OFF_RX_BASE_ADDR_HI	0x18
+#define DMA_CHAN_OFF_RX_BASE_ADDR	0x1c
+#define DMA_CHAN_OFF_RX_END_ADDR_HI	0x24
+#define DMA_CHAN_OFF_TX_END_ADDR	0x20
+#define DMA_CHAN_OFF_RX_END_ADDR	0x28
+#define DMA_CHAN_OFF_TX_RING_LEN	0x2c
+#define DMA_CHAN_OFF_RX_RING_LEN	0x30
+#define DMA_CHAN_OFF_CURTXD		0x44
+#define DMA_CHAN_OFF_STATUS		0x60
+
+#define DMA_CHAN_TX_CONTROL_OSP		RTE_BIT32(4)
+
+/* DMA_CHAN_CONTROL / TX / RX control bits */
+#define DMA_CONTROL_PBLX8		RTE_BIT32(16)
+#define DMA_CONTROL_ST			RTE_BIT32(0)
+#define DMA_CONTROL_RPF			RTE_BIT32(31)
+#define DMA_CONTROL_SR			RTE_BIT32(0)
+#define DMA_CONTROL_PBL_SHIFT		16
+#define DMA_CONTROL_PBL_MASK		(0x3fu << DMA_CONTROL_PBL_SHIFT)
+#define DMA_CONTROL_RBSZ_SHIFT		1
+#define DMA_CONTROL_RBSZ_MASK		(0x3fffu << DMA_CONTROL_RBSZ_SHIFT)
+
+/* DMA_CHAN_STATUS bits */
+#define DMA_CHAN_STATUS_TI		RTE_BIT32(0)
+#define DMA_CHAN_STATUS_RI		RTE_BIT32(6)
+#define DMA_CHAN_STATUS_RBU		RTE_BIT32(7)
+
+/*
+ * The Shikra EMAC is not DMA-coherent: CPU writes to descriptors must be
+ * cleaned to the point of coherency before the DMA reads them, and lines must
+ * be invalidated before the CPU reads DMA write-back.
+ */
+#define ETHQOS_CACHE_LINE		64
+/* 16-byte descriptors, four per cache line; the ring base is 64-byte aligned */
+#define ETHQOS_DESCS_PER_LINE		(ETHQOS_CACHE_LINE / 16)
+
+/*
+ * Cache maintenance for a non-coherent DMA (arm64 only, see meson.build).
+ * Clean writes CPU-written lines back so the DMA reads them; flush also
+ * discards CPU copies before the CPU reads DMA write-back. dsb orders the
+ * maintenance before the DMA sees it.
+ */
+static inline void
+ethqos_dcache_clean(const void *addr, size_t len)
+{
+	uintptr_t p = (uintptr_t)addr & ~(uintptr_t)(ETHQOS_CACHE_LINE - 1);
+	uintptr_t end = (uintptr_t)addr + len;
+
+	for (; p < end; p += ETHQOS_CACHE_LINE)
+		asm volatile("dc cvac, %0" : : "r"(p) : "memory");
+	asm volatile("dsb sy" : : : "memory");
+}
+
+static inline void
+ethqos_dcache_flush(const void *addr, size_t len)
+{
+	uintptr_t p = (uintptr_t)addr & ~(uintptr_t)(ETHQOS_CACHE_LINE - 1);
+	uintptr_t end = (uintptr_t)addr + len;
+
+	for (; p < end; p += ETHQOS_CACHE_LINE)
+		asm volatile("dc civac, %0" : : "r"(p) : "memory");
+	asm volatile("dsb sy" : : : "memory");
+}
+
+static inline void
+ethqos_dcache_inval_line(const void *addr)
+{
+	asm volatile("dc civac, %0" : : "r"(addr) : "memory");
+	rte_io_rmb();
+}
+
+/* ---------------------------------------------------------------- */
+/* TX descriptor bits                                                */
+/* ---------------------------------------------------------------- */
+
+/* TDES2 (read format) */
+#define TDES2_BUFFER1_SIZE_MASK		0x3fffu
+#define TDES2_INTERRUPT_ON_COMPLETION	RTE_BIT32(31)
+
+/* TDES3 (read format) */
+#define TDES3_PACKET_SIZE_MASK		0x7fffu
+#define TDES3_CHECKSUM_INSERTION_MASK	(0x3u << 16)
+#define TDES3_CHECKSUM_INSERTION_SHIFT	16
+
+/* Insert IP header and pseudo-header checksums */
+#define TX_CIC_FULL			3
+
+/* TDES3 (write-back and common) */
+#define TDES3_ERROR_SUMMARY		RTE_BIT32(15)
+#define TDES3_LAST_DESCRIPTOR		RTE_BIT32(28)
+#define TDES3_FIRST_DESCRIPTOR		RTE_BIT32(29)
+#define TDES3_CONTEXT_TYPE		RTE_BIT32(30)
+#define TDES3_OWN			RTE_BIT32(31)
+
+/* ---------------------------------------------------------------- */
+/* RX descriptor bits                                                */
+/* ---------------------------------------------------------------- */
+
+/* RDES1 (write-back format) */
+#define RDES1_IP_HDR_ERROR		RTE_BIT32(3)
+#define RDES1_IPV4_HEADER		RTE_BIT32(4)
+#define RDES1_IPV6_HEADER		RTE_BIT32(5)
+#define RDES1_IP_CSUM_BYPASSED		RTE_BIT32(6)
+#define RDES1_IP_CSUM_ERROR		RTE_BIT32(7)
+
+/* RDES3 (write-back format) */
+#define RDES3_PACKET_SIZE_MASK		0x7fffu
+#define RDES3_ERROR_SUMMARY		RTE_BIT32(15)
+#define RDES3_OVERFLOW_ERROR		RTE_BIT32(21)
+#define RDES3_CRC_ERROR			RTE_BIT32(24)
+#define RDES3_LAST_DESCRIPTOR		RTE_BIT32(28)
+#define RDES3_FIRST_DESCRIPTOR		RTE_BIT32(29)
+#define RDES3_CONTEXT_DESCRIPTOR	RTE_BIT32(30)
+
+/* RDES3 (read format) */
+#define RDES3_BUFFER1_VALID_ADDR	RTE_BIT32(24)
+#define RDES3_INT_ON_COMPLETION_EN	RTE_BIT32(30)
+#define RDES3_OWN			RTE_BIT32(31)
+
+/* ---------------------------------------------------------------- */
+/* MDIO                                                              */
+/* ---------------------------------------------------------------- */
+
+#define MII_BUSY			RTE_BIT32(0)
+#define MII_DATA_MASK			0xffffu
+
+#define MII_GMAC4_GOC_SHIFT		2
+#define MII_GMAC4_WRITE			(1 << MII_GMAC4_GOC_SHIFT)
+#define MII_GMAC4_READ			(3 << MII_GMAC4_GOC_SHIFT)
+
+#define MII_ADDR_SHIFT			21
+#define MII_ADDR_MASK			(0x1fu << MII_ADDR_SHIFT)
+#define MII_REG_SHIFT			16
+#define MII_REG_MASK			(0x1fu << MII_REG_SHIFT)
+
+/* IEEE 802.3 clause-22 registers */
+#define ETHQOS_MII_BMSR			0x01
+#define ETHQOS_MII_BMSR_LSTATUS		RTE_BIT32(2)
+
+/*
+ * DP83867 PHY registers (clause-22 direct access).
+ * PHYSTS bits: 15:14 speed (11 = 1000, 10 = 100, 01 = 10 Mb/s),
+ * 13 duplex (1 = full), 10 link (not latched).
+ */
+#define DP83867_PHYSTS			0x11
+#define DP83867_PHYSTS_LINK_BIT		RTE_BIT32(10)
+#define DP83867_PHYSTS_SPEED_MASK	(RTE_BIT32(15) | RTE_BIT32(14))
+#define DP83867_PHYSTS_SPEED_1G		RTE_BIT32(15)
+#define DP83867_PHYSTS_SPEED_100M	RTE_BIT32(14)
+#define DP83867_PHYSTS_DUPLEX_BIT	RTE_BIT32(13)
+
+/* ---------------------------------------------------------------- */
+/* Channel stride presets                                            */
+/* ---------------------------------------------------------------- */
+
+/* EMAC v4 layout (dwmac-qcom-ethqos.c emac_v4_0_0_data) */
+#define ETHQOS_CHAN_ADDRS_EMAC_GE3_INIT {		\
+	.dma_chan_base   = 0x8100,			\
+	.dma_chan_stride = 0x1000,			\
+	.mtl_chan_base   = 0x8000,			\
+	.mtl_chan_stride = 0x1000,			\
+}
+
+#endif /* _ETHQOS_REGS_H_ */
diff --git a/drivers/net/qcom_ethqos/meson.build b/drivers/net/qcom_ethqos/meson.build
new file mode 100644
index 0000000000..8c1f03129d
--- /dev/null
+++ b/drivers/net/qcom_ethqos/meson.build
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: BSD-3-Clause
+# Copyright 2026 Qualcomm Technologies, Inc.
+
+if not is_linux or arch_subdir != 'arm' or not dpdk_conf.get('RTE_ARCH_64')
+    build = false
+    reason = 'only supported on Linux arm64'
+    subdir_done()
+endif
+
+deps += ['bus_platform']
+
+sources = files(
+        'ethqos_ethdev.c',
+)
-- 
2.43.0

